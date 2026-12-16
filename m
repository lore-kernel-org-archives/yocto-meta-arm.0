Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13083.1797435466717598973
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 07:37:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=foss header.b=KXefVcBL;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8A82516F8
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:43 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 26B753F871
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797435466; bh=XpfHzkUOr3u5rsb68RZpPqxAkoZN/Ov+WO/WU0358Bo=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=KXefVcBLxJDCVy4oy1ImVeQcY8Ya+LHFZgwkxDe9vh0vp8cRsD/n84eyX5lom6AYu
	 dndWYzqr9vGnI3vMSvK1lpwSglX8GHw6Tt2B37m8n9ZU060O2nPIoedzrtHdglqWEI
	 eCHVt6QRIz+i1z5yctMXt1vgoLaSGCC3rpa4MM/U=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 4/5] arm-bsp/rdn2: use latest edk2 sources with downstream patches
Date: Wed, 16 Dec 2026 10:37:43 -0500
Message-ID: <20261216153744.7328-4-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216153744.7328-1-jon.mason@arm.com>
References: <20261216153744.7328-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 15:37:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7243
Content-Type: text/plain; charset="utf-8"

Previously, the RDN2 EDK2 recipe used the Arm refinfra forks of
edk2 and edk2-platforms. Switch both to the upstream 202608 recipe
revisions and retain the RdN2 build settings.

The forks have 43 edk2 and 78 edk2-platforms commits absent from
those upstream revisions. All 43 edk2 changes and 47 of the
edk2-platforms changes touch shared or RDN2 paths and could
warrant a port. Carry one edk2 patch, 11 edk2-platforms patches,
and two shared virtio patches: 14 patches for the current boot
and device path. The 11 include the existing ACPICA workaround.

The selected patches provide PCIe topology and ACPI table
generation, including SMMU and DMA helpers. Adapt the platform
PEI reader to the current FdtLib API and retain the QWord
translation support in edk2's AML updater. Allow the recipe's
SMBIOS build fix to apply.

Describe the virtio-net MMIO window and virtio RNG in ACPI, and
enable the virtio RNG FVP test for RDN2.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 meta-arm-bsp/conf/machine/rdn2.conf           |   3 +-
 .../uefi/edk2-firmware-rd-virtio.inc          |   8 +
 .../recipes-bsp/uefi/edk2-firmware-rdn2.inc   |  27 +-
 ...-describe-the-virtio-net-MMIO-window.patch |  40 +
 ...-describe-virtio-RNG-to-ACPI-systems.patch | 147 ++++
 ...a-20260408-are-now-causing-issues-wi.patch |   8 +-
 ...-retain-QWord-translation-for-PCIe-t.patch | 119 +++
 ...erate-pcie-rootbridge-topology-layou.patch | 441 +++++++++++
 ...Enable-auto-generation-of-PCIE-Table.patch | 683 ++++++++++++++++++
 ...-enable-autogeneration-of-iort-table.patch | 605 ++++++++++++++++
 ...ble-auto-generation-and-installation.patch | 283 ++++++++
 ...form-Sgi-Enable-PCIe-support-on-RdN2.patch |  72 ++
 ...tain-PCIe-enable-after-RdN2-includes.patch |  73 ++
 ...ogenerate-SoC-expansion-block-iort-t.patch | 442 ++++++++++++
 ...gi-define-SMMU-PCDs-for-dynamic-IORT.patch |  36 +
 ...-FdtLib-and-BaseMemoryLib-for-PCIe-t.patch |  48 ++
 ...-helper-macros-for-DMA-Named-Compone.patch | 178 +++++
 17 files changed, 3197 insertions(+), 16 deletions(-)
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rd-virtio.i=
nc
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/0001-Platform-Sgi-d=
escribe-the-virtio-net-MMIO-window.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/0002-Platform-Sgi-d=
escribe-virtio-RNG-to-ACPI-systems.patch
 rename meta-arm-bsp/recipes-bsp/uefi/files/{ =3D> rdn2}/0001-Changes-in-ac=
pica-20260408-are-now-causing-issues-wi.patch (79%)
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0001-DynamicTa=
blesPkg-retain-QWord-translation-for-PCIe-t.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0002-Platform-=
Sgi-generate-pcie-rootbridge-topology-layou.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0003-Platform-=
Sgi-Enable-auto-generation-of-PCIE-Table.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0004-Platform-=
Sgi-enable-autogeneration-of-iort-table.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0005-Platform-=
Sgi-Enable-auto-generation-and-installation.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0006-Platform-=
Sgi-Enable-PCIe-support-on-RdN2.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0007-Platform-=
Sgi-retain-PCIe-enable-after-RdN2-includes.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0008-Platform-=
Sgi-autogenerate-SoC-expansion-block-iort-t.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0009-Platform-=
Sgi-define-SMMU-PCDs-for-dynamic-IORT.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0010-Platform-=
Sgi-use-FdtLib-and-BaseMemoryLib-for-PCIe-t.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0011-Platform-=
Sgi-add-helper-macros-for-DMA-Named-Compone.patch

diff --git a/meta-arm-bsp/conf/machine/rdn2.conf b/meta-arm-bsp/conf/machin=
e/rdn2.conf
index 5459006c5080..6ed194af57d6 100644
--- a/meta-arm-bsp/conf/machine/rdn2.conf
+++ b/meta-arm-bsp/conf/machine/rdn2.conf
@@ -28,7 +28,7 @@ WKS_FILE_DEPENDS:append =3D " ${EXTRA_IMAGEDEPENDS}"
 TEST_TARGET =3D "OEFVPTarget"
 TEST_TARGET_IP =3D "127.0.0.1:2222"
 DEFAULT_TEST_SUITES:append =3D " fvp_boot fvp_devices"
-TEST_FVP_DEVICES ?=3D "cpu_hotplug rtc watchdog networking"
+TEST_FVP_DEVICES ?=3D "cpu_hotplug rtc watchdog networking virtiorng"
=20
 # FVP Config
 FVP_PROVIDER ?=3D "fvp-rdn2-native"
@@ -49,6 +49,7 @@ FVP_CONFIG[board.dram_size] ?=3D "0x200000000"
 FVP_CONFIG[board.virtio_net.enabled] ?=3D "1"
 FVP_CONFIG[board.virtio_net.hostbridge.userNetworking] ?=3D "1"
 FVP_CONFIG[board.virtio_net.hostbridge.userNetPorts] =3D "2222=3D22"
+FVP_CONFIG[board.virtio_rng.enabled] ?=3D "1"
 FVP_CONFIG[board.virtioblockdevice.image_path] ?=3D "${IMAGE_LINK_NAME}.wi=
c"
=20
 FVP_CONSOLES[default] =3D "terminal_ns_uart_ap"
diff --git a/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rd-virtio.inc b/me=
ta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rd-virtio.inc
new file mode 100644
index 000000000000..cc56a74a11d0
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rd-virtio.inc
@@ -0,0 +1,8 @@
+# Include from RD EDK2 machine configurations to describe the FVP
+# virtio-net and virtio RNG MMIO devices in ACPI for Linux enumeration.
+FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files:"
+
+SRC_URI:append =3D " \
+    file://0001-Platform-Sgi-describe-the-virtio-net-MMIO-window.patch;pat=
chdir=3Dedk2-platforms \
+    file://0002-Platform-Sgi-describe-virtio-RNG-to-ACPI-systems.patch;pat=
chdir=3Dedk2-platforms \
+"
diff --git a/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdn2.inc b/meta-ar=
m-bsp/recipes-bsp/uefi/edk2-firmware-rdn2.inc
index 898ce78df260..839f9989ba45 100644
--- a/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdn2.inc
+++ b/meta-arm-bsp/recipes-bsp/uefi/edk2-firmware-rdn2.inc
@@ -6,16 +6,21 @@ EDK2_BIN_NAME      =3D "BL33_AP_UEFI.fd"
=20
 COMPATIBLE_MACHINE =3D "rdn2"
=20
-SRC_URI_EDK2 =3D "gitsm://gitlab.arm.com/infra-solutions/reference-design/=
platsw/edk2.git;protocol=3Dhttps"
-SRC_URI_EDK2_PLATFORMS =3D "git://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms.git;protocol=3Dhttps"
+FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files/rdn2:"
=20
-FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files:"
-SRC_URI:append =3D " file://0001-Changes-in-acpica-20260408-are-now-causin=
g-issues-wi.patch;patchdir=3Dedk2-platforms"
-SRC_URI:remove =3D "file://0001-DynamicTablesPkg-fix-SmbiosType2Genertor-b=
uild-failu.patch"
+SRC_URI:append =3D " \
+    file://0001-DynamicTablesPkg-retain-QWord-translation-for-PCIe-t.patch=
 \
+    file://0001-Changes-in-acpica-20260408-are-now-causing-issues-wi.patch=
;patchdir=3Dedk2-platforms \
+    file://0002-Platform-Sgi-generate-pcie-rootbridge-topology-layou.patch=
;patchdir=3Dedk2-platforms \
+    file://0003-Platform-Sgi-Enable-auto-generation-of-PCIE-Table.patch;pa=
tchdir=3Dedk2-platforms \
+    file://0004-Platform-Sgi-enable-autogeneration-of-iort-table.patch;pat=
chdir=3Dedk2-platforms \
+    file://0005-Platform-Sgi-Enable-auto-generation-and-installation.patch=
;patchdir=3Dedk2-platforms \
+    file://0006-Platform-Sgi-Enable-PCIe-support-on-RdN2.patch;patchdir=3D=
edk2-platforms \
+    file://0007-Platform-Sgi-retain-PCIe-enable-after-RdN2-includes.patch;=
patchdir=3Dedk2-platforms \
+    file://0008-Platform-Sgi-autogenerate-SoC-expansion-block-iort-t.patch=
;patchdir=3Dedk2-platforms \
+    file://0009-Platform-Sgi-define-SMMU-PCDs-for-dynamic-IORT.patch;patch=
dir=3Dedk2-platforms \
+    file://0010-Platform-Sgi-use-FdtLib-and-BaseMemoryLib-for-PCIe-t.patch=
;patchdir=3Dedk2-platforms \
+    file://0011-Platform-Sgi-add-helper-macros-for-DMA-Named-Compone.patch=
;patchdir=3Dedk2-platforms \
+"
=20
-SRCBRANCH_edk2 =3D "refinfra"
-SRCBRANCH_edk2_platforms =3D "refinfra"
-
-# Use the RD-INFRA-2024.12.20 tag
-SRCREV_edk2           =3D "dd25905d63ec72d6e06804155fda1098d10da19e"
-SRCREV_edk2-platforms =3D "f6ed3b0f92eeaf380638f77d8b5ace805facb301"
+require recipes-bsp/uefi/edk2-firmware-rd-virtio.inc
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/0001-Platform-Sgi-describe=
-the-virtio-net-MMIO-window.patch b/meta-arm-bsp/recipes-bsp/uefi/files/000=
1-Platform-Sgi-describe-the-virtio-net-MMIO-window.patch
new file mode 100644
index 000000000000..382cefd596da
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/0001-Platform-Sgi-describe-the-vi=
rtio-net-MMIO-window.patch
@@ -0,0 +1,40 @@
+From fc145dfe7f73db7ccdadf0ffdba69cbfa935f957 Mon Sep 17 00:00:00 2001
+From: Jon Mason <jon.mason@arm.com>
+Date: Thu, 10 Dec 2026 17:31:52 +0000
+Subject: [PATCH] Platform/Sgi: describe the virtio-net MMIO window
+
+The ACPI virtio-net device uses PcdVirtioNetSize for its memory resource.
+Without a platform value, the PCD defaults to zero and Linux does not
+enumerate the network device, even when it is enabled in the FVP.
+
+Upstream-Status: Pending
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc | 1 +
+ Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc b/Platform/ARM/SgiP=
kg/SgiMemoryMap2.dsc.inc
+index 6c1bbc9b51..df9620c738 100644
+--- a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
+@@ -36,6 +36,7 @@
+ =0D
+   # Ethernet=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetBaseAddress|0x0C150000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioNetSize|0x10000=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt|460=0D
+ =0D
+   # Virtio P9=0D
+diff --git a/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc b/Platform/ARM/SgiP=
kg/SgiMemoryMap3.dsc.inc
+index 8ca72d1fcf..4fdabd8e43 100644
+--- a/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc
+@@ -28,6 +28,7 @@
+ =0D
+    # Ethernet=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetBaseAddress|0x0C150000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioNetSize|0x10000=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt|186=0D
+ =0D
+   # PL031 RealTimeClock=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/0002-Platform-Sgi-describe=
-virtio-RNG-to-ACPI-systems.patch b/meta-arm-bsp/recipes-bsp/uefi/files/000=
2-Platform-Sgi-describe-virtio-RNG-to-ACPI-systems.patch
new file mode 100644
index 000000000000..f88613937e84
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/0002-Platform-Sgi-describe-virtio=
-RNG-to-ACPI-systems.patch
@@ -0,0 +1,147 @@
+From df33fcaee6639485c6d1d4dd3e952524389dd456 Mon Sep 17 00:00:00 2001
+From: Jon Mason <jon.mason@arm.com>
+Date: Thu, 10 Dec 2026 17:31:52 +0000
+Subject: [PATCH] Platform/Sgi: describe virtio RNG to ACPI systems
+
+The reference design FVPs expose a virtio RNG at 0x0c140000. Add a
+platform SSDT so Linux can enumerate the device when the model enables it.
+
+Upstream-Status: Pending
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf  |  4 +++
+ .../ARM/SgiPkg/AcpiTables/RdV3AcpiTables.inf  |  4 +++
+ .../SgiPkg/AcpiTables/SsdtRosVirtioRng.asl    | 29 +++++++++++++++++++
+ Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc     |  5 ++++
+ Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc     |  5 ++++
+ Platform/ARM/SgiPkg/SgiPlatform.dec           |  5 ++++
+ 6 files changed, 52 insertions(+)
+ create mode 100644 Platform/ARM/SgiPkg/AcpiTables/SsdtRosVirtioRng.asl
+
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf b/Platform/=
ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+index 776b2af400..0b5dd2ec14 100644
+--- a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
++++ b/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+@@ -26,6 +26,7 @@
+   SsdtIoVirtSocExp.asl=0D
+   SsdtRos.asl=0D
+   SsdtRosVirtioP9.asl=0D
++  SsdtRosVirtioRng.asl=0D
+ =0D
+ [Packages]=0D
+   ArmPkg/ArmPkg.dec=0D
+@@ -79,6 +80,9 @@
+   gArmSgiTokenSpaceGuid.PcdVirtioNetBaseAddress=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetSize=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngBaseAddress=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngSize=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngInterrupt=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9BaseAddress=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Size=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Interrupt=0D
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/RdV3AcpiTables.inf b/Platform/=
ARM/SgiPkg/AcpiTables/RdV3AcpiTables.inf
+index afb25a52af..5f62b5e2db 100644
+--- a/Platform/ARM/SgiPkg/AcpiTables/RdV3AcpiTables.inf
++++ b/Platform/ARM/SgiPkg/AcpiTables/RdV3AcpiTables.inf
+@@ -25,6 +25,7 @@
+   SsdtEvents.asl=0D
+   SsdtRos.asl=0D
+   SsdtRosVirtioP9.asl=0D
++  SsdtRosVirtioRng.asl=0D
+ =0D
+ [Packages]=0D
+   ArmPkg/ArmPkg.dec=0D
+@@ -63,6 +64,9 @@
+   gArmSgiTokenSpaceGuid.PcdVirtioNetBaseAddress=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetSize=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngBaseAddress=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngSize=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngInterrupt=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9BaseAddress=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Size=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Interrupt=0D
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/SsdtRosVirtioRng.asl b/Platfor=
m/ARM/SgiPkg/AcpiTables/SsdtRosVirtioRng.asl
+new file mode 100644
+index 0000000000..9e1f4a9ecd
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/AcpiTables/SsdtRosVirtioRng.asl
+@@ -0,0 +1,29 @@
++/** @file
++  ACPI description of the reference design FVP virtio RNG.
++
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++**/
++
++#include "SgiAcpiHeader.h"
++#include "SgiPlatform.h"
++
++DefinitionBlock ("SsdtRosVirtioRng.aml", "SSDT", 2, "ARMLTD", "ARMSGI",
++                 EFI_ACPI_ARM_OEM_REVISION) {
++  Scope (_SB) {
++    Device (VR03) {
++      Name (_HID, "LNRO0005")
++      Name (_UID, 3)
++      Name (_CCA, 1)
++      Name (_CRS, ResourceTemplate () {
++        Memory32Fixed (
++          ReadWrite,
++          FixedPcdGet32 (PcdVirtioRngBaseAddress),
++          FixedPcdGet32 (PcdVirtioRngSize)
++        )
++        Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) {
++          FixedPcdGet32 (PcdVirtioRngInterrupt)
++        }
++      })
++    }
++  }
++}
+diff --git a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc b/Platform/ARM/SgiP=
kg/SgiMemoryMap2.dsc.inc
+index df9620c738..385b82fb3a 100644
+--- a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
+@@ -39,6 +39,11 @@
+   gArmSgiTokenSpaceGuid.PcdVirtioNetSize|0x10000=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt|460=0D
+ =0D
++  # Virtio RNG=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngBaseAddress|0x0C140000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngSize|0x10000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngInterrupt|462=0D
++=0D
+   # Virtio P9=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9BaseAddress|0x0C190000=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Size|0x10000=0D
+diff --git a/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc b/Platform/ARM/SgiP=
kg/SgiMemoryMap3.dsc.inc
+index 4fdabd8e43..3fe7d4a7d8 100644
+--- a/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiMemoryMap3.dsc.inc
+@@ -31,6 +31,11 @@
+   gArmSgiTokenSpaceGuid.PcdVirtioNetSize|0x10000=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt|186=0D
+ =0D
++  # Virtio RNG=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngBaseAddress|0x0C140000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngSize|0x10000=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngInterrupt|188=0D
++=0D
+   # PL031 RealTimeClock=0D
+   gArmPlatformTokenSpaceGuid.PcdPL031RtcBase|0x0C170000=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.dec b/Platform/ARM/SgiPkg/Sgi=
Platform.dec
+index 8662746013..cf7d853a6b 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.dec
++++ b/Platform/ARM/SgiPkg/SgiPlatform.dec
+@@ -51,6 +51,11 @@
+   gArmSgiTokenSpaceGuid.PcdVirtioNetSize|0x00000000|UINT32|0x00000008=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioNetInterrupt|0x00000000|UINT32|0x0000000=
9=0D
+ =0D
++  # Virtio RNG=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngBaseAddress|0x00000000|UINT32|0x00001=
030=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngSize|0x00000000|UINT32|0x00001031=0D
++  gArmSgiTokenSpaceGuid.PcdVirtioRngInterrupt|0x00000000|UINT32|0x0000103=
2=0D
++=0D
+   # Virtio P9=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9BaseAddress|0x00000000|UINT32|0x000000=
28=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioP9Size|0x00000000|UINT32|0x00000029=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/0001-Changes-in-acpica-202=
60408-are-now-causing-issues-wi.patch b/meta-arm-bsp/recipes-bsp/uefi/files=
/rdn2/0001-Changes-in-acpica-20260408-are-now-causing-issues-wi.patch
similarity index 79%
rename from meta-arm-bsp/recipes-bsp/uefi/files/0001-Changes-in-acpica-2026=
0408-are-now-causing-issues-wi.patch
rename to meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0001-Changes-in-acpica-2=
0260408-are-now-causing-issues-wi.patch
index 942c6a163838..ec82fb9e2ab7 100644
--- a/meta-arm-bsp/recipes-bsp/uefi/files/0001-Changes-in-acpica-20260408-a=
re-now-causing-issues-wi.patch
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0001-Changes-in-acpica-20260=
408-are-now-causing-issues-wi.patch
@@ -1,8 +1,8 @@
-From 5929e3d0b92d6ae72b2c7c79ca1543d4c2e23e98 Mon Sep 17 00:00:00 2001
+From 41b53d4c297583606befdda6379af0056dbdd832 Mon Sep 17 00:00:00 2001
 From: Jon Mason <jon.mason@arm.com>
 Date: Mon, 4 May 2026 14:40:05 -0400
