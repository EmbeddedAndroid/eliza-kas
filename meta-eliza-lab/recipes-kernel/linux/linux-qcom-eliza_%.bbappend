FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://eliza-lab-igt.cfg"

# iris: 0001-0007 decoder state and teardown fixes, posted to linux-media
# 2026-12-08; 0008 timestamp metadata index fix, linux-media 2026-11-17
# 0009 hci_qca closed-port flush fix, bluetooth-next 45e28b01e4d0
# 0010 ath12k scan abort reported before suspend, linux-wireless 2026-11-10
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
"
