Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14759.1797612857426029153
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 08:54:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Jo3xWy+Q;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 31DDE16F3
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:14 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 836993F86F
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612856; bh=fsadazVUAzzYkHZnbOfGRAtQFyre3BH2pzRLSYf/Pb4=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Jo3xWy+QPmrzrwW+0IVnlATt0LRY5RmAYq76si0+UOjI560+oE1Bj/B8lU+18t1Ru
	 OLXA2DEgHTplxHI2Nh2EwJ2FQP5/cjQgZ30UfSa0i7xfY8t45UrGbJ5ZCu92Xv8+QZ
	 z/6YVW+7GsTTyt1gNQH3JQqxWxMA1N/kk8QaTeds=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 2/5] CI: ensure we pass only directories to patchreview
Date: Fri, 18 Dec 2026 16:54:09 +0000
Message-ID: <20261218165412.602896-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218165412.602896-1-ross.burton@arm.com>
References: <20261218165412.602896-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:54:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7258
Content-Type: text/plain; charset="utf-8"

Glob meta-*/ instead of meta-*, so that patches called meta-foo.patch
don't get treated as layers.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .gitlab-ci.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 98414f9fc8..4d2891ea1d 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -237,9 +237,10 @@ metrics:
   artifacts:
     reports:
       metrics: metrics.txt
+  # TODO: upstream our customisations to the oe-core copy of patchreview
   script:
     - kas shell --update --force-checkout ci/base.yml --command \
-      "$CI_PROJECT_DIR/ci/patchreview $CI_PROJECT_DIR/meta-* --verbose -=
-metrics $CI_PROJECT_DIR/metrics.txt"
+      "$CI_PROJECT_DIR/ci/patchreview $CI_PROJECT_DIR/meta-*/ --verbose =
--metrics $CI_PROJECT_DIR/metrics.txt"
=20
 musca-b1:
   extends: .build
--=20
2.43.0

