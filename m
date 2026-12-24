Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099949;
	b=0LThiHuETV/J5TUkO+zbrd66pZhR+Um4YrCj/NsJouE9MHkLkN+DGC483CfAqsf24uTw
	 2Tn9DAUDWbtxF0P/bEB7RDGp3ztGb8Mh5g5GtRmPdcbXbb1IaVa0AQnepScvQApdSuwc6
	 5uci7P6Dwwf6mZswT2uvkKri0eQvMSGXQHRLapsUY5NJPRoNLSPrzSRX7N9N8LLQH2Zs3
	 imsw/xe7F9cjxXYXGDdbJTxEOhIN+p0npYQusxu+0troV0vrVFmNbG0oug1W1pwt4nXOV
	 MTF2kBMAyIo9aYbHEWa8PwrhXqMT6+7NyDVS7l+whQj5szhXUfgySL15N3PFZGYVSQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099949;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cNLxshf4GqoD6FJhO0XL/fFIJTg94GoEJF3ei6QGyKE=;
	b=ul6WJ+viWNhtp+Btg2jzGfBxT04yBLgc+j3Pqbot8BANWbLf0vaFGWBMDo3wuafORnQh
	 +JoOqyCjSxtm5dgYnrsef2BbFx9VxSDlllhEdp/NWeYpQP5VxFgsxYXOPDnRQjVsWiQsS
	 nzfT53TaXPuIX7E2e0VcufZxaZtcLCcbCapnGhoEQUjSdoopQY2JhUCosPKAPBZFWXs+Q
	 ml9rIT8SYljKTBHAY+Pa32eqZ3ByUv6IGUwBfDVGsK7vTGfRw4SlKsO9n7kwPFeT05Deo
	 cZfKLxRYoxUq06dN0KBl/9rLztf6vFuFXMUD9onp4/ChmAow7ghRPMyjVRUAvf4wXsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=bC0hMXPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.91
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010091.outbound.protection.outlook.com [52.103.10.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B12606A321
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 08:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B12606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=bC0hMXPO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fsb8xbNpM33hzDM5ZaR3BVuaRlbpxAE4umgphJEt51uw0kkvkgyyPk6Eu65JIevDAm1CsAio/ZR8x2VtuXFHACz7oc7MlJxRdf/pvCksXb6KP3ekCAntFH4/6Aa8tLXvJbYGPyvzfOrj+vZeBoZZRhUjMHLLBQRCw0Nr6wKqjw1hf6C0Ha6ciH9d3NfhECIJj/mepXVqbHXX5ZLL+HLL4wD/4XYHPo+zgnCt0uTt9PFiM6BVzX9CC5asLXpWI7dhxgTbRgQOWdOasc74+wmahMmWWe64omtrJmFSBlEdbQVdcDJb7CI66NjORkDAFCL1fASILHMLl/4CCiHlOWr5TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNLxshf4GqoD6FJhO0XL/fFIJTg94GoEJF3ei6QGyKE=;
 b=CxG7cOIu9Iq2PJnaZuNQUTsURwg6DsE5NrVAGhFsqKYed0QLx9/bhSMXiwhxh0MCHksA9ujHDV4kewQNCPRDCJlBvwnnWCzHqVf8e37wkfMJOlnT2QqzGfU0pTfH95CPWihhhaCBKwJVt5P4/zkLKSqYvHLSCGBSbkn6nfBoDJLGFBJsphflsEdJq8OsnsKHoSfrraMJ58b7ZbunuILBEJbtw+JHCkv/pG7kC8yKyxh+isPFlXh71yrmN9/0NPyL8Hc+GL7jA9zgDVcuyc8pCDgbFZxVe447OKQS6R0ZNB+SoMvXSlDPyGrCYnsXeR+qFZc2GmxG7Qm78+nSHFTKmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNLxshf4GqoD6FJhO0XL/fFIJTg94GoEJF3ei6QGyKE=;
 b=bC0hMXPOFh8lk/Sl92NLQwQ1VhJh2jZYW328UVZucMtBh2XsfjlhCzwfe7W5WI/GgVR2aOoyB0kwm4WED2GUZv+HFWyOS8p9djAMBjOoyTVFR30zdmtIVsbvX8uI0bBfBcImgfUlWcpdPWJkXWGFpgxwzXc7VgPeQ1Fd1Yyms9emBen98Yjp66ugvFrnq9CgA1a099w770wNTM8eApUgQNDPybrnCcAtcDg3wLe78RGR0cU/awjh99vpxcXKDAiVFsov8m3xcoTKJPOLjYezRNejWZ3HLUDPIzhgxBMvrV+K7d23+Rq0Bm5TNXEHEZjDZ1gYU7WXmhzhoiC4nyW7nA==
Received: from SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:a03:43c::20)
 by LY0PR84MB632933.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:404:212::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:12:25 +0000
