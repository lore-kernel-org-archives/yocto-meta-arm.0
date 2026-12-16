Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13081.1797435466181230780
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 07:37:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=jAEwrh6z;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED5B11476
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:42 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 827CB3F871
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797435465; bh=MC9W96yuVeQ5cYmA1dUOtFT6uQ56KOXJtgfygsG3hGQ=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=jAEwrh6zd+sQZjeNBGpGJFe/jm1spX64aQsxg1+aiAyVki8DYLn7PKdmAltDLLFgA
	 26lSp+Nk6a9Ax2eVgDG/4og/w+5qm+lm44nnon4D9qK1bGos700k82P/lJB7orHPi2
	 Qyc7cg3x/wEWCTEspOCJYRX77Vp02uzES2ONhw1Q=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 2/5] arm-bsp/rdn2: use latest TF-A sources with downstream patches
Date: Wed, 16 Dec 2026 10:37:41 -0500
Message-ID: <20261216153744.7328-2-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216153744.7328-1-jon.mason@arm.com>
References: <20261216153744.7328-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 15:37:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7241
Content-Type: text/plain; charset="utf-8"

Previously, the RDN2 TF-A recipe used the Arm refinfra fork of the
TF-A sources. Switch to the upstream 2.15.0 recipe source and its
bundled Mbed TLS submodule, dropping the fork revision and legacy
Mbed TLS fetch and license overrides.

The fork has 70 commits absent from this upstream release; 58 touch
RDN2 or shared code and could warrant a port. Carry only two
patches for the current RDN2 boot path. The PCIe patch adds the
mmap property to the nontrusted firmware config. The SVE patch
saves context across world switches; adapt it to enable SVE in
both worlds under TF-A 2.15. Use host-poetry=3D'' with cot-dt2c-native
for the CoT build.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 .../files/rdn2/0001-rdn2-add-pcie-mmap.patch  | 82 +++++++++++++++++++
 .../rdn2/0002-rdn2-save-sve-context.patch     | 38 +++++++++
 .../trusted-firmware-a-rdn2.inc               | 47 ++---------
 3 files changed, 127 insertions(+), 40 deletions(-)
 create mode 100644 meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn=
2/0001-rdn2-add-pcie-mmap.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn=
2/0002-rdn2-save-sve-context.patch

