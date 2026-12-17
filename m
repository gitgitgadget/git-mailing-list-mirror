Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494761;
	b=uf2hhbuKEKOvjmu+84kanUy8Ci27wdOSwgRSeNJeyMUdzF5TpZnuy0MxFFIUDvS0A/bw
	 8308S9nBjJ5rG99Q2zrwnK75HGh/DNrUpTaI24Y7LRQvwyIrJX++tZ4dAfSFdsj0FXluc
	 R892SbsDokuqNehXpfz+0mb89qxT5oKLg4ZFR9TMVehY4KNMKqJf+CVIDSXyWiMORj6Qm
	 /dROTSptvnBpm3HXu+P8Pn93tiiYO4X5LMDEK4Ey4VavIjxUv8+UsuxbUJ3RdDwSjgM4z
	 tHjEV9Kz6p8q9vHEWWnq0qqG1qrdpqZL4Fv7l216jAOrYyO1SmdXIRHJTgQa7jFlfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494761;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oRRqtbL3izym67bGwTA9GYhubxzvMQT13QhKg0ZPT7A=;
	b=Kzc8TlEPH31A/OKckheQPzpYAgejm1ueglUwWUc/nQQcZY7MpyEtT/le1AltIxYhgoiM
	 ty66xQIavh9/ipkhHoWqAX4UKchtS2KOyHCDJy1/tXFm7aCeuVNx+PVr4yfBRrkxmln3Q
	 pwMXl4pPvTmJxpg+pW0E+UUCKC6Dh2608HuOeOVA7u88sMzTSQIAgT16ccMNKPS4Qwj8N
	 Sa3rAC/mK+ah6SlpGJsgH4m3fTSzr1S7etIv1eNsiwkNZsfNuTfTcZN9m5bEGIBQQx2p3
	 pSG/eMNXoacJIh7yG3h5ccL+vz5XumReyOfmMqBvRKCSeHgq2sfsjPkM6798HRQR8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daniellockyer.com;
	spf=pass smtp.mailfrom=daniellockyer.com;
	dkim=pass header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=amb8lDGj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="wL7ol6L/";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14178606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14178606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=amb8lDGj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wL7ol6L/
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 820157A00DB
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 03:05:59 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 03:05:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	daniellockyer.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797494756; x=1797581156; bh=oRRqtbL3iz
	ym67bGwTA9GYhubxzvMQT13QhKg0ZPT7A=; b=amb8lDGjl5t8qPu/6BvWeVOJVV
	VzRpZnP6JuYqXJU778vLkSj/JFh2hRAm7+zDwFj5UutrGT/DhPOr+ndix2g40J0S
	ijis0enaDdxHi6+lleyHl6oUqxCk3YdHI7SWbcj5KSfzh5xT+0Z3HxRhAZT/trdA
	0Aj868wJuqUUEHHV9uSf1R29GxOlGd+RVtcbDcocISg7qhvsoZlz562U58CyQe8X
	gDEOBtKOL1JohnD2vH5ZLRb6pNk9nK+SABcmrOQMKqioNAWPmNYaCmi5L9mZBtPy
	Nkx9SuSzyOCRYLtBUalNqrzUJQMZflYasXPtdCVBiwAsONV6sxmIma+l/RIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797494756; x=
	1797581156; bh=oRRqtbL3izym67bGwTA9GYhubxzvMQT13QhKg0ZPT7A=; b=w
	L7ol6L/Mvw/VEDfVwN7B04JGjhXkSrOrR+S9l2aPmbBz68mO3GEGWbrO9gN00EOg
	N+/H49MV2cHVYlZrsNjP0v4nVqVckh8EEm1vCF3mJuf3iR+PboU82r+/s5jzI7lX
	sQqenI3KNcaLoWc7dIO06N9o6GhcoCIWH2MDXg0Xvj2Vi2ZL8C9cG076Ao4a9hJr
	+mB5mX0/Nl4APSJPn2Mjt3z6tkitUbdkt8/AYLygoZJ4Dhnpg9320Y0hCPUfm6R2
	aA+krA7wjJO2JkpPC7YZwlprlPUom9vZX0RD5EsmPDpTWdttLxnAlL8Q3r54IyGi
	Cm7IdfDzmEprRmogmU10g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=daniellockyer.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797494756; d=daniellockyer.com;
	mf=PGhpQGRhbmllbGxvY2t5ZXIuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WnkuIAkyxc66+t7wCrfoRZxbnnwIV1CJbcucvEA2WxUSIYD
	JNJClQLZB+eV0cNk/lIlajQG9RQhxNZ42hdgOElFDwYZjL8n4yNFpistcJHqFD6C
	+CwkP2gytq6oGNwW/xDyJgMBqOQZeqLtyW/slUCV6tYjd8zYzH+owriNuEwh/7M9
	PVsfkY7QZ126SeilSToW16hcfFRrGJofnEPhspiBPKIqMHkHhe1ebFgDApqZOTAK
	4VysT/+54UI1XvsEd/H3+jFCmlV2r7LfcLt2sMGcU0J0syo78ScLn+4m8k7QW3uS
	yHpoiR7veeflSzs4a1Lyeh+s2R27oqNMGcIXZ1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fF8soVK3CfAjfi4Hw13F5Hv4eB74Gieygc3lbghbLQo=:sGdXOcZUTpDMbG1iNM+9ACWRaA12ks3wsu1RtrRIcoE=;
