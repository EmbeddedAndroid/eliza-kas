FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://eliza-lab-igt.cfg"

# iris: 0001-0007 decoder state and teardown fixes, posted to linux-media
# 2026-12-08; 0008 timestamp metadata index fix, linux-media 2026-11-17
# 0009 hci_qca closed-port flush fix, bluetooth-next 45e28b01e4d0
# 0010 ath12k scan abort reported before suspend, linux-wireless 2026-11-10
# 0011-0013 iris seek fixes (fix_dec_seek v3), linux-media 2026-11-25;
# 0014-0015 iris spurious and errored LAST buffers (drc-fixes 6/11, 11/11),
# linux-media 2026-11-25
# 0016 msm hdmi: no PHY reset under an enabled output (s2idle resume), ours,
# not posted yet; 0017 dpu: 10-bit gains in the 10-bit YUV to RGB CSC, ours,
# mainline form not posted yet; 0018 95 C passive CPU trips, meta-qcom
# linux-qcom-eliza fixes/0006 (open firmware has no LMh throttling)
SRC_URI += " \
    file://0001-media-iris-return-pre-queued-buffers-as-QUEUED-when-.patch \
    file://0002-media-iris-send-V4L2_EVENT_EOS-only-at-the-end-of-a-.patch \
    file://0003-media-iris-do-not-wait-for-the-interrupt-thread-with.patch \
    file://0004-media-iris-do-not-wait-for-the-interrupt-thread-with.patch \
    file://0005-media-iris-complete-a-source-change-when-CAPTURE-is-.patch \
    file://0006-media-iris-abort-a-pending-source-change-or-drain-wh.patch \
    file://0007-media-iris-do-not-lose-a-CAPTURE-buffer-that-carries.patch \
    file://0008-media-iris-Fix-out-of-bounds-read-in-timestamp-metada.patch \
    file://0009-Bluetooth-hci_qca-Don-t-use-the-serdev-port-after-a-.patch \
    file://0010-wifi-ath12k-report-an-aborted-scan-before-cancel_hw_.patch \
    file://0011-media-iris-Skip-redundant-decoder-input-config-param.patch \
    file://0012-media-iris-Skip-redundant-HFI-PROP-TIER-updates.patch \
    file://0013-media-iris-Use-firmware-reported-count-for-output-bu.patch \
    file://0014-media-iris-don-t-return-a-spurious-LAST-buffer.patch \
    file://0015-media-iris-record-the-LAST-buffer-returned-with-an-e.patch \
    file://0016-drm-msm-hdmi-do-not-reset-the-PHY-under-an-enabled-o.patch \
    file://0017-drm-msm-dpu-use-10-bit-gains-in-the-10-bit-YUV-to-RG.patch \
    file://0018-arm64-dts-qcom-eliza-throttle-the-CPUs-on-a-passive-.patch \
"
