# Sources of the Eliza EVK images

What each image is built from, all pinned (kas/include/pins.yml and the
recipes of the pinned meta-qcom).

## Layers
| repository | commit |
|---|---|
| github.com/EmbeddedAndroid/meta-qcom (eliza/repro) | kas/include/pins.yml |
| github.com/openembedded/bitbake | 89802bd702d80d6116c47bf44ec876568f71e8dd |
| github.com/openembedded/openembedded-core | c2ea9568b768de7c479aba22f15520793a7dace4 + meta-qcom patches/oe-core 0002-0005 |
| github.com/openembedded/meta-openembedded | 33db795031ddef81949db64aedf33070e1330fdd |
| git.yoctoproject.org/meta-arm | 854b732c4a09a7c004a962ebb94da520a510e8b9 |
| github.com/qualcomm-linux/meta-ai | ec488d7f302c0bccd4a903c0963e9794f4409592 |
| github.com/AudioReach/meta-audioreach | a43b2ad6f731041602302e890da2b8a1d02cd686 |
| github.com/qualcomm-linux/meta-qcom-distro | 3bcf28708c932022dad4858502ceb78a5c0dc43c |
| git.yoctoproject.org/meta-security | 1b3d7d6a49be21fa12b7a64fa343f399c8a9a1a5 + meta-qcom patches/meta-security 0001 |
| git.yoctoproject.org/meta-selinux | 4f812945311e706a7a096863b81243738829c9a7 + meta-qcom patches/selinux 0001-0002 |
| github.com/uptane/meta-updater | 2421cb841e648ef26564d9a2131a0016adc56cbd |
| git.yoctoproject.org/meta-virtualization | 89b00d096a432000766729cd721ae647af500112 |
| this repository | meta-eliza-lab (fingerprint, diagnostics, test configuration) |

## meta-eliza-lab changes to the distribution
- valgrind: decodes RETAA/RETAB and the FEAT_LRCPC2 STLUR/LDAPUR forms
  (bug 519254). Without them every program dies with SIGILL in ld.so
  under valgrind on the armv8-6a tune.
- linux-qcom-eliza: CONFIG_SW_SYNC, and KUnit with the dma-buf tests
  as modules (eliza-lab-igt.cfg), for IGT kms_atomic_interruptible and
  dmabuf. KUnit runs nothing unless its module is loaded.
- vulkan-samples: built for Wayland and installed with its assets and
  shaders in /opt/vulkan-samples (the samples load them from their
  working directory); the GPU suites run them under Weston.
- vulkan-sascha-samples: Sascha Willems' Vulkan examples (Wayland), with
  their shaders and Vulkan-Assets, binaries in /usr/libexec.
- vulkan-tools: with vkcube (oe-core builds it without), for the
  graphics plan's VKCube rows on Wayland and on Xwayland.
- linux-qcom-eliza: the iris decoder state and teardown fixes posted to
  linux-media on 2026-12-08 (0001-0007): buffers returned to vb2 when
  STREAMON fails, and a seek (OUTPUT restart) that aborts a pending
  source change or drain. Drop them when they land in qcom-next.
- linux-qcom-eliza: the iris timestamp metadata out-of-bounds fix
  (0008, posted to linux-media 2026-11-17, reviewed, not merged): with
  UBSAN_TRAP a capture buffer whose timestamp is not in the table, as
  after a seek, kills the iris interrupt thread and wedges the codec.
- linux-qcom-eliza: the hci_qca fix for a failed UART reopen (0009,
  bluetooth-next 45e28b01e4d0): without it a Bluetooth power-on that
  races a suspend oopses in hci_uart_flush.
- linux-qcom-eliza: ath12k reports an aborted scan before suspend
  (0010, posted to linux-wireless 2026-11-10, no review yet): without it a
  suspend during a scan warns on resume.
- linux-qcom-eliza: the iris decoder seek fixes (0011-0013, fix_dec_seek
  v3, posted to linux-media 2026-11-25, reviewed, not merged) and two
  patches of the iris drc-fixes series (0014-0015, 6/11 and 11/11, posted
  2026-11-25, no review yet; 0015 backported): without them a seek resends
  the input configuration and turns into a source change, HEVC 2160p
  fails with insufficient resources after a drain, and a seek during a
  drain returns a second LAST buffer that ends the stream.
- linux-qcom-eliza: msm hdmi no longer resets the PHY in hpd_enable while
  the output is on (0016, ours, not posted yet): without it every s2idle
  resume with an HDMI monitor leaves the display without vblanks.
- linux-qcom-eliza: dpu 10-bit YUV to RGB CSC scaled to full range (0017,
  ours, not posted yet): without it YUV white reaches the 10-bit mixer as
  1020 instead of 1023 and no YUV plane matches its RGB CRC.
