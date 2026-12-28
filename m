Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473679;
	b=YeKwoVBj4yuVeJo03MENj/kLH8hrBALmQ6RKOU2+nArrSXn08ZJ5Wxj03I5Dn8/USvKs
	 PblzhW4egetXNmEBPSc9wXw58/mSz2alnIJq2KHGOHonUKI41QDpIgxoRgiHEzqEeL//4
	 w1h1l5ovPujoMXbrWFOcaod2xiBfhDu1tQOTm+9lE9kP++TW0jFi4HPt2ddm9Ll8F95ol
	 mkrkYyvGyGN2WTtqe7z9t9R5XxOf/BGCLjjXzsN4tN2xxrwTBSiy2aL9Ae7xB8e0nnbiC
	 zAJHMTLvC4t9hM99QgK0DQiN2GTBQdzAl7DBtZFwJiHOLHBUy7vQg81zV4X0i2MJ+mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=xg76nz8mHPUCzYElZwB4IAQVFhKbujUofWVGwW+SZXU=;
	b=qawD0zm/ZsC1xN67NA/s+4sIickb4atQDQhQzVAGC7G1KbzjafYWD+EVZnf3NuDXTj61
	 RG6ZBMEofn1S/XSJnW4jC9LjyWg0BR9xCkd7X2kVGiJaGGs/PQwVGW/snfJv70OIcPuQy
	 Svd6Yk+1rDhlTl6GaRzOH4G6smNf0wDF/U/Y3BnXQnrdMNJFGB0t/GGmk3QsovPMDmdyR
	 SrRbSJDONLiwp0LSZUnRcGpalWA+YSAQqsLuzMYIfhIri1yh83ewlXODPtyQ2LdaJQ8Yl
	 CKajBaqeE8sPBPTJev1hnHC4EzzUbDyNvTNulOogw8EERptiB+LGgt+Ly9Bzkwukt9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzRjAfB2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412EB606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 16:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzRjAfB2
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so593409a91.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 08:01:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473678; cv=none;
        d=google.com; s=arc-20260327;
        b=Qo2tbZYoTVmBUy1yVutdpRZf/quLEg/PXjYJZ2DJsJzrwcYBQ5FpLD16VbGgTA4ZcQ
         LR3plPib7s0JzOrYVgA2yVKYnN8K6wAfJWFspV+mm1RM3P2Mx3HuC5xE8+EQj+oEpBIV
         hKEqSOKg3Eb3tpJG91Isdlbks1xWzTvNeGxstBajmR8iQJXsg4cjprOhVDOaoD1p1L+8
         H38RnYrpo9Nsl8b1ZryiZAgzMRPOds7y0qPUw+DPTAEMaxD/mhPc7wGjxjzkldAtf9Iy
         WJbCFTk+L1xmb7Dw7uuXrc2lPAzPbDkUCXI2MHdomOCcc/tIKAWqjFxWBZ6JUTPc924O
         Kiog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xg76nz8mHPUCzYElZwB4IAQVFhKbujUofWVGwW+SZXU=;
        fh=J4ckeEU3rDNUHr3bm0Pakia2PJ5R3R6YnIYdS+YR+rI=;
        b=PgeW+6h1Nlo9vSeIK9bXIU/9LFGZnPxolOI++JnSfVlRHsxo6SGuyHiHfpzaj+XmDE
         TbI+O+jcs7pZaeYfStmhD8UwiPsVZcv1p+x8u/cyAN9iyW7lQinkbVTY+gho4mPxfwlm
         c94QuSRzdAKU34M2nm6pMoIGKn5OzQndAqS9fs9Qhj61b6XHZDmIhHObHVySdJtU0Q4h
         PWcND9BLoFQ2Tbtc4t8g23VIbbXKBoNfba08xaXFBe7DUzO8WN7Cqc+D5M7QPXBlXALJ
         apIR58RVQFWg9MfFGWXkB6qvbflt7Z0FYlaNUzCcK+FYLNHb6z/rFXbvnGJCQW9xNJ4e
         c02Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473678; x=1799078478; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xg76nz8mHPUCzYElZwB4IAQVFhKbujUofWVGwW+SZXU=;
        b=ZzRjAfB23CTne8IBT3DYaANdqmmLM7hXxS2niFoDgyWzlEJI7UxhvFbPmR6+64yXfM
         unzVoZpSHBuESfttJRj+FJHJCi3cACBZNvfBicYnPit8vxkhTegSvp4X2jTCVCkzL/4J
         f8mlDAlIxWpzI42bbA1FrpwBoR5kFoq6gw/sFjPaJzfk55xlBd5mOI9AAVZDIfGCc+O1
         usziot/vF7JRw20XKBCGvk+jCNEb4I5TmcmUQIbadTaOKTRFawFokv7GYF9XvSZDEl7Y
         0FbA1EWlLaldp3rgAwiQ2LINOR/u5nQkefj3EthaJJeSMHRtAk7d/tSw1wjQHxswbP9b
         fhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473678; x=1799078478;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xg76nz8mHPUCzYElZwB4IAQVFhKbujUofWVGwW+SZXU=;
        b=l4MdsXipXHYZPs458F+kGgW/9Fz95Dxdn8oO1xrHEdr2/HRuycvntO0i3uddQIGXM1
         kRdnM5eKXiXkTXaOEZ7m9tYNrx7lc2kYqDcTHmC8ZdHnA4nmOqqNVwZNpOaPI9SRfSNM
         u5fQNdOn99VdTAltqAg3+4gHrbIgTWP2VpWuoY1OEdWbKha4H9l+n5VdF9N+/diJ//C0
         k5UGOTPv2RMjhoWYiTdLmCo4l+7JNrruKh22NCaCUr2GKbBcYq7NgmFtJj6HxvAubZTy
         CZ6BXBz9NjDXkZ+2NceGbjemr+z5bRZAWeN7wqBCG4aQokEvb2k52918PQNifT6md4wA
         p+fA==
