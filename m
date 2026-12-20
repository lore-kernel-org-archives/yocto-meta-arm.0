Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27249.1797743595734116356
 for <meta-arm@lists.yoctoproject.org>;
 Sat, 19 Dec 2026 21:13:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=OvLhye8a;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1797743590; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=VNoBwDwlK/cYGr2rBc0RJNZBHPC3n4Az9NvWtI49UaztkdwZlgsVgrAqTyEkG+L9GZN8wTLKBHU+OPg/488ySG06Vq1c6VcsUau8oIHqJug8E/1zyNByJwnSJgNKZq+zURn/nCZhMd/9RUYsTPm97SjLrDaKBt6ZRzuX8nwXwwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797743590; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=O3pMHHimYLuNC10Tv6GU9CmATcnJZcyowzMnn0u8usc=; 
	b=L3qhB00ks7XX/mmVgFUJTFnqWl1lp44WxgxA1kLSO5uUolwn6PZ5CNyl4gp3jb1Ka2O6xNw4uDIuEw3NyPDJqLbM0475wZDSja0LsZXclwscjVRA1YpzqsGtwjEcV9wO9hVjYQFArqsjqWtsQDrUYRhcIe9T5t/vM3PmvbLRRPc=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=OvLhye8afnNv3+duzrj3sZ3GYBkQjFA51ryIKZUb1gbB6qZblAB30pCxeou6mrAZ9VR452v9uHIgWHzGc56O0PjFTPzfvJDXn1SwpHrtucLzUrmJvXs14FcOiYC2p78pwnI6xi/AcSZgfKbzGVPf5jvU2WYErk/3Y418sdMHSCw=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=O3pMHHimYLuNC10Tv6GU9CmATcnJZcyowzMnn0u8usc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797743589326737.3498413360344;
	Sun, 20 Dec 2026 10:43:09 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: meta-arm@lists.yoctoproject.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH] ci/sstate-mirror.yml: fix fragment path
Date: Sun, 20 Dec 2026 10:42:53 +0530
Message-ID: <20261220051253.1314133-1-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Sun, 20 Dec 2026 05:13:26 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7264
Content-Type: text/plain; charset="utf-8"

As per new layer format:
core" -> "oe-core"

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 ci/sstate-mirror.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/sstate-mirror.yml b/ci/sstate-mirror.yml
index df9d4e03..e8dd1bfc 100644
--- a/ci/sstate-mirror.yml
+++ b/ci/sstate-mirror.yml
@@ -6,4 +6,4 @@ header:
 local_conf_header:
   sstate_mirror: |
     BB_SIGNATURE_HANDLER = "OEEquivHash"
-    OE_FRAGMENTS += "core/yocto/sstate-mirror-cdn"
+    OE_FRAGMENTS += "oe-core/yocto/sstate-mirror-cdn"
-- 
2.43.0

