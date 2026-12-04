Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11040.1796399203467389610
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 07:46:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=e/2/1EPH;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 446DC14BF
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:40 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B86E63F632
	for <meta-arm@lists.yoctoproject.org>; Fri,  4 Dec 2026 07:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796399203; bh=oZgRvCDbtxg3novaZV/rzzLBh0HMNZ9mWyKl3FpvYOg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=e/2/1EPHEwNmrxwy+hR+FX5eL/nlZE4axYIdRSYOKWe6saa7dEI5IF8lqY8vQaSKU
	 Mf/hVR2YZDLZ21RfdUIo3djZc7UDcNR54Pk3XNTmwUfG2pj+mM+I5Y0YExTO+cpzq9
	 e2SoFT6GApTIxIfPnlH500D3oyZOpUdrDNSjLgUU=
From: Ross Burton <ross.burton@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 3/3] Update for the new layer format
Date: Fri,  4 Dec 2026 15:46:37 +0000
Message-ID: <20261204154638.1023345-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204154638.1023345-1-ross.burton@arm.com>
References: <20261204154638.1023345-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 04 Dec 2026 15:46:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7231
Content-Type: text/plain; charset="utf-8"

BitBake has just changed the layer model[1], mostly simplying it. This
means our layers need to update.

Mostly just removing now-redundant lines from layer.conf, with the
following changes:

- Dynamic layer recipes now need to be in dynamic-recipes/
- Remove the overridden layer dependencies in meta-arm-bsp. These didn't
  really work as intended before, and now are parsed before the machine
  is known. Currently we only declare a dependency on oe-core and
  meta-arm as per-machine dependencies are not possible, possibly we
  should split apart meta-arm-bsp in the future?
- Remove the default assignment of IMAGE_ROOTFS_EXTRA_ARGS, it's not
  needed.
- Remove META_ARM_LAYER_DIR, as bitbake sets LAYERDIR_meta-arm automatica=
lly
  now.
- Bump layer compatibility to just garburn, as these changes mean it can
  not be used on older releases.
- Layers can't set HOSTTOOLS_NONFATAL, so move the telnet dependency in
  fvpboot.bbclass. Images that will be running testimage in a FVP must
  be inheriting that class, so this works as intended.