X-Gm-Message-State: AB4q+uEsUvbVOmYoYR+Z2KTwDzI6VgrHzJSak4ucWrzoSCDLTs73AXzG
	d0bjoYXXd4wmwKSiXiocZtl/H08yDzGqyIAXvFX4dJmfoJz8Lnu8x2iiGr1zBP9tsaUiIUsmm9A
	c0RW+HnQmAfY/zNYYwhJv4BNgUBD6J3rIw+f9VKVK+Q==
X-Gm-Gg: AZFdTZdAzzO6i6mPoRH4x40b8eW/xbtr1YQdXTY/IAfGH39sBRrEPpb1U+ZvDI7JEtS
	xz8XBAekP3gVcdCM8tmw3MUkOh1O5oU/MHqIQg+LD/cTsUsjUoIWVB6yQjLaqPNelIS9AdRPTzo
	7vIBG1RfACpEoROuZ3QaIDfxl/NAHf8pzNsUGu9Jz2+Zz3uzskPTZqVooabPcL9blIStFTJtXct
	MmH6LZs57GXnL1OFy/0IEWNle//upaJ+j05Q9vr1Z2H2Je2kYtuSla+eQUkg4j5wBFrnYKI5NCe
	0kO660T38hohM1+c7m1UTmVnW2ggf43/amIWVXP+yb9wH3rPefKRzBob3wbEwhChKNLUECL+DOb
	s8xJ6VBpbLkUimvro6EgLzyN5aP7vZ+7lLSWyQvOwalgO8B66rq+wm2Y=
X-Received: by 2002:a17:90b:384c:b0:3bb:c4b9:3ae9 with SMTP id
 98e67ed59e1d1-3bbc4b94901mr16013074a91.26.1798473678311; Mon, 28 Dec 2026
 08:01:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 10:01:17 -0600
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: hx axd <hxaxdcs@gmail.com>
Date: Mon, 28 Dec 2026 10:01:17 -0600
X-Gm-Features: Aa3M54rk1qxqU9lLHk-kQ8-KT65TVPEIy7-dli0Ehsiu9q81oIhRF13xVik9l3E
Message-ID: <CAMHfz2WDSKURRdPMxgjtUX+Zpie8aNrTryzihpUTOoPg3Np43g@mail.gmail.com>
Subject: Re: [BUG] fetch.pruneTags makes "git pull" from a local upstream
 merge every tag
To: Nick Overdijk <nick@astrant.net>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> With a configured remote the setting is harmless: the same
> layout cloned, topic tracking origin/main, "git -c fetch.pruneTags=true
> pull" fast-forwards to "branch 'main' of <path>" as expected.

I can reproduce this with branch.topic.remote set to a file:// URL
instead of "." on b8df996a24. With just one lightweight tag, even
"git pull --ff-only" exits 0 and fast-forwards topic to the tag.

In my test, main, the tag and the remote HEAD were three different
children of topic. With fetch.pruneTags off, FETCH_HEAD listed only
main. With it on, FETCH_HEAD listed only the tag.

Giving the same URL a name via remote.origin.url and setting
branch.topic.remote to origin was enough to get main back. Even
without remote.origin.fetch, Git fetched the tag and marked it
not-for-merge.

I'd like to work on a fix that keeps the configured merge target
in both cases. Is anyone already working on this?
