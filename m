Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20789.1797515433208427606
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 05:50:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=rLQdyfYp;
 spf=pass (domain: kudzu.us, ip: 209.85.219.43, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9245325b810so6964476d6.2
        for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797515432; x=1798120232; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QN1b34WMYfNx9p4bQrsD3EHGGLW0ef0bnWD96OqrYMI=;
        b=rLQdyfYpg5Z7KIQ8BAiaeUrM/FxYhJn/1J+Z54Dd5j3bXaN7+LIfm9DoHhqBbGR4hM
         dDMb7a70Bkz9G7jHcicj42lS2/h2v/6Z+W5ajuWYkvAXOK0Ws3y27uJ2o/hwKxk+PYqA
         AaAdaABIHVkc7lzddnTuwOghx2aptQt8GJuVoy8bA59L8I3WHkK5hcdsEG1vApPboPQL
         7zIFuQ56Cn31gbRWocm/xf5hNyPJLVwt0dK2TTGzZLyEucHMy4NfasQFFNudbtP7wsXQ
         Aecdf14FBvDIltQgia5c/rtB0V/37vauETbceGCEBHPCIIaMLeYTF08YbqtRWNDOa/Ps
         XqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515432; x=1798120232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QN1b34WMYfNx9p4bQrsD3EHGGLW0ef0bnWD96OqrYMI=;
        b=km/v/Ccyidy7uuXHZIIsvWIUm18qOyjFkYGqqv193o3tdv1alVTGF1nGCJfPMxTf+5
         uNvowY0/sXnz+XebmrxG/IyfskG94kFMTbWzjlMUM6N7ydyy276iIbffFCPwuaBKiBQX
         J+fAQ/a8YbbHeGdG+WyjI18AKnnl0pgxbLqkW88oz2NqNY9yqco2xy5rrFmDzXK0upcu
         TUEUxvxABb0uXlSRqnxfQIHr6ZK/3OwBoYxbda9OKJT/mZBVAS/ej6HXo1FGFYEhePcv
         +iarwlBC5smgunnB2olcJ05GXfMdgcq08M81NCgdWltQPfiwQMxzkAcDq0jXxUQoiMFW
         owHg==
X-Gm-Message-State: AB4q+uHpi+IZcQGMvDil9QzK6qAqYGtLJqaoDBZMJ60fDhE0g0KdI4Nq
	t5fXMFqFXPyk7t7uZ7BgYvHLDLf6OQtWfm86Z0nWEpc+D4Nt+lFffEGEzWXKY0EmDD35at3M9zx
	mPy4/5Q==
X-Gm-Gg: AZFdTZct1MPBzOiENZf5B4NyLKKuQ4SxLXU0fAOJ3b8Xpjb5XmvdpZFYCP3/JOv0vxt
	m3XZZt0FTX7ilEBT7sOPi6upC2Z78SodDiqwqqng24pyCossmmU/aT2aVV5FttDgqWMjFQ8LjCn
	BmhUSzx8jgDM017HpgptssgQA0Z9YS7ZMRS5IKnJx6pgk1UBH+Q3xzrTg9WTCCld1LwYBjCojUK
	iB+mRUNggiIfeMb0A6Ipl8+avPssBvUkTTCZQrm1G1M470EcPDvp7O0nfSIbTLkABWiWOdmsOz4
	QRYG+6BkSv4UxPI1Cfwxyg8wkgiN+K0RpBB98qG38H2zD5pdqxlaB1B/zuLoULwF7xfEEKvP+GQ
	hEbnhA+jq+VWMRgfY1lgBTL8woqmBgGheZINYfqUFlAqRUvUdGOXCh8+J0cLrZSzk4N8E/6tueZ
	ugKfDb9fWuemD3QTKV/58xEGv5frtrRLj1GvwwSlDzBx7O783M7HbOfp567w7QjgUU6RnNlWAv3
	CdV/Mq3F+v4j+LSYEqmNn+htkX6EQM59U9kOklTlkNKLyFPkJ27JV5dQUCfiFJs+fY+DosIwv6y
	EK6oeF8WMxwLQX1uP9TNSxR5Fh2gyiG42isK2kao
X-Received: by 2002:a05:6214:2626:b0:924:39e3:fa49 with SMTP id 6a1803df08f44-924532bb954mr32911346d6.7.1797515432178;
        Thu, 17 Dec 2026 05:50:32 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fc4dsm44279386d6.41.2026.12.17.05.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:50:31 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Jon Mason <jon.mason@arm.com>
Subject: Re: [PATCH 1/5] arm-bsp/rdn2,rdv2: allow flexible kernel selection
Date: Thu, 17 Dec 2026 08:50:25 -0500
Message-Id: <179751542712.2277184.17223720637305240740.b4-ty@b4>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216153744.7328-1-jon.mason@arm.com>
References: <20261216153744.7328-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 13:50:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7248


On Wed, 16 Dec 2026 10:37:40 -0500, Jon Mason wrote:
> Use ?= for PREFERRED_PROVIDER_virtual/kernel so RDN2 and RDV2 can
> override linux-yocto while retaining it as the default. This is
> consistent with how other machines in meta-arm and meta-arm-bsp
> select their kernel provider.
> 
> 

Applied, thanks!

[1/5] arm-bsp/rdn2,rdv2: allow flexible kernel selection
      commit: 12afa2c3cceeee48eb3b15e21466988b369f3888
[2/5] arm-bsp/rdn2: use latest TF-A sources with downstream patches
      commit: 06a7ce907fd229dfcafb0a9e49ecd30590d3ce84
[3/5] arm-bsp/rdn2: use latest SCP sources with downstream patches
      commit: 506a107a7054d1851bd7202c904694f55fe2feed
[4/5] arm-bsp/rdn2: use latest edk2 sources with downstream patches
      commit: 4fc779a3c9b7d96a696d3810c5ea878941c74b76
[5/5] arm-bsp/rdv2: share RDN2 firmware sources and patches
      commit: 8349e6bab32eb6728830577d189148ec9f46a3c0

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
