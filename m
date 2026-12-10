Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910610;
	b=mjWy+wqb+ma9PE8io2qVIw481vLUv5qcH/95oYtMXKVENPHLqd6IPaj/rhEw4S2lApSB
	 JYDkuMCFVJq5eqnb9YW//yiG077yXMQbM9/sohcqA/yM8U/tO/PUOHZP/G7wckWBbRno8
	 96sDkel//iWCfMiGghwjZTRmlC3xpbidglFpkQJOYwwV/+dWWmSM6mNZcUiVRJcWstEfj
	 XNbIOcXCipPwZwh4Vo0VGjtNGGhFAbvDYJ7HFrsMpKaEVXU4wmGRbTbHmFV2985RZekdd
	 +KTXpQGuvc64IraRR3CVtR0u+VVz/v6Gf1RHjRgTTE1HvYzorSOJKnsLxpUQS/G612Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=p1cqFEpxe8jtBRKZAvc/1ADWVTgGX6AMQYtyH+r+MlM=;
	b=f2qf8Gxmt5nbTALxhyKQBWQIGs3qvq3coKbfuUIWfzEnstkUQpNwX15tNaaIBFX7g2uA
	 uewcOQ55dmd9mEVNPLVqlR5hFz8cx8AtEH9Qh49To1PmbBJbxynEtxpM/SzI9dsTU/YBw
	 KAUaAJ10cCkp6ofX6bzweMY08NV/7TMvo9un0rfeirThQr7l6NK99t1y0d7a7lPA35h1S
	 e27sig/UuW52xNpXJA6QQRNeP2dgsc2BoX+4c8XF0OalUs5xhq9xQxjQlrZEN/uYvXJXq
	 x8Nqh57SC8rJulb1Rr6pQW5kwapa+Q+fQ2p/w6xkeOY6TWcrRy/ucxzTEa2H6JDgoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=b6t8yn9A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d3C1HNtu;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E2B606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=b6t8yn9A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d3C1HNtu
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 213A0EC0B88
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:50:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 08:50:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796910609;
	 x=1796997009; bh=p1cqFEpxe8jtBRKZAvc/1ADWVTgGX6AMQYtyH+r+MlM=; b=
	b6t8yn9ASX3+6pplU3AwXycEJqvyY5MU8z5V684BlOOEIljUKbg/XGE0vJmB/DfH
	Nc2pZBVv61t2A0gXbrrx+l1npGs2a8IENC0xfZf4hnWdBweFXETfYqo7+1UQvRgB
	kHyN0ZgLjdaBgOwpz7Iy9VrdJJ/jnzHojQcjfLy9845ckgbBhJJEoqhwGm+wy/Un
	wIL7ExW3r1TRHh4Y7FDCTRISHZZS8706i/UfyFJpqeAtKByUbPSJKam+jxIzPQT/
	L8TWV4J9AXIuCpD86URGrJDLzAuQhqEG02AwfrnlXra/duRkwSy1dJ8tj9Tihkft
	xjHjMQC4o2zidPl05sS0CQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796910609; x=
	1796997009; bh=p1cqFEpxe8jtBRKZAvc/1ADWVTgGX6AMQYtyH+r+MlM=; b=d
	3C1HNtu7GCslcaYIX2069vEgV7o4JJ7ckoDqPHnFwUH01s4SALzkFsaNGzGweZFl
	btuKqDkHq5/2Nh44Q34SFEkB3Gbu1ZLJyXee0Jl0i6nh43ow0HS9WvyPgOeY6zCH
	qE8nlEjE/NJmINk/ZuKMoWq4ryDlliwr9KxVuYDlljz/yNRmjIEEIKADjg8VNvep
	HsMUjTKUDQHaexRraMhcx+SiS56twUB4FaufS3Ltcf0d49dCks2RAL7d9UmJeF85
	I+J/apeII2pRnTtZ1wdpkex7OPyZbLwe+D82/xYRhbhHUAYyTbTrEeVFHA/7K6tU
	P+ZQwx87tKrp/mPldqPnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796910609; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OKdttBLQTyNMTuoE40Ucn+UcxNWLb1H2StR1MpHgJIaTYgT
	RECunLMDV8hQo57dKeHiQXO9YoESubUu5ygWWUQdFY3dCXO4R4ddXr48kCU2L+jw
	NYeb5dPFePB0G0twCH+9a1QfF7j0tY/ruDUj5L5PoY0cvePRBDiXpXGb1iuT0X8b
	aipSkDG57Uahmqs0RuutqqXQZu/Dt42Nl9mt5Cyll3w6pRNWNm3cWiP7hEXRr4EP
	/6vTH4zm2083NKB5s5k+Oiiod08LvZV+AB+q/WdpWN4M5Bwb7zlHQ4fqHpQvveJj
	WmfkQh13TlXNbtaDwP6rrMeUtcgUQjc+4+JooUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1cm4mICB7j0fxgtbIzFs40GLVUMCvgIaJoQsxodZliw=:+Clrp5XJonhlefxM5zexg0ItExyZ4UlX+B7JvAjGZjI=;
