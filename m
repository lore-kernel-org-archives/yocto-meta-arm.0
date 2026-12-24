Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11651.1798128930386653476
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 08:15:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=foss header.b=JslghtRZ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D8D3D1476;
	Thu, 24 Dec 2026 08:15:26 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4D1173F85F;
	Thu, 24 Dec 2026 08:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798128929; bh=uGc9hjHksVddJmH76nnRaPFOvI4WawF1gwXcENzgJZc=;
	h=From:To:Cc:Subject:Date:From;
	b=JslghtRZ+I6Ltvus6yHFmzlx0Dxotf7J0Jyi2yPGl2L05kjfprjSK1YBsVI0a8w2b
	 6FHGpoFk3XDxQw2DteW6DEEEcwPfnhtTeKjyUjMw6YvH/dWIOAZLGmc2Iyl8eu7IKP
	 DDESU46p4+udavs8myKV57aOEt4by0NkRr41N/1Q=
From: jon.mason@arm.com
To: meta-arm@lists.yoctoproject.org
Cc: Jon Mason <jon.mason@arm.com>
Subject: [PATCH] CI: refresh meta-secure-core staging patch
Date: Thu, 24 Dec 2026 11:15:28 -0500
Message-ID: <20261224161528.10499-1-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 24 Dec 2026 16:15:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7267
Content-Type: text/plain; charset="utf-8"

From: Jon Mason <jon.mason@arm.com>

The meta-secure-core master branch now has the boolean noexec and
nostamp changes from commit 4bf94de. The staging patch tries to
apply those changes again, so kas fails before starting BitBake.

Regenerate the patch against the current upstream revision. Correct
the initramfs bundle and module-signing boolean checks while doing
so.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 meta-secure-core.patch | 119 ++++++++++++-----------------------------
 1 file changed, 35 insertions(+), 84 deletions(-)

diff --git a/meta-secure-core.patch b/meta-secure-core.patch
index d047c77461e5..0ee034821410 100644
--- a/meta-secure-core.patch
+++ b/meta-secure-core.patch
@@ -1,7 +1,7 @@
-diff --git c/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb w/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
-index 7ccf219..0ac00ac 100644
---- c/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
-+++ w/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
+diff --git a/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb b/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
+index 7ccf219faf41..0ac00ac0945d 100644
+--- a/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
++++ b/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-secure-boot.bb
 @@ -1,13 +1,8 @@
  DESCRIPTION = "EFI Secure Boot packages for secure-environment."
 -LICENSE = "MIT"
@@ -23,45 +23,23 @@ index 7ccf219..0ac00ac 100644
  RRECOMMENDS:${PN}:x86-64 += "${kmods}"
 -
 -IMAGE_INSTALL:remove = "grub"
