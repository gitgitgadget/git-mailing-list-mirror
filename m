Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.44.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378136;
	b=RlQg8iJrV+wHm9FLD2+uHNJ0KLNPAoNmMsSzhtSZRxWZDoZzExiv0sOH0Qg+FjxeFUBR
	 Lqslrf4V/HlxHjD9m3HYFfDWE81bizPY+cLCTK3kaehrHNsvibpx6LnIVPznyaaPDZb2W
	 m1LRbOAsA9JHqyiut1OapFbZJf1eTdfk8KszKHnC9+34g3K5eD1givcKPSxs446bRaAtH
	 T9SjxQaqnpjPSEOVZwJUQYVxq5/XQiBEoIIf7zat0rGjALXKhGLZFXn9/814TPxn9YPp7
	 6EPehbdWd5wyG1jrjfM4q+Kn/kFaIOK08gJAyH7Sdi/d5FqWGbUexVh+re6eThI5vnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378136;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8GafcQmFWHaszKaHVhMgzw5coaPAS5uitG35RO4wu+A=;
	b=X8o9YiLe4NuemWn1MF7OvSv7D8pP1p3Lg38080/oOmxN6wkyCGInR3SqsS1LdOLJHgjA
	 tnDGzpR2COIjI5N8sLOqEx73CeWx4x9qjLQ/UTAkTehARhQHrPvvaIr4CfjzZlVamTdEd
	 4a3Q9YGywsMY7SN1sMj7l9YKKikKXr/ZUw2Ssx1rX5fsyKJ+dPvvcP+gtV+Pqm8XEfgs4
	 U0n9zA5wtXm8PlQTmLRSGxvMSnA8W/RLd+BpejYrd479pMKghde+OGyUsN8J5EZXqZpk3
	 5/KZRu5YEXMGPrZ2NS19bUfWMqmX/Fn5k7nX7Ah0mhehVfyTUFeZA5za7kB4Zvhvp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luehne.de;
	spf=pass smtp.mailfrom=luehne.de;
	dkim=pass header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=LiTMmMYM;
	arc=none smtp.remote-ip=188.68.44.187
Received: from mail.luehne.de (luehne.de [188.68.44.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48262606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48262606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=luehne.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luehne.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=LiTMmMYM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=luehne.de;
	s=luehne.de; t=1797378134;
	bh=8GafcQmFWHaszKaHVhMgzw5coaPAS5uitG35RO4wu+A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LiTMmMYMV4GrzfMEzu7N48dyVvE11VkWTyOqm53LLJJeXnrqsI/Wq30T8W5WAyiEn
	 Ic9/UoIz/nZt9oLTPcHZqcynxW4T/BBPsINfQVo8jJe7YMA+ChTCHKlviEhUHn+8r8
	 DP0mJSB26cvdqsy7zmwia21d2ihxbWjAlUtLmYnxUsKu0oRZWgo78A5zjEXWh4x23P
	 h4zOtjEI96mqjjrCohNrM4Lhmiqw18wWrPTkHTkP0uBQ907NDQFRw+2haxYwr15nAj
	 qCw4sAJBg/7jiabgwuWtWdJXVdaN218Qtz6KWrURXdGQ2xPPZ0CZI9NGH2+rW6IqTR
	 1rB6L+zkL3SjJ5K6p93toO+qpBm+HWBVLrGv+o9zNT+8/7I9AbbK+jSvGKXzxFmlPJ
	 o9zcIaPNeTvlVCD+x88B1Qa/NHQ+Ug5ElERiKOoI4/eVPakQtOHjgr3/7xmGrrgk+Q
	 r3F0ztZBpeGg3JpHJiLGBmvL2VFLR7XoSHB6x753cpyeFLA+nuIBUpxl3EErQTViix
	 SsbSdBqnWbZfhPakDPYHuPn6UDeB77mr4qSQyL5xBKxChzzGk+FhKgNJ7bsR7BxzvJ
	 ndG1hAbnErzvZfJY56cxoBatxuyghkFQkz2VNLiv4FMRM8GX84CO4C6G/dean/lZOz
	 Cj/VI7J9obSZQKME12jtFsx8=
Received: from [IPV6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24] (unknown [IPv6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24])
	by mail.luehne.de (Postfix) with ESMTPSA id 76A001E02E2;
	Wed, 16 Dec 2026 00:42:14 +0100 (CET)
Message-ID: <ea784d3b-d5aa-4550-b6fe-544e261a8477@luehne.de>
Date: Wed, 16 Dec 2026 00:42:13 +0100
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
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
Content-Language: en-US-large
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
 Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
 =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
 <ayEFwNmbhxNDbbS0@pks.im>
From: =?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Autocrypt: addr=patrick@luehne.de; keydata=
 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 pw==
In-Reply-To: <ayEFwNmbhxNDbbS0@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-15, Patrick Steinhardt wrote:
> > When git commit-graph write --split merges a layer that lists a commit
>
> Nit: using backticks to quote the whole command would make this a tiny
> bit easier to read.

Understood. I will quote whole commands like these from now on.

> You say that it records an incorrect parent, but you don't mention which
> parent that would be. Is that deterministic or do we just record random
> garbage?

It’s deterministic. The commit graph stores parents as positions, and
the children of the dropped parent get the stale position it had in the
old chain. If that position belongs to a layer that is being rewritten,
readers later resolve it to whatever commit the new layer now stores
there or, if the position is beyond the end of the chain, reject it with
“invalid parent position.” I’ll make this clearer in the commit message.

> This pattern is nowadays discouraged. It's easy enough to just partially
> revert a commit, so we tend to introduce tests and the bug fix in the
> same commit. This also saves you from having to re-state the problem
> twice.

Sure, I’m happy to squash the two commits. I had kept them separate to
make it easier to see that the tests fail without the fix and pass with
it, but I don’t feel strongly about it.

> You only just introduced the helper in the preceding commits, so it's a
> bit funny that you have to rewrite/reflow most of its documentation now
> already.

Indeed. I’ll avoid that in the next version.

Best wishes,
Patrick
