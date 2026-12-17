Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.37])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19039.1797508103952452669
 for <meta-arm@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 03:48:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=WEbryw8Y;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=WEbryw8Y;
 spf=pass (domain: arm.com, ip: 52.101.69.37, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=nvNLRDjGMF/y3U/QWu1gimthcltKb8a5EypSva+4qtp2p3zsqiDSj8ZgWVlIItW0Ql1EMKiIMZv7/RyNuzeNQqQxsl+KTjt4meJkEKDlPYyGledJdjJ+Z2/BiFXGRp9tPg7zvlv6m36AIpvh4msSH8HGn1ryo+9wVA+ACo47dz16RExOti/j59E3OO6nz77cf2qDjhOoAVXVoaYURzzD67PqGzSc/63mkAvf8dWIzozDFOOhpfvmb+qdKpv9TR3IqfP+e0iWu+6W1SuJyV85nnxcEwIW88/AW9V+Q0+g4AzMw2aKFtJrqYLCyHPT9ro5vXG4ld8+FKYAfGb7nynPcw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oXyH42rxkSvn4e9pCOHSkfAq9P4rNoFuI2DCd0pVRaU=;
 b=Ksb/wX2guaGBqx5894Ih1yJX44b7nghaw2xhbsgGWZuNJt0ZzpggGeGSeA6jWHO62BVCtzw5en83r+J4oyZ73Ipowdn8P0D6qEOQ+2eL5KsVSmSkP8HRHnPZl+VvH/CS6Du0HBkN/10gRK1fYMHON233KQU/dqi+Jfc/V58Ba6QEf1mJeLMkLHYMqyqJY4O548agzlPFOa9XXWvIb2tofRlKWutyqRQLuvOL8bOIANaJwHxhBH1TaLNzlor9jACUpww2i8/1k90vU49PyWDRMbDvl8OTU3qwcurph6a/U20jerONtqcdDoiVLAlsMHGFvZUENq3envVUyDkB9KShCA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=sifive.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oXyH42rxkSvn4e9pCOHSkfAq9P4rNoFuI2DCd0pVRaU=;
 b=WEbryw8YGRcYfZAorkFf1OJglBbHapxPJ6meI9Eh1n01CY14gbRpMBLevtkslhjJ/G4juZ9AK+5b2S0xMJ1blOJc58ygomQ5FQxBl31qm8v6nGDF09MQ258FsAvTm7BZBhD7VysttPr6hYIQrC42E3dC0Hay+HRB0yr6Wg/w0rw=
Received: from PA7P264CA0183.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:376::15)
 by AM7PR08MB5335.eurprd08.prod.outlook.com (2603:10a6:20b:101::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 11:48:19 +0000
Received: from MI3PEPF0000848E.eurprd03.prod.outlook.com
 (2603:10a6:102:376:cafe::9a) by PA7P264CA0183.outlook.office365.com
 (2603:10a6:102:376::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:48:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848E.mail.protection.outlook.com (10.167.240.149) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 11:48:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G/PO0A7Oz4dbhs2ejdQfIuohzbcp+pzYOPtDV2cEc2/SxPmcdaGzAG2OJlq3E73rgX/ToWd7df2EZvWTvfuZp7D5qgalgyoqBVIb91TLZA4BrDHXdKf65rr+hsnvv5p8/nBTv7T/CryBtsGHuvYEkV4Rzq+9QGZxykCPQLTa6aXKMnmO+2ZdpzZSIzkr5057VDb9maz45Wa3y9W45sWv6WkLsDJ1VSEp6zB4jHNm8l/s88QhmMHSoBOKuU0ONlpu6TC6qPLm6MSpxePb4USBo51P5vACftoqHMP09q+fmH1bGMno6w9jqtUik8qkgWV7hwNm8641m2mpoE0RHAKmDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oXyH42rxkSvn4e9pCOHSkfAq9P4rNoFuI2DCd0pVRaU=;
 b=PmxquL/WU/uslGlh1mbyes1SuYVBh4aXOoLKerxqcBHXqmTk1EtvQSO6D2pacYJBQ3LFL52R4oYCDim21MCFL1skav/yjIWUe/NwSNdfGTk8tuVqkhvMDqlTR4xOTaPU53/d3/a4P/TQ8u7bqzBEH3aWSV3gso5O58kX0T9QgPFoIEZG0teWOs7oZcgqWkanTtj3u/zBzMDJ7AcM+3cg3i+f1HI6FeunMP3GhvMX7TJEv6RqzdUhSpdMjImQsu793oF5CXjNDcRI9ecf3OUmO3fQWEG+kGXwewEvd1tXeuXfvAH2dkrNb9i+wVVCCvrZCOgfCyg3MY9MBzv8R1ZOlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oXyH42rxkSvn4e9pCOHSkfAq9P4rNoFuI2DCd0pVRaU=;
 b=WEbryw8YGRcYfZAorkFf1OJglBbHapxPJ6meI9Eh1n01CY14gbRpMBLevtkslhjJ/G4juZ9AK+5b2S0xMJ1blOJc58ygomQ5FQxBl31qm8v6nGDF09MQ258FsAvTm7BZBhD7VysttPr6hYIQrC42E3dC0Hay+HRB0yr6Wg/w0rw=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV2PR08MB11393.eurprd08.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 11:47:40 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:47:39 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Nylon Chen <nylon.chen@sifive.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>,
	Greentime Hu <greentime.hu@sifive.com>, "meta-arm@lists.yoctoproject.org"
	<meta-arm@lists.yoctoproject.org>, Michelangelo De Simone
	<michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>,
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Subject: Re: [RFC] edk2-firmware: generic EDK2 UEFI firmware support in
 oe-core
Thread-Topic: [RFC] edk2-firmware: generic EDK2 UEFI firmware support in
 oe-core
Thread-Index: AQHdjg5YCPws6tHsyku4ojWILck1AbdhHKyA
Date: Thu, 17 Dec 2026 11:47:39 +0000
Message-ID: <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
In-Reply-To: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV2PR08MB11393:EE_|MI3PEPF0000848E:EE_|AM7PR08MB5335:EE_
client-request-id: c1161a81-3c48-4177-bbba-9d259bc68e40
request-id: 2aea6375-3236-4779-1716-08df5c338d75
X-MS-Office365-Filtering-Correlation-Id: b85b718e-54f8-4d92-37ca-08df5c33a4b0
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|38070700021|261026121527099003|261102123227099003|261021121427099003|261022075727099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: M0uFL0O65LF9irQbVcIosGID58sT2noVOoGlQ9VyiR9H77w83moCkeD/XolO+26qONX+lzZ/fRTjec9ZVVZNdXu+3s6J376MzrFMnWl53DbgAo9VGZR0awFBmNkDyKjvIM57+VMazKw613pU/C249ITMuqegjESWxdPLodU5PVFt8bP7DyOl+irej44t8ZZNlGst0c/XH08TcONZL6ZfTsotn0/cz0ihvC+QF4PPcdD7Urnk1Kcu9JEBet/9GXRqLi62qPp/BNkbwCoSbebx8ts6VX9wY+tc0asUjZwMSkhndP4FHro+WmQR0z/0n1szBuo4tA54smfeeVy3PAaLda9i0v1kFhVDumF9U3AnYIMZfULMBzYkR5alZ2oukNJsNuRuUIwxdxHi4Sr7NwL/vZBEog2oCUFrP4DND01fGp7sHaamIFyybw/bwCmAgmP7sA1rlWjPgsdh3f9x5NoWvwmnBQa34rZqXTGOGpdYjWL0/g9nHMPM0gKG13f+J083jZEjxssrrfju9AlLS3YAzoLZIGr7DvJl824ebAPP1qVTluEDhX3T0EiTgYUQDZlCHmiS5ZH7Qp1l5DTD5CHbMerKEiP6405tGZxwLAjAHwwfpdQguTO+FDDe3qtzq2UOhGp0XiMqjmYUipMg4DH45i01kHmyHhRLxYrbKjWe0KCdWC5Kdf308WWp/7yHyaCAQxJbwI443NmGGwIv8MAqJz3ZMIJzqEo1WM7X8QK7YvE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(38070700021)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <4D937CD751B0084B9436EAD4BA7752F0@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: AQ1oFtMeQ1axactQxk8FnbStCGsCOUUkyCdx9dXy3HKMttPrCFjvrHVFtnTVnMnVWrYR9m06xHj3pjir1uPSxqFWFLfxRfBfDiAaA4ZAk/dLHP38IzlBeHLTcefrlC2WczmPY6AeDz1J/1v62fEYUygxH5FOcOopzwz7LlSXiltf0D2N5GuNLZpZ8sMfZQHjx2mH6aL6ilSrG+R9vV398ZewPga0PxLSBuBBpkZq7DIT0zQbGPEd6yy9fRri6XzQD8EOEiN4flZQpJ1UgjUnC9zXYe7TqyuGuNNug88y+u9vVC1k0LxYV9UvqK7ezVX7fvD15DvoCyQ7bF0waCVZ+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB11393
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 2aea6375-3236-4779-1716-08df5c338d75
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|14060799003|23010399003|35042699022|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: I0WHPcxE70IZlhAx/AWJ7kWf8/ne5XAXzgSIOjDn6NIebDcW9Ftxcd/QZ5ZMuqynMcvl50g4rc9+v5mmiKLoF2SsMSW37bcQUz1nP3z+2ZzQam1ewvcbtSi0e3t46aMyhYLHMhMWsXqDUupFpNHz0VznmeI/23Xjbkmxk9pxgXNpjqqjOpBfzirv7iuQXTqOTLHjDodXeHuREm/Qsrd/JoXEWobuw6tJNPLoK3rgRQZ8jhVHOFUf+Ct4V0ugTMW3pTVxeNdmyKg6n31PCmnJAEkv5n3EA1fdgwbKB7A0D+VpvhYQu5Rq8/oicp9PPVG0bbVSLM08m6r/oo9U7liZD3Axwj0TqSzhpOVg6Z8M/fvbEQqihgLqKd3/4Egw9R1RNdHDBZU7udt+ZODknCcLsZZ8O+VzF/A94fpIkP3eEJ3ktdT/Femn4hc/R0FkUvmDKkXKXaYrgvsr5e30C5h1mZ7vV3fsw5rGw6lLxvnkYg2VTUUNP7IKw5KItYlpy4L9zc8/i50oeajNK2DNXobcnpcL3dJJn0FS1FojQKR3em46fkbPpL34CS3uorpXddDorZNkWQYRcA7mrxEiCXu2mm7n5JrGr0wfl1srQim61dDDOwUfiGqzphEWHBBZ/J/mk0F/P4jB0O1oXva1I4S6bjsAf3AJ6QbiP7aaKhZ66oI1b4yKpKeQFbExS5KwyVy8BQkB5oDws0rmLmMvpy+QtA==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(14060799003)(23010399003)(35042699022)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GK8OiQMB58g6vl8rRhNgd23gU8Bl3Hga7TzD/EosZCOhHS2uxei9y+wYZbFq0mOseZoq3YOpTgvoz7uicTfHMq8vZnorsSAoqbIxteKGug2sRwoi2E7fB+xB48I0n3at5e8AYubs9pfIsfTK+bm6XEknLQrgwvJpJjO8OzlKyp+W9oV2uip5c3Ce2Cc3h/M5Ez50nK5Efct49OcB0haZNFNcu16txzZRKCqzzp8qVmtTGE+Pt+0w/xvvDJ/fKm+B7SLd2OLWyEYL9p/sm6f6tUxSGH9AyjrAFHkcgRRRX472nTp3NYP1h6BWKvZlSVIv8Pfa1F3GpxyAM47xD2PQcaMczp3PLGlC9YnSLlNlj/UBZ0rXlKh9bcAyTv0++wAHRlk9FNef4MoIPgecvTBYl9xUWxAJRco5ENqJZTdX0QzNMjBIjVKGly889Y6o8dtj
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:48:18.4213
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b85b718e-54f8-4d92-37ca-08df5c33a4b0
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR08MB5335
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Thu, 17 Dec 2026 11:48:34 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7246

T24gMTcgRGVjIDIwMjYsIGF0IDEwOjA2LCBOeWxvbiBDaGVuIDxueWxvbi5jaGVuQHNpZml2ZS5j
b20+IHdyb3RlOg0KPiBGb2xsb3dpbmcgVGhvbWFzIFBlcnJvdCdzIFJGQyBhYm91dCBtb3Zpbmcg
T1AtVEVFIHN1cHBvcnQgZnJvbQ0KPiBtZXRhLWFybSB0byBvZS1jb3JlIFsxXSwgSSB3b3VsZCBs
aWtlIHRvIG9wZW4gYSBkaXNjdXNzaW9uIGFib3V0DQo+IHdoZXRoZXIgb2UtY29yZSBzaG91bGQg
cHJvdmlkZSBnZW5lcmljIEVESzIgZmlybXdhcmUgc3VwcG9ydC4gVGhpcyBpcw0KPiBhIGRpc2N1
c3Npb24tb25seSBSRkM6IG5vIHBhdGNoIG9yIGNvZGUgY2hhbmdlIGlzIGF0dGFjaGVkLiBUaGUg
Z29hbA0KPiBpcyB0byBhbGlnbiBvbiBzY29wZSBhbmQgbGF5ZXIgb3duZXJzaGlwIGJlZm9yZSBw
cmVwYXJpbmcgYW55IHBhdGNoDQo+IHNlcmllcy4NCj4gDQoNCkFic29sdXRlbHkgaXQgc2hvdWxk
LiBJdOKAmXMgYm90aGVyZWQgbWUgZm9yIGEgbG9uZyB0aW1lIHRoYXQgb2UtY29yZSBoYXMgb3Zt
ZiBhbmQgbWV0YS1hcm0gaGFzIGVkazItZmlybXdhcmUuICBUaGVyZeKAmXMgYSBsb3Qgb2YgZHVw
bGljYXRpb24gZ29pbmcgb24gaGVyZS4NCg0KSSB0aGluayBhIG5ldyBlZGsyIHJlY2lwZSB0aGF0
IGlzIGZsZXhpYmxlIGVub3VnaCB0byBiZSBiYmFwcGVuZGVkIHdpdGggdGhlIHJpZ2h0IG1hY2hp
bmUtc3BlY2lmaWMgY29uZmlndXJhdGlvbiBpcyB0aGUgd2F5IGZvcndhcmRzOiBxZW11eDg2LTY0
IGluIG9lLWNvcmUgY2FuIGJ1aWxkIG9tdmYgYW5kIHRoZSBzaGVsbCwgYW5kIG1ldGEtYXJtLWJz
cCBjYW4gYXBwZW5kIGl0IHRvIGRvIHRoZSByaWdodCBjb25maWd1cmF0aW9uIChhbmQgcHJvYmFi
bHkgYWRkIG1vcmUgcGF0Y2hlcyBhcyBuZWVkZWQpLg0KDQplZGsyLXBsYXRmb3JtcyB3b3VsZCBw
cm9iYWJseSBuZWVkIHRvIGJlIHBhcnQgb2YgY29yZSBhbHNvIGFzIG90aGVyd2lzZSB0aGVyZSB3
aWxsIGJlIGxvdHMgb2YgY29waWVzLCBidXQgSSBjYW4gc2VlIHRoaXMgYmVpbmcgbW9yZSBjb21w
bGV4OiBpdCBkb2VzbuKAmXQgbWFrZSByZWxlYXNlcyBhbmQgZGlmZmVyZW50IHBsYXRmb3JtcyBt
YXkgcmVxdWlyZSBkaWZmZXJlbnQgcmV2aXNpb25zIG9yIGJyYW5jaGVzLg0KDQpUaGlzIGlzIHBh
cnR5IHdoeSB0aGUgbWV0YS1hcm0gcmVjaXBlIGlzIHNvIHVnbHkgaW4gcGxhY2VzLCBhbmQgd2h5
IEnigJl2ZSBiZWVuIGhvbGRpbmcgb2ZmIG1lcmdpbmcgaXQgaW50byBjb3Jl4oCmDQoNClJvc3M=
