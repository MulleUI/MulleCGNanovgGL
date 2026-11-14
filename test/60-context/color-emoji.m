#define _GNU_SOURCE

#import <MulleCG/MulleCG.h>
#import <mulle-nanovg-color-emoji/mulle-nanovg-color-emoji.h>

#include <unistd.h>


//
// Headless check for the color emoji plumbing. The embedded provider font
// must work everywhere. The file based API is additionally checked against
// the system font when one is installed.
//
static char   *colorEmojiFontFilename( void)
{
   static char   *filenames[] =
   {
      "/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf",
      "/usr/share/fonts/noto/NotoColorEmoji.ttf",
      "/usr/share/fonts/noto-emoji/NotoColorEmoji.ttf",
      NULL
   };
   char          **p;

   for( p = filenames; *p; p++)
      if( access( *p, R_OK) == 0)
         return( *p);
   return( NULL);
}


static int   checkEmojiBounds( CGLayoutContext *context)
{
   CGRect   bounds;

   [context useDefaultFont];
   [context setFontSize:64.0f];
   [context getTextBounds:&bounds
                     text:"\xF0\x9F\x98\x80"
                   length:(NSUInteger) -1];

   if( bounds.size.width <= 0.0f || bounds.size.height <= 0.0f)
   {
      mulle_fprintf( stderr, "emoji has no bounds: %s\n", CGRectUTF8String( bounds));
      return( 1);
   }
   return( 0);
}


int   main( int argc, char *argv[])
{
   CGLayoutContext   *context;
   char              *data;
   char              *filename;
   size_t            length;

   MULLE_C_UNUSED( argc);
   MULLE_C_UNUSED( argv);

   @autoreleasepool
   {
      data   = mulle_nanovg_color_emoji_font_data();
      length = mulle_nanovg_color_emoji_font_length();

      context = [CGLayoutContext instance];
      if( ! mulle_nanovg_color_emoji_install( context))
      {
         mulle_fprintf( stderr, "could not install embedded color emoji font\n");
         return( 1);
      }

      // no effect the second time around, but it must not fail or crash
      if( ! mulle_nanovg_color_emoji_install( context))
      {
         mulle_fprintf( stderr, "installing the color emoji font again failed\n");
         return( 1);
      }

      if( checkEmojiBounds( context))
         return( 1);

      // raw memory API on a fresh context
      context = [CGLayoutContext instance];
      if( ! CGContextSetColorEmojiFontMem( context, data, length))
      {
         mulle_fprintf( stderr, "could not set color emoji font from memory\n");
         return( 1);
      }

      if( CGContextSetColorEmojiFontMem( context, NULL, length))
      {
         mulle_fprintf( stderr, "NULL font data was accepted\n");
         return( 1);
      }

      if( checkEmojiBounds( context))
         return( 1);

      // file API: a missing file must fail on a fresh context
      context = [CGLayoutContext instance];
      if( CGContextSetColorEmojiFont( context, "/nonexistent/NotoColorEmoji.ttf"))
      {
         mulle_fprintf( stderr, "setting a nonexistent emoji font succeeded\n");
         return( 1);
      }

      filename = colorEmojiFontFilename();
      if( filename)
      {
         if( ! CGContextSetColorEmojiFont( context, filename))
         {
            mulle_fprintf( stderr, "could not set color emoji font \"%s\"\n", filename);
            return( 1);
         }

         if( ! CGContextSetColorEmojiFont( context, filename))
         {
            mulle_fprintf( stderr, "setting the color emoji font again failed\n");
            return( 1);
         }

         if( checkEmojiBounds( context))
            return( 1);
      }
   }
   return( 0);
}
