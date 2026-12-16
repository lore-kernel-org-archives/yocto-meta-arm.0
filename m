Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13192.1797435466920765767
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 07:37:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=OI7CciPs;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CF2A0143D
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:43 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 625F43F632
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797435466; bh=pGXpMq8LaRmN8sfTifz2Mai92fgV5AlAv8lCR1ZhE4A=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=OI7CciPsF8tqV++VUTCQfxkAV/ziwS2CZGJ/Dpb1tgpajLNdZKPG2WpOJPgLZAbSi
	 ns3btoxpvGGh15q1eKL24ecomBLiKAsnAocP7sMqifkAqJ8tTTw4nawL/8fUz5Wqt2
	 tJPJm1DSDuBmM1E3zbPjdg2MgMXFzzjw0triPs7U=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 5/5] arm-bsp/rdv2: share RDN2 firmware sources and patches
Date: Wed, 16 Dec 2026 10:37:44 -0500
Message-ID: <20261216153744.7328-5-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216153744.7328-1-jon.mason@arm.com>
References: <20261216153744.7328-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 15:37:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7244
Content-Type: text/plain; charset="utf-8"

TF-A, SCP and EDK2 build the RDN2 platform for RDV2. With the RDN2
recipes now using upstream sources, require their includes here.
Both machines share firmware revisions and the selected set: two
TF-A, 14 SCP, and 14 EDK2 patch files. No new patches are needed.

The shared path candidate counts are also the same: 58 of 70
fork-only TF-A commits, 28 of 89 SCP commits, 43 of 43 edk2 commits,
and 47 of 78 edk2-platforms commits.

Enable the RDV2 virtio RNG device and test now that the shared EDK2
ACPI tables describe it.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 meta-arm-bsp/conf/machine/rdv2.conf           |  3 +-
 .../scp-firmware/scp-firmware-rdv2.inc        | 15 +----
 .../trusted-firmware-a-rdv2.inc               | 55 +------------------
 .../recipes-bsp/uefi/edk2-firmware-rdv2.inc   | 22 +-------
 4 files changed, 10 insertions(+), 85 deletions(-)

diff --git a/meta-arm-bsp/conf/machine/rdv2.conf b/meta-arm-bsp/conf/mach=
ine/rdv2.conf
index 15be1ca48947..475eef4dea78 100644
--- a/meta-arm-bsp/conf/machine/rdv2.conf
+++ b/meta-arm-bsp/conf/machine/rdv2.conf
@@ -30,7 +30,7 @@ WKS_FILE_DEPENDS:append =3D " ${EXTRA_IMAGEDEPENDS}"
 TEST_TARGET =3D "OEFVPTarget"
 TEST_TARGET_IP =3D "127.0.0.1:2222"
 DEFAULT_TEST_SUITES:append =3D " fvp_boot fvp_devices"
-TEST_FVP_DEVICES ?=3D "cpu_hotplug rtc watchdog networking"
+TEST_FVP_DEVICES ?=3D "cpu_hotplug rtc watchdog networking virtiorng"
=20
 # FVP Config
 FVP_PROVIDER ?=3D "fvp-rdv2-native"
@@ -51,6 +51,7 @@ FVP_CONFIG[board.dram_size] ?=3D "0x200000000"
 FVP_CONFIG[board.virtio_net.enabled] ?=3D "1"
 FVP_CONFIG[board.virtio_net.hostbridge.userNetworking] ?=3D "1"
 FVP_CONFIG[board.virtio_net.hostbridge.userNetPorts] =3D "2222=3D22"
+FVP_CONFIG[board.virtio_rng.enabled] ?=3D "1"
 FVP_CONFIG[board.virtioblockdevice.image_path] ?=3D "${IMAGE_LINK_NAME}.=
