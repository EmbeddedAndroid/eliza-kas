FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# v4l2 decoder flushing seek deadlock, GStreamer issues #4200 and #5434
SRC_URI += "file://0001-v4l2-bufferpool-don-t-resurrect-capture-buffers-in-streamoff.patch"
