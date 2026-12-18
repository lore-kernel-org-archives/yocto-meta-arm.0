Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14760.1797612859406164127
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 08:54:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=SF5XHEKH;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1BE821476
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:16 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 779133F86F
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612858; bh=cKBtglXuojrA8vXLMOOaBsYxfclApzYmFTHtg3ppHmg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=SF5XHEKHY45kzJUcD9qJAVM5DqdGeLGblfqWQmEx+zL/AOKB9bWQHSbn9tw/xBeNI
	 SmV9khqzwIZHQJ1XyI2o7pf/inixvgr40x546cl5dmBNAfzCOtffsJBiz1b3GozHtx
	 esbe7eUFdDcGapQH5HDq7F9dQS7/u3mpPdMCx3Lk=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 5/5] CI: fix wicenv generation
Date: Fri, 18 Dec 2026 16:54:12 +0000
Message-ID: <20261218165412.602896-5-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218165412.602896-1-ross.burton@arm.com>
References: <20261218165412.602896-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:54:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7261
Content-Type: text/plain; charset="utf-8"

Apply a patch to openembedded-core which is being upstreamed:

https://lore.kernel.org/openembedded-core/20261218134154.4075492-1-ross.b=
urton@arm.com/T/#u

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ci/base.yml   |  4 ++++
 oe-core.patch | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 oe-core.patch

diff --git a/ci/base.yml b/ci/base.yml
index 75e87a841c..175c3d3c0c 100644
--- a/ci/base.yml
+++ b/ci/base.yml
@@ -19,6 +19,10 @@ repos:
     url: https://git.openembedded.org/openembedded-core
     layers:
       meta:
+    patches:
+      wic:
+        repo: meta-arm
+        path: oe-core.patch
=20
   meta-yocto:
     url: https://git.yoctoproject.org/meta-yocto
diff --git a/oe-core.patch b/oe-core.patch
new file mode 100644
index 0000000000..6b585000f0
--- /dev/null
+++ b/oe-core.patch
@@ -0,0 +1,13 @@
+diff --git i/meta/classes-recipe/image_types_wic.bbclass w/meta/classes-=
recipe/image_types_wic.bbclass
+index bc460fb10d1..8cc9f6b13d0 100644
+--- i/meta/classes-recipe/image_types_wic.bbclass
++++ w/meta/classes-recipe/image_types_wic.bbclass
+@@ -222,7 +222,7 @@ python do_rootfs_wicenv () {
+         for var in wicvars.split():
+             value =3D d.getVar(var)
+             if value:
+-                envf.write('%s=3D"%s"\n' % (var, value.strip()))
++                envf.write('%s=3D"%s"\n' % (var, str(value).strip()))
+     envf.close()
+ }
+ addtask do_flush_pseudodb after do_rootfs before do_image do_image_qa
--=20
2.43.0

