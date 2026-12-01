Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7685.1796119260284953126
 for <meta-arm@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 02:01:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=LmgJaNSr;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: oscar.belshaw@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B8DA8176B
	for <meta-arm@lists.yoctoproject.org>; Tue,  1 Dec 2026 02:00:56 -0800 (PST)
Received: from e142471.cambridge.arm.com (e142471.arm.com [10.2.210.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 33E9F3F7D8
	for <meta-arm@lists.yoctoproject.org>; Tue,  1 Dec 2026 02:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796119259; bh=UPhSyNpkNn6Gso4IPaXe6e+ldsS9EuArmWe4CMXCa8g=;
	h=From:To:Subject:Date:From;
	b=LmgJaNSrekE+oOd9+5EGl100Srrit3/2To3opX6xbb66OU0TTomRIrRG8LHHzuq/h
	 rh6ipWbp9Q4K4uufiwe30hU3OwhDGkhf4cCF9HMK1GQTG1qXO6GI49YELrKoxIRf9m
	 8a7Yepx+Ma9CPAvQt86KoKWQC7aA6zw9r8l1yK3c=
From: Oscar Belshaw <Oscar.Belshaw@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 0/2] arm-bsp/corstone1000: support larger secure boot variables
Date: Tue,  1 Dec 2026 10:00:55 +0000
Message-ID: <20261201100057.136741-1-Oscar.Belshaw@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Tue, 01 Dec 2026 10:01:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7226
Content-Type: text/plain; charset="utf-8"

This series enables Corstone1000 to handle the larger authenticated db/db=
x
updates exercised by the BBSR tests in ACS 3.1.2. The stored signature
database is 6776 bytes, exceeding the existing 3500-byte protected storag=
e
limit.

The first patch keeps the OP-TEE components aligned on the existing 4.10
baseline. The second increases the MM communication buffer to 16 KiB
consistently across U-Boot, libts and the SMM gateway, and raises the
stored variable and TF-M protected storage limits to 8 KiB.

Testing: the SIE test suite was run in yocto-ci. VariableUpdates complete=
d
with 10 passes and 0 errors, including the two previously failing
assertions. Other SIE failures are being tracked separately.

Ahmed Ismail (1):
  arm-bsp/corstone1000: keep OP-TEE components on 4.10

Oscar Belshaw (1):
  arm-bsp/corstone1000: support larger secure boot variables

 .../conf/machine/include/corstone1000.inc     |  5 ++-
 ...000-enlarge-protected-storage-assets.patch | 32 ++++++++++++++
 .../trusted-firmware-m-corstone1000.inc       |  1 +
 .../u-boot/u-boot-corstone1000.inc            |  1 +
 ...1000-enlarge-MM-communication-buffer.patch | 42 +++++++++++++++++++
 .../trusted-services/libts_%.bbappend         |  4 +-
 .../ts-sp-smm-gateway_%.bbappend              |  5 +++
 7 files changed, 87 insertions(+), 3 deletions(-)
 create mode 100644 meta-arm-bsp/recipes-bsp/trusted-firmware-m/files/cor=
stone1000/0015-platform-corstone1000-enlarge-protected-storage-assets.pat=
ch
 create mode 100644 meta-arm-bsp/recipes-bsp/u-boot/u-boot/corstone1000/0=
054-configs-corstone1000-enlarge-MM-communication-buffer.patch


base-commit: 3aa2fc50b7573ef367d0bb356140727762279e0e
--=20
2.43.0

