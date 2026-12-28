Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798449711;
	b=uFGpjGRvDLZi9a1n4k7nezMvmxyAxmOrfUK7yEeeaevyoCv6R8PJ8VNgBAc3cNxSYtGw
	 Xd0ZADrpAPE54RYLsYeelBKHan87ZnwMEvPzqn55WuKcoeq1ZwNBUWTpxCoUo5epnDrPf
	 PT9WkF79BRqFwZJ6lQBVdGjK8yXlr86kA6tT7XmMEMHiy0W8OGHwF4rnbevjVxM4sXruE
	 J66gfcJxAIzO+X0yysa+MokA+oz/XmKxLbpSGTs4zM/zq18kiuepcvoY0EdeQ/RQS/7v8
	 MCd25aH84NyAhSHWEUTN1QkNJMPP54eJk5mZeBYepFY6uyXG3xG/c6Dl07mAVV5vhig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449711;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 Content-Transfer-Encoding;
	bh=G4tT4cZuxWjLu3vy+FILvwZK3N0YdL18DDsRbsusi8w=;
	b=Geyd49NheYgzRPWYZBUN4cu4y+no08n/NmcACcHflX1oFwCSpTilf8Z3OU88ZgppzZCa
	 xvDay9U0m3QOYMIQQiVnlYhuKd67nE+ftf3nskJWKXrLNBSSKK/3qC/d3Xkzlc8D4nrgW
	 HUdup11QhrHmjtw6ox75fgStn0YyCXSlgfTmldU6s0sbVjhWWholMhlq9xufz9gnZqOcX
	 wqtGUEZxMqr18xlPqInhmZCxN0kh6nawmBBCvdTgFEV0/cWh/SP74Aih0Wvr1D3I+xV55
	 trfg/rEeglmsEHkYjS5k3yxaLr3gSzGnzwB/j90yW1na+ZBgTC1SNwoAZSdA2taUCFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=oIkACUhl;
	dkim=fail reason="signature verification failed" header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=vxBLatxl;
	arc=fail smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D272C606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D272C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=oIkACUhl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=vxBLatxl
X-UUID: 1abab8e002a011f2a7aecdb2598be72c-20261228
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Transfer-Encoding:MIME-Version:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=G4tT4cZuxWjLu3vy+FILvwZK3N0YdL18DDsRbsusi8w=;
	b=oIkACUhlAAKrZ56VTy+X+Ifa/ob22m1x5CoTBZpEIKpBrECsQE6lOAy57OU+QIlssbCcTcfDBbNjzrc7YoqONntQHKZt2nd8nLJXtOgViVWfplSgE30zIcHMMHXuxh8whpp5XKktgYe9V/YJA08uRT9O3m6JjGCJUu9L8kikNvQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7dd2bc37-3e2f-486f-b83b-48e6383c0c10,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:250be2ad-be27-40da-b173-e865094e5756,B
	ulkID:nil,BulkQuantity:0,SF:102|110|111|136|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1abab8e002a011f2a7aecdb2598be72c-20261228
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <david.moberg@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 467167432; Mon, 28 Dec 2026 17:21:46 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 17:21:46 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 28 Dec 2026 17:21:46 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O/5GnMqn040fciioP2sJiakjxMz0EQ2dMjqWH9h+8r9QPN7wCyzNR5nuDhBUj4wLwxCgiNbCedS8U8VjFq56qcDZmU497opXVCRTwBoxvTRvDWSmCOdgjJ+FPbK4gEGf97sqw5RqyK3bx50h4VsGegD8DBzfREFrW80YDkQ3jOYE5Eu6Y+vnhtSnQur4bf4IEJAzTEXb62hhInlFRyoakzth8EpZ8PlnRzKh5owP8mjiGj2lsxo6qyzRzrYRDrC2ZNshZgEEKt11zYhYA+NtcoZIbBfebtIoaaWXsDTQFneOSMaDrFPkTsDCh4AgeZ4FbWaZooSdo8ELRM/WC00UJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tgBG2qSl/1qpe7rl8ihvuKurSrhiFT465elhWAQa6FM=;
 b=gaR/6vt2d1qBa0aNUQjoBGVVg5euI5PomobvcIfFt2udMmokXHDlYAQG1ki6kYP9Pzj4xIQ7aBlnc6nN+h5I/GbgcyZCRnWTqmSiASsa2Cz8C/zoK5ExMzdE7GI8M0u82B8X55oJ097+mhLCpznepr1ZP7N+WkKlMOmyR6SFr5kqT++Gwx15HCs60a6T5nAWol9BXg+bnbsmNtdtfhiHjuLCeTSnES88TbIjWGlPoKKbm5mPIvuPE9a18w5GYfEQH8yCg3+8mqQzG0Akoo2mDfO/P/b2OEpCW/UzAfx3THmuK97+2LN+FAGZVVJtyz1uKeEQVYg5EXElVt4OOTkpCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tgBG2qSl/1qpe7rl8ihvuKurSrhiFT465elhWAQa6FM=;
 b=vxBLatxlZQ4z2Ba/6E9FrV/IwOMBWKKDX3yrGz98TkSui081AwYab9KlQIRT95ihR6XXqm4YDnhAQRosiqm1lzo9DBz8GQXhyTYDlFA0YWsr6stxLqbltO/QRwNCjid0K/+tBavOEbAxlVBr7u8+3/M46QHNp3V7Ygmp7/27hr8=
