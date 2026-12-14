Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74786.1797253964853967902
 for <meta-arm@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 05:12:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=PQ2lz9kg;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 441A4143D
	for <meta-arm@lists.yoctoproject.org>; Mon, 14 Dec 2026 05:12:41 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id C07033F632
	for <meta-arm@lists.yoctoproject.org>; Mon, 14 Dec 2026 05:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253963; bh=v8EoEPG2ueabZDjzvIn/N+RXna1IO0R6Fe9mK4CUMr0=;
	h=From:To:Subject:Date:From;
	b=PQ2lz9kgjG1pisY2w/Q4JGlDZ7S1DAdHVxtv0k4iFtmeo94ZhYvxkPsInTnTx0aav
	 gC3YBBLTH9cpwFbRM5ctkqah75MXg+T2pm5ziFMHTf2fOAUcei48VD2mwgfsXNSoce
	 RLPq6HpQ3BrmVrzzDpT/AQlYf/fvnUyGa8V0qOEw=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH] arm-toolchain: update to 16.2.rel1 release
Date: Mon, 14 Dec 2026 08:12:42 -0500
Message-ID: <20261214131242.39401-1-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Mon, 14 Dec 2026 13:12:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7238
Content-Type: text/plain; charset="utf-8"

Update the Arm GNU Toolchain recipes to the 16.2.rel1 release
for both AArch64 bare-metal and Arm bare-metal toolchains.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 ...elf_15.3.rel2.bb =3D> gcc-aarch64-none-elf_16.2.rel1.bb} | 8 ++++----
 ...e-eabi_15.3.rel2.bb =3D> gcc-arm-none-eabi_16.2.rel1.bb} | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)
 rename meta-arm-toolchain/recipes-devtools/external-arm-toolchain/{gcc-a=
arch64-none-elf_15.3.rel2.bb =3D> gcc-aarch64-none-elf_16.2.rel1.bb} (76%=
)
 rename meta-arm-toolchain/recipes-devtools/external-arm-toolchain/{gcc-a=
rm-none-eabi_15.3.rel2.bb =3D> gcc-arm-none-eabi_16.2.rel1.bb} (76%)

diff --git a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/g=
cc-aarch64-none-elf_15.3.rel2.bb b/meta-arm-toolchain/recipes-devtools/ex=
ternal-arm-toolchain/gcc-aarch64-none-elf_16.2.rel1.bb
similarity index 76%
rename from meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gc=
c-aarch64-none-elf_15.3.rel2.bb
rename to meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-=
aarch64-none-elf_16.2.rel1.bb
index 4c0be099cc97..1749dc6861e4 100644
--- a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-aarc=
h64-none-elf_15.3.rel2.bb
+++ b/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-aarc=
h64-none-elf_16.2.rel1.bb
@@ -8,12 +8,12 @@ COMPATIBLE_HOST =3D "(x86_64|aarch64).*-linux"
 SUMMARY =3D "Arm GNU Toolchain - AArch64 bare-metal target (aarch64-none=
-elf)"
 LICENSE =3D "GPL-3.0-only AND GPL-3.0-or-later WITH GCC-exception-3.1"
=20
-LIC_FILES_CHKSUM:aarch64 =3D "file://share/doc/gcc/Copying.html;md5=3D90=
014a59d1783b37a10240d4d0002c6e"
-LIC_FILES_CHKSUM:x86-64 =3D "file://share/doc/gcc/Copying.html;md5=3D900=
14a59d1783b37a10240d4d0002c6e"
+LIC_FILES_CHKSUM:aarch64 =3D "file://share/doc/gcc/Copying.html;md5=3D4b=
36e0ae92653ffd33da6d4b8ccb5233"
+LIC_FILES_CHKSUM:x86-64 =3D "file://share/doc/gcc/Copying.html;md5=3D4b3=
6e0ae92653ffd33da6d4b8ccb5233"
=20
 SRC_URI =3D "https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolch=
