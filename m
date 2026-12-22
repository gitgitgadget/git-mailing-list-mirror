Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915802;
	b=krBlUZO8261NsXPYHB4HWl5KFJH4TNwaR1nxHqcDE6kNdrpBqQvmm5MK5e/EcOsxs9L1
	 cVMdZyv+iB3So221/vOVnPYY3hMZUCX7HhvAn8qMeyMF/OmZSTxfbzwe8HiwUp88+NClc
	 /e+vlUna9sS9hNzGAhGzxe0WxW+32692M73CvtohbSFUnWlhoRuDjZBlZFtQiYaBzViHp
	 nbxrkM/QuVp+3DOCGVGqllil0xaoQyN7o+03Nd3utLcxF4S/rITuw2ySs3bkSFM0Bid4J
	 dcjkWuhcpPSlzQ77L9mlodbY8Psaaeeji/vapfoTQ5kk6F6so0GDHq1jzV+hZvrPIUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915802;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=e0ocfi6MiZ6TNUku+eVHfJm28PGoufm82yRheccWPVo=;
	b=Wdmqy/ykubxwkpPc37sQMAmYeH/snMPq9kek5Fk+PSV3YCGGbm9rvDFdlnqI6wMUGhro
	 btWE3ZKIInjOFsm4Ock8Mj1mfNPGQ5vC8u/eF4kD6FotLkasJub0QI+RUMbKIqoNv0r4a
	 w3dtO/7v4ehzQLx8zlnRz+XPkW5zLTwPgncXm2qobl7dw69/uDuSiQbOZ4osVvcnBV67i
	 7YrmaVNwbCoMAYX+G7NGaCkzQJUtKMXnsQbf19DmrO58RncwNjKXbTs70m7+vio32G4CJ
	 DX7TDYTnVXqyk6w6KRkrIzaWSJyIeW0RWyM0yNL6K6xpPvvfXM1P8owVaCiW8imqi7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="F/biWptq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012012.outbound.protection.outlook.com [52.103.32.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1AB606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=F/biWptq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qpWf2e6XBXsewM3AzFD+AvZG/9p3CQaw83FeF4LXojdP0QenWo8D2m/oOu5fFDzrTl/C+NnMyeov0YK+8ZkWuLitz+vp+40sxeT5ZFLy0Sb4+CPDR4lbFvaG40j5R03P0V6BTquyzOY2dsMUDeMkebbiCC44nL13Vn+6mozdk7TvU7MQPxy5YQpGYBHxlsrVt0mWFn6M+NKYcSkSkHvmZDqsENABU6jCgixD+WuoG+NvK15V1/Ewzynk23ZnkV1sC71gYGyI77lS7lYtGyRxZR/ub65bJoiNuzzz8+fG8MJz7HN+pokDBT9HyxqRm0FN2t1qdzQa+3HyLosFDSCN/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e0ocfi6MiZ6TNUku+eVHfJm28PGoufm82yRheccWPVo=;
 b=goXhr0yJlSQ3f/z9qDE9h8dnD9tSCo6S0xXtnrvV2umyKtVmIY3rgmfKmotTs0Y3Pt9CiOPUDfBgNmC4RLAs6NEUeuJtjTvcHVstQDz0gU6DZOn0X/7hXf+VIxiBJKrej06VS7ZbgEZbnA4Ww/8Mcg0juM45T9PlTL6Ozc3J0zLGgOjnOVR8ExktlA5HKoyjTxd7Y0a9qG1vxsi3CZDyuLjf2uDtDy0Vu9O9JJ9bIU6NNgYUWzdr+Voq0cj5bf1FmiRE8EoAeYfU4iJ4mNWws6jQEgI/NdkubZh6YBpD1k0TykY9SBNw51YLOewk1WcZn7VMlhRarIajL/y+BnIsaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e0ocfi6MiZ6TNUku+eVHfJm28PGoufm82yRheccWPVo=;
 b=F/biWptqt6084MuZWVoFU4M0/49x9gKsM4PFUUBvbAfId9s37oO+kjTvRFse2gKtL5b8lF/sxacpvib8V3KbE1KtuEOz591OiCjEUFLJT3n/oaxIHFp2fbXBKlMAOE35KqAgaosnHYnj3p3XPGJzzRWuRKN+DJNsJK+dnrRsemThY2WMyclhC1GgPgPknZK8uMisV096r17HVCrJCAcq/JHlEwlc22go2q9XsfIo4DSI1Ltydqep/PxDiyEM3p1UunAPAlkt78tsepAEE2uQuVTC+JxguuGni9iCDfnOFyKoHi4Da3oxb97+xX99ib3YYXCqIRp4r/pJMQH1hbxtUA==
