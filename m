Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426265;
	b=u/VPEF0rUNAKP4M3Bm1d5g4Y/4QOpB287vffve5ig3vDIRupSM7MxJDK0VRKYFgnpI6e
	 PInOKQJYo70X6tTT+bO9zvVsViPU1vbcOdtt/kQHkv8/WL5ztIV78lRGQrGCi6AGzQuAr
	 JNPzr7rIcImC+zkjaCAgd37WSDgVPA6PtlzNKo7ZmQZONkmXNVmyRM09MlvgXQV96NM0A
	 ZbEADtXJQG9Cgn2WY3qbFIYfA40FggSfkRn/qcifzsu1dNizNWej87dNZVimrb4XzP/JM
	 pc3o1gnLTbBvfvMMYokHXgL9/Mh7gpHbksplZrIYiV95oSnRdNPY2bMPcpo5TO5PBZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426265;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=yc7gl4N1DYkGY1+5IorQS32KnzvhctpgjHDal6pO+kA=;
	b=tPfO3JXpgtOgF9HPvexPmdyjhWnM1xJfdQ9Kr+7DeHBzXr1nK1p5yqGNenbQZPOTMpMA
	 DMFhEwz8E+nzcU4q+mz+SM2sSaCJ0TOO4JWE95ihZhKXiKgBdHusGUtRhWgTswvoz/Ly8
	 /XNtTRUT4PXfQmtwodyn+p2lAOMsA3OhGz+HDrPZmYcc0jyuTwFDcngfOnXb91kdPZ1nF
	 aUVpE9DvmIAiNgbasKtm3RFq/oY9EPIGsYD7LcGU+hHodtKKAwc7KoCt1qfgbXRHSkDWx
	 mXSGNHTVR4KfFR5A8uQnLV7MyNuOHoztqy+VybHLyeE3HMKw+zqgXYg1iPlv7mWnG1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=drI9MQ2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011026.outbound.protection.outlook.com [52.103.32.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896F4606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=drI9MQ2Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SpaDYPlEM98EcQDpyKrhXl6I2AzInqIy4WhXDTrnrCD9tsmmtnpYJwtWi0JntpsRw1M3xTKiW7wSEAhaHhtsCvtsM/bMDGcGG3NedTANMOqixOIcLE7WhT19doaFeDeF/4goq04Ojfwx6kFjvlR+lKLBc5k0FVARl3Yrfs72VhKnuU+IivT5cXoqWywmRcAhDRXZJZT1QhOo9gzsT0Zs+KOOTgX0NgdOhl+szDYADgPB9lEwDxWzCEvBWfjkEuNgB6vL9hS09wFg6peOOtfviGLR1FrDTT4Dn9ZiEJf3/iaiSXTRjCtUmKicx31Q8GsrP44Zahw+5Eh816lRlg3QFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yc7gl4N1DYkGY1+5IorQS32KnzvhctpgjHDal6pO+kA=;
 b=zAMdQ1C8P9FCsUmHFg/T+Fn8CEYucWxjoRE5bdJ3HgpQWLnnl3R8IgG9DlYueAC9BgAR9FWRPltZXC/15uq6US8S9E/dlqiaUkXKdylmAMIfF0tnHnXZyXhsI5I04SauyaQ1ieZv+NwcvH5Q5fJQb1Oe8Y5pviVIPMe1MaygG7zt1jX254SxZmVFJc+bcuiZm2tgAdgtBmG2cxmk6D+PE2nCygIwtxlKKdoWtnz5W9VR68tGgZbaJWKl6hjBHrC9V3En0+2glLuS6LsoEahfzcileruahiiwUMD0SrcKqRThxGCB4w20Tegmj5nOuQQQIA1aU+RFj5OhD7g2Qwv26Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yc7gl4N1DYkGY1+5IorQS32KnzvhctpgjHDal6pO+kA=;
 b=drI9MQ2YGUnRppcusAvjDtCYyz6lAteQ/cMm86K6LJvEpNT/xTLorM/g5jHfjSDsWX5JRZAKDPZ/tz9NcD1UFOByzkMcRJbcpo77vBYzNKYdN2UJL5rfHUCv/0tD4XW/7mbzyDOvlMUEySj9Rw5UP53WreSrkGp1k9z/wDLC+ug6xzFnl9kCDPRfIWZt3Gt/b2JGIt4V5JzOk3AlhTVsSTU/UBQ1AnSKcJVOXBt5DlER64rwonxRw28qC12Lr468BgOC0fsaPKooJSAvcKb8Xm2ya4wKGg+wHec/c5SHT9BIyRYsRatO2o1rk91dHcf+sxJIi9r2F7pz6JAjbd/Mzw==
Received: from VI0PR03MB11634.eurprd03.prod.outlook.com
 (2603:10a6:800:326::21) by MI9PR03MB911412.eurprd03.prod.outlook.com with
 HTTP via P2P; Wed, 16 Dec 2026 13:04:19 +0000
Received: from VI0PR03MB11634.eurprd03.prod.outlook.com
 ([fe80::5e26:cb8:bbb:cf7a]) by VI0PR03MB11634.eurprd03.prod.outlook.com
 ([fe80::5e26:cb8:bbb:cf7a%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:04:19 +0000
Message-ID:
 <VI0PR03MB1163473F612695606577F2B94C05E2@VI0PR03MB11634.eurprd03.prod.outlook.com>
Date: Wed, 16 Dec 2026 13:04:17 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH/RFC 0/3] safe.host: limit the hosts Git connects to
To: Junio C Hamano <gitster@pobox.com>,
 Matthew John Cheetham via GitGitGadget <gitgitgadget@gmail.com>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>,
 Johannes Schindelin <johannes.schindelin@gmx.de>
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
 <xmqqzeu8e7ht.fsf@gitster.g>
Content-Language: en-GB
From: Matthew John Cheetham <mjcheetham@outlook.com>
In-Reply-To: <xmqqzeu8e7ht.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO2P123CA0078.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::11) To VI0PR03MB11634.eurprd03.prod.outlook.com
 (2603:10a6:800:326::21)
X-Microsoft-Original-Message-ID:
 <e1e1b4d3-2879-4b7b-941a-c0d2dd2f0268@outlook.com>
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
X-MS-TrafficTypeDiagnostic: VI0PR03MB11634:EE_|MI9PR03MB911412:EE_
X-MS-PublicTrafficType: Email
client-request-id: 77ee1dc4-4cb1-4162-98df-937e7aa2ec7c
request-id: 0b63dd04-cc33-4721-e359-08df5b751879
X-MS-Office365-Filtering-Correlation-Id: 0b63dd04-cc33-4721-e359-08df5b751879
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|6090799003|5072599009|12121999013|51005399006|37011999003|8060799015|15080799012|41001999006|23021999003|24021099003|25010399006|440099028|3412199025|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?VUhiQmE0cWk0NGcvT09PWUx6TzB2S3NpZjI0TjArUnV3WTRxL29JTFNCWmpG?=
 =?utf-8?B?eThIODVhTU42ejlKRG5HV1gzSlVJbldvbmtYZWNsSTVEYlN0d2YwaWpKa28r?=
 =?utf-8?B?S1d1dDhWWWtNVXR2WVFmd3ZTQ2poMkpBSWt3M2FNejdjZEZ1WUdaMEhYWUpL?=
 =?utf-8?B?eE1Ta296L3VGM2RVY29qVk15Q0hIR09EVTFEVGM5ZGI1NXdnR0JXcDMzRXRx?=
 =?utf-8?B?UllJZ0RXRVVyOVhTWlhFY1FUTzJZRW5TZ0ZRRDBpbzRQWkw2eWJ1U2RmSjZW?=
 =?utf-8?B?Uy9SSkhMbnlrN2dQQk1yQkw2RFRnT1dvVTZPYWtFdTJKVGs3dVRIdUNidGRs?=
 =?utf-8?B?eDUrWExSalkybC9YbzhYdFhCa3p4VjNET3hmbTVNVWY4VDZObXp4ZndqZk1y?=
 =?utf-8?B?cDlrZi9VVUc0NWprbytCUDU2RnkycFRLc1ZKUHdxMHBUNkJBdzVSbXN3MDYx?=
 =?utf-8?B?WXVjeXBUZ2RDL3B5TmUyQ3FqMkhkaTF4N1d1ZmMwL0Y3U1VXMUE4YTJudWZW?=
 =?utf-8?B?bXNoQUVUbllxNS9hMzJKL1RZZjZnb1lpejhmdTQ1NkhjWFI5SzU3Ym5hTDJy?=
 =?utf-8?B?SzRRV3JQREJFWlRKSjRmWmdKYUVEZzVnUEQ4dGQ3M25QU2NyaUR3QXVxVVp0?=
 =?utf-8?B?SnFZdkRiWFVNbDZFUWlUTkNRcVRldG8yMzM5eFhFOEs0RCtRaHlJcU1rVmNj?=
 =?utf-8?B?WHZqYWdpakJKMlNabnoyVzJoZTdUZmVJMThEWnRTTDQxeHVCQlJ4QUVLYmdE?=
 =?utf-8?B?eW4xbUZyZnptK2d1L1Y5cTNDZ0c1QlFJZUdvbjJjNTZTK2RadlNTa1c2VWx6?=
 =?utf-8?B?czFmejQvMGVXOVIvMkpUU3VwZjJBeW9TTVVnTGtrS1VYU0FycFFuZjVKNkd1?=
 =?utf-8?B?NEpad1I5ZWxvZEY2NG1EOXRXOGJma0hGeDRhU1BwODJ4eXpMWjZVQUNoRUxu?=
 =?utf-8?B?UkJYVUtIVi9ySUVsVTZMWFZuKzd0cStBMzJ2L2s1aTV2eGZ0bnVRYi9xWk9M?=
 =?utf-8?B?N2VDVHUxcVUrWTFxUXlNS3k1OGF5WTMvZ0VkUzdEVk1RSWRSWEltZ29oSzV0?=
 =?utf-8?B?VTkzY3ppZWhmR0p6U1pkWW9KcXoxYnRQaENybmFIVVpGRE9vQ2U5Y044bmIx?=
 =?utf-8?B?SG9MS1BoNGorenVGNUUxaGg4V3VlQmQzYm5KUUoxRWhpWHNFZHVseVVLYTNr?=
 =?utf-8?B?OThRNDh6YWk5M1BOdjQ3NW1KTDkyQ1hFSWdQbWtQc0liU0VCUkFZZTJ2ZE5i?=
 =?utf-8?B?Q3FXSHVmREZJVk9QcFRZdVNycm5lRVJtMGgvQ3lIL0YvWnIrS250QVlwN0ZP?=
 =?utf-8?B?VUpRQWhiMElGRVhUaHRhcHRkUnlyeG9QSDRYaEdYcWpGMmVINmRuYlREVFBz?=
 =?utf-8?Q?o6TVT+0zkiEIKV5GmtoYXbr+Escz+Fj4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUE0cVVDaUpkaGVKTUFHcHlRaG1QanBmR29HaW4vUDVRWTBKYkU0OXd2OXA4?=
 =?utf-8?B?clFtOEU2WU4wWTBybTN6TnF1NEtxZ0RvTzEzMStmWDZ5MGVlRHFlNVkySWM0?=
 =?utf-8?B?L01lcHZNcjV1VjRCM09mVXBFckVzMGFseGlhVXF1QlBDMTAxNkFVaXZlTzU0?=
 =?utf-8?B?ZEdxOUlWWkNXaHBFWFdhTEpHbFE2NWRGV3UxRnFzd1NEUnk3a2djSkNacDBO?=
 =?utf-8?B?SjFNUmVjSjRzbVpZQ3hYcWFvVjB2QlppNTdscTM4ejF4WFVQd2NuWkNaa0ZN?=
 =?utf-8?B?WVgrTm9FdWhKOGNsYlg1ZXVjendzTGppb0ExUjBUcFA3N3F1T2N1aGJ3enFN?=
 =?utf-8?B?VE52MWxYM1psWG5yZWVFaXVYTUJVZ2N0QzZmK1c0VlF4UUttT0hWZ0doczg1?=
 =?utf-8?B?UWh4bjl1RmdmeUt4S3g5L2pTLzFLUVd2bnVJbXhpTjFGYVRpejNjaVBjUWpo?=
 =?utf-8?B?cVplTFlkWWpwdTB5RW5sM2NlT3RqOHU5SlI4NjJ4Yy9vTmxtN01EN3Zkbjk2?=
 =?utf-8?B?eUFtbHRFekZsZ2hHdzI1cGtkbi92ODdmZ0FZc094b2FoWEl0Vk10T2JFR0JI?=
 =?utf-8?B?WGRDWllQc29zYXNCOUVOUERKcjAvbitJNWwwVTVMZEszUXdnUWswNnptR1JX?=
 =?utf-8?B?QTRaaXVLWXZGZzNzZS9uNUtqNk1La1Y2c2w5UWlpaWIzQlZqVkVEOEVBSTYr?=
 =?utf-8?B?SnpDdDJLaENWVmxvdmt3S0hXV2ZHbUhkR25hOGVlYVZqbFk2aFArY0NtTGc4?=
 =?utf-8?B?dDFUTU9TREIvMk9KbXNaaUVJQ09nMVE2RUJPdVRFTWZqRWVRdU1acExseitS?=
 =?utf-8?B?TDVrWXQ1SGFvaytHTFV6Sko0UWwxdjNWVnpDY25TR3JZQW41OWUrRGlzR2Q0?=
 =?utf-8?B?NlNTZDJVOWpNcEk2MXB6R3FMZnFCUURrWi9BY3BsL0Irc0RvWDFEU0NuUHZY?=
 =?utf-8?B?YkIrM20xZWtjbmh4V2RvelpzaGduSHRBK2taaUNWMEdxWlMrWW5QZjNwRHVX?=
 =?utf-8?B?NG1pUzc5enNJWVo0MkQvN0lHdit3REFLUENaeUNnZzgyRmxSWVhRVlgwaUcx?=
 =?utf-8?B?OFV0a2VCc05kTGZsUS8vbmZzL2NjVUk3SXpJa3FlNXNvckxIUnFMSmVlSy95?=
 =?utf-8?B?bDc4d3pDeXdwUVdwRkFzNTZkbGlHOEM2RkJDVitvNVJ1aC81YThia0Fsd1Ex?=
 =?utf-8?B?cmx5cUFCWkUrNUsyTi9LVUpTbDhaQU1LcEZ2WXVLQlRDZStQaXVxeHh2QWpy?=
 =?utf-8?B?alA0WlA1YmcvKzVoSk5BR3JpdnNXeXZIZ2t2M2lCcmNjeUt2R01KNWlOS0NE?=
 =?utf-8?B?YnRXZ3VMYW1JT1NveHBsdzJIVVBkeXlkeGtLbm5Rck5LdzdsTFpVNFQ0N25l?=
 =?utf-8?B?NHV5aVFwTkMxOHE5NlZUSVRTWWgvWHc1NFJRSlhjZUNJU1BQQWh1M3VHc010?=
 =?utf-8?B?bi9nNmJvODdwRkwwKzM4bzdvR0E5KzQyQWdqSG5TVEZHRXFoa2tMV05xNkRh?=
 =?utf-8?B?YTlXYlAvdVp2cUl2MEJXVVJhWmdxZ3FLNVRyQVVwZkRoUTB1aUI3SGQ5amd1?=
 =?utf-8?B?ek1kY1dlaDdUNEp5OUlSU1BsdG94RHdaWUpNYmt0K2k4KzFJcUZvTDBTUk1H?=
 =?utf-8?B?R05UMmVSaDh2YkhKV1J2OWlQaGtITmkvdkZLall2YktNS1pXZHhKWlgzZ1Ey?=
 =?utf-8?B?dnhqM2JkZ1hHWjVtWWxYaURIRHhZR3gveGVpN3I4TDU3WUlGdk5oQWlObURs?=
 =?utf-8?B?TExJWlFtT1hDa2JiRlJBaTh3bGtrTUcwSko1ZEo1ZHZ6V1lrelc3SCtrM0Fx?=
 =?utf-8?B?ODEvUU1IdlVNZ1MzLzV2a1QrS1J3NWM5MUMwWHYzMTgyb1pMakJ2MUFXaUNV?=
 =?utf-8?Q?4O0TzSvxa4MRM?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b63dd04-cc33-4721-e359-08df5b751879
X-MS-Exchange-CrossTenant-AuthSource: VI0PR03MB11634.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:04:19.6340
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR03MB911412

On 14/12/2026 05:50, Junio C Hamano wrote:

> "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
> writes:
> 
>> Git gives users a fair amount of control over how it talks to remotes
>> (protocol.allow [1]), but none over where. Once a protocol such as HTTPS or
>> SSH is allowed, a remote URL can point Git at any host, whether it was typed
>> by the user, recorded in .gitmodules, rewritten by url.<base>.insteadOf, or
>> reached by following an HTTP redirect or an http-alternates entry.
>>
>> A major motivation is that many attacks on Git clients depend on the victim
>> connecting to a remote the attacker controls, whether to serve a malicious
>> repository or to exploit a bug in how the client handles the server's
>> responses. Usually that is within the user's control; they choose what to
>> clone or fetch, and can inspect a URL before using it. Recursive submodule
>> clones take that choice away, as Git fetches from whatever URLs the
>> superproject's .gitmodules lists, and then from those listed by each
>> submodule in turn, before the user has had any chance to look at them.
> 
> So this is primarily about recursive submodule cloning, in other words,
> the only source of attack vector is .gitmodules?  I just want to
> understand the scope and focus of the hardening being proposed here, as
> the above write-up feels somewhat nebulous.

First off, thanks for taking a look! Recursive clones are the clearest
case where Git uses URLs the user has not individually chosen.

I should have separated two questions:

   1. which repositories may be fetched, and
   2. which hostnames Git's built-in transports may contact.

This RFC series tries to address the latter.

Besides .gitmodules, HTTP redirects and http-alternates can send Git to
a different host after the initial URL has been chosen.

> For example, you mentioned url.<base>.insteadOf in the first paragraph
> but as far as I can tell, there is no way for you to be using an
> arbitrary value that is attacker controlled.  The value of the variable
> can only come from ~/.gitconfig, /etc/git/config, or .git/config, and if
> a third party can write an arbitrary setting to any of these files, you
> are already lost.  It is outside our security boundary.

Fair point. url.*.insteadOf does change the effective URL, but its value
is not supplied by the cloned repo so this isn't really in scope here.
I can drop this from the motivation but still check the resulting URL.

> I actually was hoping that the contents of .gitmodules are used only
> after the user has vetted them.  Perhaps a configuration variable that
> forbids use of '--recurse-submodules' would be the most secure thing to
> have (halfway kidding)?

Haha! :-)

