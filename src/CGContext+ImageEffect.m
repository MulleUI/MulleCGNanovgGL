//
//  CGContext+ImageEffect.m
//  MulleCGNanovgGL
//
//  Copyright (c) 2026 Nat! - Mulle kybernetiK.
//  All rights reserved.
//
//
//  Redistribution and use in source and binary forms, with or without
//  modification, are permitted provided that the following conditions are met:
//
//  Redistributions of source code must retain the above copyright notice, this
//  list of conditions and the following disclaimer.
//
//  Redistributions in binary form must reproduce the above copyright notice,
//  this list of conditions and the following disclaimer in the documentation
//  and/or other materials provided with the distribution.
//
//  Neither the name of Mulle kybernetiK nor the names of its contributors
//  may be used to endorse or promote products derived from this software
//  without specific prior written permission.
//
//  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
//  AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
//  IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
//  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
//  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
//  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
//  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
//  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
//  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
//  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
//  POSSIBILITY OF SUCH DAMAGE.
//
// CGContext+ImageEffect.m
// MulleCGNanovgGL
//
#import "import-private.h"

#import <MulleCG/CGContext+ImageEffect.h>


//
// Fullscreen quad — normal orientation, Y flip handled in vertex shader.
//
static float   s_quadVertices[] =
{
   -1.0f, -1.0f, 0.0f,
    1.0f, -1.0f, 0.0f,
   -1.0f,  1.0f, 0.0f,
    1.0f,  1.0f, 0.0f
};


static BOOL   bindSamplerTexture( CGContext *self,
                                  struct CGUniform *uniform,
                                  NSUInteger unit)
{
   GLint   filter;
   void    *gpuTexture;
   GLint   wrapS;
   GLint   wrapT;

   if( ! uniform->sampler.textureID || unit > 15)
      return( NO);

   gpuTexture = [self gpuTextureForTextureID:uniform->sampler.textureID];
   if( ! gpuTexture)
      return( NO);

   glActiveTexture( GL_TEXTURE0 + (GLenum) unit);
   glBindTexture( GL_TEXTURE_2D, (GLuint) (uintptr_t) gpuTexture);

   filter = (uniform->sampler.textureFlags & CGImageFlagNearest) ? GL_NEAREST : GL_LINEAR;
   wrapS  = (uniform->sampler.textureFlags & CGImageFlagRepeatX) ? GL_REPEAT : GL_CLAMP_TO_EDGE;
   wrapT  = (uniform->sampler.textureFlags & CGImageFlagRepeatY) ? GL_REPEAT : GL_CLAMP_TO_EDGE;

   glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, filter);
   glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, filter);
   glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, wrapS);
   glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, wrapT);
   CGContextCheckBackendError( self, "bind sampler texture");
   return( YES);
}


static void   applyUniforms( CGContext *self,
                             CGShaderID shader,
                             struct CGUniform *uniforms,
                             NSUInteger count)
{
   GLuint       program = (GLuint) (uintptr_t) shader;
   GLint        loc;
   NSUInteger   i;
   NSUInteger   samplerUnit;

   samplerUnit = 1;
   for( i = 0; i < count; i++)
   {
      loc = glGetUniformLocation( program, uniforms[ i].name);
      if( loc == -1)
         continue;

      switch( uniforms[ i].type)
      {
      case CGUniformTypeFloat :
         glUniform1f( loc, uniforms[ i].floatValue);
         break;

      case CGUniformTypeVec2 :
         glUniform2fv( loc, 1, uniforms[ i].vec2);
         break;

      case CGUniformTypeVec3 :
         glUniform3fv( loc, 1, uniforms[ i].vec3);
         break;

      case CGUniformTypeVec4 :
         glUniform4fv( loc, 1, uniforms[ i].vec4);
         break;

      case CGUniformTypeInt :
         glUniform1i( loc, uniforms[ i].intValue);
         break;

      case CGUniformTypeSampler :
         if( bindSamplerTexture( self, &uniforms[ i], samplerUnit))
         {
            glUniform1i( loc, (GLint) samplerUnit);
            samplerUnit++;
         }
         break;
      }
   }

   glActiveTexture( GL_TEXTURE0);
}


void   CGContextSetupForEffectRender( CGContext *context)
{
   [context setupForEffectRender];
}


