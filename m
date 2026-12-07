Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20031.1796660014960766171
 for <meta-arm@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 08:13:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=vX4dLT1V;
 spf=pass (domain: kudzu.us, ip: 209.85.219.45, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d97dcfddso34393456d6.2
        for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1796660014; x=1797264814; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6SsyizcICy6p+OtzM1u64FR256mKF58gU8EDlxHC9E=;
        b=vX4dLT1VeshOWYOye2DkbUriykYQy0LwHph8K8UzcmmdFVXp14nQPSjWw4QY3kVSPU
         2s7b2Heow0OLP2qgxGYp1Lq/o7yQuiLj2n9GIvkhAG898DucilYCqlG968BWf0qc+AoJ
         Jq6Qqh6JqsRwDUVdLZ2dA0b2SB0iaWvkrdti/t5OeJuPoifTS/EoMlOdOPUUg447fAIo
         1poaFAFWDcg39COwp93Ee2vgTl9sAusVTpvdgyPzJBGZurSbKiqGDY4O4WROSjgwtjDu
         9yic+PmH9IKo2bjJNtVWbiTEaVDSpUEBLUSjesaZCZ4/dxQOH+mhYTn1g5kUNOxzpj/6
         NI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660014; x=1797264814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6SsyizcICy6p+OtzM1u64FR256mKF58gU8EDlxHC9E=;
        b=DODC00N5eQNdKGiOj/JSXf8Jp/rLff/YU3gieAG8STBVWe9qu5MlBBZv/2Pux5770e
         nEfT56+9EyJNhYpERWvCQgfDD1h87qCNHGL4htNmP0syYEzzcZIfewAUpRb8O1fnC4ve
         ZK3ohj2B4P8+l45K6EB2tRS6upQMKUQx5EcW4zIO7XodlJbIVXqIrEnfjemZx2DYM4hC
         j9n4J4g9pToP+7ueqNVKbv9gBirTIG6pr4xiuljbx8op6apqp4TIoUZ1IGxc5Ia1FIxS
         CFUuK7dVFiQ4BQZLmj7EZoSwETTTh841cS3i1GGovGH68xxR/CkZ1VckAu4SOLs4AZ3F
         c52Q==
X-Gm-Message-State: AB4q+uG8FKkik3jEzcSUBQ+pOsF0UP0vtumLueYZMtsY4bmvOadNmjlD
	gAWBVQe1PWZuNQXyvAoqQHK0ZTNW2ZtBwt4SEfeEgeEcxDX+GxxJa2s93sDN/FRjqfKuUDv5mSG
	YqBXYDA==
X-Gm-Gg: AZFdTZdL+/1kTCRS/GEVoiyGVsry9O70HWYPUg6LnoqEDI2NeyC5G1GO9WDe2VUt3FG
	ri7ed1mvFtWWIYXXXUBLYJrMYvVI5ma7+9fXVlHqaKbXbslGSJldyaVw0AGCu0f1wa3fJMAK3wC
	+HZDyBUlTQ49T46DsyNAAHzvvod3GrjolUIelIHwvvVsLbI0dGLg7ISRbkOP7MpOt7OXDpeocyE
	G+vGDiSYtnQ7d/JP8JlXenLtE/l26le37z3YOXyf20ptD2VzJI1tJqIv6Y1juEAKbYw9it8YjJ1
	RtUHMTDDOsvKqDurQhGpCwbEADZ+CTFbMr+w9iS0wCF7tDzzJvmUieECoe12xLFQQLxRQDvtuMr
	IIio4xUc4qKboE7jejAbFcxzttRz68sshfuTs0BNnZfnZF9OpQrIk6J3KDGBkHAE+SWZXIqaht/
	RPuYkFcGLLQ1kAeT06xH0zkYAMkqfbOAr0LKIbFV8+8w4WaOLcr8INZDv5s3wn/yKh4YfEHSvqw
	G6xkA9Yhj6BFQuj3xEWfbi4aPAnlwKKDC1eQi1fFZ/D4/BvbWKxp1kvvQnUq4n84+9/+RJrKnC/
	1+H3pAsJgX85YvjlcUg=
X-Received: by 2002:a05:6214:2f0c:b0:921:3f1a:ee86 with SMTP id 6a1803df08f44-921e2461299mr141781236d6.25.1796660013873;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Return-Path: <jdmason@kudzu.us>
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e0596e02sm93159446d6.30.2026.12.07.08.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org,
	Oscar Belshaw <Oscar.Belshaw@arm.com>
Subject: Re: [PATCH 0/2] arm-bsp/corstone1000: support larger secure boot variables
Date: Mon,  7 Dec 2026 11:13:26 -0500
Message-Id: <179666000780.660434.7774203094745464662.b4-ty@arm.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201100057.136741-1-Oscar.Belshaw@arm.com>
References: <20261201100057.136741-1-Oscar.Belshaw@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Mon, 07 Dec 2026 16:13:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7236


On Tue, 01 Dec 2026 10:00:55 +0000, Oscar Belshaw wrote:
> This series enables Corstone1000 to handle the larger authenticated db/dbx
> updates exercised by the BBSR tests in ACS 3.1.2. The stored signature
> database is 6776 bytes, exceeding the existing 3500-byte protected storage
> limit.
> 
> The first patch keeps the OP-TEE components aligned on the existing 4.10
> baseline. The second increases the MM communication buffer to 16 KiB
> consistently across U-Boot, libts and the SMM gateway, and raises the
> stored variable and TF-M protected storage limits to 8 KiB.
> 
> [...]

Applied, thanks!

[1/2] arm-bsp/corstone1000: keep OP-TEE components on 4.10
      commit: a1a8605b8ccf39f88532f2256bd1704b55ec0db5
[2/2] arm-bsp/corstone1000: support larger secure boot variables
      commit: 89d606beca149b80b7dc7b4c0cb5fab66ce329b9

Best regards,
-- 
Jon Mason <jon.mason@arm.com>