Received: from AM0PR02MB5538.eurprd02.prod.outlook.com (2603:10a6:208:164::25)
 by GV2PR02MB11249.eurprd02.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 05:03:19 +0000
Received: from AM0PR02MB5538.eurprd02.prod.outlook.com
 ([fe80::f9b6:bfbe:1bef:4e26]) by AM0PR02MB5538.eurprd02.prod.outlook.com
 ([fe80::f9b6:bfbe:1bef:4e26%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:03:19 +0000
From: Zunnoor Awan <ZunnoorAwan@hotmail.com>
To: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, "Johannes.Schindelin@gmx.de"
	<Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH] compat/regex: remove pure attribute that breaks character
 classes
Thread-Topic: [PATCH] compat/regex: remove pure attribute that breaks
 character classes
Thread-Index: AQHdkR4XzRnjwFxf7Uq7mD4hWPKabrdnaXqAgADOjZaAAEb6jQ==
Date: Tue, 22 Dec 2026 05:03:18 +0000
Message-ID:
 <AM0PR02MB55384624D556586A8D48C62FAB58A@AM0PR02MB5538.eurprd02.prod.outlook.com>
References:
 <AM0PR02MB553840C67DCE1C80B842AFF2AB592@AM0PR02MB5538.eurprd02.prod.outlook.com>
	<aykZ1sEE10CQ3s7D@pks.im> <xmqqmrpy5eqq.fsf@gitster.g>
In-Reply-To: <xmqqmrpy5eqq.fsf@gitster.g>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AM0PR02MB5538:EE_|GV2PR02MB11249:EE_
x-ms-publictraffictype: Email
client-request-id: 81018ddb-1cd3-4c34-89cd-1ca033b049b7
request-id: 48391145-7be2-4383-9f44-08df5fe8e507
x-ms-office365-filtering-correlation-id: 48391145-7be2-4383-9f44-08df5fe8e507
x-ms-exchange-slblob-mailprops:
 zZTkHIKWWP9ynys4vMVANsqrUe+CJJVrjBWZE4m361fZyh6FSieVi+nu9ZO452c3ZPtZ1DK2SKcfj0u1IeHDZ+yTpEUsE8An0tQpSCNvnypi9T2GiYt5FoSBrBZK+K3boZXxQGlVgX6nm0hWLRSCK1vn94FIBCFJdqVR8/dur5bZE5ZV3rkf65KSsz67ZKY38heDiPxbI5R6G6riONWUZZZP9qAJv3TEmh1odmApZte7VH08eE1qiX1tVdt1cviihZmqMwOtkyWWOGCQ0xUVL6AQDt/6IHKF0Kf0bdw72a9tB4740zb4DJC/npCpLJXeTQEnFmEKFmYWDmALyXicXv+yqUMkW+kJhR4M+ovzxUyLiQvgqAE/Qxos5V/Yx8qTOBSgKKYrTg1/7c8JuoMnpok7c3Yjzet0kw/CsA6A3p+dsjCVOvgVOpiVq/AsXT2WcQpwRC/l7FGHJy52mPaEgIyzaC6IFsLs2wtGjSIlUPeurIzYPFrQ72B2hQKIg2icdcEeKJiXd8elxkKErzh3Lrcj3R8OHRrCo5cb+qncCs/4Q4QuXgwNNPYSyNQ9ErgXOtKYS1t66b/AVz6YE66BlDg/dLQyPrvaslZOjVGSAawbF9XtGKEOBzu2o2VeahGco/oL9R4Y13FrMXsMns4VTnHMQchknQIAxBCkYyYmjGq0NGzoJ6Ifxw==
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|8062599012|8060799015|19110799012|51005399006|31061999003|15030799006|15080799012|25031999004|24021099003|40105399003|102099032|19061999003|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?yQ3i5Dh0SM803o1QzzY19MesYJEWw5ieQCpLTtm0kFv49MoOuz8icWGJBa?=
 =?iso-8859-1?Q?uaDqExNXNvtNQPB+BbKe1Ai3LsJeEnmIn6oS+41JD0XvRU6tpFTnLX9XRi?=
 =?iso-8859-1?Q?4XhRHBoujaGZL65ZMKDKoVGdEgQ4Jyfl+gUsx7FMuX0oo1HhREph78lGBc?=
 =?iso-8859-1?Q?xGCjQXyOaym22OYpJu6vDFnJTxvexkCUd4h6e+bsBtueeNTIuugyEngm7N?=
 =?iso-8859-1?Q?//nByEmzHEDG0MWZg33PJj14oNcalVzV6W004uSE07PL4Rp63C4CDOZliB?=
 =?iso-8859-1?Q?Lf2PvO99yBUEfVkgjNaM0Zw2FGPhCaj1bezQ5DX6EVjED1fT1yjHKcOh7X?=
 =?iso-8859-1?Q?wQZBqym90N/Te7YiIUvllN3XPyxMWBvyt0+V1+NAQ4fqpBxFUHPpaUcCKL?=
 =?iso-8859-1?Q?W3LZL9rS3I/gz0zVVACZkZA6GoQOtBXwGbv4PI4I7QTNW1c3GKqsRMVuKy?=
 =?iso-8859-1?Q?4w4JvcAKVeeSw/5X9omy2uk7UCzfqdL+Ijjbb8I49huHyrFTFewX2h2vj2?=
 =?iso-8859-1?Q?jz2NvGE66zAByrK/rGY1JaiHWFDNFjmZCngYAKYFRRa4AQ/9+t6th5Tpuy?=
 =?iso-8859-1?Q?IsAZHYk9m1w3/Y2r0MLcvRwr5zWItOqfzQkXVoSanZCiuWnSFE+55U5EMG?=
 =?iso-8859-1?Q?Q5Jkq46qBXKS/QYJ8BRL+UqYzclcK0WqhH7NBkU456RLVbBMzA1xw4t9lA?=
 =?iso-8859-1?Q?5kL2kkbapkXi5jreTvI5VVCdL/VBwRopZVU8O20fUp1wf4HEzgcNMDpOBD?=
 =?iso-8859-1?Q?wvaORJtbhHxXZWlRcmyBJJzxGvS9i+T9JteTfL9ksqBozrLOoAqJIgnjO4?=
 =?iso-8859-1?Q?MaaWblw1hCdlN9bs0XW9p5uCGRGkXlhJ9ks2RqNew6R39gpmVSXJMA5oXR?=
 =?iso-8859-1?Q?ljvZgFp7vYZahNjijdW9VTrPJDW3INZ22ndvBOf3qVEInAV+8+YsNTO35x?=
 =?iso-8859-1?Q?C/28v7ZfmTOz6gfuyxU5lqwFkMVmCAeZm1OJ7Hrf0+CmfZs/a04jTSlyG9?=
 =?iso-8859-1?Q?O3uqmItsHaF9qExwehOCsHq7RerJiYXkVHQZiw9I5MPK/xzzZB7C+42u+t?=
 =?iso-8859-1?Q?6x88/T1Xw0KyQE50UAkydcw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wBEH6UU7PmKKzL9gZZTEnjtlLrCMtsHir+sD5pYZANI1OorLjDTXHXU3ka?=
 =?iso-8859-1?Q?W35DW4Odb+yG9X5ZXUXjQvTJGetnnBubrLDTiommTc/+7pptrFkWRg9rXN?=
 =?iso-8859-1?Q?SlbPNEyqpUYyaZmsdC+OMYNbEPLrTE1d1gKsIyWwp+sbOFS4jlzQTKuRKW?=
 =?iso-8859-1?Q?LgcpALa8AXQP87urZkyY768K/2Ow9bb+wFRoRMhm4FL2P3NIr1PHPPkJTL?=
 =?iso-8859-1?Q?5jOHCvhFx+A2M16FLVnQV2fewzMldsRqXGRoMkN4oATSOHQy8QSSJ/C5iQ?=
 =?iso-8859-1?Q?UB6FqwwPWCg5vKrL/yZrwBIO4tI+oJtTYXS+38th3b0gwqSqMXbn22JinC?=
 =?iso-8859-1?Q?rsF1GWQKSfxuhS/iHF4x/ASFurjzuygwGVuXzQd7cLGzwGD/n6DAkIFArr?=
 =?iso-8859-1?Q?GbyXZzYdFpzO6Jqf13ohrdhWiQywohx4isRd4bGt3p0u/idccScaVWiIqS?=
 =?iso-8859-1?Q?8vtua7p/AVoDieH76n9AjMhFoq2s2AvC+uf3jHpv619lMUAzOgtE/XYU3U?=
 =?iso-8859-1?Q?L83vyUbkjANeycTDMjtmQXPTh7tL/WBfjyPf/A86D6/3uhEKYH+6ZeLr/J?=
 =?iso-8859-1?Q?/hdSjrFP3EnGQzgyew/blK5pMFlcZVy47CWZtzk9jOrWEVDdwlx3c3KNxs?=
 =?iso-8859-1?Q?TXJT9JhSBgxTgWKiN/W/HDsozXzx1K0Zmm2eeLJVWeCLayED6L3ulkmr5C?=
 =?iso-8859-1?Q?8xeKvWVOQN/4584gKQXjZhBQ7agwIu4I8VS3YbTJthGPJ3VAXnnznjOPT1?=
 =?iso-8859-1?Q?9uHhnE0A8muNbk3idS4N5/RDqLDj7EfsM1zZ2a7B0nOaOcV6mXNVfqRg/0?=
 =?iso-8859-1?Q?g40+9pAhJfl/SNNwNDwegmA0xU5lA1ZrAIUjfqBsQoqdnEDAKze6WnOlKr?=
 =?iso-8859-1?Q?MElA+mC9hF56P/mHK3G8NyIo67gAyKWrA69utYeD3qItzWW23qEtOnIVgt?=
 =?iso-8859-1?Q?q4fg3k0VCSBBiojwTHu/UQXhRvcFJE3MYFsJW+hqbU965wJfFbZ529Idzw?=
 =?iso-8859-1?Q?srV3KymZeoBkCFe/rIiyXdkjPsIrvZhLDqushcnXJYu6Z0ZQ7ZxJGtj0O0?=
 =?iso-8859-1?Q?VaXj5ZNe6RrUeYcXMlJExTUhswwfyI3HdtcmBt1J6VYrFc4xGADedO4Gd+?=
 =?iso-8859-1?Q?T3SQ1qxKfTHgTTCpz4hfhTt75vL4ffXAUt/oU0vpBGfimF6AyyHxMCeDiK?=
 =?iso-8859-1?Q?7hH+bYEBa/BvvHm50naF9wQNKRKuwg2lUwScZlOaVY10n5tWmvjnogwJBW?=
 =?iso-8859-1?Q?vFLZD335wcAKabmQ5EPdxPTYaft1H7BgGLu8ekJfaGZCXEtwbyg6o0IbXJ?=
 =?iso-8859-1?Q?7gt5dmjjwiLlbg+ZN6gHa1dZ0gsGUD1DNIh1S/M/8ZD84tR+saaJ3gOHmv?=
 =?iso-8859-1?Q?uee5/Kqbv23NTmVvl3RFm8qz07qd8aiA5JJxrFtTI12FBV+F+7vTaJhPuB?=
 =?iso-8859-1?Q?kHEId0rH+MgSh1nM?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-9f624.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR02MB5538.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 48391145-7be2-4383-9f44-08df5fe8e507
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:03:18.8898
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB11249

Thanks for reproducing the issue and reviewing the patch. =0A=
=0A=
> Out of curiosity, how did you discover this issue?=0A=
=0A=
I am working on the verification of compiler attributes,=0A=
particularly on how incorrect attributes can lead to=0A=
undefined behavior and miscompilations.=0A=
=0A=
Best,=0A=
Zunnoor=