wic"
=20
 FVP_CONSOLES[default] =3D "terminal_ns_uart_ap"
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdv2.inc =
b/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdv2.inc
index e36c7b60f407..e1b0d49fbdb6 100644
--- a/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdv2.inc
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdv2.inc
@@ -1,14 +1,5 @@
-# RD V2 specific SCP configurations and build instructions
+# rdv2 uses the rdn2 SCP platform and patch stack.
=20
-COMPATIBLE_MACHINE:rdv2 =3D "rdv2"
-SCP_PRODUCT_GROUP =3D "neoverse-rd"
-SCP_PLATFORM =3D "rdn2"
-
-EXTRA_OECMAKE +=3D "-D SCP_PLATFORM_VARIANT=3D0"
+require recipes-bsp/scp-firmware/scp-firmware-rdn2.inc
=20
-SCP_LOG_LEVEL =3D "DEBUG"
-
-SRC_URI_SCP_FIRMWARE =3D "gitsm://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware.git;protocol=3Dhttps"
-SRCBRANCH =3D "refinfra-bmc"
-# Use the RD-INFRA-2024.12.20 tag
-SRCREV  =3D "62bc3f079d1ae5780df1459d4c66de2dbee54359"
+COMPATIBLE_MACHINE:rdv2 =3D "rdv2"
diff --git a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware=
-a-rdv2.inc b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmwar=
e-a-rdv2.inc
index 408185e388a0..16fe557db4de 100644
--- a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-rdv2=
.inc
+++ b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-rdv2=
.inc
@@ -1,55 +1,4 @@
-# RD V2 specific TFA support
+# rdv2 uses the rdn2 TF-A platform and its downstream patches.
+require recipes-bsp/trusted-firmware-a/trusted-firmware-a-rdn2.inc
=20
 COMPATIBLE_MACHINE =3D "rdv2"
-TFA_PLATFORM       =3D "rdn2"
-TFA_BUILD_TARGET   =3D "all fip"
-TFA_INSTALL_TARGET =3D "bl1 fip"
-TFA_DEBUG          =3D "1"
-TFA_MBEDTLS        =3D "1"
-TFA_UBOOT          =3D "0"
-TFA_UEFI           =3D "1"
-
-EXTRA_OEMAKE +=3D "TRUSTED_BOARD_BOOT=3D1 GENERATE_COT=3D1 ARM_ROTPK_LOC=
ATION=3Ddevel_rsa \
-                     ROT_KEY=3Dplat/arm/board/common/rotpk/arm_rotprivk_=
rsa.pem"
-
-# If GENERATE_COT is set, then tf-a will try to use local poetry install
-# to run the python cot-dt2c command.  Disable the local poetry and use
-# the provided cot-dt2c.
-EXTRA_OEMAKE +=3D "POETRY=3D''"
-DEPENDS +=3D "cot-dt2c-native"
-
-SRC_URI_TRUSTED_FIRMWARE_A =3D "git://gitlab.arm.com/infra-solutions/ref=
erence-design/platsw/trusted-firmware-a.git;protocol=3Dhttps"
-SRCBRANCH =3D "refinfra"
-# SHA not in any branches.  so use RD-INFRA-2025.07.03
-SRCREV_tfa =3D "a4b376b128bb5b91771002f7808566f53c8d9f3a"
-
-# FIXME - hacking around using the 2.14 based recipe
-SRC_URI:remove =3D "file://0001-feat-build-add-HOSTLDFLAGS-to-pass-flags=
-to-host-lin.patch"
-LIC_FILES_CHKSUM:remove =3D "file://docs/license.rst;md5=3D6ed7bace7b0bc=
63021c6eba7b524039e"
-LIC_FILES_CHKSUM +=3D "file://docs/license.rst;md5=3D1118e32884721c0be33=
267bd7ae11130"
-
-# sub-directory in which mbedtls will be downloaded
-# Only needed for legacy versions, as v2.15.0 added this as a git submod=
ule
-TFA_MBEDTLS_DIR ?=3D "mbedtls"
-# This should be set to MBEDTLS download URL if MBEDTLS is needed
-SRC_URI_MBEDTLS ??=3D ""
-# This should be set to MBEDTLS LIC FILES checksum
-LIC_FILES_CHKSUM_MBEDTLS ??=3D ""
-# add MBEDTLS to our sources if activated
-SRC_URI:append =3D " ${@bb.utils.contains('TFA_MBEDTLS', '1', '${SRC_URI=
_MBEDTLS}', '', d)}"
-# Update license variables
-LICENSE:append =3D "${@bb.utils.contains('TFA_MBEDTLS', '1', ' AND Apach=
e-2.0', '', d)}"
-LIC_FILES_CHKSUM:append =3D "${@bb.utils.contains('TFA_MBEDTLS', '1', ' =
${LIC_FILES_CHKSUM_MBEDTLS}', '', d)}"
-# add mbed TLS to version
-SRCREV_FORMAT:append =3D "${@bb.utils.contains('TFA_MBEDTLS', '1', '_mbe=
dtls', '', d)}"
-
-# Handle MBEDTLS
-EXTRA_OEMAKE +=3D "${@bb.utils.contains('TFA_MBEDTLS', '1', 'MBEDTLS_DIR=
=3D${TFA_MBEDTLS_DIR}', '', d)}"
-
-# in TF-A src, docs/getting_started/prerequisites.rst lists the expected=
 version mbedtls