diff --git a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn2/0001-=
rdn2-add-pcie-mmap.patch b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/fi=
les/rdn2/0001-rdn2-add-pcie-mmap.patch
new file mode 100644
index 000000000000..d12d4786841d
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn2/0001-rdn2-ad=
d-pcie-mmap.patch
@@ -0,0 +1,82 @@
+From 9bc8ee491401dfcf3e2d6e73bbdb0ed69e3ecfd3 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Wed, 27 Mar 2024 14:26:08 +0000
+Subject: [PATCH] feat(plat/arm/rdn2): Add a new property for PCIe in FDT
+
+Add a new property for PCIe region information.
+
+The property is formatted as follows
+struct pcie_rootport_mmio_mmap {
+	uint64_t ecam1.start;
+	uint64_t ecam1.size;
+	uint64_t mmiol.start;
+	uint64_t mmiol.size;
+	uint64_t mmioh.start;
+	uint64_t mmioh.size;
+	uint64_t bus.start;
+	uint64_t bus.size;
+	uint64_t base_interrupt_id;
+};
+
+struct pcie_rootbridge_config {
+	struct pcie_rootport_mmio_mmap mmap[number of rp];
+	uint64_t segment;
+	uint64_t hostbridge_id;
+	uint64_t translation;
+};
+
+The property region is pre-initialized to allocate a region equivalent
+to the sizeof(struct pcie_ecam_mmio_mmap) * (number of PCIE RPs)
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/trusted-firmware-a/-/commit/9bc8ee491401dfcf3e2d6e73bbdb=
0ed69e3ecfd3]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../platform/rdn2/fdts/rdn2_nt_fw_config.dts  | 34 +++++++++++++++++++
+ 1 file changed, 34 insertions(+)
+
+diff --git a/plat/arm/board/neoverse_rd/platform/rdn2/fdts/rdn2_nt_fw_co=
nfig.dts b/plat/arm/board/neoverse_rd/platform/rdn2/fdts/rdn2_nt_fw_confi=
g.dts
+index 8e5856560b7d..dd25fb5d1d51 100644
+--- a/plat/arm/board/neoverse_rd/platform/rdn2/fdts/rdn2_nt_fw_config.dt=
s
++++ b/plat/arm/board/neoverse_rd/platform/rdn2/fdts/rdn2_nt_fw_config.dt=
s
+@@ -39,5 +39,39 @@
+ 				     0x0 0x0
+ 				     0x0 0x0
+ 				     0x0 0x0>;
++		pcie-mmap =3D <0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
++			     0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0>;
+ 	};
+ };
diff --git a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn2/0002-=
rdn2-save-sve-context.patch b/meta-arm-bsp/recipes-bsp/trusted-firmware-a=
/files/rdn2/0002-rdn2-save-sve-context.patch
new file mode 100644
index 000000000000..bed4f298dd25
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/files/rdn2/0002-rdn2-sa=
ve-sve-context.patch
@@ -0,0 +1,38 @@
+From 5de0e3630875563083f3082a7ee7ec93d3c4824f Mon Sep 17 00:00:00 2001
+From: Rakshit Goyal <rakshit.goyal@arm.com>
+Date: Mon, 27 Jan 2025 11:55:57 +0000
+Subject: [PATCH] feat(rdn2): enable SVE in both worlds and save its cont=
ext
+
+Affected platforms: RD-N2, RD-V1, RD-V1-MC and their configurations
+
+Commit 4242262(feat(simd):add sve state to simd ctxt struct) introduced
+the CTX_INCLUDE_SVE_REGS build flag that needs to be set if SVE is
+enabled for more than one world. This allows SVE registers to be saved
+in context across Secure/Non-Secure world switch.
+
+TF-A 2.15 disables SVE in the Neoverse RD common makefile, so enable it
+for RDN2 alongside the context save flag.
+
+Signed-off-by: Rakshit Goyal <rakshit.goyal@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/trusted-firmware-a/-/commit/5de0e3630875563083f3082a7ee7=
ec93d3c4824f]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ plat/arm/board/neoverse_rd/platform/rdn2/platform.mk | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/plat/arm/board/neoverse_rd/platform/rdn2/platform.mk b/plat=
/arm/board/neoverse_rd/platform/rdn2/platform.mk
+index 421c14eaddfb..4a4ff6372719 100644
+--- a/plat/arm/board/neoverse_rd/platform/rdn2/platform.mk
++++ b/plat/arm/board/neoverse_rd/platform/rdn2/platform.mk
+@@ -115,6 +115,10 @@ override SPMD_SPM_AT_SEL2		:=3D 0
+=20
+ # FEAT_SVE related flags
+ override SVE_VECTOR_LEN			:=3D 128
++override ENABLE_SVE_FOR_NS		:=3D 2
++override ENABLE_SVE_FOR_SWD		:=3D 1
++override CTX_INCLUDE_SVE_REGS		:=3D 1
++
+ # Enable the flag since RD-N2 has a system level cache
+ NEOVERSE_Nx_EXTERNAL_LLC		:=3D	1
+=20
diff --git a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware=
-a-rdn2.inc b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmwar=
e-a-rdn2.inc
index c86d4a584ef9..1f0be35b6518 100644
--- a/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-rdn2=
.inc
+++ b/meta-arm-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-rdn2=
.inc
@@ -5,51 +5,18 @@ TFA_PLATFORM       =3D "rdn2"
 TFA_BUILD_TARGET   =3D "all fip"
 TFA_INSTALL_TARGET =3D "bl1 fip"
 TFA_DEBUG          =3D "1"
-TFA_MBEDTLS        =3D "1"
 TFA_UBOOT          =3D "0"
 TFA_UEFI           =3D "1"
=20
 EXTRA_OEMAKE +=3D "TRUSTED_BOARD_BOOT=3D1 GENERATE_COT=3D1 ARM_ROTPK_LOC=
ATION=3Ddevel_rsa \
                      ROT_KEY=3Dplat/arm/board/common/rotpk/arm_rotprivk_=
rsa.pem"
=20
-# If GENERATE_COT is set, then tf-a will try to use local poetry install
-# to run the python cot-dt2c command.  Disable the local poetry and use
-# the provided cot-dt2c.
-EXTRA_OEMAKE +=3D "POETRY=3D''"
+# Use the provided cot-dt2c instead of TF-A's Poetry environment.
+EXTRA_OEMAKE +=3D "host-poetry=3D''"
 DEPENDS +=3D "cot-dt2c-native"
=20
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
+FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files/rdn2:"
+SRC_URI +=3D " \
+    file://0001-rdn2-add-pcie-mmap.patch \
+    file://0002-rdn2-save-sve-context.patch \
+"
--=20
2.54.0 (Apple Git-157)

