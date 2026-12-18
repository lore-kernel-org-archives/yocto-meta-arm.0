Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.60])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10604.1797600759633495831
 for <meta-arm@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 05:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=ZpAYibzR;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=ZpAYibzR;
 spf=pass (domain: arm.com, ip: 40.107.162.60, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=s5cGo1E0ao8Kb3CkiZvpIdDAfv2Cp+iiph6hkMY9IfVn3vTNOT5Bb5AVi0mti7atd9MrfV1awe77M0WNpBeDrA1IT1za7eugTLfKX5IiXchQwiOCPAk5XKV4TSKWAK8FEKbiS2PtZkuRL4sRYCUa+N08DcnpYNp3U/2+NGHhu276AU6zyiFPKRdslvBgvyp5Wog68lUV2/Rzccmfex9AzrtY0bHVfjqmAMGaGK1ja8XoqX5TekE2o1fAqSjUxgTZawsPcC9tjZuLaN8oABYcZ7dLT1pwIcTkuqXLPaC2C6lWoy5QUxlSl/8CeNYBAKS0JibFL2EbWRV6HrimykR0dQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4bti73cFTrm0puGJ3seCU2eG7KY2nV4vzXm3RVn7Bg=;
 b=HOuuYIKVske2Kj2RKcNooc+7XCoCgPKMUGWprTCydbNkrzKA3uWfE+yDxlyMB0tDhhaNXA4YWFmBIrENCXFD1wGtAM8BwKOzFBK1IkpGwterq2HKFPmomLSgK8JrpQzfIMbDmuzT2bcqM6/C0tLebv7c88+36MsSiVuiZWUUZ7zg2YX6KEoUS2/SN2fZoMqqGJp0KsxdjxxUvqjcUUboSxKLZIGqyiBy3mddoai0qNkfGK7qec+/NwPdtCdu3X/OP3T1jrjbimfXQ397nNQ9EwcH+fn5fEahH3BwSUC1KR4nouqBPRePzK188UzX8/X81LAfaFfogLDhY69dE89HYQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=sifive.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4bti73cFTrm0puGJ3seCU2eG7KY2nV4vzXm3RVn7Bg=;
 b=ZpAYibzRwtZlVqJPWEH8AX/P0oBao7taOqjUTZXAxIRotHAhJc9nxNxp7/fcpvXxIl69P9zAV1Mjf+2kunnCkhLJiQk6SbLDQi+abFE4bMGDUMXu1mlgx0zAcS715zZ3oFtpJk4fZbjGt2s68GIeCKjFqhvviZGfVOxjTUtKgKI=
Received: from DU2P250CA0030.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::35)
 by PAXPR08MB7527.eurprd08.prod.outlook.com (2603:10a6:102:24d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 13:32:31 +0000
Received: from DB1PEPF000509ED.eurprd03.prod.outlook.com
 (2603:10a6:10:231:cafe::77) by DU2P250CA0030.outlook.office365.com
 (2603:10a6:10:231::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 13:32:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509ED.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 18 Dec 2026 13:32:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xz5pvjXgcri3tKfPS5SHq+G2vZFWysYbZeAAqeyaUScCFWEPWdKBlmh9ZXUfs0GOIr8kNEzUSzBn/K6+z24Nl2+ZUQ4r2s0pv6NtfQinHs6pqVB5gZVb8hGHUF906bvPKMnl4JEzqm2MH6iXrv5UZpri7x4aC1ZV3fx1FXmGWhEixhRMgzlSfvQ0BrBm5R4HHuzP2iN/tehDRfBIuFMKtCRbhtDn7DlwK1Oro7/iOv5zbd0Pm/yno31kMyOf58Tas3/eETqHTo2vOWBu3zTIN4qTrOT1CFHZGKPHlzN5mCdxfX4ze8mLT9BedDhtzdW9U/lwMv2NZRn/BZtTmVVQtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4bti73cFTrm0puGJ3seCU2eG7KY2nV4vzXm3RVn7Bg=;
 b=kRcgmMxLhqABHiBOaiKPD1mHOEn+3zSge5arvqHa9HARKpl2nZuNt5FoQNWjtiDMaEwp+7ompPJtZ6gbxkVfRmSTgHxfoxFeGfq7DR/XFXWdWXZeiQuCMdE4UJx4RPM9dwQelM+iAM4TYl/rwjLokV+UGmU/hyDkaG4AtwFzarw+inc1sIfB2OySmvCBiQt8p4x87N3tkb3wFIrrZEMwu40nPJBBP0Qa/AMMGzhtKc7CwvQtUB005K1PlbCaQ5EVhnRAEbT0JyKO4xEUDP9kTn90zARPEiHXSYoIlWFOxCiuh+RxScz4vqw8MdyI2+ymkIace9blm4L4+X3gZYP6Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4bti73cFTrm0puGJ3seCU2eG7KY2nV4vzXm3RVn7Bg=;
 b=ZpAYibzRwtZlVqJPWEH8AX/P0oBao7taOqjUTZXAxIRotHAhJc9nxNxp7/fcpvXxIl69P9zAV1Mjf+2kunnCkhLJiQk6SbLDQi+abFE4bMGDUMXu1mlgx0zAcS715zZ3oFtpJk4fZbjGt2s68GIeCKjFqhvviZGfVOxjTUtKgKI=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by DB3PR08MB9088.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:31:55 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:31:55 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Nylon Chen <nylon.chen@sifive.com>
CC: Alexander Kanavin <alex.kanavin@gmail.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>,
	Greentime Hu <greentime.hu@sifive.com>, "meta-arm@lists.yoctoproject.org"
	<meta-arm@lists.yoctoproject.org>, Michelangelo De Simone
	<michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>,
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
Thread-Topic: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
Thread-Index: AQHdjg5YCPws6tHsyku4ojWILck1AbdhHKyAgAABAoCAAQi5AIAApboA
Date: Fri, 18 Dec 2026 13:31:55 +0000
Message-ID: <91AE2100-1352-4A32-A223-27B3774785BF@arm.com>
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
 <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
In-Reply-To: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|DB3PR08MB9088:EE_|DB1PEPF000509ED:EE_|PAXPR08MB7527:EE_
client-request-id: f0ab00d0-47d8-44d0-97c6-468080870354
request-id: 69568d3e-c3f5-435c-75b5-08df5d0b48c1
X-MS-Office365-Filtering-Correlation-Id: 2b616516-4859-4f6e-944b-08df5d0b5daf
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|38070700021|261021121427099003|261102123227099003|261021135927099003|10067099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: W9E5UfGGFNm1BI47Z07k7R7KeBzqtOyK3lOxzpYq1h4x2OhXTMCa619+QzsEwPUB03AeS3wp75I6qPU7QLBosOAJYJMf/Ddmwl7Zewd1HmE6VryBvkoIblySWZbzvVukvrvepwzBrbdeltpXhVbnZDnjaHt9Hot/2/wERiatQxFBHMFtXQ7mdCj+240m60CQhe2qMnIDsMuXYG+4Z9E5doprIgEiE5s53ur68E36YLhNqWxJBuuMh2R16HiqTwodmGD6dsghNAwcns8XrA8R0BvYk1LIlXcdOJdv2jCRcVSNo39HiGhO0QIGHxQKHmZjtASOVmmomMxGBh1ENkvJrpTkTba7j6BvT0sxmGtKckT5AxwR0h3jgOrjaUIDFmn02pmXeSyZCVps6uEKO6B0MG/x6gbeH2dXq90hnzRmuCIi9LOvUa4+EnQ/L9JT2E2M8vkCTQ0i5abwf0/nNb9MOZ0lbSwGuoUXTOtMKnKfleveDLPRPHLwqHDIiPEbnxaL01hiSMH4y1aLRq+kETXGRW/RtSH70ijfjiLZFG5Vf71mQp6HuGejHCOILC4wTApaijckRdqBeOh3SJk/3rzWumTi3qjBn3R6kqay7ZfPzbntovoWFb8j97EZe/k1NUJsJ/+i/zT5uQUPHkgXh7KFBfHvKZVjx30P1SKQLCw7dMxmNnVgyKdCtln16OO9DpVPGwcnPSSqmtF0LFHaiEGNA1KLMLn4PxQ5xTj6/gw8K7E=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(261021121427099003)(261102123227099003)(261021135927099003)(10067099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <EFC69D77758E784B9D1907995091A4A8@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QSyBpef/vulq5YQKU0DDdtbmL+W6INe7qDMLH9c+ucNT+eYGpqGpcDmd6eMWNnz34Tr/c6JJLqzwbAsvxlQAdGiwxuwjhvAvr6JXOjPGFyq/HfFH3hsPN7KwbSGrdMq5gSnTRjwu2zQV8TAnfoKNlVUwXyNaXM4kuSZYq+RdRQszqGdNtbtZo09UeGGtJl+3o7zUu/B4QCPg2Biv8yT00YSysQIuWb6GVbCO7o+qCdJT2+lKTTTWre2oYYVWUYsGhBAo2gvrV8Z2PAFAzAT5lBs44BnMT3UsP7qVnJ7UoRIUTkL2E5bt1y69xrOp1MmG9ijgROVnHM+wQHCrzchq1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR08MB9088
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 69568d3e-c3f5-435c-75b5-08df5d0b48c1
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|14060799003|82310400026|7416014|1800799024|35042699022|376014|4143699003|11063799006|3023799007|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2AP122qUEzlljj/it5cv1PdJ06qatScQINeMDWHKLeMDc8lges1XBPfUIBKF0ngaurU7Nx0dQgZ5uVn+hB2CdqVCKs+vjH5a/i27yw9st7c3LajC0TBYQUuuSjSL6DSQ24YW7jSV+9BbI3GA+aHRUz5Upt/vkyhXAw6ZFqBSQQgldvpWBugsnhKnDyby7s7Yw7fv5Kxic/3cesKau64AATtbKTdL/x5i9jKeg0aI+gEFvNRbAxs7QEVjr7qnb3frbij39U22f/2UhmTV3tVD4nlCcvPjL+Mhde6qg8tK0PrlBF1eAeaUqBxvFTdZtKBAsdGh9GAST4cXpj/6fqPZ9Cr2CwLv4D7a+l4TMPrm8jlM1jpj6gFsRen4vkzXikNhT3Xiv14ZXwCSlh4Xb1pVhyd4lm3YE+C9iJJp537eeBWTqmh1mrX1vTOEDrx5HUGbGmAkeXhoroc5v9a8CDqhYgr43V+2EBUmWAJ9aV2sRuEW85Na1I/2TJUd45abL9yncSSgq4vxNF8SXmoo4WOzNV3DdUjEFHc5XX+HiUVB3BhMjqY7rbfegV2N4l5xwl6obrJ5dR2mgte8cTQKZcUn+MCp14+/C1KjPg/MOI3PJGcV+j7mSdtJiKKn20nTgpcQlr9XTbdcI0pvGevTYyGz+V73QtZli/kpqYzwdw8NcCY2mZBWRJK0FRAUUeIWmUPiH/Lt3K0S5WY/XsY6tRcbMQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(14060799003)(82310400026)(7416014)(1800799024)(35042699022)(376014)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r0ippnTjDeKmemqHi19JxrK5eDgyBh0xUUcOYg7hv2ds9Mlt76YEeemDl0WQvTXC8x+rJCmqwwY7REccNyvp/CXsCW7bVqXflsrulTPwe7DUWj7kzHKCPA/adpAlKJqX5/byPBSIhRd68V5EYjpN0hrCGr+50L96/ahbuVPTMa9DKZvvDBl2SLdIa1VA8iLLbc/AEJNetGghuOoH75+Qa/0rLuwfij1EUSoOScvfi2Q7IMAIreX3/zfmRH3+VXdGM1qi9gAPmtWbWhTCVeqq9/lPIBsahYSbRlEqqw9gXxiPulATsqVj7hzwWmUJzUz5dHqZUCUNKjh73a6fqNTQIhRRShiXXx6MFm0xHt7E2HT+Qw4YQF4dAjL3W5/aI9V+6jLHdd3QC2+vpzt0FubSQGR8JY7KYcogHU+WWKja6Njlw+8TG0pxu6cskzOVi7OU
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:32:30.6643
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b616516-4859-4f6e-944b-08df5d0b5daf
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7527
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Fri, 18 Dec 2026 13:32:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7253

T24gMTggRGVjIDIwMjYsIGF0IDAzOjM4LCBOeWxvbiBDaGVuIDxueWxvbi5jaGVuQHNpZml2ZS5j
b20+IHdyb3RlOg0KPiANCj4gTXkgY3VycmVudCBwcmVmZXJlbmNlIGlzIHRvIGdlbmVyYWxpemUg
YW5kIHJlbmFtZSBvZS1jb3JlJ3MgZXhpc3RpbmcNCj4gb3ZtZiByZWNpcGUgaW50byBhIHNoYXJl
ZCBFREsyIGZpcm13YXJlIHJlY2lwZSwgd2l0aCBPVk1GIGFzIG9uZSBvZg0KPiBpdHMgZmlybXdh
cmUgdGFyZ2V0cy4gVG8gYXZvaWQgZGlzcnVwdGluZyBleGlzdGluZyB1c2VycyBvZiBvdm1mLA0K
PiB3b3VsZCBpdCBtYWtlIHNlbnNlIGZvciB2MSB0byBpbmNsdWRlIGEgbWlncmF0aW9uIHBhdGgg
dGhhdCBwcmVzZXJ2ZXMNCj4gZXhpc3RpbmcgT1ZNRiB1c2UgY2FzZXMsIHdpdGggYW55IGNvbXBh
dGliaWxpdHkgbWVjaGFuaXNtIGNsZWFybHkNCj4gbWFya2VkIGZvciBsYXRlciBkZXByZWNhdGlv
bj8NCg0KVGhlIG92bWYgcmVjaXBlIGlzIHNwZWNpZmljYWxseSBqdXN0IG92bWYsIHdoZXJlIGFz
IHRoZSBlZGsyLWZpcm13YXJlIHJlY2lwZSBpcyBzbGlnaHRseSBtb3JlIGNvbXBsZXguDQoNClBl
cnNvbmFsbHksIEnigJlkIGNyZWF0ZSBhIG5ldyByZWNpcGUgd2l0aCBhIG5ldyBuYW1lIChtYXli
ZSBqdXN0IGVkazIpIGFuZCBwaWNrIHBpZWNlcyBhcyBuZWVkZWQgZnJvbSBlYWNoLg0KDQpNaWdy
YXRpb24gcGF0aHMgYXJlIGZvciB3aW1wcyA6KSAsIGFuZCBpdOKAmXMgbm90IGxpa2UgdGhlcmUg
YXJlIGxvdHMgb2YgdXNlcnMgdGhhdCBhcmUgY3VzdG9taXNpbmcgdGhlIG92bWYgcmVjaXBlLiAg
QXNzdW1pbmcgdGhlIG91dHB1dCBmaWxlcyBoYXZlIHRoZSBzYW1lIG5hbWUsIHN3aXRjaGluZyB3
aWxsIGp1c3QgaW52b2x2ZSBjaGFuZ2luZyBhIGRlcGVuZHMuDQoNClJvc3M=
