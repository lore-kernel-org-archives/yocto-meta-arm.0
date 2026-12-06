Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1001.1796521705605492905
 for <meta-arm@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 17:48:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G2FCwyqN;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so2710421c88.1
        for <meta-arm@lists.yoctoproject.org>; Sat, 05 Dec 2026 17:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796521705; x=1797126505; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0t04g34RhDL4sPVi6ftLlEcjXwFUFOde/EOKJE9u88=;
        b=G2FCwyqN/rKPCwvtl2vXW7H+Z9ycD5hjac1a46TAxGBoXa43ZP/8B0rOa2BwCpK6dJ
         droBWCqgzkjj1JNFE1BViRFdazwvjJp6m1+yiMww1QKHII3jtXYIDPoUBGpPDDgS2bNK
         c2kKDeXDZctwZFwNr604xy0x6B3ITUvqa21c2HsPkjbuHLXmLUlNRgnJL4TY5q3LyPGp
         THZsVNJlalWX01lXWX8DYrHh6fYHYCVHU/ebrgildzznwfGdeb+JOuH/q0mp0if/P1QP
         87XQ2GSOMy5Motazi30GpdmFz9Ji+cbDMf/Ntm7DzszNZ+ARoOicryrp2R7AlEGsD16Q
         6lXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796521705; x=1797126505;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c0t04g34RhDL4sPVi6ftLlEcjXwFUFOde/EOKJE9u88=;
        b=yiZMhcqsiTEiZRRqpAk94z8scJum8CKBjwrsC0T4395KwQABMtTfBzTmLiBve2gy9i
         BXTMy6G5fiNGnRg+I5iWnEduic94smjw0V27gDNqBWKBgUOHdqI46ML37iu8/00sDuf4
         SjimT2dZPKBkahJNp6dF/HEaW9/CYjjhFFNp4zG8PD9jwZd7tfDBet8nCkha6HBxJenf
         RYwpgTwk1z4IhSR78/3So9FuzfCCwy04RP1ULHMXM+K2EUFRxL5GyRJcYht32Y5QckhY
         gf5oDuoAwhRApQjX2ZLqxBFHbijZ6pUhdc+WsExRE7x5veizkvdz69HB3j1rW3K2N9Nu
         HXHA==
X-Gm-Message-State: APuU4Z9zZUPhA7d8i3atoMHuzoCp+j8hpLjfu2I6AftHhTcJWLMoiX5L
	Q251K4ytO5X9iaZNmYVGwcNlPX3Aftm+TVLb6NvdNrdcDKOKrdNxyvdoj8tOg90oEmgCSw==
X-Gm-Gg: AZFdTZdF1ZPPhFcjwyFTtzSGk6+QBt23EsaAm1E6h4gN/3gcpse+AM37p+e6+QWPQLw
	IqVzeRUwu1Ic/EO2KB3ec/cvPztgXgCF9oSfbzibAs5arb4N5tlfh/SGqj4lKIEB8QAwEdruKAB
	R9NlE6NiUjRbvZqi/FDiZNHrgfXXj/jvWWG+fdcNm/K9ljdn4NBpkgMMfQJ7NpYfDcP4gH1m5ry
	LwfziDMPruLGfvtNDl/ETx5J7lopMCjTBp5PmpOcnJK//VZh4WTCnmGs7pypS5mxozzAwYMxRsB
	yK8Xwo6cncuZoSw6A14BZ3vNAbH0XYEz+GLBaCx6H/2JEdR7b+DcMkLE6rDwduv7T7yL0l86bln
	LqsStCZxlMrPAs0jkDuL1NjHVTGqx5bk/PfJlgBxBOdG13onZsWAoG/ZJiOMB1bDGmUKRXWchbp
	fYdxJWpbVZsRCLAcWu4qtWSkScUf1Picp1txgfCmyr2EnsQfUu9GscaV/j5tzJGO4C/cls3FwpK
	rbhMIDYnLfKvnu7o/7CPrfeBSujV/wkQ1PHLV/TOZcaaOGAefRfEmguUlmFBSJIrubsUhAxoGef
	0xBTrTlh8hlS1z44D68Pm+Df+hKAaMfkz7IDHRtG7amWrMzcAeOAWRJFSJ8VOHIFpejSZvBaH+J
	hQGA69i8hj8n5GF0w91IXjV7MM3IozApPS4NUVz88hXuMXbB4eMufzGkuGdb9TIa6jYe5SY75Eo
	0bgG+TBQzAMsI8uO4JJklXsZACfkrl0luxWz7qRskTL1mCTIzAmOTxqTQ6nzK8JtYk1TCNsFXP1
	hxy5FAsueyrXUs3caeRr/hZEwEAHxSgEGrpAUF9z9LKRRBL2dat9zbfpMRrb309D3yhAZfAOVzD
	Z2w+
