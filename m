Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.59.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493509;
	b=wOgIJPNzdR1+ptWaEnYPNl3j6iJLZQMClICqAm6Fv3ewPwQOQGkGenLZoAsOkAUpnpVN
	 g8vcm3Q7Q90wPkVfrt7q+Vp7/rwETkExDTJDvWlIDLFfgusKA7XfwXIssiwM6TqIJ7j9t
	 c3e8B8shQ8mHg5TQNwEfrtK6zTo+rOz7zeMqHPILFFN1BEdFukGihz3EdNx9AYGDo+YWJ
	 Y0WP+u3VwLt48ou2Ho+Gnq/ppfEfwW1TB9HfOKGncx7Jmbp+WbN1ID46NeW/AeGlVWMsM
	 U5PP/ZosKOQbPlfUcjDpblMZ0b6F3ReftOyTTcdxYHrF1eAUXsWFMYKeJcK147RpIng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493509;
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
	bh=YV9ezZSJ+YcBs03rp7IN2SweUyHROEYBTDb8jMPBPl4=;
	b=cBSphAbHy7d3QH72DYu9WghsASDIJBQYmJ8RGFsEB67Lf8VA30fU+cgU9cEKyyiINhyt
	 5yRlbbCXPVRSdRw07eoAajH+MKnmXtX8FsVqWy0rdMOR+GL5dSXGN/ZPcP2nu/WE7+bfU
	 Y67p6MTviLPIPDE05u7oAnnP+O+1Go6Dqz/tLx1pPrFK9vcRI0PCJIcxR3ZF6qJmBdaiq
	 qJ2JTR/kEQM3sBzH1peuqKZkdTb1KrOh3ZdPEV9b1yzca1LTvNG0xGEVDuxeVLXMV5Cay
	 RP+lxHbj0vV7SxTJw/IuzX2PW5ONI2zAcohze7Yi18uabXvCCIaRDCsR2puOhwneqGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XzLAjYTT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.59.129
