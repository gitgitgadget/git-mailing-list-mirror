Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798206852;
	b=32x6qOLD/HzUjsuICosXAjjJsjBp0olOyNJsnwrR80763meCIyynGet39g5cCi1HNlNX
	 0C9DW4xGPx975wZkSRFp4e764KUtRfFbkxTZldXKjsvoHZtrhNkKrMZE+nx8NyOhb9Na3
	 C7OqogCCLv4VHYUsA8nq/80DODy/Qm7AhzGTapcGRo4DGMXlQaxovnui7YcVqUxO81dLe
	 KBy10xEJrWZoSgRCDfBtgFtY/WxMbDSI1CIhSk73TS7amVZUS1/gEgbrJthhT1URbhmdq
	 p59AAyBbKCRhsWR5EGDWwJjJA45yDMBqSddM5+XgWPqLBd9QiPHZct3gshnYqPuP8Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206852;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Content-Type:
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
	bh=S3d5tVnyZPQGF6ocin9t8x2tzd/AGAb06pHU+hwdN6M=;
	b=tl2Lb/FUCrkAqKZorsFyQ0UmRyRdDAK4ZyWp7YS9KIBwvoX8nsVBDyo16sLxZ0lI8qJe
	 q66PkU3lt1s1WN3y1v3pIsA39xFZ12AKHnUPr9ZxtEJF1HdWaddA1JSff582NufbVTT8P
	 CbMQBHMI/4FUvQyiPUxQswTOnmCPktOFJWOQ05LpsyLkOvfviGxy8CzskRtgpJ+bElknH
	 UtJKMn3PE4TdGYVwcRNovt6hKRPrTdxeoaechFkOeBz51HF0oqHKvxkdlvTwvJA2Z5Wis
	 XFKWcfhtUIJDSVe5SQsrY5xUj9cwFpajH3mfo5Rt/BPlcthxizqv5iBVKZiqkCMl6oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sqqttPK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.10
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012010.outbound.protection.outlook.com [52.103.32.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB6A606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sqqttPK9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmI35UEAK6gFquRBwNqmTkl80j1ZLhBSsvjl5bjNFZjxVljnD1y/ZcJd9LEmwPgRCrkzV0aT6JVH6PYeAJn/3UZGF6OmRXU5vklpFncI/oNxT0pmR26Q7OOgu+rctIqATGwRzxvzU6wVANVPpLLXGZe1xpsdg3IVVRifZm1n1/qqcK4VHIAEhz/dAajpBLWN3iUQUZ6TQkrCKFtvcdnIbiAq1u0BQlMCtbwQa8KiWqok6ykpSn/oLXz8UHVjMpDwAN7OmZNFV1GuimInmnh3uLDkgrnwTOlfVRx5z1XvPVcDJUcJsDWmWABv8m/JitjUSd3yDDvWwuBQRVw5AO1jyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3d5tVnyZPQGF6ocin9t8x2tzd/AGAb06pHU+hwdN6M=;
 b=YqXsNFQfvZr5u9BSOCReNikN+jLvct9BRO9sjkLGo+LzK7dNuaa+L+TiXCjsepgF+ifSf8UPx1itORrWQVQmRctvl8EyTf9ev+C3T18tO3Xf19AjZrAVKTpsMAsv6Yzo2C0hHWf2aH75GEGAhmNcyewq1EnKrlXKgUouQ1SY8aWPUHy4OObm4oBZ59OfNRUiaNeQew/wsqKQZ7r6NAfptGS4CN0FQjj6RInwLb/9uz4kM+YSqxk5RWEiuZRej7sooGqbLzhMOo///TvfLfy36U3V1P2iCVUcNMR8imIUkrZmdY19UYzQgrLHc3CsbtOPHNeW1Wk4NcxUW2LjKJzxcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3d5tVnyZPQGF6ocin9t8x2tzd/AGAb06pHU+hwdN6M=;
 b=sqqttPK9osy/VQtMXN1InjaNIh8vE7VpiS94zPmSAb7pUaBDJbCb22q05sAOwkOp0bvYeGzfzQAvN8ifDUL43dv/jWFN0Kn+iWVBxqGLrqYkCmimPZhdCCq/rYwi8tWFSfk7uU87wZ6UtA4cUZMwPwWv6g5wa35AuhG9uVB5J6OyBSKiLVXOIP8u38hNiE9oG9sVzGAt3LbDsgyz6rG9+cfV2mWCjIVghgpL5qLeAPkzJVZvPk81ieCyy3JpdSkIPOHzoCcefpnMtDcn+s0cVpW0afM+i56sE+udJtMwJllOOS5Rwr+WY0qIaTXLUKEUQZsl0xVqSu/seLyC05Fpfw==
Received: from AS1P192MB1495.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:4a7::19)
 by PRAP192MB1556.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 25 Dec 2026
 13:54:09 +0000
