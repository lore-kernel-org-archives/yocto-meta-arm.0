Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18446.1797699688932106334
 for <meta-arm@lists.yoctoproject.org>;
 Sat, 19 Dec 2026 09:01:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xtZXyKz2;
 spf=pass (domain: gmail.com, ip: 74.125.224.51, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680b0717952so2934524d50.0
        for <meta-arm@lists.yoctoproject.org>; Sat, 19 Dec 2026 09:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797699688; cv=none;
        d=google.com; s=arc-20260327;
        b=ONkm3YMeinyJCMVCYfxSakNF4zAHcJvTkX4Nwik6CJ77p9+vnZdAaDFR0/1DgjfIBv
         ORfTtK+C3IZjzHsKlBQOFVEASUyQxyfYfir+wSvF9QVfcIa3OSoolAroq+bXx68FFXBY
         o76koRxoVOh4QRHT5QhNjXB6gsdc02K2q31de3nQmmKljjvWKfNmZsHa84tF5wjsEFHQ
         yUSJ9zoTR7E/tN4f8I40zhK08P7xJQfflzBqMKPqFG1xA1MswsLN3f+7EQg4PhCDdOTV
         4jrHFopsnCa4kB1DZSAXj7EZAfUn6r6qd5I2lqsCZzrnjq614qW5L+TIr1ro6TLe2BNr
         2+aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        fh=w6kkn5GRDx8pTQxVHsqlV3LLXzRjmR9U9/qFe0DCEv0=;
        b=EKnWfSLbTC8uoxmRZUGEfFOzORkIVx/fWgtCHNloibNJnWMVRTLfyJ4GgXKHOhMXgB
         VjJGBVfvIFL+DDWzhDHtyViUKHdMj+O9xeY++c7ZH+kJAY0Pqjj2+YLT8eS6mfcQQvhk
         b4EYAzpD+e8JEztiFcCMlLpLuIFG4PNMr/erFcl0IUxhB17fhBsWWGf4G3Rk1agTZGWP
         QRr2AvMXfQy6lbrk68zx+w7w6DiVZoqG/KD1mc6usui+wPcODKZzyBPPy5syEmVyKmVX
         lpaLMYZlA/3BFmA7ltZ6DAjE3jTcFG96XeKikfTReB5DGSNnv2x9KP12rF6i7/Us2mkp
         yPPg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797699688; x=1798304488; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        b=xtZXyKz2LT2ZvzPDNJnjQBWZQX552K4y3EkFRcpR8f6Op0fYKLD26S9SHTBg8cY8p1
         XzeqQFkHg838MG0OM5rGGKicBjG2XftNCL0J3Kc+BgiUbYxbsB/Eq/VU0wP1QsciTs1B
         YXyMmzPH9XlkcbO+0Jehnssz4078CPvoPTv122Bu5QVHQ2cECW/XS7hBEaJLtpnP1KUO
         K4jhXC9WRAK0NUzneX9HFnlA7VezRcRKijznCToETzeG3ZuuaJUhqpw1xaua47z3M6sZ
         jH1FhT4Qyj1JMS1R1S0vMgVjTRntJB/CMsCKQzvK3B5f4/sPl7SkOytasn2DIRBmqOhD
         3JWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699688; x=1798304488;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        b=fGiR3Xhsnl4WttJWWwubdppQ4H+JzK0uT0NMGfxYz57dsaZSgj+VkSz0m7u8aaiDX/
         tOrGcZFodpB2Nj8XngjYVZftp/w+8LwFiEpxD0mNQVHHFVdC/wMEVvnFyhVWJFdWhA6U
         9ffUIzL/6cpsjNEQ2AHrjBMjlyfwF0PEz+V6B8n8JGLiD1WDV+ADf3oPR+c7qqdBAaeM
         bjkHx7CPfj6qsyKmcXEgSi3Tg9sjq+NDQX265A7GS8CspgFY4g/81+Ib4IdPiJm8945b
         C66nZACykFZM45zF9MJ2MIv2daxOC9xW7rtpzPt9T80NBZEmw/7da3zakHdCUT/EScAt
         ZJVA==
X-Forwarded-Encrypted: i=1; AL+hErHrvVvtlwkPWU0UvqrtbOKziI4SUbjXfQspdq93lo+Yk9hgxIycfWKe/ooyzHcaDGxCtBWV4E2SZw==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uGchxznkunfBjpyEL4Oet2BBsYT8215HX6m4qw49q48nVniWJrn
	ehMZp0+Kn5+arLxuU7TyTINAw7/3d0krG8Zp257i2C0rEHGouvx4z6kiX5g0AFk5fMCkYFGz02P
	dXKnzj9WPA1Tlv2vBluX6Yotg0MCxC3Q=
X-Gm-Gg: AZFdTZd0iSN5TMF4whGFrI2ZSVs1cGZKgzrcAsGXwH4/9bsyyJbVSeuAV7pgPKGMaHw
	6W0hSNXhIPW0M7Q/mP8yO7ePQW3GE95uHFZxAB7vIqTRXKhN8JDbX1ZNd748DZK/WSML9Pqj94i
	EBF+JPV9b0M927cjLUfPjyHnZwKJR7cy/opDblmTSyPe9UPpjwhGXSOgCUK6t1DdzX+5Ljv6de2
	o/WoHqfQTPvQ0najpgOe6L0I7MocWkomSMncZ7Dn6zNlEozx4W6OsXBxrOg3AeMW4pYKfo1odq1
	aj54JkxQAkRgmvXZGtjPvo7CAo2W/5sQzgvGWCobOz+Cuy3+9tF9uziz5bBUkoSr1OYQzPXdCt2
	GI0XdUhxYCoWCQ8EMrBQgcfddRmmkBreuRtmv3Z6rBa1J0Ox1mOFjpaRYjtYBKh9iSSQEw6dmW9
	hOVFdZTk83n2ox3COnoR2Bh/Ir7KcNBDI7KViCoyfpNTksfuLrQch1MdapCQLiD9EzZB8cciucs
	sbiQGYDfePjopjnLAaYAaDrDWBR36YVBtV3M6U1wfaAEPw8hb+dflTTlCQROnUDhOguImYvt7CH
	oDL5FD43D9cQKpmLlK1F8uojorMDhDQb9hAzklW3bdWD52xKIQYWCjuLRPJ8b+vdsghDTNdJ61O
	tRg2la9Fz2sMw/L6AmeyoplWHVQFfX31AqWbPa2jSHxCL
X-Received: by 2002:a05:690e:4399:b0:680:47e1:3257 with SMTP id
 956f58d0204a3-681d9f577d8mr320666d50.143.1797699688108; Sat, 19 Dec 2026
 09:01:28 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska> <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
 <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com> <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
In-Reply-To: <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
From: Khem Raj <raj.khem@gmail.com>
Date: Sat, 19 Dec 2026 09:01:16 -0800
X-Gm-Features: Aa3M54pJ9uJ17lY1uPMtXw5vMM91ErRc1RybrrcrF8rvmPhD4uFGj2aoR7W80Vg
Message-ID: <CAMKF1spdqhw49rdTSfiDxZppR1i-PCnnnxQMZi+73weravRFGQ@mail.gmail.com>
Subject: Re: [meta-arm] [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes
 from meta-arm to oe-core
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: Jon Mason <jdmason@kudzu.us>, Mikko Rapeli <mikko.rapeli@linaro.org>, 
	Nylon Chen <nylon.chen@sifive.com>, 
	Patches and discussions about the oe-core layer <openembedded-core@lists.openembedded.org>, 
	Thomas Perrot <thomas.perrot@bootlin.com>, Ross Burton <ross.burton@arm.com>, 
	Jose Quaresma <quaresma.jose@gmail.com>, meta-arm@lists.yoctoproject.org, 
	peter.lin@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com, 
	michelangelo.desimone@sifive.com
Content-Type: multipart/alternative; boundary="0000000000005296190662ff9340"
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Sat, 19 Dec 2026 17:01:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7262

--0000000000005296190662ff9340
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Maybe we can also explore turning qemuriscv64 to use optee flow by default
as an alternative

On Fri, Dec 18, 2026, 7:19=E2=80=AFAM Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> On Fri, 2026-12-18 at 08:50 -0500, Jon Mason via meta-arm wrote:
> > On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-c=
ore
> > <mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
> > >
> > > Hi,
> > >
> > > On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via
> openembedded-core wrote:
> > > > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > > > Hi Mikko,
> > > > > Thanks for the detailed suggestions. I agree these are valuable,
> and I
> > > > > would like to keep them out of the current series so that v2 revi=
ew
> > > > > can stay focused on the restructuring Jose asked for.
> > > > > My proposal is to handle them as follow-up series after v2 lands:
> > > > >
> > > > > - Series A: porting the oeqa runtime wrapper for optee-test, plus=
 a
> > > > > selftest that builds the same configuration as qemuarm64-securebo=
ot
> > > > > and runs optee-test via oeqa on qemuarm64 (with other architectur=
es
> > > > > able to follow the same pattern).
> > > > >
> > > > > - Series B: the optee-ftpm recipe and its matching oeqa runtime
> test.
> > > > > Would this work for you? I would also appreciate the meta-arm
> > > > > maintainers' view on the maintenance burden of this build and tes=
t
> > > > > setup, as it will help shape Series A and B.
> > > >
> > > > Sure, these are ok for me. But I have gotten the impression that
> > > > recipes can only be added to oe-core if they are covered by active
> > > > build configurations with tests. I guess Richard decides on this.
> > > > Maybe this could also be codified in oe-core README.md.
> > > >
> > > > Options are to include OP-TEE in default build configs for qemu
> machines,
> > > > maybe not such a good idea, or to separate the config and tests int=
o
> a selftest,
> > > > though usually these are for bbclasses. Maybe this is an exception
> since the recipe
> > > > and its tests span from boot firmware to kernel and userspace and
> all of these need
> > > > to work together.
> > >
> > > Or another idea could be to provide qemuarm64-secureboot type machine
> configuration
> > > with OP-TEE in meta-yocto with tests to match the full stack.
> > >
> > > For genericarm64 machine in meta-yocto, we have already enabled OP-TE=
E
> and RPMB support in
> > > linux-yocto kernel config but the oe-core/meta-yocto builds and image=
s
> are missing
> > > optee-client and optee-test and the oeqa runtime tests to verify the
> stack. And major
> > > limitation is that genericarm64 does not build the boot firmware. Tha=
t
> is supposed to
> > > be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are
> very specific
> > > the exact version version of OP-TEE in firmware so it's hard to get
> tests passing
> > > on different versions of OP-TEE in firmware of various boards.
> >
> > Even worse, no one is actively running them as a part of CI because
> > they take anywhere from 30 mins to 2 hours, depending on the (virtual)
> > platform.
> >
> > Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
> > of meta-arm) is going to be painful because that will require
> > including meta-arm for Trusted Firmware A, and I think this would be a
> > deal breaker for RP (but I'll let him say that).  Really, anything Arm
> > is going to need tf-a.
>
> I'd be reluctant to have meta-yocto require meta-arm, that seems more
> of a clear sign some pieces should be in core.
>
> > Would the AB be free to do occasional runs of optee tests if it were
> added?
>
> 30 mins of tests is probably ok, we have other ptests which probably take
> longer?
>
> Cheers,
>
> Richard
>

--0000000000005296190662ff9340
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Maybe we can also explore turning qemuriscv64 to use opte=
e flow by default as an alternative=C2=A0</div><br><div class=3D"gmail_quot=
e gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec =
18, 2026, 7:19=E2=80=AFAM Richard Purdie &lt;<a href=3D"mailto:richard.purd=
ie@linuxfoundation.org">richard.purdie@linuxfoundation.org</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, 2026-12-1=
8 at 08:50 -0500, Jon Mason via meta-arm wrote:<br>
&gt; On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-=
core<br>
&gt; &lt;mikko.rapeli=3D<a href=3D"mailto:linaro.org@lists.openembedded.org=
" target=3D"_blank" rel=3D"noreferrer">linaro.org@lists.openembedded.org</a=
>&gt; wrote:<br>
&gt; &gt; <br>
&gt; &gt; Hi,<br>
&gt; &gt; <br>
&gt; &gt; On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openem=
bedded-core wrote:<br>
&gt; &gt; &gt; On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:<=
br>
&gt; &gt; &gt; &gt; Hi Mikko,<br>
&gt; &gt; &gt; &gt; Thanks for the detailed suggestions. I agree these are =
valuable, and I<br>
&gt; &gt; &gt; &gt; would like to keep them out of the current series so th=
at v2 review<br>
&gt; &gt; &gt; &gt; can stay focused on the restructuring Jose asked for.<b=
r>
&gt; &gt; &gt; &gt; My proposal is to handle them as follow-up series after=
 v2 lands:<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; - Series A: porting the oeqa runtime wrapper for optee-=
test, plus a<br>
&gt; &gt; &gt; &gt; selftest that builds the same configuration as qemuarm6=
4-secureboot<br>
&gt; &gt; &gt; &gt; and runs optee-test via oeqa on qemuarm64 (with other a=
rchitectures<br>
&gt; &gt; &gt; &gt; able to follow the same pattern).<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; - Series B: the optee-ftpm recipe and its matching oeqa=
 runtime test.<br>
&gt; &gt; &gt; &gt; Would this work for you? I would also appreciate the me=
ta-arm<br>
&gt; &gt; &gt; &gt; maintainers&#39; view on the maintenance burden of this=
 build and test<br>
&gt; &gt; &gt; &gt; setup, as it will help shape Series A and B.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Sure, these are ok for me. But I have gotten the impression =
that<br>
&gt; &gt; &gt; recipes can only be added to oe-core if they are covered by =
active<br>
&gt; &gt; &gt; build configurations with tests. I guess Richard decides on =
this.<br>
&gt; &gt; &gt; Maybe this could also be codified in oe-core README.md.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Options are to include OP-TEE in default build configs for q=
emu machines,<br>
&gt; &gt; &gt; maybe not such a good idea, or to separate the config and te=
sts into a selftest,<br>
&gt; &gt; &gt; though usually these are for bbclasses. Maybe this is an exc=
eption since the recipe<br>
&gt; &gt; &gt; and its tests span from boot firmware to kernel and userspac=
e and all of these need<br>
&gt; &gt; &gt; to work together.<br>
&gt; &gt; <br>
&gt; &gt; Or another idea could be to provide qemuarm64-secureboot type mac=
hine configuration<br>
&gt; &gt; with OP-TEE in meta-yocto with tests to match the full stack.<br>
&gt; &gt; <br>
&gt; &gt; For genericarm64 machine in meta-yocto, we have already enabled O=
P-TEE and RPMB support in<br>
&gt; &gt; linux-yocto kernel config but the oe-core/meta-yocto builds and i=
mages are missing<br>
&gt; &gt; optee-client and optee-test and the oeqa runtime tests to verify =
the stack. And major<br>
&gt; &gt; limitation is that genericarm64 does not build the boot firmware.=
 That is supposed to<br>
&gt; &gt; be on HW already, possibly with OP-TEE. And sadly OP-TEE tests ar=
e very specific<br>
&gt; &gt; the exact version version of OP-TEE in firmware so it&#39;s hard =
to get tests passing<br>
&gt; &gt; on different versions of OP-TEE in firmware of various boards.<br=
>
&gt; <br>
&gt; Even worse, no one is actively running them as a part of CI because<br=
>
&gt; they take anywhere from 30 mins to 2 hours, depending on the (virtual)=
<br>
&gt; platform.<br>
&gt; <br>
&gt; Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside=
<br>
&gt; of meta-arm) is going to be painful because that will require<br>
&gt; including meta-arm for Trusted Firmware A, and I think this would be a=
<br>
&gt; deal breaker for RP (but I&#39;ll let him say that).=C2=A0 Really, any=
thing Arm<br>
&gt; is going to need tf-a.<br>
<br>
I&#39;d be reluctant to have meta-yocto require meta-arm, that seems more<b=
r>
of a clear sign some pieces should be in core.<br>
<br>
&gt; Would the AB be free to do occasional runs of optee tests if it were a=
dded?<br>
<br>
30 mins of tests is probably ok, we have other ptests which probably take l=
onger?<br>
<br>
Cheers,<br>
<br>
Richard<br>
</blockquote></div>

--0000000000005296190662ff9340--
