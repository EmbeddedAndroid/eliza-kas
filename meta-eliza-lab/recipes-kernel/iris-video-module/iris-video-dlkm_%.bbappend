FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# apply after meta-qcom's 0001-0009
SRC_URI += " \
    file://0010-video-driver-eliza-drop-NV21-from-the-decoder-format.patch \
"