static void  beginEffectRender( CGContext *self,
                                CGImage *image,
                                CGShaderID shader,
                                CGFramebuffer *target,
                                CGFramebuffer **p_framebuffer,
                                struct CGFramebufferRenderInfo *p_memo,
                                GLuint *p_VBO)
{
   NSUInteger   flags;

   flags = [image textureFlags];

   if( target)
      *p_framebuffer = target;
   else
      *p_framebuffer = [self framebufferWithSize:[image bitmapSize]
                                    textureFlags:flags
                                  nameUTF8String:"effect"];

   [*p_framebuffer beginFBRenderWithBackgroundColor:CGColorMakeClear()
                                  devicePixelRatio:1.0
                                   layerRenderInfo:p_memo];

   [self setupForEffectRender];

   glGenBuffers( 1, p_VBO);
   glBindBuffer( GL_ARRAY_BUFFER, *p_VBO);
   glBufferData( GL_ARRAY_BUFFER, sizeof( s_quadVertices), s_quadVertices, GL_STATIC_DRAW);
   glVertexAttribPointer( 0, 3, GL_FLOAT, GL_FALSE, 3 * sizeof( float), (void *) 0);
   glEnableVertexAttribArray( 0);

   [self useShader:shader];
   [self bindImage:image toTextureUnit:0];

   //
   // Force GL_NEAREST sampling on the source texture.  The shader does a
   // 1:1 pixel transfer (same resolution), so bilinear would just blur
   // for no reason.  The output FBO inherits the source's original
   // textureFlags, so the final draw-to-screen filtering is unchanged.
   //
   if( ! (flags & CGImageFlagNearest))
   {
      glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
      glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
   }

   glUniform1i( glGetUniformLocation( (GLuint) (uintptr_t) shader, "u_tex0"), 0);
}


static CGImage   *endEffectRender( CGContext *self,
                                   CGImage *image,
                                   CGFramebuffer *framebuffer,
                                   struct CGFramebufferRenderInfo *p_memo,
                                   GLuint VBO)
{
   glDrawArrays( GL_TRIANGLE_STRIP, 0, 4);

   //
   // Restore source texture filter if we forced GL_NEAREST.
   // The source texture is still bound on unit 0.
   //
   if( ! ([image textureFlags] & CGImageFlagNearest))
   {
      glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
      glTexParameteri( GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
   }

   glDisableVertexAttribArray( 0);
   glBindBuffer( GL_ARRAY_BUFFER, 0);
   glDeleteBuffers( 1, &VBO);
   glUseProgram( 0);

   [framebuffer endFBRender:p_memo];

   return( (CGImage *) framebuffer);
}


@implementation CGContext( ImageEffectFuture)

- (void) setupForEffectRender
{
   glDisable( GL_BLEND);
   glDisable( GL_CULL_FACE);
   glDisable( GL_DEPTH_TEST);
   glDisable( GL_SCISSOR_TEST);
   glDisable( GL_STENCIL_TEST);
   glColorMask( GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
}


- (CGImage *) imageByRenderingImage:(CGImage *) image
                         withShader:(CGShaderID) shader
                           uniforms:(struct CGUniform *) uniforms
                              count:(NSUInteger) count
{
   return( [self imageByRenderingImage:image
                            withShader:shader
                              uniforms:uniforms
                                 count:count
                                target:nil]);
}


- (CGImage *) imageByRenderingImage:(CGImage *) image
                         withShader:(CGShaderID) shader
                           uniforms:(struct CGUniform *) uniforms
                              count:(NSUInteger) count
                             target:(CGFramebuffer *) target
{
   CGFramebuffer                  *framebuffer;
   struct CGFramebufferRenderInfo memo;
   GLuint                         VBO;

   if( ! image || ! shader)
      return( nil);

   if( target && (target == (CGFramebuffer *) image || [target context] != self))
      return( nil);

   beginEffectRender( self, image, shader, target, &framebuffer, &memo, &VBO);
   if( ! framebuffer)
      return( nil);

   applyUniforms( self, shader, uniforms, count);

   return( endEffectRender( self, image, framebuffer, &memo, VBO));
}


- (CGImage *) imageByRenderingImage:(CGImage *) image
                         withShader:(CGShaderID) shader
                      setupCallback:(CGShaderSetupCallback *) setup
                           userInfo:(void *) info
{
   CGFramebuffer                  *framebuffer;
   struct CGFramebufferRenderInfo memo;
   GLuint                         VBO;

   if( ! image || ! shader)
      return( nil);

   beginEffectRender( self, image, shader, nil, &framebuffer, &memo, &VBO);
   if( ! framebuffer)
      return( nil);

   if( setup)
      setup( shader, info);

   return( endEffectRender( self, image, framebuffer, &memo, VBO));
}

@end
