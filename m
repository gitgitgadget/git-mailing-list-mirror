Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796513913;
	b=dX/XrYUCqOSa1UImGcT0MxCZCo1eu/CjplcS2zz8F6vDgLmeDI4tX9KN9VWHSK1GYJ68
	 pG0dthiCAMhTvi05uVl5WAhKXnWam9DWZl+r14TOKhTeLBq+Uekl6C/bS0TBToqUH1r93
	 i5nPWvml47GEx7lFezMMavv5WD/wt11UpXTCYzlthAHnE2kJ7wlKmRlSpz7m7Iou2fY98
	 zzKsn1z+4Hv4vZBSZcdsXPSWPDdXc3riLwwHCKekJXJmoz5k9oeElnbktDAvLxWDlxx7y
	 cSn1qWtSRFvcRC7wvpocJTgVIlGTsh4nnXIZozLY+kTPVLRSLwdKuXxPL/erb3K3m4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513913;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FhAr4KWOoA4UzH7ri9xa7KG8qRbVO3SB9Bj20NEVgAQ=;
	b=2/14UIrCl67RyRbUucDrp+GBNoNNBtuOTa+HIP54/hT1ahPv59n3Xb1B2z4mU48ELoRB
	 kMSHlCBh9LBvaUB1E8GHgt6TMxTSf4GKOJ8Ie2OhFkf3LjDRf+phfGoMLCl2gUNDb8eMB
	 jxtdWq7yjE3aOx91KR1WgFJgCnhGgxj46Fi0uyGFNRrgq/6gCHX0Nk+5DcAcAd4eW2xio
	 MfDf0LaTyVzSnF4mD27bj0SX+aPULG6T2I6r9CNm2ify3tFOWXUs5i4HdUdTZxu7NqrDy
	 3Fpz/PMqM5QybBMwWBftV0gf3OGY4ja0sL6OiPUBi7W5dZisorTbxbBLVvXPTGb7l7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=IHfkV6DU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.68
Received: from GVZP280CU018.outbound.protection.outlook.com (mail-swedencentralazolkn19011068.outbound.protection.outlook.com [52.103.35.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D283A606A31F
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 23:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D283A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=IHfkV6DU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pC8C0awSa5DGC82jIodcBgCHgxxhDunebtbSNs/HLhUsYUW3lZDmpi5/LzSzIi5I0DEu6zXb7grEcYqfd9SyiM83oTx34qpFWn9B679tJTjRb4N6lcvVI5W5zaXVY2HlT3zp9BpTvsOKoXAJ/wctZ2JMqZxxWoiKFzndrrR1slK8LPmU0A7bVabx43fwZg/+bWW2oHB8Smwpo4kvC4a765tdozaxwVW+WZTtoT5iqAYFnTCxpdkzdwMqLt73AvitzzbiYm3C2qAtIABBFYrBcPCEMZyKRU6QpIXm/BfnFFeT5QEwsB1B98iB4bVfzkZGGLy1MMnZnF0/elj2J61g4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FhAr4KWOoA4UzH7ri9xa7KG8qRbVO3SB9Bj20NEVgAQ=;
 b=eMweC3ng2Ux6XCk6p+GZWuZLWaEIpEp4lNg+I9IfbIH94LYBVED6AbWQDdcNPA7y75wWNJ8CGsWEWonyM/jb9yUCpI52Uoymtmpv2DWMlxnDScZ3G52KSFvYtDfSBNBHpd8V3fUN36Eo/AmxJIe0eypNZ3Z1CdTFkM+I+uqATk2eY1fGhb0xnxwGqth8DqdmOPtcihe4pxSDcNLcb5BXZwckmUyi7eEIjS/xhffXVOxBj0apRVdxSFwxtjssrJCZxpRAtspv5id9yuagDOpTzE9xZBYv4U7Q4QutNYpBqdsqDdDyqXoAfyOzuTSy0JgFWbOKC0hjXCHvg5WODjeCaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FhAr4KWOoA4UzH7ri9xa7KG8qRbVO3SB9Bj20NEVgAQ=;
 b=IHfkV6DUR52ApWMQcGPJXiqvpSmIDRDoo5OqgnCpwpJVv38sNW6pT3WL33cdBEG6jss/Lxtg2RmM0krqQhbglN1iYrMHXd8PI+XPM2tzhBi7za9QDHaaHKgks0NyicPnWT+JGbgw88Z2xbKT7cK33qhOW2W99LM+ieNQrWxjN7frm+ErzJODfFgHrM7sUFW9qTvL9RF2Syv9Kb2DOduaTleM1Al8grkSNiTd9GFbdERGFnXV5DyQQ7Dcua2lf0uy3mBNXtRhzyeIFMSWf9wtaAJle3nXWn7JUkp0NPIQmfJ+0q68ql5zvRd2e/4g7z8ntobTYecp4sQMLAysaFn59A==
Received: from GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:18b::15)
 by GV3P280MB0794.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:f0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 5 Dec
 2026 23:38:30 +0000
Received: from GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM
 ([fe80::3a04:b7bd:3331:4f05]) by GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM
 ([fe80::3a04:b7bd:3331:4f05%3]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 23:38:30 +0000
Message-ID:
 <GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM>
Date: Sun, 6 Dec 2026 00:38:28 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: git@vger.kernel.org
From: Juri Berlanda <juriberlanda@hotmail.com>
Subject: [BUG] git-shell custom command symlink behaves differently with Git
 2.53 than it does with 2.43.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0161.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::14) To GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:18b::15)