Recursive cloning remains useful, but this series does not make it safe
in general for an untrusted superproject. 'safe.host=github.com' would
not stop a submodule pointing to an attacker's repository on GitHub.
It addresses the narrower case of Git following a URL to a hostname the
user has not allowed, e.g. attacker.example.com

>> This series adds a multi-valued safe.host setting, modelled on
>> safe.directory [5], that lists the hosts Git is allowed to connect to:
>>
>> [safe]
>>      host = github.com
>>      host = gitlab.com
>>      host = https://*.visualstudio.com
>>      host = dev.azure.com
>>      host = http://corp-scm-server:8080
> 
> Well, in the presence of these hosting sites that house a random
> collection of repositories, it must have been fairly clear to you
> immediately after you wrote the above that safe.host is way too coarse.
> If we were to add some URL-based whitelist, it has to be something that
> allows you to specify only a subset of URLs on a host.  I may trust
> https://github.com/gitster/ and https://github.com/dscho/git, but
> trusting https://github.com/dscho/ may already be too broad---I do not
> control what activities other than Git he will engage in.

Right. I agree that trusting github.com does not vet all repositories
hosted there, nor should it. The intent is to prevent Git from silently
using URLs that name hosts outside of the user's allowed set.

As presented, my safe.host idea is not about trusting a repository's
shape or contents, but instead the host/server itself. "I trust that
GitHub maintains a non-malicious server, but they may still host repos
I do not trust."

