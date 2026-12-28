Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.59.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493635;
	b=iEFqD6fmjppgqyZYUVCo95Q9k/pl4dHW45dI8Io/wbR8ZBitaXKzBbZ1NPp9ke8uW8s6
	 pvjDcear0DBE3aCaAcnZRWVtIfTBpU7ok0c9B5jLa/mza5TP2MBmDf1+SBOqdsFiIi53e
	 b1pAOgcOlOcn3Oahjd9Pmr1gCy6GwB/gwkoIXXigOM+kaujmotzpmveHEZ8SCypUD3UTa
	 +w+IVJz2SMJJbrnyqAJ3G6qpC0bcEeUNeqpkOxhAL07bpxyre3n/q06htdBBripJccBYU
	 xShTujhpnP9abOWX8S6i3w9OwzYd7gpaNZfclNaccPOTBlPj51VeMUO4I+ZbhpDwTEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493635;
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
	bh=lUKpsLFjXN/tPsF83Nxs6HOomG5vOnHQ/NoiPlhKOsg=;
	b=lPeTTA9eSqeen2RcHeNcs62LQilmRaeAQUBjZ0+Dw0Nq3OTQqv/PAaueEYinGpW9aqWS
	 meI6+tEvJwSkjDr3bc2UjmxSarcpFrwTNoCQcYInXDmsOeOKNqJBzPjM8pjTrXyc4a1K8
	 qZmoDFU1bQ2wuZJ/iEI/fgeRieNF0ak2/D/dFQqxOnLWYReODs6/Je5gbY15YoT6kR6DM
	 +yqm1m123pULvfgPDqLJUcNpVY4QaZetmbEQNqXBgTS5V8foHyG2zpm5H3WanvS0njYNE
	 bmqc9V76Vcm8cPZb1tcPDj/RaUShwVsHHf0DdJXJp7JfoUXpQsMON12qM5MTsjS75qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=LPlknMjO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.59.99