X-Microsoft-Original-Message-ID:
 <b63f68d2-bc99-4ec9-b8aa-8c10dded40bd@hotmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVZP280MB1178:EE_|GV3P280MB0794:EE_
X-MS-Office365-Filtering-Correlation-Id: b1ff8142-c4bb-48bc-14b4-08df5328ddf7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|20031999006|19110799012|8060799015|39105399006|25010399006|4140399003|10092599007|24021099003|55001999006|15080799012|5072599009|23021999003|6090799003|37011999003|25031999004|24071999003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MTM2OGQvc3Q3WWo3QmRmRXEzeXdZNDcvVlRsTmkwZmVyenlmTmFLeURPWGJz?=
 =?utf-8?B?RFUwSjA5SjBucXVTeXRZamlUUzJvdG4zYVY2WkZTTmhEeG9tVkdkS2lzWXhP?=
 =?utf-8?B?Y3RvK3lCVzRyK3JuOGF0STBYWE44RDY3K0ZtU2RsQXZ0OVQ1OVRWbnhoYld5?=
 =?utf-8?B?cEkyaWd6UjZVTkZKTWFNRDR1S3lhYW5FVFBTYmdPblhMcVM5OTRqRFRDUWNz?=
 =?utf-8?B?UE5QZVNqQjdEYmp6RUh4ckEyM1NpMndYZzhTdVYwdk8xVStjSmlJMkdaMHFx?=
 =?utf-8?B?cVNvYnN1bGNVWWdNZlFqSjFwSEJHd2piNWJDUVRqYlk1YXV0eHZ4YW54eEY3?=
 =?utf-8?B?aGlxQm9OZ0tEZEV1aGE0K3Zqc1BzQm0vVTRXNmIrKzFLbHpDTDhLaXFYNHJ5?=
 =?utf-8?B?dlVCSjhBYWNCdHJBU0FvL25Fb2pZc3ZUd3dNcmFoVE50MUNPSStnbWN2NzhT?=
 =?utf-8?B?czhsN21uQUpPaTl6eDAxK0h6K3BLQnZ0NXo3NmxMME1OdGxrSUFOYWxqRk9Q?=
 =?utf-8?B?cGJyVFN1ZnBLQWdyZkRqanFRYVpJYlJZNnJVRTVZL240MUg5aG4waFo1NlZp?=
 =?utf-8?B?SUN3K0pYYnFiRGM1bzVIVVhib0tjQVFmR0t1SFlLa1Zwd2U5NURBV3pxS2x5?=
 =?utf-8?B?NnF3azNLVDZPSDhxQnNsb1VHSDdPTWpnbzVlcHpZMVovcmFOcER2aExFSmE5?=
 =?utf-8?B?Y3dCYVNNbzJiQzlSdURCK0p6VXZuT21YVkRvZlNJKzdLenhUdnJmekRCa0tw?=
 =?utf-8?B?OTlRcG5rUmV4Qk1zYVhTanpWWmpJMUZlekFpQ0xubG9uU3pEcmtRamdyLzdl?=
 =?utf-8?B?THJNSGdDNmhvZWFQWjd0OFFnSmhiTzBReWRnVlFzdTFzMG4zN2Z2YUUyZGJv?=
 =?utf-8?B?aFZKTWd0SzIxSExQVVVaT2oreFZoYkFiSElLRVVsT29VYnRhY3VuRC9ycHJ6?=
 =?utf-8?B?a21PRlFyOTZCM09nQnpvODZZdjQxNjNhRVM3YndEbU9vVmllVnlFMWc4Tm9Q?=
 =?utf-8?B?Mm9EYnJQNFdLUXErWUlrQ3IzYmNSa24vbFQrbjVzbTlGTmwyakZuYWJVNFQx?=
 =?utf-8?B?R1dUalJqVzVIU1VrMVFaYjA5bWFjS3VnUXpUcG1XN3hSS2h1MVovZGQzdVZv?=
 =?utf-8?B?SUJaY2pSbVd6TWZBbVh1cTBpRERBdmpna1p3ZXcwYytBQVJzS2NUSWFYZ0ow?=
 =?utf-8?B?OS9YVXV1R0szTHdxRCs4OGRpVU0zMnB5Vld0aUhuOXdjRk04NjR2YTJ0akM4?=
 =?utf-8?B?YjFkTWdneSsyS3krRWNhYmtJTlF2ay82SGdrZ2F6YlBzclkxWmgxT0RMSG12?=
 =?utf-8?B?NE9hblJ6REVBbGhmcllFbVhMKytuUHdMUk5OV1kybFNYQ3ZGemlFTnhEdW5Y?=
 =?utf-8?B?NFFrYWkrc3FyVTBVUnZtVVRUalZtSDhrZE9uaE5ueTZjbWpGVFFqd0JWbkg4?=
 =?utf-8?B?T2tta3pTVDV3RHNXTkNTSVYycXowWGhCVzlUYk00SU1MUExmRHpDVXhzaXpx?=
 =?utf-8?B?dWc2U1l3MWpsUE5XY01oa1ByM1o4UWxubStLZGNDNFNuVWVQczlmNjkwVDRG?=
 =?utf-8?Q?m69yYeL1Chn6w9XAXIZ364l7E=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFVTUk81MWxCeEpuQzlzdVVRL3p0TE12ODd5d2dQaXN2UDZYb2NNLyt3SGJK?=
 =?utf-8?B?THIxcXQ4N25VcjAxL3RyVDduZG5VSEN0YUpjWERQSktLai9MVTlGQ2dROU4z?=
 =?utf-8?B?OURzUEhxMWdVa0lQdzRROC9DNkdGRXBoWXRadmxVNWtrTytNMW5qald1Y1lF?=
 =?utf-8?B?MG5rVzRjOXZaR0RFK2VXNHIrT0w3Q1MrS090TXE5cEIzZmhuTVFsVXVIbnNl?=
 =?utf-8?B?YS9raVl5WlFZWEJnK1hiMUFKaHdpWFZJWU1YNm11eGl0czNseXZlUGMweERu?=
 =?utf-8?B?S2QweGlrRGZBb0xndlZBeFVyaDhib2xBOUlyY2s0eDUyanU3ZUtpQmxRYXhi?=
 =?utf-8?B?TXptc3NMY1hlREJaUUhQdmswZElOeTRNRU5FMzlCTEJ1WFo2ZWtOZmhHc0Ju?=
 =?utf-8?B?ZXdUUExyTGJENTd1YkpJQjJ1Rm1RR1RiMnBZaGllMUIvQ0EzUmZKSkNHY3B0?=
 =?utf-8?B?blUwMUIyRUdKbGFJTFMrUmdnL0NhMk85bWloSy9kWmFHWFZxZ2ZmNjZObmFm?=
 =?utf-8?B?UHlBZ0NQcXQzU20zcGFjV0RDTnNTZHViM3RJM1A1QUhSZ2x1eDhEZERZbjFQ?=
 =?utf-8?B?VTR6Z1BPWE1vYnAxTmVsYk9JSHN4b2xhSE9DeXo1aEhyUXlDUlE2cWFsUCtC?=
 =?utf-8?B?di8xcGtaakhiU1l5VWtqRmJBNXRLdDRsRGdDMnJONG15VzZ5Y2I2ZVpmMk1v?=
 =?utf-8?B?QTd0WEJJcDRzalFMWW02VzY2azh3elFLYU9vNDBvNTNKYm5XUm9rMm8vTHNY?=
 =?utf-8?B?djBJYU9zam5mR3Azd3hFMXk5YnFKZmhqdjJJMU9WbjBsL3FWNGFzZXIra3hq?=
 =?utf-8?B?elYybWx4SjJqd0h4eGN5V0E1ZnVoV0dZWS8rN0piM2pvekMzeUtIbGs1eThM?=
 =?utf-8?B?d1lqZ2lzb3ZRYm1SQ0dVdmV0MzVBODFEaDFEeUwvT1hFKzJ3djhpajIwdlRv?=
 =?utf-8?B?ZHlSZ3JhUmFld0tGNGViQzBaazhxUHVvOXFZZ2lDdFJ5OHcwVW1pTnpIYU1J?=
 =?utf-8?B?WkdpdTkxWldYWlAyN3czUElnRWhZWUM3UGhiMG1kT3VtMU54OGsvUmJFQ1p6?=
 =?utf-8?B?L1ZrUFl5d3VRZEhlVkQ1VUZXN0h1VTFtS1JjM3NvZG90NGl0R2dvZTdjVEVy?=
 =?utf-8?B?cDJHK0F3OFpkOVJ3RllyOERDSmtybVkxTVJyOEVOeUYzQll5ME9nL0ZJRU1N?=
 =?utf-8?B?WThGSGdibHI5MDRESzdYMnBNazZqN09nSHBVckdyK09ORS9EVUJmMEp5bVh5?=
 =?utf-8?B?TFlDMnh2dWg0WmtGSlJ0SkxoTkFDdHIwbFo5VGZzdGJvNVJJWExYTDhTWUdj?=
 =?utf-8?B?QnVQL21TVjE1MldobHNXaktieXdhUFZNMmRuM1hzd1JuT2J0cjBRTDQxZXp4?=
 =?utf-8?B?c1hDclpCYkZGOElQTzE5OE84aGgxeGt1TDV5K2hvTVc1cVB1djA1YTZGeUxK?=
 =?utf-8?B?SGMrNzVDY0lwalVUU0JJVUpVdFdkaTdsYnJ4MTJ2V2xOTzdQck1EbWMwQkZ5?=
 =?utf-8?B?dUZob0hyMy9PcnArOENuWEEvUWlFSm1WSkZmNUJJOXVXVkxkT3d5bE1UUUVV?=
 =?utf-8?B?YVEwbjBIb245Q2lOd3pycTd3NjZWcU04Z3UrN2xnc0pibjFZRGFWaUFPVWJJ?=
 =?utf-8?B?TUFQRzAyWW9LUW5QbVczcmx2Ukw0SGsrSjdEeHIzN3VtQUhySUxqVFllZ0FR?=
 =?utf-8?B?MUc1dE16K0ErWVhVd3pIdEkwZy9ST3NYT3h4V2s2elF0TnZnUTd5N0Y1ZG5C?=
 =?utf-8?B?OUhWOENFREU0OUdBbTBzekhmNmo2RmlMQ2JQRE1yZ1krTXpwbkwyNDNoZFN2?=
 =?utf-8?B?aUdXdHNUekhZaFlOWlNlWHE0SGhiZUpGTm1MYkM1VWhsUHc1bzJBaEtRaGFV?=
 =?utf-8?Q?kyRz8zVAwoBRB?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-10872.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b1ff8142-c4bb-48bc-14b4-08df5328ddf7