-Subject: [PATCH] Changes in acpica 20260408 are now causing issues with the
- Printf in SsdrEvents.asl.  Since this is probably for debug, remove it.
+Subject: [PATCH] Changes in acpica 20260408 are now causing issues with
+ the Printf in SsdrEvents.asl. Since this is probably for debug, remove it.
=20
 Upstream-Status: Inappropriate
 Signed-off-by: Jon Mason <jon.mason@arm.com>
@@ -11,7 +11,7 @@ Signed-off-by: Jon Mason <jon.mason@arm.com>
  1 file changed, 1 deletion(-)
=20
 diff --git a/Platform/ARM/SgiPkg/AcpiTables/SsdtEvents.asl b/Platform/ARM/=
SgiPkg/AcpiTables/SsdtEvents.asl
-index 58efe62c93ea..61489513f61b 100644
+index 58efe62c93..61489513f6 100644
 --- a/Platform/ARM/SgiPkg/AcpiTables/SsdtEvents.asl
 +++ b/Platform/ARM/SgiPkg/AcpiTables/SsdtEvents.asl
 @@ -56,7 +56,6 @@ DefinitionBlock("SsdtEvent.aml", "SSDT", 2, "ARMLTD", "A=
RMSGI", EFI_ACPI_ARM_OEM
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0001-DynamicTablesPkg=
-retain-QWord-translation-for-PCIe-t.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0001-DynamicTablesPkg-retain-QWord-translation-for-PCIe-t.patch
new file mode 100644
index 000000000000..0d52f08e2c45
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0001-DynamicTablesPkg-retain=
-QWord-translation-for-PCIe-t.patch
@@ -0,0 +1,119 @@
+From 05161c8c32cf8a670159dba0acdae94bd1629e13 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Mon, 20 Sep 2021 22:17:29 +0100
+Subject: [PATCH] DynamicTablesPkg: retain QWord translation for PCIe
+ tables
+
+Carry QWord translation offset support from the refinfra tree into the
+current AML resource updater. Pass zero from existing upstream callers
+so their resource descriptors keep the same translation.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: Ic7fc51d04690449209182452ce1f7fa7b83da318
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2/-/commit/5660c6522cd18fad71d36f1d77e07a7720ae8682]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ DynamicTablesPkg/Include/Library/AmlLib/AmlLib.h            | 4 +++-
+ .../Acpi/Arm/AcpiSsdtCmn600LibArm/SsdtCmn600Generator.c     | 6 ++++--
+ .../Library/Common/AmlLib/Api/AmlResourceDataApi.c          | 4 +++-
+ .../Common/SsdtSerialPortFixupLib/SsdtSerialPortFixupLib.c  | 3 ++-
+ .../Library/Common/Tpm2DeviceTableLib/Tpm2DeviceTableLib.c  | 3 ++-
+ 5 files changed, 14 insertions(+), 6 deletions(-)
+
+diff --git a/DynamicTablesPkg/Include/Library/AmlLib/AmlLib.h b/DynamicTab=
lesPkg/Include/Library/AmlLib/AmlLib.h
+index cea78d419242..52edcf1cc892 100644
+--- a/DynamicTablesPkg/Include/Library/AmlLib/AmlLib.h
++++ b/DynamicTablesPkg/Include/Library/AmlLib/AmlLib.h
+@@ -588,6 +588,7 @@ AmlUpdateRdWord (
+                                    node.=0D
+   @param  [in] BaseAddress         Base address.=0D
+   @param  [in] BaseAddressLength   Base address length.=0D
++  @param  [in] AddrTranslationOffset  Address translation offset.=0D
+ =0D
+   @retval  EFI_SUCCESS            The function completed successfully.=0D
+   @retval  EFI_INVALID_PARAMETER  Invalid parameter.=0D
+@@ -598,7 +599,8 @@ EFIAPI
+ AmlUpdateRdQWord (=0D
+   IN  AML_DATA_NODE_HANDLE  QWordRdNode,=0D
+   IN  UINT64                BaseAddress,=0D
+-  IN  UINT64                BaseAddressLength=0D
++  IN  UINT64                BaseAddressLength,=0D
++  IN  UINT64                AddrTranslationOffset=0D
+   );=0D
+ =0D
+ /** Code generation for the "DWordIO ()" ASL function.=0D
+diff --git a/DynamicTablesPkg/Library/Acpi/Arm/AcpiSsdtCmn600LibArm/SsdtCm=
n600Generator.c b/DynamicTablesPkg/Library/Acpi/Arm/AcpiSsdtCmn600LibArm/Ss=
dtCmn600Generator.c
+index 3585a53a9d96..48f847d73ff4 100644
+--- a/DynamicTablesPkg/Library/Acpi/Arm/AcpiSsdtCmn600LibArm/SsdtCmn600Gen=
erator.c
++++ b/DynamicTablesPkg/Library/Acpi/Arm/AcpiSsdtCmn600LibArm/SsdtCmn600Gen=
erator.c
+@@ -305,7 +305,8 @@ FixupCmn600Info (
+   Status =3D AmlUpdateRdQWord (=0D
+              CmnPeriphBaseRdNode,=0D
+              Cmn600Info->PeriphBaseAddress,=0D
+-             Cmn600Info->PeriphBaseAddressLength=0D
++             Cmn600Info->PeriphBaseAddressLength,=0D
++             0=0D
+              );=0D
+   if (EFI_ERROR (Status)) {=0D
+     goto error_handler;=0D
+@@ -331,7 +332,8 @@ FixupCmn600Info (
+   Status =3D AmlUpdateRdQWord (=0D
+              CmnRootNodeBaseRdNode,=0D
+              Cmn600Info->RootNodeBaseAddress,=0D
+-             ROOTNODEBASE_ADDRESS_LENGTH=0D
++             ROOTNODEBASE_ADDRESS_LENGTH,=0D
++             0=0D
+              );=0D
+   if (EFI_ERROR (Status)) {=0D
+     goto error_handler;=0D
+diff --git a/DynamicTablesPkg/Library/Common/AmlLib/Api/AmlResourceDataApi=
.c b/DynamicTablesPkg/Library/Common/AmlLib/Api/AmlResourceDataApi.c
+index 5f994be09064..25baa83c231d 100644
+--- a/DynamicTablesPkg/Library/Common/AmlLib/Api/AmlResourceDataApi.c
++++ b/DynamicTablesPkg/Library/Common/AmlLib/Api/AmlResourceDataApi.c
+@@ -260,7 +260,8 @@ EFIAPI
+ AmlUpdateRdQWord (=0D
+   IN  AML_DATA_NODE_HANDLE  QWordRdNode,=0D
+   IN  UINT64                BaseAddress,=0D
+-  IN  UINT64                BaseAddressLength=0D
++  IN  UINT64                BaseAddressLength,=0D
++  IN  UINT64                AddrTranslationOffset=0D
+   )=0D
+ {=0D
+   EFI_STATUS                               Status;=0D
+@@ -319,6 +320,7 @@ AmlUpdateRdQWord (
+   RdQWord->AddrRangeMin =3D BaseAddress;=0D
+   RdQWord->AddrRangeMax =3D BaseAddress + BaseAddressLength - 1;=0D
+   RdQWord->AddrLen      =3D BaseAddressLength;=0D
++  RdQWord->AddrTranslationOffset =3D AddrTranslationOffset;=0D
+ =0D
+   Status =3D CheckAddressSpaceFields (=0D
+              IS_RD_ADDR_MIN_FIXED (RdQWord->GenFlag),=0D
+diff --git a/DynamicTablesPkg/Library/Common/SsdtSerialPortFixupLib/SsdtSe=
rialPortFixupLib.c b/DynamicTablesPkg/Library/Common/SsdtSerialPortFixupLib=
/SsdtSerialPortFixupLib.c
+index fd4d4a7dddd0..57592793e34d 100644
+--- a/DynamicTablesPkg/Library/Common/SsdtSerialPortFixupLib/SsdtSerialPor=
tFixupLib.c
++++ b/DynamicTablesPkg/Library/Common/SsdtSerialPortFixupLib/SsdtSerialPor=
tFixupLib.c
+@@ -323,7 +323,8 @@ FixupCrs (
+              QWordRdNode,=0D
+              SerialPortInfo->BaseAddress,=0D
+              ((SerialPortInfo->BaseAddressLength < MIN_UART_ADDRESS_LENGT=
H) ?=0D
+-              MIN_UART_ADDRESS_LENGTH : SerialPortInfo->BaseAddressLength=
)=0D
++              MIN_UART_ADDRESS_LENGTH : SerialPortInfo->BaseAddressLength=
),=0D
++             0=0D
+              );=0D
+   if (EFI_ERROR (Status)) {=0D
+     return Status;=0D
+diff --git a/DynamicTablesPkg/Library/Common/Tpm2DeviceTableLib/Tpm2Device=
TableLib.c b/DynamicTablesPkg/Library/Common/Tpm2DeviceTableLib/Tpm2DeviceT=
ableLib.c
+index 49a40f1c7816..8ff6aa05c849 100644
+--- a/DynamicTablesPkg/Library/Common/Tpm2DeviceTableLib/Tpm2DeviceTableLi=
b.c
++++ b/DynamicTablesPkg/Library/Common/Tpm2DeviceTableLib/Tpm2DeviceTableLi=
b.c
+@@ -149,7 +149,8 @@ FixupTpm2DeviceCrs (
+   Status =3D AmlUpdateRdQWord (=0D
+              QWordRdNode,=0D
+              TpmDevInfo->Tpm2DeviceBaseAddress,=0D
+-             TpmDevInfo->Tpm2DeviceSize=0D
++             TpmDevInfo->Tpm2DeviceSize,=0D
++             0=0D
+              );=0D
+   if (EFI_ERROR (Status)) {=0D
+     return Status;=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0002-Platform-Sgi-gen=
erate-pcie-rootbridge-topology-layou.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0002-Platform-Sgi-generate-pcie-rootbridge-topology-layou.patch
new file mode 100644
index 000000000000..1ee6916bd7dd
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0002-Platform-Sgi-generate-p=
cie-rootbridge-topology-layou.patch
@@ -0,0 +1,441 @@
+From a056816b5a8976757bdbb6fdefa106a7974b5243 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 28 Oct 2021 13:41:01 +0100
+Subject: [PATCH] Platform/Sgi: generate pcie rootbridge topology layout
+ dynamically
+
+Add support to generate RootBridge layout dynamically from the topology
+information passed to UEFI. Use a template to generate the basic layout
+of the topology and then use the topology information to update
+PcieHostBridgeLib specific datastructure.
+
+This file is share by all the platforms on Sgi platforms, add a Pcd flag
+to enable or disable this feature for the plarforms which does not use
+this feature.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: I39d64bf56048e3509f379c6e22514fe12898b2c3
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/eaef2c62b47dbed387b2455f642ed0e0b425=
dbe1]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/Include/SgiPlatform.h     |  42 ++++
+ .../PciHostBridgeLib/PciHostBridgeLib.c       | 217 +++++++++++++++++-
+ .../PciHostBridgeLib/PciHostBridgeLib.inf     |   6 +
+ .../Library/SgiPlatformPei/SgiPlatformPei.inf |   1 +
+ .../Library/SgiPlatformPei/SgiPlatformPeim.c  |  23 ++
+ Platform/ARM/SgiPkg/SgiPlatform.dec           |   5 +-
+ 6 files changed, 290 insertions(+), 4 deletions(-)
+
+diff --git a/Platform/ARM/SgiPkg/Include/SgiPlatform.h b/Platform/ARM/SgiP=
kg/Include/SgiPlatform.h
+index 3465001e2e..8497f92615 100644
+--- a/Platform/ARM/SgiPkg/Include/SgiPlatform.h
++++ b/Platform/ARM/SgiPkg/Include/SgiPlatform.h
+@@ -90,6 +90,48 @@
+ #define DRAM_BLOCK2_BASE(ChipId) \=0D
+           (FixedPcdGet64(PcdDramBlock2AddrChip##ChipId))=0D
+ =0D
++// Base address of the DRAM2 block in a remote chip=0D
++#define DRAM_BLOCK2_BASE_REMOTE(ChipId) \=0D
++          (SGI_REMOTE_CHIP_MEM_OFFSET (ChipId) + FixedPcdGet64 (PcdDramBl=
ock2Base))=0D
++=0D
++/************************************************************************=
******=0D
++// PCI data layout=0D
++*************************************************************************=
******/=0D
++=0D
++typedef struct {=0D
++  UINT64 Address;=0D
++  UINT64 Size;=0D
++} SGI_PCIE_CARVEOUT;=0D
++=0D
++typedef struct {=0D
++  SGI_PCIE_CARVEOUT Ecam;=0D
++  SGI_PCIE_CARVEOUT MmioL;=0D
++  SGI_PCIE_CARVEOUT MmioH;=0D
++  SGI_PCIE_CARVEOUT Bus;=0D
++  UINT64 BaseInterruptId;=0D
++} SGI_PCIE_DEVICE;=0D
++=0D
++typedef struct {=0D
++  UINT64 HostbridgeId;=0D
++  UINT64 Segment;=0D
++  UINT64 Translation;=0D
++  UINT64 SmmuBase;=0D
++  UINT64 Count;=0D
++  SGI_PCIE_DEVICE RootPorts[];=0D
++} SGI_PCIE_IO_BLOCK;=0D
++=0D
++typedef struct {=0D
++  UINT64 BlockCount;=0D
++  UINT64 TableSize;=0D
++  SGI_PCIE_IO_BLOCK IoBlocks[];=0D
++} SGI_PCIE_IO_BLOCK_LIST;=0D
++=0D
++// List of isolated CPUs MPID=0D
++typedef struct {=0D
++  UINT64  Count;                // Number of elements present in the list=
=0D
++  UINT64  Mpid[];               // List containing isolated CPU MPIDs=0D
++} SGI_ISOLATED_CPU_LIST;=0D
++=0D
+ // ARM platform description data.=0D
+ typedef struct {=0D
+   UINTN  PlatformId;=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib=
.c b/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.c
+index e53aab58f8..4bb236dc6e 100644
+--- a/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.c
++++ b/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.c
+@@ -8,19 +8,25 @@
+ **/=0D
+ =0D
+ #include <PiDxe.h>=0D
++#include <Library/BaseMemoryLib.h>=0D
+ #include <Library/DebugLib.h>=0D
+ #include <Library/DevicePathLib.h>=0D
++#include <Library/HobLib.h>=0D
+ #include <Library/MemoryAllocationLib.h>=0D
+ #include <Library/PcdLib.h>=0D
+ #include <Library/PciHostBridgeLib.h>=0D
+ #include <Protocol/PciHostBridgeResourceAllocation.h>=0D
+ #include <Protocol/PciRootBridgeIo.h>=0D
+ =0D
++#include <SgiPlatform.h>=0D
++=0D
+ GLOBAL_REMOVE_IF_UNREFERENCED=0D
+ STATIC CHAR16 CONST * CONST mPciHostBridgeLibAcpiAddressSpaceTypeStr[] =
=3D {=0D
+   L"Mem", L"I/O", L"Bus"=0D
+ };=0D
+ =0D
++STATIC BOOLEAN DynamicTableGenerationEnabled;=0D
++=0D
+ #pragma pack(1)=0D
+ typedef struct {=0D
+   ACPI_HID_DEVICE_PATH     AcpiDevicePath;=0D
+@@ -89,6 +95,189 @@ STATIC PCI_ROOT_BRIDGE mPciRootBridge[] =3D {
+   },=0D
+ };=0D
+ =0D
++STATIC PCI_ROOT_BRIDGE mRootBridgeTemplate[] =3D {=0D
++  {=0D
++    0,                                              // Segment=0D
++    0,                                              // Supports=0D
++    0,                                              // Attributes=0D
++    TRUE,                                           // DmaAbove4G=0D
++    FALSE,                                          // NoExtendedConfigSp=
ace=0D
++    FALSE,                                          // ResourceAssigned=0D
++    EFI_PCI_HOST_BRIDGE_COMBINE_MEM_PMEM |          // AllocationAttribut=
es=0D
++    EFI_PCI_HOST_BRIDGE_MEM64_DECODE,=0D
++    {=0D
++      // Bus=0D
++      0,=0D
++      0,=0D
++    }, {=0D
++      // Io=0D
++      0,=0D
++      0,=0D
++      0,=0D
++    }, {=0D
++      // Mem=0D
++      MAX_UINT64,=0D
++      0,=0D
++      0,=0D
++    }, {=0D
++      // MemAbove4G=0D
++      MAX_UINT64,=0D
++      0,=0D
++      0,=0D
++    }, {=0D
++      // PMem=0D
++      MAX_UINT64,=0D
++      0=0D
++    }, {=0D
++      // PMemAbove4G=0D
++      MAX_UINT64,=0D
++      0,=0D
++      0,=0D
++    },=0D
++    (EFI_DEVICE_PATH_PROTOCOL *)&mEfiPciRootBridgeDevicePath=0D
++  }=0D
++};=0D
++=0D
++STATIC=0D
++UINT8=0D
++GetPcieRootPortCount(=0D
++    SGI_PCIE_IO_BLOCK_LIST *IoBlockList=0D
++)=0D
++{=0D
++  SGI_PCIE_IO_BLOCK *IoBlock;=0D
++  SGI_PCIE_DEVICE *RootPorts;=0D
++  UINTN Count =3D 0;=0D
++  UINTN LoopRootPort;=0D
++  UINTN LoopIoBlock;=0D
++=0D
++  IoBlock =3D IoBlockList->IoBlocks;=0D
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {=0D
++    // EDK2 Supports only one segment.=0D
++    if (IoBlock->Segment =3D=3D 0) {=0D
++      RootPorts =3D IoBlock->RootPorts;=0D
++      for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {=0D
++        if (RootPorts[LoopRootPort].Ecam.Size !=3D 0) {=0D
++          Count++;=0D
++        }=0D
++      }=0D
++    }=0D
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +=0D
++                sizeof (SGI_PCIE_IO_BLOCK) +=0D
++                (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));=0D
++  }=0D
++=0D
++  return Count;=0D
++}=0D
++=0D
++STATIC=0D
++EFI_STATUS=0D
++GenerateRootBridge (=0D
++    PCI_ROOT_BRIDGE                     *Bridge,=0D
++    SGI_PCIE_DEVICE                     *RootPort,=0D
++    UINT64                               Translation,=0D
++    UINTN                                Segment=0D
++    )=0D
++{=0D
++  EFI_PCI_ROOT_BRIDGE_DEVICE_PATH *DevicePath;=0D
++  STATIC UINTN UID =3D 0;=0D
++=0D
++  CopyMem (Bridge, mRootBridgeTemplate, sizeof *Bridge);=0D
++  Bridge->Segment =3D Segment;=0D
++=0D
++  if (RootPort->Bus.Size !=3D 0) {=0D
++    Bridge->Bus.Base =3D RootPort->Bus.Address;=0D
++    Bridge->Bus.Limit =3D RootPort->Bus.Address + RootPort->Bus.Size - 1;=
=0D
++  }=0D
++=0D
++  if (RootPort->MmioL.Size !=3D 0) {=0D
++    Bridge->Mem.Base =3D RootPort->MmioL.Address;=0D
++    Bridge->Mem.Limit =3D=0D
++      RootPort->MmioL.Address + RootPort->MmioL.Size - 1;=0D
++    Bridge->Mem.Translation =3D Translation;=0D
++  }=0D
++=0D
++  if (RootPort->MmioH.Size !=3D 0) {=0D
++    Bridge->MemAbove4G.Base =3D RootPort->MmioH.Address;=0D
++    Bridge->MemAbove4G.Limit =3D=0D
++      RootPort->MmioH.Address + RootPort->MmioH.Size - 1;=0D
++  }=0D
++=0D
++  DevicePath =3D AllocateCopyPool(=0D
++      sizeof mEfiPciRootBridgeDevicePath,=0D
++      &mEfiPciRootBridgeDevicePath=0D
++      );=0D
++  if (DevicePath =3D=3D NULL) {=0D
++    DEBUG ((=0D
++          DEBUG_ERROR,=0D
++          "[%a:%d] - AllocatePool failed!\n",=0D
++          __FUNCTION__,=0D
++          __LINE__=0D
++          ));=0D
++    return EFI_OUT_OF_RESOURCES;=0D
++  }=0D
++=0D
++  DevicePath->AcpiDevicePath.UID =3D UID++;=0D
++  Bridge->DevicePath =3D (EFI_DEVICE_PATH_PROTOCOL *)DevicePath;=0D
++  return EFI_SUCCESS;=0D
++}=0D
++=0D
++PCI_ROOT_BRIDGE *=0D
++EFIAPI=0D
++PciGenerateHostBridgeInfo (=0D
++  SGI_PCIE_IO_BLOCK_LIST *IoBlockList,=0D
++  UINTN *Count=0D
++  )=0D
++{=0D
++  EFI_STATUS Status;=0D
++  SGI_PCIE_IO_BLOCK *IoBlock;=0D
++  UINT8 Idx;=0D
++  UINTN LoopRootPort;=0D
++  UINTN LoopIoBlock;=0D
++  PCI_ROOT_BRIDGE *Bridges;=0D
++=0D
++  *Count =3D GetPcieRootPortCount(IoBlockList);=0D
++  if (*Count =3D=3D 0) {=0D
++    return NULL;=0D
++  }=0D
++=0D
++  Bridges =3D AllocatePool (*Count * sizeof *Bridges);=0D
++  if (Bridges =3D=3D NULL) {=0D
++     DEBUG ((=0D
++           DEBUG_ERROR,=0D
++           "[%a:%d] - AllocatePool failed!\n",=0D
++           __FUNCTION__,=0D
++           __LINE__=0D
++           ));=0D
++     return NULL;=0D
++  }=0D
++=0D
++  IoBlock =3D IoBlockList->IoBlocks;=0D
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {=0D
++    // EDK2 support only one segment. Use Segment 0 for device detection.=
=0D
++    SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;=0D
++    if (IoBlock->Segment =3D=3D 0) {=0D
++      for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {=0D
++        if (RootPorts[LoopRootPort].Ecam.Size !=3D 0) {=0D
++          Status =3D GenerateRootBridge(=0D
++              &Bridges[Idx],=0D
++              &RootPorts[LoopRootPort],=0D
++              IoBlock->Translation,=0D
++              IoBlock->Segment=0D
++              );=0D
++          if (!EFI_ERROR(Status)) {=0D
++            Idx++;=0D
++          }=0D
++        }=0D
++      }=0D
++    }=0D
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +=0D
++               sizeof (SGI_PCIE_IO_BLOCK) +=0D
++                (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));=0D
++  }=0D
++=0D
++  return Bridges;=0D
++}=0D
++=0D
+ /**=0D
+   Return all the root bridge instances in an array.=0D
+ =0D
+@@ -104,8 +293,21 @@ PciHostBridgeGetRootBridges (
+   UINTN *Count=0D
+   )=0D
+ {=0D
+-  *Count =3D ARRAY_SIZE (mPciRootBridge);=0D
+-  return mPciRootBridge;=0D
++  PCI_ROOT_BRIDGE *Bridges;=0D
++  VOID *PcieMmapTableHob;=0D
++=0D
++  PcieMmapTableHob =3D GetFirstGuidHob (&gArmSgiPcieMmapTablesGuid);=0D
++  if (PcieMmapTableHob !=3D NULL) {=0D
++    Bridges =3D PciGenerateHostBridgeInfo(=0D
++        (SGI_PCIE_IO_BLOCK_LIST *)GET_GUID_HOB_DATA (PcieMmapTableHob), C=
ount);=0D
++    DynamicTableGenerationEnabled =3D TRUE;=0D
++  } else {=0D
++    *Count =3D ARRAY_SIZE (mPciRootBridge);=0D
++    Bridges =3D mPciRootBridge;=0D
++    DynamicTableGenerationEnabled =3D FALSE;=0D
++  }=0D
++=0D
++  return Bridges;=0D
+ }=0D
+ =0D
+ /**=0D
+@@ -121,6 +323,17 @@ PciHostBridgeFreeRootBridges (
+   UINTN           Count=0D
+   )=0D
+ {=0D
++  UINTN Index;=0D
++=0D
++  if (DynamicTableGenerationEnabled) {=0D
++    for (Index =3D 0; Index < Count; Index++) {=0D
++      FreePool (Bridges[Index].DevicePath);=0D
++    }=0D
++=0D
++    if (Bridges !=3D NULL) {=0D
++      FreePool (Bridges);=0D
++    }=0D
++  }=0D
+ }=0D
+ =0D
+ /**=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib=
.inf b/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.inf
+index 2ab66c982b..e10cd46bd0 100644
+--- a/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.inf
++++ b/Platform/ARM/SgiPkg/Library/PciHostBridgeLib/PciHostBridgeLib.inf
+@@ -30,11 +30,14 @@
+   MdePkg/MdePkg.dec=0D
+   MdeModulePkg/MdeModulePkg.dec=0D
+   ArmPkg/ArmPkg.dec=0D
++  Platform/ARM/SgiPkg/SgiPlatform.dec=0D
+ =0D
+ [LibraryClasses]=0D
++  ArmPlatformLib=0D
+   BaseLib=0D
+   DebugLib=0D
+   DevicePathLib=0D
++  HobLib=0D
+   IoLib=0D
+   MemoryAllocationLib=0D
+   UefiBootServicesTableLib=0D
+@@ -53,5 +56,8 @@
+ [Protocols]=0D
+   gEfiCpuIo2ProtocolGuid          ## CONSUMES=0D
+ =0D
++[Guids]=0D
++  gArmSgiPcieMmapTablesGuid=0D
++=0D
+ [Depex]=0D
+   gEfiCpuIo2ProtocolGuid=0D
+diff --git a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf=
 b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
+index 407160c075..45165ecbbd 100644
+--- a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
++++ b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
+@@ -26,6 +26,7 @@
+ =0D
+ [Guids]=0D
+   gArmSgiPlatformIdDescriptorGuid=0D
++  gArmSgiPcieMmapTablesGuid=0D
+ =0D
+ [Ppis]=0D
+   gNtFwConfigDtInfoPpiGuid=0D
+diff --git a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c =
b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
+index 55f028d5c7..aea9d3b078 100644
+--- a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
++++ b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
+@@ -38,6 +38,9 @@ GetSgiSystemId (
+   CONST VOID                    *NtFwCfgDtBlob;=0D
+   SGI_NT_FW_CONFIG_INFO_PPI     *NtFwConfigInfoPpi;=0D
+   EFI_STATUS                    Status;=0D
++  SGI_PCIE_IO_BLOCK_LIST        IoBlockList;=0D
++  CONST VOID                    *IoBlockListHead;=0D
++  VOID                          *HobIoBlockList;=0D
+ =0D
+   Status =3D PeiServicesLocatePpi (&gNtFwConfigDtInfoPpiGuid, 0, NULL,=0D
+              (VOID**)&NtFwConfigInfoPpi);=0D
+@@ -83,6 +86,26 @@ GetSgiSystemId (
+     HobData->MultiChipMode =3D Fdt32ToCpu (*Property);=0D
+   }=0D
+ =0D
++  IoBlockListHead =3D fdt_getprop(NtFwCfgDtBlob, Offset, "pcie-mmap", NUL=
L);=0D
++  if (IoBlockListHead =3D=3D NULL) {=0D
++    DEBUG ((DEBUG_WARN, "%s property not found\n", "pcie-mmap"));=0D
++  } else {=0D
++    CopyMem(&IoBlockList, IoBlockListHead, sizeof(IoBlockList));=0D
++    if (IoBlockList.BlockCount !=3D 0) {=0D
++      DEBUG ((DEBUG_WARN, "Number of blocks: %x\n", IoBlockList.BlockCoun=
t));=0D
++      DEBUG ((DEBUG_WARN, "Table Size: %x\n", IoBlockList.TableSize));=0D
++      HobIoBlockList =3D  BuildGuidHob (=0D
++          &gArmSgiPcieMmapTablesGuid,=0D
++          IoBlockList.TableSize);=0D
++      if (HobIoBlockList =3D=3D NULL) {=0D
++        DEBUG ((DEBUG_ERROR, "PCIe MMap HOB creation failed\n"));=0D
++        ASSERT (FALSE);=0D
++        return EFI_OUT_OF_RESOURCES;=0D
++      }=0D
++      CopyMem (HobIoBlockList, IoBlockListHead, IoBlockList.TableSize);=0D
++    }=0D
++  }=0D
++=0D
+   return EFI_SUCCESS;=0D
+ }=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.dec b/Platform/ARM/SgiPkg/Sgi=
Platform.dec
+index ecfe2684e4..5a3fbe94ef 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.dec
++++ b/Platform/ARM/SgiPkg/SgiPlatform.dec
+@@ -25,8 +25,9 @@
+ [Guids.common]=0D
+   # ARM Sgi Platform ID descriptor=0D
+   gArmSgiPlatformIdDescriptorGuid =3D { 0xf56f152a, 0xad2a, 0x11e6, { 0xb=
1, 0xa7, 0x00, 0x50, 0x56, 0x3c, 0x44, 0xcc } }=0D
+-  gArmSgiTokenSpaceGuid      =3D { 0x577d6941, 0xaea1, 0x40b4, { 0x90, 0x=
93, 0x2a, 0x86, 0x61, 0x72, 0x5a, 0x57 } }=0D
+-  gArmSgiAcpiTablesGuid =3D { 0xc712719a, 0x0aaf, 0x438c, { 0x9c, 0xdd, 0=
x35, 0xab, 0x4d, 0x60, 0x20, 0x7d } }=0D
++  gArmSgiTokenSpaceGuid           =3D { 0x577d6941, 0xaea1, 0x40b4, { 0x9=
0, 0x93, 0x2a, 0x86, 0x61, 0x72, 0x5a, 0x57 } }=0D
++  gArmSgiAcpiTablesGuid           =3D { 0xc712719a, 0x0aaf, 0x438c, { 0x9=
c, 0xdd, 0x35, 0xab, 0x4d, 0x60, 0x20, 0x7d } }=0D
++  gArmSgiPcieMmapTablesGuid       =3D { 0x793ab66b, 0x9335, 0x4686, { 0xb=
b, 0x94, 0x2a, 0x0e, 0xb7, 0xbe, 0x2a, 0x03 } }=0D
+ =0D
+ [PcdsFeatureFlag.common]=0D
+   gArmSgiTokenSpaceGuid.PcdVirtioBlkSupported|FALSE|BOOLEAN|0x00000001=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0003-Platform-Sgi-Ena=
ble-auto-generation-of-PCIE-Table.patch b/meta-arm-bsp/recipes-bsp/uefi/fil=
es/rdn2/0003-Platform-Sgi-Enable-auto-generation-of-PCIE-Table.patch
new file mode 100644
index 000000000000..66a060da93bc
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0003-Platform-Sgi-Enable-aut=
o-generation-of-PCIE-Table.patch
@@ -0,0 +1,683 @@
+From f980e72874563cd239730f9f4fd987bb83c098a5 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Mon, 20 Sep 2021 22:16:12 +0100
+Subject: [PATCH] Platform/Sgi: Enable auto generation of PCIE Table
+
+Add the support to auto generate and install PCIE SSDT table from the
+data passed from earlier boot components.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: I54d3e26d3735d0c4162ff8fc180fa059e2015d18
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/9d26bf96cb0711f65082665c574351372fbf=
e38d]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf  |   1 -
+ .../SgiPkg/AcpiTables/RdN2Cfg1AcpiTables.inf  |   1 -
+ Platform/ARM/SgiPkg/Include/SgiPlatform.h     |  10 +
+ .../PcieAcpiTableGeneratorLib.c               | 383 ++++++++++++++++++
+ .../PcieAcpiTableGeneratorLib.inf             |  47 +++
+ .../PcieSsdtTemplate.asl                      | 108 +++++
+ Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc     |   3 +
+ Platform/ARM/SgiPkg/SgiPlatform.dsc.inc       |   3 +-
+ Platform/ARM/SgiPkg/SgiPlatform.fdf           |   1 +
+ 9 files changed, 554 insertions(+), 3 deletions(-)
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieAcpiTableGeneratorLib.c
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieAcpiTableGeneratorLib.inf
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieSsdtTemplate.asl
+
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf b/Platform/=
ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+index d4c0165498..a34d1191d4 100644
+--- a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
++++ b/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+@@ -24,7 +24,6 @@
+   RdN2/Madt.aslc=0D
+   RdN2/Pptt.aslc=0D
+   Spcr.aslc=0D
+-  Ssdt.asl=0D
+   SsdtEvents.asl=0D
+   SsdtIoVirtSocExp.asl=0D
+   SsdtRos.asl=0D
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/RdN2Cfg1AcpiTables.inf b/Platf=
orm/ARM/SgiPkg/AcpiTables/RdN2Cfg1AcpiTables.inf
+index 1a9454df8c..d56be96daa 100644
+--- a/Platform/ARM/SgiPkg/AcpiTables/RdN2Cfg1AcpiTables.inf
++++ b/Platform/ARM/SgiPkg/AcpiTables/RdN2Cfg1AcpiTables.inf
+@@ -24,7 +24,6 @@
+   RdN2Cfg1/Madt.aslc=0D
+   RdN2Cfg1/Pptt.aslc=0D
+   Spcr.aslc=0D
+-  Ssdt.asl=0D
+   SsdtEvents.asl=0D
+   SsdtIoVirtSocExp.asl=0D
+   SsdtRos.asl=0D
+diff --git a/Platform/ARM/SgiPkg/Include/SgiPlatform.h b/Platform/ARM/SgiP=
kg/Include/SgiPlatform.h
+index 8497f92615..6a279b8d49 100644
+--- a/Platform/ARM/SgiPkg/Include/SgiPlatform.h
++++ b/Platform/ARM/SgiPkg/Include/SgiPlatform.h
+@@ -98,6 +98,8 @@
+ // PCI data layout=0D
+ *************************************************************************=
******/=0D
+ =0D
++#define SGI_PCI_DEV_NAME_LEN  8U=0D
++=0D
+ typedef struct {=0D
+   UINT64 Address;=0D
+   UINT64 Size;=0D
+@@ -126,6 +128,14 @@ typedef struct {
+   SGI_PCIE_IO_BLOCK IoBlocks[];=0D
+ } SGI_PCIE_IO_BLOCK_LIST;=0D
+ =0D
++typedef struct {=0D
++  UINT8  Name[SGI_PCI_DEV_NAME_LEN];=0D
++  UINT8  Index;=0D
++  SGI_PCIE_DEVICE Device;=0D
++  UINT64 Segment;=0D
++  UINT64 Translation;=0D
++} SGI_PCIE_CONFIG_TABLE;=0D
++=0D
+ // List of isolated CPUs MPID=0D
+ typedef struct {=0D
+   UINT64  Count;                // Number of elements present in the list=
=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLi=
b/PcieAcpiTableGeneratorLib.c
+new file mode 100644
+index 0000000000..9d684492b0
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.c
+@@ -0,0 +1,383 @@
++/** @file
++  SSDT Pcie Table Generator.
++
++  Copyright (c) 2021, Arm Limited. All rights reserved.<BR>
++
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++**/
++#include <IndustryStandard/Acpi.h>
++
++#include <Library/AcpiLib.h>
++#include <Library/AmlLib/AmlLib.h>
++#include <Library/BaseLib.h>
++#include <Library/BaseMemoryLib.h>
++#include <Library/DebugLib.h>
++#include <Library/HobLib.h>
++#include <Library/MemoryAllocationLib.h>
++#include <Library/PrintLib.h>
++#include <Library/UefiBootServicesTableLib.h>
++#include <Protocol/AcpiTable.h>
++
++#include <SgiPlatform.h>
++
++extern CHAR8 pciessdttemplate_aml_code[];
++
++STATIC
++EFI_STATUS
++EFIAPI
++UpdatePcieDeviceInfo (
++    IN         AML_ROOT_NODE_HANDLE             RootNodeHandle,
++    IN   CONST SGI_PCIE_CONFIG_TABLE    * CONST Config
++    )
++{
++  EFI_STATUS                Status;
++  AML_OBJECT_NODE_HANDLE    NameOpNode;
++
++  Status =3D AmlFindNode (
++      RootNodeHandle,
++      "\\_SB_.PCI0._SEG",
++      &NameOpNode
++      );
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpUpdateInteger (NameOpNode, (UINT64) Config->Segment=
);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlFindNode (
++      RootNodeHandle,
++      "\\_SB_.PCI0._BBN",
++      &NameOpNode
++      );
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpUpdateInteger (NameOpNode, (UINT64) Config->Device.=
Bus.Address);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlFindNode (
++      RootNodeHandle,
++      "\\_SB_.PCI0._UID",
++      &NameOpNode
++      );
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpUpdateInteger (NameOpNode, (UINT64) Config->Index);
++
++  return Status;
++}
++
++STATIC
++EFI_STATUS
++EFIAPI
++UpdateCrsInfo (
++    IN         AML_ROOT_NODE_HANDLE             RootNodeHandle,
++    IN   CONST SGI_PCIE_CONFIG_TABLE    * CONST Config
++    )
++{
++  EFI_STATUS                Status;
++  AML_OBJECT_NODE_HANDLE    NameOpCrsNode;
++  AML_DATA_NODE_HANDLE      WordBusNumber;
++  AML_DATA_NODE_HANDLE      QWordMemory;
++
++  Status =3D AmlFindNode (RootNodeHandle, "\\_SB_.PCI0._CRS", &NameOpCrsN=
ode);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpGetFirstRdNode (NameOpCrsNode, &WordBusNumber);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++  Status =3D AmlUpdateRdWord (
++          WordBusNumber,
++          Config->Device.Bus.Address,
++          Config->Device.Bus.Size
++          );
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpGetNextRdNode (WordBusNumber, &QWordMemory);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++  Status =3D AmlUpdateRdQWord (
++          QWordMemory,
++          Config->Device.MmioL.Address,
++          Config->Device.MmioL.Size,
++          Config->Translation
++          );
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpGetNextRdNode (QWordMemory, &QWordMemory);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++  Status =3D AmlUpdateRdQWord (
++          QWordMemory,
++          Config->Device.MmioH.Address,
++          Config->Device.MmioH.Size,
++          0
++          );
++
++  return Status;
++}
++
++STATIC
++EFI_STATUS
++EFIAPI
++UpdateEcamInfo (
++    IN         AML_ROOT_NODE_HANDLE             RootNodeHandle,
++    IN   CONST SGI_PCIE_CONFIG_TABLE    * CONST Config
++    )
++{
++  EFI_STATUS                Status;
++  AML_OBJECT_NODE_HANDLE    NameOpCrsNode;
++  AML_DATA_NODE_HANDLE      QWordMemory;
++
++  Status =3D AmlFindNode (RootNodeHandle, "\\_SB.PCI0.RES0._CRS", &NameOp=
CrsNode);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  Status =3D AmlNameOpGetFirstRdNode (NameOpCrsNode, &QWordMemory);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++  Status =3D AmlUpdateRdQWord (
++          QWordMemory,
++          Config->Device.Ecam.Address,
++          Config->Device.Ecam.Size,
++          0
++          );
++
++  return Status;
++}
++
++STATIC
++EFI_STATUS
++EFIAPI
++UpdatePcieDeviceName (
++    IN         AML_ROOT_NODE_HANDLE             RootNodeHandle,
++    IN   CONST SGI_PCIE_CONFIG_TABLE    * CONST Config
++    )
++{
++  EFI_STATUS                Status;
++  AML_OBJECT_NODE_HANDLE    DeviceNode;
++
++  Status =3D AmlFindNode (RootNodeHandle, "\\_SB.PCI0", &DeviceNode);
++  if (EFI_ERROR (Status)) {
++    return Status;
++  }
++
++  return AmlDeviceOpUpdateName (DeviceNode, (CHAR8 *)Config->Name);
++}
++
++STATIC
++EFI_STATUS
++EFIAPI
++GenerateAndInstallPcieSsdt (
++    IN  CONST SGI_PCIE_CONFIG_TABLE  * CONST Config,
++    IN  CONST UINTN                          Count
++  )
++{
++  EFI_STATUS                    Status;
++  EFI_STATUS                    FreeStatus;
++  UINTN                         TableHandle;
++  UINTN                         Idx;
++  EFI_ACPI_DESCRIPTION_HEADER * PcieSsdtTable;
++  EFI_ACPI_TABLE_PROTOCOL     * AcpiProtocol;
++  AML_ROOT_NODE_HANDLE          RootNodeHandle;
++
++  ASSERT (Config !=3D NULL);
++
++  Status =3D gBS->LocateProtocol (
++                  &gEfiAcpiTableProtocolGuid,
++                  NULL,
++                  (VOID**)&AcpiProtocol
++                  );
++  if (EFI_ERROR(Status)) {
++    DEBUG ((
++        DEBUG_ERROR,
++        "PCIE SSDT Table generation failed\n"
++        "Failed to install AcpiProtocol, Status =3D %r\n",
++        Status
++        ));
++  }
++
++  for (Idx =3D 0; Idx < Count; Idx++) {
++    Status =3D AmlParseDefinitionBlock(
++        (EFI_ACPI_DESCRIPTION_HEADER *) pciessdttemplate_aml_code,
++        &RootNodeHandle
++        );
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to parse PcieSsdtTemplate, Status =3D %r\n",
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D UpdatePcieDeviceInfo (RootNodeHandle, &Config[Idx]);
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to update PCI device info in template, Status =3D %r\=
n",
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D UpdateCrsInfo (RootNodeHandle, &Config[Idx]);
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to update CSR info in template, Status =3D %r\n",
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D UpdateEcamInfo (RootNodeHandle, &Config[Idx]);
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to update ECAM in RES0 info in template, Status =3D %=
r\n",
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D UpdatePcieDeviceName (RootNodeHandle, &Config[Idx]);
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to update name to %s in template, Status =3D %r\n",
++            Config[Idx].Name,
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D AmlSerializeDefinitionBlock (
++        RootNodeHandle,
++        &PcieSsdtTable
++        );
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "PCIE SSDT Table generation failed\n"
++            "Failed to serialize the table: %s, Status =3D %r\n",
++            Config[Idx].Name,
++            Status
++            ));
++      goto exit_handler;
++    }
++
++    Status =3D AcpiProtocol->InstallAcpiTable (
++        AcpiProtocol,
++        PcieSsdtTable,
++        PcieSsdtTable->Length,
++        &TableHandle
++        );
++    if (EFI_ERROR (Status)) {
++      DEBUG ((
++            DEBUG_ERROR,
++            "Failed to install PCIE SSDT table. error: %d\n",
++            Status
++            ));
++    } else {
++      DEBUG ((
++            DEBUG_ERROR,
++            "Installed PCIE SSDT table\n"
++            ));
++    }
++
++exit_handler:
++    if (RootNodeHandle !=3D NULL) {
++      FreeStatus =3D AmlDeleteTree (RootNodeHandle);
++      if (EFI_ERROR (FreeStatus)) {
++        DEBUG ((
++              DEBUG_ERROR,
++              "PCIE SSDT Table generation failed\n"
++              "Failed to Cleanup AML tree, Status =3D %r\n",
++              FreeStatus
++              ));
++
++        if (!EFI_ERROR (Status)) {
++          Status =3D FreeStatus;
++        }
++      }
++
++      if (EFI_ERROR (Status)) {
++        break;
++      }
++    }
++  }
++
++  return Status;
++}
++
++EFI_STATUS
++EFIAPI
++PcieTableGeneratorEntryPoint (
++  IN EFI_HANDLE         ImageHandle,
++  IN EFI_SYSTEM_TABLE   *SystemTable
++  )
++{
++  EFI_STATUS Status;
++  SGI_PCIE_CONFIG_TABLE Config;
++  VOID *PcieMmapTableHob;
++  SGI_PCIE_IO_BLOCK_LIST *IoBlockList;
++  SGI_PCIE_IO_BLOCK *IoBlock;
++  UINT8 Idx =3D 0;
++  UINTN LoopRootPort;
++  UINTN LoopIoBlock;
++
++  PcieMmapTableHob =3D GetFirstGuidHob (&gArmSgiPcieMmapTablesGuid);
++  if (PcieMmapTableHob !=3D NULL) {
++    IoBlockList =3D
++      (SGI_PCIE_IO_BLOCK_LIST *)GET_GUID_HOB_DATA (PcieMmapTableHob);
++    IoBlock =3D IoBlockList->IoBlocks;
++    for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount;
++         LoopIoBlock++) {
++      SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;
++      for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {
++        if (RootPorts[LoopRootPort].Ecam.Size !=3D 0) {
++          AsciiSPrint ((CHAR8 *)Config.Name, sizeof (Config.Name), "PCI%d=
", Idx);
++          Config.Index =3D Idx;
++          Config.Device =3D RootPorts[LoopRootPort];
++          Config.Segment =3D IoBlock->Segment;
++          Config.Translation =3D IoBlock->Translation;
++          Status =3D GenerateAndInstallPcieSsdt (&Config, 1);
++          if (EFI_ERROR(Status)) {
++            return Status;
++          }
++          Idx++;
++        }
++      }
++      IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++                  sizeof (SGI_PCIE_IO_BLOCK) +
++                  (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++    }
++  }
++
++  return EFI_SUCCESS;
++}
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.inf b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGenerator=
Lib/PcieAcpiTableGeneratorLib.inf
+new file mode 100644
+index 0000000000..6f4c381231
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
+@@ -0,0 +1,47 @@
++#=0D
++#  Copyright (c) 2021, ARM Limited. All rights reserved.=0D
++#=0D
++#  SPDX-License-Identifier: BSD-2-Clause-Patent=0D
++#=0D
++=0D
++[Defines]=0D
++  INF_VERSION                    =3D 0x0001001A=0D
++  BASE_NAME                      =3D PcieAcpiTableGeneratorLib=0D
++  FILE_GUID                      =3D a7af4f75-8572-4294-ad55-382204450d17=
=0D
++  MODULE_TYPE                    =3D DXE_DRIVER=0D
++  VERSION_STRING                 =3D 1.0=0D
++  ENTRY_POINT                    =3D PcieTableGeneratorEntryPoint=0D
++=0D
++[Sources.common]=0D
++  PcieAcpiTableGeneratorLib.c=0D
++  PcieSsdtTemplate.asl=0D
++=0D
++[Packages]=0D
++  ArmPkg/ArmPkg.dec=0D
++  ArmPlatformPkg/ArmPlatformPkg.dec=0D
++  EmbeddedPkg/EmbeddedPkg.dec=0D
++  DynamicTablesPkg/DynamicTablesPkg.dec=0D
++  MdePkg/MdePkg.dec=0D
++  MdeModulePkg/MdeModulePkg.dec=0D
++  OvmfPkg/OvmfPkg.dec=0D
++  Platform/ARM/SgiPkg/SgiPlatform.dec=0D
++=0D
++=0D
++[LibraryClasses]=0D
++  AmlLib=0D
++  ArmPlatformLib=0D
++  BaseLib=0D
++  DebugLib=0D
++  HobLib=0D
++  MemoryAllocationLib=0D
++  UefiDriverEntryPoint=0D
++=0D
++[Protocols]=0D
++  gEfiAcpiTableProtocolGuid          ## CONSUMES=0D
++=0D
++[Guids]=0D
++  gArmSgiPcieMmapTablesGuid=0D
++=0D
++=0D
++[Depex]=0D
++  gEfiAcpiTableProtocolGuid=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieSsd=
tTemplate.asl b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieS=
sdtTemplate.asl
+new file mode 100644
+index 0000000000..10bc7a77ab
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieSsdtTempla=
te.asl
+@@ -0,0 +1,108 @@
++/** @file=0D
++*  Secondary System Description Table (SSDT)=0D
++*=0D
++*  Copyright (c) 2021, ARM Limited. All rights reserved.=0D
++*=0D
++*  SPDX-License-Identifier: BSD-2-Clause-Patent=0D
++*=0D
++**/=0D
++=0D
++#include "SgiAcpiHeader.h"=0D
++=0D
++DefinitionBlock("SsdtPci.aml", "SSDT", 2, "ARMLTD", "ARMSGI", EFI_ACPI_AR=
M_OEM_REVISION) {=0D
++  Scope (_SB) {=0D
++    Device (PCI0) {=0D
++      Name (_HID, EISAID("PNP0A08"))  /* PCI Express Root Bridge */=0D
++      Name (_CID, EISAID("PNP0A03"))  /* Compatible PCI Root Bridge */=0D
++      Name (_SEG, 0)                  /* PCI Segment Group Number */=0D
++      Name (_BBN, 0)                  /* PCI Base Bus Number */=0D
++      Name (_ADR, Zero)=0D
++      Name (_UID, 0)                  /* Unique ID */=0D
++      Name (_CCA, 1)                  /* Cache Coherency Attribute */=0D
++=0D
++      Name (_CRS, ResourceTemplate () {=0D
++        WordBusNumber (=0D
++          ResourceProducer,=0D
++          MinFixed,=0D
++          MaxFixed,=0D
++          PosDecode,=0D
++          0,=0D
++          0,=0D
++          0xF,=0D
++          0,=0D
++          0x10=0D
++        )=0D
++=0D
++        QWordMemory (=0D
++          ResourceProducer,=0D
++          PosDecode,=0D
++          MinFixed,=0D
++          MaxFixed,=0D
++          Cacheable,=0D
++          ReadWrite,=0D
++          0x00000000,=0D
++          0x60000000,=0D
++          0x6FFFFFFF,=0D
++          0x00000000,=0D
++          0x10000000=0D
++        )=0D
++=0D
++        QWordMemory (=0D
++          ResourceProducer,=0D
++          PosDecode,=0D
++          MinFixed,=0D
++          MaxFixed,=0D
++          Cacheable,=0D
++          ReadWrite,=0D
++          0x00000000,=0D
++          0x4000000000,=0D
++          0x5FFFFFFFFF,=0D
++          0x00000000,=0D
++          0x2000000000=0D
++        )=0D
++=0D
++        DWordIo (=0D
++          ResourceProducer,=0D
++          MinFixed,=0D
++          MaxFixed,=0D
++          PosDecode,=0D
++          EntireRange,=0D
++          0x00000000,=0D
++          0x00000000,=0D
++          0x007FFFFF,=0D
++          0x77800000,=0D
++          0x00800000,=0D
++          ,=0D
++          ,=0D
++          ,=0D
++          TypeTranslation=0D
++        )=0D
++      })=0D
++=0D
++      Device (RES0)=0D
++      {=0D
++        Name (_HID, "PNP0C02" /* PNP Motherboard Resources */)=0D
++        Name (_CRS, ResourceTemplate ()=0D
++        {=0D
++           QWordMemory (=0D
++             ResourceProducer,=0D
++             PosDecode,=0D
++             MinFixed,=0D
++             MaxFixed,=0D
++             NonCacheable,=0D
++             ReadWrite,=0D
++             0x0000000000000000,=0D
++             0x1010000000,=0D
++             0x1017FFFFFF,=0D
++             0x0000000000000000,=0D
++             0x8000000,=0D
++             ,=0D
++             ,=0D
++             ,=0D
++             AddressRangeMemory,=0D
++             TypeStatic)=0D
++        })=0D
++      }=0D
++    }=0D
++  }=0D
++}=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg1/RdN2Cfg1.dsc
+index 5e5a776606..a9a91494b4 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
+@@ -31,6 +31,9 @@
+ !include Platform/ARM/SgiPkg/SgiPlatform.dsc.inc=0D
+ !include Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc=0D
+ =0D
++# include common/basic libraries from MdePkg.=0D
++!include DynamicTablesPkg/DynamicTables.dsc.inc=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Pcd Section - list of all EDK II PCD Entries defined by this Platform=0D
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.dsc.inc b/Platform/ARM/SgiPkg=
/SgiPlatform.dsc.inc
+index 2e37b70424..0edfcf7ed9 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiPlatform.dsc.inc
+@@ -6,7 +6,7 @@
+ #=0D
+ =0D
+ !include Platform/ARM/VExpressPkg/ArmVExpress.dsc.inc=0D
+-=0D
++!include DynamicTablesPkg/DynamicTables.dsc.inc=0D
+ [Defines]=0D
+   # To allow the use of secure storage, set this to TRUE.=0D
+   DEFINE SECURE_STORAGE_ENABLE              =3D FALSE=0D
+@@ -315,6 +315,7 @@
+   # platform driver=0D
+   #=0D
+   Platform/ARM/SgiPkg/Drivers/PlatformDxe/PlatformDxe.inf=0D
++  Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableGene=
ratorLib.inf=0D
+ =0D
+   #=0D
+   # FAT filesystem + GPT/MBR partitioning=0D
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.fdf b/Platform/ARM/SgiPkg/Sgi=
Platform.fdf
+index dee1661526..b883d79a2a 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.fdf
++++ b/Platform/ARM/SgiPkg/SgiPlatform.fdf
+@@ -185,6 +185,7 @@ READ_LOCK_STATUS   =3D TRUE
+   # Platform driver=0D
+   #=0D
+   INF Platform/ARM/SgiPkg/Drivers/PlatformDxe/PlatformDxe.inf=0D
++  INF Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTable=
GeneratorLib.inf=0D
+ =0D
+   #=0D
+   # Bds=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0004-Platform-Sgi-ena=
ble-autogeneration-of-iort-table.patch b/meta-arm-bsp/recipes-bsp/uefi/file=
s/rdn2/0004-Platform-Sgi-enable-autogeneration-of-iort-table.patch
new file mode 100644
index 000000000000..56634cbd70a8
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0004-Platform-Sgi-enable-aut=
ogeneration-of-iort-table.patch
@@ -0,0 +1,605 @@
+From dc24671f78b92ebddf757775576062655e9b39d1 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Sat, 6 Jan 2024 20:39:48 +0000
+Subject: [PATCH] Platform/Sgi: enable autogeneration of iort table
+
+Add the support to generate IORT table from the PCIe topology
+information passed from the previous boot stage. This information cannot
+be hardcoded as the previous boot stage generate it dynamically after
+discovering the PCIe devices and setting up related IP blocks.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: I5e73a5a3cbac3c91c1df647e514f9888ef3a4466
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/415c159d1b207104e3dbc89ef63e1a800189=
40f5]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../PcieAcpiTableGeneratorLib.c               |   6 +
+ .../PcieAcpiTableGeneratorLib.inf             |  10 +
+ .../PcieIortGenerator.c                       | 495 ++++++++++++++++++
+ .../PcieIortGenerator.h                       |  22 +
+ 4 files changed, 533 insertions(+)
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieIortGenerator.c
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieIortGenerator.h
+
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLi=
b/PcieAcpiTableGeneratorLib.c
+index 9d684492b0..096ee3c22c 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.c
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.c
+@@ -18,6 +18,7 @@
+ #include <Library/UefiBootServicesTableLib.h>
+ #include <Protocol/AcpiTable.h>
+=20
++#include <PcieIortGenerator.h>
+ #include <SgiPlatform.h>
+=20
+ extern CHAR8 pciessdttemplate_aml_code[];
+@@ -377,6 +378,11 @@ PcieTableGeneratorEntryPoint (
+                   sizeof (SGI_PCIE_IO_BLOCK) +
+                   (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
+     }
++
++    Status =3D GenerateAndInstallIortTable(IoBlockList);
++    if (EFI_ERROR(Status)) {
++      return Status;
++    }
+   }
+=20
+   return EFI_SUCCESS;
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.inf b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGenerator=
Lib/PcieAcpiTableGeneratorLib.inf
+index 6f4c381231..d3b34b5fba 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
+@@ -14,6 +14,7 @@
+ =0D
+ [Sources.common]=0D
+   PcieAcpiTableGeneratorLib.c=0D
++  PcieIortGenerator.c=0D
+   PcieSsdtTemplate.asl=0D
+ =0D
+ [Packages]=0D
+@@ -36,6 +37,15 @@
+   MemoryAllocationLib=0D
+   UefiDriverEntryPoint=0D
+ =0D
++[FixedPcd]=0D
++  gArmPlatformTokenSpaceGuid.PcdClusterCount=0D
++  gArmPlatformTokenSpaceGuid.PcdCoreCount=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuDevIDBase=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuEventGsiv=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuGErrorGsiv=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuPriGsiv=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuSyncGsiv=0D
++=0D
+ [Protocols]=0D
+   gEfiAcpiTableProtocolGuid          ## CONSUMES=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIor=
tGenerator.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIo=
rtGenerator.c
+new file mode 100644
+index 0000000000..97885c733a
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIortGenera=
tor.c
+@@ -0,0 +1,495 @@
++/** @file
++  Function declared for IORT Acpi table generator.
++
++  Copyright (c) 2022, ARM Limited. All rights reserved.
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++**/
++
++#include <IndustryStandard/Acpi62.h>
++#include <IndustryStandard/IoRemappingTable.h>
++#include <Library/AcpiLib.h>
++#include <Library/ArmLib.h>
++#include <Library/BaseLib.h>
++#include <Library/BaseMemoryLib.h>
++#include <Library/DebugLib.h>
++#include <Library/MemoryAllocationLib.h>
++#include <Library/PcdLib.h>
++#include <Library/PrintLib.h>
++#include <Library/UefiBootServicesTableLib.h>
++#include <Protocol/AcpiTable.h>
++
++#include "SgiAcpiHeader.h"
++#include "SgiPlatform.h"
++
++/* Number of Device IDs =3D (Bus * Number of devices * Number of function=
s) */
++#define PCI_NUM_IDS(Bus) (Bus * 32 * 8)
++
++#pragma pack(1)
++
++typedef struct
++{
++  EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE       ItsNode;
++  UINT32                                   ItsIdentifiers;
++} ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE;
++
++typedef struct
++{
++  EFI_ACPI_6_0_IO_REMAPPING_RC_NODE        RcNode;
++  EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE       RcIdMap[];
++} ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE;
++
++typedef struct
++{
++  EFI_ACPI_6_0_IO_REMAPPING_SMMU3_NODE     SmmuNode;
++  EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE       SmmuIdMap[];
++} ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE;
++
++typedef struct=20
++{
++  EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * ItsBase;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE * SmmuBase;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE * RcNodeBase;
++  UINTN ItsNodesSize;
++  UINTN SmmuNodesSize;
++  UINTN RcNodesSize;
++  UINTN MaxTableSize;
++} IORT_GENERATOR_CONTEXT;
++
++#pragma pack()
++
++STATIC EFI_ACPI_6_0_IO_REMAPPING_TABLE TemplateHeader =3D {
++  ARM_ACPI_HEADER  // EFI_ACPI_DESCRIPTION_HEADER
++    (
++     EFI_ACPI_6_2_IO_REMAPPING_TABLE_SIGNATURE,
++     EFI_ACPI_6_0_IO_REMAPPING_TABLE,
++     EFI_ACPI_IO_REMAPPING_TABLE_REVISION_00
++    ),
++  0,
++  sizeof (EFI_ACPI_6_0_IO_REMAPPING_TABLE),  // NodeOffset
++  0,  // Reserved
++};
++
++/* ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE0 */
++STATIC ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE TemplateIts =3D {
++  /* EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE */
++  {
++    /* EFI_ACPI_6_0_IO_REMAPPING_NODE */
++    {
++      EFI_ACPI_IORT_TYPE_ITS_GROUP,                    /* Type */
++      sizeof (ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE), /* Length */
++      0,                                               /* Revision */
++      0,                                               /* Reserved */
++      0,                                               /* NumIdMappings */
++      0,                                               /* IdReference */
++    },
++    1,                                                 /* ITS count */
++  },
++  0                                                    /* GIC ITS Identif=
iers */
++};
++
++/* SMMU */
++STATIC ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE TemplateSmmu =3D { /=
* EFI_ACPI_6_0_IO_REMAPPING_SMMU3_NODE */
++  {
++    /* EFI_ACPI_6_0_IO_REMAPPING_NODE */
++    {
++      EFI_ACPI_IORT_TYPE_SMMUv3,                         /* Type */
++      sizeof (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE), /* Length */
++      2,                                                 /* Revision */
++      0,                                                 /* Reserved */
++      1,                                                 /* NumIdMapping =
*/
++      OFFSET_OF (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE,
++          SmmuIdMap),                                      /* IdReference=
 */
++    },
++    0,                                                   /* Base address =
*/
++    EFI_ACPI_IORT_SMMUv3_FLAG_COHAC_OVERRIDE,            /* Flags */
++    0,                                                   /* Reserved */
++    0,                                                   /* VATOS address=
 */
++    EFI_ACPI_IORT_SMMUv3_MODEL_GENERIC,                  /* SMMUv3 Model =
*/
++    FixedPcdGet32 (PcdSmmuEventGsiv),                    /* Event */
++    FixedPcdGet32 (PcdSmmuPriGsiv),                      /* Pri */
++    FixedPcdGet32 (PcdSmmuGErrorGsiv),                   /* Gerror */
++    FixedPcdGet32 (PcdSmmuSyncGsiv),                     /* Sync */
++    0,                                             /* Proximity domain */
++    0,                                             /* DevIDMappingIndex */
++  },
++  /* EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE */
++  {
++    {
++      0x0,                                         /* InputBase */
++      0x0,                                         /* NumIds */
++      FixedPcdGet32 (PcdSmmuDevIDBase),            /* OutputBase */
++      0x0,                                         /* OutputReference */
++      EFI_ACPI_IORT_ID_MAPPING_FLAGS_SINGLE,       /* Flags */
++    },
++  },
++};
++
++STATIC
++VOID
++AddHeader (
++    IN EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header
++    )
++{
++  CopyMem(Header, &TemplateHeader, sizeof(TemplateHeader));
++}
++
++STATIC
++VOID
++AddItsNodes (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList,
++    IN OUT ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * ItsNodes,
++    OUT EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header
++    )
++{
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * CurrentNode;
++  CONST SGI_PCIE_IO_BLOCK * IoBlock;
++  UINTN LoopIoBlock;
++
++  CurrentNode =3D ItsNodes;
++  IoBlock =3D IoBlockList->IoBlocks;
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {
++    Header->Header.Length +=3D sizeof (TemplateIts);
++    Header->NumNodes++;
++    CopyMem (
++        CurrentNode,
++        &TemplateIts,
++        sizeof (TemplateIts)
++        );
++    CurrentNode->ItsIdentifiers =3D IoBlock->HostbridgeId;
++    CurrentNode++;
++=20=20=20=20
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++        sizeof (SGI_PCIE_IO_BLOCK) +
++        (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++  }
++}
++
++STATIC
++VOID
++AddSmmuNodes (
++    IN     SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList,
++    IN OUT IORT_GENERATOR_CONTEXT * Context
++    )
++{
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE * SmmuBase;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * ItsNodes;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE * CurrentNode;
++  EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
++  SGI_PCIE_IO_BLOCK *IoBlock;
++  UINTN LoopIoBlock;
++  UINTN LoopRootPort;
++  UINTN NodeSize;
++  UINTN ItsOutputReference;
++  UINT32 *NumIdMappings;
++  UINTN TemplateSize;
++=20
++  Header =3D Context->Header;=20
++  SmmuBase =3D Context->SmmuBase;
++  CurrentNode =3D SmmuBase;
++  ItsNodes =3D Context->ItsBase;
++  IoBlock =3D IoBlockList->IoBlocks;
++  TemplateSize =3D
++    sizeof (TemplateSmmu) + \
++        (sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE) * \
++         TemplateSmmu.SmmuNode.Node.NumIdMappings);
++
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {
++    SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;
++    CopyMem (CurrentNode, &TemplateSmmu, TemplateSize);
++    NumIdMappings =3D &CurrentNode->SmmuNode.Node.NumIdMappings;
++    CurrentNode->SmmuNode.Base =3D IoBlock->SmmuBase | IoBlock->Translati=
on;
++    EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE * IdMapping =3D CurrentNode->SmmuI=
dMap;
++    ItsOutputReference =3D (UINT8 *)&ItsNodes[LoopIoBlock] - (UINT8 *)Con=
text->Header;
++    IdMapping[0].OutputReference =3D ItsOutputReference;
++
++    for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPort+=
+) {
++      IdMapping[*NumIdMappings].OutputBase =3D
++        PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Address) +
++        RootPorts[LoopRootPort].BaseInterruptId;=20
++      IdMapping[*NumIdMappings].InputBase =3D
++        IdMapping[*NumIdMappings].OutputBase;
++      IdMapping[*NumIdMappings].NumIds =3D
++        PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Size) - 1;
++      IdMapping[*NumIdMappings].OutputReference =3D ItsOutputReference;
++      *NumIdMappings +=3D 1;
++    }
++
++    NodeSize =3D (UINT8 *)&IdMapping[*NumIdMappings] - (UINT8 *)CurrentNo=
de;
++
++    Header->Header.Length +=3D NodeSize;
++    Header->NumNodes++;
++    CurrentNode->SmmuNode.Node.Length =3D NodeSize;
++
++    CurrentNode =3D=20
++      (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *) ((UINT8 *)Current=
Node + NodeSize);
++=20=20=20=20
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++        sizeof (SGI_PCIE_IO_BLOCK) +
++        (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++  }
++}
++
++STATIC
++UINTN
++GetSmmuNode (
++  IN OUT        IORT_GENERATOR_CONTEXT * Context,
++  IN UINTN Id
++  )
++{
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *CurrentNode;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *SmmuEnd;
++  UINTN Count =3D 0;
++  UINTN NodeSize;
++
++  CurrentNode =3D Context->SmmuBase;
++  SmmuEnd =3D
++    (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *)
++      ((UINT8 *)CurrentNode + Context->SmmuNodesSize);
++  while (CurrentNode < SmmuEnd) {
++    if (Count =3D=3D Id) {
++      break;
++    }
++    Count++;
++
++    NodeSize =3D sizeof(EFI_ACPI_6_0_IO_REMAPPING_SMMU3_NODE) +
++      CurrentNode->SmmuNode.Node.NumIdMappings *
++      sizeof(EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE);
++
++    CurrentNode =3D=20
++      (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *) ((UINT8 *)Current=
Node + NodeSize);
++  }
++
++  ASSERT(CurrentNode < SmmuEnd);
++  return (UINTN) ((UINT8 *)CurrentNode - (UINT8 *)Context->Header);
++}
++
++STATIC
++VOID
++AddSegmentMappings (
++  IN     UINTN Segment,
++  IN OUT UINTN * BlocksProcessed,
++  IN OUT IORT_GENERATOR_CONTEXT * Context,
++  IN     SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList,
++  IN     ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE *CurrentNode
++  )
++{
++  EFI_ACPI_6_0_IO_REMAPPING_RC_NODE  * RcNode;
++  EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE * IdMapping;
++  SGI_PCIE_IO_BLOCK *IoBlock;
++  UINT32 * NumIdMappings;
++  UINTN LoopIoBlock;
++  UINTN LoopRootPort;
++
++  RcNode =3D &CurrentNode->RcNode;
++  IdMapping =3D CurrentNode->RcIdMap;
++  IoBlock =3D IoBlockList->IoBlocks;
++  NumIdMappings =3D &RcNode->Node.NumIdMappings;
++
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {
++    UINTN SmmuOffset =3D GetSmmuNode(Context, IoBlock->HostbridgeId);
++    if (Segment =3D=3D IoBlock->Segment) {
++      SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;
++      for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {
++        IdMapping[*NumIdMappings].InputBase =3D
++          PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Address);
++        IdMapping[*NumIdMappings].NumIds =3D
++          PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Size) - 1;
++        IdMapping[*NumIdMappings].OutputBase =3D
++          PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Address) +
++          RootPorts[LoopRootPort].BaseInterruptId;=20
++        IdMapping[*NumIdMappings].OutputReference =3D SmmuOffset;
++        *NumIdMappings +=3D 1;
++      }
++      *BlocksProcessed +=3D 1;
++    }
++
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++        sizeof (SGI_PCIE_IO_BLOCK) +
++        (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++  }
++}
++
++STATIC
++VOID
++AddRcNodes (
++ IN     SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList,
++ IN OUT IORT_GENERATOR_CONTEXT * Context
++ )
++{
++  EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE * Nodes;
++  EFI_ACPI_6_0_IO_REMAPPING_RC_NODE     * RcNode;
++  UINTN BlocksProcessed =3D 0;
++  UINTN Segment =3D 0;
++
++  Header =3D Context->Header;=20
++  Nodes =3D Context->RcNodeBase;
++
++  while (BlocksProcessed < IoBlockList->BlockCount) {
++    AddSegmentMappings (
++        Segment,
++        &BlocksProcessed,
++        Context,
++        IoBlockList,
++        Nodes);
++
++    RcNode =3D &Nodes->RcNode;
++    RcNode->Node.Type =3D EFI_ACPI_IORT_TYPE_ROOT_COMPLEX;
++    RcNode->Node.Revision =3D 1;
++    RcNode->Node.Identifier =3D 0;
++    RcNode->CacheCoherent =3D 0;
++    RcNode->AllocationHints =3D 0;
++    RcNode->Reserved =3D 0;
++    RcNode->MemoryAccessFlags =3D 0;
++    RcNode->AtsAttribute =3D EFI_ACPI_IORT_ROOT_COMPLEX_ATS_SUPPORTED;
++    RcNode->PciSegmentNumber =3D Segment;
++    RcNode->MemoryAddressSize =3D 0x30;
++    RcNode->Node.IdReference =3D sizeof (EFI_ACPI_6_0_IO_REMAPPING_RC_NOD=
E);
++    RcNode->Node.Length =3D
++      sizeof (EFI_ACPI_6_0_IO_REMAPPING_RC_NODE) +
++      (RcNode->Node.NumIdMappings * sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_=
TABLE));
++    Header->NumNodes++;
++    Header->Header.Length +=3D RcNode->Node.Length;
++    Segment++;
++    Nodes =3D (VOID *)Nodes + RcNode->Node.Length;
++
++  }
++}
++
++STATIC
++UINTN
++GetTotalNumberRootPorts (
++  IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList
++  )
++{
++  SGI_PCIE_IO_BLOCK *IoBlock;
++  UINTN NumberRootPorts =3D 0;
++  UINTN LoopIoBlock;
++
++  IoBlock =3D IoBlockList->IoBlocks;
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {
++    NumberRootPorts +=3D IoBlock->Count;
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++        sizeof (SGI_PCIE_IO_BLOCK) +
++        (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++  }
++
++  return NumberRootPorts;
++}
++
++EFI_STATUS
++EFIAPI
++GenerateContext (
++  IN IORT_GENERATOR_CONTEXT * Context,
++  IN UINTN NumberHostBridges,
++  IN UINTN NumberRootPorts
++  )
++{
++  /* Calculate ITS node size and allocate memory. */
++  Context->ItsNodesSize =3D sizeof (TemplateIts) * NumberHostBridges;
++  /* SMMU nodes */
++  Context->SmmuNodesSize =3D sizeof (TemplateSmmu) * NumberHostBridges;
++  /* Rempapping nodes */
++  Context->SmmuNodesSize +=3D
++    sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE)  *
++    (NumberRootPorts + (TemplateSmmu.SmmuNode.Node.NumIdMappings * Number=
HostBridges));
++  /* RC Nodes */
++  Context->RcNodesSize =3D
++    NumberHostBridges * sizeof (EFI_ACPI_6_0_IO_REMAPPING_RC_NODE);
++  /*Id mapping nodes */
++  Context->RcNodesSize +=3D
++    NumberRootPorts * sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE);
++  Context->MaxTableSize =3D Context->ItsNodesSize +
++                          Context->SmmuNodesSize +
++                          Context->RcNodesSize +
++                           sizeof(TemplateHeader);
++  Context->Header =3D (EFI_ACPI_6_0_IO_REMAPPING_TABLE *)AllocateZeroPool=
 (Context->MaxTableSize);
