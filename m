Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493366;
	b=5XpS83eDorFJdIspNK+48HafhDVsBQS7Cj6plhJzo3kjYRs3zA7ZGqVOCzsoh6NXltkG
	 lZ+Yvwkvx93d1TywhZyj59R6Kw3Sc9rR+YuhwMPnQ9fwcEqjiSCohBO0N0Jo6mVvrqNFh
	 YnpWX/w7Xo20fctgI+DgQOzFd614l9RTKUinHkWMzfeuNnpQPPQuRZXiXe6GecXV1MkBM
	 mJSbSzPnvrBxHTbKBKGDU2Ts3UDSqKWPrQb0Fn1ma8CD4ljcsS99N/A/2vE7+boTJVx1e
	 qeZFrMG6h8r2xyZGPPCYGUl6RbLKz8UMAJb/mblpdY8uyq8aS4/luCQr1IPgBE+BQWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493366;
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
	bh=j0peYFVRNe33Fuglpm/8z7nPZyG6vg4lKKIyYph6D6A=;
	b=0ruUvkZkHmxWCwPcz2QAdgjNEW5pe+GEiHbfedQE4qF1j0WjQLxH1J66QmCgXjWpIpmv
	 cBs/jwG8agTB7NRQdWJIjJ1ESfFU2KUOEMr8sE5MeEUPyc353K+jQZw91/zMCV86GiXtf
	 vm3otuGLlfxq0Ec+lvzgsgWhYZvwHb1p5IVAIpvPy9yjMvoxu+LWs33vZFUejfjfsZ+83
	 ntdKcegU9qSTLi3k8oZfQDsF9p2nPbkc8KGKLXqzaS1mMcTq+z1s+177AANcYTkvhWwck
	 c5nua59mBzUfC5L/aJgeDm/UpUxAaA6nDwi3GQceWy5JQuNWrDtEH+0S4H6P3fD334w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=QEPVQC8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.89