X-Received: by 2002:a05:7022:b04b:20b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5d7239632mr6435365c88.25.1796521704457;
        Sat, 05 Dec 2026 17:48:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm21642550c88.14.2026.12.05.17.48.23
        for <meta-arm@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:48:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH] scripts/machine-summary: Find layers with the new layer format
Date: Sat,  5 Dec 2026 17:48:22 -0800
Message-ID: <20261206014822.1502559-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Sun, 06 Dec 2026 01:48:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7234
Content-Type: text/plain; charset="utf-8"

Layers no longer set BBFILE_PATTERN_<layer>, so layer_path() cannot find
any layer and the script fails. Use LAYERDIR_<layer>, and the new layer
names oe-core and meta-arm-toolchain.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 scripts/machine-summary.py | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/scripts/machine-summary.py b/scripts/machine-summary.py
index c9c9242a..11405c1a 100755
--- a/scripts/machine-summary.py
+++ b/scripts/machine-summary.py
@@ -41,12 +41,10 @@ def layer_path(layername: str, d) -> pathlib.Path:
     if layername in layer_path.cache:
         return layer_path.cache[layername]
 
-    bbpath = d.getVar("BBPATH").split(":")
-    pattern = d.getVar('BBFILE_PATTERN_' + layername)
-    for path in reversed(sorted(bbpath)):
-        if re.match(pattern, path + "/"):
-            layer_path.cache[layername] = pathlib.Path(path)
-            return layer_path.cache[layername]
+    path = d.getVar("LAYERDIR_" + layername)
+    if path:
+        layer_path.cache[layername] = pathlib.Path(path)
+        return layer_path.cache[layername]
     return None
 
 def get_url_for_patch(layer: str, localpath: pathlib.Path, d) -> str:
@@ -54,9 +52,9 @@ def get_url_for_patch(layer: str, localpath: pathlib.Path, d) -> str:
 
     # TODO: use layerindexlib
     # TODO: assumes default branch
-    if layer == "core":
+    if layer == "oe-core":
         return f"https://git.openembedded.org/openembedded-core/tree/meta/{relative}"
-    elif layer in ("meta-arm", "meta-arm-bsp", "arm-toolchain"):
+    elif layer in ("meta-arm", "meta-arm-bsp", "meta-arm-toolchain"):
         return f"https://git.yoctoproject.org/meta-arm/tree/{layer}/{relative}"
     else:
         print(f"WARNING: Don't know web URL for layer {layer}", file=sys.stderr)
@@ -87,7 +85,7 @@ def harvest_data(machines, recipes):
     import bb.tinfoil
     with bb.tinfoil.Tinfoil() as tinfoil:
         tinfoil.prepare(config_only=True)
-        corepath = layer_path("core", tinfoil.config_data)
+        corepath = layer_path("oe-core", tinfoil.config_data)
         sys.path.append(os.path.join(corepath, "lib"))
     import oe.recipeutils
     import oe.patch