Received: from KL1PR03MB5748.apcprd03.prod.outlook.com (2603:1096:820:75::9)
 by KU2PPF7353C556D.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 09:20:40 +0000
Received: from KL1PR03MB5748.apcprd03.prod.outlook.com
 ([fe80::9419:1a13:aa44:ee8e]) by KL1PR03MB5748.apcprd03.prod.outlook.com
 ([fe80::9419:1a13:aa44:ee8e%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:20:40 +0000
From: David Moberg <David.Moberg@mediatek.com>
To: Git List <git@vger.kernel.org>
CC: "peff@peff.net" <peff@peff.net>
Subject: git-jump: error format mismatch
Thread-Topic: git-jump: error format mismatch
Thread-Index: Ad2Wqi9fgXVBWOZXQpmhCnBXxI0Cjg==
Date: Mon, 28 Dec 2026 09:20:40 +0000
Message-ID: <KL1PR03MB5748A18D52D5F08FE5A695DEEB22A@KL1PR03MB5748.apcprd03.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: KL1PR03MB5748:EE_|KU2PPF7353C556D:EE_
x-ms-publictraffictype: Email
client-request-id: ec162b4e-af4f-4a94-bc3d-8edae367361b
request-id: bf7beb82-03b9-47dc-3fde-08df64c3d72c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|376014|366016|1800799024|11063799006|56012099006|18002099003|261102123227099003|261021121427099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: +QvdfaSSE7GqAZc+BApzITrh6mHd5htxNL4UwPIgHprrEabLOme05oCYnKtFwzcIu5KD1EHTZvzNouyZNk4WcsQ7Na9Vl69ls3w5tHqcxRw2+iDW/6EhUjja6mIHX2UTMhhdj5wcchvUdKVo7qFEOD0BFeNOyTRousO1qzDmA9qW1tcznWJzq4opE+cejR2UU2Dixl4r3s7OUDjU2Ni5Vqmg0LZHEX22qiIi2Hom+Ebtip2RIAK8WnVNM9QKLzSsSfFDPI2uYHC1hsuS1GyvRZdAfXwKbPvXVi7vfVzsH09YKXdBiV8+bSp2x869LJcdkzEqvpVmNjVMCUIhjR162muLevsRxoiGAL0leVAymPUg5R22bjuvuXjNbPNbn1oaZkv8uoCYkp2Y4UibuN8tgH6k8bMmFwdGYLS++4ZHEo90gfh2Kv/ahaAZPVGot2Vef2cUeaNAGuzUxfY/dBwA5nPFnFtYgM+5ZncgHG62Cf2i2Lt4z/1pyHGmmuEbbeYNoV3oZQKnhKl6uLijT4ZndmJWJLWHi4ryEtQGD/tLSHvX3NwGJi8mR5IiOCsLI/r2s6IwR809ENUVVwIfceaUDLsm7+JJKqe3Goxyi7+xPfctwEUFPMMQK7WZwLL67OP2fPsaHIdVhTt8KyTWhYEIWije2hhwIt9fbrWm54GXCbE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(11063799006)(56012099006)(18002099003)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ODF204clT6+kts3uWFNeXX+0WkXb+K4Ra9dz9bt/JlVoecuVR9sXWhlInTWu?=
 =?us-ascii?Q?00s0cBUVDdL1u/gHZkx+4LsOXkygqWNJp3522EV3gx58W0UewSpxfihZwFz2?=
 =?us-ascii?Q?EJ6cDehx/RU6I3YGa0uZYs2NjwfZg+hXCyN/p1XNzSChWv4JB5G4vGLDCwYg?=
 =?us-ascii?Q?4A7ZKGiQzJVd4Y8uG7aD/pVnP4dgf2/IXXS26ij/j7d3yZ7eeKtZy1ZIIsid?=
 =?us-ascii?Q?7YzXoHS8t97cVmxlYsAgu1BnWyosTkUJXiHbZ28g33MXYXFM7wb5wg7YWi7y?=
 =?us-ascii?Q?Dj4DDzSbJGB38o9ihLDk0p3mP4Xx8Rrtqk1HFOo0jwxDKRre4TMiBYrtIth4?=
 =?us-ascii?Q?smuZ20uf9IoJVsWtEUhSCRiT12hJDObXfifjU0E+dHD2sKyLe7xIheuQRNIH?=
 =?us-ascii?Q?+D1uyDencqI435G3gnOoPpOkmLYHbONQ0rpb6CZUWaF57s5xkO6y1qyPn0bP?=
 =?us-ascii?Q?yCHsOV8E5kUhU33Nc7s0VVD/intq0UVT9ToQWi8dFFQkJkrhNi6R7r4IQXTv?=
 =?us-ascii?Q?Vadkc1e+ksIfH/4n1kjKqFlUEQGLDy3bYXOJGJBcVmAz36/moKcDOmP9rUWh?=
 =?us-ascii?Q?sIAiHCln3eD1872wORWRREe6aYqTFqgug5kXpdiBGB3rfJz5/b0FsnNpNgFi?=
 =?us-ascii?Q?M9CtvnU9uJMstA4QS0y3krcF2/0sXbDmBLbsBzJL0UsYYzyHcY4IV/CJkqG8?=
 =?us-ascii?Q?uoot1M5blt/OzVphFpZN57K3DBjSuSSNq76modqf9r+JDBpf23ObVq48KzTU?=
 =?us-ascii?Q?+8daBTQE9vYFP9D944M4FVQiB2x0isxd+Fea5DFfQQ4vqha/5JLspYc/WZbq?=
 =?us-ascii?Q?+A+jlA3OEVfDgFUGnIWhXPYLPcvxWhj8a5E1tAKamhcKSKM79Jo3x2QVQ6ih?=
 =?us-ascii?Q?FOQ8yOvOHde1kCYJfymj5n8hQmtvEtHJ8S0LiA5vtY/NCPuc7WqmvgxIrSuB?=
 =?us-ascii?Q?nv6Pc4xqdwmQlrA+FAfRi7po2o0gyHyiLFsIsso+GCwPSmqkvVuo/XBXtf8c?=
 =?us-ascii?Q?nuX5gqcUBtmbSCQkfV2+NV6NPdg/cwB/H6fFT7bit4Fm8H2vDCcs04HtI74h?=
 =?us-ascii?Q?wstPaBGlrqlf3Ty39o71fr5ZylInAGx92Hoy+Zv8GRADqWguQ1hIlR4gBt+J?=
 =?us-ascii?Q?TWS1jhLxLSAIzsNOATLXNbkar10B2XfE2fe2pPf6teGUNAuZyp5gs4E0OcMz?=
 =?us-ascii?Q?8VuDfifniQLG67ErJWk6EofauNDbMDySQH248hyK+khFTa0RnUZeKQbCR7gU?=
 =?us-ascii?Q?3BDFbaK9e+dxyxRhzF9UEh4mogzKJz/CGr4YNs6+EjKK8TU2PtO6M8h2Hva/?=
 =?us-ascii?Q?1srqMNMwX/OiAMnmmEPTQJBBxjrF3+V5pzSu6ls2JWrVLIcjz1l6GMPc9lMt?=
 =?us-ascii?Q?SjCLYcYozO9paGCbu2srAkNnWNFkYkjLHoJleAEBA+GmcmbuhOF0u4UUUlHU?=
 =?us-ascii?Q?05TTkFh7pzB+vOOiGNhclLy2vZaM3ZnUxoQmwjWrKSlRQGX8sNSLCFpu3Qsn?=
 =?us-ascii?Q?ft9zerMlnShpny0HuQfg35tNC5aae6Fz7mWcfWWBube95Gz7mVDmgb7xGq4E?=
 =?us-ascii?Q?aSpgxtUhfp2zHJ5/6JCS8wR+P6Ek3OwQdrmPLeM8e+NLDMe6D/kni8GJe2p5?=
 =?us-ascii?Q?ZOueImCeQJPLQCry1bVnkctDheczoTbP4KuC+7Z4e6s64wIfzg007UpwBMCG?=
 =?us-ascii?Q?+ph5p23x1nLkzfy2chryIvMBgIB0z/nrht6PjVCG4y6fdCYYVVr0bh23H0aU?=
 =?us-ascii?Q?rmDK+xwl9g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hL35fZ09ZggOweUKuvJIoZdNZPDlJ8Ur7yYiZUMehTVFHNzWfUWsIdvxGt0bw39uRfc8Y+s3Z3xitEY2d+wKVORajnETm6bSfkpdHqvNHuKWDjXTdhb/f1pzYw5aSQLlpWwwc1M4hhcojSXcDcSGnN4Z8+VVeZ6xxYJAeYVPNi6W6YS6/3vK3ya5YGLQRVc5hB5LC65p5txil2yeqNyOfWKqX/KHqhfYx08kQljFucWABm44yHup1Olru5L7NuxE3MMmSrr1QvIN8YWkZaJU1Eb7F/+J1w0Mm4vS//r8uhNlRd6xRgRcqppc6uIkOPMw5fPMs6p1k87Ag4sEGaxaTA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5748.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7beb82-03b9-47dc-3fde-08df64c3d72c
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 09:20:40.0982
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ToDjWYejNd5N9HbYfno+JVQX6QFl7nZc7QPrx4COP7NqPsTVimqJWpc/w43VflWJ5IJfJcfO3+BVDR3MgYiakPxZIH2/ytd9kX2exBmabGs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF7353C556D
Content-Transfer-Encoding: base64

SGksIGdpdC1qdW1wIGlzIGluIHRoZSBjb250cmliIGZvbGRlciBhbmQgSSBoYXZlIGJlZW4gdXNp
bmcgaXQgZmxhd2xlc3NseSBmb3IgYSBmZXcgeWVhcnMgdG8gcXVpY2tseSBnZXQgdG8gYW5kIGlu
c3BlY3QgZ2l0IGRpZmY6cyBhbmQgZml4IG1lcmdlIGNvbmZsaWN0cy4NCg0KSW4gc29tZSBjYXNl
cywgdGhlIGNvZGUgY2hhbmdlIG1pZ2h0IG1hdGNoIGEgdmltIGVycm9yZm9ybWF0IHRoYXQgaXMg
bm90IGludGVuZGVkIGFuZCBnaXZlIGFuIHVuaGVscGZ1bCBlbnRyeSBpbiB0aGUgcXVpY2tmaXgg
bGlzdC4sIEknbSBub3Qgc3VyZSBpZiB0aGlzIGlzIHRvIGJlIGNvbnNpZGVyZWQgYSBidWcsIGEg
c21hbGwgZmVhdHVyZSByZXF1ZXN0ICh1c2FiaWxpdHkgaW1wcm92ZW1lbnQpIG9yIHRoZSB1c2Vy
IGlzIGV4cGVjdGVkIHRvIHNldCBhIG1vcmUgcmVzdHJpY3RlZCBlcnJvcmZvcm1hdCBiZWZvcmUg
bGF1bmNoaW5nIGdpdC1qdW1wLg0KIA0KIyMgTWluaW1hbCByZXByb2R1Y3Rpb24NCg0KICAgIGNk
ICIkKG1rdGVtcCAtZCkiDQogICAgZ2l0IGluaXQgLXENCiAgICBwcmludGYgJyVzXG4nICciYSIg
NTogYicgPiBkZW1vLnR4dA0KICAgIGdpdCBhZGQgZGVtby50eHQNCiAgICBwcmludGYgJyVzXG4n
ICdiJyA+IGRlbW8udHh0DQoNCmBnaXQganVtcCBkaWZmYCB3aWxsIHNlbmQgdGhpcyB0ZXh0IHRv
IHRoZSBlZGl0b3I6IGBkZW1vLnR4dDoxOiAiYSIgNTogYmANCg0KR0lUX0VESVRPUj0nbnZpbSAt
LWNsZWFuIC0taGVhZGxlc3MgLWMgY2xpc3QgLWMgcWEnIGdpdCBqdW1wIGRpZmYNCiMgMSBhOjU6
IGINCg0KIyMgV2hhdCBoYXBwZW5zDQpUaGUgZGVmYXVsdCBlcnJvcmZvcm1hdCB0cmllcyBgJSpb
XiJdIiVmIiUqXEQlbDogJW1gIGJlZm9yZSBgJWY6JWw6JWM6JW1gLiBUaGF0IHR1cm5zICJhIiA1
OiBiIGludG8gYGF8NXwgYmAuIChmaWxlbmFtZSBhLCBsaW5lbm8gNSwgbGluZSBjb250ZW50ICJi
IikNCg0KRXhwZWN0ZWQ6IGBkZW1vLnR4dHwxfCAiYSIgNTogYmAgKGZpbGVuYW1lIGRlbW8udHh0
LCBsaW5lbm8gMSwgY29udGVudCAnICJhIiA1OiBiJw0KDQojIyBXb3JrYXJvdW5kDQpHSVRfRURJ
VE9SPSdudmltIC0tY21kICJzZXQgZXJyb3Jmb3JtYXQ9JWY6JWw6JWM6JW0sJWY6JWw6JW0iJyBn
aXQganVtcCBkaWZmDQoNCiMjIFN1Z2dlc3Rpb24NCkxldCBnaXQtanVtcCBzZXQgdGhlIGVycm9y
Zm9ybWF0IChpbiB0aGUgY2FzZSBvZiB2aW0pIHRvIGF2b2lkIGluY29ycmVjdCBtYXRjaGVzLg0K
DQpLaW5kIFJlZ2FyZHMsDQpEYXZpZCBNb2Jlcmc=