ains-for-arm/packages/generic/gnu-toolchain/${PV}/arm-gnu-toolchain-${PV}=
-${HOST_ARCH}-${BINNAME}.tar.xz;name=3Dgcc-${HOST_ARCH}"
-SRC_URI[gcc-x86_64.sha256sum] =3D "1e4dc409cf4d33ef0a2e92c345f9e340302d3=
55858de9bc3353758b6463895b0"
-SRC_URI[gcc-aarch64.sha256sum] =3D "63942f3f86e69d7beefa2b946bdb23437628=
529e7b29f97d32229f65d0905e40"
+SRC_URI[gcc-x86_64.sha256sum] =3D "991ed181f91dd36cdb2eb0b800f5ae7cbfd6f=
350c47b8e2fcc137f14cdb85bbc"
+SRC_URI[gcc-aarch64.sha256sum] =3D "71ae9ed16df5fc7a22667060ab8444e1a115=
be817dd2021909fa4141d5b727e4"
=20
 S =3D "${UNPACKDIR}/arm-gnu-toolchain-${PV}-${HOST_ARCH}-${BINNAME}"
=20
diff --git a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/g=
cc-arm-none-eabi_15.3.rel2.bb b/meta-arm-toolchain/recipes-devtools/exter=
nal-arm-toolchain/gcc-arm-none-eabi_16.2.rel1.bb
similarity index 76%
rename from meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gc=
c-arm-none-eabi_15.3.rel2.bb
rename to meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-=
arm-none-eabi_16.2.rel1.bb
index 8552b16be188..581aec629748 100644
--- a/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-arm-=
none-eabi_15.3.rel2.bb
+++ b/meta-arm-toolchain/recipes-devtools/external-arm-toolchain/gcc-arm-=
none-eabi_16.2.rel1.bb
@@ -8,12 +8,12 @@ COMPATIBLE_HOST =3D "(x86_64|aarch64).*-linux"
 SUMMARY =3D "Arm GNU Toolchain - AArch32 bare-metal target (arm-none-eab=
i)"
 LICENSE =3D "GPL-3.0-only AND GPL-3.0-or-later WITH GCC-exception-3.1"
=20
-LIC_FILES_CHKSUM:aarch64 =3D "file://share/doc/gcc/Copying.html;md5=3D90=
014a59d1783b37a10240d4d0002c6e"
-LIC_FILES_CHKSUM:x86-64 =3D "file://share/doc/gcc/Copying.html;md5=3D900=
14a59d1783b37a10240d4d0002c6e"
+LIC_FILES_CHKSUM:aarch64 =3D "file://share/doc/gcc/Copying.html;md5=3D4b=
36e0ae92653ffd33da6d4b8ccb5233"
+LIC_FILES_CHKSUM:x86-64 =3D "file://share/doc/gcc/Copying.html;md5=3D4b3=
6e0ae92653ffd33da6d4b8ccb5233"
=20
 SRC_URI =3D "https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolch=
ains-for-arm/packages/generic/gnu-toolchain/${PV}/arm-gnu-toolchain-${PV}=
-${HOST_ARCH}-${BINNAME}.tar.xz;name=3Dgcc-${HOST_ARCH}"
-SRC_URI[gcc-aarch64.sha256sum] =3D "a0dc18893171d39dec82fd8d57eeab3da836=
fd3df4b61978db3eccbf4a6bb948"
-SRC_URI[gcc-x86_64.sha256sum] =3D "463df9665c246fa13bab2102115bbf8344066=
1b6eb70b44f3dfd4712ca30037a"
+SRC_URI[gcc-aarch64.sha256sum] =3D "c31a799867bd47b532e24d3d330ca12f6179=
9343e1140a0ab522f03847cc30e2"
+SRC_URI[gcc-x86_64.sha256sum] =3D "1d5335acd8f4174f7bade99840a136b6996e5=
c6156147d41356939dc4d13c2d2"
=20
 S =3D "${UNPACKDIR}/arm-gnu-toolchain-${PV}-${HOST_ARCH}-${BINNAME}"
=20
--=20
2.54.0 (Apple Git-157)

