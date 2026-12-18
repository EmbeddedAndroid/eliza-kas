FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# v4l2 decoder flushing seek deadlock, GStreamer issues #4200 and #5434
SRC_URI += "file://0001-v4l2-bufferpool-don-t-resurrect-capture-buffers-in-streamoff.patch"

# a V4L2 decoder refuses coded caps whose colorimetry it did not probe, as
# the 2:4:5:4 its own encoder writes; in GStreamer 1.28.9, oe-core master
SRC_URI += "file://0002-v4l2object-accept-any-colorimetry-on-coded-OUTPUT-caps.patch"

# the decoder templates of a codec that is not the driver's default coded
# format miss its raw formats, so a 10-bit decode to P010 fails to link
SRC_URI += "file://0003-v4l2-probe-raw-formats-per-coded-format.patch"

# a Matroska AV1 codec_data queued as the header costs the first picture
SRC_URI += "file://0004-v4l2videodec-don-t-send-the-AV1-codec_data-as-a-header.patch"
