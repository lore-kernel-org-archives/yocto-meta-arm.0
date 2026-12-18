Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14403.1797612858706251360
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 08:54:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=jGk8UEMP;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 77C8C1476
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:15 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D2C803F86F
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612858; bh=ypK8QKX3EIeeqVbvmtgGsGbO5cRSYV916nprP60HUf8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=jGk8UEMP+i+JEMyrqbHnD9xd4xzE9Huh5FDKaAJuyMjakj5OlXPKUQ+ZkEIcPcyhX
	 nEE5p8AN0wiznr57PajwfZTBMEtR0hc2mi32wd4QsG9f6mkjs6J4yt5cav5fN8e8Rs
	 O748WFffmT3H4/YoY7+P2tg+T+iSkJyLWzlStGto=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 4/5] CI: add staging patch for meta-secure-core
Date: Fri, 18 Dec 2026 16:54:11 +0000
Message-ID: <20261218165412.602896-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218165412.602896-1-ross.burton@arm.com>
References: <20261218165412.602896-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:54:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7260
Content-Type: text/plain; charset="utf-8"

This is being upstreamed:

https://github.com/Wind-River/meta-secure-core/pull/161.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ci/meta-secure-core.yml |   4 +
 meta-secure-core.patch  | 182 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 186 insertions(+)
 create mode 100644 meta-secure-core.patch

diff --git a/ci/meta-secure-core.yml b/ci/meta-secure-core.yml
index ea58cad919..8ca19ae411 100644
--- a/ci/meta-secure-core.yml
+++ b/ci/meta-secure-core.yml
@@ -10,6 +10,10 @@ repos:
       meta-secure-core-common:
       meta-signing-key:
       meta-efi-secure-boot:
+    patches:
+      bools:
+        repo: meta-arm
+        path: meta-secure-core.patch
=20
 local_conf_header:
   meta-secure-core:
diff --git a/meta-secure-core.patch b/meta-secure-core.patch
new file mode 100644
index 0000000000..d047c77461
--- /dev/null
+++ b/meta-secure-core.patch
@@ -0,0 +1,182 @@
+diff --git c/meta-efi-secure-boot/recipes-base/packagegroups/packagegrou=
p-efi-secure-boot.bb w/meta-efi-secure-boot/recipes-base/packagegroups/pa=
ckagegroup-efi-secure-boot.bb
+index 7ccf219..0ac00ac 100644
+--- c/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-s=
ecure-boot.bb
++++ w/meta-efi-secure-boot/recipes-base/packagegroups/packagegroup-efi-s=
ecure-boot.bb
+@@ -1,13 +1,8 @@
+ DESCRIPTION =3D "EFI Secure Boot packages for secure-environment."
+-LICENSE =3D "MIT"
+-LIC_FILES_CHKSUM =3D "\
+-    file://${COMMON_LICENSE_DIR}/MIT;md5=3D0835ade698e0bcf8506ecda2f7b4=
f302 \
+-"
+=20
+-S =3D "${UNPACKDIR}"
++inherit packagegroup
+=20
+ SELOADER_PKG =3D "${@'seloader' if d.getVar('UEFI_SELOADER') =3D=3D '1'=
 else ''}"