Received: from BN8PR00CU001.outbound.protection.outlook.com (mail-eastus2azon11023099.outbound.protection.outlook.com [52.101.59.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E19E606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E19E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=LPlknMjO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FKWUzV+6IMrvZhr8Y+4KaO8TuGrpowNoIuCaevSzsHcJj/p5etIcS++JpQkN2eptnyd8WCvh1QGYRxmAnZuGk97xReddjfg/npRIEQ9lDZ1j6e3Wmy0ztKSRY+kb1rAEQI8fUfOnLjL0QrwbqfVFNs5420wz6LN1o6J1IxMO7iiTzoLjqDcgXi8Pj/0qykQtqS5RuzTWX59AaVlwRzhgOQi5FQxJV4Jk8KwOQCBYVc3OfpTT6kurYyAIs9sjwsjRco37J2zRXpTaNz52CPr/OJyLieOLSVWJn/FgK3+WZi3duYUgEWj6J0fVNr/wWb8vvuznnsxg7ju8jJvn222ONg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=lUKpsLFjXN/tPsF83Nxs6HOomG5vOnHQ/NoiPlhKOsg=;
 b=vCjCwroCNdQo9ngyN0MGNZVBin4ey3dye0ybWNWJI01XVs7czGxHkPYzz2rzeJaTNcxAjzWdDpvjPAcLVrILrAUgbFNi2VonycJ0QotvHM6Lqi28ivKkqLj/WdFDNrYjoXDonTe5Ovfnp8IxtjsRZ6qP75QEu2HKe/juajZJrh3LBPFjxK2JyEhKttFWm0uIrL0roBGSWJOI64DiIpQLV83PtE8MEy7viPhbwaybv20By2JcxQmuIueZpFRwGfVoqJ6tOVNrF3G6oDvvLJM3c9XLk35Lcc3C+YkWwNX5fzxau9yCjUpm1k6maGGMjrziFbOIDW+39RbT6eUtuwn4SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lUKpsLFjXN/tPsF83Nxs6HOomG5vOnHQ/NoiPlhKOsg=;
 b=LPlknMjOC66tJrxePFf5vxmQY9JN5OdTVKHvKgM4J01Y5gbyTN2GA2xU5zTDJcJYmBcyUnrENonZmhxyaJuxSj64/2cJPxBlLvCpRujoWz9rQKc6z1A0bm+yhhSv/cxBegilcoyIsPbcmGctbuP8YVFDqImxhblkhNFTw8OwDZ4=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by PH8PR00MB1663.namprd00.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 21:33:49 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Mon, 28 Dec 2026
 21:33:49 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Johannes Sixt <j6t@kdbg.org>
CC: Johannes Schindelin <johannes.schindelin@gmx.de>, Alexandre Zollinger
 Chohfi via GitGitGadget <gitgitgadget@gmail.com>, "git@vger.kernel.org"
	<git@vger.kernel.org>
Subject: Re: [PATCH] mingw: use CreateFileW to create checkout files without a
 separate lookup
Thread-Topic: [PATCH] mingw: use CreateFileW to create checkout files without
 a separate lookup
Thread-Index: AQHdkkHZBjsndoVJF0S7CrZl3NKLMLdvEAOAgAPxS1s=
Date: Mon, 28 Dec 2026 21:33:48 +0000
Message-ID:
 <DS0PR00MB3399E3DE4EE60248349B03188022A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
 <e12f8771-0f0a-4a98-94c8-e11c7f6ffd96@kdbg.org>
In-Reply-To: <e12f8771-0f0a-4a98-94c8-e11c7f6ffd96@kdbg.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-28T21:33:50.511Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|PH8PR00MB1663:EE_
x-ms-publictraffictype: Email
client-request-id: 094a4769-9e04-4185-8b09-5ac319cac187
request-id: 1850c659-a811-437e-d9f4-08df652a4299
x-ms-office365-filtering-correlation-id: 1850c659-a811-437e-d9f4-08df652a4299
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|38070700021|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|10067099003|7146999003;
x-microsoft-antispam-message-info:
 TCHYDezW6pMCwnJ/2kCqR2whG7n1/HlPgvffYx13mr6Wg7TiAAKdOZatkejBEhA6kGchS0foFnmdzC9Uo1dqfHYclaL0D3cbnIzO+ZEVMTWiI/HphQDV9vMtZV9Tw5YjwgUsIU7IjdXJjhZktbWMSRCMsqA0TGbO8lUPhHhjtjvXNtcv/zmtX+F+bTHDe6rDfkcKuKpy89srf8bYOK/GhSkMnMpg5p4RtBofT12/pZhURJ3wgTzoAzAG01DzZc7iRkKXqcm7lCu8C2bLk1gIW9r4g/S37NY5IIYD3v+BR73P4u2+BIKmjQMblK1g9I1Sg2xOcyiiYAIJpCTZgKk2GQSvyg2BrVQaW/N+V07t79vQ7ZJfoeuThvkm/TkhHkJR2/nhqVzkgG20YQjf/pPL/KjrQ3rvks23Wz3/E8slVY7t6fC7tv3gQUXL58n6yelrb4PsaPJtFScoL6O2+1YC/H1R4V/3VTjepc5YukYAlsX59H5/DEjR8+hq/sjbd+Qbp9prqHQpeke1EIgMo+f/VdCSfnxLKMPh6c4VaGOOXWQyyoIlFauJq2WE1aQ1pGxANQHXzwlrxENAs1lZ3fa+Mad28oDyAtgqCdzP3cREJQ6x5QeGHW9KpiqO+DrUtklsCiRR53eGoHdG9nPmcku1BWh/oFlNphCmKO/v9ezmFNEdsPRnWd4oGKZpiqsERDducGP3XkdNuaptKw6+PYKe5w==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(38070700021)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4OltqpVq2snR5qifJaHKk9sqOkKw2PdZk9yHv08TY2MT83pxNMQfFW5AMd?=
 =?iso-8859-1?Q?AzrtaDzq/oltthIdYr72QL+oLXKQCIxvrURPgmrYDBs67xM1NjUmAInj27?=
 =?iso-8859-1?Q?8IqPy///X3PeaZGHp57sS7Au3rYspuiyIkVXhwSIpxNo4UdqP7PffaNeGa?=
 =?iso-8859-1?Q?zi7jTP5keU/taqwuhlAQ536cekga5GTS+Rlh8iNqOortr+XJLcVXoRHCvd?=
 =?iso-8859-1?Q?yZXGTWVXKC8my4Rx5xZx6ExRpQOGgXZ1ByMTjz/WIaH+xZLfuur5VXPCU0?=
 =?iso-8859-1?Q?3R6+JvCmuM8oO966nkzL1gDu6bl+4GlcsdY/6DerUowRbz9nHwkRPruzb9?=
 =?iso-8859-1?Q?237LD7BMWIdaTIPgvSA9/RrzNShLIGYKK2etDuXawYfSDMFHzckap2SVM9?=
 =?iso-8859-1?Q?jQbQwL+GJ0qJqPFuTbGR08wxlsy5Nm9mRE38t43fcl3rTYnMaazEvFNkET?=
 =?iso-8859-1?Q?/x+lUaKpntLArPPgBqoeU+ApIUe1l0MBdDWoQYHZ5zNzDVzyAYThigmq0d?=
 =?iso-8859-1?Q?KhxW5noWxbX6Y66W86pkeHZOuvJKnNNNJ++/dpWsNPsV+KHKHvHh7QMh0/?=
 =?iso-8859-1?Q?oWrPs2Vd4xfzS/bX91z+2YimdM9E+i9QoH7E/UZoobue/ycTg/e3O7e/j3?=
 =?iso-8859-1?Q?1sDovRvsHptn/wRv1d0yrPfXEE516MhLSGvKSz/UvZzOjfLqw4OEngRdyO?=
 =?iso-8859-1?Q?9b/iruryz64yA0BmuBXlZ2wDfhTpLL2O82iT0vWzrrS4/CnbCaOIE4A/Hm?=
 =?iso-8859-1?Q?EiI74mNopPj0VefLmu/IjhPok9EONOj0vmJ1SuSCVeffTqTqpexi2ZW5wu?=
 =?iso-8859-1?Q?JR/q9cwJWiADwYqp6luUUvLuNgsLZr9hgaarcys+TZhJRiKQyQBf8tjKNL?=
 =?iso-8859-1?Q?vVyvxxuFd9d+PSwVxTzX4IdHfQHymuZ1Tpq/ZANvKTPvI+waJhISe/Nk0v?=
 =?iso-8859-1?Q?LPRqO9fmrKYGp0i9W1+qdAb5b+uxibNxAofCWgXEMs+8/HCoL3C6lQDN0h?=
 =?iso-8859-1?Q?IPwgVTwjcFDBnyLuOWPRYS2l+bnLXMpeqWyNdDkW6bAJeGXEsKbNpY8UJX?=
 =?iso-8859-1?Q?BMypUG7oNo2V9BD5oSPeNrq91Y0bxYMGaKW5tLI8svwc5SCoBPUiqmZ6Oc?=
 =?iso-8859-1?Q?sOisAgEP/I6Y/b68/gU0mm72x0fE3GRGLwHskmyAmqIkpzv/xT5C4aprvl?=
 =?iso-8859-1?Q?88tPmGcRwmHPCdGlttIT1imKAYFcm7/bK15Ne2I9XYUf2ZspCG+bpPCbi4?=
 =?iso-8859-1?Q?LmZVhFe3VHGBgt6ttJmEAuLVTnM3TOVeslRWN36+wR5FiePCbaKHoqFkHL?=
 =?iso-8859-1?Q?saZ+pZ2Uhrs28OYPcmjQhTIKA707JVn0Z1zlffNWWksq3JqCWfbZ8AK8SJ?=
 =?iso-8859-1?Q?wJnrtOsevCOqnCGVSo8umLwLuGManbO+3V89PIoStKH0DUmMj+b7Kzw9MF?=
 =?iso-8859-1?Q?mWPTK1fmotYF6arfMNHzn8yrCzojzxt1jU2HPjAmKers4mzS+MqP0/bz+J?=
 =?iso-8859-1?Q?pyluvh2tV1soHqpqUR5hcWL3TuFxlp+jFuiYtjPatx0ugt0qu4v7gC3Er4?=
 =?iso-8859-1?Q?j5h0Qs07NmlhR8y646kdar+lLx/RnvNYlPewNCD3LjWZhzT6By7bRpQz/A?=
 =?iso-8859-1?Q?E8qFGMwINbaEFsa5qHH5A55aCei73LqwvoVp6/CameejW8/HyVL72WgElV?=
 =?iso-8859-1?Q?DsKMrKM+PmxJSyuk3MzrgNW3QYb4aBGg+plmjcK7is3eLZxZZ7JYzBvFFv?=
 =?iso-8859-1?Q?xmvPxWRgukWkB+HVvO23oUrSg3fykhs9czJQecqPfcCKCy34m/VBwkGYPc?=
 =?iso-8859-1?Q?WiGXfS40lA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1850c659-a811-437e-d9f4-08df652a4299
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:33:48.9874
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i7ZOYqI4Yvqv2Ix8bbyjAYl9hrkEuGsvb8htYeTcC6z4lIEOdvIRpeVjrTVghKLkMVZc0mohaDABRcaZUXsw4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR00MB1663

> BTW, these lines are wrapped oddly.=0A=
=0A=
I'll fix that in v2.=0A=
=0A=
> I think that it should be possible to have the=0A=
> above code in yet another helper that is used when we see (O_CREAT |=0A=
> O_EXCL) among the flags.=0A=
=0A=
That works, and it's a lot smaller. v2 has a mingw_open_create_new()=0A=
next to the other helpers, used for O_CREAT | O_EXCL, and the separate=0A=
attribute lookup goes away. Only compat/mingw.c changes now.=0A=
=0A=
The full test suite passes for me on Windows, apart from t9001 and=0A=
t9902.226, which also fail without the patch.=0A=
=0A=
Thanks, Hannes.=
