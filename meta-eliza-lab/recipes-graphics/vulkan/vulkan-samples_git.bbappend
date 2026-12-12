# The samples run under Weston and load assets/ and shaders/ from their
# working directory; oe-core builds them for D2D and installs nothing.
EXTRA_OECMAKE:remove = "-DVKB_WSI_SELECTION=D2D"
EXTRA_OECMAKE += "-DVKB_WSI_SELECTION=WAYLAND -DGLFW_BUILD_X11=OFF"
DEPENDS += "wayland wayland-native wayland-protocols libxkbcommon"

DEBUG_LEVELFLAG = "-g0"

inherit pkgconfig

do_install() {
    install -d ${D}/opt/vulkan-samples
    install -m 0755 $(find ${B}/app/bin -type f -name vulkan_samples) ${D}/opt/vulkan-samples/
    cp -R --no-preserve=ownership ${S}/assets ${S}/shaders ${D}/opt/vulkan-samples/
}

FILES:${PN} += "/opt/vulkan-samples"
