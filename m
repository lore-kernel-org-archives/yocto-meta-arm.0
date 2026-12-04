Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11195.1796399202951378224
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 07:46:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=fKZRHPWG;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A4A9C1655
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 257613F632
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796399202; bh=xfobs8h5xFoxrwgnwFDU0fudffnH7Y0Oc7z4UPsMuLc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=fKZRHPWGRRegtKMObW7su1lzGppHUJlFINCd02eU22NbfivdckKXtByo8Zor/Spck
	 MEEBnS92LcUI78zLRPRoWyOksg94x/qwcVGfNcsY98eI/QkhE6zJbaR0sfzn/hYIqQ
	 ww/DrA1HGqrc7ETdvqSo8BG11nteRoAMe4lrRVTM=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 2/3] arm/u-boot: remove upstreamed UEFI secure boot patch
Date: Fri,  4 Dec 2026 15:46:36 +0000
Message-ID: <20261204154638.1023345-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204154638.1023345-1-ross.burton@arm.com>
References: <20261204154638.1023345-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 04 Dec 2026 15:46:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7230
Content-Type: text/plain; charset="utf-8"

From: Jon Mason <jon.mason@arm.com>

The fix for building U-Boot with CONFIG_EFI_VARIABLES_PRESEED enabled
was merged upstream and is included in U-Boot v2026.10.

Remove the local patch, as it is no longer needed.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 .../u-boot/u-boot-uefi-secureboot.inc         |  4 +-
 ...uilding-with-CONFIG_EFI_VARIABLES_PR.patch | 67 -------------------
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 meta-arm/recipes-bsp/u-boot/u-boot/0001-efi_loader-fi=
x-building-with-CONFIG_EFI_VARIABLES_PR.patch

diff --git a/meta-arm/recipes-bsp/u-boot/u-boot-uefi-secureboot.inc b/met=
a-arm/recipes-bsp/u-boot/u-boot-uefi-secureboot.inc
index 14038503d9b..9053c351d5e 100644
--- a/meta-arm/recipes-bsp/u-boot/u-boot-uefi-secureboot.inc
+++ b/meta-arm/recipes-bsp/u-boot/u-boot-uefi-secureboot.inc
@@ -1,8 +1,6 @@
 FILESEXTRAPATHS:prepend :=3D "${THISDIR}/${PN}:"
