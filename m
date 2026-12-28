Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493636;
	b=scTdlK+swY/2MpXGHg2IuEFnotbLPHbta9EH1GsWUBL29f5n2Txi6q6P184bfcYYdbUU
	 +wI+PNpVOeFs2wSWfmfRqI7HeH/k/IhXfNL79boklcTEgVWCBin3JJyK3+lReIG9WLRIh
	 XQk6bulG2OsLEUtKD3M06fuxkQaE3y4vMdhGzmZxGuoxQGaKOOtMGzmOq5e9Qh3K65ce0
	 Ebk35xjeyFUeVyHLxdUqLo8hhnQIMR2+ea4sZd1l4mnf5C1s3/zLUmoZklhJPOayVEiel
	 hkPxTiB+c3M8AYVE93QiD+xKPgdbLMPmQjSZOB4cuTsGXjdT8/ge56lEcrhY1kfPjnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493636;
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
	bh=7jyhWGoB8kj4m4Plm99vUGiDnYm5bY8qJ9KxRRg/4eU=;
	b=to5ZSpa/VC3xlNwY3epp3xRUc8PhqNXnnGlQjiuuQQhts1xsOkoJsdWdADukvZ6iJi0u
	 VB49vjKQDCLO1iiP0Wwjfuvw9Jf4OlF1iZH4vEBd/VXXw4o+8VqVYBBRWmud5o86KZ4xC
	 EgghV0rDiy3zG3JsFlUipl+Rsob+LsUbDLzxVbBU24Sbi9MHqQAhO9b7fL6dyYbzpyiys
	 NVPqmpV5zWLdC509u7MYQPDl4/LgFVMKXyYf1SqitvHaU5EJsheqDyYGm8zD2Jv/bzhVV
	 MQoRZ00IOWhUg8ahFVEsqTBEpvlGFAMH9mXZUZKCVrmuoijRUmSSjztvdlC3hKPwtSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HH1t+7dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.85
Received: from CY3PR00CU001.outbound.protection.outlook.com (mail-westcentralusazon11021085.outbound.protection.outlook.com [40.93.199.85])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5748C606A68B
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5748C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HH1t+7dp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiadGp+eF+7Djo/hLnl0gwN/oCGIYW2hFlMHVuVsMBxpz21bL1cwdo+S97RJbfDOqYCs4fvFINvHxctcon5Iuy0f61Eg2k0fX9IzKO4e52KRpWcB8T4VzqhUnh7aPfPi7rdjluwtBwfz7iaHcUC4NGTDPVxRKyHT+YxSwpWmDa5OqU4TynpCj61KkTXzFIsutVD+o1eapzHscnpTWRJ5DDlItXyE09mfKpp6FEilpwQG4IZlN3w1wsfkAkTqdW2yLuvctbMJf+hf6wyFu4ZujQZnlHcNHYao+GpJe/8XqjSgwB6tZLZcVi/c5Ddhp+dcEazlFR9GVX9jRSvVsq5NzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=7jyhWGoB8kj4m4Plm99vUGiDnYm5bY8qJ9KxRRg/4eU=;
 b=Prgpn+TnlNzJKkOB62fVZF2rTzGFU2u7GRTQsDUB8XObogqHszw9Oq0MCcirrdddTChXcjCd7B/ss1Jh1o51XCyPWvUmsk/hR6JwYy3esbdG75ghkHE52V2IHbvqe/WQeGJqYg6IQ1MEJ+6IBjGMM+4BKaOuBBtsMqFKma+kVWSgtnSWro6AQJoznL1AJFvzfF2Pz2cL9eHcoq0BnwxGHcxo8nPMvSKMV2R5WNu6x4CNor3ES3lpwSmk0ft42Jz/GE+ePL5Jpb7vJUiF5HYnFNSRYSGXJlaQRmy2h78bnIjeX2Nyi8P7Ho2keWIy3WLZDWhwCBBxFC0iT+jGfp/7lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7jyhWGoB8kj4m4Plm99vUGiDnYm5bY8qJ9KxRRg/4eU=;
 b=HH1t+7dpj0M7TJQ3yEpwpLUcR/txDNUHXtzb0mAeL1vWA4PHkD+cRwsCrDFBilH2ny/z7UKgBVwBRnyAfI+vfAHAffn1rEQjzN86URc8T1SgokXSih1t6eIR/IjW1cZT6ZAk7bJ9B3URCDB3CfI9JJm1VNQA6yo2n5QW0VaGUCI=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by DS0PR00MB3638.namprd00.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 21:33:52 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Mon, 28 Dec 2026
 21:33:52 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Johannes Sixt <j6t@kdbg.org>
CC: Johannes Schindelin <johannes.schindelin@gmx.de>, "git@vger.kernel.org"
	<git@vger.kernel.org>, Alexandre Zollinger Chohfi via GitGitGadget
	<gitgitgadget@gmail.com>
