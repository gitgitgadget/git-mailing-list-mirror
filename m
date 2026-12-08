Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796770468;
	b=FEmeO2Fp96hZrBxHP3B3GC8bXUJgJyT2+6iKmpu2xPCITgiGWJfW5hwhR7t0NzRIZ/a7
	 76m9P99NoSiho6cDy0zPP/B/6kreT8DIJL6vp90lE63xfqm3ptIBbdYRW/3ztuTYw7Efi
	 HJc5JHXu1GbxQUMloTDmLkjqptuCTut/s/YOzhWFHeCO0B96ph7s3yoGaQw11OQsiHYgt
	 6PpPexjlOXYiUyDKxQB2DSa8WInNalxsXDMPrcHy77J8R8WFfffIzQ0delkHytbNXc7jM
	 U7fbBB6x1BmUXzupLPBn799PsWHvEOAMe18mku4MlDPh7p3FT77d/DrZ9ulYTaMxoRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770468;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:From:Subject:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kYGOTZ8ep6GvsxzqCwBBKteiQDmbI5zHTRiY3bWHzFk=;
	b=zflB2eAHs9hhUiq+spwtUPqYDlHEzdg9DKlqrRnkV3L9ftrqV7Qxbi9TzAu54vED1rRV
	 wMvycB2DROp84uEtQtIK9F2QeiDYFpXIUkz4ToGKeb+t3iH6U9/pmyi/3aJHXdo/kr4Pq
	 2yuCFlR02tTowGgWU/3wgPNCI9Sv8BmJ+5BowjRBjt/WujdH45mTfbhvMu1UnOmfdvxmN
	 UKsNW93OLmS5glSiWCTWThAHrgIMm/6SlEjjF1nuFzu5qz2HoreNLHGsJ551jsPwbXh4a
	 9s26jxtGlU3dc5EjuceD63gNnT+QVkfLjcUZueN2x0oOC8l6uTpYZiNZfgDMIRbJ2Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.de;
	spf=pass smtp.mailfrom=live.de;
	dkim=pass header.d=LIVE.DE header.i=@LIVE.DE header.a=rsa-sha256 header.s=selector1 header.b=BelG1LNc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.73
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013073.outbound.protection.outlook.com [52.103.35.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D12606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 22:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=LIVE.DE header.i=@LIVE.DE header.a=rsa-sha256 header.s=selector1 header.b=BelG1LNc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AEWjprUQobgPTt6h/qHHXTpFTmNhCMumbEmXbgPBlC42F+sJa+GJ51KuhwV9r9gDuaok0lR9ieAR6PEkv4rtqM58W2PNf47Fhv93uALGU47KAGkBS7eLQZ4ahuF36PhgLcBZWH44mFfKFNsOAiKNn/4wpCpfqdYL/JHD+6F9d5hqSfv0suOtFiDkgI2b5QT9NO+vJJw2PVWR7Y5G8UaMO+MSDL34Kdr0tqt2p0Od8H9A3+mL4qgbHGnvZCN+9IgSPtU4uZqKryVK++mq5PeNVS8FaVR2sLX5X55auZ29ZyZB9t46IbgK/Yyo/YicIFK7QTIPSLgJJcsALHvkfb+CXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kYGOTZ8ep6GvsxzqCwBBKteiQDmbI5zHTRiY3bWHzFk=;
 b=apvGOJhW/U2DRMXCT3jjTGI86IyurxjDe6k0CzNofpw7b5djfBDDMVF8+6T01sJTYJn+qn/H3yn7ps10PF/ftE5zhfEljAYYGpucOeRvIy1IRH8QyKMwsSLG+fzTaJkHJ10AnNehktrHIhp9ihfkJeWQfI22hS2YsQNXSsh4Sb6pZ6u9rE4ljE/yLj5BFI+q9ZHKaYex9yzcQOz/FVhJaXpDbH6PcW1o5Izm2e2OGwb5m6qXos7ME7hg0g9RmHLDzXGuAf6V/h9NTPFBHZFIvdZyoIaWppUW2APEjvzfJdDoE3i+DpGluY9U8haRpOX6Evq3/MmTvHPAlDSb965EOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=LIVE.DE; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kYGOTZ8ep6GvsxzqCwBBKteiQDmbI5zHTRiY3bWHzFk=;
 b=BelG1LNcNAq9yz3dZ8UgpTzyv2hMX/eqh2wSS4b43wjYQZ6kQ9FJjZaHxCW+CnkCJjMajxRTOaRJDFLN6EEJ08EjZp2Vxe7uX1eoMZKfIQL72+UmhT4Tvqd03CE05sQ4c1pWCvSdOxT9PYaMGqBB6+mWka0UugZd4/imsqhVTIDXg9h8vlqlcIUbZGifkyTTAJ2yFS0aKAS3Lwbd0MocZnmtVr1IGO0dOeq+SvzkXPora+WYW8a5BIaxb0DnsFbAs/sveHOMtg/kq/9gdOLGWMMQkUjawGGj/QznKPQZQEGADfYNkZlm1tI7W292DOZVn11PvAW/hd2fp+gq9HW2Pw==
Received: from GV2PR08MB9208.eurprd08.prod.outlook.com (2603:10a6:150:dc::14)
 by MRWPR08MB11683.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 22:54:25 +0000
Received: from GV2PR08MB9208.eurprd08.prod.outlook.com
 ([fe80::4728:ba8d:79f1:2f2d]) by GV2PR08MB9208.eurprd08.prod.outlook.com
 ([fe80::4728:ba8d:79f1:2f2d%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 22:54:24 +0000
Message-ID:
 <GV2PR08MB9208C11D56D9FAD873E2F65A91562@GV2PR08MB9208.eurprd08.prod.outlook.com>
Date: Tue, 8 Dec 2026 23:54:21 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: git@vger.kernel.org
From: "m.vanderwijden@live.de" <m.vanderwijden@live.de>
Subject: [BUG] upload-pack: v2 aborts on a 0002 packet from the client
Autocrypt: addr=m.vanderwijden@live.de; keydata=
 xjMEawIisRYJKwYBBAHaRw8BAQdAhSt8XBoKcVuzaN2I1VFbR8o03wLSBTtprzeKdDTLLmLN
 L20udmFuZGVyd2lqZGVuQGxpdmUuZGUgPG0udmFuZGVyd2lqZGVuQGxpdmUuZGU+wo8EExYI
 ADcWIQTMEyts92CDKwC/+p7K40LVK7aRSQUCawIisQUJBaOagAIbAwQLCQgHBRUICQoLBRYC
 AwEAAAoJEMrjQtUrtpFJIFUA/AkdYmKA15B26VPa6XNZInO25k1iDmlw9nGUfrMeq9IsAP9y
 JvMBlSzBrOsPOO3IUma8dXlqXvZVpl6W7D3KPAX5Cc44BGsCIrESCisGAQQBl1UBBQEBB0Dm
 fcqAiSmFwZxMqLGOinFMo7z03kaO/ksCvCiQK5p2NgMBCAfCfgQYFggAJhYhBMwTK2z3YIMr
 AL/6nsrjQtUrtpFJBQJrAiKxBQkFo5qAAhsMAAoJEMrjQtUrtpFJQn0BALNFi/S3m+kqFQqh
 fQg3VAWd3GzjgxGnIM8JoLG7RY/aAP9dRyTomx1sZDi1LJTRGqOfT2Kd5sU2iAPsEBA5wZfE Cg==
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CPBP307CA0003.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::15) To GV2PR08MB9208.eurprd08.prod.outlook.com
 (2603:10a6:150:dc::14)
X-Microsoft-Original-Message-ID:
 <bdd00387-3ee5-4395-a3a7-f19e1d6da8c6@live.de>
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
X-MS-TrafficTypeDiagnostic: GV2PR08MB9208:EE_|MRWPR08MB11683:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89e4bbd8-b752-4c40-b5f5-004b1a0a7555
request-id: 0b3f23f9-b2df-458c-de11-08df557e3488
X-MS-Office365-Filtering-Correlation-Id: 0b3f23f9-b2df-458c-de11-08df557e3488
X-MS-Exchange-SLBlob-MailProps:
	qdrM8TqeFBvhuFgLLe5qs4jWk9CHdv0AoSLXnpT9YIWmA0M07oVgknE05Y6VFYB2OS82hI8DFqHODWPSH6CUQK49WMbDeJWgM833cVPR/kabfn8nSpMr8cbxAXGKxzpMrPWxLXCEfPN1IQChOEepTMdKDVqiH35af2AWDO5NbjisGOQYIs4yplnVJQR6d/9ETmVrpHWAeuflw3vZ41fXak6UOHwTFcVqta7sHr52G5XOJWaej6BwPEhJ/puP6Vw5F5GMQsUXCQ9TIN3NnIuQu9TiwfYF6VYb1oO4pDRWaCrzuhJlJMT2WQ7d93Naxvd26uXdDBLVSfCoi9SOiRrv8tL1MbGaIV6Jg/Kl/nov0TT83zPXaCw+Q34mil0A8VqSztVL1YMvzDedZoBGnm9ZCAPaPPFFxGj87AQmS0pxeKD1H/1lUN9NGO/iVUSVyo8OMtZpQsJDIxfwNCKl9+prHF4S0+1cI4q/K0DMA/dNM9xiy3bb3xkawhoLJlNGtawo4gG0A3TYv9XfrdPklpdQFfc490bcNiYFCVRc4No3AlnAW709AnSWi5nrhAe8q93saJ9SpNpR/TXG4d4QNVQasQLWEGzCx7US2LH0aFlh4pnGBzu7XyhvDaoEwqz5Jx7Ky/NdIdGIQRNPsC6s1Gt4S2TppZyrIvm/9/xPtkaBoEhWRA9GXZ/jep53DSHXWA1DTNvtcB8HT8SXEPlndqauZNsLjZkfkS+rNsJ/Muv79P/eQYxXaXLD80XDDkWonyaw5G0e5MIbAI34Mri1UMeyy0b1+VLkNR4N
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|20031999006|5072599009|25031999004|6090799003|19110799012|8060799015|23021999003|15080799012|10092599007|24071999003|24021099003|55001999006|39105399006|25010399006|4140399003|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WWg0V1R2NG5YdmxlaXQ3QStyUjNPU1VRWmQrYkRzNW1FbHBQaUhmRnRWdGFV?=
 =?utf-8?B?QmtkWWNtUWdyajBPS2pIN25tQWZJa0VMR3ptTVFKUkxnV3BhQ092eDlhRUI2?=
 =?utf-8?B?ZHZnWXlVdm1BeHd1NDlhVlUxMUszNGRPSDZYY3JnL09FcFlSY3RadTgzNW9u?=
 =?utf-8?B?K21zT1FiK2ordE55UG5JaFVZMXVsbDAwMnA4M1lQdkN5d1BtK1dxQ0l3Njhx?=
 =?utf-8?B?bmc5L0Y0MDVIZFdtNm1RYmVPYkt1akM0SElLdCtlWC9LN0NxbjEyQTZEbmFN?=
 =?utf-8?B?bytsdDJyL3Vzc1hBeUtYMFlReGdvTVgwSGxHTXI5aXFiUDdIampvVGRZM2hr?=
 =?utf-8?B?cVdVK1NHY2I2TG9ZTnhwa1haOXlYcmhBaU44WlNuUVYwNHBmNzI4ZXB6akRs?=
 =?utf-8?B?NFZoZ2RpcldldDdqT0pMcE4yZmM4dENFbHVIKzR4SFNocUxWcHNlQlJTeUVh?=
 =?utf-8?B?N1hMZUNUaXdxRnl0ZlJhV2I1bitmNmt3Z2YwM2d4VUtCSTAyOWsycy9LdXhW?=
 =?utf-8?B?YVZ0b20rU0prd3R4M0lhQ1R6TGtLbGUzdzNpYzdpZEtlcnVHOGMzdTB6dWpv?=
 =?utf-8?B?bVE0UG9FbzRmRDZwV3N0OXFkRXdWK0hub0svT1JYckE0LzhNR3I0SU90MDBo?=
 =?utf-8?B?R1B6UkNIRVFuTGhnY3ZDMnh3bXAvMkVCbFNocy8ycjZ1cDNlUCtYVnFGVVBz?=
 =?utf-8?B?Nm9BaDl0L1gxbU13ZnJtNnRLMHNTa3MvVXlDaUNWbkZnbDBNMlVMaytaNGMy?=
 =?utf-8?B?ZjFLb1M2Z3FOc3pTUlpZdDJXOWtWSVE5OUNOcHd0R2VzR0NvVlBWeGZZMThr?=
 =?utf-8?B?Q3Z6Uks3dXlleDhpM0d1NUIyN2RwT1VJbUc5ZEh0OExPT0dzWlFTZnB4WkE2?=
 =?utf-8?B?TUJ5b244RSs3OGVtc0tBdHNPRkIyL3R1LzhSMDU0Z2FOdjIvREJUMGhMQWdG?=
 =?utf-8?B?eHZVNmhwTGFSUjdsNSs4eis3R3hnYVFEZCtQMmhjeG1RR1UzbTVKeVdpWk1m?=
 =?utf-8?B?TFNsVFFaRGloZEIyUGhFZi9YcDZNWjIzVkR6NkhYYklhVVZHS1gvdGd5WWFI?=
 =?utf-8?B?andsMTY0M0dIVUxFVVdaQ0xieWYvMk4wWEJOeW9OSUdXVURpS2lSSkhSbHVa?=
 =?utf-8?B?WEJJRzA4QnlRZ1ZaVEoxTjRqRzRyTXM2SDAvVUxmby9HRk42Ynl4UmlIakwz?=
 =?utf-8?B?bzEvT2paZFFrWWFBbmIwV1N2Q2pFZm0rMFFrUVRvc0QyRzAyNlhaR0JCYUp0?=
 =?utf-8?B?M2QrSDF2bDdwRWE1bVFRakpGalFEL05BOWt4aXlPNjVKTzBaR0QvVzhIZkxm?=
 =?utf-8?B?RFp6bW5RdTR0SzFYVjh6RVRPdnVOVVVGVVZzbFRSb2U3RGl0NWZuWHBiR3pR?=
 =?utf-8?B?OGxJUDNtM3FhS2tzN29sZ05nUXNheTZtRWIzeC9yZ28xb1A4YlNZNEhDdHgw?=
 =?utf-8?B?cmpTb1l0ak5PRlNqWWh6NldIWVdPSWhaUHltcjJOL2hTTU02WnFXdVovRkYr?=
 =?utf-8?Q?sKuFxKVEmJ6xbK/XWoEAgmqNIej?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SERTMDNKY250SkxwckUzNmJjREJycVhHK1FXajZCVk1rOFFpM3NQZk9oaU9s?=
 =?utf-8?B?VTJjUGE4VEJFOTlwdUtmTURLN3VoMUZ6QjFCeTBoYXBacDdTNHhqYXc1WjZ5?=
 =?utf-8?B?MTBYb0ExTVZxemhOVWlJYW1vS2prZW9vdTAyZ0l5NXZ0WnRubk5iQVZTSS9Q?=
 =?utf-8?B?VTQySVRTcFloeDJjVzUreEN0cStnRjN1Q0N6S0diOXZFcDFhclRqVlovV2hx?=
 =?utf-8?B?NkVTSXIyMkhycFkweTk0aDcyOFdSVkR6bU5wUyt5d3g1OElvMFhxbHVITWNX?=
 =?utf-8?B?S0xXNWY0dmpUVENyVUE2VHYzR3YxN3pYWEpWUkZ0TDA2d20vK3cxNm1Obksv?=
 =?utf-8?B?LzFna1pSY1M3SzEvRTRYOUFleUZKZUNLYTI5YjVIdFdvcmE0M1FTbG1uWXIy?=
 =?utf-8?B?dEtzNTVta093cGo0Q1ZhRFZPQTQ3N04yQ1h6aU5WZ3hWSSthYXU3ZUxuMldq?=
 =?utf-8?B?dGlJcVBqNEdUWFBlZTg0MVFtN25mdzRETzRzem9HOHFhaTBpU252S25vd0pX?=
 =?utf-8?B?MXJxV2ZhcXU4ZXIwYVlKR2xvdHhhR01NalViM2czNHhYdHQrT2JzRGhxLzBE?=
 =?utf-8?B?aXBoaC95SjdPMFp6ajk3TmVqWGtnSWVzWWhURmY2czk0dHFUMDZKSnU4WHlL?=
 =?utf-8?B?S2Z0bEUvMWRJNE5kRWozbWx6Y25FZVlTTGdkeDNuTitFOE9RbUtISnRVR1Zn?=
 =?utf-8?B?RFFIOUNVdXBXeGdyTnAwYm1WUDVsOFo4cVRRclBWK09zbW5zU0VhOSsxa3pK?=
 =?utf-8?B?YTBaZWovU3ZLVm85TFg4aGtYdmFVMVF5QXFDYVRGLy9SOUJkUUFxWDB2MDBm?=
 =?utf-8?B?dXhidVdKN0RUbVhtdGtEZWlDUDdJd1NyQ09WUDA1byt4aVZtQit0T3dQZVh1?=
 =?utf-8?B?RXpkVlg5T3FRSjlkL0JhMlgxZ0J5SnN0aTRLTk90ZXdVMmFtYW54ZURCcFc2?=
 =?utf-8?B?Vklrak5JYVBWZWozTVQ4ZmdjNXFWRURwQUxrOFM3LzFhZzBVa29oeG1YTE1Z?=
 =?utf-8?B?cEdUNm0rRWNSVTkyRS9IaTJ5NVhMVy9NSGYwMlorMWQvK3J3SWROZkhSRFZU?=
 =?utf-8?B?eStIK041YVNHK2xKVDNlTHRjeW1rM3Q5WFU5ekhjOVpHY1haaDMxbDI2TVd4?=
 =?utf-8?B?UnRFRGJyZGExdyt6ckVDY3hNZEpJSzB2T21Yelo5cyttMzdOZ1lJT3lUNkFk?=
 =?utf-8?B?LzEwTENuMElhVjhQcVg4Z1ZKZEdFZE1vUk1pWDhrNDUwS29HQkpMaFZSdndm?=
 =?utf-8?B?MmorYmxESXIrU2JmOVJwWEpqa1dsa09mVUwzQmlpNGtMd2FnRFdYRTVlaXNo?=
 =?utf-8?B?a21QWEdWSlc0WElPSnduNW0yeVY2c2dBSnJDQ3BWblpiQnpva2liaU45VlpV?=
 =?utf-8?B?QTFnWG9yRm9pQUNYb0RRY2Z0ZlJnK3k5VmxiMnVaVHJpTXhLa2lQdG96dHFX?=
 =?utf-8?B?VFBqWDJvSWNXcmVacE04MHdwbkZUdHMvWDRJeUhKVFJmSk5uTG5sczBpYTAx?=
 =?utf-8?B?Ly9hNkNaYlVtRERzUDlpSkZuYU9sUXZLNUR0VGFsa1JrZ3l5T0RYc1p3d0Jl?=
 =?utf-8?B?bW4rMmhqQmtQMWFTeGhGZFM1Z1JjYXYvZDg3TVJ2UEFKR0RnR0QrTWE3OExE?=
 =?utf-8?B?cW8xZThiQTc4L01qeVh4VzAzc1ZMSCtGUk5uMUJXOVl2bE5FdjZqenNzMVFr?=
 =?utf-8?B?YVNGRGpxTWhsTktncytuSWdPUkd2SVlhWXc4Z1R4UHBPSFhFQXVHaC9tdzNR?=
 =?utf-8?B?TDAzVVhSK01lQWNZaW8xeWdObWZzSHFUbjMrKzlzbHROYUFMeENHcG9JS1lK?=
 =?utf-8?B?WEY3SWdkZkl2SUVlUG5ZTW1SdU12UUsvU2piUitVZjVvZ1VUL2RHNnZhOFAy?=
 =?utf-8?Q?VPnOLkq4SYcMG?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-fbb9b.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b3f23f9-b2df-458c-de11-08df557e3488
X-MS-Exchange-CrossTenant-AuthSource: GV2PR08MB9208.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 22:54:24.8633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR08MB11683

What did you do before the bug happened? 

$ printf '0002' | GIT_PROTOCOL=version=2 git upload-pack --stateless-rpc repo 

What did you expect to happen?
die() with a clear message

What happened instead? (Actual behavior)
BUG: serve.c:318: unexpected response end packet
Aborted, exit 134

What's different between what you expected and what actually happened?
0002 should behave like all the other invalid cases

Anything else you want to add:

Please review the rest of the bug report below.
You can delete any lines you don't wish to share.


[System Info]
git version:
git version 2.56.0
cpu: x86_64
built from commit: a018953688f1b10bddf91bff8747068f5f4746a4
sizeof-long: 8
sizeof-size_t: 8
shell-path: /bin/sh
rust: enabled
feature: fsmonitor--daemon
gettext: enabled
libcurl: 8.22.0
OpenSSL: OpenSSL 3.6.4 25 Aug 2026
zlib-ng: 2.3.3
SHA-1: SHA1_DC
SHA-256: SHA256_BLK
default-ref-format: files
default-hash: sha1
uname: Linux 7.2.11-arch1-1 #1 SMP PREEMPT_DYNAMIC Fri, 16 Oct 2026 00:28:58 +0000 x86_64
compiler info: gnuc: 16.2
libc info: glibc: 2.44
$SHELL (typically, interactive shell): /usr/bin/bash


[Enabled Hooks]
not run from a git repository - no hooks to show

Best, Marius