Received: from BN8PR00CU001.outbound.protection.outlook.com (mail-eastus2azon11023129.outbound.protection.outlook.com [52.101.59.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB374606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB374606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XzLAjYTT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AJg238WaAvAyEDVdbSn67Ol+W1OobBCMvMqhwAboHrmU+SgShuvUCYEoiUhe9zahFUM7mThA0Yr4k7kv9iDRl8RXdOQSEZSPlu1b/z3xq0nLu8AWv3ydU5+RPfx98jWVkyexiN5QuX30YA7GLPMWrNQwjFhSFncKKGelTrCMg9F1pYqKS63fH/ZQe5PfkOg5Ia1DO9JMf7xEakpS87OJO7ZAA//Qr4ABoMWJxqqgoZWBZKqNY4GMUqBi4+JDBfN7fillv48GMQNf14MicT9aSbiwcvJqTEvAiT2VprNoDzYpinaKW8/wom5btQ+z7vSqeZHraj07DUtsX5IYcq+esQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=YV9ezZSJ+YcBs03rp7IN2SweUyHROEYBTDb8jMPBPl4=;
 b=pUAWk+xTAxjG5WmbzNGWQ5Etsfgxl/w3ovgkz9gVeo27CtqrhT5hQ+d3Zscv/j1/ZKSj59vSoXof7TF3njPrJpyhJYyAO+szTDSUqPSY4aG0ojtzcmKa5HGO5xKyOJVclMH2fScvYRDAnh7vuyAFeIWrwYUarx0MwL//cDplh83swXzsOHOH9i2bs9m3b1aOKztomjtFlBRhPUVFw1bV0FXBHGTccWZH6qFRIbcQsy3Ym2p7jrWNYWiY6xmj6ZW/b30FgI9k3uTGseG+tRWIi6E+gVMtv0cGbOla+l+V98NGLq1Lj3nf53J86Ic2XR5+ukk9CbXvSgeyU+gsSrApJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YV9ezZSJ+YcBs03rp7IN2SweUyHROEYBTDb8jMPBPl4=;
 b=XzLAjYTTvMYBhu0yrQacfoDni/F7OMVFRFsG2nXRMosqmtQq7mQEIHIf3+tTUKlYoct+xYgX22RImYKXsze+gT12v2QqTXIn3j6G+iq5Z/Omq7c7odwQfQnyTr2rnDlHYBuf1ggKmCl5ysQyzUa8GH1dPnP0mO4lCAt+ZNuG/Jk=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by DM4PR00MB2426.namprd00.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 21:31:45 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Mon, 28 Dec 2026
 21:31:45 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Matheus Tavares Bernardino <matheus.tavb@gmail.com>, Alexandre Zollinger
 Chohfi via GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Topic: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Index: AQHdkkHky7F1YhLQKE2sDoIUFwdS6rdxj8eAgAFwwYI=
Date: Mon, 28 Dec 2026 21:31:45 +0000
Message-ID:
 <DS0PR00MB339999C6F326AC1A69EE15538022A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
 <CAGdrTFho33R4RrSC-9pddQkLxdH-JJQOxFmBndZvKqkbh7bD+w@mail.gmail.com>
In-Reply-To:
 <CAGdrTFho33R4RrSC-9pddQkLxdH-JJQOxFmBndZvKqkbh7bD+w@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-28T21:31:46.456Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|DM4PR00MB2426:EE_
x-ms-publictraffictype: Email
client-request-id: dd726fff-abb0-4023-8ca0-811cf8933117
request-id: 75d9a7d4-fae9-47df-3e2e-08df6529f8c8
x-ms-office365-filtering-correlation-id: 75d9a7d4-fae9-47df-3e2e-08df6529f8c8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|7146999003|261026121527099003|261009223027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 Ynn5uSnfVvBdIrBSfCGs6aS8wfBg40owcGP/tBogRg9JLQ+GPXv8/xIXgMIx3IdCtGFAflHKTs4uaGwjo0KPB6E4Ab4NAmy3vOyViUtw4YZzJRwXiJBmqleyaPo7IBA8l6su1rjU8CJ7vTAUc65Ccn3X443WcPH64pxn+IgQn60oNWT3D9hswTDYsVuxTnyB7lKOwdz0VhzJFLvw+FfCJvPF2Q0CvNJfWCWdTIoK++LqAQnDy6F6aCEAfcfj3JkB1wHQqO8EZsYyOZ78FogBIGcMvOfS6dNiutQhMdW4cic/nlYaALPUnFDZs/dPBZSiMssO4njkcfVDInBIwJHYh+QfcRSNCdPzUpufX8w7L6Z6a7f8lcmtJKW6d2LEzSGJeLMg0MD1bGqRqcYvJ47BeDeKa9ctPVXBg3dh/inAriQ52bMaPIbC0abZ6edPR8exGTyJ8hXQi7Ice7R3cJpi7RrrYAes94sYCu6xYyIuLVMr8pciUbQcdc6YhLEkON5vHjG7xg+I5ma3mleeGvTAKArI0updm4YtVGXmJ2U1QMtkAeOcxAunqX1kLDiHaN39AqaQuXGMqXJizSZP3x8ADWSA0GHZhtGu0pOZXLUIa3/Lil8112q08p3+GvSgRCBQ0sOXPGHHFeQHGgV2tIO6ceRQ51YVBuT/w4+5u7SCtVB0m/43Ezk8y3Awl1/eFMABA8vPOnj2WKdhR6oXDaNvVA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(7146999003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+rdaBw716X30FONL/39VBbLgij/BFx2kXgcbvV2POLaunsrD7zY3pXwGUL?=
 =?iso-8859-1?Q?kY6w0jrd8gFZ+JvW2rcZalPt8xyRcYXy7jgJ0iucciuJY30Y+FZAyz1I2p?=
 =?iso-8859-1?Q?zfE714XsDCsmq+KS+CIKgqiyUE2wvmc3KDETgX/aKcpkbTvx7+Igu+zuXo?=
 =?iso-8859-1?Q?IIqZbx8nnI3twDO5naa9vKWkC/anzj5u5J6c8vTvpFJAc/lDngGHz9Q7Af?=
 =?iso-8859-1?Q?88KzeKzXmRpSUikr3PTg8ZmorTAD3Kacby746ncTj6F+2wh8FR54BTO/GY?=
 =?iso-8859-1?Q?CiAhyl+GPYJEwIfTg7C/yvzry8zpdfluDboa4d0hFsP+D62fqSrsp+LaHy?=
 =?iso-8859-1?Q?zCJTgRGaHCRdZ+Aa0zdpgnYEoRq37ZPyrpIG1Lyu45ZLHvNsNCS8l8Mzq3?=
 =?iso-8859-1?Q?Q12YngCZ0xUj2lBDfucmKY9CJduWrRGMi9kva3TOjHk0AxsrAOjEwPH+4w?=
 =?iso-8859-1?Q?porh2mj9g5aw4lY4ke0vAsa7lZZ+XyCaOjK7ijm03fHlI3f4fe+HV1l5eY?=
 =?iso-8859-1?Q?9hz/p6bScXXKPSMKHrW3b8EtuMjK/JBnAwc3C40vQAaa9FCQJU4PpAinUv?=
 =?iso-8859-1?Q?fyDBPMZx25J8h6KJTXgOlO3aaKMfzap6ahUTVJEYE/px69GzzbbYYm2nQM?=
 =?iso-8859-1?Q?AzzR9P7xNFHAZ6OGNq8sWkeOAX2iLsvFim8qblFUESz1ghY/dwWiUpJWTN?=
 =?iso-8859-1?Q?0DcprzOKf+RSgOqlZZEfEldAlUT7RbFnjV0JPDY+lQ/ONoevK2Pc9U4emh?=
 =?iso-8859-1?Q?nqoK5YtTEGpHyR6t/lH9l2zn6oqlnK0h68gNwPszoFPKkgBdnkn6WhX7Rz?=
 =?iso-8859-1?Q?KbFBP3FswXwWd71Vz68Gj3RLawuTABsM9w6i/aSGqsQF4LA4qcoG/XvpM+?=
 =?iso-8859-1?Q?PkmuoBFnAenfK4f04InfPCy/jY4WNfXOklZNP65bw4rrANnTE3gKw/mzq1?=
 =?iso-8859-1?Q?/Xf3bGYKGYKjvIFUviaVMTMmp8GzaqxG/2l3fG/CYIZ7e9YhkK2Wm2jczQ?=
 =?iso-8859-1?Q?5+KBFVcD5WBB4j9NIyRajzMj8KFPyzWbXG0U1X0DSs9AOpizn1Qc4KKBza?=
 =?iso-8859-1?Q?X8p5NxGxLqZnI5H9AgdmgedMa6Do2GAwMOrg8ll+wYZCkTlQQ1FLZaWRP0?=
 =?iso-8859-1?Q?6wMORvO7nqiTEGGGSUKYvhzirNtvPhTvUiSGaN6vqZxByuaWZR9g9k5QVQ?=
 =?iso-8859-1?Q?Q7csG6n3erul/ruI0kidksPIuVSoaY8YZ1ED3C2QsZbE2VEh3OAbyOU2Iw?=
 =?iso-8859-1?Q?vxjuJjenCoWkeiw/mCKnb8q5UgruLHcIDGwiVjS6QWvBZGTIf8z8y9vS9X?=
 =?iso-8859-1?Q?GFuqrxD3ri6XDM5joXHEmR6WC3hiiNU3H7TuJ8UL1ADU+J3BndMQksRg4H?=
 =?iso-8859-1?Q?Y3YmjMMoBQ7aVRaR701lj00Rh/qpAdR2bBbZgfzeY7HVSRyL+2L/KydcGH?=
 =?iso-8859-1?Q?gxXFfey6hVHBFdxQMCzSUETOyGwQen0rSs0GQLQL1ToGpI0sZTl5aXJkwG?=
 =?iso-8859-1?Q?nZ3+4+CDhe3ayqL9ENEQWsAYkLr7nNURnL+G3t2bxkQoa9rFYWVmi2Y26v?=
 =?iso-8859-1?Q?b0lHC5UydECu/QcGSED3nr27jaVMiC5Fgd1CMgfRXeKpQxo6Z3qX8hJcT4?=
 =?iso-8859-1?Q?SpNASgC2CF/RjQG1kAIW7ZEzjjZrijT7SlqhXxMgbLv2NEstnYuEuy6L90?=
 =?iso-8859-1?Q?nVlx9T69yITfrx2a7ixcgNt99CnWVgi8Z5qGVhnTqZJ2rySbLSgxYCwAoX?=
 =?iso-8859-1?Q?FgMm44mKO+f+bNR6F7iH89wGeXZeTB+4PRld35fgzbjvCnbYZnrjWTX4mt?=
 =?iso-8859-1?Q?cy8+09hn/w=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d9a7d4-fae9-47df-3e2e-08df6529f8c8
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:31:45.1309
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fQZldSOY97I1kFDD5s72fZfARa5ahXY7yw5I6uQ9Z+iICmXgrC2HF9dEM4NwW4Ohe8tj0OkhdvQOP+fnS3hNIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR00MB2426

Thanks for taking a look, Matheus.=0A=
=0A=
> Initially I was worried this change could cause something similar to=0A=
> CVE-2021-21300 [1], but since we call has_dirs_only_path() here, which=0A=
> uses the lstat-cache that is invalidated on rmdir(), I think there=0A=
> should be no harm here.=0A=
=0A=
Yes, that's what the has_dirs_only_path() check is there for.=0A=
=0A=
> Should we also check `parallel_checkout.status =3D=3D=0A=
> PC_ACCEPTING_ENTRIES` to fast-track the fallback path?=0A=
=0A=
parallel_checkout_is_new_dir() already checks that first, so without=0A=
parallel checkout the only extra work is finding the last slash.=0A=
=0A=
> Nit: maybe we use a goto or extract this to a function to avoid the=0A=
> code repetition?=0A=
=0A=
I moved it to a small function for v2. A goto to the later enqueue=0A=
wouldn't quite work, because an entry that isn't eligible still has to=0A=
go through check_path().=0A=
=0A=
> Should we clear this on lstat_cache_aware_rmdir(), just to be on the=0A=
> safe side?=0A=
=0A=
Makes sense. v2 does that, and in mingw_rmdir() too, since Windows=0A=
doesn't go through lstat_cache_aware_rmdir().=
