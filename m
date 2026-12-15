Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.44.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377934;
	b=DHwd4U3ErnSj0KnND02haOM9EX5yV/rr8uHVi1EIumwASyf+bOpsJj/obN2etAX3N+ua
	 jXn1vJMBTUOx7hWtWkVwwaOE4+iJJ94NeS586QCISIMhyf98aOxwA5/WP4wfO8mslLINy
	 O9CcoV/Z05fd6XjxEehfR8UpqqXixPjqDjXqeqNImYjFeQDKubnZk7kL01NBZHpAmzGO3
	 sCEL3v/GxFRvIwKVhJdaoFK1UafUm7yeeNXTYWc6lWE8JmVYUJlTt9wpClc2UEmeYQF3E
	 U1VDTbgjfirNaQZADrDwAqgJ6bFJSlBKMmyRqPg7JM3GjFVrFanmqTB0LMaF6kIGk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377934;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sfuBtKmEGE7KXuIrpuOe9D7aoxC0mKXrmN5J08vK1XI=;
	b=gSHBF8uelKKLl/3GpZ+Qv6yJjePdGi5ho0wcldFdJ8HUCo6cSvp3DsgbBbFoRxbiDqdQ
	 wt4SYmj2jbJMBH5lDs6x89Q1L0oKC/Vju35XptIoPgtVx0IuhCZ86KMlFakCyvPZV1NWl
	 41C2pLbl9PwvkxNbp5Ht2tMH5ETJcqLUZva/G3o0pgIlInMq+2ulQK/6EtwXNOxV9536h
	 BeVewRnQEcOqVyUfNG4ssCyToFubiD+7fq0lQmd79WKl2qQh+VMRHEjMo503WVspbg767
	 Y27J9vTOhFRfYBA8VowVh4ecxIre6gy2+RVWuc4hJiJ27yx8wy7oqd5rt3LxZBjWwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luehne.de;
	spf=pass smtp.mailfrom=luehne.de;
	dkim=pass header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=NfagdGlr;
	arc=none smtp.remote-ip=188.68.44.187
Received: from mail.luehne.de (luehne.de [188.68.44.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA39606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=luehne.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luehne.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=NfagdGlr
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=luehne.de;
	s=luehne.de; t=1797377924;
	bh=WJUAeTp2GhxAI/Ek7kmfsFomP3d9hBM4KbQrx5tCN6s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NfagdGlrF8eqY5A/LBjtnxSROFMYW9jM4MQ360A2v/tOJt0j9S3PrREunSlfiSRfr
	 qSUvSzYR+yJZrnaNxaJAeHJ/irwJwOMlrjZtlHBD7cxyl3PlW37CRcVlC1g+W68jA6
	 RJLA14hY0txcDV6tA3iAuDKiqQ59vaX5/2+tWPOJyQgItzhdH66bnr35ievSh+y2Kq
	 Zv2JvTOd+3D2s15Ev+Qluh+x9P+b1sS637XQ0VnWXj8B0JLhtTWDFkl93ZC8Z9tHLo
	 i4oQ0djwQeDRkqc3yZVrxeY+95ssxR6f4fPpnJFSKNVmqhwaWjtukDIsURWyqfl1zh
	 q5jR42Q6HifZCLcpptPJmyXYJFq5j+57DOwH5BDToVslel1Tu1f2iPhJY3PK+kJcHj
	 RZuQKpREXxpLIhP3BofOtYIn6a1W4xwfMYSRTJw69DMwiGDIF+jFUyfbL5tTUVPNIz
	 LhoIsX3ts/23v0Hm7QYvQ7j0m2mXqywWVZ8RLgnUSAdjjWKSL6LX5gX9pRozl3mV6H
	 YD49BReMUs6Lcz1fbxTrELW+nYnD/M7Irot2sjR8PzAEf50ahQHuWDy0zCVIl5xrhx
	 Ct3ePuSGskPi6NgPxRC7l9AQSCBM6zeUQWOMFalDdQFen/lWEI8ZFeF2AtC9DkudHJ
	 0Up/ftPFHtkJ1u1xgDhdgXFA=
Received: from [IPV6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24] (unknown [IPv6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24])
	by mail.luehne.de (Postfix) with ESMTPSA id 789601E02E2;
	Wed, 16 Dec 2026 00:38:44 +0100 (CET)
Message-ID: <0cdf2c62-f2fa-4dfb-9547-304fa11ff49a@luehne.de>
Date: Wed, 16 Dec 2026 00:38:43 +0100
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
Subject: Re: [PATCH 1/3] commit-graph: die instead of BUG() on a missing
 parent
Content-Language: en-US-large
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
 Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
 =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>
 <ayEFrQrnNOkaXrqi@pks.im>
From: =?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Autocrypt: addr=patrick@luehne.de; keydata=
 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 pw==
In-Reply-To: <ayEFrQrnNOkaXrqi@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for your detailed feedback, Patrick!

On 2026-12-15, Patrick Steinhardt wrote:
> > +		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
> > +		i=$((i + 1))
>
> I had to check what `sort -c` even does, I don't think we ever used this
> anywhere else in our codebase. Essentially, what we want to do here is
> to verify that X sorts lexicographically before Y, and if not we retry
> and write another pair of commits.
>
> Instead of using sort(1), can't we simply use `test "$X" < "$Y"`?

I first thought of ‘test "$X" \< "$Y"’ as well but decided against it
when I learned that the string comparison operators of test had only
been standardized in POSIX.1-2024 [1]. Considering that Bash and dash
have supported them for a long time, it may be fine to just use ‘test’
here.

As another alternative, I considered ‘expr "x$X" \< "x$Y"’ but didn’t
like the fact that I had to prefix the operands with a letter to avoid
them being parsed as integers (unlikely though that is).

I couldn’t find precedent for comparing object IDs lexicographically in
the codebase, which is why I ultimately settled on ‘sort -c’. I’m happy
to switch to an alternative though; I don’t have a strong preference
here.

> > +	done &&
> > +	git update-ref HEAD $Y &&
> > +	test_commit --no-tag Z &&
> > +	git commit-graph write --reachable --split=no-merge
> > +}
>
> The test setup feels rather fragile to me. Do we have a way to
> explicitly test the property that we're after in the newly written
> commit graph layer?

I’m not entirely sure if you’re referring to how I set up the
preconditions or how I check that the newly written commit graph layer
is correct. Or did the test that follows address the issue already? I’d
appreciate it if you could clarify.

Best wishes,
Patrick




[1] https://pubs.opengroup.org/onlinepubs/9799919799/utilities/test.html#tag_20_121_25
