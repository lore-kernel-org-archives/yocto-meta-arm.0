Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20792.1797515433999941288
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 05:50:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=O3BG4Yek;
 spf=pass (domain: kudzu.us, ip: 209.85.160.170, mailfrom: jdmason@kudzu.us)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eafee7931so11323411cf.3
        for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797515433; x=1798120233; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ZVj8hA5MQTYq05fuwKFi7AbKMBN2O6+0HIfOADAnKY=;
        b=O3BG4YekFIrf7cpZ+vRDu1OVliEa3eKsWkU+X1aLZ6lH2zpprscsM+rSVRKxBqpvOz
         lUDpCoM95q0fRSeEfGX2fG8eN+Z54LZ/l3qghkOkS3HSCBEs6HKbbfHh6+yYWvfc3gK/
         cKCWQxS74DVAbZgjHg7lgQUz/G07FLKqYQgoqsQ8NUGYzrBPr0yQu0NIMnoGKyY/gwAC
         r6vdpWb3cnBaJHVidn10WchY8wUP1pEbJWf+VDJ4RfxbnSEWSbHsavDgqTj3o0k6yJT7
         RnmDGgP4wt6KaQbv/zyjGTVLaA2yYk4AFHwdpTjbMMyDfFH4P1W/RCqHjSmijqHezTfC
         tL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515433; x=1798120233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZVj8hA5MQTYq05fuwKFi7AbKMBN2O6+0HIfOADAnKY=;
        b=RKc4Hny+DKVeHkAt8R54CR0zGoXJ838Zp3+uwuY4rlydsVn027YFLG/Sj03Fa1YDqJ
         0s5fvj0Tlv2AQ/rpGEPbAbuZ8fwIXDbCcQLlD8JogaJ/AKfRsSEXu+is5pgAx1junJOA
         Q0e7Y8ob3B7mL9g2g9/ERIfYL0TOtC0DJ2vTewiHD0kmJls6+aE6dVIow12D5SKqP5QF
         zbXRktk9jKyKayUmMc4PMHh17gl8Akh3qFbF8vsRdBdU6FmRo7wt5lKP/mcyjAqx0Qo+
         fihi6YdkbdQMa2extHYtDXyfXWUkUbJHI93qyROQrP0Ki19bxtJgrUkT9rU5kPkY1Wo/
         T13g==
X-Gm-Message-State: AB4q+uG9hnU4CRhtiifBRuCjQClFwbRb+pTEvUu+7l91mvjk9foo8euA
	1xhKg7sWhfaC+6xI9pxPhIiYFEXJWz7w+o/CZ3701XKDk5KPky7Llcw5O+BzZ28S3VeI1byiflb
	Krx8/hw==
X-Gm-Gg: AZFdTZcMkj6CbAN9LNnzpxBbB/UtirYFoBdzzCwG3zZlEWUIizThNlLy3+0in8LDJ9z
	/0LjcXlwfHv2AlEulnuKPfxlN3NFamo6FsuHoyDx8m3tqxgnq5hCq08O30TGO8hfmkWldz8NcLs
	D0bl1OOURgn1fhDGcX/sPvxWXoDIz2dQ3wMrOKYJCo5AAZdRYbdil9bmRNCbtWa0HqMAht563Id
	+s34JaTsd7E9rkCO22qB3/KRcDxfN2Ck7N09ffsHcwqFzpJvGsYaaBmAX3L9arwEp3o7/pLtBmr
	IrvMi3m3RorIoRrni2fqpFJ2PJf0jodIHRyuUK2c8TAjgbS5FfX1QqVhUQSpPv13aEQkCjKruWd
	32IsmNFlLf3PnJDkmzQhsuzAsmkQgXc+/vlionpI+qYgOjgjA6f093oo64uoutNW8OYe+NfENvh
	vLbF9mBsUUPtjBV7BiEikG6N66aLwQoJY+Fz+0qRMc32rmVqmWQWpae1fMEUu8lb1q7TSSIic02
	dNnJ8sKijgTLWsSHCgriu9p5KbGFqSOqK0nwRYLyzZmoFCrjKwYh8opz7AkS3CNfUP5iDwc9OdX
	c4YM+eoZd+5eSXOcVF9gjYHuKdESPsQrLKcfiBdA
X-Received: by 2002:a05:622a:390:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-56050ad188cmr32243001cf.27.1797515432893;
        Thu, 17 Dec 2026 05:50:32 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bdb88sm44150146d6.6.2026.12.17.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:50:32 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Jon Mason <jon.mason@arm.com>
Subject: Re: [PATCH] arm-toolchain: update to 16.2.rel1 release
Date: Thu, 17 Dec 2026 08:50:26 -0500
Message-Id: <179751542710.2277184.18263693544050315161.b4-ty@b4>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261214131242.39401-1-jon.mason@arm.com>
References: <20261214131242.39401-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 13:50:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7249


On Mon, 14 Dec 2026 08:12:42 -0500, Jon Mason wrote:
> Update the Arm GNU Toolchain recipes to the 16.2.rel1 release
> for both AArch64 bare-metal and Arm bare-metal toolchains.
> 
> 

Applied, thanks!

[1/1] arm-toolchain: update to 16.2.rel1 release
      commit: 8c38e8f76ab8adb3c0df07352a146ecfb02e1f1f

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
