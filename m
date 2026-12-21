Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838971;
	b=EZboNVKihqmW3q5tzAecpmNYfH3G70mCt4gt4YMXXw8NB2vgaOctLVNEy/kRi/2I3ZeW
	 G6VyCkT0/36R6cZGw9telNYOuJ2UePX+GRIPKBCm3Cya9rxhHTI4ijWmIfqsIFG3f5shM
	 vxtqh4b0dPM5jAdyiGjBhG83szXKtzDog4gnndQXtD03Z7nFJRsHIwKAeK2xfBkZDxcrR
	 SjyNuP8ZVADBJo0xUpa1jpUKVZAKlAVSU5c+toVgGgvaAC1WjvkOO0g9+0rWkkn1jdAJX
	 8bPOlHzbODbfobi484EmOKz3n9qsXvwKq8TIJHfyiYYEgDWsZ21ckVVcuQsa3L3o7Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838971;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	bh=hMq3gR6neVu9bX7ixNCBGn80EUFOvcwk1Y9LyWv6yJQ=;
	b=4hq/VD3BxWTQuR/bEsDrYZBbbVmGwD8DvzFVmEf6jzeVm/SQgIL5jKX5EEGBvvwrEc1S
	 4vD20QZlwRLfqLmqS2bmSf2d4p9w+1iKIMJ1reGMaymmn0G70w4abjzBV+ul12CB++me7
	 rE81zMlOS/6YyFDhcYTsVDNg9yr/daYX2yzDHGWU13oKprt5kmxAuiy6MduVJJZOzT7lg
	 yZSYGJyS0ri3WI8VWa+7uGVh5jmDIZRkKYtq4VmEwGmLt9Dc7v2i1GHIYi+Vj40iSzTXD
	 E5AfDdL71LZ3+zzepVHtvMd56qRYSJ7GLkFXPMfFEPO+q5u+hMv4rLS7TuAqrHjj34w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=JamNCcTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.38
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011038.outbound.protection.outlook.com [52.103.32.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAD0606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=JamNCcTC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HmiDTTKjJVJA35YG0t+Wc5NJoxXQ9hLECQcnU/05RvsZ5DIqy44Y5tpUCK6eCMwMj1fBzh6C+jh2NRhESvB7krdJuKDxaN45IryukWa9IcH6gtbj5F80ihSBrI0NfZ5JfXHlIs4sK+7brY5JoXkirWAuUfsdR9cTYACHD1P9cpaaBztPo2ZffMxwDU4D8YtFJ6bKYr/8GabiARwAlU0g95i+yWXEcTLwKkPoA/CYnEAdRHoNvMeEaU1neRu6pXF6Ac8rR9E9c2qSMj9RH3iJ7sxwjUsq7L6t7lVraX0SALuhHKTiUovwuwE0ZUbiGVVN+i9A9J7G/TtQG/4wS7tExQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hMq3gR6neVu9bX7ixNCBGn80EUFOvcwk1Y9LyWv6yJQ=;
 b=lJnv1LcXt1Wyk8zns0utHF3IA6QUP5CSx5w3S/drVDAk5CFb9s+5U6pzDaOlvNTtv2c1VcsD+nRgEiGYs5Y+HAkgZ9/RdtkoNtE5xJNibMMkFgZ8z8s9AtmvJeqj7ayTkyQEh1DbZt3qT7kmIXA7FC2Kb7eknrkfVb4VmmKcYkKFFyWkfZqTYZqWyHHRwkePXc7Ne+NVsJDwSppVDl4mRq7AjRiWS8cO2zamko5o7nQHSbVfg/vTIpiyyGbd3AfoMTNzQwFxxSM+Gx9wOMM6PY+RNKh2hfQu2TlJL6F7YPYuF0FmS9+7VRDo3rjJly81LZcdzHERRzcwAxKqVJildg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hMq3gR6neVu9bX7ixNCBGn80EUFOvcwk1Y9LyWv6yJQ=;
 b=JamNCcTCwCsJpswADsCSHHxxcT+XWsmADq092UKhg+EnmLJWEaW8xqRa2ocUUxuTFHOn2nwc5y0nYX5Yhau3xj5+sQSGIf7Ro5UtQREgK179958Vt0JoZCbzguvvknWiLxVuvfgJtQpDTpGHlypTqOOe1kRnECUSw4S5AygX9WMk3ggVZVoQ5tsKslYuyYw//ySFEkDtEwxP2qbSIorNHk7DFO9Q80WIWNR+Bs8hvuGUHMsh0zcjgwdrfBZDG6WN8rM2wcCC5kcw6Ir2RDCZSql0kumZkdtNyFc+tLmplGszcIqvj3IVVsYjFjE/dk5JUTvxApBB/kmPgtp71MCp9g==
Received: from AM0PR02MB5538.eurprd02.prod.outlook.com (2603:10a6:208:164::25)
 by DU0PR02MB9393.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 07:42:48 +0000
Received: from AM0PR02MB5538.eurprd02.prod.outlook.com
 ([fe80::f9b6:bfbe:1bef:4e26]) by AM0PR02MB5538.eurprd02.prod.outlook.com
 ([fe80::f9b6:bfbe:1bef:4e26%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:42:48 +0000
From: Zunnoor Awan <zunnoorawan@hotmail.com>
To: "git@vger.kernel.org" <git@vger.kernel.org>
CC: "Johannes.Schindelin@gmx.de" <Johannes.Schindelin@gmx.de>
Subject: [PATCH] compat/regex: remove pure attribute that breaks character
 classes
Thread-Topic: [PATCH] compat/regex: remove pure attribute that breaks
 character classes
Thread-Index: AQHdkR4XzRnjwFxf7Uq7mD4hWPKabg==
Date: Mon, 21 Dec 2026 07:42:48 +0000
Message-ID:
 <AM0PR02MB553840C67DCE1C80B842AFF2AB592@AM0PR02MB5538.eurprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AM0PR02MB5538:EE_|DU0PR02MB9393:EE_
x-ms-publictraffictype: Email
client-request-id: 8e34f61b-c3e5-4420-8616-f0177ca99b10
request-id: 59aa2c15-7b17-475f-d327-08df5f3602ac
x-ms-office365-filtering-correlation-id: 59aa2c15-7b17-475f-d327-08df5f3602ac
x-ms-exchange-slblob-mailprops:
 Vs63Iqe4sQkGaLwEdeYxLY7yqos8lGqVYzGlMj56WiJTcEOdpnRJ4RN5RjzR+ciP6e4Gku9jb9UGv91WkfZnbspVAq5c/NxGPbvyc5ZbYNxxvzYEwoGa+g8dsBJMnXS+7xS/VqD/s7a1KKC53E8NkZdzNCDyTpcSib2WHfUxMd0ez/waNQJrnt0jrc0uOINvJfWjOGZAw/pvUPAkrDRVg+azHKmbNolQpAAIi/0P+++GCaA5gOEYgjMMC3k2n8BEYD1ogkUD+ZBEkcmRuz3MopdpjdNOA7Y0oGnT/5qRuDaYdij5nFrjoJcxGYXO/EzK9y3qtW4r1t28X0geq/DH/hMRYubj3EA/jV4vQXhS2TCd6oGwyX5HmFo6Bmc+itIjXUErhWGJStfOR+f21hBseENdOIzFNwBn5WsykNpwEGRPEzPMzleS5u1iFhv+PP/TJlp+w5j5X5Cp+HAL3oLdlOYepVzQAgedTtgZMq28oAMmmmQJLFNR9cOQLm57KC7Tdm8sqUkmXOnZvGbiDdMWU3h55rSFWePPbnZpLvpbtjj/grPxEUjhCNCAchCaE6yCU2eK6QP2GodMSnzoadXYdUXFBOaz1GIyXyUCDV9CyndaBfd23Zf7DbUOJhkojtmOVKfUkgU/muf415V1pVwAzareOYNVcZVTmI4LDgAp+a0GprBOclWQvWAwMClgi7g+500aHBk0Aa9qFDdM76fehMN8ARUH1hTsL8iNg20/zuA=
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|4140399003|39105399006|8062599012|19110799012|8060799015|24071999003|20031999006|31061999003|15030799006|15080799012|25031999004|24021099003|40105399003|19061999003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?jFMPf6GLfwWVu/Zq9ef/jo4r1lM//QjrhOCOhmuHloj/R8iCJiQSMC/pnU?=
 =?iso-8859-1?Q?82dC5GZmnAkkvz3Sm9i/QJhylCWJ9afh5+6WhK3IZzqLbfvywbQHMfn+qH?=
 =?iso-8859-1?Q?1dsVWqimjMwF4Adyr/9gC6KsJIz/dH7BXnb7HkSFz49P3bI8l8ufACDrR9?=
 =?iso-8859-1?Q?/Q/sf5kn/sTtV4fkkksFEO9HTOK4Tf/lJToy01A3cUI8FFGANryABO6Dnz?=
 =?iso-8859-1?Q?a8nh3MDpfpOCT/rfiBfPT4uby2cH6t8mD8pkmvn1pkqyhwRrByREt9q8p7?=
 =?iso-8859-1?Q?6xTki5RwqvgzWfUFgdsWPuuwv4+qbWK7llmdeK3ErI3j6H6bNxtSsLh3uG?=
 =?iso-8859-1?Q?NH13/bXQJp429DhvgzmiI6nq9+Jxo0y8fMDn79EAxOxeY6TyPLFIoNzZUn?=
 =?iso-8859-1?Q?oJBar62AOa3ClfhxdkRzbIKj1k6rtdo/wPGWObIKgq9VFqdTVzbiFQOp4W?=
 =?iso-8859-1?Q?Cp7ueW19Qdxx5PWxd7kf7ZKhcVkqSfy6dK5LyfWbB78OdT3ZLw/onS1sEO?=
 =?iso-8859-1?Q?BHIlyroVugfJmsbqCabqjGWBJZ3Pn9pafRD9EeYYVoZj899PExCXm8B7Eu?=
 =?iso-8859-1?Q?nXkFIKrvmuKZn4BQMnPmdYjFRsWYN5whDM/JAcQSqgAof/WRJzK1ac3liz?=
 =?iso-8859-1?Q?Mdler8WaJmAX3zD4vaz4G+9X2hkHviOTSbeYYxs1rRTKIZf+t+Pz2GAOZo?=
 =?iso-8859-1?Q?CM23hjF5axKPLDIyiYQVOylGIL1js2qN6mrIx5Eyi55I6aSz/61nSaJCI4?=
 =?iso-8859-1?Q?YX4f6tyssFnPjmOkhFyHth0vjQmtWXGHlKD1M+YiLTgujMG11ZcZh6avDU?=
 =?iso-8859-1?Q?4hITuVU/ZWIn2HyDp4JnOkYuVd08ApetZ4MGSp30RjgodB8rojsq3y35rp?=
 =?iso-8859-1?Q?q3Gipg2NxgCZl6sBEihPxDCyDiqAVfqkWjId/BIr/GNq1XiS//32g26Mjq?=
 =?iso-8859-1?Q?JlXlKRiHWBImfZn1Q/UgtZAvPLDu44QV4a0RHKub6R1KgofZD6Nr83WjBL?=
 =?iso-8859-1?Q?prN7zegmFjM9ECzDYocnuvhUkG0Z/zu6fxNJUO/MY9vtU2erimQrf8BUW7?=
 =?iso-8859-1?Q?9iCV2NaW0DZeAVv3cZSBqv3LVtLYnGWRMTc30sPIt6jk/mR+BDl8OmXemq?=
 =?iso-8859-1?Q?7NC5k5XSHnwyEe6HopetxMbEO0UI0=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2LiAOVOp07YI3lz6waMmKnPWaInl0oDBr0VLlZ+GJgr4twAaTYLOduGNmr?=
 =?iso-8859-1?Q?CCYg8GyG4Qst6ItnhYD3B5lZRsulStmAVdI/nRhEfTSlvrh3rs6u6jawL0?=
 =?iso-8859-1?Q?X2o5Ky9+pjbjeRUE9kEXLCa1XEACip91XF9A4jLV0sMv41OUGFYc5WKNgB?=
 =?iso-8859-1?Q?b5HwfPePUAbiV2WxphgKF7p5zNJ0gaeIJhOb6ScR21iUmapgtjPK9YrRXK?=
 =?iso-8859-1?Q?w66VxisVV0wO3ckwPy7AfDZwpayYFqz319ZUF9Ys3Usy4WWKgxY9pExYTu?=
 =?iso-8859-1?Q?Lbqzb8PLlM5fe/1VUqq9v2tZwduxbMtqdGguQ/6C6ZwV0+s/skjvq/3TMB?=
 =?iso-8859-1?Q?FyXun7tFEg6QbIvL/fQWKwPkephWDmnxLIogusoVXa3OAIl4TVwW2qd/m/?=
 =?iso-8859-1?Q?0wPcQiT3Si/l49peuK5Xh+XmkeHnuZw1jAupQrzjk1wComTaPusIyYU+KT?=
 =?iso-8859-1?Q?xwPnBTMFgQxWJjsZpGTb46Pa6lUmA4AyDjOyKHTCkuWUVn+NAYXzYaFxeZ?=
 =?iso-8859-1?Q?qjam6mrDw/iYoPwrIWa9uUDiCX1aFit0BC9ncPgT+Xyc1oQAcX7tR6/Qr8?=
 =?iso-8859-1?Q?3WVPssZ6fOGEC92BUd2oA/JitfjxmkEQ4hRH5Y5Z78QXwCfnoKAi/NjRl4?=
 =?iso-8859-1?Q?JrTRZzLaGUv4Tpo4D1nEx7H7ewGJgnHEuSfgFxwjeuCkXN8gwCI0/kSJPC?=
 =?iso-8859-1?Q?R7QDlGNl/s1oDkvnennfm0uAx6D1XsEjL0EpSryIDy9PyBPcXUMZd9ehjS?=
 =?iso-8859-1?Q?a6sR4S31M9S0x14Mja8RDvbkSptwVDxv/HhSnwmEUdIgocas2dax437FOo?=
 =?iso-8859-1?Q?hPqXCcdXxv2idGYryn6x7k2Tt1bMiBNvGpuAZnG0bk0+4Z9I5216wRI6x6?=
 =?iso-8859-1?Q?nKKdE/q0JOKshHwb10HnAboAKd7FQHKHQ9eKoTxOxWo9YwAj93zplwS4vi?=
 =?iso-8859-1?Q?2pARNhopJbfTEq9Bm6x5vLWzXDiiUNhL5oIYFZjfIWdRdaW0DHun2oZx/O?=
 =?iso-8859-1?Q?+cKdWZxWWN/s+abfoq4ckPDBP6PARod+mpevLQSU61tPGwNAIc0L9AhMh0?=
 =?iso-8859-1?Q?58lk3dGNTSRfvEYqB/bnEjZQtl4NFIQJpSGBNlgbkrtaQSOtOPDYrXelvM?=
 =?iso-8859-1?Q?EqWyPsVSWsiAwE9kCMHR4Ku46z+SK8iihaxqOox6emV7eG7VGjFZ7EXOid?=
 =?iso-8859-1?Q?pbQg4JdT+yA8Oil8sQfKXHknXLbebY0C15PmkB0tGmfo45RIhuua7tgvC1?=
 =?iso-8859-1?Q?I9pO3V1KFttmbKNp9VPvU/RWF0PwJyMA9sgydGCLoq/PRbult4niB6SjZq?=
 =?iso-8859-1?Q?buDy3ou3Q3mSiYoOOvaLTlu70xdfSfre+ZPmWs1RJWgJ4HV+oE22Ng/K4b?=
 =?iso-8859-1?Q?mu/48alZyA/441qfhnKEbEWpdCgTnybvtIlYAczFJrWE0UkPXqZgcLE2Mr?=
 =?iso-8859-1?Q?idyXoM/G2TpSdvZb?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 59aa2c15-7b17-475f-d327-08df5f3602ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 07:42:48.7147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR02MB9393

re_string_fetch_byte_case() is marked pure, but it advances=0A=
pstr->cur_idx.  A compiler that does not inline it can assume=0A=
that the call leaves cur_idx unchanged, causing the loop in=0A=
parse_bracket_symbol() to fail with REG_EBRACK when parsing=0A=
character class names:=0A=
=0A=
    $ make NO_REGEX=3DYesPlease CFLAGS=3D"-g -O2 -fno-inline"=0A=
    $ ./git grep -E '[[:digit:]]+'=0A=
    fatal: command line, '[[:digit:]]+': Unmatched [ or [^=0A=
=0A=
A build with the default CFLAGS (-g -O2) works correctly.=0A=
=0A=
Checked on GCC 16.2 and Clang 24 on x86_64 Ubuntu Linux.=0A=
=0A=
Remove the incorrect pure attribute. glibc removed it for the=0A=
same reason in 2ba92745c36e ("Fix up regcomp/regexec", 2011-12-30),=0A=
and gnulib followed in 5a460138e9cb ("regex: merge glibc changes",=0A=
2012-02-07).=0A=
=0A=
Before the change, t4018-diff-funcname.sh fails 291 of 307 tests=0A=
and t4034-diff-words.sh fails 5 of 66. With the attribute removed,=0A=
both test scripts pass fully.=0A=
=0A=
Signed-off-by: Zunnoor Awan <zunnoorawan@hotmail.com>=0A=
---=0A=
 compat/regex/regex_internal.c | 2 +-=0A=
 1 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/compat/regex/regex_internal.c b/compat/regex/regex_internal.c=
=0A=
index 4a4f849629..48673742c8 100644=0A=
--- a/compat/regex/regex_internal.c=0A=
+++ b/compat/regex/regex_internal.c=0A=
@@ -870,7 +870,7 @@ re_string_peek_byte_case (const re_string_t *pstr, int =
idx)=0A=
 }=0A=
=0A=
 static unsigned char=0A=
-internal_function __attribute ((pure))=0A=
+internal_function=0A=
 re_string_fetch_byte_case (re_string_t *pstr)=0A=
 {=0A=
   if (BE (!pstr->mbs_allocated, 1))=0A=
--=0A=
2.34.1=
