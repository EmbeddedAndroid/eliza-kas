FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://eliza-lab-igt.cfg"

# iris decoder state and teardown fixes, posted to linux-media 2026-12-08
SRC_URI += " \
    file://0001-media-iris-return-pre-queued-buffers-as-QUEUED-when-.patch \
    file://0002-media-iris-send-V4L2_EVENT_EOS-only-at-the-end-of-a-.patch \
    file://0003-media-iris-do-not-wait-for-the-interrupt-thread-with.patch \
    file://0004-media-iris-do-not-wait-for-the-interrupt-thread-with.patch \
    file://0005-media-iris-complete-a-source-change-when-CAPTURE-is-.patch \
    file://0006-media-iris-abort-a-pending-source-change-or-drain-wh.patch \
    file://0007-media-iris-do-not-lose-a-CAPTURE-buffer-that-carries.patch \
"
