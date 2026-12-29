Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.200.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798517310;
	b=vSTsf6XGGyatLN1sfIvJG+bSVxhuo7q15s0BsFpNkTo606gLf/qyyB+rl5/c7jtDaFSI
	 WTf5O4mTS3SRu0RPL6g/728rAbWamPyVO4BwE0H/q95syAGLU/lbM3gBHXPHZVIRrKsxa
	 X7vSafwWUH5tFUU7plt3Ch7ZqTd6aPnqTfIoZo0cimSDsbkXB7S36fjehRIbzszUT6CVX
	 4Ut/sDi8Gzartxgz+5Jv3frvy9tvq1b/dzAY/KpxlsKeq5pxN/GZxcjXNFBpX9JEyJQNs
	 HY64qhwLND1KGnwUnTu65az4+Cp+fcXafiXkhiRrbXxz55s6IW9BWO+i77I7mOfrO2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517310;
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
	bh=IYUFJ8Z+lPQCSUX4xY1PA0LIkvS/DaJdJtn6O802dCE=;
	b=m29AFmo3zFnVI84XYt/4W+w9svZkH/zm0C8r+14w4zXWRpbISg8n2fh/Ez4l5TEx2Wws
	 CK/NhZnTF95LFtQFlGnYsgxPEdD8NvmjcW8k9TaQ+ZwPlAU18xA3pAZ1Jq3E4A98LP/8O
	 YEEnf+l1XJw0GISl3QxpZl67xG+2fl25V1PUhumRqQzinDJ0yWhx0mybYE+0z+4WIRaUd
	 tWtKwgDFHAGUPf5kEdJFyTuK5aYH9+omUqLlxT8SxUZVy4TW1qUDiLxtzEuFQiSINNg46
	 VjY2pzeYb9/qSDzVEqUePiEzDOi7XvzsBB81Zyi7n68aLrKaldw16P/ec1bOGfbLU0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=YInUYsBI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.200.134
