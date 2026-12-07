Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19800.1796660015698289772
 for <meta-arm@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 08:13:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=t4BvRNVq;
 spf=pass (domain: kudzu.us, ip: 209.85.219.48, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921df8ee95bso37733046d6.3
        for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 08:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1796660015; x=1797264815; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHwuCQitOvIHDH6tGZNbOrzgymGR1DqmNh+dmscmH9o=;
        b=t4BvRNVqpaAUDFbuw/Y/PbCFWx4xaIoQZLI0gw33Sl2+Dl4IfLLaguNLmw4B9IWPkb
         FRuspddDKpVSVpG/jl/aF5f1roMYNxPCd5dq0Q3jIgH6rx9611577uarrp89O6o7vQ0I
         vH+Sk3g2/yiNVyYfh3oEP+t5hzk1Vr3+1PuqoziWB1uEG84UaAhHpzpBHjA69UwTjf1H
         HyILS2lAFOkFW/i2+vmQOwUVq7uzzQH0wYqTmyx8XS3spsxWhz+dd7RM5bZsaPARJUmG
         +VUmPyNQcX/MvLMhQl82UOOH+SdtKs9TSmCLZ6eMUK0l+Lc3KHnlzNdBHHpQctovdhoC
         9/CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660015; x=1797264815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHwuCQitOvIHDH6tGZNbOrzgymGR1DqmNh+dmscmH9o=;
        b=qT8iogjn8XqSQflcG6NDErARQ6i1/U1QRuRhqCmXYORX3o7oZntuOzX1FBCfEvVu7b
         unBgmfWJQ4DtLcLFPvBnW6f8cub2/eM6nlY0oHpSBYfh5RI2HJh0h9oP9e3X1JRDQxdX
         Uec6ivsW51w7WxtknJLuoTz+tSLGF71mONt1L1gumfdexcX9xldxWVYYSCws6nllOjP0
         7TNWgldfuBv35h6ARREWNAXg/XRDOQwPE82S3zyrDoHf0dn1mmzgfwAE/PUk9qiCq0A5
         sYUrVPW+9hTU3OCI8rrItARv2ERJQgplJSoZAuVIpocsFP8kvpxRDrT6PsVY7fnFZXQ/
         3Heg==
X-Gm-Message-State: AB4q+uFGV5FUyQOPylBR7NwIACnLRglCHteOKZhV4UiZ2h84ERYizmE4
	Jqjbz1dV4HBHzOeXVFj7jUwk8uF6Bh9wvF2kXlrCLUHbXBHT5574RcoYgrOTU6qfKHV8maqP3mC
	Zj+QCqA==
X-Gm-Gg: AZFdTZdWGK6Y6PoucmD7jbM9kYbkCPzeYutbkawyAZKXKSZuPibqWG2YWM48Ak5Et3Y
	UwuXZ9+tPXWdEOY2j0lDzsOqTVjIdvDZf3LDQP0gQVIxH8A8XZjKsRldyUZfv1u39SylEpP0EGw
	a26GylwHcLc8H2f48MvjywXnK5jf51+wXw2uxCLPw8dqL7QJZzPX36x+Wy/3wv+b7544uf408YI
	H0RgeHRanLCZ9/6dgrB0TzmnpGat6E1XUPPBeVSPY0EV5Q+HnzYsfa3U2NeyFjrZgDzN7uAMxDl
	6BDrk95ygSFMmzAflMPojddnvv5ipFXJsqNyVG589V32Sxogv4dygEj+t2KA+rdNSwE23lffYW8
	/4SH1D4aoqt9w+fMHjY9CUYXZj7KvkfuuRvJRNbs+CihUbq5pHwqtwJLhYNsM0Yc4i6kBT+cgBp
	VPHhqp6UOEN1SrmiWu5uMEZr8gggONeqHbFqyppsWzvWHQioS3btLE3AjfyOVVU+K8sDCj14dDk
	9/M2uJVDz1IcK9mPuJvc7RjKTMkeGGoWx1PN+hKSznjDl/vfUHZmJLIEmP0xsjC+PryOYz5syeF
	N3la3W6bkuCrp+/7GDk=
X-Received: by 2002:a05:6214:1d2c:b0:921:6536:79cf with SMTP id 6a1803df08f44-921e23b859cmr168895606d6.5.1796660014583;
        Mon, 07 Dec 2026 08:13:34 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm94112086d6.10.2026.12.07.08.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:34 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Ross Burton <ross.burton@arm.com>
Subject: Re: [PATCH 1/3] CI: switch back to using master branches
Date: Mon,  7 Dec 2026 11:13:27 -0500
Message-Id: <179666000780.660434.15743773401118162377.b4-ty@arm.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261204154638.1023345-1-ross.burton@arm.com>
References: <20261204154638.1023345-1-ross.burton@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 16:13:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7237


On Fri, 04 Dec 2026 15:46:35 +0000, Ross Burton wrote:
> 


Applied, thanks!

[1/3] CI: switch back to using master branches
      commit: 5192ad464709d9ffb3126aa580f95e23f135b7a9
[2/3] arm/u-boot: remove upstreamed UEFI secure boot patch
      commit: e6c0c48c92dee31dc1ef685f9cb07637dc59efdd
[3/3] Update for the new layer format
      (no commit info)

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
