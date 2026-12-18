Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585431;
	b=c0823yURbRFmkR+IgKG1NwmtLa7pVphPmCQ5DOim0DPh6+aTgTBuyxaTLXB1fajpFFoP
	 8mEuXOY41+Uun22UXCafn7I3jZfjbAyR1GUcSB0cdBa4t2fxK4VH0KKQzp7I9aMeaFyDp
	 vnHLYGdFzYLludfiOCjtcoPyBLrXaluZ/XIe0vd/i6zuXqPs4Ku5qf4eHf0sy2NpX1ATa
	 oCdnfN0+9/I7NvNgMijo+PeU4NEk03He2rGRluA8nBCe2WWZ8mqbwpFoJL6WIxCuncoK2
	 /Pzl/jwll9KrDBJHPWItED6UPzcaYM1Wx4DM2LcYEJtQsfwiRLpjzgWCBxM3J9c4ysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585431;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=2SU2NLhyNs8S+TSINTpNwis/mDrHNKM8IMJJz9j2F4Q=;
	b=uAdKCkbjUDmeHd8/x7630zhkc+fmPjt4aFoPtDhZG5O/2V2T/SSh5R7uHS7Es2BwNC3k
	 y0LnY9bNllI7ZzQeq8vFd4GayyrJ7h9htJlTu9vZIyA136u035NdvkDnrkqa7a+0iqTCK
	 g9Oinr3+gYGtq0ODW0LEOb5Uvjbkjfsp1OXflMayeD8GMFNl4QcZwF/Ag7L9gWk3KX7Ua
	 4zPV5bJaYw7FTN8zNAZKKCeJbvJKhQZrngWlywEp0AYSALsxxdKouzXjL5cURu3DVmPlr
	 IydvZhWw1D6B0pz3TaVoonpKtnF9hAHaohwyCNXfu+aNJoRdXjWWLK1UwDi9HTZRVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=D3UNrXIP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eFisNk9w;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED96606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 09:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=D3UNrXIP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eFisNk9w
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D25E77A005C
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 04:17:09 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 04:17:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797585429; x=1797671829; bh=2SU2NLhyNs
	8S+TSINTpNwis/mDrHNKM8IMJJz9j2F4Q=; b=D3UNrXIPsJOvr/9Yr3WnhBBsO0
	nx4r4ABDA6BWGs42BifjhYAhHfbF0N4LwMho31vVJ2MJ/QRbW3sY6EyDkx1BkcDm
	PUA+C+pWNuEwvQS54FlZ0waVnvja57XMzdqu1v/udUvEURQivBiODOGgRF9zOs4V
	pX+utjQl2MK2mqHXVSxmFgmVcMLkI4tdVOjdFZtPwoQ5cmXEbcR966H3379GZrYE
	ksWQ4Q5yU9FFYc7tW0OVn/T5duD+4HhFmg/7wDncBguuUJtctOn2flpFG6uGAoll
	CDdWzDzH4jL8xOZOi8VUPAYsq4VKPhqUg7Hw84u1sBum610X+3guNoXsB/qQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797585429; x=1797671829; bh=2SU2NLhyNs8S+TSINTpNwis/mDrHNKM8IMJ
	Jz9j2F4Q=; b=eFisNk9wxEPulG0zZgNag2lolxG1/3hidnUQ3gy9osKnZw5C5r0
	OnM43N2D4N/OvjQzTQcE2xYQwL934/bnMfAb6ZeSC7IiyAeLLMqxV3RbhqHZ6C9V
	Ymv01B7s/dD287d7jxsuK45qKfr/ad5ct5rdX6IUgKu++EMOLW6Sxpgg+WsivVMa
	okaJJMPgkeIDqooO4Pd2Z1NZuyngOr18VfZ061WDREz4ugr+RVuLtCCDtFuvMJtm
	J3mXzLwc8RP9wrG/3DPvMaKRhKBqWac7l9FJKAi/WvAIZnYMt5qZvCVZyEh07cR9
	K8lEBqJSHKxzYgioYMCuSITvhm6oeOWT9Lg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797585429; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S39YQJTCN3EFywIVMTC/pB3AHlL7LDZuPtnZBGLISqNnvl1
	UbgnSL1f/sJTgl4YaVLUvgpJRGrtTMMCe/SmcmdVvhXb4BV0SjFCs6bXC8tWyMe9
	5LibVNOUhlGoXtX9S2llxIyENmPSU/jXA3k4DGX9pGjKFQb3W806YlMVsOwajD86
	SQ6r0rIGGYNxwZIjlttlFZRjkPL/D2W6NBT4w4MC32ZBqx1wm9UCeoRDKZNeMivw
	UE0ULgb0GCkXPD94JeIRXeEZyfpC2A8MA1d+Soq16i9tirq/OQoC2jlOtGPGx/6y
	JKu9Vlot5yJy6qbC+fsP7ehtsZ+np095ZwtZr5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:3b4/lsIqGvUnbuIvNla7Gav4S1WinZ55ffwbdYlCKYE=:mLzPMLmUSDS/u9wXVIefthxm0/lc1P1tWfVpPkypWDU=;
