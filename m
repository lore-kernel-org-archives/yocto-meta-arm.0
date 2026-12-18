Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10573.1797600688493909733
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 05:31:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=KICqRQZX;
 spf=pass (domain: kudzu.us, ip: 209.85.219.49, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921df7e7f36so22390276d6.3
        for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 05:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600687; cv=none;
        d=google.com; s=arc-20260327;
        b=PO35pSi9gA8BNo560aJRAfg2vOJ67CoddkqT3nfGIe/UFAw4alnKRGOex/MYpLLvlm
         snwH4MRMzkoqSUSCMZG8CKnDzbXCn8jnGCW7/MjhaljTeLHSKOBaOTVBWdUPKdObSSG/
         j6LPUq0Kcu9ypeAqv/HB/vF8FyZg/MNHTbB7c9VsPQqfw1ziwZSL8Mc5JFHUp4ZQjE6e
         JHpShdR9d0tCqmZs7hzoe85qZym7eWLB4fjsww5/SIy+KVRWmhY/YCe/e8mlzNvSnppB
         uDNEzgJlF+jYxgWWpdjU1VjroS4a6SfXMxCLIVXcNblaxR8Ao8v9zOx7AIiGCsX4seRX
         DJqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        fh=tJ6/PBrHIbLCIqpeTf0I4RCEuuTGRjQl86dH3GrMDOc=;
        b=kw1YD91mYiDMtPFA1KAFPsdBHS/KKZTBl3LBqr8H+KfeA0tAdDz18NTXRFCCn546C8
         5X5xF9YHVIsDKaX3auR5PqwTT3eXSpSVdYepF6g7v5c4ThOsQsy9ZzP5G1DP//jSdgWx
         fBmmsKiibV6iyO52e15t5FKNyRATE134ZqBq/2SA5IztoNobdFV/pHlizsAGcZhStEgi
         nTquTieUGBlc3UvABDwAh/U5L1hAopkd/8jLxrENDuCiIati6tXm9wByskZU/g+zH/CJ
         XX4i1+AhrnWzGCjtK6zbYhxzALBfteUnWCudbI49lWF+iKaS6sTciMO2xTpIOkU9NplJ
         8hjw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797600687; x=1798205487; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        b=KICqRQZXP0kE4vGMH3eZjzUGb+DclpwjN42VFpmIe7A9HXw+ISC8/1pEmKtmBo53l5
         qPt2o3bIOMjQf+RYtjdf2ODTnDKHZpdM6yxJQEMVqu3BTh8XiM/TCOZ7dojq3SELSvdE
         5IRuYeK6hCzv4ivMjPh+3TAiN+E2QoVhaiaaOrtP1/mge6PIRBYupAhWayMuslJiZ35M
         12eEF3Oh6rFEe4x8tjCCwY+Yu49u3Vuou9gCsko7y7W2LRCuJH2ZKCVIgEhfcmskKn9M
         nzG21n7zqhsZCMx2fIfgiSqj0QHBODgzjlmgwRStw6cFvemh0jaZaBp81BcIDtixFwZp
         FGhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600687; x=1798205487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        b=OHeSU9W77pykCoftUVIzqNB1QTvLKm1s10ZZofldoeUDOaVXwDlwk8ORzL/GB8IdP8
         f9O24PX+oZnj5KHX8eyD8AoGCgDJzTCg/R/5Ow9srtlW2mLQQfRR/gFP8DEMy0ETaLI0
         FoafKNo/IGFzgLTbCRIZFuA4yYg5niocXiayrhfYCmdezi4PVi/GL83f/InVg4Q6zQ+6
         84BP2Tt0W/2b2VSbPP7skzOQmBJ0qm0s/HyVFZbVnOMnrRmpMQBzdvSDQrXyqxwTFkcI
         PssuoFHCjOQ9rq+zjfY/Y9P8jbjHZek2KSJhR3NcwzAR+jLduat9gqu9FMRb85HzYxC0
         R/Dw==
X-Forwarded-Encrypted: i=1; AL+hErHTXNrDJuucN/p7fjvWOtLmZBGHf8/cWfoIyqQ/gV4zIke4kKGE5Vt/jd4/9U5NsMnEZgoOnsPP6g==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uGugJJM/Bj7y9zMg1+fo9b/Zado7M4ZmtAQv6w6O9huYPjqmztu
	feTkgN1qYK+CEjNVjrvH9cimpDXKXm0Prs/yCIbwS4YyorxATKPMbY8UnLLL6RMvVmv4TPBsNbo
	nDg17XkrgSSNMza3a800/fxDEU3NyatAHJ5xMC5hN
X-Gm-Gg: AZFdTZcYKg24VaSmoe6zc73dV62ZacmjEbGkYECN6vsY/SnvqpeeM4nNfcyrKWkJUXT
	uA4aJnGUI8QhS5qp9vBFn+NYVU/cD2AY9NvIU/GdxeTpxZ0Dq0I3gcM3nBIIyO6SP47A77/HWRA
	RQVNF3qtortmSVbPyO5OLmj8Ap0ox2yUujHumtj/j42BBKLEW3DOWBpB3t891kpbXcZ+pzBCagV
	T9UN2uT586FiM/iF5PWp+2YbmkYuJNRJXN6JLdR6jYx3pdQPNm3zfkOyVGxfrv61XpRgScU9rhZ
	adv4nNCRINod1+xQLQJQ+DXfulbrq9D0Yplx6PuXOgpsHDpOP5wDhcCbIWxDRek8+ofI0ZaIp61
	WDf2VUUequ5GleDH+GJrUVxmOF/z5ybtVakPxfREuHPjaIWDwDLtVbZCqyg==
X-Received: by 2002:a05:6214:468e:b0:924:543b:9c7a with SMTP id
 6a1803df08f44-924543b9c9cmr103446156d6.56.1797600687239; Fri, 18 Dec 2026
 05:31:27 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
In-Reply-To: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
From: Jon Mason <jdmason@kudzu.us>
Date: Fri, 18 Dec 2026 08:31:15 -0500
X-Gm-Features: Aa3M54q7N1xWdI6amt9xJizCT1XnDMJviaxssuDXk1bOXJdIk7tdldWawkeAswM
Message-ID: <CAPoiz9wLFbOrshZShaqvjrF=RON1ciFX+6c=89ao6NOVENc=zA@mail.gmail.com>
Subject: Re: [OE-core] [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI
 firmware support in oe-core
To: nylon.chen@sifive.com
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, ross.burton@arm.com, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 13:31:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7252

On Fri, Dec 18, 2026 at 2:29=E2=80=AFAM Nylon Chen via openembedded-core
<nylon.chen=3Dsifive.com@lists.openembedded.org> wrote:
>
> Hi Ross and Alex,
>
> Thanks, this is helpful. I agree that avoiding separate, overlapping
> EDK2 recipe implementations in oe-core and meta-arm is a worthwhile
> goal.
>
> My current preference is to generalize and rename oe-core's existing
> ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
> its firmware targets. To avoid disrupting existing users of ovmf,
> would it make sense for v1 to include a migration path that preserves
> existing OVMF use cases, with any compatibility mechanism clearly
> marked for later deprecation?
>
> I am also considering a separate edk2-basetools-native recipe tied to
> the same EDK2 revision. Since this is still a design choice, would you
> recommend including it in the first series or keeping it for a
> follow-up?

I'd like to have it in the initial series

>
> I do not yet have a firm proposal for edk2-platforms. Our QEMU tests
> for Arm virt and RISC-V virt used the main edk2 repository alone, so I
> would prefer to keep the initial series limited to these targets and
> avoid making edk2-platforms a mandatory dependency. If a concrete
> target requires it, we can address the platform revision and layer
> ownership in a follow-up series.

edk2-platforms is 100% necessary to be actually useful on real and
semi-real (FVP, and QEMU non-virt) hardware.  Take a look at
Platform/Qemu (https://github.com/tianocore/edk2-platforms/tree/master/Plat=
form/Qemu)
I think it is very necessary to be in the initial series.
Also, it is going to be a huge pain.  There are no tagged releases of
edk2-platforms.  So, it's really an educated guess of what it probably
is, then verifying it works on all the relevant platforms.  After
being set in the recipe, the individual platforms can set it to the
SHA they have verified works.

> Would this overall scope work for the first patch series, or would you
> prefer any of these split out?

My very humble request is to be able to wholly replace what we have in
meta-arm with whatever will be in oe-core.  Otherwise, we'll be broken
and have to implement some hacky half-measure until it all gets in.

I'm happy to help with this overall effort.  Whether that be
submitting what we have in meta-arm to oe-core and then you doing
follow-on patches to get it working for risc-v (and possibly x86), or
having you do it from scratch and having me test it to verify it works
on our CI.

Finally, in doing this work, are you volunteering to be maintainer of
edk2 in YP/OE?

Thanks,
Jon


> Best regards,
> Nylon
>
> Alexander Kanavin <alex.kanavin@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=887:51=E5=AF=AB=E9=81=
=93=EF=BC=9A
> >
> > On Thu, 17 Dec 2026 at 12:48, Ross Burton via meta-arm <ross.burton=3Da=
rm.com@lists.yoctoproject.org> wrote:
> >>
> >> Absolutely it should. It=E2=80=99s bothered me for a long time that oe=
-core has ovmf and meta-arm has edk2-firmware.  There=E2=80=99s a lot of du=
plication going on here.
> >>
> >> I think a new edk2 recipe that is flexible enough to be bbappended wit=
h the right machine-specific configuration is the way forwards: qemux86-64 =
in oe-core can build omvf and the shell, and meta-arm-bsp can append it to =
do the right configuration (and probably add more patches as needed).
> >>
> >> edk2-platforms would probably need to be part of core also as otherwis=
e there will be lots of copies, but I can see this being more complex: it d=
oesn=E2=80=99t make releases and different platforms may require different =
revisions or branches.
> >>
> >> This is party why the meta-arm recipe is so ugly in places, and why I=
=E2=80=99ve been holding off merging it into core=E2=80=A6
> >
> >
> > I was going to say something similar: the ovmf recipe in oe-core seems =
x86/qemu specific, and perhaps the right way forward is to generalize/renam=
e it to be shared across platforms?
> >
> > Alex
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253262): https://lists.openembedded.org/g/openembedde=
d-core/message/253262
> Mute This Topic: https://lists.openembedded.org/mt/122806821/3616920
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [jd=
mason@kudzu.us]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
