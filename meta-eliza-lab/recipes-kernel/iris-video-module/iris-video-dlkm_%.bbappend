FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# apply after meta-qcom's 0001-0009
SRC_URI += " \
    file://0010-video-driver-eliza-drop-NV21-from-the-decoder-format.patch \
    file://0011-video-driver-vdec-signal-the-DRC-source-change-at-once.patch \
    file://0012-video-driver-eliza-offer-P010-for-HEVC-VP9-and-AV1.patch \
    file://0013-video-driver-vb2-return-buffers-on-a-failed-stream-on.patch \
    file://0014-video-driver-iris33-drop-GDSC-HW-mode-at-power-off.patch \
"
