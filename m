Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101207.1797345542602273837
 for <meta-arm@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 06:39:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=FvH5gstq;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B7C2143D
	for <meta-arm@lists.yoctoproject.org>; Tue, 15 Dec 2026 06:38:59 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A76CC3F628
	for <meta-arm@lists.yoctoproject.org>; Tue, 15 Dec 2026 06:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797345542; bh=EPE8OHKnqItwPjWU9hkQ8ZKhcOEADl9jl+H0ACMLivU=;
	h=From:To:Subject:Date:From;
	b=FvH5gstq1HvVjtjjDqqLwqHDl6kiSo2hMcHR7oHT3gvC/fVkIV1ZmMRsaDCloM4GN
	 i1EwB5W/ojftc3+Haws291AqPFynoGzKc9NJ7cArSy4UUpADffodVQxEkT14XBvfMP
	 A0SJUztynQFWIf2dxyiB1tkOagSlndcc2Zss310g=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH] Update for boolean type changes
Date: Tue, 15 Dec 2026 14:38:56 +0000
Message-ID: <20261215143856.2947281-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Tue, 15 Dec 2026 14:39:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7239
Content-Type: text/plain; charset="utf-8"

Bitbake now has native support for boolean types[1] which are used for a
number of task flags, and oe-core has started moving variables to
booleans instead of various strings[2].  Update meta-arm to follow.

