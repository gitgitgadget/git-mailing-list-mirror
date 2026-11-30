Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020400;
	b=epBr3xhr9Lzo9e0Gs7Xm0DKg41I63vxtp8O4CgBpCP9JtTGw2JytlnrZPCE35BM491SC
	 iWtef8yI4A6ZAZDKcNXlHiJ5hqnxG1VW4TEVGxds9IUw74mFGnuBDmjr8GsJDfYOU5AvB
	 ijx8/dFo6g3QOIegfeOVdUbOtuG8quE7n8D0+UydQjYWdfk3VN/mvuHeTgHPl0FX/qPBE
	 bybpU0LmBd3J2w5p1AICf/T8+QCAnWrmiVuc3OfqP12v2EWP1jAxgkSvj/cvkVJN4k70x
	 nOCG/tv1KSmSaLvVZio45aXyDPEjQs08/U9sY8JkysK8Wk/o8bqhjxWEc92Toa0WwtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020400;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=RbsWFxruPKO4j+ZzIo1eFFBgQa3hSRtD2eysCl+X2NY=;
	b=uXs4C/qPCaiX5D9T6hsikWCAHMG0WD8HDYBlYH+34dTm+pQu0oNRVMD3/8HAYrcOHpJA
	 DGcYHwUQRLPBbqIdBfS5nHdJMK316qZSyWO4niTHeo5XWPjhB9eQrHfuI8OJuITAyRDjE
	 osm5Yb0PBv3kvNBp3cyuuUf0yZhXq5G8B8+WFxIHw8O4Zw4Y2xiF68MAVv84LiAD0JQ+j
	 behGXcslUBq8jRW6Q1me/PPvGbW+zNnXpnDl4kPhpGIjrOfNeE4k7nqtD4on1TSjNAJSR
	 6NZefWVPVywiiwaE9ZCvxpoUlnc4fJSJk1c2ML58/U9Lm2ogkjB02ymQNgjWDiSsY5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YKRJkVCc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012046.outbound.protection.outlook.com [52.101.48.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BDB606A327
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BDB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YKRJkVCc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHnT2dSrsywcK9FGHHs+Zv1BzNDb0GbnZursrtIo/FEbNU40TLrZC+2UftV6/TNzLdrAjpdsQspgx5tMSUxr29kkwLuKJtfpZY2paig3UYx053PU/wLrFBqX6Ttt/7IrU/rCiY483jRSh4JXVD0uy/CJQmMLejSPdsmGhVVjDsqrWj4Puj9pEg9mWxPGZiwoTL8Vy3aGIwr/OXMpTEPBUYxhylBoal3ejfAbOJ8MGWdT4BPzogWDoBYX4KcvOx/B0ObrF5SJVL0gpG3nw5xwtrNWSGHqGfLZQ1PfSbyYiwJXEQ9QRq8HMtkVsUx7+cHnyrFFJmatVy2KncYgR2zAyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RbsWFxruPKO4j+ZzIo1eFFBgQa3hSRtD2eysCl+X2NY=;
 b=zHkszeMYXwmZTPel3tTwXI7gDt30179vL/VzfSaxSnVf2gkJ7qzjENe3ublwst/PX1OuUZgUazyti5jfZawXG85BI18/+nrev9MH26rRBV2T40SjV2FWcbtbMxT8M5YhqA49/NS96Qw5w53Xzjz4Wc1tSkTJVXl2KavwdR80PrvJGzLCSluLrkQ4l42fitZIg6vNQHLZfamOnWok1HQVcaLzflLkpG9r0ZFtOdOKQlAew1rtsWP1Yul+S7PvVI/SjZZxpuB3xiVvUgimTDR3CsiGqym4wwpcSetRsEVl9hfzld1P/+oJ/QkqVPoeGL/KaEcqDP68NEXwy55Tl90q9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RbsWFxruPKO4j+ZzIo1eFFBgQa3hSRtD2eysCl+X2NY=;
 b=YKRJkVCc/+B1i2dVbGRTur9gM+fcxB9Ed2ROs5VD5jE1P3GEHWSXqWj8QzR1Jw41kIk51XBbxwidVFC1B4ZUYRNHTn8JzFMWJkrTY4YzgQ0ahhp4rj1RBJ7nnsTcXbovU2TLRbJLlXdm8ONASBQbwkOX9XE94OpRLUUHp5E9lHigZjPqVmuvY4t00xxx7PAKUgima5bImZTNC/Cx+Apc6RBUJJSr9J10FmwyRIyDmCOlu+l7+ColPmNeJDLC31qadxp7+6a1/lVlou4ECU2Fsn+CZEF797Uo9QaZYQWaouhtxn65W9aXUlBAFXjKrXIG/M0txsimDyePOt4r83J37g==
Received: from DS1PR12MB999187.namprd12.prod.outlook.com (2603:10b6:8:495::8)
 by SA1PR12MB9470.namprd12.prod.outlook.com (2603:10b6:806:459::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:33:17 +0000
Received: from DS1PR12MB999187.namprd12.prod.outlook.com
 ([fe80::1c54:d255:c450:3f22]) by DS1PR12MB999187.namprd12.prod.outlook.com
 ([fe80::1c54:d255:c450:3f22%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:33:17 +0000
From: Adithya Chakilam <achakilam@nvidia.com>
To: Christian Couder <christian.couder@gmail.com>, Adithya Chakilam via
 GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, Martin Fick
	<mfick@nvidia.com>
Subject: Re: [PATCH v2 0/2] repack: write filtered-out objects as loose
 objects
Thread-Topic: [PATCH v2 0/2] repack: write filtered-out objects as loose
 objects
Thread-Index: AQHdfH6TWgBvESlhm0uwpZN7DfMxpbdAMREAgAX7DtM=
Date: Mon, 30 Nov 2026 06:33:17 +0000
Message-ID:
 <DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
References: <pull.2314.git.1794607911.gitgitgadget@gmail.com>
 <pull.2314.v2.git.1795571091.gitgitgadget@gmail.com>
 <CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
In-Reply-To:
 <CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS1PR12MB999187:EE_|SA1PR12MB9470:EE_
x-ms-office365-filtering-correlation-id: 36049b34-c26a-47b6-6b86-08df4eabd17e
x-ld-processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|11063799006|261026121527099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 YXOKMbWBfErebc8TqGomsGiQnIXbFqU43+HWKi/vIgqJjrdWQWQPBY7hX8AsHIgAEzB12yair0UYitBVqSieAC6hLLPi8AonhnW2zTstC9S8Goh+qe0P4CKitb/7o54Hqc5FvJKi2an6Sa+FxZkl+I2/iPylNm99hPG2wKxfup8/9q+FZideDV9YJze0cRAiVAuczPMRXFEangA7UiIZEMq5RhzV1Y6prpTH6zmtoWVXUvNsiEOJOr1vioNeKGqqTZQRBueISQDOrWwVRQTIgk9ypirn+TII8M5zkISZfNzJm0OSGG9BJ25asLIgg0eVTsoDqFoI2eAvyHIpWC3ABLj7NdGO1brXhxMvBf10aDOO+pjtxrj4kAu+oLHSbSBzy7bMNt9FJj36WKlFLzyN8fpTiWGe1HI8nm9pa4ovDyshhHBZCy+8uT+BPPo0zOVDvK3I12kae5bstZFL5C0HG6ESMcMe3p1JdapQFFmDyfCLugEYBXca8/714WIreqNDZoSdvs6yK0qhfDGbhHc5MJCiOv4UunkOqdjH5gQZckNJpSPf1YKo4Ml2uZ6h3iuInvr9hRll3d9/DB3pxo+EEM9ofCc8J4KXSmENDyDBsXl8MopFt90gUuHMzwoeBoMYuOe80DslSKQLakbPE0zQMPyxgD2GGAiWIWMbnXYYYPWADWw3ut5k7Y3z6erBDTdegQYGnNOTx/5FJ6y8bu4eQ1/hOD2VccjTwb6inO5NHeg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS1PR12MB999187.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(11063799006)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4oO6uGkItrkG4ap9E+FN8tgX8VORTeEBxmdvir4poSIzSeLkktTTRf0tsj?=
 =?iso-8859-1?Q?za6p59z8J+H9daQ60ip9/nUbMwasZJhyKXGUj33kFRp0d/DLeSfLiv2Ixr?=
 =?iso-8859-1?Q?Zzrhz1mnLvbRK5sVlUcYFMkDVIKQNaPU2P7moNyaC7X5m9kwb84URV5Wst?=
 =?iso-8859-1?Q?XLRqBQTT9g8BKgLHTHSx7O8UlfOpqwwR24TpyzmWgd1Z8+0Np/JCpTtN0T?=
 =?iso-8859-1?Q?DbfjOuaWA/nho9DLCQ9tB1jVoLhUKWJh2XQvHyQqxzLW5+OIxHq/qtoSxp?=
 =?iso-8859-1?Q?bvrvfaMXhgF7EIkHMTsOawSB4rkG85AzafN1Iwk/CQtL4OZoqRGbak/49z?=
 =?iso-8859-1?Q?C+hS6Z6fu+d6N/qLxecUEyB95z515OigPIw1erigYDMZAVugfau5Y2YO0w?=
 =?iso-8859-1?Q?ZIVuvhPJVQJp7pyBQCdBrohpBTtGY4nr1wGAZphaoRmE3E1WHIAr4Jr/pS?=
 =?iso-8859-1?Q?P02HVBo4rzFKOuVanwu4NnqJKNSYz8sMAhFhFE+akZCJVT7IHI3fh9yX1T?=
 =?iso-8859-1?Q?af56KoCf5/oHDKtBpIP8JqolW6qk8B2I0pImRnUfrlaPmveC0fEZsCn0+G?=
 =?iso-8859-1?Q?Rru2klGZ7TFfCjahSTO7+B7kk5jfhA7jneeNHLW0osaQd5vjhS0EVCj79D?=
 =?iso-8859-1?Q?gjWgIK4HYOiyhMkQ+Y6FTyH+LvwW2SbC6aC3Od/BhcnPGz4AkNC8lR2DwQ?=
 =?iso-8859-1?Q?+poepOZvOtuTUL1FsZcfnjoUG6BQuQEQPH3/ZA8VgwJtUyfLlB2vdeKXQV?=
 =?iso-8859-1?Q?FnhWJVnnwT1e23nTIUVjMpI8j9rtG6rpASIVdrfWB3ZbT+I3gqmMOXqUFY?=
 =?iso-8859-1?Q?6V0L5Y0UFbAHWv3iVgRMgdoVEFkV9fRWHT6NApCVWrRvLbigNBeN238adQ?=
 =?iso-8859-1?Q?ZI8i0+MewLYjYQ8pBV2B5TF8Thy2sNtLTYe0FyyitT4yeXkuZNZdE43vVr?=
 =?iso-8859-1?Q?EnXBkx/ioog3btzRFQcrJxm9q//77k/Qef4M+6DdqCjTpNV+vUhKyQrcZt?=
 =?iso-8859-1?Q?0L1ePYwB8kWdIL1UNCEnvRMeH8RHhCtSfjYqd3wHIV63yMpWepyhWyF8cK?=
 =?iso-8859-1?Q?tcu5aCneP7fpdWxUP+AyBJbGO9tBza39mIgJyHduaVYhDjJfSgjE5rQK87?=
 =?iso-8859-1?Q?sBdH08pi6L2xhnjGEaed1ggJr3BCgJp3HGJiadvPQBrPQs9w692wQ/E6p+?=
 =?iso-8859-1?Q?DG4jPh1vB2RQVUL3gSm9qT69ACUJGvmcLa37FjRf+jgNWIDMjfikX3g0FF?=
 =?iso-8859-1?Q?Ju+FZrBNMtpI0AL41d+92fB4tHBTYjlGmcmcNFfeIBZV3wzBBguBMU7cLz?=
 =?iso-8859-1?Q?aaAGCJaM8uYMRUQ2XD/AMNMs9yNI8lmszEz16TeMWawO3l+ptOxoAWwrd0?=
 =?iso-8859-1?Q?wofREIjgribuausEEsUw0KXG67HI8jsPr3ikPgKNoIIGG5G/0D/aC8d0vD?=
 =?iso-8859-1?Q?LgcIHEOjVrqK4oCJVIQ9uyBU2+v3SBVOph/G6w1lWlwCKOPFv6lR04pWMl?=
 =?iso-8859-1?Q?vsvzmGAyZ2Uo3bBQuoHkBq9GknFU5Rgdhp+W3aKXsvUgAsOldHcmw0UVMh?=
 =?iso-8859-1?Q?DZiM+2mP15Haj/QNaybuwREp5X4cONdkXqC8ICDJCT33ppaI6F0A89lA+H?=
 =?iso-8859-1?Q?b0zXFk4kynY8UUcIMzjEB+1P9oT37esDEZBC5MjJzqXGTo0VBajEgOY8Rl?=
 =?iso-8859-1?Q?yRXseUm6JzONA0mgU8Avw2/9R2+N0+Gbd1+vU+ywQ7z8s/Ivn900bw43oy?=
 =?iso-8859-1?Q?RHO6pbedFdtIBMjwQQtB1FidTNuysQRmzxRqayW2TnTuBX?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS1PR12MB999187.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36049b34-c26a-47b6-6b86-08df4eabd17e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:33:17.0822
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bgGKeKwdtTnsh5jdRODeiWabjyrHL3oOk2savTHEH73+oPOUtNVSdi23+YFXP8m1buBIbj96sYR0/BOMuyST5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9470

> > This series adds --filter-to-loose=3Ddir to git repack, allowing filter=
ed-out=0A=
> > objects to be written directly as loose objects into another object=0A=
> > directory.=0A=
> =0A=
> What if someone wants to write the filtered-out objects as loose=0A=
> objects into the repository's own "<gitdir>/objects/" directory? (Also=0A=
> it looks like in patch 2, passing the repository's own=0A=
> "<gitdir>/objects/" directory to `--filter-to-loose` might currently=0A=
> cause data loss when combined with `-d`.)=0A=
> =0A=
> It might be more coherent with how `--filter=3D<filter-spec>` and=0A=
> `--drop-filtered` work to separate *how* filtered-out objects are=0A=
> handled from *where* they are written. For example, with an option=0A=
> like `--unpack-filtered` (or `--loosen-filtered`) alongside=0A=
> `--filter=3D<filter-spec>` defaulting to "<gitdir>/objects/".=0A=
> =0A=
> One issue with reusing `--filter-to` for the external destination is=0A=
> that, despite the documentation calling it `--filter-to=3D<dir>`, it=0A=
> currently takes a pack path prefix (e.g. ".../objects/pack/pack")=0A=
> rather than an object directory. So its meaning might differ between=0A=
> pack mode and loose mode. Still this seems worth thinking through=0A=
> before going for `--filter-to-loose=3D<dir>`.=0A=
=0A=
I like splitting how from where. My use case is writing the=0A=
filtered-out objects as loose objects into a different object=0A=
directory (one an alternate or a large-object promisor can read), not=0A=
only into <gitdir>/objects/.=0A=
=0A=
With something like --loosen-filtered, how should that directory be=0A=
given ? It seems fine for --filter-to=3D<dir> to mean a pack prefix=0A=
normally and an object directory with --loosen-filtered, as long as=0A=
we document it ? Or would you rather have an optional argument, e.g.=0A=
--loosen-filtered[=3D<directory>], defaulting to <gitdir>/objects/ ?=0A=
=0A=
Also, My idea was not to support the repository's own object directory,=0A=
to avoid handling all the cases that come up with -d. Is it okay to=0A=
leave that for later ?=
