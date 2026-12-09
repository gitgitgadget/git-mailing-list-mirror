Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810083;
	b=nz4iKBYBPGB0DtcWCnsLCaiaAGAek3N4i7cgtsoNZomfGv7OYWI4izvmtHkrEN9YTUXP
	 htTkUpUTriwFVQh2PtapNlxZlw3ATZH19jODIIDwW1HxDhmYv/qg/+vXMq520fA9nnwyN
	 0BdBe5Pt8HQwistujBoTgeaqphn4jhmpTp1QXQzcaxKZSfn00Ftlbl/jsG7NcpoSuc/El
	 90/KySattIh//aplrnajqxDv3bB6AGxdid48KyLxb8Mx/jYNqNcFpSBK96cy3xsmN7wgs
	 0wd8lBRF3MjFuizCfumpQfe1KTGg/ExZ/eps8j8GgFbgFw/7AwblQyIiOOCLzfmFHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810083;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=VBT7HDl7zwbh+K5+faYBCGmRuNG3tTp+k/5rf97vW6U=;
	b=YD8S/CyYcPzux9C7yn8UHCxTcMrSfLa54DEMTBjgZeSZ/WkD0HFHoYZ1s+C5jKn1cFLO
	 taXZEwzMGnH2F578n83GTEXdchlrZVIS17yHvkR86uRwok4Io7FeZF8BwsOAJRxq+0FXx
	 NejSVTgEhv6NKVQky8IceMBfExAEuAdNRjp2s0TFzZ4zcq6u7ly7Orx4PzxEgKAE+ne1/
	 jpOvtkjYBJ6ajEn7FBLB+nCesbtPvVNDXKsfrcu6dEGpbEhCDTLmjtbZePVrF/jCtwRvF
	 pDy+c4t78PbTm3w07ZlA4gxEMOzVjsUxZ+4h4+8Ak8eg/FSPJjAGMGrA4/Ld7XenrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=czQLq7dT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QrZhCsAl;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB02606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=czQLq7dT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QrZhCsAl
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 162AF7A02D9
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:54:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 04:54:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796810081; x=1796896481; bh=VBT7HDl7zw
	bh+K5+faYBCGmRuNG3tTp+k/5rf97vW6U=; b=czQLq7dTitKQ3cS+8SGG02LMR3
	KR5bQljq0p47rTb51B4fxkr44maeeoqv+4WYk9amTEsQqfrowthOaSSy5QK7RhZP
	VFQ/stoHLhuSestqRGj/HyhUgpm/aJkVim16I5dFF94p3uUTS2J5mdcepjKpN+Fw
	TY9t4GZOdTwBSv5oY31vrP4cCrAry58YNdhpSwluGOLxOeztjdWEVTQha+loBhKj
	xJtyMEQKOrIssTXW4K2dL1aBqsHQwoAzZMeuBR6M6qFeegulUpfwIF0ScmtCPggc
	2G2mimkkczMZPkyW4sIgvdIVwluNfKV732n779CwsruA79EODJYu8qKTsAOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796810081; x=1796896481; bh=VBT7HDl7zwbh+K5+faYBCGmRuNG3tTp+k/5
	rf97vW6U=; b=QrZhCsAlFPHxQSw9mZTI9XTsjupZrFI2pJyWwjRgow9GichVuYm
	awfYVLPY1rDBMHcJkLzU1i2LALrN+etl6NzQfPUqmbtVn2xMrZXYMtPfDdTYvR9J
	6Ql0vH5NYk7ktICw4RTkOJghnavOmth4IUkPY6/p6O6eh/NCGvrp67JVQ2gtzMl+
	JUux2Sic92ySJp6mZAJNBwlfk9ASPU/J6NaLkSTpEuGSow3MMzC2ypj6R70f0OpJ
	gxR6U0rHdt+2M+kJrNga+BgLacAiJUh25U4Xa6TrI9SQfmFRbRWnNi4Q97ZVa6OT
	QTwuDdVfNaqAKxw2BdLsi+AGQsAGCCsmPCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796810081; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Xo7fgbKSbMJOcXvZK4vKIRKq3J6U4SeUNuQqsfiO0UebaaX
	M5/2EWKI9iHtQ0ZogGHfOstBIR9qu9M7T0oCo0uIrI5ll8KTEOETqaL4AwCC3m6i
	w+fu5jh73mFY+mAWanGpb4TBtVNiqlMsFtqdMf++3BApd+B6+aS6ciTdnOzyxUMz
	d2zvFFNZuyi1ocEiZ9WeeNY6N3NDp4+RL+2n+0ykABnlzW8kfXC0xvYyBno/yEKZ
	iRpbgBoscwlfW2mNerSAv5aytdCimU3/fmV2fIWkQN1QjA/i36V1Avff8oMctL8R
	LmND260Zrlhy/Oqm2uSWDr15JLyUVWBJN8kxCZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:aqWBb3Vi3BoE6lV0S74+LqEbyfL8QjZZasAh0mP55Os=:eYgbUjHCkoEUS/yaOCzX1DD7tejoG591VeyvJ6MoH5o=;
