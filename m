Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21046.1797515434713499428
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 05:50:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=t6Rxmtw0;
 spf=pass (domain: kudzu.us, ip: 209.85.219.45, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so6676146d6.1
        for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797515434; x=1798120234; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWbHzRuxhwFwjjgyIBUc+q784RYpnQ82uSVRjo1qz6w=;
        b=t6Rxmtw0LEFRNlBqL/qXRAhjlN/0y5NRhkTKw35KPyq8qIm277t3WCtr04qtNb6vEY
         1am5RauKo9uAZiXy2+EXx0cpKNGJjs9/ScKh5QjDB+TxsjCdcq6zGlsJjOZzyEH1qvFC
         kKDT9pkLnHEhZkL+LJ46Kj/iNhHwnzvU+sgI02SckpQCDX6EvqWzGNgC5LsgDbZaE8y0
         Fqq5JK63cOWbX9XJzngd+fnbnRnVqyx1R9roI2oCOv9XqEb0STlUqqWi6Izzf8f12QYF
         uqycILeUqH/UvU9aw6uc/omv839clgQj/Vn6OkfK5Cz1289h6ynLtiRZbs3Zt18wb/kv
         WGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515434; x=1798120234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gWbHzRuxhwFwjjgyIBUc+q784RYpnQ82uSVRjo1qz6w=;
        b=FycTEWzkext9X9XR1l0MDPDFP9rJzs0jQCcR6VamsDyvoUEc4paFPjLcfAxmDhvytY
         Y4Iuy4ZPLAj8STpSCwCxKBwly8dfYWk2yNsxbpU7SfcznHiet/Jze4cr6ddr5s3SzALv
         zULwm+KUlmnxp4P88e33pKNXsVAKEEBBR9OAIF5ai3JRg7FqIkG5lZvvBOzmKTBMiUsh
         LqWVgDTRnLy+VQ16BD/dbu7ZjPicqP194wml3tSnAsIpaXEWp4nhHKst4C7QTrPF5OAm
         kRjXTRw5t09WZePU/5DBAvf/M9dcraGepmyPwOmxvCGwzRfCKaZGh5gKPKRBlLobYOe8
         wXBw==
X-Gm-Message-State: AB4q+uHxdq2T4ZltGBBPmLGiA/9R/hn0xdrgzFeNA4eYXvnEba2Pmk3q
	2WKP8g3UxRbnQXmtf+2y05BkTU0WiEkmheaMB5DYBhHzGYjZALtg22v94HRGkUaRUjbmhI2NrVN
	10bnZNw==
X-Gm-Gg: AZFdTZdMDgVhlg/DAt5U9Xvp8IDwcK58H1nZCVQBxmnTQTMVGe3qGa9mrdQsWixOw2S
	cUOHR7paazA+BD1NQIOZwtVRfgtSuBnRkMHDzpcVZlEqfr+gyDuKo+Dhml2SCj/BLvwiJ8XREyR
	ue/8XifwOje4W9TTpPN9R82fIsAtijVyASU9IpL06CzFBSA091aLtLiY5tjaI0H3//0O1d2o+Xo
	ZZaMbIxe6YWI3k54fXbUjKzOyBtI55AM7QQ+TpkbGdMnVK2GLz13uxCconqAaCdZe4TGegnbTnq
	tFYfhyqNoSZ7aiIVQYmIm4APSV/LByTNLK7oiyyyP6rGmIhD3I61iAT9udMg43NwW4qNMAfFqas
	ameYvvo9MatAaBFNDkh3CfTn0pDQC3nR9UXIhNX4edoq/mNHgQhCU8V3cFCx1DMqVPXXJZvPX1j
	6qf9u1ka+aQPyILmyOOIO6kidKwEOAaLnST/y5r5++OdDRsv56NbDPsahG6TrNCL59lKxINWyxl
	Pcc+qzc/BMFLZeICh5uh2UgeXzzt3sOtqb2CInKfMd69DJALt7gfvwSy9fN+PPIc8PKE4ZMyT6o
	wB2L/23GX0DVoA9M/HtKSnFCN3a2BPt5Divu5aL4Qg==
X-Received: by 2002:a05:620a:44d1:b0:949:5872:be1b with SMTP id af79cd13be357-94f126ca7a7mr298431485a.39.1797515433570;
        Thu, 17 Dec 2026 05:50:33 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm417160185a.4.2026.12.17.05.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:50:33 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Ross Burton <ross.burton@arm.com>
Subject: Re: [PATCH] Update for boolean type changes
Date: Thu, 17 Dec 2026 08:50:27 -0500
Message-Id: <179751542712.2277184.5012625660971218068.b4-ty@b4>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215143856.2947281-1-ross.burton@arm.com>
References: <20261215143856.2947281-1-ross.burton@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 13:50:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7250


On Tue, 15 Dec 2026 14:38:56 +0000, Ross Burton wrote:
> Bitbake now has native support for boolean types[1] which are used for a
> number of task flags, and oe-core has started moving variables to
> booleans instead of various strings[2].  Update meta-arm to follow.
> 
> [1] bitbake c65a1a3eb2 ("bitbake: Add native support for boolean types")
> [2] eg oe-core 558ccd38387 ("classes/recipes: Use getBool() for
>     GTKDOC_ENABLED, KERNEL_DEBUG, EXEWRAPPER_ENABLED")
> 
> [...]

Applied, thanks!

[1/1] Update for boolean type changes
      commit: 2de176a11b337855ecce594164827d6adf387721

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
