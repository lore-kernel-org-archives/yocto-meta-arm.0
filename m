Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16187.1798050161245792406
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 10:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=mYjFD/Kp;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 24C0A152B
	for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 10:22:38 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A829C3F882
	for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 10:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798050160; bh=65vINoOhI+ckuK87dCCkP5aiTVuAw73/JzoBWLzm9rc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=mYjFD/KpZv6tPepR1VAEz3GG55ANVCYrNpnFAiqSaPMswpuV2i9UGfAl9vHr5nVjo
	 nQ9RS11TQk3wjteKlEpcc2WsKD1ovnVYLNovA9AyKmHjOe+9a5XJEcXmfHX1eXXAso
	 +FxIOTNSsLgxO5Xjyad1m4q99K/8vQTyDeKGp6cI=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 2/2] arm/trusted-services: use BitBake boolean helper
Date: Wed, 23 Dec 2026 13:22:39 -0500
Message-ID: <20261223182239.5025-2-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223182239.5025-1-jon.mason@arm.com>
References: <20261223182239.5025-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 23 Dec 2026 18:22:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7266
Content-Type: text/plain; charset="utf-8"

OE-Core commit f7efa524a612 ("oe/types: Drop boolean type",
2026-12-22) removed oe.types.boolean(). The SMM gateway recipe
still calls it, so parsing fails with current OE-Core.

Use bb.utils.to_boolean() for these checks, matching the
replacement used in the OE-Core commit.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 .../recipes-security/trusted-services/ts-sp-smm-gateway_git.bb  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-arm/recipes-security/trusted-services/ts-sp-smm-gateway=
_git.bb b/meta-arm/recipes-security/trusted-services/ts-sp-smm-gateway_gi=
t.bb
index 2ca43c780756..703cfb0834f2 100644
--- a/meta-arm/recipes-security/trusted-services/ts-sp-smm-gateway_git.bb
+++ b/meta-arm/recipes-security/trusted-services/ts-sp-smm-gateway_git.bb
@@ -8,4 +8,4 @@ TS_SP_SMM_GATEWAY_CONFIG ?=3D "default"
 OECMAKE_SOURCEPATH =3D "${S}/deployments/smm-gateway/config/${TS_SP_SMM_=
GATEWAY_CONFIG}-${TS_ENV}"
=20
 EXTRA_OECMAKE:append =3D "${@oe.utils.vartrue("SMMGW_AUTH_VAR", " -DUEFI=
_AUTH_VAR=3DON ", "", d)}"
-EXTRA_OECMAKE:append =3D "${@oe.utils.ifelse(oe.types.boolean(d.getVar("=
SMMGW_AUTH_VAR")) and oe.types.boolean(d.getVar("SMMGW_INTERNAL_CRYPTO"))=
, " -DUEFI_INTERNAL_CRYPTO=3DOn ", "")}"
+EXTRA_OECMAKE:append =3D "${@oe.utils.ifelse(bb.utils.to_boolean(d.getVa=
r("SMMGW_AUTH_VAR")) and bb.utils.to_boolean(d.getVar("SMMGW_INTERNAL_CRY=
PTO")), " -DUEFI_INTERNAL_CRYPTO=3DOn ", "")}"
--=20
2.54.0 (Apple Git-157)

