Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18751.1797701616056376095
 for <meta-arm@lists.yoctoproject.org>;
 Sat, 19 Dec 2026 09:33:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f95vmoaK;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2375059c88.0
        for <meta-arm@lists.yoctoproject.org>; Sat, 19 Dec 2026 09:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701615; x=1798306415; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+Pn4A5/c1U4lCQtfrpXOQdVDEvDc/YAEg2lZEphfRQ=;
        b=f95vmoaK9QxiJ2eNyaDjUzu6rP33DUqmYNoHLu82V5jO5f48CBCd9lqFJPmumNvs1+
         +jOZ3yGgNDoGey5nsMd8dz8ltqEoS1ipnR96VWEgHekM07e3bV4HAobt6zL3gEql6eO0
         OkxOotZhrq9swpQDO0A2UJ1uwWffRIy0l+Ez/CqHtnUnvjzz9qIMn303bUlcltH1GG20
         0DE+uxjGIT1h4qFIBj+SgW659pGtydMISF+XSAmJAaweRUzIKe73NQ4CnqmKOUSHTEUQ
         /8TPrffiMeshBA2RFOkMKTiK/S/K3wswF39fdPyjgvY+FSuqdj5iNR5qw1RahGyKICIZ
         dAQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701615; x=1798306415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+Pn4A5/c1U4lCQtfrpXOQdVDEvDc/YAEg2lZEphfRQ=;
        b=r+WCHDvsrSYKC79BdahqEEKn/gza3RyIRhS/9xV42759YEHSv4Q4Nl8mxqHX1/F5Dh
         6gbZWToAxzkkCOSafDrYV6S8AM40DH4FzZuNbh6D9lAG8ZJ3w0A4ztig8R4RpAdLEqwp
         OwQb9YN8Azv7soJMqW0d82dzZrQfNwZdgVl1IRlEc4RzT3Ge/1WlN9MFJzi013NRACsw
         aa9vUnN7PjuoMZ44576oeFurznM7odIKvCpvmW2fEFzI6EYBB16gX3uMgi1iDaWw2KQV
         h3q+8hLE6m2mjmLzW1HkbIWjo9zPzjDdUS1w9CTkkusG2n5TN4udjtgBfw1q+F3SG5z7
         wZ8g==
X-Forwarded-Encrypted: i=1; AL+hErEC1fwDyD6R2qG7Zyxl3A2vw/hNyetNMZuN87soQmqD36gazjjDrmlP22i1evH+ssiiGU28sYluxQ==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uF9bnjyWCtFEql3IlJjY5NmUx+9GeAmmurJT7Xs5NW+D0VzbQTA
	hlYIaUxHaL5NdUYjCwS334HeFjSsqLfjX65j0O5NIWkPXSj27RD88COh
X-Gm-Gg: AZFdTZet3qjVfo1wFvDLJuSdB9XXhtrGlNK68CAq9pSAYp3vPr48kjuzvqLPLK2dBvO
	hHg7hWugrtcNN28dCRTPNwMGnwtJT39ODKjG8zQw5T7K49oZwaIRobzwp+DkTx33YC5kSk3EaLr
	PFyoanNfHX0iwj2lQQM2FLUpdfwEw9ex9j/MtBTV9UDFTOHVUhO0k3+Kugw1Mqyp8OIh1f30OKH
	LoQIzNwqa2usGCxmzlNPtejJu7gRawu5hHx5QE877GbYMtTa3PjAum7o82XckKwnJ3MTlk1EWW6
	0qWclAWXrfqvSLfv+SZghf9FrkCwUb4HhOK79xZT4LQVr+G41Q5YNaGKNwbQ9BqMzN2ltwsZtO1
	ifRTr8aL0bIxjle+uckKhQ4eGvXh5Owc3/2ha13KE7lrAv5oWb5L9sZ99PrGtBugBs/sDiZlp8b
	RzrYZZAUkb7l6Ui2pC6psjiMstxPYVhvjpIt1CVz9GrioxRafjqS+MN81dWOnRHjmWaGnQr6umO
	jnZvfzChpnVh2i3LDlh9tYG6vwrA8OG8RNO/sC+x5XG8tjofpMTGFwEPuapmP0A9r1Uqc6Z/6Vp
	nlK+jG3zRBvUnYZaIl0riK0IgM7dbniJtGl1ak/7M/pyWPCND4TYfC5hYTCwu7GhXGbZ0vUab6S
	Sq+w9id4OjL6f3bV9gMaWlPSHkrHm6+wlRl54VkBqO//PODS6hvDsSWPGAXNm/xxcJibQTgI69L
	fxfkhf94FrlC31yiBILy5UoXrt4sL5trCKuzNYieVQmUyXxcfQBqLY7ZIqFp2Y92J07cVogjunG
	4YZaJ140aYRziFn0bBqYo5nfXySrvNbDt/lF1ej4dpOW1KApDFmwH7au2ZFXtuc8cl5/asGJoQL
	k1wImc0W2enES/XBy82uQzJVeA==