A broader 'safe.url' option that the user could then use to express the
trust decisions like 'dscho/git = allow; dscho/* = deny' would require
detailed design around path matching etc. Do you see value in the more
simple 'safe.host' idea today or should this be dropped in favour of
something bigger?

> Also, shouldn't this be per project?  That is, I may trust this set of
> URLs to be used to draw submodules from for project A but not the same
> set for project B.  Or is it going too fine-grained?

For a project-specific submodule policy, the decision needs to be
available before the recursive clone and must not come from the
untrusted project itself.

As proposed, a caller can scope safe.host to one recursive clone with
git -c safe.host=github.com clone --recurse-submodules ...
This restricts specific hostnames, not individual repos.

> 
>> Open questions
>> ==============
>>
>>   1. Is this something Git itself should do, given that network-level
>>      controls exist? I think the cases above, recursive submodule clones in
>>      particular, make it worthwhile, but I'd like to hear other views.
> 
> Yeah, unless you forbid recursive submodule cloning, you'd need some
> form of safelist before the user initiates the recursive clone.
> 
>>   2. Naming: safe.host is singular, like safe.directory, because each entry
>>      names one host. Would safe.hosts read better, or something else
>>      entirely, e.g. safe.url, given that entries can include a scheme and
>>      port (though not a path)?
> 
> As I said, host, unless you are trying to control a set of internal
> hosts in corporate environment, is too coarse a unit to control, I would
> think.
> 
> But this is about naming.  On the command line, when listing things that
> are allowed with one-option-per-thing (in the following example, a THING
> is a URL pattern), we might say
> 
>      $ git clone --recurse-submodules \
> 	--allow-submodule-URL=https://github.com/git/\* \
> 	--allow-submodule-URL=https://gitlab.com/git/\* \
> 	https://github.com/git/new-project
> 
> and singular would fit there much nicer than plural, as plurality comes
> from actually having more than one such command line option.  As we tend
> to take the corresponding command line option name into account when
> naming a configuration variable, I would imagine they would be
> 
>      [allow]
> 	submoduleURL = https://github.com/git/*
> 	submoduleURL = https://gitlab.com/git/*
> 
> or perhaps
> 
>      [submodule]
> 	allowURL = https://github.com/git/*
> 	allowURL = https://gitlab.com/git/*
> 	denyURL  = https://github.com/git/git/
> 
> and are represented as singular, multi-valued variables.


I can revise the cover letter/commit messages to make the distinction
clear and up-front that this is not about trusting repository data, but
about establishing a client-server connection allowlist.

Thanks,
Matthew