Received: from CY3PR00CU002.outbound.protection.outlook.com (mail-westcentralusazon11022134.outbound.protection.outlook.com [40.93.200.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12167606A69E
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 04:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12167606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=YInUYsBI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAplhidTG209cEOduQbYMXaaFIFe2OdYnh/9LS9ImsiwP/GEQS1yN4gcYLED1WOpnJvsZrHi461vrAYwPx71fL0HQKFVs5/1MpM/qHyAAOSMRcXt7LU9FvLqkSL0L0Dw6dHF+0DK0gUbEe90jDB1u9Suh//59bs1PGmOTBg7B4OvCxx894HAa1EH86qnbe04uh2KhmMmEVUtWvs2SOSKolhqqs8PCnx9y0gILlhcNw7aWoswAa/MYnVgaGU4ZMB/10uhtHd5PYhhjBWgauG8TjLR2UVHK34zAzdQArVJHJzD69bN2amfq0QKiZQJCpEZWUQ82N2q7G98n21BIBRtLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=IYUFJ8Z+lPQCSUX4xY1PA0LIkvS/DaJdJtn6O802dCE=;
 b=buuknb7BWqjeH6npmkPlygOXjILF/GmhlX28HA/XSUtmqi5K2GWE9j4VwPHvwVHbnPeKL8GHqqW+jm+YpjfpJX02Dp5IgQ/Sp2fDqVMVoKcE3R4u5gJIpkkIxkkTtQ/lQXXyRAM8yXvXRidB8VRTJhW+sZ4l5GS9DJyFFpfzATJ4avO2aC5fZf2bZjb0eSZ0hthViaKZhqCew1qWyCwbP8wbYC4N70hIf3xqbrzTufm/YqXS9WO6UsRlSYklplrhBuNxwgX2iqqUAe8pcMd28m0Q8nRdHvZAUW1rD3nyo4qLomoF+Vn4i/RIJV+o+KK9l3kdQEVmKT1LWgZkIbV+1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IYUFJ8Z+lPQCSUX4xY1PA0LIkvS/DaJdJtn6O802dCE=;
 b=YInUYsBI1bLOZSgdjdkvEeOVkhN11k9mHMapRmjxAutCmWJG2EEx54fZUcmZt9lm8uGOroExkf4378iC9WBzmhNl4PoQxIrmTeWU1zmOdDOVtCN3Jgj+0wiTrzf/LinKMb07yRF508fLu74oVePebT485EkI9xxlwGjKRjZxVn8=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by DS0PR00MB3795.namprd00.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 04:08:22 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Tue, 29 Dec 2026
 04:08:22 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Matheus Tavares Bernardino <matheus.tavb@gmail.com>, Alexandre Zollinger
 Chohfi via GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH v2] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Topic: [PATCH v2] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Index: AQHdlyowop9Tk8VOV0WwAyNvZMwHu7dzRyaAgAAerLw=
Date: Tue, 29 Dec 2026 04:08:22 +0000
Message-ID:
 <DS0PR00MB339914CF26DBC853415947A18021A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
 <pull.2391.v2.git.1798503522258.gitgitgadget@gmail.com>
 <CAGdrTFgCoVOob0B_s46TV2bKNx-sFTCU99v4u6Uu3qefQJeXGg@mail.gmail.com>
In-Reply-To:
 <CAGdrTFgCoVOob0B_s46TV2bKNx-sFTCU99v4u6Uu3qefQJeXGg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-29T04:08:26.024Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|DS0PR00MB3795:EE_
x-ms-publictraffictype: Email
client-request-id: 25495d06-65de-482a-acf4-e32c4153f3a3
request-id: 8f1025a3-de68-4d0f-a08e-08df656160df
x-ms-office365-filtering-correlation-id: 8f1025a3-de68-4d0f-a08e-08df656160df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|38070700021|18002099003|22082099003|261028144727099003|261009223027099003|261026140227099003|261022105027099003|10067099003|7146999003;
x-microsoft-antispam-message-info:
 IpW3UFgbxawd72Tyrv+XJiK8oDxNkV1Vh5nRx+ldQ3bOWLtPrjaFBH6XtvEQwB8JDCVArGiH/L3PMj3sIwjwRYAxb06E0g5aoMNwitgy2EmPE5A5+eH7uBjSjq/9T2Ho3o4AS+PwIPv6fBIbm82H3L/nnaiPGFB+txmdEH4CCZ/2eIdjPbvqH5dkuxI8E8QcgMrc7YxETDTvCc5UHydB/0VDy/boJdTddjjdjmOWMqFelOKP6Q1IvrQGD3O089yuKlFyM+XNSsAOR3DT1eqnl/ad6iPRKLVQT+dyrzXXRIwgZjvSR2D3Khc/IIBBeL+Tbw41WuvNE+fdcDweuo2Wf9f2pwToelbxK4JZPDWyUKZbl8wYQ9roCI8lqYqgC8HCc8ZFRdDx021t/kWx61rpSA3N8B+d8BleLDshPvapb1Q8v70q+K8WYovZSEa7GZTCYtO1W06OA290eMtIhkf8i2dFl3StqNBPO1g43V1BRcmpfK/Cf0xYutW/RXXCZNnf4VuEIoXhXrrGLK9M1uhAbLT1IkTDoexepm4iFC19f0zLhqgJhpeezf2CvDCwYj++2IQayt3TmzatlqdTbFw1BWJko1FiYv0xBqM1f1mtTuGgUFkjf3Zeqzi27j8NBWvqjLcNOnjPgD7PJFFfAvsp++tVlJRi6y+4QmIqkK9F/6M6/mLzW5L5676tS6NiJ5++naHWmvKJ0fDFGwLxK6Mlam//lTtHxuMnm+qfQ4NL73E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(38070700021)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022105027099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?pnLZsp3cPIroshWDAFU2QrWZI/U1kofMwZok00inOgFPAEiUNiBFJsa9w6?=
 =?iso-8859-1?Q?Ls/YNCwOoBmtZ/RD4VZyQwMW+OGZMmmUUAWdmrVC0XH5vHaZnftWN57tb8?=
 =?iso-8859-1?Q?ASSoDcJCgbLph1pgYZSpd2Zkwmqyyv9dls23GOKXFz/CJ90FIN6tIWSrvt?=
 =?iso-8859-1?Q?xf8FEV4HhYQEWLSYRnKOSKb+UnREzJ6ddMb77DYTfJTbyc3uVPlmsFo5gM?=
 =?iso-8859-1?Q?YTk/2eds/ftIuUZmNJAuj92YSqQiTJbIO4r85Vd7ZxyEmY4ccGbMYtm5Pq?=
 =?iso-8859-1?Q?o4u80bAkdzVoiPthd2Ik60XEkYDFpZ67LM/bRYLxH9sKtiYXLM+aMQ3SD5?=
 =?iso-8859-1?Q?2NlHFA0x55Mx7tHf2MnywGAP0wFQTD9qE7ssAjZ2HvVGgcJAxmRDL2Njk+?=
 =?iso-8859-1?Q?Mvs8aEM9ljXMTNUgsmPCMvBcX8zWMUImYdhCW+VibHg+LXgVmGmwmwcpki?=
 =?iso-8859-1?Q?qS8He7S831w2g0IO0jek+Iu3R5n2lH3x0ihasxw78TYUA4KJ6qtzYuinQm?=
 =?iso-8859-1?Q?IfgPPL6yFbx1gHORdxD8Hb5RCuiYe3A0RiOY7mftyXkNxHdEsQIOA3TbDe?=
 =?iso-8859-1?Q?FiRNHtcprGyEGKydC9ABN81XwlDmg8K64lX6j2U9Eb2Iw0rQX+XjF+hUIi?=
 =?iso-8859-1?Q?NsQLyseO6pBJCDBEovbMsOLQ7Tw91qJonmUUFKcAHvjL+vaYDbYzN/dU92?=
 =?iso-8859-1?Q?JekOq+2PuRjKtpUV3VRTt1wDs4FjZX/yh1szIDj4Xg4y/MiKnoKnUkILuS?=
 =?iso-8859-1?Q?RWYFSsnZ7lqw/QcQkPw4xbm2lb/6tdUso8xsOPSjex+l9JE2UyoHgqND5c?=
 =?iso-8859-1?Q?dibBQH7EguhSIO3cBON1lG89+2IvVGmA2pNvmNX2xPlVjc50dDTQGhwAU6?=
 =?iso-8859-1?Q?oqXPNRG7A8ia8wErjPVQ3HwOyOD3NtcPElVYuIFCqtQrysNr0Ae3TqhQ6i?=
 =?iso-8859-1?Q?venLWRBQIpOxJV8vG83jKUfMvIwqdMmrDbgyRM/Djx9pvIyPvK48EGpm5q?=
 =?iso-8859-1?Q?qE9zRaqhuc7iVbsGDLZFgavx9MIBY8dooOmtQLMrdzp5sJDECtbbveSriJ?=
 =?iso-8859-1?Q?nwfgPwsbXjN3ZqEH3Caq9xNG9QlvOzb671SNp9PML1R4QRrrmXIcWx7Bxp?=
 =?iso-8859-1?Q?C+hz9rG/16JfoDs/Z3FEFDWZpaj3If+1G1jrD2Y8cl9Q4ofJqtDG4B5Uh+?=
 =?iso-8859-1?Q?ulzMxNHLqB+9yvavtO6Q7arO+s0N9TnB3st6Dc8G981KT1K2nhvuNluuAF?=
 =?iso-8859-1?Q?iBipgoQRVznx+ygZMjJm0VgfvK6+6dz+tZQBYlyxORbreHZAj/SsvDAj7+?=
 =?iso-8859-1?Q?r2nbMJju1juLLabRTwD4Pp1+KQsmTOGwjcx/calpinOkrhCYlPn8bC5y29?=
 =?iso-8859-1?Q?W3Sit019X+7b0rhbUnKsDUdA/KWv+U7e11RWccvVkUgZp3L1EBAyhNtOtt?=
 =?iso-8859-1?Q?rym0GJwIclSUhxWr8iLbcXHd0VAIgIMLP4isENB+BupHFA+vKXFyeYgIc4?=
 =?iso-8859-1?Q?1Jn8qZXxlbmCqITGels8x5AvezFyRfT9H4+ZjGyuHg55qLdRNxupT+VATp?=
 =?iso-8859-1?Q?t2r58EQG9ONZkS60vAi1Lc84f6AV1DWsgPBGTd3wBeT3MGi10JlifgicPd?=
 =?iso-8859-1?Q?ZfJjt7sy8IT473tYax6RL94sV5s/gXcKlLiT24DFDhD8G7Sqtq+zbkrN5q?=
 =?iso-8859-1?Q?PPQRrHc7iz7YzbiY5T88mIn13aHAce/TfmriD7RvhT8FuEQ3dZE3Do5huW?=
 =?iso-8859-1?Q?mJE5McJ1pBpwzWc+Tj2FV94UqM2z23ru+W92LdkHGSF3i8Nobu9qKMtTNk?=
 =?iso-8859-1?Q?pc+p5BvwWg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f1025a3-de68-4d0f-a08e-08df656160df
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 04:08:22.1146
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6L0OAIf5SpyYTGzfjlBb7k4YiakncQsmrJslH/iI1WcBXQSBuO6lstcgxD2m1SnRs1m4iMQSmrRgw0FwN8viCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR00MB3795

> create_directories() already NUL-terminates path, so we can skip the=0A=
> strbuf here.=0A=
=0A=
Right, removed in v3.=0A=
=0A=
> Even though checkout.workers =3D=3D 2, only one file is eligible for=0A=
> parallel-checkout, so we fall back to sequential checkout here, no?=0A=
=0A=
Yes, it didn't start any workers. I added another file, and both new=0A=
collision tests now check that two workers were started.=0A=
=0A=
> Perhaps we could also test something like `git checkout-index -f D/x d=0A=
> D/y`, where d is a symlink, to exercise the added=0A=
> parallel_checkout_forget_new_dirs().=0A=
=0A=
Added. It still passes with only the forgetting removed, because=0A=
has_dirs_only_path() catches that case too, but it fails with both=0A=
removed.=0A=
=0A=
Thanks for the review!=