X-Received: by 2002:a05:701a:cb8b:20b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c1c351c41dmr1804767c88.24.1797701615276;
        Sat, 19 Dec 2026 09:33:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm7510129c88.15.2026.12.19.09.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:33:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: nylon.chen@sifive.com,
	thomas.perrot@bootlin.com,
	ross.burton@arm.com,
	quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org,
	peter.lin@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com,
	mikko.rapeli@linaro.org,
	jon.mason@arm.com
Subject: Re: [RFC PATCH 0/4] Move generic OP-TEE recipes from meta-arm to oe-core
Date: Sat, 19 Dec 2026 09:33:32 -0800
Message-ID: <20261219173332.504469-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Sat, 19 Dec 2026 17:33:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7263
Content-Type: text/plain; charset="utf-8"

Hi Nylon,

Thanks for picking this up. I'm in favour of having these in core. Some
things for v2, on top of what's already in the thread:

Series-wide

- Please base the copy on current meta-arm master, not 79040a256b.
  meta-arm has since converted the flags to booleans (2de176a1,
  5a86e45b). With current bitbake, LDFLAGS[unexport] = "1" and friends
  in optee-os.inc raise a BoolValueError, so optee-os and everything
  that depends on the TA devkit fails to parse its tasks. Your test
  baseline (6964d42bb) predates that bitbake change.
- While both layers carry optee-*_4.11.0, meta-arm's copies and .inc
  files win, so none of the oe-core changes (RISC-V included) take
  effect in a build that has meta-arm. qemuriscv64 with meta-arm present
  gets meta-arm's optee.inc, which has no riscv mapping. Sending the
  meta-arm removal alongside v2, so both land in the same cycle, would
  avoid that window. The cover letter should spell this out.
- You offered to maintain these. Please put your name in maintainers.inc
  instead of Unassigned.
- Has this been built with TOOLCHAIN = "clang"? clang/lld are in core
  now, so the toolchain-clang overrides are live.

1/4 optee-os

- genericarm64 is a meta-yocto machine, not a meta-arm one, and Mikko
  already pointed out it enables OP-TEE in linux-yocto. Please keep its
  COMPATIBLE_MACHINE/OPTEEMACHINE lines.
- The commit message says BTI/PAuth is left out, but optee-os.inc keeps
  the arm-branch-protection line (the cover letter says it's kept).
  Please make them agree.
- optee-os-tadevkit drops meta-arm's optee-spmc-test / CFG_SPMC_TESTS
  block, which isn't mentioned anywhere. Make that its own commit with
  the reason.
- EXTRA_OEMAKE:append:riscv64 = " ARCH=riscv" sits in optee.inc, so it
  reaches optee-test and optee-examples too. Its comment says optee_os
  needs it; it belongs in optee-os.inc.
- optee_os 4.11.0 no longer links clang's compiler-rt (3d5c2dd8), so
  compiler-rt can go from DEPENDS:append:toolchain-clang. lld-native
  stays.
- Please say rv32 is not supported (no riscv32 mapping), and that the
  qemuriscv64 tee.bin has no consumer yet: plat-virt runs OP-TEE as an
  OpenSBI domain over MPXY/RPMI, and OP-TEE's own CI still uses a forked
  OpenSBI for that. That part needs OpenSBI work upstream before oe-core
  can boot it.

3/4 optee-test

- -Wno-error=unterminated-string-initialization isn't needed for 4.11.0.
  The upstream fix (758da3d) is in the 4.11.0 tag, and meta-arm's
  optee-test_4.11.0.bb doesn't carry the flag. Please drop it.
- run-ptest's awk loop never ends if xtest dies before printing the
  result line, since getline at EOF leaves $0 unchanged. Fine to keep
  verbatim now, but worth fixing with the oeqa wrapper series.

4/4 optee-examples

- optee-examples.inc assigns EXTRA_OEMAKE = "..." after require
  optee.inc, which throws away COMPILER=${TOOLCHAIN} and the export
  paths from optee.inc. With clang the examples then build differently
  from optee-os and optee-test, and there's no lld-native dependency. A
  += plus the clang DEPENDS in a follow-up commit would fix it (meta-arm
  has the same issue).

For the final version, the docs need updating too: ref-manual's
UBOOT_FIT_TEE_IMAGE entry says optee-os comes from meta-arm, and the
migration guide should list the moved recipes.

Thanks,
Khem