Received: from AS1P192MB1495.EURP192.PROD.OUTLOOK.COM
 ([fe80::917b:a5d1:5b49:a379]) by AS1P192MB1495.EURP192.PROD.OUTLOOK.COM
 ([fe80::917b:a5d1:5b49:a379%4]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 13:54:09 +0000
Message-ID:
 <AS1P192MB1495D17C5F0D09AE6DEF53E0EC25A@AS1P192MB1495.EURP192.PROD.OUTLOOK.COM>
Date: Fri, 25 Dec 2026 14:54:08 +0100
User-Agent: Mozilla Thunderbird
From: Nikolay Eremeev <nikolay.eremeev@outlook.com>
To: git@vger.kernel.org
Subject: git grep with several patterns rescans the file for every match
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FRYP281CA0014.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::24)
 To AS1P192MB1495.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:4a7::19)
X-Microsoft-Original-Message-ID:
 <f58763a6-b4d0-41ed-8b4c-5226b2c495b1@outlook.com>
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
X-MS-TrafficTypeDiagnostic: AS1P192MB1495:EE_|PRAP192MB1556:EE_
X-MS-PublicTrafficType: Email
client-request-id: 185b9bc8-9199-4dc4-bc79-f85f88079560
request-id: 664d8481-eefb-4c44-5389-08df628e8c79
X-MS-Office365-Filtering-Correlation-Id: 664d8481-eefb-4c44-5389-08df628e8c79
X-MS-Exchange-SLBlob-MailProps:
	znQPCv1HvwUXBahuwteIkQeW30lJPuxO7jv4b1cnf1cMAcMwRB2xXaO0f3r8N/4SVO8+lQWx/uh8eG8oY1Lf1DWyPG/LHpghEe42TJ2KTIuZNjuVTFK6clsw8txpT99dBGwZ4qrjINQptwFpbit0fZATk8qt8rIBEZeOj9Y35o9CfbM2OXirCG8JXu6jHnzRqwrLOfa2twI6bk9HmlUFXs9UrVHfWNr3AoKdpwaV+c+9fpy8eNZiMnHdQycS3GSxluCD9ROdwgWBdHyIirVsQfKFiWzD+oYjbWw5wsG8HevmgEVSWk0rOFPTGN1zvNMq6vVHT/lV0WIpLkAx4cSOeDv0W0VbHGx04nmgBAo6nbiKuJl8DAvjf3A+zx/PQEoR6AoGWMnrB04Y7DJBuFJriI8sLMXDHM2Q0ibCnPVujq51br7Wvl2O8Mbp4eFK7yp1jeTHaAjJ6vnuz/dQ62Y9iqEKtBZgfzGPDTM0jMIi20QGyGB4/nzDU4f+hZ5qDuwJjrHyxMpSdGaBJemcECn9Zvh/6Fv+Rr+8Wm8/pWuVU+JQs7orWySH4TDno5ZWnqm87VpbK2A3m08QggoCA/CrOvbcPQ2VPG+Xddb+R48eVZf5bYz1JDjSRZ2//g/Yv2na0J36mD4J4cidU7ZVKmqjAIsyIz4sx7p6bWxNaWhtTNEmJ5b24wT4etNf79vK78KLK9rB8KXypF1T/XrQ8jgNgLsnIaaWAbp3eleHTYUv3Zkgf3z0Ml8GFbj4RhMz3BIuLx6zFYRMUfI=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|37011999003|5072599009|25010399006|15080799012|261223233016899003|6090799003|24021099003|4140399003|39105399006|20031999006|8060799015|19110799012|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NnRxeDRnYk92QnkyUWVUWCs1SVVWSDVVbjRvZm9ucFlVcnl4dkxPdHVQbUQw?=
 =?utf-8?B?K1d1Tk1RSmdKQzk3Mmg0Qkh0cEcwOFprNzRjcUtVRE1yUHhBcm84b1ZTd0gv?=
 =?utf-8?B?VmQ4dzRrdS93cWl4UUpSVHE4N0M4aEE2cTQrNHAyQTB3SVJldmJKNnIrTzRq?=
 =?utf-8?B?d0lGUTVOeHg2OVRqOE1pZ1VKTm5KWk5tQVVPUUkzSUVGUUs0TVplTzR1bXFK?=
 =?utf-8?B?UnFIQ2VNWnZWT0pNV1A4bnpDOHdIM1dXUzgzMXE2UTVhMTg0TEV5VjU2Y2Jp?=
 =?utf-8?B?NGVUc3lSK2ZjTVdsOVg0MjRyVVhZc3M1WnlVWklTVHJzUVc2TnJuVW1Zbkww?=
 =?utf-8?B?MlhVQ0cwUGpLcnEzeXlxYlFyT01NNndaYSs4ODUzeVNUUjNVVmd5RmlzZ3Fr?=
 =?utf-8?B?Z1hhTXA1c052d3RsQVA3dzFoWmJldlhBc1RFWHpwYUdPVVNUOGlSa09nM3dB?=
 =?utf-8?B?My9SQjhUbys0aUxOTURzSElKKzdaSzY4ck9scjVjZmMxQzNuYkNMaDBQTWk5?=
 =?utf-8?B?WDhXNVlob1JSYytuaXNheElHMVBoWTdjQTA4R3pwYi9ZL3N1UnNoTnRWdG5U?=
 =?utf-8?B?VlZFZjg2SUN6WFQwTFJYMzYwcVdtUkdmUTEybktvV1NyWVZzdHM4U00xU2M1?=
 =?utf-8?B?WkV5Sm9wMHp4UXpkM2RIQWVQQUVYZTd2c25yU1V2KzM4QXNHcURvRkJkbUVw?=
 =?utf-8?B?VENNVE50L1ozbHFJT1U2ZlhQRk14clhLMmFyNXAzWnlHZGRrcWNCbUNVV0Vv?=
 =?utf-8?B?Z1NLVGFLRDBQSkhxUjdHRVFuQkJMR1dBdGNYUXAxNytld0NVaGRXbkQrVC9E?=
 =?utf-8?B?YnE5ZXNxZHdIODRBY1VBNUNpV2IzbjhGazZtd1BsUkdQckc5OUd1Ulp3eG4z?=
 =?utf-8?B?VTBzSjJsbGNDZmtwYTF4dThRN1ltaGkyTnFrL1lESUQ5MmZGeVg5SCt4cllY?=
 =?utf-8?B?bzNmbXZGSDFoeVpmbW11YURJLy96MXUzblhUM2dJKzRtb0VYdVo1Y0F6aXNY?=
 =?utf-8?B?MUEwWGFmWkQ5aGplT0tPQVRhdklUV1hHYWdCaEtRVWdTWHpvdjd2UkpNaUl1?=
 =?utf-8?B?LzlsdCtqanRyM2tOOHVRR3kwVXkyQ2dEdXo4SXNGM0sxRkNYc3RjeE11QlR0?=
 =?utf-8?B?VDREd0JqcWtVY2V2ZkVmTjZJUThRL1FNbWdMZSs3Q3JGRkdYY1lOWFE3Mjhy?=
 =?utf-8?B?a2V0dVloTTRPc2Zvczh6WGtQajRMZ2FJYVZnVGluNCtsTTdBTllpbndXNzdw?=
 =?utf-8?B?WmFMdWtvb2NiVFJsMVY4ZVlGMG9tVFk0YXo1QWZEUE1UcnQ1WktQV3gyMWVQ?=
 =?utf-8?B?MW1LeTJOWklRbVVENmZHQThETGo3MGVMc3huSGlhYldVb2h2QnZWY1h0aVJY?=
 =?utf-8?B?OHJ1T0gveGN1ZVE9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bUlUMzJWVkJOcmM2TlZUSXJrZ09UeUgyaC9xVkdoS01iVy9TMXg3TTlPZzFl?=
 =?utf-8?B?cjZBOCtUeWtvcllyT1oyaTNHcGpGdER4N1JkUzRWWjh5RWR1bENaUjdSTXVn?=
 =?utf-8?B?ZXR0am1DUFZDcElBbHR4dWJBRklHUVBzNTF5LzJKTkJad1pvVGsvZmxxeDFC?=
 =?utf-8?B?eVkwaHdNN0x5THo5eVBBajRhVEcrZlJVSmVjbUdEQ1J2TDJaYk1KbmN0Nzg4?=
 =?utf-8?B?QU5BTTZNS2hVL2dnWTIzVXIveFh0bENhTkJmTHN0Y2I4VGI2RHhWUmdXbHVJ?=
 =?utf-8?B?Znd0eVJwZDRWTzl1cCthRDVtRFFrTkx2Y1VnYmlEbFBMTlAvZkNyazNIN1dF?=
 =?utf-8?B?OVlRbmNtWUhndXMyQWFPSEdrUVdwSSs3YzZsSmRDK0NQWkVOdFpWZlBRazhz?=
 =?utf-8?B?NENwV3FFYVZGUTBHYnlSTDhKZHQ0bktTLy9PczBsUTg1NWIxUjNHWkwrdVR6?=
 =?utf-8?B?NWUrMExZYmp5d3NvbHV0Q2lrUzB2a0hFVndDcllwNVhObVdKWmZ5clNibVVV?=
 =?utf-8?B?REJuT0tGOXQ5OE5rbGNtNGNrODJIeU9lSzlza1loY1Jwanl3STN1SkFuL3Ni?=
 =?utf-8?B?K1VUbGZoWUd6ekpQN08rQXpnenJ4dHBVYnY4Rjhmcms3NUhlektKcXVDZHVp?=
 =?utf-8?B?Smc3TFhDZGJscnlwengzODVIdVREbUlDK251bzEzZnJVVUc4Nzh2dExadFFl?=
 =?utf-8?B?S1hlQWNpOXhTb1duSUZWWEZBdGNHQnVlWGhVZ2lBdlhabHlkOUE2L3pJZ2lX?=
 =?utf-8?B?WmRGayt2Qjh1eGxNYWdOMm4zT2lva1hZRGthZDFMM0ZXVThTRitsU1ZrMVgw?=
 =?utf-8?B?WmYxcGsrMWhHcGE3aUZrZDFmOXlMcytRaGFmdlA0OUdSS1FJbHF6VzFSN2Vv?=
 =?utf-8?B?SS81R1QzemdWWkxGUXZnV2hQNk9TS3B1V1ZLTjRBbXM4bldUYlhVUGw5Q2V5?=
 =?utf-8?B?NU9OanIwV2lxYit0b251Q0phZTF0L3BnQ2kzT1RiZU1rMm1pZHJRNGlnN0dY?=
 =?utf-8?B?dWJxTSsxYkpGaWlmK3dMMjBNNUdubDVKenk2NnQ3T0RkeTdiZEFTMjlZb0Zo?=
 =?utf-8?B?REdNWE5HWFZ6S2IxNlF0bkZVTCsrbE1xbXZZajVkVEovUTRQVDU1MTM1ZE5z?=
 =?utf-8?B?Z0QxeHd6NzFBZmRVTW5xWWlWSFJMa0tLWXlTOGdJaFA5dGFqbFBESVJvYTcx?=
 =?utf-8?B?blExcHAyT3ZNQlpwK2ZBcDBFaDVMWnA3djFIR0ltWEZHeU84bU96ZGw0RTUz?=
 =?utf-8?B?VWk1MzZFMW96T0haQkYwckJwbGU3TkJzRTdKV0FuaU5YNVRqeHhhYUhESHFn?=
 =?utf-8?B?bXFQVitObTZkSHdjTmVQcmNoY2ZLY3NUMVVZeCtEQXJTZDl2azhkdGJmRzJK?=
 =?utf-8?B?N2tzNTFkd3FadXcwSmo3ejU2UUxjcFdwOUVEOFRHblg2Q3g4OHBjcHZNRjZ2?=
 =?utf-8?B?WEgvdE4vOXVOa2llRGRsWmFCNGFhaEJTQ0VYRGdTNVV6ZVI3S2VOM2c5WktD?=
 =?utf-8?B?bXVFMS9vdVpzRGNnc29PanF5OWhkcGV2by8wU1Y5N0NmQTk5RnFLZ202cHJn?=
 =?utf-8?B?aHNLNWtwQ2dRdFZMN0JKaFlhNVA2UlpZYndEeE5LdGRzR3A3RjdyWVgwdFNo?=
 =?utf-8?B?VW1FQ3BxRWVtWEcxRjdhMjlQOXVYK2hRRFdrdE5ZOHFkaEFXT1ExSnNqMHhn?=
 =?utf-8?B?Sk1ScUJMTzdvUDE1RWFMb1daR05GbG5xZ01JZzcwaG1ZK0R4a2FNaXVVTmMw?=
 =?utf-8?B?SXp6Wm9ueXNkTHZJUjByY3hvb3hzYTg3ck1OekFnRGtxTWs0Ujl2UnUxS0NB?=
 =?utf-8?B?elh4d1BaaGwwaGd4anlHZExMWmROaEV6cVBhSmlVVmxRMzM5bTZITzNjbDVM?=
 =?utf-8?B?R3ZLbkJkYnJ4dkh5SXE3aFF2YXFZQlllclNaQnVtc2piNnc9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 664d8481-eefb-4c44-5389-08df628e8c79