X-ME-Sender: <xms:Ffoka6hBdoD4iZwPfg0Ox4db4Pek9KP3MqyTSV5S6S_N7EH_50Nnxg>
    <xme:Ffoka43yVgEIoCHMuYAdEzncpUIcnttSxxXHqY_99ytz58XY8AyL9FQDTNI8DtKYQ
    UA3udgfALvHlVW2Yv8q0lWdyObBGql_jVQkcitaH-ofLnhh3PnQH3ut>
X-ME-Received: <xmr:Ffoka8gpLT0LhgFWvbKcqoif0BB-QFw3g1OmLAKs-csVVeiRiO5TCPeLySpbkzp1dS-4Dad_ynfXuEc5_pZdcSgw9azldKhYAw>
X-ME-Proxy-Cause: dmFkZTFVC/pBCRP2UXl/s4H+Sgd5Lo0AzZbVnMt+s0HlpbsP75zsej/UiX5983pVZB/6QG
    SGETiBOIZUdmpyOAHuOx5VCv7FRDY573GHoCMhsox8vP1+Oj6lLLBQzjmvU5Swf+JCinMK
    lacjAENC/wfRLU4vC4Fjdy6xYC7fgUy63zaTlf61AVJZObOpPM3xZ5qGioYTwHXcFGtqyE
    1WZ/2QUbtxwN4nhrfCDSM5P/rz/AF32Tl8/Dfzb5C/rbp0XPbaZ6vztL04vYgY6Eii+MpT
    mETgfKYowXCDNac4DlpOu7V/MAdHPHDS/QPEvooWtlFCuQOoc1DTIjrylzeux/M4XBBcGO
    aaB1vacw151ksegYLjC/0JLSgUInXgwntU+HqTcTGUJvVIBa22cq8XFOkTbHn6+egeviYg
    X6pVkDD/mSdXf+9xsok90kc6EAAZBjbAYKc1LopfNce9Yvo5ms7kWFeHwgDWdeypwfZ0Uz
    LS9DfUPI2KWYWE4WVOE2pa1pjCANf6ztwOlFlYtN8IZd3qcHMVH56NLQssiT/SzgEOk4z5
    ppiYJ4xs7Q2v0DilNM/qvJ7tK3cY4P4/xJfTIdbq4q/RrKxUxtjck+eU7Lh4zaqLEPScfr
    3G50c49jC4PCSD7VLdPQ3RBshWQisxmZn2j5pHXbIZpsD+dh4vpEA3lMpapw
X-ME-Proxy: <xmx:FfokawfIuuLPQq7UX_7rsWJQvKTTi4A_s0sEKoIODEihTe9HWelXmw>
    <xmx:Ffoka3mInFmGhNm0eUFjXk5j8S9OcO_dxSwhJ4vW3DhgR9sQP6oM5A>
    <xmx:Ffokaxu4-6IJy0Z_CmMq3ob7RZGPSrogt9kze_hBgV3AcNXyXpbFFg>
    <xmx:Ffoka184jFK7aycbseFJeVxBgtkDz9k7BNU8GRn22bp9zqMnADySug>
    <xmx:Ffoka9QoK2DSvPXMbNKkQ6MxJMJuYS8eDEHhmVDesjSwE5XFZl8wfO0d>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 04:17:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Federico Boccaccio <boccaccio.federico@comune.novara.it>
Cc: git@vger.kernel.org,  torvalds@linux-foundation.org
Subject: Re: Git does not record the originating branch of commits: report
 and other design problems
In-Reply-To: <CAMqLmU3ziFyQcTEBQy3X5yCw+_7FdCwahrv46XU6JR1fs+o_VQ@mail.gmail.com>
	(Federico Boccaccio's message of "Fri, 18 Dec 2026 09:38:11 +0100")
References: <CAMqLmU3ziFyQcTEBQy3X5yCw+_7FdCwahrv46XU6JR1fs+o_VQ@mail.gmail.com>
Date: Fri, 18 Dec 2026 18:17:07 +0900
Message-ID: <xmqqa4m3q770.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Federico Boccaccio <boccaccio.federico@comune.novara.it> writes:

> Dear Git developers, dear maintainer,
>
> I tried in vain to develop an extension for VS Code and Visual Studio
> that draws the complete graph of Git branches and commits. In doing so
> I found some design problems that no tool can work around, because the
> data is missing in Git itself. I list them here, afraid that I may
> still have forgotten something, with a reproducible case.
>
> 1. THE ORIGINATING BRANCH IS NOT RECORDED

It is not "not recorded"; there is no such concept as "originating
branch".

I can create a branch foo, make a series on top, and then

    $ git push $your_repository_url foo:main

and the name 'foo' is totally kept private to me.  You or others who
work with your repository have no business knowing it.
