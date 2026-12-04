Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2731.1796406404298852985
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 09:46:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=VnMRSCJ8;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E91A21576
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 09:46:40 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9D31B3F86F
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 09:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796406403; bh=fD9L7JiKO+zuk3x5USL5/VTqvG+Cy/xy3clTExumFrw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=VnMRSCJ84WIN5bvKyDfEHdEjjTEmGa8m+C/B6zz2KlNnPaTNIz94eV0hMXjfMjRcj
	 kbtK8+wReQ1BmgRD/K0BWuNp/U4jbbhX+xuRwbo9tDmZOKzfLvlYo3RGgBaXsgajK2
	 TA9KsqSXBh05EDOPaATwzPy4UXn15u2ykKEaC74I=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 2/2] arm-bsp: remove FVP boot menu delays
Date: Fri,  4 Dec 2026 12:46:42 -0500
Message-ID: <20261204174642.60887-2-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204174642.60887-1-jon.mason@arm.com>
References: <20261204174642.60887-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 04 Dec 2026 17:46:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7232
Content-Type: text/plain; charset="utf-8"

Set the EFI disk selection timeout to zero in the shared FVP CI
fragment, and the U-Boot delay to zero for fvp-base. Keep the EFI
disk default in its WIC template for other builds.

Pass PcdPlatformBootTimeOut on the EDK2 build command line in CI.
This sets the EDK2 menu delay to zero without platform patches.

These zero-second timeouts speed up boots and reduce CI timeouts
on slow FVP hosts.

Signed-off-by: Jon Mason <jon.mason@arm.com>
AI-generated: ChatGPT (OpenAI)
---
 ci/fvp.yml                                                      | 2 ++
 meta-arm-bsp/recipes-bsp/u-boot/u-boot/fvp-base/virtio-boot.cfg | 1 +
 meta-arm/files/wic/efi-disk.wks.in                              | 2 +-
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/fvp.yml b/ci/fvp.yml
index 0dc1e2602ab1..cad25f01c3ed 100644
--- a/ci/fvp.yml
+++ b/ci/fvp.yml
@@ -7,6 +7,8 @@ local_conf_header:
   testimagefvp: |
     LICENSE_FLAGS_ACCEPTED +=3D "Arm-FVP-EULA"
     IMAGE_CLASSES +=3D "fvpboot"
+    EFI_DISK_BOOT_TIMEOUT =3D "0"
+    EDK2_EXTRA_BUILD:append =3D " --pcd gEfiMdePkgTokenSpaceGuid.PcdPlat=
formBootTimeOut=3D0"
   networking_failing_tests: |
     # These tests currently fail as the wrong IP for the build host is u=
sed
     TEST_SUITES:remove =3D "opkg dnf"
diff --git a/meta-arm-bsp/recipes-bsp/u-boot/u-boot/fvp-base/virtio-boot.=
cfg b/meta-arm-bsp/recipes-bsp/u-boot/u-boot/fvp-base/virtio-boot.cfg
index 4d7763653200..8daa38cb99aa 100644
--- a/meta-arm-bsp/recipes-bsp/u-boot/u-boot/fvp-base/virtio-boot.cfg
+++ b/meta-arm-bsp/recipes-bsp/u-boot/u-boot/fvp-base/virtio-boot.cfg
@@ -1 +1,2 @@
 CONFIG_BOOTCOMMAND=3D"run virtio_boot"
+CONFIG_BOOTDELAY=3D0
diff --git a/meta-arm/files/wic/efi-disk.wks.in b/meta-arm/files/wic/efi-=
disk.wks.in
index a21e5b7fa433..dcef5ea3c19c 100644
--- a/meta-arm/files/wic/efi-disk.wks.in
+++ b/meta-arm/files/wic/efi-disk.wks.in
@@ -8,4 +8,4 @@ part / --source rootfs --fstype=3Dext4 --label root --ali=
gn 1024 --use-uuid
=20
 part swap --size 44 --label swap --fstype=3Dswap --use-uuid
=20
-bootloader --ptable gpt --timeout=3D5 --append=3D"rootwait rootfstype=3D=
ext4 console=3D${KERNEL_CONSOLE} ${@d.getVar('EFI_DISK_BOOT_ARGS') or ''}=
"
+bootloader --ptable gpt --timeout=3D${@d.getVar('EFI_DISK_BOOT_TIMEOUT')=
 or '5'} --append=3D"rootwait rootfstype=3Dext4 console=3D${KERNEL_CONSOL=
E} ${@d.getVar('EFI_DISK_BOOT_ARGS') or ''}"
--=20
2.54.0 (Apple Git-157)