[1] bitbake abcc7c4510 ("cooker: Change layer.conf handling to new approa=
ch")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-arm-bsp/conf/layer.conf                  | 31 ++++--------------
 meta-arm-bsp/conf/layervars.conf              |  3 ++
 meta-arm-toolchain/conf/layer.conf            | 15 ++-------
 meta-arm/classes/fvpboot.bbclass              |  3 ++
 meta-arm/classes/uefi_capsule.bbclass         |  2 +-
 meta-arm/conf/layer.conf                      | 32 ++-----------------
 meta-arm/conf/layervars.conf                  |  1 +
 ...1-Remove-simulator-and-abrmd-startup.patch |  0
 ...icysigned_sh-fix-error-clear-lockout.patch |  0
 .../recipes-tpm/tpm2-tools/files/tpm2-test    |  0
 .../tpm2-tools/files/tpm2-test-all            |  0
 .../tpm2-tools/tpm2-tools_5.7.bbappend        |  0
 12 files changed, 21 insertions(+), 66 deletions(-)
 create mode 100644 meta-arm-bsp/conf/layervars.conf
 create mode 100644 meta-arm/conf/layervars.conf
 rename meta-arm/{dynamic-layers =3D> dynamic-recipes}/meta-tpm2/recipes-=
tpm/tpm2-tools/files/0001-Remove-simulator-and-abrmd-startup.patch (100%)
 rename meta-arm/{dynamic-layers =3D> dynamic-recipes}/meta-tpm2/recipes-=
tpm/tpm2-tools/files/0003-abrmd_policysigned_sh-fix-error-clear-lockout.p=
atch (100%)
 rename meta-arm/{dynamic-layers =3D> dynamic-recipes}/meta-tpm2/recipes-=
tpm/tpm2-tools/files/tpm2-test (100%)
 rename meta-arm/{dynamic-layers =3D> dynamic-recipes}/meta-tpm2/recipes-=
tpm/tpm2-tools/files/tpm2-test-all (100%)
 rename meta-arm/{dynamic-layers =3D> dynamic-recipes}/meta-tpm2/recipes-=
tpm/tpm2-tools/tpm2-tools_5.7.bbappend (100%)

diff --git a/meta-arm-bsp/conf/layer.conf b/meta-arm-bsp/conf/layer.conf
index 0b60d5f7c5c..27c947ea0b6 100644
--- a/meta-arm-bsp/conf/layer.conf
+++ b/meta-arm-bsp/conf/layer.conf
@@ -1,27 +1,10 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .=3D ":${LAYERDIR}"
+LAYERNAME =3D "meta-arm-bsp"
+LAYERDEPENDS =3D "oe-core meta-arm"
+LAYERSERIES_COMPAT =3D "garburn"
=20
-# We have recipes-* directories, add to BBFILES
-BBFILES +=3D "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS +=3D "meta-arm-bsp"
-BBFILE_PATTERN_meta-arm-bsp =3D "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-arm-bsp =3D "5"
-
-LAYERSERIES_COMPAT_meta-arm-bsp =3D "blacksail"
-
-LAYERDEPENDS_meta-arm-bsp =3D "core meta-arm"
-# This won't be used by layerindex-fetch, but works everywhere else
-LAYERDEPENDS_meta-arm-bsp:append:corstone1000 =3D " meta-python openembe=
dded-layer efi-secure-boot"
-LAYERDEPENDS_meta-arm-bsp:append:musca-b1 =3D " meta-python"
-LAYERDEPENDS_meta-arm-bsp:append:musca-s1 =3D " meta-python"
-
-# Additional license directories.
-LICENSE_PATH +=3D "${LAYERDIR}/custom-licenses"
-
-WARN_QA:append:layer-meta-arm-bsp =3D " patch-status"
+# TODO layer dependencies are minimal.
+#
+# trusted-firmware-m also needs meta-oe-python,
+# corstone1000 also needs meta-oe and efi-secure-boot.
=20
 addpylib ${LAYERDIR}/lib oeqa
-
-IMAGE_ROOTFS_EXTRA_ARGS ?=3D ""
diff --git a/meta-arm-bsp/conf/layervars.conf b/meta-arm-bsp/conf/layerva=
rs.conf
new file mode 100644
index 00000000000..9c515209580
--- /dev/null
+++ b/meta-arm-bsp/conf/layervars.conf
@@ -0,0 +1,3 @@
+LICENSE_PATH +=3D "${LAYERDIR_meta-arm-bsp}/custom-licenses"
+
+WARN_QA +=3D "patch-status"
diff --git a/meta-arm-toolchain/conf/layer.conf b/meta-arm-toolchain/conf=
/layer.conf
index 8fdcf524038..c24f1d94577 100644
--- a/meta-arm-toolchain/conf/layer.conf
+++ b/meta-arm-toolchain/conf/layer.conf
@@ -1,12 +1,3 @@
-BBPATH .=3D ":${LAYERDIR}"
-BBFILES +=3D "\
-            ${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend \
-           "
-
-BBFILE_COLLECTIONS +=3D "arm-toolchain"
-BBFILE_PATTERN_arm-toolchain :=3D "^${LAYERDIR}/"
-BBFILE_PRIORITY_arm-toolchain =3D "5"
-
-LAYERDEPENDS_arm-toolchain =3D "core"
-LAYERSERIES_COMPAT_arm-toolchain =3D "blacksail"
+LAYERNAME =3D "meta-arm-toolchain"
+LAYERDEPENDS =3D "oe-core"
+LAYERSERIES_COMPAT =3D "garburn"
diff --git a/meta-arm/classes/fvpboot.bbclass b/meta-arm/classes/fvpboot.=
bbclass
index 71f0b8f7d9b..164d3840ae9 100644
--- a/meta-arm/classes/fvpboot.bbclass
+++ b/meta-arm/classes/fvpboot.bbclass
@@ -94,3 +94,6 @@ def fvpboot_vars(d):
     return " ".join(vars)
=20
 do_write_fvpboot_conf[vardeps] +=3D "${@fvpboot_vars(d)}"
+
+# runfvp --console needs telnet, so pull this in for testimage.
+RECIPE_HOSTTOOLS +=3D "telnet"
diff --git a/meta-arm/classes/uefi_capsule.bbclass b/meta-arm/classes/uef=
i_capsule.bbclass
index c353c691d18..57de0b6bf0a 100644
--- a/meta-arm/classes/uefi_capsule.bbclass
+++ b/meta-arm/classes/uefi_capsule.bbclass
@@ -25,7 +25,7 @@ CAPSULE_CONFIG_FILE_EXTENSION ?=3D "json"
 CAPSULE_CONFIG_FILE ?=3D "${IMGDEPLOYDIR}/${CAPSULE_NAME}.${CAPSULE_CONF=
IG_FILE_EXTENSION}"
=20
 # Path to the script that generates the UEFI capsule payloads JSON