Received: from CY3PR00CU001.outbound.protection.outlook.com (mail-westcentralusazon11021089.outbound.protection.outlook.com [40.93.199.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49253606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49253606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=QEPVQC8x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUCFxl8Zvt1LcnguAejuJDKEqnMeU+UQOjsN+PeonI88TL4YhII/T0NIupoH4RrdOk+RK4lRzB2gZa/GlsPCxZzjb0bVz3X3gfeJJ+KgdOXBC0MnzwmF9a0HOiHK62OdlCXn8YzZIf2tWBbZzoyhr0p/htCNKSz79Tjn9OdB8gbcRXQlEEh8Ez/AjR61/TRln6RPS4DjtzyxAihLu4N/yio7X2wzwZ5m0rtjx4dc7NrADIPmkWiNEaCTbkOw8rZ1nzktPWHHJlI8+kejByuvcfOroPysOA/zb6uhMmJcUKCSEq8UynRWSCoDnrlOOiRpXfMHGakpQvpVp8w+39gYMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=j0peYFVRNe33Fuglpm/8z7nPZyG6vg4lKKIyYph6D6A=;
 b=XnorMqKnhOQXzR4i2Xqxxq3p3nYA9CGuRr5+17gYxof/D8fCYm+yEHaQ+JP4O0b1e5tS0+IiirjtIqMl+ER9/20EVCKxu71na+3spl/VJ2tNNzuGTJGRidLcW2rgu2jYOd29NWJnY21L3KV/FaOPNqxqaKw8JFZlAo+HVtONh0W3babFZwIz1sIct+Nd/W/Uapfozx0Zzq+F7xjT2Z3l7KA+a6Igx/2ts4IwZkVmpPAWFSvPD0i8CXkUfNiLYq9aiR77yBopsrxBuCIdRLOAOYrm4CnrdQ3GC6zjDlP8SX8UpyZLEwcOxJXUsVvgr7ephNDVV0IlyMnv+66xMk04Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j0peYFVRNe33Fuglpm/8z7nPZyG6vg4lKKIyYph6D6A=;
 b=QEPVQC8xFRp88tY2PejwSy2etnrxyQXixBWfatDugeK3urFtnE13A3cPb8z0r2mWYNk7ApiweAJSR3/hh5rcDYlC1pGMlkrDzfr7k9B2dYvqPY7dCsTDAx/7Xb6eVtdgzsNVC4zCP9yzwLccqfr2TrFJ7PYHHhOGwBBFYdN4+yw=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by LV4PR00MB2938.namprd00.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 21:29:14 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Mon, 28 Dec 2026
 21:29:13 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Junio C Hamano <gitster@pobox.com>, Alexandre Zollinger Chohfi via
 GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, Johannes Schindelin
	<johannes.schindelin@gmx.de>
Subject: Re: [PATCH] mingw: use CreateFileW to create checkout files without a
 separate lookup
Thread-Topic: [PATCH] mingw: use CreateFileW to create checkout files without
 a separate lookup
Thread-Index: AQHdkkHZBjsndoVJF0S7CrZl3NKLMLdt3FBjgAUjBnU=
Date: Mon, 28 Dec 2026 21:29:13 +0000
Message-ID:
 <DS0PR00MB3399C75CCDC7B2876830D6A18022A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
 <xmqqwloxxv8y.fsf@gitster.g>
In-Reply-To: <xmqqwloxxv8y.fsf@gitster.g>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-28T21:29:15.284Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|LV4PR00MB2938:EE_
x-ms-publictraffictype: Email
client-request-id: f47f1305-64b1-49da-b265-11507f5ed6fd
request-id: bf05f4df-cb7d-4107-6480-08df65299e8d
x-ms-office365-filtering-correlation-id: bf05f4df-cb7d-4107-6480-08df65299e8d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|38070700021|7146999003|10067099003|261022105027099003|261028144727099003|261026140227099003|4143699003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info:
 KWUihrmBfcfX1voAxiFq/7U0lSi+WUXbtkYyakXYqo0fdduNfEOnHbKYKZQagJ9rs9INhFNNLxS+fXJdU45cu3p1I+TV8K7DYGPgs33nrawveVD5fHNKiqWFJXDAi7hIpB/Iz+0wr+nrGxvygFJCxoGV7HfEVUfcxDwGzht4XT3XxeB7q1JwyScTsu3+O07bnlQ60Tcn32UIe5hZ/V8RuXwkodLJO04i5xxJYWpZs2e7Yxx7Fd0zaY4oLvRJINGgBl5JLEc4csK0CnziMv5w6Vc0aES9oYqA/qXprfjypaJCwRcShqJGzRR9B1sHIFQsgqhcSpxgTEXHbzrIgpDmxXtHIMfckamq+CZenmiLkuLSGyfy5oPv0pB/DFtGuYGRuzCGxhrAOS78eWdfw2XwkQ43LV+wQISavRlJP+nXkL4PAas1ZXU4RdNbFWFl0zkf2cXtr9UHprqJzQOSFTIkA0zsbBmQGIq+ZY6zM8u4D9mn1Sx84nbeZkYikeJj+PX3ujtN5DkTQs2m8M1i5CAglD6toQvJd2W+JBW5OrbWqbNRXZLLuTcHofaFa7z2+F+ksVojwbmytMep7favx1SviDoJKOVZedZZYtPGFRsH8qcsO8W6+HkiA7ILZClTFvP+qJA9t8EyeBX7aiCNwM9xclySiwe1Bw+RrIWZ5BQ+JoDByYV+Y7NuzsJu8+9PattHc+OrPKFYhk+iB+7/VleG1QWHk7qXWW5T+jDYS8VmwSg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(7146999003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Me4vbUBEEhDBLrIrbhmn+Dhzx0vogY/8DlBIe51LwutoiLGt9ZQFSZE+x4?=
 =?iso-8859-1?Q?0xJJjvSzFuKpfRhWqmxqLQGSrR9TfR3lN8s+Kr5P3nqWDlxQMZRVAKxzQG?=
 =?iso-8859-1?Q?bp83MIEW0ahYHHhM8Buuie9+Nw3S35xDCQtNUSMXFBIgplwaYocpeZkJES?=
 =?iso-8859-1?Q?U8hj7Pd7YG3kLv98xppbhIcQFZxNiOmQ9NAV/uI5Gvh7UOpTZU3s/RA5ak?=
 =?iso-8859-1?Q?mOKMaZoYmegG4+tGg83f/nV63+n+TV5LvvDB44BzPApyXFWoL9sHOuA+y6?=
 =?iso-8859-1?Q?guUAg1rHoGUgp6tckKnuTwjmZymVoK/YJIb9wgDSGsK2PE0sl+EvuTatZJ?=
 =?iso-8859-1?Q?hbSSciNpmjaD1tvjuWfqEkrASm15PDTwQDL5T9N3zGJV/8dDoBSS7EHQWL?=
 =?iso-8859-1?Q?KwMJp6th5OmglElGozNKJHPqCNgmZe+Jt2lbHnQDVVs4hu0u0s46o7i/hW?=
 =?iso-8859-1?Q?ukoT2WQ3cFcS5VIca/AlAFvesjJ8h7Zkgk7Ag5/yrNf8ZTukPunyzUqmgr?=
 =?iso-8859-1?Q?IcsQ2PuDiiice9P68DbFDSHa5mGC/KwryaAjjxHJhM5aUxY/iltPHTueR1?=
 =?iso-8859-1?Q?EplaQsn6VnmU+eGpuMJoZ0GjzgBhknxwJcmbTHXsG4mSaJBSD44J6sXkS2?=
 =?iso-8859-1?Q?ECIxMZVfVTYBJjSToCvcpXG3Zs9Sjahw3vBU0nUxM0S3IFfBvNHjef/vx+?=
 =?iso-8859-1?Q?OG4Lq24i+Gv3EYj7YGulbCdrwXiOBZgyGTvW1BQ8NgKR2GBUr1UxbHVLTw?=
 =?iso-8859-1?Q?0fTgc5Q8fUCSaGjOBp53EKyyslEVUU5EZFzgKTDg3Kn1MHx/EuBqye7CRK?=
 =?iso-8859-1?Q?+7UpVYwPvm9HSK5RuIGO4oTDjJo7G8dK09UoV3WVt2Z5j1sbPLLPkIPGYc?=
 =?iso-8859-1?Q?Lh6YHRLwqiJFVfqt3XKZwDpWNbH/1Zr8MatFSoWVV8lNjBOr8ZZJTVXoKF?=
 =?iso-8859-1?Q?TE0LvOW0yVTxatGObjIhxgQjLN7HXNSuCZKZ7VNOTY+aN7l9aeaJV/pFO/?=
 =?iso-8859-1?Q?Z/+L5N45oI10JakFGuu7rKiewkO3/xDZJYXkze5W/QXaa/USdFjxdddGkh?=
 =?iso-8859-1?Q?Ty/D5TLj2XsKRDXFfTuQPoXPzRhxfxLJE2/MRZh3YFcozUJLUbGjfCgtTe?=
 =?iso-8859-1?Q?4LlayBdPtOh977J0BMw3MyGN8cxNTwf5FcCOF5dyLhyltBBZfXDxxGTSvb?=
 =?iso-8859-1?Q?brznvDCWdmkUbKSrhiZQpXEgNBCXt9rcRFrokzFZI80MsfOHx4WB7JGpQz?=
 =?iso-8859-1?Q?6KI6uXCN6H3spNeXL5/5HV1ZS07aqnSQTf0cgOssgkQFK1RRlL48IxtEG4?=
 =?iso-8859-1?Q?zUA7wzROxnBfmFPh7XmK5UxBT1wrGuZxyHNwRr1FEYscxL3A1TrtDiHvi0?=
 =?iso-8859-1?Q?Sf7VZPbwNSNi06KgHvxdLONUR/jBHt90uNIidzwA3GM7N+UoFTsF4gbPTg?=
 =?iso-8859-1?Q?dZMfxSmCHPtglkwyxes9bXJRLd4tTY66bbXG410CirqleS4EBrN5qHtoup?=
 =?iso-8859-1?Q?gX5cBU3M5eQsK715R8i9gY22qph/3+XFbYlJeSGnRvEJ5kcykGcyxslUOC?=
 =?iso-8859-1?Q?PGAvDvcFkNakK2qyruxsei5DC7+VEvhhplrOHSDSy/2WmkAx7yrWyp7C8i?=
 =?iso-8859-1?Q?rt5bWZq/TrvRRhHu7uyGlajqjARKTZq1O7trzqKdKXmoEodfeKZjUWkXR8?=
 =?iso-8859-1?Q?NjbxC4POm7vYilIzLhwHCWY05eSkMIm79tTRdd9NK4G/NEf1lnGfCXUGPc?=
 =?iso-8859-1?Q?ieukxqIR6niwq40OU8V+huKE/3rC/gkWWMtoMLGt2WuhonSVzLM17aRMoM?=
 =?iso-8859-1?Q?zcttEhURp8+dNSnQmRCWjXBcJOQcPhI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bf05f4df-cb7d-4107-6480-08df65299e8d
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:29:13.7471
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OR2l7KfmTrX1u1osG6+g2yv/OH3KhfR2pTFfeC075MMazuoZ8EkAAOI8ibBgWzvlGvqq+Z2wZ18wkivvmp8y/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR00MB2938

> Is it necessary to make it available to others that include <entry.h>?=0A=
=0A=
No, and it's gone in v2. Hannes suggested handling this inside=0A=
mingw_open() instead, so only compat/mingw.c changes now. entry.c,=0A=
entry.h and parallel-checkout.c stay as they are.=0A=
=0A=
That also removes the override in compat/mingw-posix.h.=0A=
=0A=
Thanks for the review.=0A=
