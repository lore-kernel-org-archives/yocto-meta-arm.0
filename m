Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18849.1797508277948125147
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 03:51:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=epRJmQIt;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9243d1d479dso4841656d6.2
        for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 03:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508277; cv=none;
        d=google.com; s=arc-20260327;
        b=ijDBFV2ewgHv2v7KVgN1IF6S/1mGyvQOp0hu/aOT68GB6xJw/3qyVHpfahunzmbFSE
         v85VIzWLqLMfGwkhBS8aRKvnqmjmzL+59LyFiEnudo9M+2RGLM+cllGm4L5QfSHa/XOk
         Oqoxv/NYrnkgaZjf8Ul4hJQ2I/DWhhGscJtNaE8eu4+0spKpmfKBnmki6sOCwk4M86F+
         rRnQU7AA1jBDmMOlQS1en4aqoslQswxRq1EgtqoMuOf2nc10yCIJV8yI8T54FcD1Edet
         aquER8wxA8xPkCaKa9mC+759diJIO2F08ETbbdiViix20u+yl6hmpENO6+sgz6tVCRcK
         RNYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        fh=8qAVaC9bDXy3ruoyzLkYMjdaQt9q/xcYaOG1HaHCG5g=;
        b=YeGSk1dgGCBajfFVXt04rp5roUSKlHl0y33niYBDUZg7rmSN0IL0Qda45T6qNb52aR
         xmCQSKgmg9UkaXL8b55xjLnvMUcghHzw+38niQkxIhdynRlRm+/1FbFm5xofkrwZ4h8y
         qUBottWxum5ZjLJckvR9964VrdY341qA3tzfrjsOKOh8Ft4NC5Rlge5Un1x0rD8lYuT9
         l9q8esZ8AyFo+p7QnqXn4Dh9X7e2kbVICZf10/CiDsp1BnrzkCCITyjtVCExhnLZnBS4
         RIJklXnPyUfxUUt+/2nE/ZmBKvkki6Rb4bWxmivoVW9uo7zsrV16rTixocJVGgM852UR
         qFAA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508277; x=1798113077; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        b=epRJmQItWFtH/o9uyKgVcrK7EuikEMyWxjJMQbEGZwjQDIWqVoZm66fr4CArfaFDa3
         wXJKwlBCkCeGnwfkO78s1RuE//qiTqRY/pwdZzXTJmpu+k7LAZ4PJ738fS4xuuBCLZxS
         9x4d7Kv56K+6Mi5zPmmpc/KIAhT527lFvcmUUa0VfXiQP4Z2dD4nOQrpfn/V6vpgaynJ
         te4hnOm4O03/o5wAD01o/5UONdiaCosZUFwREFwQA5i4SvD7xOR3kXjGLION9qf6/2it
         unwI8R+lzo4kv74dIzIjxBddWgKD9Z1ypBzyLBUJiuCxzV7MB5V3zE28Ru7txgttcIZR
         Dudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508277; x=1798113077;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        b=cdVh9226CAnSQ8aMM1+enVuZLLL1bpw7NRnCecXX6LsxYYbWDol6Jt5BatcViwzreD
         TspGXUXQQZqzYk57dGI9EuYMj/lOW9fqMDUcRTO22eDhJpKkeVi5HXCZhf1RMuFYJcXa
         5PGtSOSu/4ER7oXeSOBUAY6enEaJJYgoHHDVp5X/gvZwEQKMnJvz0c3KdU8yQtKuJ0C7
         4SRPjXH4ZhEcjS+UmRDrI0jHls7PsCB2lc3WGM+yCUA/U/UQF8S2BxdKKWoCDEyqzOvv
         T9oBhmlfEqMIPKIMTvnQ6RSjXp2lpjosMdViZWCM+yfxj/yqQ0KSogeQPGtPzhRrZfEq
         gBdQ==
X-Forwarded-Encrypted: i=1; AL+hErEPJIKBMooqL02mKo1H9KHGZU3fDo8a/5udw4cOyoiRmraiDuqxLmhoXVHaD0KODck9SHvoH2X3LA==@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uF9Pafy4CSe4+zWIpD2upLwhNpz4PR7qGmun2BGHekLIFZ3w7sG
	DIrcnHK0mm6dudvQcAImqrD0jTb4OmafbWNYPV7jBhz/G56Wry4PqGS+OmOPrs433dKBMCc4/xs
	3nFr2TvLOEQsMZcZniIAWC92i370eLvo=