X-ME-Sender: <xms:YSUZa7nJwYhX-SRt-AtV1SyXRlbdJZEBNWfbPQW5T1IQdhsCDxv60Q>
    <xme:YSUZa6qEfHddN7X6XHIPwtrcOgNRzpKbC7o2dtizMblTlgJrOFNXzZshE5AhlOr6e
    5oURnf6FlXGVX5-Nb3hX3eSpedxFPb9YhrDrATMQK2lym-Q_9qvs_8>
X-ME-Received: <xmr:YSUZa9BxPkAIICx83vek0K1jUqxXOtfmtWWOfNYFx1tbvQ1Zk2fFsutMp5U7xWZ9BXHYISUIhTQv8NFrdr0MYJ93jHC1R_JvS3_S>
X-ME-Proxy-Cause: dmFkZTElnPeTReZzX6YXWbH5MRnICM7BLW6B15b0cPDxqH0kXwpmoV3ygvn4Qqj7udSjcF
    rZnTta7UOeKOgOs6vzGfQnQDVIlWLxnDz5eikUKnnDXJcgom84CtQn3U0zsdK/+QJx06A1
    k545lVCG32pbVwF2Up0YmEcQIYWa248BnwXp+/IwpV5vudXozJtaiOliilDIDFMvFXUL2G
    kW2dB8O96+2mvdvzbp3ePJZgGYRauGntb4192nOclj1ULQiM03ai3kf1Cn6PZ8RDtv7xUY
    Xwi6Pjv+J3IbGzN3eJgv+s3VR4PuN/2HUJ+YQFS8L9kKgJgmCbTLEaC59f+4+MgOl9Jcnp
    X/iaRCoE6Ax7ubIVRgUtW20gO3lSex0kHT8t6r7NAC0gWQTEJTsfOd5x+yEyD0Ul+h6E6Z
    U+8uUTzytgJc61lEl0ToU8NLOE2tWThTa4xX6wehPekJQnJpNtD5mp9iWQXDefxTldtmTu
    z/XqsiG+C/0LUK2EOTRNBR/hiIWglzlhZFiSg57vMXLfwcpB0hvI8cP3vQ+quGiyaaY3Mc
    6CDx3URlW5Ead+FS0s/S5QAVMBPj9u3z9lk3B1oUEWY0rS6rHZXcQaupHSHtJ6HZ/Y3T9L
    wkP4T11XoEeASw7A+TY663KHXuDSOW9jFRmq/7ZjF6+WB/o6cFRIQ7OWf66w
X-ME-Proxy: <xmx:YSUZa9GSRfNKbEu1L-rJRuUXqqsnd6UuIb_QnvL5dXFOjbxyPOVaxg>
    <xmx:YSUZa33fvfOmUkZ-Rvv8CjSDmKUCrPhZojw54zwKDPGVHal3Q4BjeA>
    <xmx:YSUZa-NH3fZ9tW5n0uIHLEmQtibtB9zlg87nfr62eClPPE3YbjrhYA>
    <xmx:YSUZa3abqtNCuxaUDCd8vWPvsiUzWrrQWIntvjEwEkFaJfQHs5DW3g>
    <xmx:YSUZa6IGp8JC7a0UcqeqPAXiBBRI0xRHUcvxm1KICATHV-M3uKDrrsRG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:54:41 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>,  Jeff King <peff@peff.net>,
  Christian Couder <christian.couder@gmail.com>,  Phillip Wood
 <phillip.wood123@gmail.com>,  Toon Claes <toon@iotcl.com>,  Shuqi Liang
 <cheskaqiqi@gmail.com>,  Karthik Nayak <karthik.188@gmail.com>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 0/4] use size_t for a few more object and buffer sizes
In-Reply-To: <cover.1796723455.git.gitter.spiros@gmail.com> (Elia Pinto's
	message of "Tue, 8 Dec 2026 10:58:24 +0100")
References: <cover.1793439137.git.gitter.spiros@gmail.com>
	<cover.1796723455.git.gitter.spiros@gmail.com>
Date: Wed, 09 Dec 2026 18:54:40 +0900
Message-ID: <xmqqh5gmsrrz.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> Thanks to Christian Couder, Phillip Wood and Toon Claes for reviewing
> v3.
>
> This round only rewords the commit messages; the code is unchanged.
>
> Changes since v3:
>
>  - 1/4: say that size_t is 64 bits on Windows, and shorten the
>    paragraph about the test.
>  - 2/4: replace the paragraph about what would happen if
>    MAX_XDIFF_SIZE went away with the actual reason for changing
>    diff_words_append() (Christian).
>  - 3/4: the "git add" failure is about "text" files (Christian, Toon).
>  - 4/4: make clear that the counters overflow on the common 64-bit
>    platforms, not only on Windows, and say what "check the size hint"
>    meant.

Thanks for a pleasant read.  Will queue.  Unless I hear objections soon,
let me mark the topic as ready for 'next'.