-diff --git c/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secure-boot.inc w/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secure-boot.inc
-index 74f8866..8d830c7 100644
---- c/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secure-boot.inc
-+++ w/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secure-boot.inc
-@@ -2,7 +2,7 @@ DEPENDS += "openssl-native"
- inherit user-key-store deploy
- 
- # Always fetch the latest initramfs image
--do_install[nostamp] = "1"
-+do_install[nostamp] = True
- 
- fakeroot python do_sign() {
-     if d.getVar('BUNDLE') == '0':
-diff --git c/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc w/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
-index e42944e..16313bf 100644
---- c/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
-+++ w/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
+diff --git a/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc b/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
+index e42944e4a213..76a211d5c999 100644
+--- a/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
++++ b/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-boot.inc
 @@ -57,7 +57,7 @@ fakeroot python do_sign_bundled_kernel() {
      if d.expand('${UEFI_SB}') != '1':
          return
  
 -    if (d.expand('${INITRAMFS_IMAGE}') == '') or (d.expand('${INITRAMFS_IMAGE_BUNDLE}') != '1'):
-+    if (d.expand('${INITRAMFS_IMAGE}') == '') or (d.getBool('INITRAMFS_IMAGE_BUNDLE') != '1'):
++    if (d.expand('${INITRAMFS_IMAGE}') == '') or not bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')):
          return
  
      import shutil
-@@ -83,7 +83,7 @@ do_sign_bundled_kernel[prefuncs] += "check_deploy_keys"
- do_sign_bundled_kernel[prefuncs] += "${@'check_boot_public_key' if d.getVar('GRUB_SIGN_VERIFY') == '1' else ''}"
- 
- python() {
--    if d.getVar('INITRAMFS_IMAGE') and bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')):
-+    if d.getVar('INITRAMFS_IMAGE') and d.getBool('INITRAMFS_IMAGE_BUNDLE')):
-         bb.build.addtask('do_sign_bundled_kernel', 'do_deploy', 'do_bundle_initramfs', d)
- }
- 
-diff --git c/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc w/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
-index d60131f..2aa483e 100644
---- c/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
-+++ w/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
+diff --git a/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc b/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
+index d60131f7d39b..2aa483ede834 100644
+--- a/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
++++ b/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luks.inc
 @@ -1,11 +1,4 @@
 -LICENSE = "MIT"
 -LIC_FILES_CHKSUM = "\
@@ -75,10 +53,10 @@ index d60131f..2aa483e 100644
  
  RDEPENDS:${PN} += "\
      cryptfs-tpm2 \
-diff --git c/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc w/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
-index 87ae2e0..4eff3d7 100644
---- c/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
-+++ w/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
+diff --git a/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc b/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
+index 87ae2e06be5a..4eff3d781a11 100644
+--- a/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
++++ b/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
 @@ -1,11 +1,4 @@
 -LICENSE = "MIT"
 -LIC_FILES_CHKSUM = "\
@@ -92,10 +70,10 @@ index 87ae2e0..4eff3d7 100644
  
  RDEPENDS:${PN} = "\
      ima-evm-utils \
-diff --git c/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb w/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
-index c7df5ca..bb44d95 100644
---- c/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
-+++ w/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
+diff --git a/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb b/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
+index c7df5ca7d104..bb44d958fb7b 100644
+--- a/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
++++ b/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
 @@ -10,7 +10,7 @@ SRC_URI = "\
  
  S = "${UNPACKDIR}"
@@ -105,31 +83,23 @@ index c7df5ca..bb44d95 100644
  
  do_install() {
      install -m 0500 "${S}/init.ima" "${D}"
-diff --git c/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc w/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
-index 35bf12b..a40dd14 100644
---- c/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
-+++ w/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
-@@ -1,6 +1,6 @@
- FILESEXTRAPATHS:prepend := "${THISDIR}/linux-yocto:"
- 
--MODSIGN_ENABLED = "${@bb.utils.contains('DISTRO_FEATURES', 'modsign', '1', '0', d)}"
-+MODSIGN_ENABLED = "${@bb.utils.contains('DISTRO_FEATURES', 'modsign', 'True', 'False', d)}"
- 
- DEPENDS += "${@'key-store openssl-native' \
-                if d.getVar('MODSIGN_ENABLED') == '1' \
+diff --git a/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc b/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
+index 35bf12bd81b4..3358ded5131b 100644
+--- a/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
++++ b/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
 @@ -11,7 +11,7 @@ SRC_URI += "\
         if d.getVar('MODSIGN_ENABLED') == '1' else ''} \
  "
  
 -INHIBIT_PACKAGE_STRIP = "${@'1' if d.getVar('MODSIGN_ENABLED') == '1' else '0'}"
-+INHIBIT_PACKAGE_STRIP = "${MODSIGN_ENABLED}"
++INHIBIT_PACKAGE_STRIP = "${@'True' if d.getVar('MODSIGN_ENABLED') == '1' else 'False'}"
  
  inherit user-key-store
  
-diff --git c/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb w/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
-index 88c5c36..e88e2af 100644
---- c/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
-+++ w/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
+diff --git a/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb b/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
+index 88c5c36ced13..ce27397c5193 100644
+--- a/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
++++ b/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
 @@ -9,7 +9,7 @@ DEPENDS = "virtual/kernel"
  
  PROVIDES = "virtual/kernel-initramfs"
@@ -144,33 +114,14 @@ index 88c5c36..e88e2af 100644
  
  BUNDLE = "${@'1' if d.getVar('INITRAMFS_IMAGE') and \
 -                    d.getVar('INITRAMFS_IMAGE_BUNDLE') == '1' \
-+                    d.getBool('INITRAMFS_IMAGE_BUNDLE') \
++                    bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')) \
                   else '0'}"
  
  python() {
-diff --git c/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb w/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
-index f4cfd55..fa8fe7c 100644
---- c/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
-+++ w/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
-@@ -10,10 +10,10 @@ SRC_URI = "file://gen_sbkeys.sh"
- 
- S = "${UNPACKDIR}"
- 
--do_patch[noexec] = "1"
--do_compile[noexec] = "1"
--do_configure[noexec] = "1"
--do_install[nostamp] = "1"
-+do_patch[noexec] = True
-+do_compile[noexec] = True
-+do_configure[noexec] = True
-+do_install[nostamp] = True
- 
- python do_install() {
-     keys_dir = d.getVar('SBSIGN_KEYS_DIR')
-diff --git c/meta-signing-key/recipes-support/key-store/key-store_0.1.bb w/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
-index 157ba8b..1d374ff 100644
---- c/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
-+++ w/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
+diff --git a/meta-signing-key/recipes-support/key-store/key-store_0.1.bb b/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
+index 157ba8bc2e76..1d374ffc074c 100644
+--- a/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
++++ b/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
 @@ -8,7 +8,7 @@ S = "${UNPACKDIR}"
  
  inherit user-key-store
-- 
2.54.0 (Apple Git-157)

