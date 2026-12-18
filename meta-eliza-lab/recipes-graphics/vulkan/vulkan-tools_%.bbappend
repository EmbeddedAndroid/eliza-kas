# oe-core leaves out vkcube, which the graphics plan runs as a Wayland
# and an X11 client; the cube shaders ship precompiled in the source.
EXTRA_OECMAKE:remove = "-DBUILD_CUBE=OFF"
EXTRA_OECMAKE += "-DBUILD_CUBE=ON"
DEPENDS += "${@bb.utils.contains('PACKAGECONFIG', 'wayland', 'wayland-native wayland-protocols', '', d)}"
