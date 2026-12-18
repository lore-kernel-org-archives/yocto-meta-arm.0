Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8255.1797590835620522083
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 02:47:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rPL6WkzN;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94958650b09so161110185a.1
        for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 02:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797590835; cv=none;
        d=google.com; s=arc-20260327;
        b=inI3mWvXS6WH++rcdlwx5PoPUrnA9s7BSeqlixlYAXArKk+JSIzAFy1bSDDkCxWYEk
         H35TyW7Mxlk44/XFJgpR/FnpVUy9nA9NGrl8CxmC9j7TPjfPzyD6R1fqpPwNJ9tBPwk6
         wcKIBfTpCeqwBhP6sWabEHg0JSyYkRPFYF+sdPvTQ/HCDjU6biIeYi2qL9RFrpPeOkX5
         /v9nT7zK/NqAO2fZ9/0AZ+wSW2YfuVBQ1iinCYLn4BYmQMIMpJf8t8urqYk4GM+uR5IK
         ma2uTXZgGNhe2hEGacIVj5P+QX0MXL6EbqjqHC4VtONgVV8a9NTmeTEpvJhaiBbvBDol
         Qp4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        fh=IAv5iwKjB/J5jbRICiXovMAiJ25lAG937d+9iEvdP3k=;
        b=MxvdWPY7gUKyWCXvat/HqhoZp8DDxxJ8t68ccQj9Wo8OFmDk32ghddt7EGN6D1OKLx
         EZU2mM9KbGOxRa8RWzgMUTbofjRa4HPk/R+CR46l204iRnxiGKLM3G7oupvWRsZAWxed
         MqUTxBc2Jx/7nJ2WBLMeJwz+c9hbyG0XWyeEPeDeWXDQ67DKn8AEscwGZo+O4Z5uUmxD
         27ZPuLgjbBEmozWw7Gc2P8KXd4GKL7iYaJ7RU/8McF2qt5MFIlCj3kZcJA2Y6RqhQo0/
         SOnC8zppWU/W/52tswIH4HJePq00MHD0QIfd6LCYzMYB0oMPkW34Fx2axBz0BkvSBwNF
         Zn5A==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590835; x=1798195635; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        b=rPL6WkzN3byj9UznGflpyKboXpIFm08ccblf3YBkaNFeUrmyL3GKjcEOus9sswZbEy
         tkGRfjAUyp9DX1a27MPfWwvfUlpXtK1zNz+gaj+pFxhf4NCWKNdvBOx9uS04Td7LVbq9
         abz7m+Y6dNXSS+adWZM5hxXAsDNaJwVa12nPmSihyT2mTOfrpcumt0gAXAqIjWLupN/A
         egSvbiUcPxRN/tshJBP+dN3iS32Sz5d9as3Tf4pDkNOo77oXu4KHmOXzXpFP/MISUkdo
         Z6rUgbgxWNCLMeeIy2XX5vLxnQkdTcWNOtP895qW630dSb7BAPswv5hamuVA106qkD83
         yYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590835; x=1798195635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        b=S0okh6VCOORAOEeu46Pe95dRiadZfHb73Fx1211LOYtZR9WTmO1subz6W+DD2F8d6F
         IX+sQcNI+X4qTzCYvwLPaXxmhhvIvBynsg5FBaPlghiqGvOFks/PYuqdwzjHd6fdsUQX
         lkQ+ENhc/SniKRTyjcmIHZ/gOw2z3ne67spFAOLtv2H4d2KMwX3WvgQR5C4FCXbMZCy9
         CmPTwGTEjug82Ha0aiVcSwdXm1JzhhLGy2rJy28IsOJ4Al8Ocm0yVxPY3m7dLj05h6dU
         anhTubbIrZSHmmiMILYS4TMTf4hHCnhCcPN703WtKk70Yn1vbHk5Iajxnbz4Hgj0XKso
         GpJA==
