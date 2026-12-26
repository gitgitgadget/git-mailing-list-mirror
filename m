Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274823;
	b=GjDlg2sT7ghJfbVNsmv9WqclrZHKEpKQGJeSjviIl65kQUWgBFpXMsQogyDSYw0q72KB
	 +aCgf3V1ojGeGVOBu7QNjm5A1VDRVZitzGyrxS6b7KXVHbJcKe7nhEIf4zhvvHJAsuu9p
	 14ftQi6lZIoYrJZOROB6wbvHalL3eosvygSZSmGw8n9Wd7wMlWXpKuy2PzimaER5IgdqM
	 9mhS74xprCYVik9Yc/CH3bVXAQfIBpZMGATN/sMcBo4M8T2NJIjupiESgniOOqA+qvZ5r
	 7+g+enTrqP+DO07neitAsOLq0WYb9hDxVxuv+r9Wj/zk4Al0V655Ywigs70IdfCzONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274823;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EfSoKF/Z0fv/x00ShIOv+teTzqg+Yck5xMOYZcoK2aE=;
	b=t/tp6OcazyO+/ZuFF8rNsO4t8FLk3FrXUkc8l4X9TMXj7GPfInOoZ0GEM3ey9RgJxVvN
	 4DUQsPfNyOsJ1FgMECw3GQqsJ2B8Im7RvN2JsS7mqt/bqJr9p/RVn2sau2zJP8rQLrX6R
	 A6V1XPkI3M+rZwxwwd9dFURQrlmrBUB/HJVksgppa7+f5xHTgR7l/DtygEE3Vzaf1RYTq
	 5KU6kfdrPuybYsCcceb3+0pEHAloHsomX4XI/ntLYtl8nwFqAIjntl7oTS3LJiDollxqu
	 ZIztJ1DKgAJNTrUdNbucbSQebzlspO/FwgT4qmopjzG6Sl38lSWAQTvhXIYuTm457bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.17
Received: from bsmtp3.bon.at (bsmtp3.bon.at [213.33.87.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05C8606A322
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp3.bon.at (Postfix) with ESMTPSA id 4jxGRx3pMDzRnm7;
	Sat, 26 Dec 2026 09:46:53 +0100 (CET)
Message-ID: <361ebf76-263a-48a7-a734-d329ef4057ff@kdbg.org>
Date: Sat, 26 Dec 2026 09:46:53 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] generate-cmdlist.sh: handle tabs in category_list
To: Divyanshu <divyanshuchandra9027@gmail.com>,
 Ben Knoble <ben.knoble@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com, aaron.fareed@gmail.com,
 gitgitgadget@gmail.com
References: <20261225125630.116648-1-divyanshuchandra9027@gmail.com>
 <4D53744D-49BD-476A-9917-3D3B26C633FB@gmail.com>
 <CAHdrLsGbroLShxkRMketEJe+8aWJPNoA_ih4JmzURaPxyjk=Sg@mail.gmail.com>
Content-Language: en-US
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <CAHdrLsGbroLShxkRMketEJe+8aWJPNoA_ih4JmzURaPxyjk=Sg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 26.12.26 um 07:20 schrieb Divyanshu:
>> Hm. Sometimes those utilities are faster or slower, depending on
>> the system and the case :) I don't find that description compelling
>> for why to use shell, even if it is accurate.
>>
>> OTOH, matching the rest of the script may be a good idea.
> 
> Fair point. I'll drop the claim about avoiding external utility
> invocations in v2 and focus on your point about matching the rest of
> the script.

Not really a fair point, I must say. I seriously doubt that invoking an
external program is faster than string manipulation, no matter how fast
external processes are. However, there *is* one platform where external
processes are orders of magnitudes slower than staying within a single
process (Windows), so arguing for reducing external processes is just as
reasonable as arguing for consistency.

-- Hannes

