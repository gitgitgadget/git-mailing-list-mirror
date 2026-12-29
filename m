Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571536;
	b=ZgpdETLEphmkRJu7QGvY3guSAdgAB2adtpyUX7XuSvQhzWtV/5f1OcdoDuRmY7p+ZF2i
	 Mr983Bdpb7XXS0w09Ka9ChxjWc4NaUeXZeD9FPpkQ6JZbsjOZPtQkTS+hb5H64gm7Qcah
	 /FXNnUICzV4nKO0rQWMRWpNWFBT1No4LM0GbuJwgn688m4XdwW+ROnZzk6M1rXwc5+JAX
	 CaYPDjjsvOAyE0cl8mbfPHKIaEFiEWhqWaC+fMQsYdLPjmmFdzXRmByh/bkceLV4xf9su
	 t/DD8J/7XGpj+ALAq1m1vtVq6kPcMPkUgsfMR+g1GoRPli5Nir4seBQ8UVa0THhqdfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571536;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xbxr+blaIjHVKarrYv5hqTU86GDwT9NjItTPHaPNjeQ=;
	b=03D09vOVNTqNBFmAF9d0nnVL0wuaoWcMTrOvWQSY8ReXxSORfShhG/PCMs/REw/HoqeP
	 YE56ap1lw/YtdJnsXoBsz/oM65yoaQFWYua+k2tClxC/iN+ypU2l2qg4P4a9ZgNP5vQ2A
	 +/w+bOsPlTLOJmTQR10sfbeECE97XG16X8ioObWTAgOcYMFwwuVxYsWZb7qoVToJ5qXhP
	 yq5746F4DTFxSuUjaakhmUUoU+N+wOJAZ4ld8fPEtekHm5Az3AlvEpf+ZMiwosvm0I6fa
	 DgyU6mB3kW8Dl0N6KuVoLViCV03M+/YMuoo0X+HtwT0lMMAVGBc8Vsdr/0JFCnQIPqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b="YPnr/NNt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.97