X-Forwarded-Encrypted: i=1; AL+hErGbH1Z9VRloCYwWzqK8eufRbEzfBBBxremgFKTSqRBzeRJAnH2uo+wXuIEVorMwfek9KqHyyjm9VQ==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uFonbUp/C4rDvQdApjQY5utdzFwF9lMq2cQKBPIvKuzuuJ3SuwM
	9xLkX7Q90Upp2JsrY5TYlFBpjRnc2htNf0DkXWHfMrQfIchb/axC41fTpOkZehAOWPhgQ75oMj9
	XCMq7x36AWRM7p2oQhTuVHdTCB2loUX8=
X-Gm-Gg: AZFdTZe9j4WRICdbJ+iqklYh1Mus/BMp24ApTXRC3uhpkhS6kFhz/3GpWnu4mXklmU6
	N1gq5s5k/ehl85UbCTYurtxJkSql2QqG6j8QOb9C7rpxhCRZuM2eZbByXd+MTJf7yE/j2QKuWaV
	mKHzt6SUa/ggp0Yci4nE1UoMjJKI2MLK63PIDVYLG3VSftFyJpS5Fp2qXVomI6BLLwhYjp3hFwm
	DyJml99zRmQ3zWh+P6mNjzJh9OYrdYBzR+h60Hex9IKT+FnzwiKIKSdSHQG66lUNKq3po6uJ4gx
	0eTKXWfOyMwzQNebwGX1jTLepglhEib4kk2EftU0dqPlew3EZNAtJYEvdCwGUHdD5VKneQ3jcwR
	PIfFfWxvWcrawhyWKJVXwPlV+HII/BEd+HI6ynm4cAsoARIIOYfHYXyUyvSxArzjVMUouTJ6ZFd
	JF+/WNPEJSr1QJHL9s
X-Received: by 2002:a05:620a:2a12:b0:949:7502:697 with SMTP id
 af79cd13be357-9504eb6129bmr341762085a.63.1797590834672; Fri, 18 Dec 2026
 02:47:14 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
In-Reply-To: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 18 Dec 2026 11:47:03 +0100
X-Gm-Features: Aa3M54rCHqITFlIxIQC6xkOxaXBWE4K6x4BhuLTORnmHChy1IY_ZhBp4B3nNfW0
Message-ID: <CANNYZj-_XNLNJabEcR1mFy-_Ezv+kXptX7uAqLaKUm=MDigSfw@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
To: Nylon Chen <nylon.chen@sifive.com>
Cc: ross.burton@arm.com, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: multipart/alternative; boundary="00000000000026f6f80662e63b17"
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 10:47:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7251

--00000000000026f6f80662e63b17
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 04:38, Nylon Chen <nylon.chen@sifive.com> wrote:

> My current preference is to generalize and rename oe-core's existing
> ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
> its firmware targets. To avoid disrupting existing users of ovmf,
> would it make sense for v1 to include a migration path that preserves
> existing OVMF use cases, with any compatibility mechanism clearly
> marked for later deprecation?
>

Preserving existing features, use cases and tests should absolutely be a
goal, but adding a deprecation time window and backwards compatibility code
paths maybe should not. I would rather have clear, sensible, helpful error
messages, and a well written entry in the yocto migration guide.

I am also considering a separate edk2-basetools-native recipe tied to
> the same EDK2 revision. Since this is still a design choice, would you
> recommend including it in the first series or keeping it for a
> follow-up?
>

If possible, I would prefer to have one recipe per upstream codebase to be
honest, with a native BBCLASSEXTEND for native binaries. Splitting the same
codebase in several recipes is adding complexity and maintenance overhead.
We only do it when building the full set of sources is too heavy, and most
users need only a small subset which can be compiled quickly (e.g. clang
project is split that way, and mesa, parts of which depend on clang), or to
break up circular build dependencies.

