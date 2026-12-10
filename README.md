# MulleCGNanovgGL

#### Part of [MulleUI](https://github.com/MulleUI) — UIKit-shaped modular GUI libraries for mulle-objc.

MulleCGNanovgGL provides the OpenGL implementation of the MulleCGNanovg backend.
It fills the `CGBackendFunctionTable` with OpenGL calls for framebuffer creation,
context setup and frame begin/end. It also bundles GLAD for OpenGL loading.

Use this library when targeting desktop or OpenGL ES platforms.



| Release Version                                       | Release Notes  | AI Documentation
|-------------------------------------------------------|----------------|---------------
| ![Mulle kybernetiK tag](https://img.shields.io/github/tag/MulleUI/MulleCGNanovgGL.svg) [![Build Status](https://github.com/MulleUI/MulleCGNanovgGL/workflows/CI/badge.svg)](//github.com/MulleUI/MulleCGNanovgGL/actions) | [RELEASENOTES](RELEASENOTES.md) | [DeepWiki for MulleCGNanovgGL](https://deepwiki.com/MulleUI/MulleCGNanovgGL)




## Documentation & Guides

* [API Summary](asset/dox/api/toc)
* [Coder Guide](asset/howto/coder/mulle-cg-nanovg-gl)
* [Debugger Guide](asset/howto/debugger/mulle-cg-nanovg-gl)
* [Verifier Guide](asset/howto/verifier/mulle-cg-nanovg-gl)




### You are here

![Overview](overview.dot.svg)





## Add





### Add MulleCGNanovgGL as a cmake subproject

In your code include its header:

``` c
#include <MulleCGNanovgGL/MulleCGNanovgGL.h>
```

Add MulleCGNanovgGL and its dependencies to your `CMakeLists.txt` with
[FetchContent](https://cmake.org/cmake/help/latest/module/FetchContent.html):

``` cmake
include( FetchContent)

include_directories( SYSTEM "${CMAKE_BINARY_DIR}/include")

set( STDTHREADS_TAG "master" CACHE STRING "branch or tag to fetch stdthreads from")

FetchContent_Declare( STDTHREADS
   GIT_REPOSITORY 
   GIT_TAG        "${STDTHREADS_TAG}")
FetchContent_MakeAvailable( STDTHREADS)

set( PTHREAD_TAG "master" CACHE STRING "branch or tag to fetch pthread from")

FetchContent_Declare( PTHREAD
   GIT_REPOSITORY 
   GIT_TAG        "${PTHREAD_TAG}")
FetchContent_MakeAvailable( PTHREAD)

set( MULLE__CORE_TAG "master" CACHE STRING "branch or tag to fetch mulle-core from")

FetchContent_Declare( MULLE__CORE
   GIT_REPOSITORY https://github.com/mulle-core/mulle-core.git
   GIT_TAG        "${MULLE__CORE_TAG}")
FetchContent_MakeAvailable( MULLE__CORE)

set( ZLIB_TAG "master" CACHE STRING "branch or tag to fetch zlib from")

FetchContent_Declare( ZLIB
   GIT_REPOSITORY https://github.com/madler/zlib.git
   GIT_TAG        "${ZLIB_TAG}")
FetchContent_MakeAvailable( ZLIB)

set( MULLE__GFX_TAG "master" CACHE STRING "branch or tag to fetch mulle-gfx from")

FetchContent_Declare( MULLE__GFX
   GIT_REPOSITORY https://github.com/mulle-gfx/mulle-gfx.git
   GIT_TAG        "${MULLE__GFX_TAG}")
FetchContent_MakeAvailable( MULLE__GFX)

set( MULLE__CORE__ALL__LOAD_TAG "master" CACHE STRING "branch or tag to fetch mulle-core-all-load from")

FetchContent_Declare( MULLE__CORE__ALL__LOAD
   GIT_REPOSITORY https://github.com/mulle-core/mulle-core-all-load.git
   GIT_TAG        "${MULLE__CORE__ALL__LOAD_TAG}")
FetchContent_MakeAvailable( MULLE__CORE__ALL__LOAD)

set( MULLE__OBJC__RUNTIME_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-runtime from")

FetchContent_Declare( MULLE__OBJC__RUNTIME
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-runtime.git
   GIT_TAG        "${MULLE__OBJC__RUNTIME_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__RUNTIME)

set( MULLE__OBJC__DEBUG_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-debug from")

FetchContent_Declare( MULLE__OBJC__DEBUG
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-debug.git
   GIT_TAG        "${MULLE__OBJC__DEBUG_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__DEBUG)

set( MULLE__OBJC__CC_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-cc from")

FetchContent_Declare( MULLE__OBJC__CC
   GIT_REPOSITORY https://github.com/mulle-cc/mulle-objc-cc.git
   GIT_TAG        "${MULLE__OBJC__CC_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__CC)

set( MULLEOBJC_TAG "master" CACHE STRING "branch or tag to fetch MulleObjC from")

FetchContent_Declare( MULLEOBJC
   GIT_REPOSITORY https://github.com/mulle-objc/MulleObjC.git
   GIT_TAG        "${MULLEOBJC_TAG}")
FetchContent_MakeAvailable( MULLEOBJC)

set( MULLEUIBASE_TAG "master" CACHE STRING "branch or tag to fetch MulleUIBase from")

FetchContent_Declare( MULLEUIBASE
   GIT_REPOSITORY https://github.com/MulleUI/MulleUIBase.git
   GIT_TAG        "${MULLEUIBASE_TAG}")
FetchContent_MakeAvailable( MULLEUIBASE)

set( M_TAG "master" CACHE STRING "branch or tag to fetch m from")

FetchContent_Declare( M
   GIT_REPOSITORY m
   GIT_TAG        "${M_TAG}")
FetchContent_MakeAvailable( M)

set( MULLECG_TAG "master" CACHE STRING "branch or tag to fetch MulleCG from")

FetchContent_Declare( MULLECG
   GIT_REPOSITORY https://github.com/MulleUI/MulleCG.git
   GIT_TAG        "${MULLECG_TAG}")
FetchContent_MakeAvailable( MULLECG)

set( CRAFTINFO_FREETYPE__CRAFTINFO_TAG "master" CACHE STRING "branch or tag to fetch craftinfo/freetype-craftinfo from")

FetchContent_Declare( CRAFTINFO_FREETYPE__CRAFTINFO
   GIT_REPOSITORY 
   GIT_TAG        "${CRAFTINFO_FREETYPE__CRAFTINFO_TAG}")
FetchContent_MakeAvailable( CRAFTINFO_FREETYPE__CRAFTINFO)

set( HARFBUZZ_TAG "master" CACHE STRING "branch or tag to fetch harfbuzz from")

FetchContent_Declare( HARFBUZZ
   GIT_REPOSITORY https://github.com/harfbuzz/harfbuzz.git
   GIT_TAG        "${HARFBUZZ_TAG}")
FetchContent_MakeAvailable( HARFBUZZ)

set( FREETYPE_TAG "master" CACHE STRING "branch or tag to fetch freetype from")

FetchContent_Declare( FREETYPE
   GIT_REPOSITORY https://github.com/MulleUI/freetype.git
   GIT_TAG        "${FREETYPE_TAG}")
FetchContent_MakeAvailable( FREETYPE)

set( LIBPNG_TAG "master" CACHE STRING "branch or tag to fetch libpng from")

FetchContent_Declare( LIBPNG
   GIT_REPOSITORY https://github.com/glennrp/libpng.git
   GIT_TAG        "${LIBPNG_TAG}")
FetchContent_MakeAvailable( LIBPNG)

set( MULLE__FREETYPE_TAG "master" CACHE STRING "branch or tag to fetch mulle-freetype from")

FetchContent_Declare( MULLE__FREETYPE
   GIT_REPOSITORY https://github.com/MulleUI/mulle-freetype.git
   GIT_TAG        "${MULLE__FREETYPE_TAG}")
FetchContent_MakeAvailable( MULLE__FREETYPE)

set( MULLECGNANOVG_TAG "master" CACHE STRING "branch or tag to fetch MulleCGNanovg from")

FetchContent_Declare( MULLECGNANOVG
   GIT_REPOSITORY https://github.com/MulleUI/MulleCGNanovg.git
   GIT_TAG        "${MULLECGNANOVG_TAG}")
FetchContent_MakeAvailable( MULLECGNANOVG)

set( MULLE__OBJC__TOOLS_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-tools from")

FetchContent_Declare( MULLE__OBJC__TOOLS
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-tools.git
   GIT_TAG        "${MULLE__OBJC__TOOLS_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__TOOLS)

set( MULLECGNANOVGGL_TAG "master" CACHE STRING "branch or tag to fetch MulleCGNanovgGL from")

FetchContent_Declare( MULLECGNANOVGGL
   GIT_REPOSITORY https://github.com/MulleUI/MulleCGNanovgGL.git
   GIT_TAG        "${MULLECGNANOVGGL_TAG}")
FetchContent_MakeAvailable( MULLECGNANOVGGL)

target_link_libraries( ${PROJECT_NAME} PUBLIC MulleCGNanovgGL)
```

Or add to your mulle-sde project with:

``` sh
mulle-sde add github:MulleUI/MulleCGNanovgGL
```

## Install

Use [mulle-sde](https://mulle-sde.github.io/) to build and install MulleCGNanovgGL and all dependencies:

``` sh
mulle-sde install --prefix /usr/local \
   https://github.com/MulleUI/MulleCGNanovgGL/archive/latest.tar.gz
```

### Manual Installation

Install the requirements:

| Requirements                                 | Description
|----------------------------------------------|-----------------------
| [MulleCGNanovg](https://github.com/MulleUI/MulleCGNanovg)             | Part of [MulleUI](https://github.com/MulleUI) — UIKit-shaped modular GUI libraries for mulle-objc.
| [mulle-objc-tools](https://github.com/mulle-objc/mulle-objc-tools)             | 📒 Lists mulle-objc runtime information contained in executables.

Download the latest [tar](https://github.com/MulleUI/MulleCGNanovgGL/archive/refs/tags/latest.tar.gz) or [zip](https://github.com/MulleUI/MulleCGNanovgGL/archive/refs/tags/latest.zip) archive and unpack it.

Install **MulleCGNanovgGL** into `/usr/local` with [cmake](https://cmake.org):

``` sh
PREFIX_DIR="/usr/local"
cmake -B build                               \
      -DMULLE_SDK_PATH="${PREFIX_DIR}"       \
      -DCMAKE_INSTALL_PREFIX="${PREFIX_DIR}" \
      -DCMAKE_PREFIX_PATH="${PREFIX_DIR}"    \
      -DCMAKE_BUILD_TYPE=Release &&
cmake --build build --config Release &&
cmake --install build --config Release
```


## Author

[Nat!](https://mulle-kybernetik.com/weblog) for Mulle kybernetiK  



