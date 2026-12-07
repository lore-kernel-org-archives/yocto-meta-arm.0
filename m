Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20030.1796660014288037419
 for <meta-arm@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 08:13:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=XUXKLtHY;
 spf=pass (domain: kudzu.us, ip: 209.85.219.42, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92125687442so39336306d6.2
        for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1796660013; x=1797264813; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoEOfei0E910H7HNEa3pQ98DOKqEa8l4MxagNcDme4g=;
        b=XUXKLtHYx1qClxq+7a+NCBONMz/wLTMdBPp8KFsF6YFWxtN2T8CUEZHLUh1hPQm/nK
         ZD6MqTnuapyLLATemGdnGxRfnhisytgRk31S7QguLCaP3ImPgvyYl+nU5Glu+n84OoCq
         jl2ka3J5uV3e90EuhUygJIZBdsAcPMvj1oJSriTh0ht7z6fNadLZw1cAq5RWpbTEEHJs
         C0HsgCT1gN46e1WMRA38csccLCQYydfvcwusp/WUx+eui5mo3U3D3jxyOEvBa5T3eah8
         UchKkgnE0g9bThVyWw1smWuhEZCrcLv1orRd10UN5RpSP06HB+g40ROMBvnMURzOZGln
         M1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoEOfei0E910H7HNEa3pQ98DOKqEa8l4MxagNcDme4g=;
        b=IiqdSezxgUrDExD2RNT9mF0PSPMYpBYOVKPlV1yMLbucK9Uu44v2MnWUwg2hqI5yCj
         A+hp0EDtPUrurGydx4WaCjVmV022DxjCLwlrLmLlf1iqxuNljb91VwSy6YUeGRZXGKBK
         I6P/W2y3T79vLhvMYna1tdRHoA2fVvRtHxP3ONo5R9Y0lq30wYZRdLib9V7qTWsGO50A
         5WZ2l41Qu4V1yHpnOK3KUgk0FwvxoqO6QQBYfZH5KY8wKQrMUHCNz+t2DJVcZpGeL0sU
         ALrRxQomSUJQiIPagI7iGP4JUjyBd8h3HOzEpI+c7vlYxwfbZvcFVh2+7tZTzukvoIm4
         7IfA==
X-Gm-Message-State: AB4q+uENUc4Wz4eL0a8Lgrx2L5uPaXjyBHCE7zxL+l7kLgWF/i/zw6dD
	b7330aXEmoAgczOJSBYHb+62Sk00t9l9EzeEcN6O21IIaeK1tQUfTxtWZd1a0cjshCxU0RULW8d
	uiKC1Ww==
X-Gm-Gg: AZFdTZejteCngy2uLwSVZQydKWiapYztjLL5TM/hSbHZ8HPnXU6ORKhWKWTddFQx6GI
	equ9OdaepErF25ZmoYvyIVB3gPtYK06g3KY68o0ENGV9pMWfX2tIXnHPoCirDg6bucsDSFdyo01
	uqZohllfGs9s0OiqlIMuX7+gEx3VpsNNXHzCkzm3BEGsmepMxobA57JEXNw4mHPFjA0xsddjufO
	dmRjMy/miP87bEEt/9U65dJGAW2m2i0cH4eJejsxWFLbcor2dSGVkYwX1tMqjOpZanzg2Lnb7wg
	0yFMSl4xniKivrV6KTWiQGaTRXN0h/FtpxhMY0oAFaeLbuJrtBrENckdFm0onIEn/lkykoMHvJz
	vOCbvDxjjVgZJ0zx9/tdUkJWN7uALhCzXY0DeqvGYwi6f5nTZwTq3aTvDvGDHN3FGPYvQLgVy/c
	ZzbIP3E+MhgxZn738XFfXIeSYpabWLfoBqPIs3ClNmR0WJlhVRIA9VeernYWBOYItp3/72/5hf3
	kpbOB/1kpORr+l9jXkPk9guyOYVy7bv231Ms9+Cz0sGiVhIzL1p0TeofSTsPT7/IEvGUmermD+D
	SZ4J5KBEod1NAf8RYPACte3V4uTVEgOMAiTD31iU
X-Received: by 2002:ad4:5d4a:0:b0:923:a51c:fd7d with SMTP id 6a1803df08f44-923a51d0079mr48199176d6.44.1796660013069;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04150b5sm93692826d6.0.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Jon Mason <jon.mason@arm.com>
Subject: Re: [PATCH 1/2] arm-bsp: expand RDN2 and RDV2 FVP device tests
Date: Mon,  7 Dec 2026 11:13:25 -0500
Message-Id: <179666000780.660434.555944320893877304.b4-ty@arm.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261204174642.60887-1-jon.mason@arm.com>
References: <20261204174642.60887-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 16:13:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7235


On Fri, 04 Dec 2026 12:46:41 -0500, Jon Mason wrote:
> Enable CPU hotplug, RTC, watchdog, and networking checks for both
> reference design machines. Count ACPI CPUs through sysfs and accept
> the EFI RTC driver.
> 
> The virtio RNG checks are enabled with the EDK2 source updates that
> add their ACPI device descriptions.
> 
> [...]

Applied, thanks!

[1/2] arm-bsp: expand RDN2 and RDV2 FVP device tests
      commit: 5a9b4704393b06664cd977c1db795b6a18176b4e
[2/2] arm-bsp: remove FVP boot menu delays
      commit: 350868987b0dcff06d7e7eed5c1afe9d3093466a

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