Received: from CY3PR00CU001.outbound.protection.outlook.com (mail-westcentralusazon11021097.outbound.protection.outlook.com [40.93.199.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFA6606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 19:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=YPnr/NNt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=go6EQNwbLaXr64xz6t2BbhkK33ezAXdoGbcjCO9FJ9/FR3NrfKbEWNNLUserARQIc3VLWz+OEulYHMg4/UjtWnyKcIxJ626w66nKRhgJ7alImcjKlV3oBnyhcxAitFPtPbTIegXOKMcy6C6hpS4EN6Lcq7SQN6sbqD3vQJAOWBGp977kKv1HqNwIQFLnbZ9Gzlj1p/3DIXzzhajC69cUy6ab/t0jo+P9dsf6WeDhCIuaAG1V9c0AD+gUNJvn5LlrIjZJZ3GSeLAVHTE5JqPV6y8OvVJQg45rv01KxNV1UVzcWI0etVpHrEsmGEnC34Va5UCfPldkG4IsmMPsm+oNAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=xbxr+blaIjHVKarrYv5hqTU86GDwT9NjItTPHaPNjeQ=;
 b=SyyRxXjrEHqB1V9N4Q1Ky2/PCda8o/vOk1V861m8z4oYHasa8zQLxU+RNja5YNgVg03+TNScaeFEWDnvSG2/hachpaCPI7dBOZHDGDFpPgPO7jVmVf+cXBwKabLs6m+rLh+jBQlNVJYS+X7C94bf6cQOSJ0oIblAXT3301pAJnQOpc6ae3ykqvvwAZxjDS836rXMU5rCaS96FcT6CcKq28Yw76mDu1mHbp7EPP3xRnSUvfSp0MY2sp4Cx5X+Xf9+8PI/a32sqCBHF3/MbVdwgnaLweZLslNcOUPObjb6xwTj1NHl2rsUFBivAQ+gpMz2LLC9F1timRWOYphGRI5dzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xbxr+blaIjHVKarrYv5hqTU86GDwT9NjItTPHaPNjeQ=;
 b=YPnr/NNtDk2o7k8FGIsV+AmaEnh3ml6/Hgf41B/ydN6udDrzGfxJHm9YSeByFYE121NYRf1CNAYm4fCzEY/yQ5ZpVq1ivDYUO/6Mhe0knv1pKuAI8kb2TrdhAEX5Ur/FQT5eprcM32gSninahPIc7YoAQjw09M7xN1a0Iyi0org=
Received: from EAYPR00MB3382.namprd00.prod.outlook.com (2603:10b6:303:2cb::12)
 by MW4PR00MB1654.namprd00.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 19:12:07 +0000
Received: from EAYPR00MB3382.namprd00.prod.outlook.com
 ([fe80::e8f2:892b:8a6e:8295]) by EAYPR00MB3382.namprd00.prod.outlook.com
 ([fe80::e8f2:892b:8a6e:8295%6]) with mapi id 15.21.0819.000; Tue, 29 Dec 2026
 19:12:07 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: "sandals@crustytoothpaste.net" <sandals@crustytoothpaste.net>, Junio C
 Hamano <gitster@pobox.com>, Alexandre Zollinger Chohfi via GitGitGadget
	<gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, Johannes Schindelin
	<johannes.schindelin@gmx.de>, Johannes Sixt <j6t@kdbg.org>
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
Thread-Topic: [PATCH v2] mingw: avoid lstat() after writing checkout files
Thread-Index: AQHdlyoxMtnP/ghMB0eQq+LVbLQBq7dzQHbJgAAlCPuAAPzJ3g==
Date: Tue, 29 Dec 2026 19:12:06 +0000
Message-ID:
 <EAYPR00MB338253950B5FF478DADC48E78021A@EAYPR00MB3382.namprd00.prod.outlook.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
	<pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
 <xmqq33rgam3z.fsf@gitster.g>
 <DS0PR00MB3399C5E2521276AD1BAE939C8021A@DS0PR00MB3399.namprd00.prod.outlook.com>
In-Reply-To:
 <DS0PR00MB3399C5E2521276AD1BAE939C8021A@DS0PR00MB3399.namprd00.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-29T19:12:09.561Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: EAYPR00MB3382:EE_|MW4PR00MB1654:EE_
x-ms-publictraffictype: Email
client-request-id: b1f8e789-3cb5-4873-a3c6-0b49a4b8b470
request-id: 50668662-d196-4c52-b141-08df65dfa16f
x-ms-office365-filtering-correlation-id: 50668662-d196-4c52-b141-08df65dfa16f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|7146999003|10067099003|261021121427099003|261021135927099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 HCU9afmeIGR5bXH5U8W/zAChrP35fIZOeLBPXV8QmAXwBKKir7Hfj66ibw3QhXirvDg5LdSg0cwFMeIpBK6Cfvyt48CF3abYSBBSmh0LcNJ/0Lplnb0Lc6K0UAnmAZkQPXnDyS3QITpKR0M1CjkUx6kaFJt+alMiTrTRL3h9cZ099G2YdYuwcY56n2/IvFKWb8k8xhff2qPE7fqe7sBMrMYEa+37PgGnde3PzK3PxlK1gNBPHt0dk6ZJWYXu8vn6lIVWOuXkxWianlqIKoXilyHNaXvHQKpQz9ki/XITibZMMji/v3XH4RpWFAjBVeqSVz6XlRgELLUPZiGOqVRHLV2E+wpMX7hrOpAUzpCN7Pp/lGJxVKCqpQ/CSwOIfnCp3ULXRRP+z+8i/6kHN6oFc4BqRezpS+Q5f/tdNlbXTr+FoklI1Es74TaLwnjiarYeRREevXY4Y4R/wdoW1VrKutny04kD+E0jzDf6447Y/sX1Kjgh5Iq9+Z2AyWu9YX9hSglTIjgRWXQ18J8MrZU/PQZRB14eHnwQlKiqfkSFeRLUMoZP2GhfNkev8bquyrUWTqP6o5aeyQL25mP2sAM8ODvNqVMW0uVpuK3GFKJzjE4uRuJOUWlkH4yCov8r3pHVLZGabjg9QXcxeOw8tHnYlBEUtcWO2mp9GJLZj6yOZnpiHpmD7apY0vFyB33IjHxZorjNEO6/otNrcX1n4b4KN8XWqYF2CpapcX1ZtXEvYec=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(7146999003)(10067099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?5QWBSJ4x8a/Yc6bPSf3kFPxfRAPNtFGKd1uidSL0vc8naEMDCt8Owj6Kaf?=
 =?iso-8859-1?Q?IaJjM6HXMDzA1gq6jIdTuUKFDsrL8tdCSZH3il+sjJWxzY2Mtx4p4Rs6Jb?=
 =?iso-8859-1?Q?JOYBdq5CgUB0NvzSC5M2nJzCDgHB5iiMVJNZkNfS0x+aZlCl+bcyTWrFz9?=
 =?iso-8859-1?Q?3ATRicF4R/KaBIoeciLBy8XmRouFkguCWQA8m3m9WLFM/rsBoh50+INmzJ?=
 =?iso-8859-1?Q?fUfVQPsnxu3VMWa8Ftys+nkSYo6o6NvQRnD2ABTTu0mMIDuTtDVPsRENii?=
 =?iso-8859-1?Q?/wuyLifUMhLFmej0XWFzudpgfcvsKmI1OeyZ6ReePJ6uloJN/cZdaA9Own?=
 =?iso-8859-1?Q?7AFyzZwbvQEkfNusXY3RWDHUYA2NJsKPFxrC5K6NEfdov0iBiUmAC+06G2?=
 =?iso-8859-1?Q?4/w5KKKvU45rD4uyWUy/0Gcd8Xv//1iG0TrZFP4BbcOQtvuWDjbzqr7zaA?=
 =?iso-8859-1?Q?SEo9FLpPqjC6F6Z9LkPpmEXEBq+nyIQiE25+uexgLHfCQZOCDVHo5nN+e0?=
 =?iso-8859-1?Q?gjDyd3+uo5p9RXXJydXATvBb8hlpfGx1cLFvjhkgjkmVVKkokebFycIXFL?=
 =?iso-8859-1?Q?ICovNzVOawQYMTSewS2JYSt88+vu00+3/35Vv6Eu2ixuP7T7sZxlHr1d3O?=
 =?iso-8859-1?Q?0xSn8KP4x8FHRQS2lbFNU3WDIlZ2fkQnbxi2PcCU3D0AFHhjKwVpFB0GNT?=
 =?iso-8859-1?Q?D3M+XkbanDk4pDOQDA+pfAcNLggo3XGlIWXGZ4/x0Ny+JLo+njCXYzfANe?=
 =?iso-8859-1?Q?lZpZ6JT8PPmzYGzMO5LU31rqaS9Opq0HBDt5vRfDEtackuzDLWr2w2sYSw?=
 =?iso-8859-1?Q?pLsPHi6hVnwtN6xXIcR0PCeVel3p/x9WT2r7SdmdAsCfWBechOzz1lZsVL?=
 =?iso-8859-1?Q?OiKoyZJf3SMq7Pj+4/i55rZ/ovf8Iyx531OYI6xjR8AGKg+EoZ+szks2J2?=
 =?iso-8859-1?Q?VJ5/E+ZB4qWyWBDxqpJDWNsfRy0hF2jYhf9fAOUxMCdW/cmuLp6ibaQYlb?=
 =?iso-8859-1?Q?ToqLJSR042CU6DrmLGDpuUOKAvJGyQ6M93/rkoqGYCz2h1uh6qRcFQ6jKu?=
 =?iso-8859-1?Q?y+fjuVLfGFwjeB77T2YP6sPmLFfEESl/w7Ag6QVOcix0bWSOhoMXSP8JgV?=
 =?iso-8859-1?Q?zzgXz6tBaVE+kNLRwhuFEaAQgiDtkQfaLAXSPs8x6+T/IjlK/UEDi+pAHf?=
 =?iso-8859-1?Q?E1z9vlgmPnr8pAJ87sTwBw/jWLtXCYB3IXMaMgGLGOrnKrNSgfixnb56eP?=
 =?iso-8859-1?Q?hajnNHNkbwpAtlJrgtl6nsjVCtb9ytvmlInrS7P5FSCXmENSNQOLw7fzhn?=
 =?iso-8859-1?Q?F8TW9nnOi1oqKEhD2d9hSvJuEUAcavBY9wY3KMZc+guKrtAkxxwZo1oU2Q?=
 =?iso-8859-1?Q?uvjDBIEvSpYAqvNXgdZbn0ViIGo5GxPHIo23mHYUSyvdBI3MQ7PLEL8/Bl?=
 =?iso-8859-1?Q?SqWp7PXAM41DZ0KuDZL2Y98vTKt+HKYH0ePtbIL8WV83lYp0h6V6atdK+1?=
 =?iso-8859-1?Q?dawnBS0mLLI/wKcg5ZjbjCPNkEkPi6TVCnvkhABeqdf3gVDJ9ZgrdGT1I9?=
 =?iso-8859-1?Q?IhR5ZemFOLiQVgB85OXwlI61zo53NURYM8OqitPq1G9pmwRc6lmhscxrVD?=
 =?iso-8859-1?Q?0N4bMrw3Kd/7qCqelAVO53s6nzbyc26mhckTyOvpO6zUyVEpx+0xjfzB6l?=
 =?iso-8859-1?Q?3zMcKLs/RNvR/KQpc5+FTsHboYisjDjnnwAOqUd+zNnbrvD9Pg3OEATjJo?=
 =?iso-8859-1?Q?otd8kWjlKvKEAvZq6zqcZTJya/d5j+gZCLL6YEw8fF9xpP+iIan+nl6SnD?=
 =?iso-8859-1?Q?/ASbIYwHKw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EAYPR00MB3382.namprd00.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50668662-d196-4c52-b141-08df65dfa16f
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 19:12:06.9449
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4TKau0jHmDHDiKJjVOdq8WBJIybY1sxNNZStclkf0Vv06IArnyqYp54mfdCz20natNL8U8VT+IPXJH1wKkJipQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR00MB1654

On 2026-12-29, brian m. carlson wrote:=0A=
> That doesn't sound like it would be in compliance with=0A=
> SubmittingPatches=0A=
=0A=
I can see why it reads that way. Copilot wrote most of the code, but I=0A=
decide what to work on, and I understand these patches and can explain=0A=
any part of them.=0A=
=0A=
I used Assisted-by because other commits in git.git already do. The=0A=
section you quoted says it's not yet clear how the DCO applies to a=0A=
significant amount of AI content, and that does describe these patches.=0A=
Junio, are you OK with taking them on that basis? I'll hold new versions=0A=
until I know.=0A=
=0A=
> Also, I don't think we want people writing commit messages at all=0A=
> using AI.  We want your personal explanation on why this change is=0A=
> valuable=0A=
=0A=
I understand the concern. I do review and approve every message before=0A=
it goes out, and I stand behind what it says. They did get a bit wordy=0A=
though, so I'll trim them.=