[1] bitbake c65a1a3eb2 ("bitbake: Add native support for boolean types")
[2] eg oe-core 558ccd38387 ("classes/recipes: Use getBool() for
    GTKDOC_ENABLED, KERNEL_DEBUG, EXEWRAPPER_ENABLED")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ci/testimage.yml                                       |  6 +++---
 documentation/oeqa-fvp.md                              |  2 +-
 kas/corstone1000-image-configuration.yml               |  2 +-
 meta-arm-bsp/conf/machine/juno.conf                    |  2 +-
 meta-arm-bsp/conf/machine/sbsa-ref.conf                |  2 +-
 .../recipes-bsp/external-system/external-system_git.bb |  2 +-
 meta-arm-bsp/recipes-bsp/images/firmware-image-juno.bb |  8 ++++----
 .../external-arm-toolchain/arm-binary-toolchain.inc    |  2 +-
 meta-arm/conf/machine/qemuarm-secureboot.conf          |  2 +-
 meta-arm/conf/machine/qemuarm64-secureboot.conf        |  2 +-
 meta-arm/conf/multiconfig/firmware.conf                |  2 +-
 .../boot-wrapper-aarch64/boot-wrapper-aarch64_git.bb   |  4 ++--
 meta-arm/recipes-bsp/images/firmware-deploy-image.bb   |  6 +++---
 meta-arm/recipes-bsp/scp-firmware/scp-firmware.inc     |  2 +-
 .../trusted-firmware-a/tf-a-tests_2.14.0.bb            |  2 +-
 .../trusted-firmware-a/tf-a-tests_2.15.0.bb            |  2 +-
 .../trusted-firmware-a/trusted-firmware-a.inc          | 10 +++++-----
 .../trusted-firmware-m-scripts-native.inc              |  4 ++--
 .../trusted-firmware-m/trusted-firmware-m.inc          |  6 +++---
 meta-arm/recipes-bsp/uefi/edk2-firmware.inc            |  2 +-
 meta-arm/recipes-security/optee/optee-os.inc           |  8 ++++----
 21 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/ci/testimage.yml b/ci/testimage.yml
index fea713e0404..f1ecaef8c35 100644
--- a/ci/testimage.yml
+++ b/ci/testimage.yml
@@ -8,11 +8,11 @@ header:
 local_conf_header:
   testimage: |
     IMAGE_CLASSES +=3D "testimage"
-    TESTIMAGE_AUTO =3D "1"
+    TESTIMAGE_AUTO =3D True
     # Don't testimage initramfs
-    TESTIMAGE_AUTO:pn-core-image-initramfs-boot =3D "0"
+    TESTIMAGE_AUTO:pn-core-image-initramfs-boot =3D False
   kvm: |
-    QEMU_USE_KVM =3D ""
+    QEMU_USE_KVM =3D False
   slirp: |
     TEST_RUNQEMUPARAMS =3D "slirp"
   sshd: |
diff --git a/documentation/oeqa-fvp.md b/documentation/oeqa-fvp.md
index c66a9420dce..cbd16f3edef 100644
--- a/documentation/oeqa-fvp.md
+++ b/documentation/oeqa-fvp.md
@@ -2,7 +2,7 @@
=20
 OE-Core's [oeqa][OEQA] framework provides a method of performing runtime=
 tests on machines using the `testimage` Yocto task. meta-arm has good su=
pport for writing test cases against [Arm FVPs][FVP], meaning the [runfvp=
][RUNFVP] boot configuration can be re-used.
=20
-Tests can be configured to run automatically post-build by setting the v=
ariable `TESTIMAGE_AUTO=3D"1"`, e.g. in your Kas file or local.conf.
+Tests can be configured to run automatically post-build by setting the v=
ariable `TESTIMAGE_AUTO=3DTrue`, e.g. in your Kas file or local.conf.
=20
 meta-arm provides the OEFVPTarget which must be set up in the machine co=
nfiguration:
 ```
diff --git a/kas/corstone1000-image-configuration.yml b/kas/corstone1000-=
image-configuration.yml
index 5e0ad3e3cd5..b29b1297df0 100644
--- a/kas/corstone1000-image-configuration.yml
+++ b/kas/corstone1000-image-configuration.yml
@@ -14,7 +14,7 @@ local_conf_header:
=20
   initramfsetup: |
     # Telling the build system which image is responsible of the generat=
ion of the initramfs rootfs
-    INITRAMFS_IMAGE_BUNDLE:firmware =3D "1"
+    INITRAMFS_IMAGE_BUNDLE:firmware =3D True
     INITRAMFS_IMAGE:firmware ?=3D "corstone1000-recovery-image"
     IMAGE_FSTYPES:firmware:pn-corstone1000-recovery-image =3D "${INITRAM=
FS_FSTYPES}"
     IMAGE_NAME_SUFFIX:firmware =3D ""
diff --git a/meta-arm-bsp/conf/machine/juno.conf b/meta-arm-bsp/conf/mach=
ine/juno.conf
index 28a92371402..f31b7b33e95 100644
--- a/meta-arm-bsp/conf/machine/juno.conf
+++ b/meta-arm-bsp/conf/machine/juno.conf
@@ -25,6 +25,6 @@ EXTRA_IMAGEDEPENDS +=3D "trusted-firmware-a virtual/boo=
tloader firmware-image-juno
 # Juno u-boot configuration
 UBOOT_MACHINE =3D "vexpress_aemv8a_juno_defconfig"
=20
-INITRAMFS_IMAGE_BUNDLE ?=3D "1"
+INITRAMFS_IMAGE_BUNDLE ?=3D True
 INITRAMFS_IMAGE =3D "core-image-minimal"
 IMAGE_NAME_SUFFIX =3D ""
diff --git a/meta-arm-bsp/conf/machine/sbsa-ref.conf b/meta-arm-bsp/conf/=
machine/sbsa-ref.conf
index 96341f435b7..2a92d722d27 100644
--- a/meta-arm-bsp/conf/machine/sbsa-ref.conf
+++ b/meta-arm-bsp/conf/machine/sbsa-ref.conf
@@ -37,4 +37,4 @@ QB_OPT_APPEND =3D "-device usb-tablet -device usb-kbd -=
drive if=3Dpflash,format=3Draw,
 QB_SERIAL_OPT =3D "-device virtio-serial-pci -chardev null,id=3Dvirtcon =
-device virtconsole,chardev=3Dvirtcon"
 QB_TCPSERIAL_OPT =3D "-device virtio-serial-pci -chardev socket,id=3Dvir=
tcon,port=3D@PORT@,host=3D127.0.0.1 -device virtconsole,chardev=3Dvirtcon=
"
 # sbsa-ref is a true virtual machine so can't use KVM
-QEMU_USE_KVM =3D "0"
+QEMU_USE_KVM =3D False
diff --git a/meta-arm-bsp/recipes-bsp/external-system/external-system_git=
.bb b/meta-arm-bsp/recipes-bsp/external-system/external-system_git.bb
index 576bd50c184..f95b6928a53 100644
--- a/meta-arm-bsp/recipes-bsp/external-system/external-system_git.bb
+++ b/meta-arm-bsp/recipes-bsp/external-system/external-system_git.bb
@@ -22,7 +22,7 @@ PRODUCT =3D "corstone-1000"
=20
 B =3D "${WORKDIR}/build"
=20
-LDFLAGS[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
=20
 do_compile() {
     oe_runmake -C ${S} V=3Dy \
diff --git a/meta-arm-bsp/recipes-bsp/images/firmware-image-juno.bb b/met=
a-arm-bsp/recipes-bsp/images/firmware-image-juno.bb
index 5cd16ec507b..eeff64b2e8a 100644
--- a/meta-arm-bsp/recipes-bsp/images/firmware-image-juno.bb
+++ b/meta-arm-bsp/recipes-bsp/images/firmware-image-juno.bb
@@ -36,8 +36,8 @@ S =3D "${UNPACKDIR}"
=20
 inherit deploy nopackages
=20
-do_configure[noexec] =3D "1"
-do_compile[noexec] =3D "1"
+do_configure[noexec] =3D True
+do_compile[noexec] =3D True
=20
 # The ${D} is used as a temporary directory and we don't generate any
 # packages for this recipe.
@@ -103,7 +103,7 @@ do_install() {
=20
 do_deploy() {
     # To avoid dependency loop between firmware-image-juno:do_install
-    # and virtual/kernel:do_deploy when INITRAMFS_IMAGE_BUNDLE =3D "1",
+    # and virtual/kernel:do_deploy when INITRAMFS_IMAGE_BUNDLE =3D True,
     # we need to handle the kernel binaries copying in the do_deploy
     # task.
     for f in ${KERNEL_DEVICETREE}; do
@@ -111,7 +111,7 @@ do_deploy() {
             ${D}/${FIRMWARE_DIR}/SOFTWARE/
     done
=20
-    if [ "${INITRAMFS_IMAGE_BUNDLE}" -eq 1 ]; then
+    if [ "${INITRAMFS_IMAGE_BUNDLE}" -eq "True" ]; then
         cp -L -f ${DEPLOY_DIR_IMAGE}/Image.gz-initramfs-juno.bin \
             ${D}/${FIRMWARE_DIR}/SOFTWARE/Image
     else
diff --git a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/a=
rm-binary-toolchain.inc b/meta-arm-toolchain/recipes-devtools/external-ar=
m-toolchain/arm-binary-toolchain.inc
index e8982a4305c..a875ba5811b 100644
--- a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/arm-bina=
ry-toolchain.inc
+++ b/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/arm-bina=
ry-toolchain.inc
@@ -16,7 +16,7 @@ do_install() {
=20
 INSANE_SKIP:${PN} =3D "already-stripped libdir staticdev file-rdeps arch=
 dev-so"
=20
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_STRIP =3D "1"
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
diff --git a/meta-arm/conf/machine/qemuarm-secureboot.conf b/meta-arm/con=
f/machine/qemuarm-secureboot.conf
index abd4c50fc9f..c78732f22c5 100644
--- a/meta-arm/conf/machine/qemuarm-secureboot.conf
+++ b/meta-arm/conf/machine/qemuarm-secureboot.conf
@@ -3,7 +3,7 @@ MACHINEOVERRIDES =3D. "qemuarm:"
 require ${COREBASE}/meta/conf/machine/qemuarm.conf
=20
 # secure=3Don can't ever use KVM, so force it off
-QEMU_USE_KVM =3D ""
+QEMU_USE_KVM =3D False
=20
 QB_MACHINE =3D "-machine virt,highmem=3Doff,secure=3Don"
 QB_MEM =3D "-m 1024"
diff --git a/meta-arm/conf/machine/qemuarm64-secureboot.conf b/meta-arm/c=
onf/machine/qemuarm64-secureboot.conf
index 360d265e38f..035be51869c 100644
--- a/meta-arm/conf/machine/qemuarm64-secureboot.conf
+++ b/meta-arm/conf/machine/qemuarm64-secureboot.conf
@@ -5,7 +5,7 @@ require ${COREBASE}/meta/conf/machine/qemuarm64.conf
 KMACHINE =3D "qemuarm64"
=20
 # secure=3Don can't ever use KVM, so force it off
-QEMU_USE_KVM =3D ""
+QEMU_USE_KVM =3D False
=20
 QB_MACHINE =3D "-machine virt,secure=3Don,acpi=3Doff"
 QB_MEM =3D "-m 1024"
diff --git a/meta-arm/conf/multiconfig/firmware.conf b/meta-arm/conf/mult=
iconfig/firmware.conf
index 018c0deb81e..cdc98aad6c7 100644
--- a/meta-arm/conf/multiconfig/firmware.conf
+++ b/meta-arm/conf/multiconfig/firmware.conf
@@ -10,4 +10,4 @@ TCLIBC =3D "musl"
 IMAGE_CLASSES:remove =3D "testimage"
 IMAGE_FEATURES:remove =3D "ssh-server-dropbear"
 CORE_IMAGE_EXTRA_INSTALL:remove =3D "ssh-pregen-hostkeys"
-TESTIMAGE_AUTO =3D "0"
+TESTIMAGE_AUTO =3D False
diff --git a/meta-arm/recipes-bsp/boot-wrapper-aarch64/boot-wrapper-aarch=
64_git.bb b/meta-arm/recipes-bsp/boot-wrapper-aarch64/boot-wrapper-aarch6=
4_git.bb
index 7bbd0c3c9a5..b532aefa1eb 100644
--- a/meta-arm/recipes-bsp/boot-wrapper-aarch64/boot-wrapper-aarch64_git.=
bb
+++ b/meta-arm/recipes-bsp/boot-wrapper-aarch64/boot-wrapper-aarch64_git.=
bb
@@ -64,8 +64,8 @@ do_configure:prepend() {
     (cd ${S} && autoreconf -i || exit 1)
 }
=20
-do_compile[noexec] =3D "1"
-do_install[noexec] =3D "1"
+do_compile[noexec] =3D True
+do_install[noexec] =3D True
=20
 # We need the kernel to create an image
 do_deploy[depends] +=3D "virtual/kernel:do_deploy"
diff --git a/meta-arm/recipes-bsp/images/firmware-deploy-image.bb b/meta-=
arm/recipes-bsp/images/firmware-deploy-image.bb
index 85bdc9523ce..ffa4a87a33a 100644
--- a/meta-arm/recipes-bsp/images/firmware-deploy-image.bb
+++ b/meta-arm/recipes-bsp/images/firmware-deploy-image.bb
@@ -6,9 +6,9 @@ inherit deploy nopackages
=20
 PACKAGE_ARCH =3D "${MACHINE_ARCH}"
 COMPATIBLE_MACHINE ?=3D "invalid"
-do_configure[noexec] =3D "1"
-do_compile[noexec] =3D "1"
-do_install[noexec] =3D "1"
+do_configure[noexec] =3D True
+do_compile[noexec] =3D True
+do_install[noexec] =3D True
=20
 # Users of this recipe are expected to provide the list of firmware imag=
es
 # that need to be deployed by setting this variable.
diff --git a/meta-arm/recipes-bsp/scp-firmware/scp-firmware.inc b/meta-ar=
m/recipes-bsp/scp-firmware/scp-firmware.inc
index 495b0f29059..ae05eaa0510 100644
--- a/meta-arm/recipes-bsp/scp-firmware/scp-firmware.inc
+++ b/meta-arm/recipes-bsp/scp-firmware/scp-firmware.inc
@@ -38,7 +38,7 @@ COMPATIBLE_MACHINE ?=3D "invalid"
 export CFLAGS =3D "${DEBUG_PREFIX_MAP}"
 export ASMFLAGS =3D "${DEBUG_PREFIX_MAP}"
=20
-LDFLAGS[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
=20
 EXTRA_OECMAKE =3D "-D CMAKE_BUILD_TYPE=3D${CMAKE_BUILD_TYPE} \
                  -D SCP_LOG_LEVEL=3D${SCP_LOG_LEVEL} \
diff --git a/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.14.0.bb=
 b/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.14.0.bb
index e876bd1eaa9..80cb696f6fb 100644
--- a/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.14.0.bb
+++ b/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.14.0.bb
@@ -35,7 +35,7 @@ EXTRA_OEMAKE +=3D "BUILD_BASE=3D${B} PLAT=3D${TFA_PLATF=
ORM}"
 # Requires CROSS_COMPILE set by hand as there is no configure script
 export CROSS_COMPILE =3D "${TARGET_PREFIX}"
=20
-LDFLAGS[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
 do_compile() {
     oe_runmake -C ${S} tftf
 }
diff --git a/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.15.0.bb=
 b/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.15.0.bb
index 17951766e13..3c1b6919f37 100644
--- a/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.15.0.bb
+++ b/meta-arm/recipes-bsp/trusted-firmware-a/tf-a-tests_2.15.0.bb
@@ -35,7 +35,7 @@ EXTRA_OEMAKE +=3D "BUILD_BASE=3D${B} PLAT=3D${TFA_PLATF=
ORM}"
 # Requires CROSS_COMPILE set by hand as there is no configure script
 export CROSS_COMPILE =3D "${TARGET_PREFIX}"
=20
-LDFLAGS[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
 do_compile() {
     oe_runmake -C ${S} tftf
 }
diff --git a/meta-arm/recipes-bsp/trusted-firmware-a/trusted-firmware-a.i=
nc b/meta-arm/recipes-bsp/trusted-firmware-a/trusted-firmware-a.inc
index 9a2b741f335..db79c7c9aa0 100644
--- a/meta-arm/recipes-bsp/trusted-firmware-a/trusted-firmware-a.inc
+++ b/meta-arm/recipes-bsp/trusted-firmware-a/trusted-firmware-a.inc
@@ -70,13 +70,13 @@ TFA_INSTALL_SUFFIX ?=3D ""
 export CROSS_COMPILE =3D "${TARGET_PREFIX}"
=20
 # Let the Makefile handle setting up the CFLAGS and LDFLAGS as it is a s=
tandalone application
-CFLAGS[unexport] =3D "1"
-LDFLAGS[unexport] =3D "1"
-AS[unexport] =3D "1"
-LD[unexport] =3D "1"
+CFLAGS[unexport] =3D True
+LDFLAGS[unexport] =3D True
+AS[unexport] =3D True
+LD[unexport] =3D True
=20
 # No configure
-do_configure[noexec] =3D "1"
+do_configure[noexec] =3D True
=20
 # Baremetal, just need a compiler
 DEPENDS:remove =3D "virtual/${TARGET_PREFIX}compilerlibs virtual/libc"
diff --git a/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m-s=
cripts-native.inc b/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmw=
are-m-scripts-native.inc
index afe655f8451..44289a4e49a 100644
--- a/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m-scripts-=
native.inc
+++ b/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m-scripts-=
native.inc
@@ -14,8 +14,8 @@ RDEPENDS:${PN} =3D "\
     python3-click-native \
 "
=20
-do_configure[noexec] =3D "1"
-do_compile[noexec] =3D "1"
+do_configure[noexec] =3D True
+do_compile[noexec] =3D True
=20
 do_install() {
     install -d ${D}/${libdir}
diff --git a/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m.i=
nc b/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m.inc
index 979549db3c6..dff3014034d 100644
--- a/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m.inc
+++ b/meta-arm/recipes-bsp/trusted-firmware-m/trusted-firmware-m.inc
@@ -84,9 +84,9 @@ TFM_TESTS_DIR ?=3D "${S}/external/tf-m-tests"
=20
 export CMAKE_BUILD_PARALLEL_LEVEL =3D "${@oe.utils.parallel_make(d, Fals=
e)}"
=20
-AS[unexport] =3D "1"
-CC[unexport] =3D "1"
-LD[unexport] =3D "1"
+AS[unexport] =3D True
+CC[unexport] =3D True
+LD[unexport] =3D True
=20
 # python3-cryptography needs the legacy provider, so set OPENSSL_MODULES=
 to the
 # right path until this is relocated automatically.
diff --git a/meta-arm/recipes-bsp/uefi/edk2-firmware.inc b/meta-arm/recip=
es-bsp/uefi/edk2-firmware.inc
index e12a490fa01..c7e8311c508 100644
--- a/meta-arm/recipes-bsp/uefi/edk2-firmware.inc
+++ b/meta-arm/recipes-bsp/uefi/edk2-firmware.inc
@@ -61,7 +61,7 @@ inherit deploy
 S =3D "${UNPACKDIR}/edk2"
 B =3D "${WORKDIR}/build"
=20
-LDFLAGS[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
=20
 do_configure[cleandirs] +=3D "${B}"
=20
diff --git a/meta-arm/recipes-security/optee/optee-os.inc b/meta-arm/reci=
pes-security/optee/optee-os.inc
index b90e379a506..eb8737f0a83 100644
--- a/meta-arm/recipes-security/optee/optee-os.inc
+++ b/meta-arm/recipes-security/optee/optee-os.inc
@@ -50,10 +50,10 @@ CFG_IN_TREE_EARLY_TAS =3D ""
 EXTRA_OEMAKE +=3D "${@'EARLY_TA_PATHS=3D"' + d.getVar('EARLY_TA_PATHS') =
+ '"' if d.getVar('EARLY_TA_PATHS') else ''}"
 EXTRA_OEMAKE +=3D "${@'CFG_IN_TREE_EARLY_TAS=3D"' + d.getVar('CFG_IN_TRE=
E_EARLY_TAS') + '"' if d.getVar('CFG_IN_TREE_EARLY_TAS') else ''}"
=20
-LDFLAGS[unexport] =3D "1"
-CPPFLAGS[unexport] =3D "1"
-AS[unexport] =3D "1"
-LD[unexport] =3D "1"
+LDFLAGS[unexport] =3D True
+CPPFLAGS[unexport] =3D True
+AS[unexport] =3D True
+LD[unexport] =3D True
=20
 do_compile() {
     oe_runmake -C ${S} all
--=20
2.43.0

