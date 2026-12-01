Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7686.1796119260718659632
 for <meta-arm@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 02:01:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=OjOwM0S/;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: oscar.belshaw@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6C2AB19F0
	for <meta-arm@lists.yoctoproject.org>; Tue,  1 Dec 2026 02:00:57 -0800 (PST)
Received: from e142471.cambridge.arm.com (e142471.arm.com [10.2.210.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DBC1B3F7D8
	for <meta-arm@lists.yoctoproject.org>; Tue,  1 Dec 2026 02:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796119260; bh=PDEYD08wYVMp9xgsoeaJYYYwZwRaWw4NihKmakOImgQ=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=OjOwM0S/abO9oHNDgczQpmq49qf1YxPQivPFE38EmOeflJ5Skflv0TVuSw5cEZZFc
	 XiUx1Zdxit1QJhcM89igxfN2HB0O+jNdA8tozv7PpUJ/MRfqmTv/wpg7kNR7bxKrFA
	 kdDSWHv5HR6XMQvqvIcgh9keIkPvrmTtuU4FXYhE=
From: Oscar Belshaw <Oscar.Belshaw@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 1/2] arm-bsp/corstone1000: keep OP-TEE components on 4.10
Date: Tue,  1 Dec 2026 10:00:56 +0000
Message-ID: <20261201100057.136741-2-Oscar.Belshaw@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201100057.136741-1-Oscar.Belshaw@arm.com>
References: <20261201100057.136741-1-Oscar.Belshaw@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Tue, 01 Dec 2026 10:01:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7227
Content-Type: text/plain; charset="utf-8"

From: Ahmed Ismail <Ahmed.Ismail@arm.com>

Pin optee-test, optee-os-tadevkit and optee-examples to 4.10 to align
with the existing optee-os and optee-client baseline.

Signed-off-by: Ahmed Ismail <Ahmed.Ismail@arm.com>
Signed-off-by: Oscar Belshaw <Oscar.Belshaw@arm.com>
---
 meta-arm-bsp/conf/machine/include/corstone1000.inc | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta-arm-bsp/conf/machine/include/corstone1000.inc b/meta-ar=
m-bsp/conf/machine/include/corstone1000.inc
index 6a4dc6fbd0..e2aceff27b 100644
--- a/meta-arm-bsp/conf/machine/include/corstone1000.inc
+++ b/meta-arm-bsp/conf/machine/include/corstone1000.inc
@@ -16,9 +16,12 @@ PREFERRED_VERSION_tf-a-tests ?=3D "2.15.%"
 TFA_BL2_BINARY =3D "bl2-corstone1000.bin"
 TFA_FIP_BINARY =3D "fip-corstone1000.bin"
=20
-# optee
+# Keep the OP-TEE components aligned with the supported OS version.
 PREFERRED_VERSION_optee-os ?=3D "4.10.%"
 PREFERRED_VERSION_optee-client ?=3D "4.10.%"
+PREFERRED_VERSION_optee-os-tadevkit ?=3D "4.10.%"
+PREFERRED_VERSION_optee-test ?=3D "4.10.%"
+PREFERRED_VERSION_optee-examples ?=3D "4.10.%"
=20
 # Trusted Services
 TS_PLATFORM =3D "arm/corstone1000"
--=20
2.43.0

