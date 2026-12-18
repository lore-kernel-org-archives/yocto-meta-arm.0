Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14757.1797612856782039372
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 08:54:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Yn+yoCD+;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8409E1476
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:13 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D57223F86F
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612856; bh=TQsprQBCMM0k107vJVQU1SSKGa5l6iSSPUAAvTg54jU=;
	h=From:To:Subject:Date:From;
	b=Yn+yoCD+zGzVtXWiQdD1zdaGSLXzGcewjgsFtu641ZUGGP/OBom5+gWnHtiRWXhlm
	 +drgExfWSqSMfjNnxPFeH2Nd1THsjEG5SAhWuB3PgOeoy1DP0tocHlfGbUoCMn3CNi
	 r/st5QUqEi6Q6aQZWitFTJDB9Bh2kJMSn87fBl98=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 1/5] arm-bsp/corstone1000: use u-boot 2026.10
Date: Fri, 18 Dec 2026 16:54:08 +0000
Message-ID: <20261218165412.602896-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:54:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7257
Content-Type: text/plain; charset="utf-8"

The u-boot recipe was upgraded from 2026.07 to 2026.10 in master. The
patches apply cleanly and our CI passes, so upgrade the version instead
of carrying a temporary recipe.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-arm-bsp/conf/machine/include/corstone1000.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-arm-bsp/conf/machine/include/corstone1000.inc b/meta-ar=
m-bsp/conf/machine/include/corstone1000.inc
index e2aceff27b..604d6f4bc9 100644
--- a/meta-arm-bsp/conf/machine/include/corstone1000.inc
+++ b/meta-arm-bsp/conf/machine/include/corstone1000.inc
@@ -30,7 +30,7 @@ TS_SP_SE_PROXY_CONFIG =3D "corstone1000"
 MACHINE_FEATURES +=3D "ts-smm-gateway ts-se-proxy"
=20
 # U-Boot
-PREFERRED_VERSION_u-boot ?=3D "2026.07"
+PREFERRED_VERSION_u-boot ?=3D "2026.10"
 MACHINE_FEATURES +=3D "efi"
 EFI_PROVIDER ?=3D "grub-efi"
=20
--=20
2.43.0

