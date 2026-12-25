Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171729;
	b=Lo5Em47lKcKYTStVU/fouAvgawDSw17IeKNmyP/Z9DYwdW3HQ6D4E6aQKSKvr8p5/Gtq
	 C7A76hmgcje1wBsc1OSk/QTyEtsaVHCYsSu3QMleIx5KexCiPzYC1DUYZzpT1z6sMag8z
	 RcKPI0KTPo/zrtBoxoRpUI/SNQDVbAMuDf14Pt9z0OvWfOYhT5tZqIHZXpgiR58HUiQms
	 4OPn8dM5PWa96ePN8pET+tCU6Zcsax5ebwRmPVuiCUxpWAKV4VaoodntpdysIoZP4QEUB
	 IWbasRLagFKdXPMqMyRFfxeCLDjQaDligFHK0AKiZ9UFuyO9SWC+C+NyEyKLXac1tjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:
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
	bh=J7EJx+noReGu5erFor+O75ngmx7uWO+/VRTDPur7JzE=;
	b=UxLscaVJfw8tGFQRV1iwtwLOrHKpQZaLhAuDiKpy8tKqIBMaTurqFDubfIvYKE8Gd/Hb
	 wY2ggUe59nUJo5trcx5cDOuwo6+GHVZ49+5yHcRoc/wp6YcvgPuwYDgzoLpGwi3Wy8F9Z
	 RM7Sb0LR7pKX0k/JEO9rNUXW9hKXBMJCmWX/C5UPSbOYms0UZddZGlPpzvczjHmJSi6y4
	 pqg1dlnhvjk+aoVzHcv+EsOYCZ0CdEX2QHuv055B6NcJEVO00pgOcKhhZEUzq2ERAuKpg
	 4M0MEF2rXWUvTagi2n9OTgvGpeVk9EDOZBYyz1w5F3BY+tgfC81Ra9Ma+XODpQFzizg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.se;
	spf=pass smtp.mailfrom=live.se;
	dkim=pass header.d=LIVE.SE header.i=@LIVE.SE header.a=rsa-sha256 header.s=selector1 header.b=Jegt+BDV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.87
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013087.outbound.protection.outlook.com [52.103.46.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40549606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 04:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40549606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=LIVE.SE header.i=@LIVE.SE header.a=rsa-sha256 header.s=selector1 header.b=Jegt+BDV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d1SvPxhzvfCubrGh0gVRG6XT5n4vSp7aflZ/gQCM5XlpWJdbKbqcZ2HiZ5e9s/nU3LdM3Ln0Nh28Uq7Pn67WJcQAuizAfSt+H0AVD/88qpA4lWZSbyufNLsPwe/nuyyotc8lgxJK1yxlW0JuQ5fJjCKY2L5QSU8tyFoz3+4PiBx0SYUa1fNxWNp4IbwYMCPdY+gi/qnELeQ7SynGzA2qf5VjBVsx4vo/tXBYg+F6B45TTsbE+Z5T4gE7V3ta78OHu6C2Ae7PFWa0YGtsb7SgRFEMw8Ah1LwJSknZQh/WMgxlf0i2eMv7BD/gPRaPAKwLhWyUj9Th5gzC6EITzIfyMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J7EJx+noReGu5erFor+O75ngmx7uWO+/VRTDPur7JzE=;
 b=ar7M46vwdymrFK19QnYlbqCj+AUAhMq6m4XvIfpw7YKbhQpx3ApUo+6NGUQ5YSokT/jN/7vRHyzvgPRa5/XUUqg+jh1Om1faE+yQGA/9H6XuWnjcXlqHSYgecLjCA6hBgaHFAMywvQmJ7sQ8fkEjnM4/vK6H6mWsPTvz0Pmq97JDm6TSHRvaPmg6qpn9zVob1tyru8HbTE/k8Q40BLjTsSRZ6MoL1AUGzQ//ibU7KqYscehZvk87b+c7M6opN6duRifwIAPfw46/gUZjTU+gevu/65LGJ3d8EfHjsXgeXM1uN2de8M4cUv9UridCbUQxsgV1GqzDeldTmRTCX1M93g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=LIVE.SE; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J7EJx+noReGu5erFor+O75ngmx7uWO+/VRTDPur7JzE=;
 b=Jegt+BDVrCPjcf2pMo946+rVvteiKK3Tb0E2ImLf9fARz3/mWPsAgGrDYvyC7wXxiPLBrxg4E7uup5dRZVSVgEytX1oIbKmtHGZB7rgNvQaXdMX48z/pBZ3A+HgzzokVha8m6DnkHi+zWoo2d/KiCnks9vyZCwjoRahM4t4LwE9qwemmsYtF5KPhZ43Qq1IsoSsLwbCfpjlQLZWzb7oFJ4bq7O6dD5d6ocitUf7yP8SzXE9pDK7+oinJPIlCUU4njLH5ZG4kwyyw+c2t9m4cR/pw9zG7QbqRwjrL/WFzNEmtulhibcnG1psQ/UciC2sFfhCFjCrZzQU6gbDLI8goAA==
Received: from VI0P192MB2992.EURP192.PROD.OUTLOOK.COM (2603:10a6:800:2b7::5)
 by OSMP192MB2492.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 25 Dec 2026
 04:08:46 +0000
Received: from VI0P192MB2992.EURP192.PROD.OUTLOOK.COM
 ([fe80::ada5:a197:30d2:9b70]) by VI0P192MB2992.EURP192.PROD.OUTLOOK.COM
 ([fe80::ada5:a197:30d2:9b70%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 04:08:45 +0000
From: Ilian Nilsson <ilian.nilsson@live.se>
To: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Working with 300+ repositories: for-each-repo and submodule status
 run serially
Thread-Topic: Working with 300+ repositories: for-each-repo and submodule
 status run serially
Thread-Index: AQHdlCV5hJ518GohpkChAnvY+XB25A==
Date: Fri, 25 Dec 2026 04:08:45 +0000
Message-ID:
 <VI0P192MB299249D54C49223FAA502636F325A@VI0P192MB2992.EURP192.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: VI0P192MB2992:EE_|OSMP192MB2492:EE_
x-ms-publictraffictype: Email
client-request-id: 9466a18e-16db-485e-91e6-19d7a510e68f
request-id: 2e118483-69df-4ebf-fa91-08df623cc52e
x-ms-office365-filtering-correlation-id: 2e118483-69df-4ebf-fa91-08df623cc52e
x-ms-exchange-slblob-mailprops:
 znQPCv1HvwUXBahuwteIkQeW30lJPuxOrfDxeeShk1LafoX6Eu+Io+CSNWVE4R0VoZK5T2idNd4sdNxwyrRLs+L6DT4x4I0FQUUP59A0NtF2bv18F/VZhvpXrj/xeRJ/M4kwmFnFn4vAF6KLdvrMmG+tROXkDxu+uzDKOkbZQKuEaFr7wSV8I7RN8s3dt+zhYYuyn+zkCpgD5CdHKYiDVeOY+dX6NaJIIbo7AjY7lauiQBeybl+/7YU7tBdBQFxVmA0ZCR1VyX1MMpm4iTCgb1JqEK0klt1DRvgBtNm+Nl3jpOp5TP8tVJebTYiyGlfQIi2aC5sB5HHQ+w+C+A6AxY/Bl231rZpfzwyMVwORbQSS8IPdP+yGp8Nk+3bhGTESCQE9q5l77+PDi/keki8qdWT089RKC8nsw+nBFQGFU5rzZmXcOLzIFy76F5kWhyNghS/1h4+QM91y6zq3UZj2hLcSyWr2PMgtQmghNpRA7Zs4gG7Wa+rndn+VqQ1KapjuhvtDyDChpqyuBALGVPforlLx7O0BQ+skzdXe9iLlBkojpNPjiLM83o9uHwjTxFdG7eJjZyUJJ/v2Xpzz0FnEud53boGoK8n961Z0svXiBViQNj3ONhg/wo/1ooYAJKoS1zlGqtyO1a2DDwbTwyFPzHo2Ueg15rly8V15qa6aftlLRbj+XYpvkH4PG/YfaJRTfNAV90zMtN4/TcGdHKoK4XMXpAZ1CINwYg2I/so0plO3BNy98xMijYSDWGZGbhAcfHuL9t9NNT8=
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|15080799012|20031999006|39105399006|25010399006|37011999003|24021099003|15030799006|24071999003|261223233016899003|4140399003|12121999013|8062599012|31061999003|19110799012|8060799015|40105399003|56899033|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?uhlDaaJ/5xBy1Ae7803MRu7BP2awZxhtEiZk3qJIufLuSQNQMORUGfullO?=
 =?iso-8859-1?Q?QEDatIEJl1usqBZmGJ4JGiQNKe1pV1AmsB4cv2PiW4WC4VcNHYntSfqmgn?=
 =?iso-8859-1?Q?26/5zGsiElwJDXPo3NRFmO1ipkdqRt9LHgRGCwDFNpBQdnP8I/aOOp1LWt?=
 =?iso-8859-1?Q?aSIO+39wizP4cJ35XcDGlOs3wdCLo4Mj+IcWSpJbQw9TQ2I1ypX2Ai51z9?=
 =?iso-8859-1?Q?VhPGdAvafYfHGQ1zScmFlkGvPWFiyMvcWHGInH1Uj6m6xV91K00aixARFd?=
 =?iso-8859-1?Q?L7VzNHYe0YKTAb+6Q8i43Qs3B7u62ZuguZNdYi9+LcCJ+PUi6ANIUFws0o?=
 =?iso-8859-1?Q?FO4nEIQpOVOByloHYj9AFXfMcB/IVNszf3dUnt6gkS+1Qe5YeL4EFJesI9?=
 =?iso-8859-1?Q?zDwDerbTafpmAh2zSwZ/mxZhorSs5StJbBapNenrxjdHiXPSX4rcXnAYQH?=
 =?iso-8859-1?Q?D8FoG6wi9xYNb8xH5w+jhXgtr4a0WdoV3iuETaYZugBgXodAbBmE0gkxuY?=
 =?iso-8859-1?Q?peSCjdxnuNzjmhndmcdziBwHUR+fpsB8NI20FfgE0G/mKaOt4CYNcJwwze?=
 =?iso-8859-1?Q?2uB8U6AE9G6J+0sp6MGtzRNnHRkbZgtviqk1zKT9ioczn7Hi6Rmf9EtKa8?=
 =?iso-8859-1?Q?93z92WiwzcIUqMUBtQpkE2+7T9qfNqG1OG+vHOr95pl42nvTPuRqfDonLf?=
 =?iso-8859-1?Q?atHwAbD3hqAD6sSL39vTz+/UpjPtxSZXPFpIUDuF1/RHLYsAG1tLuPs/LY?=
 =?iso-8859-1?Q?i1bVmFGn3JuL0xirMTjjVgYOQVqH0bZ3iBjcUQXw+Kpq5C1L5Ycltqesps?=
 =?iso-8859-1?Q?k7HTtQYhgvcNWtRGtQsvwnS4Sgkpxtqm+eTTEpnzRd81srhlLAzqwGN9iE?=
 =?iso-8859-1?Q?LKf/dQCxQJWTXfFOaCUU3z86fQdEvT7K9XN/PnFVeN3AKQ1MvBaiTTG4RB?=
 =?iso-8859-1?Q?CQTKdZ2PnFHynceOmyVBLB/t2TnIKdx8jxrkW+zGc3pNU4TEWpFixixPMc?=
 =?iso-8859-1?Q?WfBP1c/C634z8/NVFisCPINNbKjzN8hZSFBCBvNw0HFK0aKN/zxqlkXWgy?=
 =?iso-8859-1?Q?oWVL75ruufSeUqSlYX4VOGeRXX+/bA9U1pJEJ+m5+YlDrsVvNwjoNohbjV?=
 =?iso-8859-1?Q?k/uNJsIP0RMSWDJMGE+PcOEiPDkzsbyO0yaGh99YyS8f630DCY?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?fJyfiX4LLoPnyCQ7r+DGFigvM1Lpk6waw0CK2kYS1P9L/MpnsdqGuU4G0+?=
 =?iso-8859-1?Q?YgYeeLSg7SH5rinkQaZNYdf3PMj6xpj6zE91uGGIaJfgIc6oZ81TpYbm9P?=
 =?iso-8859-1?Q?U51xhstykmQcQH8bUt0qNPxaDdS6ufnUaGT9hUUCBdDakOoEZHcAluYNq/?=
 =?iso-8859-1?Q?J/38vCVc3ma1MqYmtPIlA9BfsfDplEAspU0YwUYP8gxomK0DSXgOVjNcLl?=
 =?iso-8859-1?Q?KaYglyldbvZYciXyqHB4uDQk9ED4lcS2mQ14jo6+3EA9k/FPkUEuTNw58D?=
 =?iso-8859-1?Q?jteEOr2EOwHNZkUfiunx2ASp3s+g9p3KqlrrOj5+eOAg3jPp0/D1DqxTSR?=
 =?iso-8859-1?Q?bMuvgVVVv/gXuvFNKUOyIRvT5O4o/eNrUPOZP9xTzRjoGOZtpW/KiJahF0?=
 =?iso-8859-1?Q?BJXPlys/qTkhb+/AoVGSCWBG+d03rdvp42xdohPNo0Yvh8c9GvRNTty5fM?=
 =?iso-8859-1?Q?SVBtydRcoe/Oo2o36SasYVLDZH63xMNYH+43RnSjsw8RNBPSdwP1vjQ8/x?=
 =?iso-8859-1?Q?64KjwyY7BywQ0FPfCaT7seyYuAR9klcf7GEKBUT/ZCL2Jd+7U0bfkfcFIq?=
 =?iso-8859-1?Q?yBgGLZQIh3MgSFyCnBh8uh2B0qR3LJT+RQNEQEmtllZkHbQZUmoravT1EJ?=
 =?iso-8859-1?Q?a/YO/M+W9A31LC/rrHsXoBLUT6kwtzcTOONwUKURVckYVWKhULAQ4S2a4a?=
 =?iso-8859-1?Q?t6Nt4eF0whhxpuiLcIGVSzrAKXEc2OgXnwcmjA77uQa5KZiCFsC+kuArnS?=
 =?iso-8859-1?Q?T6CDPC4eMxGiA7gC/D08l85+pXPYUciXkuWG41RnDAWTo7G0RXAtr+jH/m?=
 =?iso-8859-1?Q?HqE8jCtXamCXX1I2eAXiY4pp6LcFnH5Ht6Y8sHg7c8beb+zC2H9BZy2fSi?=
 =?iso-8859-1?Q?1p2/KLonKln+z+VPKfKSdEglmz1LfFHQs9Ma+4Q05vqhHqSNBI/qDh/MoL?=
 =?iso-8859-1?Q?APUzPpKzSYIQ3jJWp4kvBA8zpXqekC7LTDai+wKGG7ESBXnr/AFbtGUayT?=
 =?iso-8859-1?Q?r1GoSnw0HnHOJUbG4vmr50orKfje4F/V9iCeiP2Ar0LmraxZysMPWEh1IS?=
 =?iso-8859-1?Q?iDAaKqDISXBIL7m8J7LsimhuXMqmNlfc0bgYhc0CxxhIQIf9aTVmTlm766?=
 =?iso-8859-1?Q?hmzXLN/UC5o3bB5XNBKyELdGhN0YcnW2Grm31AWu/UldylSLhYM1eb9OQS?=
 =?iso-8859-1?Q?7xDO8xKB/5LDnnWMa2igwflGnMVDZcFZkT588wyWtRICwtGpHnMG7ETFyE?=
 =?iso-8859-1?Q?R1e81qJZ8CLSjFdgCnRL2eUCH5TVVwRYuMvM3LW65FgMpH1+95Oy2jWG1X?=
 =?iso-8859-1?Q?MtfEXPNTOJQAHt8OsqoWruL2LDc4KnTI3b0c0W/PQHUO2rwkQzRv5568cc?=
 =?iso-8859-1?Q?hg6cuAgJ6wbBbNywejDh7Tw6p27hyGkpTHD60UVd3MhrrelbTKoAc=3D?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0P192MB2992.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e118483-69df-4ebf-fa91-08df623cc52e
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 04:08:45.5487
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSMP192MB2492

Hi,=0A=
=0A=
I work with several hundred repositories and looked at where Git 2.98.0 spe=
nds its time in that setup. Two places run strictly one repository at a tim=
e. I'd like to know whether you would welcome changes there.=0A=
=0A=
1. git for-each-repo=0A=
=0A=
It waits for each child before starting the next. Scheduled maintenance use=
s it, so one slow remote during prefetch delays every repository after it.=
=0A=
=0A=
With 300 small repositories on a 2-core Linux machine, and a simulated wait=
 of 0.2 s in each, a run took 61.7 s. An experiment with 8 parallel jobs to=
ok 7.8 s. For plain "status", 2 jobs took about 0.43 s instead of 0.78 s.=
=0A=
=0A=
Would a --jobs option make sense, and a way for "git maintenance start" to =
use it?=0A=
=0A=
2. git status with many submodules=0A=
=0A=
run_diff_files() starts "git status --porcelain=3D2" in one submodule at a =
time. With 300 small submodules, git status took about 0.75 s. An experimen=
t that ran 2 at a time took about 0.41 s with the same output.=0A=
=0A=
I know Calvin Wan proposed a series for this in 2022. Is there still intere=
st, or was there a reason to leave it?=0A=
=0A=
A small documentation issue as well: the "SUBPROCESS BEHAVIOR" section of g=
it-for-each-repo says that a failure stops the run, but does not mention th=
at --keep-going changes this.=0A=
=0A=
To be open about it: I used an AI tool (Claude) for the analysis, the exper=
iments and this email. The experimental code was written by it too, so I am=
 not sending it as patches.=0A=
=0A=
Thanks,=0A=
Ilian Nilsson=
