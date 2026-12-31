# Overlay triplet for the macOS ARM64 build.
#
# Upstream ships no curated arm64-osx triplet, so vcpkg falls back to a dynamic-linkage
# community triplet. rustdesk links ffmpeg/libvpx/aom statically on macOS (vcpkg.json only
# requests ffmpeg for the target triplet when `static` holds), so a dynamic target triplet
# silently drops ffmpeg from installed/arm64-osx and hwcodec's C++ build then dies on
# 'libavutil/attributes.h' / 'libavcodec/avcodec.h' not found.
# Keep this identical in linkage to the x64-osx triplet rustdesk already builds with.
set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)

set(VCPKG_CMAKE_SYSTEM_NAME Darwin)
set(VCPKG_OSX_ARCHITECTURES arm64)
set(VCPKG_OSX_DEPLOYMENT_TARGET 12.3)