Received: from SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e4da:bb3d:c38e:1b33]) by SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e4da:bb3d:c38e:1b33%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 08:12:25 +0000
From: Qin ShiCheng <qeesung@live.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: git@vger.kernel.org,
	Patrick Steinhardt <ps@pks.im>,
	Taylor Blau <ttaylorr@openai.com>,
	Junio C Hamano <gitster@pobox.com>,
	Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v6 0/3] repack: don't lose objects to a ".keep" that appears mid-run
Date: Thu, 24 Dec 2026 16:12:12 +0800
Message-ID:
 <SJ0PR84MB299303CC556B625C8C2F9EFADD26A@SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM>
In-Reply-To: <20261223091114.94063-1-haraldnordgren@gmail.com>
References: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com> <20261223091114.94063-1-haraldnordgren@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0137.apcprd02.prod.outlook.com
 (2603:1096:4:188::17) To SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:a03:43c::20)
X-Microsoft-Original-Message-ID: <20261224081212.72190-1-qeesung@live.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR84MB2993:EE_|LY0PR84MB632933:EE_
X-MS-Office365-Filtering-Correlation-Id: 1531e0ee-dfc2-415f-913a-08df6195a4cf
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|23021999003|51005399006|5072599009|24021099003|19110799012|8060799015|25010399006|261223233016899003|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	OGze5G7g8lHUzllC2GWhFM/XKl+oRbd13/IAB2Cbk8yMdOyVHOOD3Kzv9CSfejru6q0J73KnQKPLgOtC1ytIAOgYDwRHCUd2xYD3dyVW9pAgaiSmHMbi2Py/JUfH6J4/tpNJE5aZtCrLsqSn0n4YF/9o6SYdC2a6N5XoimBBnDgS+YyhF5wXeG0IJ6gw36u90jl1Pf/+fPICozvwbrwYLoMsHJHmcixd9/FhrLEURm8J/vC1HazQFdPJMkDzlA/UN97V5bWQYUf0Uy0r2D1j1iRQUpBcl4cNa5Nx6YZFSTql60XAz7Sj1FyMVG14eHduhzkemOj3pPEEPKU0gkcoQXfQAig3D3upyga/C4DrkH22ij2LNnl9auG9IFEjaGdRwbnYgLi60B2xv1OqV+wFvWyTXaILVR6XEYUUo1Aa+6BbQqYT0rrdmXnrV44A29eaRXl1tBMuP6CgDI5Og4XEQRW42rR1ON6bBMnfbP4HoSkFTuLkAcPmez7oJWTFdcU9GAKOTfhPtHWdBMkDPbjPdikm6dp62/E1cmwmXX9YMkR6WrPnqxoIENDcgMYNr8yhlIFQq2KifTbycqh8uwDMvUcSy9tKGkAHpxP8Ksgknkok3USIQ/n9ls+IGCLPfHDHduljNyJyjp/27fUuzOrMEn7ch0BgrcNSPgsWmWpXCrWkd4stsNLm4cm909J7zufipnHk+8mAW/kXIOnjhhWcS/r/vOIROkzXWd7XU49N6s5T+h+n90+QbOCcHODH3YaGMg4q70dIl4nK58qiC1413LZagNyKIkwjx17wuPoiXdetRz0tzdPu/i6inKHl/b7rtMKgXJEfMPf80L1xUY/rARBgcezDd0bPS8oTnKEtye6ueVB4C8Wy3UC+7kXt/x+7gBYwHqV6Z6+hRg6BtO5rm0VSI3joUi/3/jkxTu6qWVWXPsZjBmyQOjCbq+aN8f/j
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AMVOte/TfsRWe3xrXbpiH1cEmplyKOeJSZQd0gpoGtYxqkxe/LO+N2avV6kB?=
 =?us-ascii?Q?J1yOXCqmk/OXk5yvKIe4u/utZxc0tH9pE8V6z0LDZZ/kIhlUoNaA/t6aDqTz?=
 =?us-ascii?Q?HT/y5aGWrjcC4+sYanosCahT2rMfHYWVer2/2kbYahHnPXGlWzCosTihnmA2?=
 =?us-ascii?Q?/Qw2QMlkV5VKxmVlh2ZxOoRFcNeSoqKX9r6z+1iKhfE+GIE6tMmiLEOupUg7?=
 =?us-ascii?Q?1TiZ5VjdLxFoe32NRIr/TNHdeE21OqDL3qdRoOAqPySbTEk3iwvblha2pEeA?=
 =?us-ascii?Q?tt5Q3BW5ICkeKrHZHvY+afNZUbot7R7+O7c7Hzp/1vi/uLWW4DX6nxxVkVel?=
 =?us-ascii?Q?vxdHOANuQuCl9ewZH/XJgTDm0Hmix/Nl0ZIt9YX4hwY4spjd4aSGDbRWySQq?=
 =?us-ascii?Q?4hbfqSwLoliMrlNaZVgODJmdV2M4wRfR1VcMmCFj/0R9n8pyI+MWqNeF5YAn?=
 =?us-ascii?Q?A5wUuQjFEjYPKO9KKqSW3qpuXB9iq0YFlvO3WhDEEBizZT9kXRqX324LChz7?=
 =?us-ascii?Q?68j4UB8pXCsORq6wPqYFSaH5MUqrMeEBSqrDjPSg7wGyk5GsiGS6Nxchb7xo?=
 =?us-ascii?Q?VIeD2JS9BKkznvtTP4PdcPB3BJD64uFMDfWzrBlCAj9vwjSe5aET1VRzwbPM?=
 =?us-ascii?Q?fszwwRZSY4Lw+NNHfp1jqeqsMWugHqcuPAg6vJqty36ZXtRJcA2hg7Y8xxmc?=
 =?us-ascii?Q?NBcSJWDJq47Zgs3Fa0/4moEYrkPodDRdaRTL/hfrCW7GafXqvKgwlENHxbaB?=
 =?us-ascii?Q?NS6KUqQB09XLZp11aMPzdEYATDkfiDkHoCw9t6Q96wD2bZhW99qrBD2faooe?=
 =?us-ascii?Q?Ed3wzrtQLlrw/fNCrQ1mDpSyiNZUDezwhKf+X7qENo3bt4NqHYCHAZvy/Jxz?=
 =?us-ascii?Q?pBhcn3/OcQL7xrCNCw3cv7l01zal8Q1OPmahDHvqM+BWZ7D1CRL9DjWcA6Q6?=
 =?us-ascii?Q?/PHP3La7bZXlSzaZdhy2+YoaUOC85bu8KHQ1Zy3+vleIVzWlzv80vFPeC2YE?=
 =?us-ascii?Q?hkvY3lPQb08GK3nFK0LljDkSg0Ofs7WFRtOqgHtOKiNnONGlIfC87X5qXNXo?=
 =?us-ascii?Q?YFiMy/LZQQcxRQ9TsW0OOMZcuT9YU2jiuNu1kJbLbrNGMAQH6iA0lZvoHrc4?=
 =?us-ascii?Q?z5aGDtImtHViOUZGvTlO3VxAaOOhw1QU80vnWtQu9Q141D8NV8qhhkd75qhI?=
 =?us-ascii?Q?UKCad8yPjCTtM4dsugakjR0zm6vsYD6XlK67tEC5rC9iQS5PqmmTTxwmNqF2?=
 =?us-ascii?Q?qjohEYVKiA0LGQjfKrYj6RB0Xe1ChXtwRrZuYa3iW3fp7kqjj8n3nMH3LKYj?=
 =?us-ascii?Q?i8snLDpYfBGpIsKWDM33vGJqXJj1P3MH+gjj3WEpX/JUbVQtNYC/2E4gGSDy?=
 =?us-ascii?Q?KzT+hIrfiaX4FpBEKGlQfAGTcsC1?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4a72f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1531e0ee-dfc2-415f-913a-08df6195a4cf
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:12:25.4660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR84MB632933

Harald Nordgren <haraldnordgren@gmail.com> writes:

> It takes no unusual timing any more. Since 452b12c2e0
> (builtin/maintenance: use "geometric" strategy by default, 2026-02-24),
> a geometric repack runs after most fetches that bring in new objects.

Good to know. That makes it much easier to hit than what we saw on our
servers. I will mention it in the cover letter of the next version.

> One suggestion for the tests: add a case to t7703 that uses the command
> line maintenance runs, "repack -d -l --geometric=2 --write-midx", in a
> repository that already has a multi-pack-index.

Will do. I tried it here too: it fails on the base and passes with the
series.

> Tested-by: Harald Nordgren <haraldnordgren@gmail.com>

Thanks a lot for the testing and the careful review. I will add this to
the patches, and wait a bit for other comments before sending v7.