X-MS-Exchange-CrossTenant-AuthSource: AS1P192MB1495.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 13:54:09.3644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAP192MB1556

With two or more patterns, git grep gets slow when one pattern matches
many lines and another matches none or only a few: the time grows with
the number of matching lines times the size of the file. I expected
about the time of one search per pattern.

In git.git at b8df996, user time with git 2.98.0 on macOS:

   git grep -E -e 'str[a-z]+' -- '*.c'                     0.12 s
   git grep -E -e 'str[a-z]+' -e 'needle[0-9]' -- '*.c'   13.1  s

With -F and one large file:

   awk 'BEGIN { for (i = 0; i < 85000; i++) printf \
     "{\"id\": %d, \"source\": \"sensor-%d\"}\n", i, i % 97 }' >d.json
   time git grep --no-index -F -e source -- d.json >/dev/null
   time git grep --no-index -F -e source -e needle -- d.json >/dev/null

User time in seconds for that file and for shorter ones made the same
way:

   matching lines            21250   42500   85000
   one pattern                0.01    0.01    0.01
   two patterns, 2nd absent   0.18    0.70    2.85

   (git 2.98.0 with PCRE2 on macOS; 2.47.3 and b8df996 of 2026-12-24 on
   Linux show the same growth)

The cause is in look_ahead() in grep.c. It is called again after every
matching line, and each call searches for every pattern from there to
that pattern's next match. A pattern with no match ahead costs a scan
of the whole rest of the file each time. If the second pattern also
matches on every line (-e source -e id), 85000 lines take 0.01 s.

Remembering each pattern's next match (or that there is none) between
calls, and searching again only once the current line has passed it,
should make this linear.

Workaround: one pattern with alternation, -E 'str[a-z]+|needle[0-9]'
takes 0.2 s.