X-MS-Exchange-CrossTenant-AuthSource: GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 23:38:30.0453
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV3P280MB0794

Hello,

I seem to have encountered a regression in git-shell when executing 
custom commands through symbolic links in ~/git-shell-commands.

Environment

Working installation:

Ubuntu 24.04
Git 2.43.0 (1:2.43.0-1ubuntu7.5)
Gitea 1.28.4 (version output: 28.4.0)
git-shell configured as the login shell for the git user.

Failing installation:

Ubuntu 26.04
Git 2.53.0 (1:2.53.0-1ubuntu1.2)
Same Gitea binary (identical SHA-256 checksum)
Same user and directory layout.

Setup

The git user's home directory contains:

/home/git/
├── git-shell-commands/
│   └── gitea -> /home/git/gitea/gitea
└── gitea/
     └── gitea


The symlink points to an executable, statically linked Gitea binary.

The relevant authorized_keys entry is:

command="gitea --config=/home/git/gitea/custom/conf/app.ini serv 
key-20",no-port-forwarding,no-X11-forwarding,no-agent-forwarding,no-pty,no-user-rc,restrict 
ssh-ed25519 ...


This configuration works on Ubuntu 24.04 with Git 2.43.0, but fails on 
Ubuntu 26.04 with Git 2.53.0. Git operations such as git fetch fail with:

fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.


Reproduction

With the symlink in ~/git-shell-commands:

sudo -u git -H /usr/bin/git-shell -c 'gitea --version'


Results:

Git 2.43.0: succeeds and prints the Gitea version.
Git 2.53.0: exits with status 1 and prints nothing.

Executing the symlink directly works on both installations:

sudo -u git /home/git/git-shell-commands/gitea --version


Also, executing a different binary through a symlink works with Git 2.53:

ln -s /usr/bin/true /home/git/git-shell-commands/test-link
sudo -u git -H /usr/bin/git-shell -c 'test-link'


This exits successfully.

Replacing the Gitea symlink with a shell wrapper fixes the problem:

#!/bin/sh
exec /home/git/gitea/gitea "$@"


Relevant strace output

On Ubuntu 24.04 / Git 2.43.0:

execve("/usr/bin/git-shell",
        ["/usr/bin/git-shell", "-c", "gitea --version"], ...) = 0

execve("git-shell-commands/gitea",
        ["git-shell-commands/gitea", "--version"], ...) = 0


Gitea starts successfully and prints its version.

On Ubuntu 26.04 / Git 2.53.0:

execve("/usr/bin/git-shell",
        ["/usr/bin/git-shell", "-c", "gitea --version"], ...) = 0

execve("git-shell-commands/gitea",
        ["gitea", "--version"], ...) = 0


The executable path is identical, but argv[0] differs.

In the newer version, the executable is successfully started, but the 
process exits with status 1 without printing anything.

The Gitea binaries have identical SHA-256 checksums on both 
installations and are statically linked.

Question

Is the changed argv[0] behaviour intentional, and could this explain the 
incompatibility with Gitea?

I am not sure whether this is a regression in git-shell, an intentional 
change in argument handling, or an interaction with how Gitea handles 
its invocation name.

I would appreciate any insights.

Best regards
