Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10983.1797601862789196672
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 05:51:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=pATfA7DJ;
 spf=pass (domain: kudzu.us, ip: 209.85.219.44, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923f5ac8741so19481556d6.0
        for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 05:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601862; cv=none;
        d=google.com; s=arc-20260327;
        b=CpykYIWfnuYKyYSwNRUonzeazSpemZKOzkCJYrb9iomVwEOoenYIZShqDtRogL0g7X
         uE2Q8Z3s9JrVwo/8Yv9ZKw/V35MkFbPAxNLEBdF5iRORdtwV62AojwlznYyGuq6bfrsf
         yJDG8K7E+38d5b9vWVw0G8DCaodK1TfcXUfQ4Ps9mKfuTCs06q9usHIp7rYHdZvuu96e
         4uaoT6rCDYVuJmEXJNSzUGYg3uXMhYpam3lfrWSTAjchA7eAYR4/bj1OXuj1YLiOm96/
         IFBFrzEW1JgAppvTst9QZvNU4TvpM+eAsYoSl1ifOKWcd8/U2uM3ovKoTakYgVAje3z9
         ipVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        fh=wadt7pCQ3wHNzS+YheKRyxWP00VXlIXFFyjQyOQqqJc=;
        b=qAlRf4Wr7jv6CV5Do0+vX1+Qn9qL8K8Wm46fXfEO5e7hZsBQtwikTftxH/zNd5vIyl
         Sc3mIVdNIscYw2dlIUKipvNVUj9fWYtIeN2k+ebA0Te3DdHNBh3yVR+4/6JybCkRfEbN
         miRp9QP0EnLsfgNqm3qsiYqnMeuqADbi7R3SSXIdGZDwwsKFo4auPA/cbonPPiSfHevT
         X/wFExNQnBS7EILoo1yNO3+eGk+GARyMqANdQ6uKvrglqY9mAMJh/DS3PZKiY0IxXB+j
         A3lCC/9ZIm3FKIcODScYNscr2EfZBHewoFtXBTl6R9vdjr5eZhn5sHkijfMU9GeFW3jO
         k5Sw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797601862; x=1798206662; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        b=pATfA7DJbse4ymASQlmP4Cyvb3OxF4XN+L9L2sJoi1APJlQd05A1rl66M+9rWg931v
         GcG78KNZEqc+G6oeYlneTQakVapbWZ+Xtdp9Tj5m/cmbCV/ATZMj8hYyT0ZFfLEYsZPE
         jAbkCuYiVn2rGjpgA1fV6Mo8f+COCpUZNA9BnAPi9bdLW7NWvSMWPAufcDiMWVrOsFkH
         L4s+YM+kOlVXMHQJwUFBTFyNYhSA/Hw3197GDXYrnKOgrhn+uIL1hlexNfzAUm4AKvsa
         ZzlmFOdixmyeEkryGomUhISj5D+g0Fvq9Red8pE0/dOrc16vvoZXk33vTzcwjpdIGIhe
         CTDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601862; x=1798206662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        b=Oul+hIHq4WccgF3nfEvWZjOzX8b2DKy4mpRLoGj5ljmmtZmwXssg+t3/4RPn1p19tW
         F6p9w0trk8c0PdtqeEwdP9uB+sWv9zO5g3TjTflvB4Ot/eGImN/a0zZ1540ozT642pHs
         E6pNNRXzzNujX4b+Hjpt6i0ipy97t591FfiQnRLkhQW8Joi30L8CyDlPxC669BNUhMh1
         nxxr6d9qWwlK6UCg+f0dcsY6UAFCX4VGro8M5aMU+nYXsXnDl4Ij9MY4Y2HpkQ5OyNTk
         T+DRBeckDHEFtg8+T53mc/kJwl+FaocicdZZ9slsd8H9i0Ec/NDLU40o0YrWizJjZUUY
         aIHw==
X-Forwarded-Encrypted: i=1; AL+hErElvfZIrDlKXuCtpWDfSZj9If7ruvwrLh+bRLnD9Looa42nImlBpdXvAxkAXuaGWuCatjJLM3eZzA==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uG0F32CP/Xk1u0U8/b+pGJR8eI35tIT3QXs+3jKeY8K+vhVlWit
	nqwcFWQSWo8bajFEEpIWRot4B2OsrYarKBgI6bxQ/yL/nF90nNlHKZ1F2dI5+TmDgoSBnWPs91W
	hqIMihuSgX/m15oS3Q+fuZQtknQEhXRn8hoxOw9bx
X-Gm-Gg: AZFdTZfqdS/RuPGkNMsrer6xv7X/xc8A+bJL319LMdCAmQ3SYblOlinQaA9fwnXmLqR
	ph2HSIgFyj6yNoi3ccLb/Qg24wMl7zjhJ933sF23WUdQkWMq3htyHgNO9lI39eE1IAQsce+4VFV
	lQ4WdHDHdcHkuNGKAQqVsPTgW67S763RLuTelqqLJPy4bl8SO+8nt7vGANvg7e8+Umc68QY5ktW
	N2RtgfW4QihSNF9xRQCtF8Bk6l3fG2McGLinneewU9JMppo0XFotoDhR5s8/cWn6N9w4G6NemH1
	jhModESQHr4+FlfBcZYh9mgLpBzm+2l8YfSkEyV8Aq/PC16t5J3wxbPdVpCIz5Izxtt9TJPdyK1
	cVM2oBGCQe9mqMwW40k0r0/BiCxP1KY2slFuhRUFZN18I/VQBaMnCwnoK5g==
X-Received: by 2002:a05:6214:2624:b0:924:3f3e:65e3 with SMTP id
 6a1803df08f44-924535e5d97mr100582876d6.46.1797601861730; Fri, 18 Dec 2026
 05:51:01 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska> <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
In-Reply-To: <ayTwFRw-eMmllIkv@nuoska>
From: Jon Mason <jdmason@kudzu.us>
Date: Fri, 18 Dec 2026 08:50:49 -0500
X-Gm-Features: Aa3M54pGe-51rjEHGV_94FDAHfUr36-BNeBoiovhtjc2kU5m-sGxwrzizwDJvBQ
Message-ID: <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
To: mikko.rapeli@linaro.org
Cc: Nylon Chen <nylon.chen@sifive.com>, openembedded-core@lists.openembedded.org, 
	thomas.perrot@bootlin.com, ross.burton@arm.com, raj.khem@gmail.com, 
	quaresma.jose@gmail.com, meta-arm@lists.yoctoproject.org, 
	peter.lin@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com, 
	michelangelo.desimone@sifive.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 13:51:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7255

On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-core
<mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openembedded-c=
ore wrote:
> > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > Hi Mikko,
> > > Thanks for the detailed suggestions. I agree these are valuable, and =
I
> > > would like to keep them out of the current series so that v2 review
> > > can stay focused on the restructuring Jose asked for.
> > > My proposal is to handle them as follow-up series after v2 lands:
> > >
> > > - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> > > selftest that builds the same configuration as qemuarm64-secureboot
> > > and runs optee-test via oeqa on qemuarm64 (with other architectures
> > > able to follow the same pattern).
> > >
> > > - Series B: the optee-ftpm recipe and its matching oeqa runtime test.
> > > Would this work for you? I would also appreciate the meta-arm
> > > maintainers' view on the maintenance burden of this build and test
> > > setup, as it will help shape Series A and B.
> >
> > Sure, these are ok for me. But I have gotten the impression that
> > recipes can only be added to oe-core if they are covered by active
> > build configurations with tests. I guess Richard decides on this.
> > Maybe this could also be codified in oe-core README.md.
> >
> > Options are to include OP-TEE in default build configs for qemu machine=
s,
> > maybe not such a good idea, or to separate the config and tests into a =
selftest,
> > though usually these are for bbclasses. Maybe this is an exception sinc=
e the recipe
> > and its tests span from boot firmware to kernel and userspace and all o=
f these need
> > to work together.
>
> Or another idea could be to provide qemuarm64-secureboot type machine con=
figuration
> with OP-TEE in meta-yocto with tests to match the full stack.
>
> For genericarm64 machine in meta-yocto, we have already enabled OP-TEE an=
d RPMB support in
> linux-yocto kernel config but the oe-core/meta-yocto builds and images ar=
e missing
> optee-client and optee-test and the oeqa runtime tests to verify the stac=
k. And major
> limitation is that genericarm64 does not build the boot firmware. That is=
 supposed to
> be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are very s=
pecific
> the exact version version of OP-TEE in firmware so it's hard to get tests=
 passing
> on different versions of OP-TEE in firmware of various boards.

Even worse, no one is actively running them as a part of CI because
they take anywhere from 30 mins to 2 hours, depending on the (virtual)
platform.

Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
of meta-arm) is going to be painful because that will require
including meta-arm for Trusted Firmware A, and I think this would be a
deal breaker for RP (but I'll let him say that).  Really, anything Arm
is going to need tf-a.

Would the AB be free to do occasional runs of optee tests if it were added?

Thanks,
Jon

> There are issues, but I have nothing against including OP-TEE in oe-core.
>
> Cheers,
>
> -Mikko
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253267): https://lists.openembedded.org/g/openembedde=
d-core/message/253267
> Mute This Topic: https://lists.openembedded.org/mt/122806017/3616920
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [jd=
mason@kudzu.us]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