I do not yet have a firm proposal for edk2-platforms. Our QEMU tests
> for Arm virt and RISC-V virt used the main edk2 repository alone, so I
> would prefer to keep the initial series limited to these targets and
> avoid making edk2-platforms a mandatory dependency. If a concrete
> target requires it, we can address the platform revision and layer
> ownership in a follow-up series.
>
> Would this overall scope work for the first patch series, or would you
> prefer any of these split out?
>

What you should also think about right now, is how all this is going to be
tested, so it doesn't regress. Yocto has only one runtime testing
environment: qemu virtual machine. So ideally you should be extending or
adjusting existing tests, for existing ovmf tests you can grep (for ovmf)
and study test cases in meta/lib/oeqa/selftest/cases/:

meta/lib/oeqa/selftest/cases/efibootpartition.py
meta/lib/oeqa/selftest/cases/uki.py
meta/lib/oeqa/selftest/cases/wic.py

Also qemu itself is a big project, and no one here knows it fully. There
might be useful features in it that should be enabled.

Alex

--00000000000026f6f80662e63b17
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 18 Dec 2026 at 04:38, Nylon Chen =
&lt;<a href=3D"mailto:nylon.chen@sifive.com">nylon.chen@sifive.com</a>&gt; =
wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">
My current preference is to generalize and rename oe-core&#39;s existing<br=
>
ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of<br>
its firmware targets. To avoid disrupting existing users of ovmf,<br>
would it make sense for v1 to include a migration path that preserves<br>
existing OVMF use cases, with any compatibility mechanism clearly<br>
marked for later deprecation?<br></blockquote><div><br></div><div>Preservin=
g existing features, use cases and tests should absolutely be a goal, but a=
dding a deprecation time window and backwards compatibility code paths mayb=
e should not. I would rather have clear, sensible, helpful error messages, =
and a well written entry in the yocto migration guide.=C2=A0</div><div><br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">
I am also considering a separate edk2-basetools-native recipe tied to<br>
the same EDK2 revision. Since this is still a design choice, would you<br>
recommend including it in the first series or keeping it for a<br>
follow-up?<br></blockquote><div><br></div><div>If possible, I would prefer =
to have one recipe per upstream codebase to be honest, with a native BBCLAS=
SEXTEND for native binaries. Splitting the same codebase in several recipes=
 is adding complexity and maintenance overhead. We only do it when building=
 the full set of sources is too heavy, and most users need only a small sub=
set which can be compiled quickly (e.g. clang project is split that way, an=
d mesa, parts of which depend on clang), or to break up circular build depe=
ndencies.</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">
I do not yet have a firm proposal for edk2-platforms. Our QEMU tests<br>
for Arm virt and RISC-V virt used the main edk2 repository alone, so I<br>
would prefer to keep the initial series limited to these targets and<br>
avoid making edk2-platforms a mandatory dependency. If a concrete<br>
target requires it, we can address the platform revision and layer<br>
ownership in a follow-up series.<br>
<br>
Would this overall scope work for the first patch series, or would you<br>
prefer any of these split out?<br></blockquote><div><br></div>What you shou=
ld also think about right now, is how all this is going to be tested, so it=
 doesn&#39;t regress. Yocto has only one runtime testing environment: qemu =
virtual machine. So ideally you should be extending or adjusting existing t=
ests, for existing ovmf tests you can grep (for ovmf) and study test cases =
in meta/lib/oeqa/selftest/cases/:</div><div class=3D"gmail_quote gmail_quot=
e_container"><br></div><div class=3D"gmail_quote gmail_quote_container">met=
a/lib/oeqa/selftest/cases/efibootpartition.py<br>meta/lib/oeqa/selftest/cas=
es/uki.py<br>meta/lib/oeqa/selftest/cases/wic.py<br><br></div><div class=3D=
"gmail_quote gmail_quote_container">Also qemu itself is a big project, and =
no one here knows it fully. There might be useful features in it that shoul=
d be enabled.</div><div class=3D"gmail_quote gmail_quote_container"><br></d=
iv><div class=3D"gmail_quote gmail_quote_container">Alex</div></div>

--00000000000026f6f80662e63b17--
