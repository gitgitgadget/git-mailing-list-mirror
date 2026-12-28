Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493075;
	b=ZHpt8wZ44RzU2t7gkv5uTx2YXY04tszIjLBnfk3q3IkO75Tjkk/h6YnNwkOk7VLn203f
	 LkEessz8XuDSb75Iptw54sYs+EjTgiWOOiL900GSD51icH3sIY3RGhCsJJPxAi4h7vC2H
	 ClkNGAvrmw/eSErpcfhx0fSYgunBRjLznxJqJn0y5fKBgYHXrFTiubbm2UPxcnON0VEZ0
	 PH3X1Sgsj3swv2hlwg72yCoeR68jUkr2TdgyOg+vn7u2BHVeA+DY9LRn9SAYRGfh8JwKy
	 ioYPm99DyRVoJmnlZDkkNr9Hj0+6oijHxALHhkYZOAOk4AmTtWAo5NCM8vI9TyFHp3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493075;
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
	bh=lw33eOQR/LED266TnZqo457qivY4ZRMsg7/T5ZFYGF4=;
	b=wUW4njRQQ2UnhC5sF+9rP/HqbE6lUf+FJ8tgk65aWeYMccJYPwZWZrouyFO1M0mYOYr6
	 kuVjsnuNJZEZOHyP5oXLQ+as76sunmimC/4cOZRJcBvxxgKlUVTVmFQOq8fS/qw3/5QbK
	 Otg+mHrMqnNMRO8JpwG7XfK/aoNkjbu9rr8wpvIu2OggHl6mWKmp3huHLfzdl6P3ouKI3
	 mxemiZRqeLrMAYxOlqKjp9lyl+MSP4GwNm/6nYzrKiMVy+nqE0XYZUq04sf93J9nWQcOx
	 uJm0luRN42NHlbK0KaFkDoXHQDm/T+X7dLcU6knok/zf4QCOKCGlOIXxiGkjP9Q7C8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=NXqCb2gF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.199.117
Received: from CY3PR00CU001.outbound.protection.outlook.com (mail-westcentralusazon11021117.outbound.protection.outlook.com [40.93.199.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F96606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=NXqCb2gF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xWPXAnRDqZFoLGMpzcJJASxlmyYuOT5ES/BjJxoIENb8NBIks1Y+jTBFe+BhiwKH6O6I+PfVB3UxQ8SlTaPIcnVnymWHur+y9falCAUKY+RjGo68RhlqcOvKFnfLR0GZ9MmQoqr7Jqc8EHuOBEwJDzIihdFmDKQRusLJHyMZuoHT6x4PW6GjambNqxxFzUc3snLiDVyt1WeHk7+pvHb2/g2LvouS72cB00+nXDUajX+FcJsxXR2/sknHQ0RcOfHLy6HPHDIOGFDNCuIzpMhxooM2A31R37rHiln//7LPgd8Vc9JU5jCG7t9FHAcisDDnVWn4fBQ3r4vLX1nA0GLnvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=lw33eOQR/LED266TnZqo457qivY4ZRMsg7/T5ZFYGF4=;
 b=e4z1og/8DLhigTv4gX97YthwYdehUVvUikt3HRyhmtuoPfsJMg61h+YVHIRiyeOb1S4x4FXBWLIGdaC038IIlR9dQZDoK9NIT5oVUS6HdEH5Sk+iQRjRt4W/EmffRXLNIeLb4mBYjQ+ty2zV/tVHMx1jUHTLl3/iFPmPSNipoMVFfrVnuaDONs2vAaSEAc5v18PpfLjV9cz7lF0NuI/QR4F/snkmWb/nHiiHDlO3THyGcU2NhhykgkHcgjMY4U6o95B0h3uSClZiTD7RUN0BWEoRUZBZKXgAk0MUgDSQ2FBsAFdo08huYYnTiCWJvzkya1uoQGx87JiiKBikYZ7gYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lw33eOQR/LED266TnZqo457qivY4ZRMsg7/T5ZFYGF4=;
 b=NXqCb2gFSdhfPQ+Be2djy2tJYb8y5UEsVLCgOUexeoyZsedCEQhx4ptbwPbl8pgqt3BVGbGpjgCZ/4nReiPtxZ79x9PATCA6lppQnOrmACWtx3WSi3ZVTgPQS/94iefuGGBU0ewAIqQlMFrALJlUgsZKeueA7PGk5KxfQpCqVeE=
Received: from DS0PR00MB3399.namprd00.prod.outlook.com (2603:10b6:8:393::19)
 by DSVPR00MB3541.namprd00.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 21:24:31 +0000
Received: from DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b]) by DS0PR00MB3399.namprd00.prod.outlook.com
 ([fe80::56d:f98e:f48b:3a9b%4]) with mapi id 15.21.0816.000; Mon, 28 Dec 2026
 21:24:31 +0000
