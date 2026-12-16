Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13191.1797435466076714402
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 07:37:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=If6Aj9Bi;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AC67A143D
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:42 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 46E423F632
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797435465; bh=ljtlGSuCL664KzNVOQiEnkbG00JS4OpFN8QbH/mEuH0=;
	h=From:To:Subject:Date:From;
	b=If6Aj9BitbpuiVJpyR7YfK8yqWeU1gZAioCvJLZum8GyCTurQ+4kwg/to2m52xhtt
	 IgpBl8uIlrs1wao5D6j04GbKosoUEQrS+4p169qWGWHgUXn9gP0LRJTqbGCby1jXNb
	 JGr2syv0XYx1RZEKTAG9yuK+WSR4TT+lgI4oM330=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 1/5] arm-bsp/rdn2,rdv2: allow flexible kernel selection
Date: Wed, 16 Dec 2026 10:37:40 -0500
Message-ID: <20261216153744.7328-1-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 15:37:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7240
Content-Type: text/plain; charset="utf-8"

Use ?=3D for PREFERRED_PROVIDER_virtual/kernel so RDN2 and RDV2 can
override linux-yocto while retaining it as the default. This is
consistent with how other machines in meta-arm and meta-arm-bsp
select their kernel provider.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 meta-arm-bsp/conf/machine/rdn2.conf | 2 +-
 meta-arm-bsp/conf/machine/rdv2.conf | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-arm-bsp/conf/machine/rdn2.conf b/meta-arm-bsp/conf/mach=
ine/rdn2.conf
index 12cc1941b0c2..5459006c5080 100644
--- a/meta-arm-bsp/conf/machine/rdn2.conf
+++ b/meta-arm-bsp/conf/machine/rdn2.conf
@@ -10,7 +10,7 @@ EXTRA_IMAGEDEPENDS +=3D "virtual/control-processor-firm=
ware"
 EXTRA_IMAGEDEPENDS +=3D "trusted-firmware-a"
=20
 KERNEL_IMAGETYPE ?=3D "Image"
-PREFERRED_PROVIDER_virtual/kernel =3D "linux-yocto"
+PREFERRED_PROVIDER_virtual/kernel ?=3D "linux-yocto"
 SERIAL_CONSOLES =3D "115200;ttyAMA2"
 EXTRA_IMAGEDEPENDS +=3D "edk2-firmware"
=20
diff --git a/meta-arm-bsp/conf/machine/rdv2.conf b/meta-arm-bsp/conf/mach=
ine/rdv2.conf
index 39f40d4ed80b..15be1ca48947 100644
--- a/meta-arm-bsp/conf/machine/rdv2.conf
+++ b/meta-arm-bsp/conf/machine/rdv2.conf
@@ -12,7 +12,7 @@ EXTRA_IMAGEDEPENDS +=3D "virtual/control-processor-firm=
ware"
 EXTRA_IMAGEDEPENDS +=3D "trusted-firmware-a"
=20
 KERNEL_IMAGETYPE ?=3D "Image"
-PREFERRED_PROVIDER_virtual/kernel =3D "linux-yocto"
+PREFERRED_PROVIDER_virtual/kernel ?=3D "linux-yocto"
 SERIAL_CONSOLES =3D "115200;ttyAMA2"
 EXTRA_IMAGEDEPENDS +=3D "edk2-firmware"
=20
--=20
2.54.0 (Apple Git-157)