- gstreamer1.0-plugins-good: the v4l2 buffer pool no longer resurrects
  capture buffers while streamoff returns them (not posted yet; GStreamer
  issues #4200 and #5434): without it a flushing seek can deadlock on the
  pool object lock, as SVI-079 does on VP9 480p.
- gstreamer1.0-plugins-good: v4l2 decoders accept any colorimetry on
  their coded input caps (backport of 8902a45b, in 1.28.9): without it a
  decoder refuses a stream whose colorimetry it did not probe, such as
  the 2:4:5:4 the Eliza encoder writes for BT.601 input.
- gstreamer1.0-plugins-good: v4l2 codec templates list the raw formats
  of every coded format (0003, ours, not posted yet): without it the
  probe sees only the driver's default coded format, so on Config 2 the
  HEVC, VP9 and AV1 decoders offer no P010 and a 10-bit decode to P010
  fails to link.
- gstreamer1.0-plugins-good: v4l2 decoders do not queue an AV1
  codec_data as the stream header (0004, ours, GStreamer issue #3051,
  not posted yet): without it the av1C record from a Matroska file is
  sent as frame 0, the decoder rejects it and the first picture is lost.
- iris-video-dlkm (Config 2): no NV21 on the eliza decoder (0010, ours,
  not posted yet): without it a decode to NV21, which GStreamer picks
  behind videoconvert, gets no pictures because the firmware discards
  them.
- iris-video-dlkm (Config 2): signal a decoder resolution change at once
  (0011, ours, not posted yet; fixes meta-qcom 0005): without it
  GStreamer stops at the first mid-stream resolution change, and a small
  stream whose first settings change keeps its size ends in a fatal
  firmware session error.
- iris-video-dlkm (Config 2): offer P010 for HEVC, VP9 and AV1 on the
  eliza decoder and encoder (0012, ours, not posted yet): without it a
  10-bit stream decodes only to the UBWC Q10C format and the HEVC
  encoder refuses linear 10-bit input.
- iris-video-dlkm (Config 2): return the queued buffers when stream on
  fails (0013, ours, not posted yet): without it every session the core
  refuses as overloaded trips the vb2_start_streaming WARN.
- iris-video-dlkm (Config 2): leave the vcodec GDSC in SW mode when the
  firmware already collapsed the core (0014, ours, not posted yet):
  without it every suspend to idle during playback ends in
  "video_cc_mvs0_gdsc status stuck at 'off'" at resume.
- audioreach-kernel: drop the audio memory fd entries of a removed
  device (not posted yet): without it closing the packet device after an
  ADSP restart oopses in msm_audio_mem_free.

## meta-qcom eliza/repro
qualcomm-linux/meta-qcom master 3fee3ada3c49 plus, in order: the
eliza-evk-emmc machine (meta-qcom PR 3382), the audioreach v1.0.5
topology sync (PR 3578), the Eliza open boot firmware machine and recipes
(TF-A, OP-TEE, U-Boot, BL2 signing classes), the oe-selftest argument fix
(PR 3500), the Hexagon DSP packaging series (PR 3227) with mahua, nord and
eliza, then the Eliza EVK commits: U-Boot fastboot fixes, the
linux-qcom-eliza kernel, the machine switch to it, iris_vpu Eliza support,
the AudioReach Eliza sound card, the PAL raw stream, kvmtool ARCH,
tee-supplicant storage, kgsl on open boot firmware, SuperSpeed fastboot,
fastboot getvar platform and unlocked, the kernel update to the OV9282
series and the IMX577 + OV9282 composite in the UKI.

## Kernel
linux-qcom-eliza builds github.com/EmbeddedAndroid/linux eliza/integration
(SRCREV in recipes-kernel/linux/linux-qcom-eliza_git.bb): qcom-next
qcom-next-7.3-20261031 (17bbb4b37bbc) with the meta-qcom linux-qcom-next
fixes, the Eliza EVK boot series, native HDMI, CAMSS with the IMX577
(CAM0) and OV9282 (CAM1) cameras and the q6apm audio fixes. The UKI
carries the eMMC EL2 IMX577 + OV9282 composite DTB. Config: the tree's defconfig, hardening.config,
prune.config and qcom.config, meta-qcom bsp-additions.cfg and
no-smccc-soc-id.cfg.

## Boot firmware
| component | source |
|---|---|
| TF-A BL2 + BL31 | github.com/EmbeddedAndroid/arm-trusted-firmware qcom/eliza-next a3ab19a9db87a7824092dd60b1789fa17772b4a8 |
| OP-TEE + TAs | github.com/EmbeddedAndroid/optee_os qcom/eliza-next 7a8e0bb1a05ac9b0172907d977981a8cf65f32d1 |
| U-Boot | github.com/qualcomm-linux/u-boot 0766fef311064ef58a78282fd92c1eed74aa494b + meta-qcom patches 0001-0024 |
| XBL and the other boot binaries | firmware-qcom-boot-eliza 00014 (docs/binaries.md) |
| CDT | firmware-qcom-cdt-eliza cq7790-evk_v1 (docs/binaries.md) |

BL2 must be QTI signed after the build: docs/signing.md.

## Replaced source
github.com/microsoft/onnxruntime (onnxruntime in both images, meta-ai
SRCREV_ort 8c546c37b43caaca1fa25db430dab94b901cf277) no longer answers;
kas/include/pins.yml maps it to github.com/ROCm/onnxruntime, whose
rel-1.26.0 branch carries that commit. The fetch checks the commit is
on that branch, so a rewrite of the fork branch breaks it.