=20
-SRC_URI +=3D "file://uefi-secureboot.cfg \
-            file://0001-efi_loader-fix-building-with-CONFIG_EFI_VARIABLE=
S_PR.patch \
-           "
+SRC_URI +=3D "file://uefi-secureboot.cfg"
=20
 require ${@bb.utils.contains('MACHINE_FEATURES', 'uefi-http-boot', 'u-bo=
ot-uefi-http-boot.inc', '', d)}
 require ${@bb.utils.contains('MACHINE_FEATURES', 'uefi-capsule-update', =
'u-boot-capsule-update.inc', '', d)}
diff --git a/meta-arm/recipes-bsp/u-boot/u-boot/0001-efi_loader-fix-build=
ing-with-CONFIG_EFI_VARIABLES_PR.patch b/meta-arm/recipes-bsp/u-boot/u-bo=
ot/0001-efi_loader-fix-building-with-CONFIG_EFI_VARIABLES_PR.patch
deleted file mode 100644
index f6df099a4ff..00000000000
--- a/meta-arm/recipes-bsp/u-boot/u-boot/0001-efi_loader-fix-building-wit=
h-CONFIG_EFI_VARIABLES_PR.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-From 8f5501a6118a8b889bac710560d2ba6ed420dab3 Mon Sep 17 00:00:00 2001
-From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
-Date: Wed, 24 Jun 2026 07:48:19 +0200
-Subject: [PATCH] efi_loader: fix building with CONFIG_EFI_VARIABLES_PRES=
EED=3Dy
-
-Since commit bd3f9ee679b4 ("kbuild: Bump the build system to 6.1")
-out-of-tree builds with CONFIG_EFI_VARIABLES_PRESEED=3Dy fail with error=
s
-like:
-
-    ../lib/efi_loader/efi_var_seed.S:14: Error: file not found:
-    ubootefi.var
-
-For out-of-tree build we cannot use CONFIG_EFI_VAR_SEED_FILE in the
-.incbin statement of file efi_var_seed.S.
-
-* We have to prepend $(srctree) if the path is relative.
-* We must not prepend $(srctree) if the path is absolute.
-
-Fixes: bd3f9ee679b4 ("kbuild: Bump the build system to 6.1")
-Reported-by: Jon Mason <jon.mason@arm.com>
-Closes: https://lore.kernel.org/u-boot/CAPoiz9zg4OXgHo5J3WtJHKOEuWOdCDru=
gWfAt6Z+d71j=3D+q8oA@mail.gmail.com/T/#mffaca10a9e812d03eceafad59999a02e5=
7258b9a
-Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
-
-Upstream-Status: Submitted [https://lists.denx.de/pipermail/u-boot/2026-=
June/622729.html]
-Signed-off-by: Jon Mason <jon.mason@arm.com>
----
- lib/efi_loader/Makefile       | 7 +++++--
- lib/efi_loader/efi_var_seed.S | 4 +---
- 2 files changed, 6 insertions(+), 5 deletions(-)
-
-diff --git a/lib/efi_loader/Makefile b/lib/efi_loader/Makefile
-index f490081f6542..d28db04b8709 100644
---- a/lib/efi_loader/Makefile
-+++ b/lib/efi_loader/Makefile
-@@ -73,8 +73,11 @@ obj-$(CONFIG_EFI_SIGNATURE_SUPPORT) +=3D efi_signatur=
e.o
- obj-$(CONFIG_EFI_ECPT) +=3D efi_conformance.o
- obj-$(CONFIG_EFI_DEBUG_SUPPORT) +=3D efi_debug_support.o
-=20
--EFI_VAR_SEED_FILE :=3D $(subst $\",,$(CONFIG_EFI_VAR_SEED_FILE))
--$(obj)/efi_var_seed.o: $(srctree)/$(EFI_VAR_SEED_FILE)
-+TMP_VAR_SEED :=3D $(subst $\",,$(CONFIG_EFI_VAR_SEED_FILE))
-+EFI_VAR_SEED_FILE :=3D $(if $(filter /% ,$(TMP_VAR_SEED)) \
-+  ,$(TMP_VAR_SEED),$(srctree)/$(TMP_VAR_SEED))
-+AFLAGS_efi_var_seed.o :=3D -DEFI_VAR_SEED_FILE=3D\"$(EFI_VAR_SEED_FILE)=
\"
-+$(obj)/efi_var_seed.o: $(EFI_VAR_SEED_FILE)
-=20
- ifeq ($(CONFIG_EFI_CAPSULE_AUTHENTICATE),y)
- capsule_crt_path=3D($(subst $(quote),,$(CONFIG_EFI_CAPSULE_CRT_FILE)))
-diff --git a/lib/efi_loader/efi_var_seed.S b/lib/efi_loader/efi_var_seed=
.S
-index e0a40cf46c8d..008a505d19ef 100644
---- a/lib/efi_loader/efi_var_seed.S
-+++ b/lib/efi_loader/efi_var_seed.S
-@@ -5,13 +5,11 @@
-  * Copyright (c) 2020, Heinrich Schuchardt <xypron.glpk@gmx.de>
-  */
-=20
--#include <config.h>
--
- .section .rodata.efi_seed.init,"a"
- .balign 16
- .global __efi_var_file_begin
- __efi_var_file_begin:
--.incbin CONFIG_EFI_VAR_SEED_FILE
-+.incbin EFI_VAR_SEED_FILE
- .global __efi_var_file_end
- __efi_var_file_end:
- .balign 16
--=20
2.43.0