++  if (Context->Header =3D=3D NULL) {
++    return EFI_OUT_OF_RESOURCES;
++  }
++  Context->ItsBase =3D
++    (ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE*)((UINT8*)Context->Header + s=
izeof(TemplateHeader));
++  Context->SmmuBase =3D
++    (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *)((UINT8 *)Context->I=
tsBase + Context->ItsNodesSize);
++  Context->RcNodeBase =3D
++    (ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE *)((UINT8 *) Context->SmmuBase=
 + Context->SmmuNodesSize);
++=20=20
++  return EFI_SUCCESS;
++}
++
++EFI_STATUS
++EFIAPI
++GenerateAndInstallIortTable (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList
++    )
++{
++  EFI_STATUS Status;
++  EFI_ACPI_TABLE_PROTOCOL * AcpiProtocol;
++  IORT_GENERATOR_CONTEXT Context =3D {0};
++  UINTN NumberHostBridges;
++  UINTN NumberRootPorts;
++  UINTN TableHandle;
++
++  NumberHostBridges =3D IoBlockList->BlockCount;
++  NumberRootPorts =3D GetTotalNumberRootPorts(IoBlockList);
++
++  Status =3D GenerateContext (
++      &Context,
++      NumberHostBridges,
++      NumberRootPorts
++      );
++  if (EFI_ERROR (Status)) {
++    DEBUG ((
++          DEBUG_ERROR,
++          "PCIE IORT: Context generation failed. Status =3D %r\n",
++          Status
++          ));
++
++    return Status;
++  }
++
++  AddHeader (Context.Header);
++
++  AddItsNodes (IoBlockList, Context.ItsBase, Context.Header);
++
++  AddSmmuNodes (IoBlockList, &Context);
++
++  AddRcNodes (IoBlockList, &Context);
++
++  ASSERT (Context.Header->Header.Length <=3D Context.MaxTableSize);
++
++  Status =3D gBS->LocateProtocol (
++      &gEfiAcpiTableProtocolGuid,
++      NULL,
++      (VOID**)&AcpiProtocol
++      );
++
++  if (EFI_ERROR (Status)) {
++    DEBUG ((
++          DEBUG_ERROR,
++          "PCIE IORT Table generation failed\n"
++          "Failed to locate AcpiProtocol, Status =3D %r\n",
++          Status
++          ));
++  }
++
++
++  Status =3D AcpiProtocol->InstallAcpiTable (
++      AcpiProtocol,
++      Context.Header,
++      Context.Header->Header.Length,
++      &TableHandle
++      );
++
++  if (EFI_ERROR (Status)) {
++    DEBUG ((
++          DEBUG_ERROR,
++          "PCIE Iort Table generation failed\n"
++          "Failed to install Iort table, Status =3D %r\n",
++          Status
++          ));
++  }
++
++  return EFI_SUCCESS;
++}
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIor=
tGenerator.h b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIo=
rtGenerator.h
+new file mode 100644
+index 0000000000..e5bb3225a3
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIortGenera=
tor.h
+@@ -0,0 +1,22 @@
++/** @file
++  Function declared for IORT Acpi table generator.
++
++  Copyright (c) 2024, ARM Limited. All rights reserved.
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++**/
++
++#ifndef PCIE_IORT_TABLE_GENERATOR_H
++#define PCIE_IORT_TABLE_GENERATOR_H
++
++#include <Library/BaseLib.h>
++
++#include <SgiPlatform.h>
++
++EFI_STATUS
++EFIAPI
++GenerateAndInstallIortTable (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList
++    );
++
++#endif /* PCIE_IORT_TABLE_GENERATOR_H */
++
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0005-Platform-Sgi-Ena=
ble-auto-generation-and-installation.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0005-Platform-Sgi-Enable-auto-generation-and-installation.patch
new file mode 100644
index 000000000000..2741433ad07e
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0005-Platform-Sgi-Enable-aut=
o-generation-and-installation.patch
@@ -0,0 +1,283 @@
+From 32bbb5c0fd90aa230080256653d6943e907fed65 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Sat, 6 Jan 2024 23:44:41 +0000
+Subject: [PATCH] Platform/Sgi: Enable auto generation and installation
+ of MCFG table.
+
+With the dynamic configuration of PCIe controller ECAM and MMIO regions.
+MCFG cannot be compiled statically. To resolve this issue the MCFG table
+should be generated and installed dynamically from the data provided by
+the previous boot components.
+
+This patch add the support to parse the dynamically generated PCIe
+region and bus info and add entries to the MCFG table for each segment
+available on the platform.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: Ice9a2aada301994a6b1deb1d9ba3fc38ffab24fa
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/18eb3f9e003b572d45577f8935075f6d8775=
3ba5]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf  |   2 -
+ .../PcieAcpiTableGeneratorLib.c               |  12 +-
+ .../PcieAcpiTableGeneratorLib.inf             |   1 +
+ .../PcieMcfgTableGenerator.c                  | 158 ++++++++++++++++++
+ .../PcieMcfgTableGenerator.h                  |  21 +++
+ 5 files changed, 189 insertions(+), 5 deletions(-)
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieMcfgTableGenerator.c
+ create mode 100644 Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/=
PcieMcfgTableGenerator.h
+
+diff --git a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf b/Platform/=
ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+index a34d1191d4..776b2af400 100644
+--- a/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
++++ b/Platform/ARM/SgiPkg/AcpiTables/RdN2AcpiTables.inf
+@@ -18,8 +18,6 @@
+   Dbg2.aslc=0D
+   Fadt.aslc=0D
+   Gtdt.aslc=0D
+-  Iort.aslc=0D
+-  Mcfg.aslc=0D
+   RdN2/Dsdt.asl=0D
+   RdN2/Madt.aslc=0D
+   RdN2/Pptt.aslc=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLi=
b/PcieAcpiTableGeneratorLib.c
+index 096ee3c22c..e7b3916cd1 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.c
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.c
+@@ -19,6 +19,7 @@
+ #include <Protocol/AcpiTable.h>
+=20
+ #include <PcieIortGenerator.h>
++#include <PcieMcfgTableGenerator.h>
+ #include <SgiPlatform.h>
+=20
+ extern CHAR8 pciessdttemplate_aml_code[];
+@@ -358,7 +359,7 @@ PcieTableGeneratorEntryPoint (
+       (SGI_PCIE_IO_BLOCK_LIST *)GET_GUID_HOB_DATA (PcieMmapTableHob);
+     IoBlock =3D IoBlockList->IoBlocks;
+     for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount;
+-         LoopIoBlock++) {
++        LoopIoBlock++) {
+       SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;
+       for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {
+         if (RootPorts[LoopRootPort].Ecam.Size !=3D 0) {
+@@ -375,8 +376,13 @@ PcieTableGeneratorEntryPoint (
+         }
+       }
+       IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
+-                  sizeof (SGI_PCIE_IO_BLOCK) +
+-                  (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++          sizeof (SGI_PCIE_IO_BLOCK) +
++          (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++    }
++
++    Status =3D GenerateAndInstallMcfgTable (IoBlockList);
++    if (EFI_ERROR(Status)) {
++      return Status;
+     }
+=20
+     Status =3D GenerateAndInstallIortTable(IoBlockList);
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.inf b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGenerator=
Lib/PcieAcpiTableGeneratorLib.inf
+index d3b34b5fba..7d909c2bcb 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
+@@ -15,6 +15,7 @@
+ [Sources.common]=0D
+   PcieAcpiTableGeneratorLib.c=0D
+   PcieIortGenerator.c=0D
++  PcieMcfgTableGenerator.c=0D
+   PcieSsdtTemplate.asl=0D
+ =0D
+ [Packages]=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieMcf=
gTableGenerator.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/P=
cieMcfgTableGenerator.c
+new file mode 100644
+index 0000000000..873f725255
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieMcfgTableG=
enerator.c
+@@ -0,0 +1,158 @@
++/** @file
++  Mcfg Pcie Table Generator.
++
++  Copyright (c) 2022, Arm Limited. All rights reserved.<BR>
++
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++ **/
++
++#include <IndustryStandard/Acpi62.h>
++#include <IndustryStandard/MemoryMappedConfigurationSpaceAccessTable.h>
++#include <Library/AcpiLib.h>
++#include <Library/ArmLib.h>
++#include <Library/BaseLib.h>
++#include <Library/BaseMemoryLib.h>
++#include <Library/DebugLib.h>
++#include <Library/MemoryAllocationLib.h>
++#include <Library/PcdLib.h>
++#include <Library/PrintLib.h>
++#include <Library/UefiBootServicesTableLib.h>
++#include <Protocol/AcpiTable.h>
++
++#include "SgiAcpiHeader.h"
++#include "SgiPlatform.h"
++
++STATIC EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_BASE_ADDRESS_TABLE_HEADER Hea=
derTemplate =3D {
++  ARM_ACPI_HEADER (
++      EFI_ACPI_6_2_PCI_EXPRESS_MEMORY_MAPPED_CONFIGURATION_SPACE_BASE_ADD=
RESS_DESCRIPTION_TABLE_SIGNATURE,
++      EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_BASE_ADDRESS_TABLE_HEADER,
++      EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_SPACE_ACCESS_TABLE_REVISION
++      ),
++  EFI_ACPI_RESERVED_QWORD
++};
++
++STATIC
++VOID
++GetSegmentEcam (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList,
++    IN UINT64 Segment,
++    OUT UINT64 * EcamBaseAddress,
++    OUT UINT64 * EcamSize,
++    OUT UINTN  * BlocksProcessed
++    )
++{
++  SGI_PCIE_IO_BLOCK *IoBlock;
++  UINTN LoopIoBlock;
++  UINTN LoopRootPort;
++
++  *EcamBaseAddress =3D MAX_UINT64;
++  *EcamSize =3D 0;
++
++  IoBlock =3D IoBlockList->IoBlocks;
++  for (LoopIoBlock =3D 0; LoopIoBlock < IoBlockList->BlockCount; LoopIoBl=
ock++) {
++    SGI_PCIE_DEVICE *RootPorts =3D IoBlock->RootPorts;
++    if (Segment =3D=3D IoBlock->Segment) {
++      for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPor=
t++) {
++        *EcamBaseAddress =3D MIN(*EcamBaseAddress,
++            RootPorts[LoopRootPort].Ecam.Address +
++            IoBlock->Translation);
++        *EcamSize +=3D RootPorts[LoopRootPort].Ecam.Size;
++      }
++      *BlocksProcessed +=3D 1;
++    }
++    IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
++        sizeof (SGI_PCIE_IO_BLOCK) +
++        (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
++  }
++}
++
++EFI_STATUS
++EFIAPI
++GenerateAndInstallMcfgTable (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList
++    )
++{
++  EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_BASE_ADDRESS_TABLE_HEADER * Header;
++  EFI_ACPI_MEMORY_MAPPED_ENHANCED_CONFIGURATION_SPACE_BASE_ADDRESS_ALLOCA=
TION_STRUCTURE * Structure;
++  EFI_ACPI_TABLE_PROTOCOL * AcpiProtocol;
++  EFI_STATUS Status;
++  UINT64 Segment =3D 0;
++  UINT32 TableSize;
++  UINTN BlocksProcessed =3D 0;
++  UINTN TableHandle;
++  UINT64 EcamStart;
++  UINT64 EcamSize;
++
++  if (IoBlockList =3D=3D NULL) {
++    Status =3D EFI_INVALID_PARAMETER;
++    goto fail;
++  }
++
++  /* Each Chip has its own ECAM region. */
++  TableSize =3D sizeof (EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_BASE_ADDRESS=
_TABLE_HEADER) +
++    (sizeof (EFI_ACPI_MEMORY_MAPPED_ENHANCED_CONFIGURATION_SPACE_BASE_ADD=
RESS_ALLOCATION_STRUCTURE) *
++     IoBlockList->BlockCount);
++
++  Header =3D (EFI_ACPI_MEMORY_MAPPED_CONFIGURATION_BASE_ADDRESS_TABLE_HEA=
DER *)
++    AllocateZeroPool (TableSize);
++
++  if (Header =3D=3D NULL) {
++    Status =3D EFI_OUT_OF_RESOURCES;
++    goto fail;
++  }
++
++  CopyMem (Header, &HeaderTemplate, sizeof (HeaderTemplate));
++  Structure =3D (EFI_ACPI_MEMORY_MAPPED_ENHANCED_CONFIGURATION_SPACE_BASE=
_ADDRESS_ALLOCATION_STRUCTURE *)(Header + 1);
++  while (BlocksProcessed < IoBlockList->BlockCount) {
++    EcamStart =3D 0;
++    EcamSize =3D 0;
++    GetSegmentEcam(IoBlockList, Segment, &EcamStart, &EcamSize, &BlocksPr=
ocessed);
++    if (EcamSize !=3D 0) {
++      Structure->BaseAddress =3D EcamStart;
++      Structure->PciSegmentGroupNumber =3D Segment;
++      Structure->StartBusNumber =3D 0;
++      Structure->EndBusNumber =3D (EcamSize / SIZE_1MB) - 1;
++      Structure->Reserved =3D EFI_ACPI_RESERVED_DWORD;
++      Structure++;
++    }
++    Segment++;
++  }
++
++  Header->Header.Length =3D (UINT8 *)(Structure) - (UINT8 *)Header;
++
++  Status =3D gBS->LocateProtocol (
++      &gEfiAcpiTableProtocolGuid,
++      NULL,
++      (VOID**)&AcpiProtocol
++      );
++
++  if (EFI_ERROR (Status)) {
++    DEBUG ((
++          DEBUG_ERROR,
++          "PCIE MCFG Table generation failed\n"
++          "Failed to locate AcpiProtocol, Status =3D %r\n",
++          Status
++          ));
++    goto fail;
++  }
++
++
++  Status =3D AcpiProtocol->InstallAcpiTable (
++      AcpiProtocol,
++      Header,
++      Header->Header.Length,
++      &TableHandle
++      );
++
++  if (EFI_ERROR (Status)) {
++    DEBUG ((
++          DEBUG_ERROR,
++          "PCIE MCFG Table generation failed\n"
++          "Failed to install MCFG table, Status =3D %r\n",
++          Status
++          ));
++  }
++
++fail:
++  return Status;
++}
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieMcf=
gTableGenerator.h b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/P=
cieMcfgTableGenerator.h
+new file mode 100644
+index 0000000000..f85ed4f551
+--- /dev/null
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieMcfgTableG=
enerator.h
+@@ -0,0 +1,21 @@
++/** @file
++  Function declared for Mcfg Acpi table generator.
++
++  Copyright (c) 2022, ARM Limited. All rights reserved.
++  SPDX-License-Identifier: BSD-2-Clause-Patent
++ **/
++
++#ifndef PCIE_MCFG_TABLE_GENERATOR_H
++#define PCIE_MCFG_TABLE_GENERATOR_H
++
++#include <Library/BaseLib.h>
++
++#include <SgiPlatform.h>
++
++EFI_STATUS
++EFIAPI
++GenerateAndInstallMcfgTable (
++    IN SGI_PCIE_IO_BLOCK_LIST * CONST IoBlockList
++    );
++
++#endif /* PCIE_MCFG_TABLE_GENERATOR_H */
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0006-Platform-Sgi-Ena=
ble-PCIe-support-on-RdN2.patch b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0=
006-Platform-Sgi-Enable-PCIe-support-on-RdN2.patch
new file mode 100644
index 000000000000..2e0ba457cdfb
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0006-Platform-Sgi-Enable-PCI=
e-support-on-RdN2.patch
@@ -0,0 +1,72 @@
+From ef8ff2a60197dfd142aab9ddd7a55388be01cec0 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 28 Mar 2024 01:12:24 +0000
+Subject: [PATCH] Platform/Sgi: Enable PCIe support on RdN2
+
+Enable PCIe support by adding the PCDs required for the platform and
+enabling PCIe flag.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: I76d97b9b3659e4b6bd03c44cd5b1c3a83e1c1243
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/1e2a5527717549b40751421d607a9c4438e4=
0a23]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/RdN2/RdN2.dsc         | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc | 2 ++
+ 4 files changed, 8 insertions(+)
+
+diff --git a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc b/Platform/ARM/SgiPkg/RdN2/=
RdN2.dsc
+index 7bc9a8186b..72d58d8089 100644
+--- a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
+@@ -22,6 +22,8 @@
+   BOARD_DXE_FV_COMPONENTS        =3D Platform/ARM/SgiPkg/RdN2/RdN2.fdf.in=
c=0D
+   BUILD_NUMBER                   =3D 1=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ # include common/basic libraries from MdePkg.=0D
+ !include MdePkg/MdeLibs.dsc.inc=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg1/RdN2Cfg1.dsc
+index a9a91494b4..72c68d93d0 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
+@@ -24,6 +24,8 @@
+   BOARD_DXE_FV_COMPONENTS        =3D Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg=
1.fdf.inc=0D
+   BUILD_NUMBER                   =3D 1=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ # include common/basic libraries from MdePkg.=0D
+ !include MdePkg/MdeLibs.dsc.inc=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg2/RdN2Cfg2.dsc
+index a52966b30c..3b58c657d0 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
+@@ -22,6 +22,8 @@
+   BOARD_DXE_FV_COMPONENTS        =3D Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg=
2.fdf.inc=0D
+   BUILD_NUMBER                   =3D 1=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ # include common/basic libraries from MdePkg.=0D
+ !include MdePkg/MdeLibs.dsc.inc=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg3/RdN2Cfg3.dsc
+index 94fe46b8d4..c780280dbc 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc
+@@ -22,6 +22,8 @@
+   BOARD_DXE_FV_COMPONENTS        =3D Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg=
3.fdf.inc=0D
+   BUILD_NUMBER                   =3D 1=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ # include common/basic libraries from MdePkg.=0D
+ !include MdePkg/MdeLibs.dsc.inc=0D
+ =0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0007-Platform-Sgi-ret=
ain-PCIe-enable-after-RdN2-includes.patch b/meta-arm-bsp/recipes-bsp/uefi/f=
iles/rdn2/0007-Platform-Sgi-retain-PCIe-enable-after-RdN2-includes.patch
new file mode 100644
index 000000000000..4ecd4fe405fe
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0007-Platform-Sgi-retain-PCI=
e-enable-after-RdN2-includes.patch
@@ -0,0 +1,73 @@
+From 7e56a95697210847686e167feef15a0c4a098c86 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 28 Mar 2024 01:12:24 +0000
+Subject: [PATCH] Platform/Sgi: retain PCIe enable after RdN2 includes
+
+Repeat the PCIe enable definition after the common DSC includes for
+all RdN2 variants, as in the refinfra platform tree. This makes the
+flag available to the remaining platform sections.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Change-Id: I76d97b9b3659e4b6bd03c44cd5b1c3a83e1c1243
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/1e2a5527717549b40751421d607a9c4438e4=
0a23]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/RdN2/RdN2.dsc         | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc | 2 ++
+ Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc | 2 ++
+ 4 files changed, 8 insertions(+)
+
+diff --git a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc b/Platform/ARM/SgiPkg/RdN2/=
RdN2.dsc
+index 72d58d8089..611d4f0370 100644
+--- a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
+@@ -31,6 +31,8 @@ DEFINE PCIE_ENABLE             =3D TRUE
+ !include Platform/ARM/SgiPkg/SgiPlatform.dsc.inc=0D
+ !include Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Pcd Section - list of all EDK II PCD Entries defined by this Platform=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg1/RdN2Cfg1.dsc
+index 72c68d93d0..4da6586d60 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
+@@ -36,6 +36,8 @@ DEFINE PCIE_ENABLE             =3D TRUE
+ # include common/basic libraries from MdePkg.=0D
+ !include DynamicTablesPkg/DynamicTables.dsc.inc=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Pcd Section - list of all EDK II PCD Entries defined by this Platform=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg2/RdN2Cfg2.dsc
+index 3b58c657d0..8e0d8169bf 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
+@@ -31,6 +31,8 @@ DEFINE PCIE_ENABLE             =3D TRUE
+ !include Platform/ARM/SgiPkg/SgiPlatform.dsc.inc=0D
+ !include Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Pcd Section - list of all EDK II PCD Entries defined by this Platform=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg3/RdN2Cfg3.dsc
+index c780280dbc..20e1a24c57 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg3/RdN2Cfg3.dsc
+@@ -31,6 +31,8 @@ DEFINE PCIE_ENABLE             =3D TRUE
+ !include Platform/ARM/SgiPkg/SgiPlatform.dsc.inc=0D
+ !include Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc=0D
+ =0D
++DEFINE PCIE_ENABLE             =3D TRUE=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Pcd Section - list of all EDK II PCD Entries defined by this Platform=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0008-Platform-Sgi-aut=
ogenerate-SoC-expansion-block-iort-t.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0008-Platform-Sgi-autogenerate-SoC-expansion-block-iort-t.patch
new file mode 100644
index 000000000000..6e310e5d6ae1
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0008-Platform-Sgi-autogenera=
te-SoC-expansion-block-iort-t.patch
@@ -0,0 +1,442 @@
+From 3a3ce95628a43a2844a91d673811934550681bc0 Mon Sep 17 00:00:00 2001
+From: Vivek Gautam <vivek.gautam@arm.com>
+Date: Fri, 23 Sep 2022 17:28:55 +0530
+Subject: [PATCH] Platform/Sgi: autogenerate SoC expansion block iort
+ table data
+
+Add support to the IORT table generator to generate the IORT nodes
+for SoC expansion block that is connected to the IO virtualization
+block on RD platforms.
+Each instance of the SoC expansion block contains 1 each of SMMUv3
+and GIC-ITS, and two PL330 DMA devices.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+Signed-off-by: Vivek Gautam <vivek.gautam@arm.com>
+Change-Id: I3ec955dcc303718a80e4ecbe3ea9673e947d1ae4
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/f6ed3b0f92eeaf380638f77d8b5ace805fac=
b301]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../PcieAcpiTableGeneratorLib.inf             |   9 +
+ .../PcieIortGenerator.c                       | 210 +++++++++++++++++-
+ Platform/ARM/SgiPkg/RdN2/RdN2.dsc             |   4 +
+ Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc     |   5 +
+ Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc     |   5 +
+ Platform/ARM/SgiPkg/SgiPlatform.dec           |   7 +
+ 6 files changed, 228 insertions(+), 12 deletions(-)
+
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcp=
iTableGeneratorLib.inf b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGenerator=
Lib/PcieAcpiTableGeneratorLib.inf
+index 7d909c2bcb..577b09abee 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieAcpiTableG=
eneratorLib.inf
+@@ -41,11 +41,20 @@
+ [FixedPcd]=0D
+   gArmPlatformTokenSpaceGuid.PcdClusterCount=0D
+   gArmPlatformTokenSpaceGuid.PcdCoreCount=0D
++  gArmSgiTokenSpaceGuid.PcdChipCount=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkCountPerChip=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkPortDevIdOffset=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkPortPciex40DevIdBase=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkDmaNumCh=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlk0Idx=0D
++  gArmSgiTokenSpaceGuid.PcdMaxAddressBitsPerChip=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuDevIDBase=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuEventGsiv=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuGErrorGsiv=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuPriGsiv=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuSyncGsiv=0D
++  gArmSgiTokenSpaceGuid.PcdRemoteCxlMemory=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuBase=0D
+ =0D
+ [Protocols]=0D
+   gEfiAcpiTableProtocolGuid          ## CONSUMES=0D
+diff --git a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIor=
tGenerator.c b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIo=
rtGenerator.c
+index 97885c733a..33bb515074 100644
+--- a/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIortGenera=
tor.c
++++ b/Platform/ARM/SgiPkg/Library/PcieAcpiTableGeneratorLib/PcieIortGenera=
tor.c
+@@ -20,10 +20,15 @@
+=20
+ #include "SgiAcpiHeader.h"
+ #include "SgiPlatform.h"
++#include "IoVirtSoCExp.h"
+=20
+ /* Number of Device IDs =3D (Bus * Number of devices * Number of function=
s) */
+ #define PCI_NUM_IDS(Bus) (Bus * 32 * 8)
+=20
++#define SMMU_REGISTER_BLOCK_SIZE 0x2000000
++
++#define SOC_EXPANSION_ENABLED() (FixedPcdGet32(PcdIoVirtBlkCountPerChip) =
> 0)
++
+ #pragma pack(1)
+=20
+ typedef struct
+@@ -38,13 +43,25 @@ typedef struct
+   EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE       RcIdMap[];
+ } ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE;
+=20
++typedef struct
++{
++  EFI_ACPI_6_0_IO_REMAPPING_NAMED_COMP_NODE  DmaNode;
++  CONST CHAR8                                Name[16];
++  EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE         DmaIdMap[9];
++} RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE;
++
++typedef struct
++{
++  RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE       DmaSocExpNode[2];
++} RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE;
++
+ typedef struct
+ {
+   EFI_ACPI_6_0_IO_REMAPPING_SMMU3_NODE     SmmuNode;
+   EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE       SmmuIdMap[];
+ } ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE;
+=20
+-typedef struct=20
++typedef struct
+ {
+   EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
+   ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * ItsBase;
+@@ -53,6 +70,7 @@ typedef struct
+   UINTN ItsNodesSize;
+   UINTN SmmuNodesSize;
+   UINTN RcNodesSize;
++  UINTN TableSize;
+   UINTN MaxTableSize;
+ } IORT_GENERATOR_CONTEXT;
+=20
+@@ -134,6 +152,153 @@ AddHeader (
+   CopyMem(Header, &TemplateHeader, sizeof(TemplateHeader));
+ }
+=20
++#if SOC_EXPANSION_ENABLED()
++STATIC
++ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *
++UpdateIdMaps(
++    IN OUT IORT_GENERATOR_CONTEXT *Context,
++    IN UINTN Chip,
++    IN UINTN ItsIdx
++    )
++{
++  EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE SmmuIdMap[] =3D {
++    {
++      DMA_STREAM_ID_BASE(0),
++      (FixedPcdGet32 (PcdIoVirtSocExpBlkDmaNumCh) + 1),
++      DMA_STREAM_ID_BASE(0),
++    },
++    {
++      DMA_STREAM_ID_BASE(1),
++      (FixedPcdGet32 (PcdIoVirtSocExpBlkDmaNumCh) + 1),
++      DMA_STREAM_ID_BASE(1),
++    }
++  };
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE * SmmuSocExpNode;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE * ItsSocExpNode;
++  EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
++  UINT32 *NumIdMappings;
++  UINTN Idx;
++  UINTN TemplateSize;
++
++  Header =3D Context->Header;
++  ItsSocExpNode =3D (ARM_EFI_ACPI_6_0_IO_REMAPPING_ITS_NODE *)
++            ((UINT8 *) Context->Header + Context->Header->Header.Length);
++  SmmuSocExpNode =3D (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *)
++                    ((UINT8 *)ItsSocExpNode + sizeof(TemplateIts));
++
++  NumIdMappings =3D &SmmuSocExpNode->SmmuNode.Node.NumIdMappings;
++  TemplateSize =3D
++    sizeof (TemplateSmmu) + \
++        (sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE) * \
++         TemplateSmmu.SmmuNode.Node.NumIdMappings);
++
++  /* Copy ITS Node template. */
++  CopyMem (
++      ItsSocExpNode,
++      &TemplateIts,
++      sizeof(TemplateIts)
++      );
++  ItsSocExpNode->ItsIdentifiers =3D ItsIdx;
++  Header->Header.Length +=3D sizeof (TemplateIts);
++  Header->NumNodes++;
++
++  /* Copy SMMU node template. */
++  CopyMem (
++      SmmuSocExpNode,
++      &TemplateSmmu,
++      TemplateSize
++      );
++  Header->Header.Length +=3D TemplateSize;
++  SmmuSocExpNode->SmmuNode.Node.Length =3D TemplateSize;
++  Header->NumNodes++;
++
++  /* Update SMMU ID mappings for the two DMA devices */
++  CopyMem (
++      &SmmuSocExpNode->SmmuIdMap[*NumIdMappings],
++      SmmuIdMap,
++      sizeof (SmmuIdMap)
++      );
++  *NumIdMappings +=3D 2;
++  Header->Header.Length +=3D sizeof (SmmuIdMap);
++  SmmuSocExpNode->SmmuNode.Node.Length +=3D sizeof (SmmuIdMap);
++
++  /* Now update the OutputReference for all SMMU Id mappings */
++  for(Idx =3D 0; Idx < *NumIdMappings; Idx++) {
++    SmmuSocExpNode->SmmuIdMap[Idx].OutputReference =3D
++      (UINT32)((UINTN)ItsSocExpNode - (UINTN)Context->Header);
++  }
++
++  /* Update the SMMU base address for each chip */
++  SmmuSocExpNode->SmmuNode.Base =3D
++    (FixedPcdGet32 (PcdSmmuBase) +
++     (SMMU_REGISTER_BLOCK_SIZE * FixedPcdGet32(PcdIoVirtSocExpBlk0Idx)) +
++     SGI_REMOTE_CHIP_MEM_OFFSET (Chip));
++
++  return SmmuSocExpNode;
++}
++
++STATIC
++VOID
++GenerateSocExpNodes(
++    IN OUT IORT_GENERATOR_CONTEXT *Context,
++    IN     UINTN Chip,
++    IN     UINTN ItsIdx
++    )
++{
++  RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE DmaNodeTemplate =3D {
++    {
++      ARM_RD_ACPI_IO_VIRT_BLK_DMA_NC_INIT(0),
++      ARM_RD_ACPI_IO_VIRT_BLK_DMA_NC_INIT(1),
++    },
++  };
++  RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE *DmaNode;
++  ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE * SmmuSocExpNode;
++  RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE * DmaSocExpNode;
++  EFI_ACPI_6_0_IO_REMAPPING_TABLE * Header;
++  UINTN DmaIdx;
++  UINTN NodeIdx;
++  STATIC UINTN DmaNum =3D 0;
++
++  SmmuSocExpNode =3D UpdateIdMaps(Context, Chip, ItsIdx);
++  Header =3D Context->Header;
++  DmaNode =3D (RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE *)
++    ((UINT8 *) Header + Header->Header.Length);
++
++  CopyMem (
++      DmaNode,
++      &DmaNodeTemplate,
++      sizeof (RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE)
++      );
++  Header->NumNodes++;
++  Header->Header.Length +=3D sizeof(DmaNodeTemplate);
++
++  /* Each SoC expansion block has 2 DMAs */
++  for(DmaIdx =3D 0; DmaIdx < 2; DmaIdx++) {
++    DmaSocExpNode =3D &DmaNode->DmaSocExpNode[DmaIdx];
++
++    /* Update the object reference name */
++    AsciiSPrint ((CHAR8 *)DmaSocExpNode->Name, sizeof (DmaSocExpNode->Nam=
e),
++                 "\\_SB_.DMA%d", DmaNum++);
++
++    for(NodeIdx =3D 0; NodeIdx < DmaSocExpNode->DmaNode.Node.NumIdMapping=
s; NodeIdx++) {
++      DmaSocExpNode->DmaIdMap[NodeIdx].OutputReference =3D
++        (UINT32)((UINTN)SmmuSocExpNode - (UINTN)Header);
++    }
++  }
++}
++
++STATIC
++VOID
++AddSocExpNodes (IORT_GENERATOR_CONTEXT *Context, UINTN NumberHostBridges)
++{
++  UINTN Chip;
++
++  for (Chip =3D 0; Chip < FixedPcdGet32 (PcdChipCount); Chip++) {
++     GenerateSocExpNodes(Context, Chip, NumberHostBridges + Chip);
++  }
++}
++#endif
++
+ STATIC
+ VOID
+ AddItsNodes (
+@@ -158,7 +323,7 @@ AddItsNodes (
+         );
+     CurrentNode->ItsIdentifiers =3D IoBlock->HostbridgeId;
+     CurrentNode++;
+-=20=20=20=20
++
+     IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
+         sizeof (SGI_PCIE_IO_BLOCK) +
+         (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
+@@ -183,8 +348,8 @@ AddSmmuNodes (
+   UINTN ItsOutputReference;
+   UINT32 *NumIdMappings;
+   UINTN TemplateSize;
+-=20
+-  Header =3D Context->Header;=20
++
++  Header =3D Context->Header;
+   SmmuBase =3D Context->SmmuBase;
+   CurrentNode =3D SmmuBase;
+   ItsNodes =3D Context->ItsBase;
+@@ -206,7 +371,7 @@ AddSmmuNodes (
+     for (LoopRootPort =3D 0; LoopRootPort < IoBlock->Count; LoopRootPort+=
+) {
+       IdMapping[*NumIdMappings].OutputBase =3D
+         PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Address) +
+-        RootPorts[LoopRootPort].BaseInterruptId;=20
++        RootPorts[LoopRootPort].BaseInterruptId;
+       IdMapping[*NumIdMappings].InputBase =3D
+         IdMapping[*NumIdMappings].OutputBase;
+       IdMapping[*NumIdMappings].NumIds =3D
+@@ -221,9 +386,9 @@ AddSmmuNodes (
+     Header->NumNodes++;
+     CurrentNode->SmmuNode.Node.Length =3D NodeSize;
+=20
+-    CurrentNode =3D=20
++    CurrentNode =3D
+       (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *) ((UINT8 *)Current=
Node + NodeSize);
+-=20=20=20=20
++
+     IoBlock =3D (SGI_PCIE_IO_BLOCK *) ((UINT8 *)IoBlock +
+         sizeof (SGI_PCIE_IO_BLOCK) +
+         (sizeof (SGI_PCIE_DEVICE) * IoBlock->Count));
+@@ -256,7 +421,7 @@ GetSmmuNode (
+       CurrentNode->SmmuNode.Node.NumIdMappings *
+       sizeof(EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE);
+=20
+-    CurrentNode =3D=20
++    CurrentNode =3D
+       (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *) ((UINT8 *)Current=
Node + NodeSize);
+   }
+=20
+@@ -297,7 +462,7 @@ AddSegmentMappings (
+           PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Size) - 1;
+         IdMapping[*NumIdMappings].OutputBase =3D
+           PCI_NUM_IDS(RootPorts[LoopRootPort].Bus.Address) +
+-          RootPorts[LoopRootPort].BaseInterruptId;=20
++          RootPorts[LoopRootPort].BaseInterruptId;
+         IdMapping[*NumIdMappings].OutputReference =3D SmmuOffset;
+         *NumIdMappings +=3D 1;
+       }
+@@ -323,7 +488,7 @@ AddRcNodes (
+   UINTN BlocksProcessed =3D 0;
+   UINTN Segment =3D 0;
+=20
+-  Header =3D Context->Header;=20
++  Header =3D Context->Header;
+   Nodes =3D Context->RcNodeBase;
+=20
+   while (BlocksProcessed < IoBlockList->BlockCount) {
+@@ -400,10 +565,28 @@ GenerateContext (
+   /*Id mapping nodes */
+   Context->RcNodesSize +=3D
+     NumberRootPorts * sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE);
++
+   Context->MaxTableSize =3D Context->ItsNodesSize +
+                           Context->SmmuNodesSize +
+                           Context->RcNodesSize +
+-                           sizeof(TemplateHeader);
++                          sizeof(TemplateHeader);
++
++#if SOC_EXPANSION_ENABLED()
++  /* Assuming only one node per chip is present on the platform. */
++  Context->MaxTableSize +=3D sizeof (RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_N=
ODE) *
++    FixedPcdGet32 (PcdChipCount);
++  Context->MaxTableSize +=3D sizeof (TemplateIts) * FixedPcdGet32 (PcdChi=
pCount);
++  Context->MaxTableSize +=3D
++    (sizeof (TemplateSmmu) +
++     (sizeof (EFI_ACPI_6_0_IO_REMAPPING_ID_TABLE) * 2)) *
++    FixedPcdGet32 (PcdChipCount);
++  Context->MaxTableSize +=3D
++    (sizeof(RD_IOVIRT_SOC_EXP_IO_REMAPPING_DMA_NODE) * 2) *
++    FixedPcdGet32 (PcdChipCount);
++#endif
++
++  Context->TableSize =3D Context->MaxTableSize;
++
+   Context->Header =3D (EFI_ACPI_6_0_IO_REMAPPING_TABLE *)AllocateZeroPool=
 (Context->MaxTableSize);
+   if (Context->Header =3D=3D NULL) {
+     return EFI_OUT_OF_RESOURCES;
+@@ -414,7 +597,7 @@ GenerateContext (
+     (ARM_EFI_ACPI_6_0_IO_REMAPPING_PCIE_SMMU3_NODE *)((UINT8 *)Context->I=
tsBase + Context->ItsNodesSize);
+   Context->RcNodeBase =3D
+     (ARM_EFI_ACPI_6_0_IO_REMAPPING_RC_NODE *)((UINT8 *) Context->SmmuBase=
 + Context->SmmuNodesSize);
+-=20=20
++
+   return EFI_SUCCESS;
+ }
+=20
+@@ -457,6 +640,9 @@ GenerateAndInstallIortTable (
+=20
+   AddRcNodes (IoBlockList, &Context);
+=20
++#if SOC_EXPANSION_ENABLED()
++  AddSocExpNodes (&Context, NumberHostBridges);
++#endif
+   ASSERT (Context.Header->Header.Length <=3D Context.MaxTableSize);
+=20
+   Status =3D gBS->LocateProtocol (
+diff --git a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc b/Platform/ARM/SgiPkg/RdN2/=
RdN2.dsc
+index 611d4f0370..c13cc6b5cb 100644
+--- a/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2/RdN2.dsc
+@@ -49,6 +49,10 @@ DEFINE PCIE_ENABLE             =3D TRUE
+   gArmPlatformTokenSpaceGuid.PcdCoreCount|1=0D
+   gArmPlatformTokenSpaceGuid.PcdClusterCount|16=0D
+ =0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlk0Idx|4=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkCountPerChip|5=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkUartEnable|1=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Components Section - list of all EDK II Modules needed by this Platform=
=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg1/RdN2Cfg1.dsc
+index 4da6586d60..59488feea2 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg1/RdN2Cfg1.dsc
+@@ -54,6 +54,11 @@ DEFINE PCIE_ENABLE             =3D TRUE
+   gArmPlatformTokenSpaceGuid.PcdCoreCount|1=0D
+   gArmPlatformTokenSpaceGuid.PcdClusterCount|8=0D
+ =0D
++  # IO virtualization block=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkCountPerChip|2=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlk0Idx|1=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkUartEnable|1=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Components Section - list of all EDK II Modules needed by this Platform=
=0D
+diff --git a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc b/Platform/ARM/SgiP=
kg/RdN2Cfg2/RdN2Cfg2.dsc
+index 8e0d8169bf..8291dc3865 100644
+--- a/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
++++ b/Platform/ARM/SgiPkg/RdN2Cfg2/RdN2Cfg2.dsc
+@@ -52,6 +52,11 @@ DEFINE PCIE_ENABLE             =3D TRUE
+   # Number of chips in the multi-chip package=0D
+   gArmSgiTokenSpaceGuid.PcdChipCount|4=0D
+ =0D
++  # IO virtualization block=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkCountPerChip|2=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlk0Idx|1=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkUartEnable|1=0D
++=0D
+ #########################################################################=
#######=0D
+ #=0D
+ # Components Section - list of all EDK II Modules needed by this Platform=
=0D
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.dec b/Platform/ARM/SgiPkg/Sgi=
Platform.dec
+index 5a3fbe94ef..ca995934b3 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.dec
++++ b/Platform/ARM/SgiPkg/SgiPlatform.dec
+@@ -117,5 +117,12 @@
+   gArmSgiTokenSpaceGuid.PcdDramBlock2AddrChip2|0|UINT64|0x00000033=0D
+   gArmSgiTokenSpaceGuid.PcdDramBlock2AddrChip3|0|UINT64|0x00000034=0D
+ =0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkPortDevIdOffset|0|UINT32|0x00001024=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkPortPciex40DevIdBase|0|UINT32|0x00001=
025=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkDmaNumCh|0|UINT32|0x00001026=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlk0Idx|0|UINT32|0x00001027=0D
++  gArmSgiTokenSpaceGuid.PcdRemoteCxlMemory|FALSE|BOOLEAN|0x00001006=0D
++=0D
++=0D
+ [Ppis]=0D
+   gNtFwConfigDtInfoPpiGuid     =3D { 0x6f606eb3, 0x9123, 0x4e15, { 0xa8, =
0x9b, 0x0f, 0xac, 0x66, 0xef, 0xd0, 0x17 } }=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0009-Platform-Sgi-def=
ine-SMMU-PCDs-for-dynamic-IORT.patch b/meta-arm-bsp/recipes-bsp/uefi/files/=
rdn2/0009-Platform-Sgi-define-SMMU-PCDs-for-dynamic-IORT.patch
new file mode 100644
index 000000000000..1dac8155ce20
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0009-Platform-Sgi-define-SMM=
U-PCDs-for-dynamic-IORT.patch
@@ -0,0 +1,36 @@
+From 6c1d530506665830f5d7f770cb66b287d82f9405 Mon Sep 17 00:00:00 2001
+From: Vijayenthiran Subramaniam <vijayenthiran.subramaniam@arm.com>
+Date: Mon, 9 Aug 2021 17:15:20 +0530
+Subject: [PATCH] Platform/Sgi: define SMMU PCDs for dynamic IORT
+
+Carry the SMMU device ID and interrupt PCD declarations from the
+refinfra IORT parameterization change. The dynamic PCIe IORT generator
+uses these values. The static IORT table changes in the original commit
+are not needed with this upstream platform revision.
+
+Signed-off-by: Vivek Gautam <vivek.gautam@arm.com>
+Signed-off-by: Vijayenthiran Subramaniam <vijayenthiran.subramaniam@arm.co=
m>
+Change-Id: If631ad3695fb5c7a87c11906fa2331d328fd3495
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/8162c9e4e9ae03216da160fb3fe28275ad31=
df23]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/SgiPlatform.dec | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/Platform/ARM/SgiPkg/SgiPlatform.dec b/Platform/ARM/SgiPkg/Sgi=
Platform.dec
+index ca995934b3..8662746013 100644
+--- a/Platform/ARM/SgiPkg/SgiPlatform.dec
++++ b/Platform/ARM/SgiPkg/SgiPlatform.dec
+@@ -88,6 +88,11 @@
+   # SMMU=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuBase|0|UINT64|0x0000001D=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuSize|0|UINT32|0x0000001E=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuDevIDBase|0|UINT32|0x00001100=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuEventGsiv|0|UINT32|0x00001101=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuGErrorGsiv|0|UINT32|0x00001102=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuPriGsiv|0|UINT32|0x00001103=0D
++  gArmSgiTokenSpaceGuid.PcdSmmuSyncGsiv|0|UINT32|0x00001104=0D
+ =0D
+   # GPIO Controller=0D
+   gArmSgiTokenSpaceGuid.PcdGpioController0BaseAddress|0|UINT32|0x0000001F=
=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0010-Platform-Sgi-use=
-FdtLib-and-BaseMemoryLib-for-PCIe-t.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0010-Platform-Sgi-use-FdtLib-and-BaseMemoryLib-for-PCIe-t.patch
new file mode 100644
index 000000000000..2855f7c34072
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0010-Platform-Sgi-use-FdtLib=
-and-BaseMemoryLib-for-PCIe-t.patch
@@ -0,0 +1,48 @@
+From 8f86a110b0561d8aa441a1fd74d492adcee23574 Mon Sep 17 00:00:00 2001
+From: Jon Mason <jon.mason@arm.com>
+Date: Mon, 2 Nov 2026 14:09:18 -0500
+Subject: [PATCH] Platform/Sgi: use FdtLib and BaseMemoryLib for PCIe
+ topology
+
+Use the FdtLib property accessor exposed by current EDK2 and declare BaseM=
emoryLib for the copied PCIe topology data.
+
+Upstream-Status: Pending
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf | 1 +
+ Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c  | 3 ++-
+ 2 files changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf=
 b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
+index 45165ecbbd..5d120c7b83 100644
+--- a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
++++ b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPei.inf
+@@ -18,6 +18,7 @@
+   Platform/ARM/SgiPkg/SgiPlatform.dec=0D
+ =0D
+ [LibraryClasses]=0D
++  BaseMemoryLib=0D
+   FdtLib=0D
+   PeimEntryPoint=0D
+ =0D
+diff --git a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c =
b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
+index aea9d3b078..fd2dfb6989 100644
+--- a/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
++++ b/Platform/ARM/SgiPkg/Library/SgiPlatformPei/SgiPlatformPeim.c
+@@ -6,6 +6,7 @@
+ *=0D
+ **/=0D
+ =0D
++#include <Library/BaseMemoryLib.h>=0D
+ #include <Library/DebugLib.h>=0D
+ #include <Library/FdtLib.h>=0D
+ #include <Library/HobLib.h>=0D
+@@ -86,7 +87,7 @@ GetSgiSystemId (
+     HobData->MultiChipMode =3D Fdt32ToCpu (*Property);=0D
+   }=0D
+ =0D
+-  IoBlockListHead =3D fdt_getprop(NtFwCfgDtBlob, Offset, "pcie-mmap", NUL=
L);=0D
++  IoBlockListHead =3D FdtGetProp (NtFwCfgDtBlob, Offset, "pcie-mmap", NUL=
L);=0D
+   if (IoBlockListHead =3D=3D NULL) {=0D
+     DEBUG ((DEBUG_WARN, "%s property not found\n", "pcie-mmap"));=0D
+   } else {=0D
diff --git a/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0011-Platform-Sgi-add=
-helper-macros-for-DMA-Named-Compone.patch b/meta-arm-bsp/recipes-bsp/uefi/=
files/rdn2/0011-Platform-Sgi-add-helper-macros-for-DMA-Named-Compone.patch
new file mode 100644
index 000000000000..f009c99e3f44
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/uefi/files/rdn2/0011-Platform-Sgi-add-helper=
-macros-for-DMA-Named-Compone.patch
@@ -0,0 +1,178 @@
+From bb78caea0c827e3e545a4ee1b56627369f00549c Mon Sep 17 00:00:00 2001
+From: Thomas Abraham <thomas.abraham@arm.com>
+Date: Sun, 10 Jul 2022 20:55:10 +0530
+Subject: [PATCH] Platform/Sgi: add helper macros for DMA Named Component
+ IORT nodes
+
+Add preprocessor macros for DMA named component nodes of IORT table
+that can be used to describe the IO topology connected to the IO
+Virtualization block. An IO virtualization block could be used to
+connect PCIe root bus or non-PCIe SoC expansion peripherals.
+
+The SoC expansion block that connects to the IO Virtualization block
+includes PL330 DMA controllers that connect with SMMUv3 present in
+the IO virtualization block in the following manner:
+
+    0x0  -------------   0x30000   ------------
+        |  DMA device |---------->|    SMMU    |
+        |    (ID)     |           | (StreamID) |
+    0x9  -------------   0x30009   ------------
+
+The DMA controller consists of 8 data channels and 1 instruction
+channel. The device IDs emitted by the DMA go to the SMMUv3 as
+StreamID and the SMMUv3 programs the corresponding translation
+contexts.
+
+The peripherals in the SoC expansion block are connected to one of
+the x16/x8/x4_1/x4_0 ports of IO virtualization block. Each of these
+ports have a base DeviceID that is added to the StreamID of devices
+to create the IDs sent to the SMMUv3 and ITS.
+
+Stream ID coming at SMMUv3 is calculated as below:
+    Stream ID =3D DMA Channel Index + Base PCI port index, e.g.
+
+For example, for channel 1 of DMA0 device (connected to x16 port
+whose baseID is 0x30000, the streamID that SMMUv3 sees is:
+    (1 + 0x30000) =3D 0x30001.
+
+Change-Id: Id10d0d402621bfde0b5ac74ab93a095601897bf3
+Signed-off-by: Thomas Abraham <thomas.abraham@arm.com>
+Signed-off-by: Vivek Gautam <vivek.gautam@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/reference=
-design/platsw/edk2-platforms/-/commit/aa127aecde0862dea4ae284d511f598ab781=
1601]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ Platform/ARM/SgiPkg/Include/IoVirtSoCExp.h | 103 ++++++++++++++++++++-
+ Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc  |   4 +
+ 2 files changed, 105 insertions(+), 2 deletions(-)
+
+diff --git a/Platform/ARM/SgiPkg/Include/IoVirtSoCExp.h b/Platform/ARM/Sgi=
Pkg/Include/IoVirtSoCExp.h
+index ab20f7b141..1c76d897fd 100644
+--- a/Platform/ARM/SgiPkg/Include/IoVirtSoCExp.h
++++ b/Platform/ARM/SgiPkg/Include/IoVirtSoCExp.h
+@@ -1,5 +1,5 @@
+-/** @file=0D
+-*=0D
++/** @file
++*
+ *  Copyright (c) 2023, Arm Limited. All rights reserved.=0D
+ *=0D
+ *  SPDX-License-Identifier: BSD-2-Clause-Patent=0D
+@@ -186,3 +186,102 @@
+       Return (RBUF)                                                      =
      \=0D
+     } /* end Method(_CRS) */                                             =
      \=0D
+   }=0D
++
++// x16/x8/x4_1/x4_0 ports of the IO virtualization block to which the PCIe
++// root bus or the SoC expansion block is connected.
++typedef enum {
++  PCIex4_0,
++  PCIex4_1,
++  PCIex8,
++  PCIex16,
++} ARM_RD_PCIE_PORT_ID;
++
++// x16/x8/x4_1/x4_0 ports of the IO virtualization block have a base
++// DeviceID that is added to the StreamID of the devices connected
++// to ports to create the IDs sent to the SMMUv3 and ITS.
++//
++// Stream ID coming at SMMUv3 is calculated as below:
++//    Stream ID =3D DMA base Stream/deviceID +
++//                DMA Channel Index + deviceID for port
++// On each IO-virtualization SoC expansion block the base DeviceID
++// for DMA is 0.
++#define DEV_ID_BASE(Port)                                                =
      \
++    FixedPcdGet32 (PcdIoVirtBlkPortPciex40DevIdBase) +                   =
      \
++    (FixedPcdGet32 (PcdIoVirtBlkPortDevIdOffset) * Port)
++
++// StreamID base for PL330 DMA0 controller
++// IO virtualization SoC expansion block has DMA-0 and DMA-1 connected
++// to PCIex4_1 and PCIex16 ports respectively.
++#define DMA_STREAM_ID_BASE(DmaIdx)                                       =
      \
++    ( DmaIdx =3D=3D 0 ? DEV_ID_BASE(PCIex4_1) :                          =
          \
++      DmaIdx =3D=3D 1 ? DEV_ID_BASE(PCIex16) :                           =
          \
++      0 )
++
++/** Helper macro for ID mapping table initialization of DMA Named Compone=
nt
++    IORT node.
++
++    See Table 4 of Arm IORT specification, version E.b.
++
++    Output StreamID for a channel can be calculated as -
++    ((IDBase for x16/x8/x4_1/x4_0) + BaseSID of DMA controller) + Channel=
 Idx).
++
++    @param [in] DmaIdx            Index of DMA pl330 controller connected=
 to
++                                  a IO virtualization SoC expansion block.
++    @param [in] ChStreamIdx       Channel index within one DMA controller=
 -
++                                  0 to 8 that includes 8 data channels, a=
nd
++                                  one instruction channel.
++**/
++#define DMA_NC_ID_TABLE_INIT(DmaIdx, ChStreamIdx)                        =
      \
++  {                                                                      =
      \
++    ChStreamIdx,                                       /* InputBase */   =
      \
++    0,                                                 /* NumIds */      =
      \
++    (DMA_STREAM_ID_BASE(DmaIdx % 2) + ChStreamIdx),    /* OutputBase */  =
      \
++    0x0,                                               /* OutputReference=
 */   \
++    EFI_ACPI_IORT_ID_MAPPING_FLAGS_SINGLE,             /* Flags */       =
      \
++  }
++
++/** Helper macro for DMA Named Component node initialization for Arm Iort
++    table.
++
++    See Table 13 of Arm IORT specification, version E.b.
++
++    @param [in] DmaIdx            Index of DMA pl330 controller connected=
 to
++                                  a IO virtualization SoC expansion block.
++**/
++#define ARM_RD_ACPI_IO_VIRT_BLK_DMA_NC_INIT(DmaIdx)                      =
      \
++  /* RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE */                               =
      \
++  {                                                                      =
      \
++    /* EFI_ACPI_6_0_IO_REMAPPING_NAMED_COMP_NODE */                      =
      \
++    {                                                                    =
      \
++      {                                                                  =
      \
++        EFI_ACPI_IORT_TYPE_NAMED_COMP,                       /* Type */  =
      \
++        sizeof (RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE),         /* Length */=
      \
++        4,                                                   /* Revision =
*/    \
++        0,                                                   /* Identifie=
r */  \
++        9,                                          /* NumIdMappings */  =
      \
++        OFFSET_OF (RD_IOVIRT_SOC_EXP_IORT_DMA_NC_NODE, DmaIdMap)         =
      \
++                                                    /* IdReference */    =
      \
++      },                                                                 =
      \
++      0x0,                                          /* Flags */          =
      \
++      0x0,                                          /* CacheCoherent */  =
      \
++      0x0,                                          /* AllocationHints */=
      \
++      0x0,                                          /* Reserved */       =
      \
++      0x0,                                          /* MemoryAccessFlags =
*/    \
++      0x30,                                         /* AddressSizeLimit *=
/     \
++    },                                                                   =
      \
++    {                                                                    =
      \
++      /* Object RefName */                                               =
      \
++    },                                                                   =
      \
++    /* ID mapping table */                                               =
      \
++    {                                                                    =
      \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 0),              /* Data Channel - 0 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 1),              /* Data Channel - 1 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 2),              /* Data Channel - 2 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 3),              /* Data Channel - 3 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 4),              /* Data Channel - 4 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 5),              /* Data Channel - 5 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 6),              /* Data Channel - 6 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 7),              /* Data Channel - 7 *=
/     \
++      DMA_NC_ID_TABLE_INIT(DmaIdx, 8),              /* Instruction Channe=
l */  \
++    },                                                                   =
      \
++  }
+diff --git a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc b/Platform/ARM/SgiP=
kg/SgiMemoryMap2.dsc.inc
+index 675bde8352..6c1bbc9b51 100644
+--- a/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
++++ b/Platform/ARM/SgiPkg/SgiMemoryMap2.dsc.inc
+@@ -73,6 +73,10 @@
+   gArmSgiTokenSpaceGuid.PcdSmmuBase|0x40000000=0D
+   gArmSgiTokenSpaceGuid.PcdSmmuSize|0x10000000=0D
+ =0D
++  # IO virtualization SoC expansion block=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtBlkPortDevIdOffset|0x10000=0D
++  gArmSgiTokenSpaceGuid.PcdIoVirtSocExpBlkDmaNumCh|8=0D
++=0D
+   # GPIO controller=0D
+   gArmSgiTokenSpaceGuid.PcdGpioController0BaseAddress|0x0C1D0000=0D
+   gArmSgiTokenSpaceGuid.PcdGpioController0Size|0x00010000=0D
--=20
2.54.0 (Apple Git-157)

