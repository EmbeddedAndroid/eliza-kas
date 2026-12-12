SUMMARY = "Sascha Willems' Vulkan C++ examples"
DESCRIPTION = "The Vulkan examples the GPU suites run under Weston, with \
their shaders and the Vulkan-Assets models and textures."
HOMEPAGE = "https://github.com/SaschaWillems/Vulkan"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE.md;md5=dcf473723faabf17baa9b5f2207599d0"

SRC_URI = "gitsm://github.com/SaschaWillems/Vulkan.git;protocol=https;branch=master"
SRCREV = "4415c09b08f3042d12c018944cc6641e1cca07d3"

DEPENDS = "vulkan-loader vulkan-headers wayland wayland-native wayland-protocols"

REQUIRED_DISTRO_FEATURES = "vulkan wayland"
inherit cmake pkgconfig features_check

# The examples load assets and shaders from RESOURCE_INSTALL_DIR. Their
# binaries have generic names (triangle, texture), so keep them off PATH.
EXTRA_OECMAKE += " \
    -DUSE_WAYLAND_WSI=ON \
    -DRESOURCE_INSTALL_DIR=${datadir}/vulkan-sascha-samples \
    -DCMAKE_INSTALL_BINDIR=${@os.path.relpath(d.getVar('libexecdir'), d.getVar('prefix'))}/vulkan-sascha-samples \
"

FILES:${PN} += "${datadir}/vulkan-sascha-samples ${libexecdir}/vulkan-sascha-samples"
