@echo on
setlocal EnableDelayedExpansion

:: As build.sh: headless, no OpenGL, no network.
cmake -S . -B build -G Ninja %CMAKE_ARGS% ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DCMAKE_INSTALL_PREFIX="%LIBRARY_PREFIX%" ^
    -DCMAKE_PREFIX_PATH="%LIBRARY_PREFIX%" ^
    -DFETCHCONTENT_FULLY_DISCONNECTED=ON ^
    -DOPENSCAD_VERSION="%OPENSCAD_VERSION%" ^
    -DOPENSCAD_COMMIT="%OPENSCAD_COMMIT%" ^
    -DHEADLESS=ON ^
    -DBoost_USE_STATIC_LIBS=OFF ^
    -DOPENSCAD_CONDA=ON ^
    -DNULLGL=ON ^
    -DEXPERIMENTAL=OFF ^
    -DENABLE_TESTS=OFF ^
    -DUSE_MIMALLOC=OFF ^
    -DUSE_CCACHE=OFF ^
    -DUSE_BUILTIN_MANIFOLD=ON ^
    -DUSE_BUILTIN_CLIPPER2=ON ^
    -DUSE_BUILTIN_OPENCSG=OFF ^
    -DENABLE_CAIRO=OFF ^
    -DENABLE_HIDAPI=OFF ^
    -DENABLE_SPNAV=OFF ^
    -DENABLE_GAMEPAD=OFF ^
    -DENABLE_PYTHON=OFF ^
    -DOFFLINE_DOCS=OFF
if errorlevel 1 exit 1

cmake --build build --parallel %CPU_COUNT%
if errorlevel 1 exit 1
:: errorlevel let a failed link through once (run 47648568396): check the
:: program itself.
if not exist build\openscad.exe exit 1

cmake --install build
if errorlevel 1 exit 1