X-ME-Sender: <xms:EK4aaxShr1FqpxckRzCrBr6PSAr_4aidG4rZSlkPGN5oDAu-L4GFdA>
    <xme:EK4aayOFwRp2XkqyPAp3SJa3CiMn48B9OWLHSJMAldMZR2h3ONH-IhJEOtA7v4X0c
    Pu-n6BFrEg_EPrfKRLbYOkkXcCjFRtnFdWlb3cMbQDLmC7FYzir>
X-ME-Received: <xmr:EK4aa0MqxYy0lPRo7tCXmAkaJr5OL1RvGWVZV0PFFsau1y3y5ZMnhzChHDhoOgU8JfcNaQ>
X-ME-Proxy-Cause: dmFkZTEPihgzTI21a67pGG3gEwlsxUJEGUl9SXccLpOx3lrbulbTUCh69XOwjUTNRn1PdR
    Gw2kjkloXe1yLjzuLDQUPNSD83Bq/sJaj73mKCyhzcG36YtBctMd6Ij54/NNz9YgNFP982
    eN5jX3TyHgjAoTe0udhXV2Ez9/98zqidK95K2ZiFLPtsaTPYUN18T21cb8/v3BKMrkRyD9
    KH7OCvHgkG7JXmGXeWMgLVPTPPlBQR90J98QeU9ozt0ga7famfoWWzFPJUis6vaR1T51aC
    PL8IjSSBjUMY0XQCUl8S7FLhL/EVJoLNrgNdgZAZL2KFxDcEN/yOdS2V3b6J93HugHxgBf
    QXihho/a15c7i4l7RkGAVls5XAp73XzR00MrLEBX1pUFG3UhwSCwRfibWf0AGUj/7+vPav
    1/hXwlMJrpM5iiEVAH1THO2k3vjdkbQj/UnpoYcOIsdJqWx0KsBilb2rZI37Crw+7k9BHQ
    CjQ7UlQL229GtLztHPqKR5YBX6YB+5SNWoovE8Cd6hqXoj2/NCf2gBjlferIvbouteYBFj
    7eeCVdCGISmdcJ0ysWQ7/YrANTd0hz92hgadsEUjMlv1wHhtBRyN/yVVYksfNT6vXfEFsV
    7X+XzYcLQGp+wpfYEqpDxGCINN2OX68INP3A0G2NQJAVz99x8+htwqJdN7vw
X-ME-Proxy: <xmx:EK4aayu0eQxprxKSmAsN4zAie3Xy61ECnGvsQM9eiBFUTS9SCU5gwQ>
    <xmx:EK4aa-XTtXOyyebfAxlxTUH5n8EVEXA_LohTKoS9lvZjeSVV-n17qA>
    <xmx:EK4aa6t3eJgSajcz2nGsAe2FzzSsPZPc72BXhZLjswuI4odkERfXag>
    <xmx:EK4aa6WfRTBhFevaYyhOLSEej5RFEs2wG4yAhiD44JPEJFIDlcBh2w>
    <xmx:Ea4aa5q3Ra7ZlmuLVJmqsWyngi0gqtZZAqVHe_uo-lzTQj3gd6EfPCX4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:50:08 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id aa1090db (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 13:50:05 +0000 (UTC)
Date: Thu, 10 Dec 2026 14:50:00 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v3] blame: free the suspects slab at scoreboard teardown
Message-ID: <axqt-8E15dQjTuXM@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v3.git.1796650931170.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <pull.2330.v3.git.1796650931170.gitgitgadget@gmail.com>

On Mon, Dec 07, 2026 at 01:42:11PM +0000, Onur Gündüz via GitGitGadget wrote:
> From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>
> 
> cleanup_scoreboard() does not free the blame_suspects slab.
> setup_scoreboard() resets it, so calling setup a second time in
> the same process loses the previous allocation.
> 
> Free the slab during cleanup. Release the references held by
> the final blame entries first, because blame_origin_decref()
> needs the slab to unlink origins.

The commit message still isn't great. Compare it to this:

    blame: fix theoretical leak of suspects

    When setting up the blame scoreboard we also initialize a list of
    suspects that we may blame to. In contrast to the state of the
    scoreboard itself, this list of suspects is stored in file-global
    context. And while we initialize suspects in `setup_scoreboard()`,
    we don't release them in `cleanup_scoreboard()`.

    In theory, this asymmetry could cause us to leak memory in case
    `setup_scoreboard()` was ever called multiple times. We don't
    though, and because the suspects are stored in a global variable
    their memory is still reachable upon exit. So this leak is purely
    theoretical at this point in time.

    Fix the memory leak regardless of that by releasing the global list
    of suspects in `cleanup_scoreboard()`. A better fix would of course
    be to move the suspects into the scoreboard, too. But that requires
    a bigger refactoring and is thus left for the future.

It explains the context that we're operating in, explains the split
between global and struct-specific data, points out that the leak is
theoretical and why it cannot ever be triggered, and mentions that the
fix itself is only papering over a bigger design flaw. So it's trying to
provide all the relevant context to the reviewer so that their questions
are ideally answered in the order they'll likely come up.

Patrick
