Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658125;
	b=jIXN1y6Ozi/tTcQxzvPwvcyml3Ms0jOTusfPnlu+Pvx/pt1awXGQtcLFAf2OfCsSAgC5
	 7TjnGv7fGI46nPUUF8NFgAUAwzIjs57bsUrgicT4b3HnD2VyQ90jFAt79PPSCpFcw2r95
	 D1wnvaakP5xZK+/AqPwo1fr6gPc1ytwWO/+kttO5hyrmE63kSWWkpQpHp/N27jqufFJlr
	 qJWAySfUIlVJRrlvArVvW+09mAT2y7D4vJJD+DdMenQg5jnhEed3xBcCm5jJJ3yKVho/A
	 9RHr/3FNf7c84GOw9TY+lQ7h55lUmkx2rdjB1VNcQ4svJwi6LDh2in3gTWcVTHM7WlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658125;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VA04qu8WlprlTgRHV0bJUeNFm03LPt3zpHxwXj+09zM=;
	b=vLM9kk2dD1O4z2jPx5Ngf6QlS5+wECYIuv3cQcsDbwJVPlsY7HYVC454G9c5w8jsb6VD
	 pQF169+MPRLFLdKIDqTHC/fa/5CgYCv8M7RepJ6KdBAn3o4BWEpdx6+tza8D3n8wyiiqR
	 YSRmx2Sv7CS+g0mmFcTNE2ihHZzlWKlwhvXGwfn2KxH/r6L1FEYZ5lETcuAbyKcD39upi
	 7/LObx1Mf+gQRTK1gvb4isGC6SrIcd6EjxY/MDzGo3EAA+3PVBoEul/lSoEq5lG6wk1Ot
	 VuX2yuESPk/ijd4EG/gztgn913w0UIrqPuEPagw70WCZ66TkR/Z9hP9I0X/rS7IfisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="HA/UoeQ8";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="ZVj/YsJG";
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB61606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=HA/UoeQ8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZVj/YsJG
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E6C6014000C4
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:42:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 07 Dec 2026 10:42:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796658123; x=1796744523; bh=VA04qu8Wlp
	rlTgRHV0bJUeNFm03LPt3zpHxwXj+09zM=; b=HA/UoeQ8pZflgoSLdF07kRRwMW
	x7jldNkA2rC6XbTcPgSljoFdL4qqkwRBk7rBL0DB5BrMGbnNgSB01xW36akm6GM3
	eRxsTrvNx0n/1HixUIPKRQyvwVdcJBNDY9Iq9wZ7cBrGQryGRSG+x0yd00u+Oqac
	KboLDYzSfgXEgGXofnHQCt4OcHAi+VSWx/tM6fVy6bblrRlaMHxT+D1GQCJ/eLmY
	T0hkAyfeADnkrV7sZeZk2kAbccTbA70tNWu+AXKGCNY30QLCTL3wvJtlLkkIxlmb
	kV4d8CsYpR6AF8FgQWTTmG3vvBonudI9vmalJjV5F/0UghuEyCUfd6Ntp1gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796658123; x=1796744523; bh=VA04qu8WlprlTgRHV0bJUeNFm03LPt3zpHx
	wXj+09zM=; b=ZVj/YsJGQpUsfcNmBdpIH0iaK7DMBjEQ5yDW0CiJyZMznz9wr/B
	wBci8WVYQd7SxaXVE84Pn3ceZi7FJf4vjFQZrxchoqDevd53ASkwEkaaLUvNhPSi
	Y4h/GC0DIZlU+NIZ3JlWvk8PDCxBZyyo+6OxFyKhbkB7RQtWyIxeWRO6cIHP7MJr
	5PoCEmkog9KaiB/TqIduXhbzbG8nVk712YX/TFNdpyTPHivr4mf/ECQig2yznh+J
	+PdbSJHGSn/mrzUiLWjDdrV4fPbqhbvznNfObJB5HQbms1YF8fztk2gV2toNKVYs
	VP5mxlduZmN1j7JD2g0ml3qWM6oncHqTpTQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796658123; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OmKo9uFMlHNaVf6+ysJbH8dGIOXg8XPci07PQJ3AP1Zk6SZ
	MEcipJXyw26r0cShG7T+4emfbEztFl7tmVfdd2yg8eg8zH5hIAnVq3ra6qcsD+w+
	C46yc24xdccB1sytGFtfap+g1li+72fXy+tSmg013lSR/7DYx6wk62GjFb7Q0pOV
	cKWfAvJhWvMo9T3HoPOTkBvZ7hm4GQkCA/QYbFRHKwgfRR3NbA0LDq1Fh+cX843t
	Np8p6KIAK/a1FLspYwWztUdJOYbvDWLC+yUaH4oCCQQtNHhLI0N2YfafYvHWi9We
	GM8HblMXtmVvTsNTeUpDacPnoqjQBLrvqB01tNw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UYxFkPJbNH/zEAptqw4CNHJBlkqwuyXVnWslKwip9f0=:0OM9nwwAAoEvpUUx+DtSETf6jgrZNwR6vUNpHrA9SXY=;
