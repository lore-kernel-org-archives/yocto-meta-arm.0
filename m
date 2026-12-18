Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14402.1797612858002686960
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 08:54:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=aGH8JTvv;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D41201476
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:14 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 313CE3F86F
	for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612857; bh=fm8n6kzXBFJhg8aJ2Il2170ed1mRiJUQM/FdILUgkAI=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=aGH8JTvvgArdM8JNTQFbMfwXO+8GNFycrnUHTEYf5JdaLWgD+l8UDVA05LW5zSCmP
	 mRiiWWwtYKYoVGZ3fwj7xde5T+b/SEhxOfLwhiv6slSGVcnlpiVQ7Fz2osXg+vZffj
	 hRNUe/mrafemWvMdCUrdj09638LAYwF97J+t8Htk=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 3/5] CI: add defaults fragment for meta-secure-core
Date: Fri, 18 Dec 2026 16:54:10 +0000
Message-ID: <20261218165412.602896-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218165412.602896-1-ross.burton@arm.com>
References: <20261218165412.602896-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:54:26 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7259
Content-Type: text/plain; charset="utf-8"

If a build doesn't set all of the variables, it should use this fragment
to set the default.  This is new behaviour after the layer reword, as
layers cannot set default values anymore.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ci/meta-secure-core.yml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/meta-secure-core.yml b/ci/meta-secure-core.yml
index b34562b267..ea58cad919 100644
--- a/ci/meta-secure-core.yml
+++ b/ci/meta-secure-core.yml
@@ -10,4 +10,7 @@ repos:
       meta-secure-core-common:
       meta-signing-key:
       meta-efi-secure-boot:
-     =20
+
+local_conf_header:
+  meta-secure-core:
+    OE_FRAGMENTS +=3D "meta-signing-key/signing-defaults"
--=20
2.43.0

