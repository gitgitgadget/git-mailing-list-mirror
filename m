Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034931;
	b=zRhq+vDGPqE2rT8ds3jFgST1mDHFik2KXdp930KhF7H0fTPmlHUi2tF02Wj7Xo3bQ0ju
	 BIc/1AwjL5zp+RKtKXlL+ubqZ/8dWwMBD05KYptTbCMNKEvAeOFOWnFcZcmigtbjYxO0x
	 n30fSIcBfj3zrkD7dW2RSAXhkzxjaaOUVReSsuJynvYqzSPiXTJZU9httEFLr9II9ZUhh
	 k3UFCiriWPsOrF7/7lmH3sLqp7CLMhnXQ5gpYP9DukI7w5qUk5DBRNhDCBYsAjwBSF7mO
	 1GXoOl63kMt4UChd4b4LPtLrNwQ0k1pk5ymMsIymB7UswnqSkE+oeeThjTBfHqhxF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034931;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fmlw7OiDZSAWFhrNiq9Noe6RprxzE4EPYdE+wVlNFA0=;
	b=qpKVXVF9iltjgtzRNuKcnqExrGX1bgAnoOGQLoATWQWdlDiBC3c9BSaKCgbjH//rLg5Y
	 GpqGs2T6ffWwfKPHAfDQ3fu6wdtzVAAuklU68d2++tHXLVft+1e3HHZKuicZlnRLV4bBn
	 0DIvgPS0vHbXILSnTcHpAGD9JZZIjzSQcjopjV1MFpErbYVBtFmC4dn0Ghvq+aseIrIOq
	 cLGyoCeIFq47ORNLzgHcSR2pF8L+d9MS65bzWzgTQf3a+ipCwCpntxFy7GgJGCdWP/sD3
	 sD5IT46cxZUVn/nbGPM8aIMrK9CRoAzppBIM32ObpDD+qz2URjjfQm9Tttgg9YDHGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.15
Received: from bsmtp1.bon.at (bsmtp1.bon.at [213.33.87.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E0F606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp1.bon.at (Postfix) with ESMTPSA id 4jvYkk3lrSzRpKg;
	Wed, 23 Dec 2026 15:08:46 +0100 (CET)
Message-ID: <432e43aa-0cdc-4398-8c65-46c78bc403c0@kdbg.org>
Date: Wed, 23 Dec 2026 15:08:46 +0100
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
Subject: Re: [PATCH] gitk: Accept pixel font sizes in config
Content-Language: en-US
To: Star Scattered <star.scattered@gmail.com>
References: <20261222104636.21199-1-star.scattered@gmail.com>
 <8d43b951-78a7-4b74-a1ec-65c7aa1c69ff@kdbg.org>
 <CANG-pENJPgpF7YEhb0xwx0WtYTHeqx6HgFfbRonCv=2D7rjykA@mail.gmail.com>
From: Johannes Sixt <j6t@kdbg.org>
Cc: Git Mailing List <git@vger.kernel.org>
In-Reply-To: <CANG-pENJPgpF7YEhb0xwx0WtYTHeqx6HgFfbRonCv=2D7rjykA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

[Quoted in full and re-added the list; please use "reply to all" when
you reply to messages on this mailing list.]

Am 23.12.26 um 13:26 schrieb Star Scattered:
>> Am 22.12.26 um 11:46 schrieb Tomasz Jamroszczak:
>>> 0ed1dd3 converted negative sizes (which mean pixels, see
>>> https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26) to points in
>>> order to keep incrfont using positive sizes. The integer rounding breaks
>>> bitmap fonts when [tk scaling] is not a round number (e.g. 1.3339 on
>>> macOS: -14 px became 10 pt, rendered at 13.34 px).
>>>
>>> Thus:
>>>
>>> - parsefont: accept negative size,
>>> - incrfont: step negative size away from zero, clamp at -1.
>>>
>>> [tk fontchooser] returns only point sizes, so pixel sizes (needed for
>>> bitmap fonts with non-integer [tk scaling]) can be set up in the
>>> ~/.config/git/gitk config file with [set mainfont {Terminus -14}].
>>
>> I am sorry, but I have a hard time understanding what the problem is.
>> Please describe the user-visible problem at the beginning of the commit
>> message. Without that it isn't really possible to tell whether the
>> chosen implementation solves the problem in the right way.
>>
>> (And despite being the maintainer of Gitk, I have by no means a firm
>> grasp of everything that the program can do. So, please do provide some
>> context that guides beginners-but-not-quite in the direction of where to
>> look and what is going on.)
> 
> What do you think about following title and preamble to the commit,
> and then retaining the rest as is?
> 
> gitk: accept pixel font sizes to fix distorted bitmap fonts
> 
> When a bitmap font is rendered at a non-integer pixel size, aliasing
> makes the glyphs look ugly and uneven.  For example, in the Gohu
> bitmap font the stems of "i" and "j" end up with different widths
> (3px vs 2px):
> 
> 
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
> 
> 
>  ########                #####
>  ########                #####
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ###                   ##
>       ########              ##
>       ########              ##
>                             ##
>                             ##
>                             ##
>                             ##
>                             ##
>                     ########
>                     ########

Sorry, but this isn't a lot better. How does the combination of "bitmap
font" and "non-interger pixel size" enter the picture? The problem
cannot be that a user selected that combination (simply because when
user doesn't like the outcome, they would select something else).

That is the kind of context that is needed to asses the severity of the
issue.

> 
> Best Regards,
> Tomasz Jamroszczak

-- Hannes