+-ALLOW_EMPTY:${PN} =3D "1"
+=20
+ pkgs =3D "\
+     grub-efi \
+@@ -29,5 +24,3 @@ kmods =3D "\
+=20
+ RRECOMMENDS:${PN}:x86 +=3D "${kmods}"
+ RRECOMMENDS:${PN}:x86-64 +=3D "${kmods}"
+-
+-IMAGE_INSTALL:remove =3D "grub"
+diff --git c/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-e=
fi-secure-boot.inc w/meta-efi-secure-boot/recipes-core/images/kernel-init=
ramfs-efi-secure-boot.inc
+index 74f8866..8d830c7 100644
+--- c/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secu=
re-boot.inc
++++ w/meta-efi-secure-boot/recipes-core/images/kernel-initramfs-efi-secu=
re-boot.inc
+@@ -2,7 +2,7 @@ DEPENDS +=3D "openssl-native"
+ inherit user-key-store deploy
+=20
+ # Always fetch the latest initramfs image
+-do_install[nostamp] =3D "1"
++do_install[nostamp] =3D True
+=20
+ fakeroot python do_sign() {
+     if d.getVar('BUNDLE') =3D=3D '0':
+diff --git c/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-s=
ecure-boot.inc w/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-ef=
i-secure-boot.inc
+index e42944e..16313bf 100644
+--- c/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-b=
oot.inc
++++ w/meta-efi-secure-boot/recipes-kernel/linux/linux-yocto-efi-secure-b=
oot.inc
+@@ -57,7 +57,7 @@ fakeroot python do_sign_bundled_kernel() {
+     if d.expand('${UEFI_SB}') !=3D '1':
+         return
+=20
+-    if (d.expand('${INITRAMFS_IMAGE}') =3D=3D '') or (d.expand('${INITR=
AMFS_IMAGE_BUNDLE}') !=3D '1'):
++    if (d.expand('${INITRAMFS_IMAGE}') =3D=3D '') or (d.getBool('INITRA=
MFS_IMAGE_BUNDLE') !=3D '1'):
+         return
+=20
+     import shutil
+@@ -83,7 +83,7 @@ do_sign_bundled_kernel[prefuncs] +=3D "check_deploy_ke=
ys"
+ do_sign_bundled_kernel[prefuncs] +=3D "${@'check_boot_public_key' if d.=
getVar('GRUB_SIGN_VERIFY') =3D=3D '1' else ''}"
+=20
+ python() {
+-    if d.getVar('INITRAMFS_IMAGE') and bb.utils.to_boolean(d.getVar('IN=
ITRAMFS_IMAGE_BUNDLE')):
++    if d.getVar('INITRAMFS_IMAGE') and d.getBool('INITRAMFS_IMAGE_BUNDL=
E')):
+         bb.build.addtask('do_sign_bundled_kernel', 'do_deploy', 'do_bun=
dle_initramfs', d)
+ }
+=20
+diff --git c/meta-encrypted-storage/recipes-base/packagegroups/packagegr=
oup-luks.inc w/meta-encrypted-storage/recipes-base/packagegroups/packageg=
roup-luks.inc
+index d60131f..2aa483e 100644
+--- c/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luk=
s.inc
++++ w/meta-encrypted-storage/recipes-base/packagegroups/packagegroup-luk=
s.inc
+@@ -1,11 +1,4 @@
+-LICENSE =3D "MIT"
+-LIC_FILES_CHKSUM =3D "\
+-    file://${COMMON_LICENSE_DIR}/MIT;md5=3D0835ade698e0bcf8506ecda2f7b4=
f302 \
+-"
+-
+-ALLOW_EMPTY:${PN} =3D "1"
+-
+-S =3D "${UNPACKDIR}"
++inherit packagegroup
+=20
+ RDEPENDS:${PN} +=3D "\
+     cryptfs-tpm2 \
+diff --git c/meta-integrity/recipes-base/packagegroups/packagegroup-ima.=
inc w/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
+index 87ae2e0..4eff3d7 100644
+--- c/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
++++ w/meta-integrity/recipes-base/packagegroups/packagegroup-ima.inc
+@@ -1,11 +1,4 @@
+-LICENSE =3D "MIT"
+-LIC_FILES_CHKSUM =3D "\
+-    file://${COMMON_LICENSE_DIR}/MIT;md5=3D0835ade698e0bcf8506ecda2f7b4=
f302 \
+-"
+-
+-S =3D "${UNPACKDIR}"
+-
+-ALLOW_EMPTY:${PN} =3D "1"
++inherit packagegroup
+=20
+ RDEPENDS:${PN} =3D "\
+     ima-evm-utils \
+diff --git c/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima=
.bb w/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
+index c7df5ca..bb44d95 100644
+--- c/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
++++ w/meta-integrity/recipes-core/initrdscripts/initrdscripts-ima.bb
+@@ -10,7 +10,7 @@ SRC_URI =3D "\
+=20
+ S =3D "${UNPACKDIR}"
+=20
+-ALLOW_EMPTY:${PN} =3D "1"
++ALLOW_EMPTY:${PN} =3D True
+=20
+ do_install() {
+     install -m 0500 "${S}/init.ima" "${D}"
+diff --git c/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc=
 w/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
+index 35bf12b..a40dd14 100644
+--- c/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
++++ w/meta-integrity/recipes-kernel/linux/linux-yocto-modsign.inc
+@@ -1,6 +1,6 @@
+ FILESEXTRAPATHS:prepend :=3D "${THISDIR}/linux-yocto:"
+=20
+-MODSIGN_ENABLED =3D "${@bb.utils.contains('DISTRO_FEATURES', 'modsign',=
 '1', '0', d)}"
++MODSIGN_ENABLED =3D "${@bb.utils.contains('DISTRO_FEATURES', 'modsign',=
 'True', 'False', d)}"
+=20
+ DEPENDS +=3D "${@'key-store openssl-native' \
+                if d.getVar('MODSIGN_ENABLED') =3D=3D '1' \
+@@ -11,7 +11,7 @@ SRC_URI +=3D "\
+        if d.getVar('MODSIGN_ENABLED') =3D=3D '1' else ''} \
+ "
+=20
+-INHIBIT_PACKAGE_STRIP =3D "${@'1' if d.getVar('MODSIGN_ENABLED') =3D=3D=
 '1' else '0'}"
++INHIBIT_PACKAGE_STRIP =3D "${MODSIGN_ENABLED}"
+=20
+ inherit user-key-store
+=20
+diff --git c/meta-secure-core-common/recipes-core/images/kernel-initramf=
s.bb w/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
+index 88c5c36..e88e2af 100644
+--- c/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
++++ w/meta-secure-core-common/recipes-core/images/kernel-initramfs.bb
+@@ -9,7 +9,7 @@ DEPENDS =3D "virtual/kernel"
+=20
+ PROVIDES =3D "virtual/kernel-initramfs"
+=20
+-ALLOW_EMPTY:${PN} =3D "1"
++ALLOW_EMPTY:${PN} =3D True
+=20
+ B =3D "${WORKDIR}/${BPN}-${PV}"
+=20
+@@ -18,7 +18,7 @@ INITRAMFS_NAME[vardepsexclude] =3D "DATETIME"
+ INITRAMFS_EXT_NAME =3D "-${@oe.utils.read_file('${STAGING_KERNEL_BUILDD=
IR}/kernel-abiversion')}"
+=20
+ BUNDLE =3D "${@'1' if d.getVar('INITRAMFS_IMAGE') and \
+-                    d.getVar('INITRAMFS_IMAGE_BUNDLE') =3D=3D '1' \
++                    d.getBool('INITRAMFS_IMAGE_BUNDLE') \
+                  else '0'}"
+=20
+ python() {
+diff --git c/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb =
w/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
+index f4cfd55..fa8fe7c 100644
+--- c/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
++++ w/meta-signing-key/recipes-devtools/gen-sbkeys/gen-sbkeys.bb
+@@ -10,10 +10,10 @@ SRC_URI =3D "file://gen_sbkeys.sh"
+=20
+ S =3D "${UNPACKDIR}"
+=20
+-do_patch[noexec] =3D "1"
+-do_compile[noexec] =3D "1"
+-do_configure[noexec] =3D "1"
+-do_install[nostamp] =3D "1"
++do_patch[noexec] =3D True
++do_compile[noexec] =3D True
++do_configure[noexec] =3D True
++do_install[nostamp] =3D True
+=20
+ python do_install() {
+     keys_dir =3D d.getVar('SBSIGN_KEYS_DIR')
+diff --git c/meta-signing-key/recipes-support/key-store/key-store_0.1.bb=
 w/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
+index 157ba8b..1d374ff 100644
+--- c/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
++++ w/meta-signing-key/recipes-support/key-store/key-store_0.1.bb
+@@ -8,7 +8,7 @@ S =3D "${UNPACKDIR}"
+=20
+ inherit user-key-store
+=20
+-ALLOW_EMPTY:${PN} =3D "1"
++ALLOW_EMPTY:${PN} =3D True
+=20
+ KEY_DIR =3D "${sysconfdir}/keys"
+ # For RPM verification
--=20
2.43.0

