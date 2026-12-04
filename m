Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11039.1796399202613316731
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 07:46:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=a2Q5mIZ+;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1379D14BF
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7D8753F632
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796399201; bh=yoscZB8brToC865CJODvqfC9jEWGCFmikypun+D6j9g=;
	h=From:To:Subject:Date:From;
	b=a2Q5mIZ+2mPOpVJp0ENReC1xuBmGF4XEgbQ8Uo+qI0K32is7Jb+RjWo48NqJdYrRe
	 dWpdb1F1KLIxat4q8RUioS/PBzrLbGrOw9QPmdYjHi19BZefMicGYgtrSisp3NrOZp
	 rdR/HPsaknDUm2ZFFvEoKTwOaX+xLMotYUbYan2g=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 1/3] CI: switch back to using master branches
Date: Fri,  4 Dec 2026 15:46:35 +0000
Message-ID: <20261204154638.1023345-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 04 Dec 2026 15:46:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7229
Content-Type: text/plain; charset="utf-8"

From: Jon Mason <jon.mason@arm.com>

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 ci/base.yml             | 3 +--
 ci/meta-secure-core.yml | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/ci/base.yml b/ci/base.yml
index 6bff09a88c9..75e87a841cd 100644
--- a/ci/base.yml
+++ b/ci/base.yml
@@ -7,12 +7,11 @@ distro: poky
=20
 defaults:
   repos:
-    branch: blacksail
+    branch: master
=20
 repos:
   bitbake:
     url: https://git.openembedded.org/bitbake
-    branch: "2.20"
     layers:
       bitbake: disabled
=20
diff --git a/ci/meta-secure-core.yml b/ci/meta-secure-core.yml
index 81280e73757..b34562b267c 100644
--- a/ci/meta-secure-core.yml
+++ b/ci/meta-secure-core.yml
@@ -6,7 +6,6 @@ header:
 repos:
   meta-secure-core:
     url: https://github.com/Wind-River/meta-secure-core.git
-    branch: master
     layers:
       meta-secure-core-common:
       meta-signing-key:
--=20
2.43.0

