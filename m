Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21365.1798170359662812987
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 19:45:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=xwO30of2;
 spf=pass (domain: kudzu.us, ip: 209.85.160.170, mailfrom: jdmason@kudzu.us)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56074c14164so34861991cf.0
        for <meta-arm@lists.yoctoproject.org>; Thu, 24 Dec 2026 19:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1798170359; x=1798775159; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgHwgxgTFmrm3TW6c4Xr9PO9XOtbYl8lGBPqk/DxNCs=;
        b=xwO30of2JpbSqJqKhdxU88IEGbOPoIFWi/xyhGpJSRKvovM83URA77FTELC3MzQXMn
         Ze+qme+jNpdtbWjHFNc0gpIv5Xkgr0hzhQCtsUn7IwTnc+SfjASw/14lA11697///EIW
         lkA+S5DZpQ0APoClTFypql8yjtrcbK7ocZQJCfxw/cYBdi7fwUwaiSx3hza4L9DltOYu
         VT2Ctb4aPd3Kecr5tcO9MWElxnIir+IZmtnhlNSNsyinNcEiBVMiJXPj879KOlpNSuoA
         zPJt7X+2V63uX7t6lig5Yxg62enznIYOiZk0nO6ipE2kpZXoILNQki9s4VxI2W/qrNi9
         XVIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170359; x=1798775159;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgHwgxgTFmrm3TW6c4Xr9PO9XOtbYl8lGBPqk/DxNCs=;
        b=NFuXCiB6Fqfabu26LJkXm50LCdQmZcvo5aVKqntBhJVVXzTbZhUF1vYERAEnXx5J/M
         ghRKTYoT5b93czSyrYd/wRmUpkxb6OpwvuNWbzd8kzoamlsORQs6HTEGW5/Cuv84X0R/
         z7sB5pIdpxdXNe4A+kPjB0/QF4VQuW/WW+moXx42SAdEHYfvm/4BQ4hwHE8AiO/zSxcu
         TmVRZTaWOyYcJ0uwAVJ0F+tIl7HMbVjNXkx/CTNW1+qd/QOk04sM/EKpmeL2JmN5vQ3W
         KR7r9wQPH3pw1o/TfD6d0vC/0wZODOs/AsshB8DQHbj/5HInf3YsEy4ehee6ffvGXIsc
         adGQ==
X-Gm-Message-State: AB4q+uEu3mVAVG9/Zg3zReJiZYIr+wIQcrPB4kfDsiAoMPvXUJ/05cYY
	2MG6QqlRd+MhL5egc6G61XWsPbBGEFCGsHnKXhGVIfNA7emAT57ZXNk20EKL/U/JWHJQbU1/CfP
	AOk9yOA==
X-Gm-Gg: AZFdTZdm0NaV//IFUYqTBCDSMNZx+9B+NIvLBTK3GB5W0plJq5qWLnfN+c4+2mkJhww
	PGyPG/6sjMrLo9DbvJIQVx81reZFCoKlqL/HK2mYVSb105Gt0NusI3YQ6tZ5aG//BqlG0lugfpN
	xOtTsh8M9K6Tl+7+S3sRMFKUzi5BLD+ajbuxNeWaoA8QttWhk1pNbSNPLNvIyWdGavgm28WydXz
	lw64au+Zmzuzcw0pUfHFf7205Ph5aNpSmTBJk1GFpyauDRx2/3r9ujy7i8VucCsxHa7XeZc0wlG
	nQnhP4bs/I7ATTEvfxpYZiWSDcoSfhDCMgQ2euezf4E5htTXRYuYO4rR2S+BEx6b1hES84zs5Qy
	IIiqRxXvlfhGspuJ50TkiHYjPfB576kEULmrW9VejcGtGBE5I4FT2t4pjAO1AEvuAvIjBJUdfr/
	uk/A1QyEX05iXUxsQbWKSeHsWmZqDVyIiF692WdboxcWLHtknoLuGnueaHuFqUDONh8venUYwMy
	y4RpY2Y39V+pT84Pg3COMlXRx3FpVWa5bvXTxTkhZY2rpvchwJaqFOPwioH9sxRsOig7ybdkloa
	QFcpI/MuyEAJBYeqJkJQy4RHab//ki2CR1w1PiTA
X-Received: by 2002:ac8:5e54:0:b0:560:2227:b28a with SMTP id d75a77b69052e-5608f45e08amr193357211cf.14.1798170358615;
        Thu, 24 Dec 2026 19:45:58 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm148872101cf.13.2026.12.24.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:45:58 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Ross Burton <ross.burton@arm.com>
Subject: Re: [PATCH 1/5] arm-bsp/corstone1000: use u-boot 2026.10
Date: Thu, 24 Dec 2026 22:45:46 -0500
Message-Id: <179817034732.303276.9787772705269076385.b4-ty@b4>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218165412.602896-1-ross.burton@arm.com>
References: <20261218165412.602896-1-ross.burton@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 25 Dec 2026 03:46:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7268


On Fri, 18 Dec 2026 16:54:08 +0000, Ross Burton wrote:
> The u-boot recipe was upgraded from 2026.07 to 2026.10 in master. The
> patches apply cleanly and our CI passes, so upgrade the version instead
> of carrying a temporary recipe.
> 
> 

Applied, thanks!

[1/5] arm-bsp/corstone1000: use u-boot 2026.10
      commit: 9e3cc4c7e6e9847fc57b5ad33e5240cb4740790c
[2/5] CI: ensure we pass only directories to patchreview
      commit: 090c214d1a707ba8e1bc9fb69cf73761b67985ae
[3/5] CI: add defaults fragment for meta-secure-core
      commit: 197b7e3ba44e167c6eca2221540e994a13ea3713
[4/5] CI: add staging patch for meta-secure-core
      commit: 3e8c0f8466a2be8aebbb21b565d67b5aefec0bfd
[5/5] CI: fix wicenv generation
      commit: c3d8a193f84ccc39f6d53a8bfe8d15c1a600b71a

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
