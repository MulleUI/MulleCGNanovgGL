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

Use [mulle-sde](//github.com/mulle-sde) to build and install MulleCGNanovgGL and all dependencies:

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



