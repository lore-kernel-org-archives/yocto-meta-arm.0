Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16186.1798050161065553045
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 10:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Hi3r/V4n;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DB5B1150C
	for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 10:22:37 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 698F73F628
	for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 10:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798050160; bh=jhNImX7YeYF7jpEt3lUl5g1kUufDgVrcjAIKtTSzgNU=;
	h=From:To:Subject:Date:From;
	b=Hi3r/V4nD4HTwySJsysR4J5vGIxHxmt8/AjJF3V+SnTygiXGBC50kMHY4IMeQQ8MT
	 T9hPvFOr0H8cfzB4ywgRcUxEb2XfOTYKMQgdq91+7+Bo5mSRMoCyjo92xPHmN1ETop
	 uPU1K7dAJNIJGE2iKA91KRKHMaWLOzD0feeiRnTQ=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 1/2] Revert "CI: fix wicenv generation"
Date: Wed, 23 Dec 2026 13:22:38 -0500
Message-ID: <20261223182239.5025-1-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 18:22:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7265
Content-Type: text/plain; charset="utf-8"

This reverts commit c3d8a193f84ccc39f6d53a8bfe8d15c1a600b71a.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 ci/base.yml   |  4 ----
 oe-core.patch | 13 -------------
 2 files changed, 17 deletions(-)
 delete mode 100644 oe-core.patch

diff --git a/ci/base.yml b/ci/base.yml
index 175c3d3c0cb2..75e87a841cdb 100644
--- a/ci/base.yml
+++ b/ci/base.yml
@@ -19,10 +19,6 @@ repos:
     url: https://git.openembedded.org/openembedded-core
     layers:
       meta:
-    patches:
-      wic:
-        repo: meta-arm
-        path: oe-core.patch
=20
   meta-yocto:
     url: https://git.yoctoproject.org/meta-yocto
diff --git a/oe-core.patch b/oe-core.patch
deleted file mode 100644
index 6b585000f078..000000000000
--- a/oe-core.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/meta/classes-recipe/image_types_wic.bbclass w/meta/classes-=
recipe/image_types_wic.bbclass
-index bc460fb10d1..8cc9f6b13d0 100644
---- i/meta/classes-recipe/image_types_wic.bbclass
-+++ w/meta/classes-recipe/image_types_wic.bbclass
-@@ -222,7 +222,7 @@ python do_rootfs_wicenv () {
-         for var in wicvars.split():
-             value =3D d.getVar(var)
-             if value:
--                envf.write('%s=3D"%s"\n' % (var, value.strip()))
-+                envf.write('%s=3D"%s"\n' % (var, str(value).strip()))
-     envf.close()
- }
- addtask do_flush_pseudodb after do_rootfs before do_image do_image_qa
--=20
2.54.0 (Apple Git-157)

