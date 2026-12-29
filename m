Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.44.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798517226;
	b=4YXppKG/IEUoR/wAbPVI/npBJk7JJBvQDtEuc/yGRfOIOtPFFjfOgJ/5a8a1XCeZ2dQ3
	 7Q49Tc2sBctbXQuaZmpoCQls/1oSKm2+e8N1aQpFjweAHQAQwPa9TxDj2ZE6OJ+PhAwOP
	 DPvZNVK/Zow/8EiMSPWJ4RCROIgaSN8x7SIHZNAEzPIk41/vFtiEeSLQ8Y5yHSA8B2EbQ
	 HHqx+mwBp/LoBMgQ1H+WtJ3RZR6Z2F23AemiY0u1nmBZHWVvQthXcR9gpITiQWypRhiXL
	 bS6kbj/X6v8Py5sDzsntUmGeESk1C6ttHjjvXZQ8Csv66PO2GqA75iOiwdMcrsipV/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517226;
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
	bh=NCHLrd4EYW3rwkiThv9x98FJNj813dhKUt6YTVobHJQ=;
	b=SwAmEXeFmwv3D2UPAK0AtzGWUTiZoovR5YYO+DenmjL9Vuf+F4zb8eE5Nq50V12EfJho
	 oikrHZguE2INzINTKDxuczN93eP9roZ9tGFiXTgfYtCO61dl0bnMcJ1c8xOm4JYiGJ1e2
	 /dIx5QMM8yhk7Y4q6K8XovolZK9ldsPA6AWt+YxdtD4ZHtrznYMC7vkhwFKmXqOXPbUDx
	 JTnPeL7gdsud83sKwfaeNCOh3Bwxy6D3nStC0XqUIrlGILh4J1alvaN4y+V+T+QVr/+f7
	 WQ4FD00HjKbsbtGuN/xUoAxnLJD32Ahl5w8EfnOivNP6U6EeKhuAjX7RifiyMTI803w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XO3TxbAn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.44.122
