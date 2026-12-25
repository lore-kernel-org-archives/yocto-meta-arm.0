Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21371.1798170360133254452
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 19:46:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=oqKTpXlg;
 spf=pass (domain: kudzu.us, ip: 209.85.222.170, mailfrom: jdmason@kudzu.us)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c3441515fso386023785a.0
        for <meta-arm@lists.yoctoproject.org>; Thu, 24 Dec 2026 19:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1798170359; x=1798775159; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SB1PMPaN1ZH2Z3hcW4Mrv2E1hQqMuCgP6q4sBVH/7w=;
        b=oqKTpXlgM1Sunbf5BY0YHVLJR04yXrBh1OBCvslZF3brXeu0ns+w1q1i5vt3bd6UAt
         dxkJ3fC4pI96bYQosn52cjzOxDXV/5aIOcjTCqCViyzuADcz5gt69QrLpyID8cUwOU+t
         7YXSbGgNBSDgTXAAmty1HxPqQRB9OydaYk4sqorTHljI/TYEvoTTtD36FPRolXIqR/G3
         Bc8zdUvWIjUVSQSHZoVeF6ZNxlRGp4J9UAdKhkkHULeFKg/VrW/DFAEExHCcxOw7mymC
         IOK4XbojkMfzNIL4aeFiKCBKIoJXPrhUsayV4YotyerP7DVAlQGBRNlUzCXAJd9Ke49I
         moYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170359; x=1798775159;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4SB1PMPaN1ZH2Z3hcW4Mrv2E1hQqMuCgP6q4sBVH/7w=;
        b=rqVtYM18QwXX/vHK206SBMMZK4HHpTqppGRGrMn629KhIxdd7jARgdGXjbIu9wT1/A
         bKhOShCMNefYZNtf4KjbCUtMKgC4cJTB4bCFbpLKW0cV2ZoeP4o/LIhyTc7igLapuZhk
         fS8qnl6z78p+Olxw/lHrKUPwLfuZ42CHB3GgG5ex3oEqqobb3MdvdJOjDdV8jWKkhb9m
         yaVuzYARC3hk4U3SpaERsQbICSIhbSeCL75bweBBb2BJwilUFF1DwF4WUDO6OioDk2Vp
         3JZCtTSGA4glYsCduMS42B3QFGmCk4sm/SPkkUgo/Q2Lasvw+p0EI1TPyLETwc49i1eJ
         WmWw==
X-Gm-Message-State: AB4q+uE7JP8YH/MxrRsGOBgz/ixGsGsRwPeY5H3S/uIHcU4SZ8NKEVXm
	WDsylY3t8ibicNot1weVus+ztX6m/GF9uxwZOm9HFQwHhGXV0ge3n/pIN3383pDc7MrIsy2O54E
	UifEB0A==
X-Gm-Gg: AZFdTZfr3k1A+MPNtqwGbdOwxATQ8yJ5QEyF9PAqS4tfsLVuFg4JrYnC0rp51aqlPlA
	FJRKq1nh9eEXd+X+2paTpi1nw92QnavrXXaB0v87l70IIBn35hU4jrRqtEO0kXcP9gKwRhhLn8H
	wZd1PMHJtik/A96Kfb8Suf5oZMMMOF7U+lrbSPs9EJYYn3nRe3Aj2WHfqHML0XIdC0HnBW6x1SS
	JFPLBgpDO86fuXAwSe4FRYx/rozbwSRAXA6mcyhsqSAWqihlU3cIN0S32pHyl50FOSIA5eBOB4j
	r6nztLzRotvZXu8YYQTy4KqUQn/RlDNbb4di/oUloNfCx5VDS2vhOsWz5fQ1b9Qlw+bvRPapDer
	a3gscA3rCihjaQsHsdcqukM1nbbVC3VDaFMJ6RA9BvIpGeUjUEukjxHxw70rdayrNJwaGmaE4W3
	eVViVCtFLMwqUsIW1DlgYYfhUhleDYQM/RLQOSDpnh2p8/ZotHQ20dpwvst/ORXUm/tzRELgiTg
	r/EwsbtHWHp5Qhj8XwqT//vELWjATM00Xg//07HFmiDnJF0szDPJwmmTufapTI0Tt8bC8HsRozE
	Ac7jvNIU9EvcTVuT0FlxvOHW+BY7+kluY8/pCT2q
X-Received: by 2002:a05:620a:178f:b0:94d:b2fa:23fd with SMTP id af79cd13be357-9562b26e831mr1839807985a.12.1798170359226;
        Thu, 24 Dec 2026 19:45:59 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm1439061285a.26.2026.12.24.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:45:58 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Naveen Saini <saini.naveen@zohomail.in>
Subject: Re: [PATCH] ci/sstate-mirror.yml: fix fragment path
Date: Thu, 24 Dec 2026 22:45:47 -0500
Message-Id: <179817034733.303276.6023198409964089907.b4-ty@b4>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220051253.1314133-1-saini.naveen@zohomail.in>
References: <20261220051253.1314133-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 25 Dec 2026 03:46:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7269


On Sun, 20 Dec 2026 10:42:53 +0530, Naveen Saini wrote:
> As per new layer format:
> core" -> "oe-core"
> 
> 

Applied, thanks!

[1/1] ci/sstate-mirror.yml: fix fragment path
      commit: 1c8902fbe1a171d423016b91bb21ff5528c3d462

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