Subject: Re: [PATCH] mingw: avoid lstat() after writing checkout files
Thread-Topic: [PATCH] mingw: avoid lstat() after writing checkout files
Thread-Index: AQHdkkHbFSdluWBN6EyiUX53fxne1LdvXuqAgAOihfE=
Date: Mon, 28 Dec 2026 21:33:52 +0000
Message-ID:
 <DS0PR00MB33999511A1803965C23AEFC08022A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
 <c031a0e8-8664-49b3-b714-f32211932c4f@kdbg.org>
In-Reply-To: <c031a0e8-8664-49b3-b714-f32211932c4f@kdbg.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-28T21:33:53.976Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|DS0PR00MB3638:EE_
x-ms-publictraffictype: Email
client-request-id: 786ad34c-6ee5-45f1-93dc-d6ce64efe382
request-id: 245f63cb-73aa-4121-bd27-08df652a44be
x-ms-office365-filtering-correlation-id: 245f63cb-73aa-4121-bd27-08df652a44be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|261223233116899003|376014|22082099003|18002099003|38070700021|7146999003|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 ljMUcOyPb6lrIW4Xp+7OlwqZI+R7D7AYlF9c0ThcisYdwUQKjHCzYBp+uk90RWs/CHWmgzTfMii4zT1Cota6DGJaE0R6GXgOajwmFWZSIKjfNsQCls9f1A7ADJxzlUkmWgse6IOKYe6/cB+GBenI5HIqnFyO9X8wHE8rs12JPs5yk3ZVG5msqzMb/lz1pxZANxjipSO6euXzZm1RSmu38vre62RjrnnXh+YGXndvxdjG19+16Kq0OXiZzpbBygKECsIjo+6LbtDtRfOLfrBnltvysODHqoPuDkXcRehPV+A8JjFYRgbKJMv82Nmc0RcwMBkpcifhw4vGVDPIY1bitR+gL+NVIclde8ZZbYLWDPxSraW7AxSiE/vlQlZ10sE1v0WrMRZwI2oTsdUmeUwEGNUXxLKX2+OGbvwi47clqujSY7ASyvfPYzAbVjGG2Eu8IytMYdG//V8gsad1tA5JIsh6yvj7E26pZPBvnDlCZckf26Up1EhuooNd2X4zo4j3NPCvbIciIJM3/E7vUNQg8NJbIsATH037Rv67RvBslmx9R7n3B2eEWNorBY45oHrXat3ujjvZbWMLKvCo71M5oOPlw1uHnWcSR/nurSskVPJQNSBsrFBLHQNvaFF4AtoqHnu0aoGFAUPnwUncHWHdyXQupJMT0ngBcwNKt9DZWNot8DtSOpjZuSaV4rgwNK1NW4y4CA2+c2m0Dt6x0HSVuA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(261223233116899003)(376014)(22082099003)(18002099003)(38070700021)(7146999003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?O+W81ovCW1W2DRv1/1F9KncBI9VBJJcNACsT3YgqjAynYyaKqFy5zWJK4V?=
 =?iso-8859-1?Q?CdXrp0k0jhNlQhBulqyNP2bu3Y+fokTaqZ3XcmhqBdndmEo3UtBfyvrbnO?=
 =?iso-8859-1?Q?ssiDoDNE/GydJLC4umwbWsY997d2JPY1uDi27wMScgd4iuOPuz/dFRbxZJ?=
 =?iso-8859-1?Q?IQMRj8QFtsTAd8x0vRy/TvZFDUEj73NzL9ZJc2i21nYVZRhwz0+1FG3oSr?=
 =?iso-8859-1?Q?3W/b9w/2I9f+EU9pUJ9LZ/ilt8HDXljRqqVEIONw+Ev3GYWQiyMh2KztTr?=
 =?iso-8859-1?Q?PSXKPBy9AGIthbShQRPx3CqdP/SeRUIUpmI9N1nmeIZjDBVIfsfJRioMZn?=
 =?iso-8859-1?Q?Wa3VuFSKs4okLglBtjeN1wdXZ8EuDOILSsU73pmgAGWI4UVNmqs0k3vYvK?=
 =?iso-8859-1?Q?X2nCnlLc77Gu7YyE1EFM/ooK7opQZH4BoBDVjoABwu8qomV8/QD7J06sui?=
 =?iso-8859-1?Q?mgk9C/YIqhFdRIxv5vIEMwbmTkjSEVAjKRWjG7xPJrA44QadqhgIXBgUeS?=
 =?iso-8859-1?Q?AF2QkfdfHAMs4qNi70Sblja3m9F1fSrrcQAUXoxtyCpGjlMUwLM+9HnQT4?=
 =?iso-8859-1?Q?ihcriSx1HKXgGprdM7+17MbENKax9q6BZap0z+QvpwuhH6PCYFHscTOp+e?=
 =?iso-8859-1?Q?VLDItlepF8TrMpXnRqaVXGdKCjWU7hK4SFjWQYMrRnGXCdy2lZ1ZD+Vnw+?=
 =?iso-8859-1?Q?VS7vAv+iU2oUsbOcW46ACO5Cg2B6Pss8ppUUUXxBY1Sp1q6jqrNagZDfH/?=
 =?iso-8859-1?Q?c/sS3T2aoAAgL1Kbc3qo4jq3/IEoSSM9CV6I7QmBNpUpJ5g2PUkhEZMdoo?=
 =?iso-8859-1?Q?6HuixFBr+aAEV+wnTWSm/CYNTKU4i+GE4PZ9ZGgi74H3xkR+UTJfEe5whJ?=
 =?iso-8859-1?Q?jtzmLjUbmD1mKt6L92Ff2GVwbUv4Qsf55u829IHoGghrK+2i0x3YWVc/Yu?=
 =?iso-8859-1?Q?8lAD+Rr17+h16mRqnnBP8c2ux6gx7orsGjRocIumHs3vNod8AQJl/XSYUe?=
 =?iso-8859-1?Q?jWwVISr5Rp5kSVBJzIhwH73O5U3K3bCsh8bjvWjMvIAYMjIqbNymkKtzRF?=
 =?iso-8859-1?Q?RUPAxRZx3Y09wg2SMhPWecbw0AfRHv17LrzT0+TWi9lv+G35CJgjGmOBss?=
 =?iso-8859-1?Q?ckkghhMH2yosmG9vBNTRSEk8G53dEoHKFC3pS5Ots5zfVWsf0Pnp2MkFmV?=
 =?iso-8859-1?Q?zZPJbgIQ8Hyd+y6GpUlzt7gi2N/XgvgQnDBbpoUiw2WLxOBV5MlSNE/P1n?=
 =?iso-8859-1?Q?pXThJablSGP0TzLnazmcrrDZHRKLGoSq3YqHtCFj9zhQw7o7LiJxUY7479?=
 =?iso-8859-1?Q?rMpQJdgI0gthRRtaEwhvLo0w9WLPnESV64//85GRg18it0lEaY6oH+uq5x?=
 =?iso-8859-1?Q?gC0XRYiEdEZhjHRNuDuU4S6J06VVNKM4Fk7LeODhLWGQIDZM/XKC+WKGA9?=
 =?iso-8859-1?Q?ECiu6o6Bic7LCLD08UZw3cHiCWS/BUsVKwnqqvfnyUjdS7h8X8VlYtx3Ci?=
 =?iso-8859-1?Q?1L6HXSChnJyCKEx7h7+AswEz4OQc+nRMiieHdOg+2L55dHdkHvrPuOUuN7?=
 =?iso-8859-1?Q?HZFvc9YnCniJjCWC4zrNaSvaaQDquMUIvTOZF7qKyZoBqddGQdv5An0e5b?=
 =?iso-8859-1?Q?tyojvJNJ3jrhmMBpmDR3G1Wl06+BmV8u2FjJw9DPRGkOsKAcUNPInQ0Uxo?=
 =?iso-8859-1?Q?RFO4TYZV0l3U4rApt2fBamlcR7yuayCqVifvW0li1hQCBxWO9Cd76LxMbH?=
 =?iso-8859-1?Q?BT8sRWQg46EsW4/2EGUtTaX/OniZDa9G9BM9uu6q3RN4qOkiADizPHGMgo?=
 =?iso-8859-1?Q?t9LFF3B8Fg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 245f63cb-73aa-4121-bd27-08df652a44be
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:33:52.5380
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2Cqfbg9mYjHa1xbqQgQV03f1e2kCpZd/yPAKUSw/wTMeEMijQ3bz0zCmRTIqY2uJG3peRSSCvGXAu8Z2FRzljQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR00MB3638

> These two lines are wrapped oddly.=0A=
=0A=
I'll fix that in v2.=0A=
=0A=
> This sounds like not even a later write operation is going to change the=
=0A=
> timestamp of the file. Is this appropriate for the use-case?=0A=
=0A=
I think so. The freeze happens after the last write, right before the=0A=
stat data is read and the file is closed, so there are no later writes=0A=
through that handle. It only keeps the close from changing the time.=0A=
=0A=
> To me this=0A=
> looks like we should replace fstat_is_reliable() by fstat_written().=0A=
=0A=
Agreed, v2 does that. The UNRELIABLE_FSTAT case returns -1 rather than=0A=
0 though, since 0 would mean the stat data can be used.=0A=
=0A=
> Can we not just reuse the current repository instead of making a new one?=
=0A=
=0A=
Yes, changed.=0A=
=0A=
> Do we need --quiet here? If the test fails, it is usually helpful to see=
=0A=
> the output.=0A=
=0A=
I dropped it, and used --exit-code instead because diff-files would=0A=
otherwise exit with 0 even when it finds a difference.=0A=
=0A=
Thanks for the review, Hannes.=