Received: from SJ0PR00CU001.outbound.protection.outlook.com (mail-westusazon11023122.outbound.protection.outlook.com [52.101.44.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41AA606A698
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 04:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41AA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XO3TxbAn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=srkgi47Pvz2txzPJ3Lkx5mkv7f5DHQ8pdP6IFgXftorsWNY1PA7LkCcAmRqd6j9ipV5PaFvyJZD+bs4xzbKKzFEw9h/bEYqtKczlqCTIJQbQtMenHJ352Bs6YWofrE9IoISE26NPCA6shzUDxkERaAG+dSeCF1KUmN5vH84iVJte2nr5Js6d8cuMBdThA/wB61BnNxEA9qO7h2FL5WqdU7EkyPIF8dp/t6ef7FTAuSvmQcLiENX0+1xZf4KPBBVuaLKn9nhNPpWMavPWgCQkA9eAHVdoEvcd3WvvFTgRixoPaBOrtD0My4+Es4K8jvAR4+Jv0pUw5/sBMDaSUWdkvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=NCHLrd4EYW3rwkiThv9x98FJNj813dhKUt6YTVobHJQ=;
 b=CNObyIYeO287LwmzfAfCKelvy6FB/yXB5ouds6Id4fIPTBD/9UuHfyI6A8SPTWycjptOx0yGrbjlwz5R5iHYpXijgJ8B5DvZcmJTaCcF6LqwcOJOyANFclQFIzqdEetbiis5kM6a6NGy55ciQjg2ZLA9y5DzwdyiguICGLQN0Zrj2dPrJuP+lBfAhB58Q9b/kO7WchA1zDHnnHajOLVhnrvy0KWuRgyHEo37imKUXJ8EJbAd0sfc5NvvpDEDT6KNeAIwfDea2lhqCJT2B8aKqOC0b/DjSnZ3rv8evr8pHZ3cWBehE/E8J6tRiAO3VXslbcMU1Kxhq1uxNSc1MByTAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCHLrd4EYW3rwkiThv9x98FJNj813dhKUt6YTVobHJQ=;
 b=XO3TxbAnIn7cLGCCWb1saCMFVUETYkdzZ7li/UHKTb6s69nONCXwx5lz5qTvaX9DO3+eroa0zxtN4ULxEWAv2rJLiVAozokV/8BCmx1xN+Sa243L/YLCYz7lYXQOmDkKoXGaO4TJ0Ol7w7QgJ0wCa65Rh2sbst2cE06D0n7zlZ4=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by DSWPR00MB3193.namprd00.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 04:06:59 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Tue, 29 Dec 2026
 04:06:59 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Junio C Hamano <gitster@pobox.com>, Alexandre Zollinger Chohfi via
 GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, Johannes Schindelin
	<johannes.schindelin@gmx.de>, Johannes Sixt <j6t@kdbg.org>
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
Thread-Topic: [PATCH v2] mingw: avoid lstat() after writing checkout files
Thread-Index: AQHdlyoxMtnP/ghMB0eQq+LVbLQBq7dzQHbJgAAlCPs=
Date: Tue, 29 Dec 2026 04:06:58 +0000
Message-ID:
 <DS0PR00MB3399C5E2521276AD1BAE939C8021A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
	<pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
 <xmqq33rgam3z.fsf@gitster.g>
In-Reply-To: <xmqq33rgam3z.fsf@gitster.g>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-29T04:07:02.999Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|DSWPR00MB3193:EE_
x-ms-publictraffictype: Email
client-request-id: 9cd9c485-3388-4d24-b1c1-128195bb82c8
request-id: d175651b-0483-4813-908d-08df65612f55
x-ms-office365-filtering-correlation-id: d175651b-0483-4813-908d-08df65612f55
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|11063799006|5023799004|56012099006|4143699003|38070700021|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026121527099003|7146999003|10067099003;
x-microsoft-antispam-message-info:
 lNLa81zSUyoswal/a/2mCIqtbYudmhyDXHOJunMZ6f4s13QWdMneGrfodBhvhDolBsKGWphFzcQVvRpMoSjOy7GxN5eOsk7DTceju1GdghrbIJiawztQa8ngzjy2T4C85g/o3iGFlxWx06+x5rOLdL/Cc4JO7lEi5gbMhExf582mi1HHof72EvbRck0F/mCmORm37nHXk/YsY1h7nj+uFkpVNsiZiPNCHaf6fXMNfWyyXuZAprTv3o/vMwsCFussB1/uwpKIlHVdP+gPDmCklxxkWkMH+yUF9umi9UY64LwmH714uDM5IUcapRmeH0JGDNNte9ShBoTZLWmdKPv5wtzs++G3NUpXVx28P+1mgbiq2HrUlbMIm4LJV1rXD/5YH1YT0jbNoyyxY+M9YR9lFiW9M1QP4dNOqmbLcW1iSjvdDLzNhk1k/QhMIK+4ReHkp0Wqr1Mg/H121poImFRyw3dW51Ld8WaEPpw87QN+eUueaOP9tV/mw23NWJLDvHGm4xUuI6zDdEWX2Kwhu5vnolTq8zGuAnJ7j6XfpH7QrqVRt9C7xyJsD8+3Pw348yx9VsfcO4b/QmrojR8zyoi0jxm8dC+yvtDVgCAEA0Y9hlurjIsLT4LLZSmhYmxIr4bpxblMy08rhD6o3IdkBAVBMmaNEZYLdIg3mzoa/aBQIMXS1ftT3bwQ8yRkc2v6dqxk+8xWyj79I+vXmNTbdh96Ftst0cuE7a56dQBunvlCO7I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026121527099003)(7146999003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Pb518GO74tCEcFUeRFYvKu5BxoaWFpzqhb0W1oP50LM4rlbRejhoEzUgQu?=
 =?iso-8859-1?Q?m0O3nVKjvIlyUK5lJlLfb1WeEvzW/XNrVoB40WVbCgjxOw7PHjxgF6V7tC?=
 =?iso-8859-1?Q?xbBVzDDb0FP3ik8Jx5ctJJF1fy1NfmB9sEXF+e8EpvKzgw7QPZ3jzGvRTd?=
 =?iso-8859-1?Q?YibD8X5BExZE699lMp9ydvu+qiGzqJaR94w1gmINknGf8t3l4KQHl/KeGE?=
 =?iso-8859-1?Q?Uu6J/khlABNc6oycPIhNhAsCWy/VcUcJgnVBBRwuPwfJaQeMOnSS9WdK54?=
 =?iso-8859-1?Q?aU75oYFzGfxY+ua2dAT6FP3lKueEP7JAJhPqYz5IA+8ogWb8756lVgmXrl?=
 =?iso-8859-1?Q?vp3A2lw++mlG3Lq1wqWVeU/WmIBtSdrmDkuXSxKcLK8hvCreGceOkozts+?=
 =?iso-8859-1?Q?MrxL/1icYag+q1y6JVKdoX0LVxR7elc/b9U1vmhpfwuH187MGQRkpL/f/a?=
 =?iso-8859-1?Q?Q1+6wE5Gpm5N5EzlPmJWkswp/JOP6T/UzeomFYoDgBu7u7J3vlmB/g4ZvW?=
 =?iso-8859-1?Q?BVRuFrHNXu7q2n+bP6Po8EMOreUMJyuVaSfO4Be6sBM6U/4bGnP4oclw8d?=
 =?iso-8859-1?Q?rFA3D3Nj9KjHluQt6J7A/cg/CXa1sxHQoenpCR5Wr1LSdCCg/F0KIBMr8f?=
 =?iso-8859-1?Q?s0UBFcSdwP+23FPav/QtOaeuB7V38nWzcxLIy826aGRJyAGAKFRUprbFqe?=
 =?iso-8859-1?Q?m7Aa++e5/P/VOJeDFcgE5e6dOCY18S1rrEKqgdQw0NU/HABGo4ZhFn4Phy?=
 =?iso-8859-1?Q?0SUp7J8BGHtJIxWxFSew65DIsFpSW2Bz8IvWW2qwoiBuhKI10BEVNPRfT/?=
 =?iso-8859-1?Q?AVsJJBsxkJC67goNGPHoy3BXYRdTy15BDwwZBMeipS82oJ4cDouXRYX+sF?=
 =?iso-8859-1?Q?t2c3r+UB1tk+i7fRuXH3gS1gY/XrxFUTBGcEF6xgtQSEabiSlNdrmWA7K5?=
 =?iso-8859-1?Q?ipIsaMa4XUnf4Ea6URjrwVVPypM/lbGCLJhwsSC/Ttx+SkWBb1NYMOTTRA?=
 =?iso-8859-1?Q?OGx1pc8AKuunAmkAPMB+khv/umG932qeB6UxK2kso1rQqkUqoRaqK60GX+?=
 =?iso-8859-1?Q?WYB+2Iq/PKXhUg3H+QYNYaB2/g0q70PB63iY3apCBhi2O2yY3aKg78gzyJ?=
 =?iso-8859-1?Q?MZqbsYQvdQn5Ac1AuMCnWppMJem758xJzh5x2TyBimrovzmx9wIjHdwLT+?=
 =?iso-8859-1?Q?4QXwAqDR7m2WDdGZjtF3z4zsY9WkOKT6NSSYAeIYRKh1JNCBw6FielG4/t?=
 =?iso-8859-1?Q?Xb4LoiZEE73gWAlJ21fXzhqLy1lGyFgaeee/3OuBTaLIyuIQYbholr82lE?=
 =?iso-8859-1?Q?VfVNxd+Fesje58U9hMamt5Tz0dpR2aPqfC4vj80OSHBaMf8bTP8yCFhtrw?=
 =?iso-8859-1?Q?1IWM4klOA7yuYQlK91l3lu4x4csr2gnoWPCO5se0ERoLXaBbsm+5FUzaMc?=
 =?iso-8859-1?Q?srGSPPV3FGe67zOagHnAP+ERVRS2IghpoScezL3/cpSYHxnpFsRRs0uQkr?=
 =?iso-8859-1?Q?kquC7ALflzPHtYCXUPQR03mTVN6KsstVdw6d8OcKhuUANqdDJUTKnv/zWL?=
 =?iso-8859-1?Q?jTWyGPparaUbUV2mO4Lj5PMdFC7a3E+2fSbN1V7NIiySKPhyzPUtyjWYg9?=
 =?iso-8859-1?Q?/+3YPdDNJeabcDKqgDo5CB1IU+SDxa7a2PBRdgZRkvb23231Qqb6TjzYci?=
 =?iso-8859-1?Q?MLajGa34ENCgKNv+kiUQts7vdS93O74lZkdESHFV81VuhfDhHWRITJFBN6?=
 =?iso-8859-1?Q?h5O+pE+ASGKgcg2TaoXihBJFyFl8gdmXK7ovLtTe7IeMhkyrYDbNnQf2ZD?=
 =?iso-8859-1?Q?uJeSQl8AVA=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: DS0PR00MB3399.namprd00.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d175651b-0483-4813-908d-08df65612f55
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 04:06:58.9652
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rbzj/DJTQf5JC3dfvvThMorz5cjVAn1nHfdV3Tp5oBr8s+3KTqhQKdWrreIcgIBUJYBv8cjP5rGiJHQsrOwShg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR00MB3193

> Because an AI bot cannot take responsibility for any copyright or any=0A=
> other violation this patch may have made, it cannot be a Co-author in=0A=
> the [[dco]] sense; we do not want to see their names listed on the=0A=
> Co-authored-by trailers.=0A=
=0A=
Understood, I'll remove it from all three patches in v3.=0A=
=0A=
I used GitHub Copilot, mostly with Claude models, for the code, the=0A=
tests and the commit messages. v3 will say so with an Assisted-by=0A=
trailer that names the models. I've reviewed the patches, and the=0A=
sign-off is mine.=