From: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
To: Junio C Hamano <gitster@pobox.com>, Alexandre Zollinger Chohfi via
 GitGitGadget <gitgitgadget@gmail.com>
CC: "git@vger.kernel.org" <git@vger.kernel.org>, Matheus Tavares
	<matheus.tavb@gmail.com>
Subject: Re: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Topic: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
Thread-Index: AQHdkkHky7F1YhLQKE2sDoIUFwdS6rdt3EhygAUhtpA=
Date: Mon, 28 Dec 2026 21:24:31 +0000
Message-ID:
 <DS0PR00MB33999E3B68F59CC664703FBD8022A@DS0PR00MB3399.namprd00.prod.outlook.com>
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
 <xmqq1p75z9tg.fsf@gitster.g>
In-Reply-To: <xmqq1p75z9tg.fsf@gitster.g>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-28T21:24:32.253Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS0PR00MB3399:EE_|DSVPR00MB3541:EE_
x-ms-publictraffictype: Email
client-request-id: 20268975-b056-4455-a098-642901905fce
request-id: 51c36342-c2bf-4dc5-bbe8-08df6528f621
x-ms-office365-filtering-correlation-id: 51c36342-c2bf-4dc5-bbe8-08df6528f621
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|261223233116899003|376014|1800799024|366016|56012099006|11063799006|4143699003|6133799003|3023799007|38070700021|22082099003|18002099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|10067099003|7146999003;
x-microsoft-antispam-message-info:
 lZvm7AGTul37wUqjtBX4HvCOzKEJHDvGF/pyXKW/FwUO3K1e+1ESU3eUB6pN1rT1Qz9Ae/JfweZGTQQK2XUpzhyaMYhjqAqdB40R2IGh5gx6X5gu1yoKOoYQKbPQi+y1XB3/yj+KUXwl5rTVfuF3YXbtgqx7M+Cfd9ozgFPCZy8ctR8+2RkIHNojBiNiu+14AtRK9eiahlB8Px8OhySyqzuL9XI3bQKtkJDz2SLhicL9E+N4b32cRZrsqxFOHoJQKTExHEG1LWZ1/1WUvEEIF1QoYqNwHOpVeZ/JtA/lR3iBIoRkQ0C/vAq/Cqoi5ihHerMLQj8z1580FZO9dptbeXtCdphUEBwHtQBFO2GoemOQfIUb21jOUZ1ET5ma78jDAQ9FNFp96u2qnAHU/sfQAzvKQYMyQhz3U6ctk98rBKIRZmisK5/YXJQO+mflKTwJzdUchLCj+FzadtO2+yAE202WUCygbAM08CHwnNn8xcfx/ce15eMnOW2GN7t7AH2VEbyih41AY4I8fIH+7uXrTPQLbCLcOEG42NWUAM+sfyHYr2c4bDb8dJcO4sa5Fcb1ORC/sY8thdO26YZ7ascPg9vVHWCiMVLOsbg0/uOxOVGSIPuzYT96olQG7oo5uKp8K9EmsO0x0ROy1sKvYL2S0vd762LaCC4rdJHwXp6yPhq5AwkYomXEfVMxZEL9LvTAN+i8QD71QDFZ7KLTKzj7eWTN6tgfGAK5Fmag/K6xnVw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(376014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?6omOpb6QHSF0yJVBe7beUIh00TvGQsjmf8lriD4bomNnKV2GrdTPWBvFWo?=
 =?iso-8859-1?Q?gXwWq9/zIwEB5iDd1S5lNWotxQua4HFFmR6FKRXf9rsaq6i631KxkXPJfF?=
 =?iso-8859-1?Q?9VXQPqD0ssLlHUIhHOV37+fbvjy5kx8jpkNhZ4PKfL8vLq4Rmz7VklzvRW?=
 =?iso-8859-1?Q?xiQ6C10scgYjl/AQXFFwjgiKeWdIbURTM7yb65Pn+RGYWueuTbqxZyC0YZ?=
 =?iso-8859-1?Q?pqp+ciDXYWJ+Snjgj9ILyXxddovnUKWzzmEveqWPq0ge7GMJ7D4NmHi0Du?=
 =?iso-8859-1?Q?b589pKIs7k3/W9Lw+GJPcpC7yo7I/YuHnMiDzzE6lEBtARDsWn1qvzduvs?=
 =?iso-8859-1?Q?KDc4pO2YLHNHtqklZ5uYO8mH2Tf60juKF/ZkpinJ1jiZwv1coa2DQn6KfO?=
 =?iso-8859-1?Q?RS0LJqEzFLHI9N2cIj7+2FDxnZER7lnXSvm+qaBw+4lt81PWtx+M33itd9?=
 =?iso-8859-1?Q?h6mtWIB3AdiRssJ92HWIs+iLLxgknHXrp2ld4Mdt6PzGCr90PZBAG28lnM?=
 =?iso-8859-1?Q?tQbadLbCl2pDLAgXh39+iMjOSk9eQUen/O8Dj2+D/W5Pfnb8SwIGK9xzQE?=
 =?iso-8859-1?Q?NJDmQnE8BUMi6AB3uf5mTUxhAudOYN+DKM8f05/MNgBxkmbdCtldizyw5+?=
 =?iso-8859-1?Q?pRxmihrUk2QFQjctDfIISGvwdNOMG947j4/peMzpF9V2D7HnYxvbAY78tf?=
 =?iso-8859-1?Q?mHFBSQd456Yhk74SRVdbo8fLc89Pzx8MNiZAlqNL0+R0Ycsvy5/81hNnTO?=
 =?iso-8859-1?Q?FrF0pJ0o4jhrWOM3EWnrWZVSsocLYefk8ZN2EQSWNzXPRKm9M3qqYYrgLQ?=
 =?iso-8859-1?Q?vevbc5DS9hDcW+zxKrgKl1vJ+xijLXpDN+IeYBjRaOwKm1nnLELS3tzdmt?=
 =?iso-8859-1?Q?ijJodoGlq6xNcus0HckQjgI9lOrmmG5wRWty3hDMAM8kecyjIUNeBvEfOH?=
 =?iso-8859-1?Q?E8+4knZ1Za1jSqbvaoptRwCWNjC7KfQqR3XQOVGScJezrvk2DZlntewwhF?=
 =?iso-8859-1?Q?1pIMJRd9sQ3rXYeK5iVIgIekNOWJdPvnzZ/MiYoGmE/ZCPz3nBoXF54lhW?=
 =?iso-8859-1?Q?p3fsiuZXFb1+2Im1z53Hc+O0cvi6jVtYmPkFhpVyueI5x6VnG8j9j/RAPT?=
 =?iso-8859-1?Q?1ySiZ4bpcleqsEfjKfp+t9T7yIW6IvJEAr+wZhPLBRjkKn4zvq+PLg3q3K?=
 =?iso-8859-1?Q?ozF0iHcpIYpp1irq0q9W4ORUhu3tHTCGmSvJcyiBqDxTaxwWYbKFXpFjK3?=
 =?iso-8859-1?Q?fqeh9HfcSlV9hOoJCR9b/KsmuEGZQc2xSOSRyby7qVyA5CVwFL73FmQZZS?=
 =?iso-8859-1?Q?ZwrYCjVdE73nkUW+za2AyL/Bi5+jmXkWjt5zzvojAR0cu5eP92t31Fs1+b?=
 =?iso-8859-1?Q?hsezTgrdLfBJw0/Aew3xQ0n0Lz2xwvu++UVyzFVacxvtDJsxJvX3jI6U8D?=
 =?iso-8859-1?Q?0dUNVoKN6ttEzN1OKnSZE62WDdw3nv7F7cRuP0XSRWsPeYYrYFLSbxKVQi?=
 =?iso-8859-1?Q?hVLkZXG1uhVv7RgE3YIWM8SdQ8Wol9qnXGtpTmq+u9fzjnGrWrOM/3z/YU?=
 =?iso-8859-1?Q?GvVliBNC880DcbqsThm0/rM74LX0zRmiwISg/Rb2MpPOKkBlZx94w3RTI3?=
 =?iso-8859-1?Q?KhZf4RfDAryq3LLdeQvQ90fVMmv2F2F55bA7t4SDWH+K/pWc6lUhZMMmB/?=
 =?iso-8859-1?Q?TG8L8IrnIiC2xw1DVl+An1+6xOESURm4X5Ni1djyZwXp9kTPJvz035H+V7?=
 =?iso-8859-1?Q?yiODeNl3ZTI4a3VCNE1LMJtbPm1Bh1rLmUP1srNW3tGM9M10b3CQoam9SK?=
 =?iso-8859-1?Q?IxVqQeKKznXuA9z6KrUI7f6Zqy6zv+c=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 51c36342-c2bf-4dc5-bbe8-08df6528f621
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:24:31.1728
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BWxXW42DeQFX/S3EIuZRkPaeDH4l152cH3MUDAoso4mk1JfmIvmH9qQ2U4xrKStlB/huB3k2JbYURTNlHxHPoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR00MB3541

Thanks for the review, Junio.=0A=
=0A=
> Where does "most" come from?  Do we have other mechanisms to worry about=
=0A=
> that would also muck with the filesystem while we check out?=0A=
=0A=
"Most" wasn't accurate. In a fresh worktree, Git creates all the=0A=
directories except the top-level one. Another process could still=0A=
create files there, more on that below.=0A=
=0A=
> Also, how much does the patched code rely on the fact that the operation=
=0A=
> being carried out is "a fresh checkout"=0A=
=0A=
It doesn't. A directory is only tracked when our own mkdir() succeeds,=0A=
so directories that already exist still go through the normal=0A=
check_path() path.=0A=
=0A=
> So, is the idea to collect cache_entries being checked out into the same=
=0A=
> directory together, run the leading directory check only once, and then=
=0A=
> check these entries out?=0A=
=0A=
The entries aren't grouped by directory. Each entry still goes through=0A=
has_dirs_only_path(), which normally uses its cached result. The only=0A=
thing we're skipping is the lstat() on the file itself.=0A=
=0A=
> Doesn't checkout not just create but remove files with CE_WT_REMOVE?=0A=
> How would it help that workers use O_EXCL there?=0A=
=0A=
It doesn't help there. switch processes removals before queuing begins.=0A=
checkout --no-overlay can interleave them, but if a directory is=0A=
removed, has_dirs_only_path() catches that. I tested this against=0A=
2.98.0 and got the same result.=0A=
=0A=
> a process external to us (e.g., unrelated scheduled maintenance jobs)=0A=
> may drop untracked files in it.  Would that cause an issue?=0A=
=0A=
No. The worker gets EEXIST and reports a collision, and the entry is=0A=
retried through the normal path. With force, the file gets overwritten.=0A=
Without it, checkout reports that the file already exists. I compared=0A=
this with 2.98.0 across four checkout commands and got the same=0A=
behavior. My comment was wrong to say that only files from this=0A=
checkout could be there. I've corrected it and added a test.=0A=
=0A=
> Where does the difference between the two come from?  Does this function=
=0A=
> need to be thread-safe while the other one does not?=0A=
=0A=
No, there's no thread-safety reason. This only runs in the main=0A=
process. I've changed it to use a static buffer.=0A=
=0A=
I also fixed the new collision test, which was failing on=0A=
case-insensitive filesystems with symlink support because of state left=0A=
by the preceding test. I'll send v2 with these changes.=
