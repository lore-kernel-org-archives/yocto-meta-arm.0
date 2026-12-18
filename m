Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12672.1797607172475204040
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 07:19:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=clAxa7qb;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1406809f8f.3
        for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 07:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797607171; x=1798211971; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uvdam2vBaNZKtG1dya0StGCaiGa/RFhg9Di3a2hRyAU=;
        b=clAxa7qbKUugwr03fCRp8DZXAc7d/lXHlsBDSPGECqTUG9oLZA+wv2WXBJewAfxPhj
         eLUwW4ffTxG8vC6yYa12RNukxDa6bkrlrCS+Zqz1VWeEo5ysvwpOQ3B0o7YMGmk5YgcO
         a1HKhYJJB5RxH4dg48gwSYDvr3DrpVh4T1dNw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607171; x=1798211971;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvdam2vBaNZKtG1dya0StGCaiGa/RFhg9Di3a2hRyAU=;
        b=XX7vIqn/0+NZRcx1vEOajxTlCZ9jx6KHNmsnqLxS13vGNSj6d7IBsU2BI03vyT4kT1
         RjUD0sJ0jAH87e2hS/bt2xqWZu5xezJQGOzF3tOU52asdXbzEUXRSOX1WhN0QmakVCXi
         +y86bP61mbA3TfruuvFEMttiV0WdtqkYAVF2Zh223tk4cz7LZp6PihgtwlPwT+eo5M7e
         Ghu847l9u7UqIzWfUAeMz2vCnuiG4js9l8srsi0rBLc/fWJUWKO9/+Z6It9vuUiVa/pE
         KCo5XYSe4HkV0HhdnhqNcMkVR0Iq94uTKU+zlODeHsMP8e2uNaYs/4tFjcJpGpNEk27Q
         +BPA==
X-Forwarded-Encrypted: i=1; AL+hErHfid4YUvGC4QAZqc6OogLNUWsbLoAjUF46gZ7SoSEEGKL/4WX5D4byGJehzPQ8s67TjqO0AQq+Cg==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uHGPyBPHVtq1KyqSq7fidLkulW73xmLdpEr8TibDdR45awHM4Q+
	vSgB3XlNfKiVNNhcA9/dy5aszN5Klhm6EoZ7DdTwQXKEPsQyfsIbUMLFXGqAXiLPvOs=
X-Gm-Gg: AZFdTZcyjjq05TIA5vmpcd3h/KHYPs1zvSxLAi4pAQUD/u+mA9b8tTH0eUBZ7hn9YN5
	5Cb+S4uEDbrjRzhoNWOYoYq6Nm/1/r0hWl9cVKjyn3noichmfpQnNzdC498d8LEiKN8vR4G7qMC
	WevTEQD0RFai/5MCfvFZOFTYvbYjpiDoA9aES7HFBHz+MhB8GxGldDlWBAUWzrO1fltPqQBVq+C
	RW+9sEXcca+4QuQql2x8TaHoFNC4/B3yxfesz53z3g3sdkxc9+iwT9n9JeYOT7hY1kQOWnw+31a
	XrUQ1S2UYDw8a4O8RFjCxIPOCBs232sfr/mutHuEBHqMmC96E9ZNrBLTkyax/JaTfrXMzesQDqV
	zwmWTcyUbSoR0XyY2f5zpWqDhWDgy1VG2VPW7BbD8y8V3PAspVRSr4toHxQE07v+8zXt5HU5LYY
	UiN3NC31mYsjqr0HNUnimYrn1PUv//v36z67SsQ8yD+5fnd6xtdpebEOggs99MvJFnvbFKdmYz2
	mUzlXN59aorvvQ7sx0H4xCF09EVC06W4fd6V7Y659P6ChMpDqkwBPoQtnb5c3GWmbs3yCYJwulc
	OwbKHILbxM0LyeHuZQGYorlznhWdSMgmth2YwbfF/f0rjJkW70OCjG7BT9XRZc+ZxELtcM+9Ovh
	IDjqUFpeBWZ9wmGEp7XGoTE8h4PqUNza7fGvknyQAXuQD9CLCkJ9/hzIedA==
