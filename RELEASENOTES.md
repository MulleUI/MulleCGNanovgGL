## 0.2.0











* README now shows how to embed MulleCGNanovgGL as a CMake subproject via FetchContent, alongside the existing mulle-sde instructions
* API reference lists the ``NVG_EMOJI`` graphics flag and the `Emoji` capability reported by `nanovgInfoUTF8String`



* Replace the CMake FetchContent instructions with mulle-sde and clib based instructions for adding MulleCGNanovgGL
* Add the BSD license header to `src/nanovg_gl-extensions.inc`



* new BRAIN.md manifest and TOC.md index for the asset/howto corpus
* one-line summaries for the coder, debugger and verifier topics


feature: add color emoji support and embedded font test

feature: add sampler/vec3 uniforms and offscreen rendering targets for image effects

* new `imageByRenderingImage:withShader:uniforms:count:target:` renders an effect directly into a caller-supplied framebuffer instead of only an internal one
* new `CGUniformTypeSampler` and `CGUniformTypeVec3` uniform kinds; sampler uniforms bind a texture with nearest/linear filtering and repeat/clamp-to-edge wrapping
* new `-setupForEffectRender` / `CGContextSetupForEffectRender()` lets the effect pass establish its own GL state (blend/culling/depth/scissor/stencil off) instead of relying on implicit suspend/resume
* image effects now honor `CGImageFlagPremultiplied` when reading pixels and snapshots; framebuffer readback returns premultiplied alpha to match NanoVG compositing
* `getImageData` now flushes pending NanoVG commands and maps CG top-left rects to the GL bottom-left origin, fixing black and vertically mirrored partial reads
* snapshot readback no longer captures a temporary framebuffer as NanoVG's default, which previously left reads targeting a deleted FBO
* shader compilation no longer deletes shader objects that are still attached to the program


### 0.1.1

Various small improvements

## 0.1.0



feature: add GL platform dispatch and headless backend safety

* GL loading now dispatches by platform: Windows uses the runtime glad loader, Linux/GLES pulls system GL headers, Apple uses the framework headers
* backend selection driven by `MulleCGNanovg/_MulleCGBackend.h` instead of hardcoded Windows-only glad path
* barrier() no longer crashes on headless/no-backend contexts where glFinish would dereference a NULL GL context