X-ME-Sender: <xms:4pcja5IKGD8OkfFTQyXsaaGsoCyRE6kYR5Rc-uK2P-oWqz4hgdC8yg>
    <xme:4pcja_9_4qwMIn1iKs1uCTeQgFXO6Zd775NdhuPNDEo2IlHzsDwhVKFb_9ejnrJjf
    Gf6WFMnAkABPgANS_OikoVDwQS6z2aivK56H2r6NkQTwaz9PGNd6z0>
X-ME-Proxy-Cause: dmFkZTEtgNimKiUwCpkG6o5OIR+IUsgfaSxjQkaEcFl/+GT3mLBkuQ6Q4jST6FzqV0nmRh
    8O2IyZwM/vY8FNfPgTus1xVQZrqNlaPnoLLcS4ui5sksQlJ4P7ISZP8c1mzvuuQZEdZgr3
    u+yIAf40PLbY1XrI6Gkei/hJx8A94D2/AljiS7EuJTmNS0dzDExOQS5r+xsap7fgTHS262
    dmV3XMztVVU9hk9s+sQ7Bczj6ub9r+4obfOb7gt0OhgG8YBadUS7qEm5sYFIvK7Jr2N5nC
    9eGDEKbgiNb3B59bildhNbuMn+LJgjf12anaEBaUDIBxuhG73afqWubfHpsWCgGLrBkNZG
    LOYyg1XbVxJEJ4f5Lr9W4WgFbEE2uQjLQnI/8BwFptrTvNztNUpqOwmiYsCIxYpYPHHoHz
    KinsPd3vedUgM3wG6tWSt2Y/7LsRQxglnWEgrN6N5aYHQFFjMMIaW9YOUw9Xm4emOfu+MS
    MWISHNTqfnYACHUYLPTsV6ku3WIXmb94UVPgSVoh2MkWxWLJOzsfiYT7yL4hUKc7yr8TFp
    ylnofcTjOPuFWdBWmgW43lPyZCUYBPZ038qP6tP1XPPTfGti4kkKEtsFMkCkyVALOQlLW5
    UNF/nnALdbnaZCU8KLyysDl0azPKxrbgRRqCA9bJNx0UAvBRJ9APri90p0tQ
X-ME-Proxy: <xmx:45cja_Htu26Y9ujuJ161IAn4IdSAWedlQR5Tw5A4bggXWGVUc_bEsQ>
    <xmx:45cja1wLOAMQNQsWCyeQiKT6QlnWKFpxvZ66ugsb_0-kLpgbHS6piQ>
    <xmx:45cjawvMd0hSvtomR_vklE8bHayspW25qHp4Jgp_CaxUCxdd9k9P3g>
    <xmx:45cjay3WYqgwlOojBMLKg0pbTdiuKb7awoQVtlXa8Nb8tBkXq1nonQ>
    <xmx:5Jcja1S9qnM0yjc8fGtbTRNo7qaPLbE6Wx905feGvvfqCV7bFaggwmhp>
Feedback-ID: ifdd14462:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 43419F8009E; Thu, 17 Dec 2026 03:05:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AxxfkU1OElis
Date: Thu, 17 Dec 2026 09:05:12 +0100
From: "Daniel Lockyer" <hi@daniellockyer.com>
To: "Junio C Hamano" <gitster@pobox.com>
Cc: "Patrick Steinhardt" <ps@pks.im>,
 "Daniel Lockyer" <gitgitgadget@gmail.com>, git@vger.kernel.org
Message-Id: <ba60b3a5-2586-4773-b4a1-662edc1aa036@app.fastmail.com>
In-Reply-To: <xmqq33rwtru7.fsf@gitster.g>
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
 <pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>
 <ayE9Jx0rjFfC3Nln@pks.im>
 <ab958f13-7622-4cc4-a0a6-a2647b2d57ea@app.fastmail.com>
 <xmqq33rwtru7.fsf@gitster.g>
Subject: Re: [PATCH v2] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026, at 06:10, Junio C Hamano wrote:
> Thanks, both of you, for writing and reviewing.  Queued.

You're welcome :) My first contribution to git!

Daniel
