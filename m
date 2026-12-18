Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10700.1797601731005676508
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 05:48:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=HZziMfYI;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=HZziMfYI;
 spf=pass (domain: arm.com, ip: 52.101.70.18, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=slKLpifCkRW5ABkWOBodJhJQvh0zBBdmEuuoU6czaqnHOwXa8k8l9G0j/FVO4g96yJnB7wx3lwAUxWzEAskGpaYNAenRg3zPpnlMucnNvwO29aVjm2d7T+xJ3TsuiSjXGcfMbvFioKHBjf3WtfZ2DKx8KpmR1IyRWfWDqN/sytJgyJlcunsqzTQWfLEFXINZ5eCCl4sVgpQQl4UdKy+qOhjf6GGmmahdLzihXg9Wd0ReNYhcupr3RVWxUEHk2jKnqCTY653e9nIgQymhA+djPclYjoJwY/ekgTaXDBJB+HmMQlJElJyVMXJ+Idz+iByP7Lv0PSNmmw7qlTO6lpSHfg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+/wua+J6iMxQSUZP9X1IV55Ja4El3zOPAXwY77HjyA=;
 b=mA45WWDKalPntCsNDeisWnsi3ov+f5DToCjTKpUX7h6jAUSwLJwFxgVQb443ySfW3eGFOWq/T9a0IqhO0E14849yJ2lMce4CFGe29p8iB9vSwzT/ce1zpDE/AdYKoqvebhYG2IyOP3dFoE/GdNQLIzAljdioljrqgDqCyCpCKimzKbEnwFZVMbbLtc+qB5iCZFvWB4xeyDOgN2J+JX99xsjXr/CoRqyLg/FtZ7lnXzJn904G2L3lP5ugNJ+Bm0mYBnsTW5kuAr8vT+7W3AroLvohLwqWgqi9uk6zzoFnphDEEla84tcwvkyd9qGytemFo3MDJrOekhSMHZBoF1Q6xg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=sifive.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+/wua+J6iMxQSUZP9X1IV55Ja4El3zOPAXwY77HjyA=;
 b=HZziMfYIu6a4JHdllBzmtG869/A2b9er69NB2PJvIHMmG2u93SsgdMN8U8wzvFdNnLnLJ7R++PrbbVKARqtcJwSYHKmoZTQRqM4Qiy1K7nLfBdPPumWdAWqNQKoYxirqx/OOSwqTEgfWOofimeg4Bb4781X+thtAd7Oh9L+mCMw=
Received: from PAZP264CA0153.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::8)
 by DU0PR08MB9274.eurprd08.prod.outlook.com (2603:10a6:10:41a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 13:48:44 +0000
Received: from MI3PEPF0000847E.eurprd02.prod.outlook.com
 (2603:10a6:102:1f9:cafe::49) by PAZP264CA0153.outlook.office365.com
 (2603:10a6:102:1f9::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 13:48:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000847E.mail.protection.outlook.com (10.167.240.165) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 13:48:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d/JYR3HOetFv+CzFPrqjpFwSEnLqSkqcmga2DxS6RO9XUVgLTZLreQuoPUpzi9fShjZcRSGqLHq/StDMbbBYQlEciNjCMY2a3mLpSyNIlSTwEq2YC5XCiYiBC4WZnYB72bfYo7tB4UbXfG7Cm9AHRfjlswRlCp/MMzQ864C1N1bKGDIISo7Y4SM9KJ+F9zJCV/6SjJu4zCSIP7q/7Kujx+vkw4a4EDKFeWwy7nX4lBTf6IdYRKnYwnwaNZijIQTj7i88Z5d3HjWLCTz9MObiIMxDaBKuDNTxIv6LT/+2+GzDQOZlaBi6arRWYWwiAOHl8GQIuDEpJD96EglTDtbsyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+/wua+J6iMxQSUZP9X1IV55Ja4El3zOPAXwY77HjyA=;
 b=O9XZ8pUnU9g/rpkJ5aNxnJBi/Q0bJmACQAEeakcoW7fYuN8MN2LoW6GgukNem0lwfo2C7JRM8+dY82WhJ9RzhtQ7OUkrjbrNf+ycMrWyyaqhcelixkSOplWh262UZw2NLTCqwpOM2csACnc7my8CZ6LOFbPLoPDM76k/4/+snqKmiNf56+TF8o8j0j65gS97QikpZ/zIsCxH/brB3bWMM7C5FmkmVMgsBWOl77PG0J+OkazSkS7MGGjv9Mq+M52c9MA+WTrbD0yiD8FWqknXa4jZOY+H1WASS/m7i8YaTEhKJW9+UGhO6O0ZAicMV+AYgMtuF9hJ9vEq5IuiB/rNvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+/wua+J6iMxQSUZP9X1IV55Ja4El3zOPAXwY77HjyA=;
 b=HZziMfYIu6a4JHdllBzmtG869/A2b9er69NB2PJvIHMmG2u93SsgdMN8U8wzvFdNnLnLJ7R++PrbbVKARqtcJwSYHKmoZTQRqM4Qiy1K7nLfBdPPumWdAWqNQKoYxirqx/OOSwqTEgfWOofimeg4Bb4781X+thtAd7Oh9L+mCMw=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by AS8PR08MB10346.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:48:04 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:48:04 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Mikko Rapeli <mikko.rapeli@linaro.org>
CC: Nylon Chen <nylon.chen@sifive.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, "thomas.perrot@bootlin.com"
	<thomas.perrot@bootlin.com>, "raj.khem@gmail.com" <raj.khem@gmail.com>,
	"quaresma.jose@gmail.com" <quaresma.jose@gmail.com>,
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>,
	"peter.lin@sifive.com" <peter.lin@sifive.com>, "zong.li@sifive.com"
	<zong.li@sifive.com>, "greentime.hu@sifive.com" <greentime.hu@sifive.com>,
	"michelangelo.desimone@sifive.com" <michelangelo.desimone@sifive.com>
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
Thread-Topic: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
Thread-Index: AQHdjgzG3IK+SoDmJEisgwSGJy/JBbdhJT6AgADrKYCAAGjCVoAAV3+A
Date: Fri, 18 Dec 2026 13:48:04 +0000
Message-ID: <635DEECF-7ED3-41F7-A452-9A458F68CEC0@arm.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska>
 <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
In-Reply-To: <ayTwFRw-eMmllIkv@nuoska>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|AS8PR08MB10346:EE_|MI3PEPF0000847E:EE_|DU0PR08MB9274:EE_
client-request-id: 9b2fbbe1-3246-4c3f-8038-f09f7a288ad5
request-id: 37488944-feef-4e24-7725-08df5d0d8a11
X-MS-Office365-Filtering-Correlation-Id: 4e5ee436-b26f-4918-7a07-08df5d0da1be
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|11063799006|56012099006|4143699003|6133799003|38070700021|22082099003|18002099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 55aNi7eKg8pFbRs2T8PFkj8AbzZp1LdrwVY85jQNXylBFb47I4aYx6Hog7AULpWIWCQiGkatIJgMAgB/H/lbV46ZsFvLGMASTARZeNNgK49NQKWnxKorXPWr6Wb0+xkbWBiYbNh5632VYSee4wg++GAazz6qhBk4OOVlWKveSQf5sG2/rPvRFcBFlTRomUvGx/4Da4K2CTwrM9++zV3q9Y/3mhR/FQv235ovnJtZCMPBD83t+sqQdOi2N+aY1uSxHUMIoyJXFhUOkUKP4cTee/ylCuRhnecLJCe2RSgml/pWTi/2WDregtsyYUUn0lzRFh0AhB1T2yMi3KzprQ1EdL7QnHym05/cclqy6xix5JxodOaMaRHiGKP/7xFG7CJRXRP8IFJh9uCdtEgUMDTu453+RRE9bKpUVKUGF6xiFrF6beXYGB+hg2RbakKDvRaHVQTHU/d6eOKaOhoBKsowYM7vXo+RInC47aposzBZThdCdGH9XgevwARAQ/P9Oraz+cOvYo9aISN5zz4qCGztHmUgj89QaGuzFtFfmFX4ro9pyj7XndDxr+CBigVRQamc2rodbbDzz491oa3O+jSDqdOZvxtZrmJlJfwqrd6MCgUrxTRfOlULBnWskhuhhDeWJ+4hFhOKSrQs+IdZme2CUlLTP0onPWj0zTvNMGcyOI94qBEedk9giegK0cMYIYmqbxaaG4baFzmr0uR6DnYukh4YlKAl/haDomsH+LovdWc=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(11063799006)(56012099006)(4143699003)(6133799003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <5910CAAD1A759A41A6FC85AC39A260F6@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IlsiMb6P43kCZDVkKReUQBHD2xf8z1rJdEopEl/UkJf53ELda29pk232ba280UWNUEYMT4VCM0zJwrnZg2jYanC1m5rzfca/WWHJSBqwTo9tRN4zMeH8ho+NX2X6mo6/BIcxB7ZtMyaGQMFjRxFiSKV7r7YoaWzOZTo5bg/HAfPPfHh8Q6jC5naLmf6AOvVWkGYyuAsg1xRjQaUBqB4d9c4stnDmaZAABzAa3We42QYRqvSoTOXShSssHPEtmDRcgU1oet+MaoHd2H1eH+Pe8IJyq9o+uyQhBrs3ww/f+9tJr82kNNOnki+ix8+82+TrvjandKGF89/EH9DT9Inzlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB10346
Return-Path: ross.burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000847E.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 37488944-feef-4e24-7725-08df5d0d8a11
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|35042699022|376014|1800799024|14060799003|82310400026|7416014|18002099003|22082099003|261021121427099003|261026121527099003|10067099003|261022075727099003|261102123227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: pAh7tYot7w8mUpxDcTAy0cTtw5FF6wm8DwLJcmd3/bpDieKLRJIt22r3ClzbFStLXEAuiyXtKNPuosf0gNSFDS9NIj8T8tJVBP+AlfwSKTuNwYjkuHkM5H5BQe72WQQH9hwgjfT7cmfJ8UtCPmO5MPHnX7Nqm7TUK+08qhxAvZz3MAgxbRoPVcyQe58lfVzcyQtXyJzTT2d3u+Fi58FaU/56hYfnO5kcDCpzy0L7AZDv/dtVCqFdf9Wd5m8vbkOiAEtJLQvu3SXsjPRqFqQdKZhn0w8M5Tneau1HPjG8iD/IrglvKeNgSKixQ8q6kDhyi1b2DBPt5wcdNu1hi/sqbo9jSGYFLdH7WUg15Tz5mYyNfZR3ZXeyEsXzTC4VW+Gs8PpsqtHx99L0RN0w122xU3sEgAhB+kRyML+DwGjb1+OYeZ7z6/0X3DZ5id5xcYgNzcscyIiNdGS/dOTn4u0PElE3WWUs1Jr8CJeYCDuanBCLQzI8N2ZIYxhUOu25sMuoDqNVZQeHaG811IfeydA/Uyx0s+BGEbzHn4TRwogzJbmIuCpUeRxX+kCHlQMoKPTHA449UhWIVnZfsDoFrAlwnuwgcN2yvVMo9PFWnYxx9BYol9daWFS5wiPe8BF8qQkPMLlFlmXUF5S/alZtZ9uSaEHhErgzkyJxd4m8IApiRWnBGXD7E80VJC5fL5C00Ot/LyLfQ8kRPIGMknpK/b/icQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(35042699022)(376014)(1800799024)(14060799003)(82310400026)(7416014)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(10067099003)(261022075727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DVerpmJ1AWEE+SiX/JUR+o9jTl/LM4cSneJFjUQjB5n+vTCJG9oz8lsk8Rcd75UGgpKr28I2tpQDsQ5+uvMUgSuSjyA1mZf8LMxQylsjp7SdV0Tf5wSkKsMutvh5gSSdo9L6xo6zfDpYSiRzJRoHJvKHIxlT3hPHqKEG4MjU5vIxCtDxH10FSU32TCFbO2UcOryvDJCgT7pW6+IBKF2O4CpjyVlhmHDGKn1huKb4QYvVazsiyKtlFUNe6MBIiMLssuuIFL7hGLZdRYGrXa3XoIl1udGwc8Ln4PJqjI+um1Rr0uJ8BHwREaAxa1X/ARSlHck1WJU6j84K65Pzl+qAdwTQC2wAyA2ZK1hHHSXTsj5YyuskqNhaquZuDl3b3nEK89FI2GWKAT/fgPKx9ru6+Ds/lcjwoh+LEwF4sFtQZNPjPidkzoxa+snHVXgVCsvE
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:48:43.7696
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e5ee436-b26f-4918-7a07-08df5d0da1be
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000847E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9274
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 13:48:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7254

T24gMTggRGVjIDIwMjYsIGF0IDA4OjM0LCBNaWtrbyBSYXBlbGkgPG1pa2tvLnJhcGVsaUBsaW5h
cm8ub3JnPiB3cm90ZToNCj4gT3IgYW5vdGhlciBpZGVhIGNvdWxkIGJlIHRvIHByb3ZpZGUgcWVt
dWFybTY0LXNlY3VyZWJvb3QgdHlwZSBtYWNoaW5lIGNvbmZpZ3VyYXRpb24NCj4gd2l0aCBPUC1U
RUUgaW4gbWV0YS15b2N0byB3aXRoIHRlc3RzIHRvIG1hdGNoIHRoZSBmdWxsIHN0YWNrLg0KDQpB
dCB3aGljaCBwb2ludCB3ZeKAmWQgYWxzbyBuZWVkIHRvIGFkZCB0cnVzdGVkLWZpcm13YXJlLWEg
dG8gb2UtY29yZeKApg0KDQpDb25zaWRlcmluZyBob3cgdGlnaHRseSB0aWVkIE9QLVRFRSBpcyB0
byBmaXJtd2FyZSBhbmQgaGFyZHdhcmUgKHJlYWwgb3IgdmlydHVhbCksIEkgdGhpbmsgaXQgbWln
aHQgYmUgYmVzdCBpZiB3ZSBoYXZlIHRydWx5IGdlbmVyaWMgcmVjaXBlcyBpbiBjb3JlIHRoYXQg
YXJlIHRoZW4gZXhlcmNpc2VkIGluIG90aGVyIEJTUHMuIA0KDQpUaGUgQUIgZG9lcyBidWlsZHMg
b2YgbWV0YS1hcm0gZm9yIHNic2EtcmVmIGFuZCBmdnAtYmFzZSwgYW5kIHdlIGhhdmUgYmFzaWMg
ZW5hYmxpbmcgZm9yIE9QLVRFRSBpbiBzYnNhLXJlZiAoYWxiZWl0LCB1bnRlc3RlZCBpbiBvdXIg
Q0kgYXMgZmFyIGFzIEkgY2FuIHRlbGwpLiANCg0KUm9zcw==