-UEFI_CAPSULE_CONFIG_GENERATOR_SCRIPT ?=3D "${META_ARM_LAYER_DIR}/scripts=
/generate_capsule_json_multiple.py"
+UEFI_CAPSULE_CONFIG_GENERATOR_SCRIPT ?=3D "${LAYERDIR_meta-arm}/scripts/=
generate_capsule_json_multiple.py"
=20
 # Additional variables for capsule component filtering
 CAPSULE_ALL_COMPONENTS ?=3D ""
diff --git a/meta-arm/conf/layer.conf b/meta-arm/conf/layer.conf
index 9d5112e817b..c5f0a6848a7 100644
--- a/meta-arm/conf/layer.conf
+++ b/meta-arm/conf/layer.conf
@@ -1,31 +1,5 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .=3D ":${LAYERDIR}"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES +=3D "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS +=3D "meta-arm"
-BBFILE_PATTERN_meta-arm =3D "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-arm =3D "5"
-
-LAYERDEPENDS_meta-arm =3D " \
-    core \
-    arm-toolchain \
-"
-LAYERSERIES_COMPAT_meta-arm =3D "blacksail"
-
-# runfvp --console needs telnet, so pull this in for testimage.
-HOSTTOOLS_NONFATAL +=3D "telnet"
+LAYERNAME =3D "meta-arm"
+LAYERDEPENDS =3D "oe-core meta-arm-toolchain"
+LAYERSERIES_COMPAT =3D "garburn"
=20
 addpylib ${LAYERDIR}/lib oeqa
-
-WARN_QA:append:layer-meta-arm =3D " patch-status"
-
-# Define base directory for meta-arm
-META_ARM_LAYER_DIR :=3D "${LAYERDIR}"
-
-BBFILES_DYNAMIC +=3D " \
-    tpm2:${LAYERDIR}/dynamic-layers/meta-tpm2/*/*/*.bb \
-    tpm2:${LAYERDIR}/dynamic-layers/meta-tpm2/*/*/*.bbappend \
-"
diff --git a/meta-arm/conf/layervars.conf b/meta-arm/conf/layervars.conf
new file mode 100644
index 00000000000..6362e3e3aa8
--- /dev/null
+++ b/meta-arm/conf/layervars.conf
@@ -0,0 +1 @@
+WARN_QA +=3D "patch-status"
diff --git a/meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/fil=
es/0001-Remove-simulator-and-abrmd-startup.patch b/meta-arm/dynamic-recip=
es/meta-tpm2/recipes-tpm/tpm2-tools/files/0001-Remove-simulator-and-abrmd=
-startup.patch
similarity index 100%
rename from meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/file=
s/0001-Remove-simulator-and-abrmd-startup.patch
rename to meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/files=
/0001-Remove-simulator-and-abrmd-startup.patch
diff --git a/meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/fil=
es/0003-abrmd_policysigned_sh-fix-error-clear-lockout.patch b/meta-arm/dy=
namic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/files/0003-abrmd_policysig=
ned_sh-fix-error-clear-lockout.patch
similarity index 100%
rename from meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/file=
s/0003-abrmd_policysigned_sh-fix-error-clear-lockout.patch
rename to meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/files=
/0003-abrmd_policysigned_sh-fix-error-clear-lockout.patch
diff --git a/meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/fil=
es/tpm2-test b/meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/=
files/tpm2-test
similarity index 100%
rename from meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/file=
s/tpm2-test
rename to meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/files=
/tpm2-test
diff --git a/meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/fil=
es/tpm2-test-all b/meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-to=
ols/files/tpm2-test-all
similarity index 100%
rename from meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/file=
s/tpm2-test-all
rename to meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/files=
/tpm2-test-all
diff --git a/meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/tpm=
2-tools_5.7.bbappend b/meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm=
2-tools/tpm2-tools_5.7.bbappend
similarity index 100%
rename from meta-arm/dynamic-layers/meta-tpm2/recipes-tpm/tpm2-tools/tpm2=
-tools_5.7.bbappend
rename to meta-arm/dynamic-recipes/meta-tpm2/recipes-tpm/tpm2-tools/tpm2-=
tools_5.7.bbappend
--=20
2.43.0