X-Received: by 2002:a05:6000:268a:b0:4eb:9983:4d17 with SMTP id ffacd0b85a97d-4ec207d0adfmr9918456f8f.54.1797607170749;
        Fri, 18 Dec 2026 07:19:30 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:860a:5c40:8c36:cb4? ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm19028096f8f.13.2026.12.18.07.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:19:29 -0800 (PST)
Message-ID: <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
Subject: Re: [meta-arm] [OE-core] [RFC PATCH 0/4] Move generic OP-TEE
 recipes from meta-arm to oe-core
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: jdmason@kudzu.us, mikko.rapeli@linaro.org
Cc: Nylon Chen <nylon.chen@sifive.com>, 
	openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com, 
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com, 
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, michelangelo.desimone@sifive.com
Date: Fri, 18 Dec 2026 15:19:28 +0000
In-Reply-To: <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
	 <ayPS_8ssrqPQLAio@nuoska>
	 <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
	 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
	 <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 15:19:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7256

On Fri, 2026-12-18 at 08:50 -0500, Jon Mason via meta-arm wrote:
> On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-cor=
e
> <mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
> >=20
> > Hi,
> >=20
> > On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openembedded=
-core wrote:
> > > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > > Hi Mikko,
> > > > Thanks for the detailed suggestions. I agree these are valuable, an=
d I
> > > > would like to keep them out of the current series so that v2 review
> > > > can stay focused on the restructuring Jose asked for.
> > > > My proposal is to handle them as follow-up series after v2 lands:
> > > >=20
> > > > - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> > > > selftest that builds the same configuration as qemuarm64-secureboot
> > > > and runs optee-test via oeqa on qemuarm64 (with other architectures
> > > > able to follow the same pattern).
> > > >=20
> > > > - Series B: the optee-ftpm recipe and its matching oeqa runtime tes=
t.
> > > > Would this work for you? I would also appreciate the meta-arm
> > > > maintainers' view on the maintenance burden of this build and test
> > > > setup, as it will help shape Series A and B.
> > >=20
> > > Sure, these are ok for me. But I have gotten the impression that
> > > recipes can only be added to oe-core if they are covered by active
> > > build configurations with tests. I guess Richard decides on this.
> > > Maybe this could also be codified in oe-core README.md.
> > >=20
> > > Options are to include OP-TEE in default build configs for qemu machi=
nes,
> > > maybe not such a good idea, or to separate the config and tests into =
a selftest,
> > > though usually these are for bbclasses. Maybe this is an exception si=
nce the recipe
> > > and its tests span from boot firmware to kernel and userspace and all=
 of these need
> > > to work together.
> >=20
> > Or another idea could be to provide qemuarm64-secureboot type machine c=
onfiguration
> > with OP-TEE in meta-yocto with tests to match the full stack.
> >=20
> > For genericarm64 machine in meta-yocto, we have already enabled OP-TEE =
and RPMB support in
> > linux-yocto kernel config but the oe-core/meta-yocto builds and images =
are missing
> > optee-client and optee-test and the oeqa runtime tests to verify the st=
ack. And major
> > limitation is that genericarm64 does not build the boot firmware. That =
is supposed to
> > be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are very=
 specific
> > the exact version version of OP-TEE in firmware so it's hard to get tes=
ts passing
> > on different versions of OP-TEE in firmware of various boards.
>=20
> Even worse, no one is actively running them as a part of CI because
> they take anywhere from 30 mins to 2 hours, depending on the (virtual)
> platform.
>=20
> Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
> of meta-arm) is going to be painful because that will require
> including meta-arm for Trusted Firmware A, and I think this would be a
> deal breaker for RP (but I'll let him say that).=C2=A0 Really, anything A=
rm
> is going to need tf-a.

I'd be reluctant to have meta-yocto require meta-arm, that seems more
of a clear sign some pieces should be in core.

> Would the AB be free to do occasional runs of optee tests if it were adde=
d?

30 mins of tests is probably ok, we have other ptests which probably take l=
onger?

Cheers,

Richard