X-Gm-Gg: AZFdTZfrQEiH5bK2BlzjRr5nIfMPY5Df57cxAMpSu0k/l3y5yoAkFZMMT4ZJ2RTvI3c
	aeEpgWb4dgxdjU90LxngguNH8VowdJiLdy1oZNrHUuWipYAlp3sJyJQmSw3Mq+DqB0rIwLkWsdQ
	vidbKgLd6GQ09J+FhQcqYfXURvZRKDHlsYhvwGva4RUa2xajt0toPwMqJb+zgUdtcekIFZqUzMm
	9/NnL+JCxO1Cn6Eer9sZ0i9Jb+c/pIw1oXRsSrjpF0K8A8x1MS9yvgM4iLCTKGb4y9KH6Mdm+hl
	TbIyy3kOE3rovs4VcL5rJEwq0LWCpWR9OR2fxAx+tCmx+VeWTuXW7nbOAEW3pfTDVO/svDtx6At
	OFfMVqtqct6iTlbebxkQIBIQlDqJfp3VQcOAbDL8vMHTMkFIJZqkGg419uiGE5FObHxUS0vW+gl
	3a7r4B5BBtt1k/VJR4I9X9D3HkQqh+iy+RFceGlA==
X-Received: by 2002:a05:6214:4a82:b0:923:e15b:d0 with SMTP id
 6a1803df08f44-924532d1482mr26563126d6.7.1797508276895; Thu, 17 Dec 2026
 03:51:16 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
In-Reply-To: <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 17 Dec 2026 12:51:05 +0100
X-Gm-Features: Aa3M54ol1SIt55T-vUxQt0D9H2LcO-EGrNhX6_QDUUlkq_ax12iIV4SMHxAfuz8
Message-ID: <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
To: ross.burton@arm.com
Cc: Nylon Chen <nylon.chen@sifive.com>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: multipart/alternative; boundary="00000000000053462f0662d3029f"
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 11:51:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7247

--00000000000053462f0662d3029f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 12:48, Ross Burton via meta-arm <ross.burton=3D
arm.com@lists.yoctoproject.org> wrote:

> Absolutely it should. It=E2=80=99s bothered me for a long time that oe-co=
re has
> ovmf and meta-arm has edk2-firmware.  There=E2=80=99s a lot of duplicatio=
n going on
> here.
>
> I think a new edk2 recipe that is flexible enough to be bbappended with
> the right machine-specific configuration is the way forwards: qemux86-64 =
in
> oe-core can build omvf and the shell, and meta-arm-bsp can append it to d=
o
> the right configuration (and probably add more patches as needed).
>
> edk2-platforms would probably need to be part of core also as otherwise
> there will be lots of copies, but I can see this being more complex: it
> doesn=E2=80=99t make releases and different platforms may require differe=
nt
> revisions or branches.
>
> This is party why the meta-arm recipe is so ugly in places, and why I=E2=
=80=99ve
> been holding off merging it into core=E2=80=A6
>

I was going to say something similar: the ovmf recipe in oe-core seems
x86/qemu specific, and perhaps the right way forward is to
generalize/rename it to be shared across platforms?

Alex

--00000000000053462f0662d3029f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Thu, 17 Dec 2026 at 12:48, Ross Burton=
 via meta-arm &lt;ross.burton=3D<a href=3D"mailto:arm.com@lists.yoctoprojec=
t.org">arm.com@lists.yoctoproject.org</a>&gt; wrote:</div><div class=3D"gma=
il_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">Absolutely it should. It=E2=80=99s bothered me for a long time that =
oe-core has ovmf and meta-arm has edk2-firmware.=C2=A0 There=E2=80=99s a lo=
t of duplication going on here.<br>
<br>
I think a new edk2 recipe that is flexible enough to be bbappended with the=
 right machine-specific configuration is the way forwards: qemux86-64 in oe=
-core can build omvf and the shell, and meta-arm-bsp can append it to do th=
e right configuration (and probably add more patches as needed).<br>
<br>
edk2-platforms would probably need to be part of core also as otherwise the=
re will be lots of copies, but I can see this being more complex: it doesn=
=E2=80=99t make releases and different platforms may require different revi=
sions or branches.<br>
<br>
This is party why the meta-arm recipe is so ugly in places, and why I=E2=80=
=99ve been holding off merging it into core=E2=80=A6<br></blockquote><div><=
br></div><div>I was going to say something similar: the ovmf recipe in oe-c=
ore seems x86/qemu specific, and perhaps the right way forward is to genera=
lize/rename it to be shared across platforms?</div><div><br></div><div>Alex=
</div></div></div>

--00000000000053462f0662d3029f--
