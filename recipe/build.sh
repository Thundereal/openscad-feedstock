#!/bin/bash
set -ex

# glibc before 2.34 (conda-forge's sysroot is 2.17) keeps dlerror() in libdl,
# which boost::dll calls and OpenSCAD does not link: name it at the END of
# the link line, where --as-needed keeps it.
EXTRA_ARGS=()
if [[ "${target_platform}" == linux-* ]]; then
    EXTRA_ARGS+=(-DCMAKE_CXX_STANDARD_LIBRARIES=-ldl)
fi

# Headless: no Qt, no OpenGL (NULLGL implies HEADLESS), and on macOS a
# plain bin/openscad rather than an app bundle (APPLE_UNIX). No network: the
# manifold submodule falls back to downloading TBB and Clipper2 when it does
# not find them, and a build that quietly did so would not be this recipe's.
cmake -S . -B build -G Ninja ${CMAKE_ARGS} "${EXTRA_ARGS[@]}" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="${PREFIX}" \
    -DCMAKE_PREFIX_PATH="${PREFIX}" \
    -DFETCHCONTENT_FULLY_DISCONNECTED=ON \
    -DOPENSCAD_VERSION="${OPENSCAD_VERSION}" \
    -DOPENSCAD_COMMIT="${OPENSCAD_COMMIT}" \
    -DHEADLESS=ON \
    -DAPPLE_UNIX=ON \
    -DNULLGL=ON \
    -DEXPERIMENTAL=OFF \
    -DENABLE_TESTS=OFF \
    -DUSE_MIMALLOC=OFF \
    -DUSE_CCACHE=OFF \
    -DUSE_BUILTIN_MANIFOLD=ON \
    -DUSE_BUILTIN_CLIPPER2=ON \
    -DUSE_BUILTIN_OPENCSG=OFF \
    -DENABLE_CAIRO=OFF \
    -DENABLE_HIDAPI=OFF \
    -DENABLE_SPNAV=OFF \
    -DENABLE_GAMEPAD=OFF \
    -DENABLE_PYTHON=OFF \
    -DOFFLINE_DOCS=OFF

cmake --build build --parallel ${CPU_COUNT}
cmake --install build