X-ME-Sender: <xms:y9MWazByUNZe50vE3DtCTUOvJa_M4xX-w1vDaTCDEs6789smXzEYFQ>
    <xme:y9MWawh_Rs5c9IlYxiRpnazbL0G0M51z3OssIDD55FoG1R3mcF6Vq9QcY4ri2qfIw
    VXJzNDanjjtsiXZHtmxenj7SI_UW8WBQVZCR-KotBEVsv9lcVh->
X-ME-Received: <xmr:y9MWazlUb6OYJIFKpfIPfoRmcQKsNBSaoh6MfweqnElVP2JN8xH1NQ>
X-ME-Proxy-Cause: dmFkZTG4rkvIkaGrxOiVt6naoaOpvbJluWLmIiTiuta48qm62Fx+M46e9gdJbPGBbbFRsg
    Y1REYzew0JpdYJ+PAJdnCoN6e9+nf/XK+pjcDVjMCBItLgZChMz8HsJR8lNtCUQcijwhL2
    iwj7QYPiYaOxMdxYd0iYMApIIkDQBpTQ4C+rnTjLAWKyjuLINs9nBGeTWKSfffhCjNr8yO
    7qHiVEXqdYSc8D4Z6eWAOmx5XpgMZd64Gv3gG+pbOr8IwAVvc7ublrhjUa25E6RzgyjUkg
    jA68fIUAQCaIdMMfTY7Rkzg3hYmuIkTAG/tntjrFImhvCalnq9ryDLyilZPKcwGzRFLne3
    tv+mwXHEDwRKly1axi9U5oGL1G6zT0ZsQ8Dijs5dwSAJ71ewrC5hx3FzHwuGS2ZO+1UzyB
    zewNtmeRul8DArznVmQiTD0vG9egwlUf0s8ws/0vsCVGj2rOygL0B0h3oWLZbGXrJtrsC1
    y/iJtnQJFR6+SflYB4rYAexeeEKcTm/051wjWFUBKDztOHp4rqfQ/bn77EMJX24Z1P8j0g
    aB9p00+d7MlIQXH+2ETxHBTyx9FtPK83AUlPRPDSrFpcVfD2jAlNWxYtSjwjW5UO9F2thz
    8qCxoD8sloPCD/1lUkqCzAHztILYMal9KgpPUkvEA192F7ZjTkGrqyKFtm7A
X-ME-Proxy: <xmx:y9MWa0ogvoedVpIMQZxDTQgksLj-cp4HuNvWZf3moS8vR2zA9tm4gQ>
    <xmx:y9MWa0FxbzoxQ_1H4PvMr8RdOSyGdbQ1MMBoXG0SBW1U9PR0YdvAkQ>
    <xmx:y9MWa4zstRXC-2xU_DxruAvrgRABIBrSj5hj7qVVxvY7hDDwF2RGow>
    <xmx:y9MWaxqT9rE9VpdpeSairzkBJv6HU90Zv92fol58nw-FahThbmCieg>
    <xmx:y9MWa7GbFxlE9-y3UvTvLITd0XhvNn1quJvaMwmGUBOVTPABvL7PeMdH>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 10:42:02 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a0df4e47 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 15:42:00 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:41:56 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axbTxFcoO-fRKmyj@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
 <xmqqmrqh41tg.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xmqqmrqh41tg.fsf@gitster.g>

On Mon, Dec 07, 2026 at 11:12:27PM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > This reads very much AI generated to me. It certainly has that feeling
> > of my soul being sucked out while reading it, where you're sitting there
> > completely empty and you simply cannot comprehend what you're reading.
> > There are words that read like they should make sense, but somehow they
> > just don't. *sigh*
> 
> Indeed sigh.  I am not sure if this particular one is so, but there are
> too many messages that smell like one.  Why is this list so full of them
> these days, I have to wonder?

AI has gotten better, and that has made it easy to contribute seemingly
well-working patches to Git now. And I guess AI has figured out how to
send mails or something like that?

In any case, I feel like the load this generates is highly unsustainable
right now. And I'm not optimistic in this getting better anytime soon,
unless we start to change our stance on such patches.

Patrick