-# mbedtls-3.6.5
-SRCBRANCH_MBEDTLS =3D "mbedtls-3.6"
-SRC_URI_MBEDTLS =3D "gitsm://github.com/Mbed-TLS/mbedtls;name=3Dmbedtls;=
protocol=3Dhttps;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/mbedtls;branch=
=3D${SRCBRANCH_MBEDTLS}"
-SRCREV_mbedtls =3D "e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df"
-
-LIC_FILES_CHKSUM_MBEDTLS =3D "file://mbedtls/LICENSE;md5=3D379d5819937a6=
c2f1ef1630d341e026d"
diff --git a/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdv2.inc b/meta-=
arm-bsp/recipes-bsp/uefi/edk2-firmware-rdv2.inc
index 1eb56646e0ff..f9c14989b2dd 100644
--- a/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdv2.inc
+++ b/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdv2.inc
@@ -1,21 +1,5 @@
-# RD V2 specific EDK2 configurations
-EDK2_BUILD_RELEASE =3D "0"
-EDK2_PLATFORM      =3D "RdN2"
-EDK2_PLATFORM_DSC  =3D "Platform/ARM/SgiPkg/RdN2/RdN2.dsc"
-EDK2_BIN_NAME      =3D "BL33_AP_UEFI.fd"
+# rdv2 uses the rdn2 EDK2 platform and patch stack.
=20
-COMPATIBLE_MACHINE =3D "rdv2"
-
-SRC_URI_EDK2 =3D "gitsm://gitlab.arm.com/infra-solutions/reference-desig=
n/platsw/edk2.git;protocol=3Dhttps"
-SRC_URI_EDK2_PLATFORMS =3D "git://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/edk2-platforms.git;protocol=3Dhttps"
-
-FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files:"
-SRC_URI:append =3D " file://0001-Changes-in-acpica-20260408-are-now-caus=
ing-issues-wi.patch;patchdir=3Dedk2-platforms"
-SRC_URI:remove =3D "file://0001-DynamicTablesPkg-fix-SmbiosType2Genertor=
-build-failu.patch"
+require recipes-bsp/uefi/edk2-firmware-rdn2.inc
=20
-SRCBRANCH_edk2 =3D "refinfra"
-SRCBRANCH_edk2_platforms =3D "refinfra"
-
-# Use the RD-INFRA-2024.12.20 tag
-SRCREV_edk2           =3D "dd25905d63ec72d6e06804155fda1098d10da19e"
-SRCREV_edk2-platforms =3D "f6ed3b0f92eeaf380638f77d8b5ace805facb301"
+COMPATIBLE_MACHINE =3D "rdv2"
--=20
2.54.0 (Apple Git-157)

