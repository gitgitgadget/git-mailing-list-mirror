Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808164;
	b=kBzRWa/ct+yrJP0Jt05fIIQm6RA3NcTx8nZfTe4MN/ZeAG1kab1slJuP9H0W1kFA8hs+
	 pt8l91Zp7HAnAy9DLV0m9Wc9bAh4SIYjg/ZvhJJQocaSd74/w0YhrPCoNmCIZGyyIM30h
	 iAuLgClAcIjj7F+WwrrAhO+F9kSRdwrwkpLreUg0WWyXRBTtNiE3WJk47PwFN5ebSsrgj
	 brQ3Xmm7GpJmfYaSHUbeQLVs6/cZ9Fdt3LfT3nVqIV5BiyILv8Xiywr/zumXULmLsvAyg
	 pm8GUevKJHcJ142V3eynceIe7nlrM978rRsjMI7Sv8Nx1HhZnxXKU5APYESpiACKhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808164;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YFYFrWVHvhbQURYhNsHrsxgrHkSUfQ02EPHV6shKxrM=;
	b=Z5GxTgJexTu2Bk00viyWHqPgnncEh1snT+uFof30z8tP4G9pFHpYQ+5ggHzIe0qwivDb
	 jNzo4P74hO/i4mvI9A/mV4LSyaVxet/2bNBSk52tN1SvhNWMlOZ/odFsDVMRvQBK5HYkf
	 EfNM/fXK0Pxb9J+SC13e4WCIVciui5eMR8uJ8tGaXnarwZO/7liBusDNpKK4KjbkeD+3o
	 tAbyKotsQ1kW6cZoOUoio0KNFAmfPeC1L7WQ8G+w9ETrwVm8oTFnIVTiYTHgxoIB5zDOe
	 hjlmx4wZHTL3HKV2uMG97onQisu1Xr8kclOU3Jv38vQePiDmUaTrlcK5+gAKpmXqw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a55p8Gjh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uWPrV2bL;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3678F606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3678F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a55p8Gjh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uWPrV2bL
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 77EC97A02D5
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:22:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 04:22:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796808163; x=1796894563; bh=YFYFrWVHvh
	bQURYhNsHrsxgrHkSUfQ02EPHV6shKxrM=; b=a55p8Gjh1wH9Mn+Qi1le+Q5SEd
	d1gnkPH3jTq14RHlSwH8emmfH8KYR3oYGpPnDmkNQlJymWnkStlyFTNNpkKrdCJD
	GRi25n3/Q4rgM5IyqENEtsufdULYHp713OM+hSMFSm6/sDCZ7WG68D2J3edfhCL0
	pFcbc/bWBXN8vhXmV7Mq4/uFWqEakq3ZURoIlP4UaBHjEQ0VARrP6ivVmeMa89MK
	/bgKsuuooDoJwJ8WuOwgnZ2a2WzZ3VsfWN64xLntdtFUtZcs//mTYw5dRrzsB+9w
	2dYztbGdJI30ggKrLp0ZKbVHO/SqBpP2GxHG8Fnm+FyIHEIl9jrSFaH+Dn4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796808163; x=1796894563; bh=YFYFrWVHvhbQURYhNsHrsxgrHkSUfQ02EPH
	V6shKxrM=; b=uWPrV2bLhuQVseIYTbpu+ir11StSRV0rfxhR497RlSZyPnFBsNK
	8zujJaFG9EM5r2FT48AHSMAElE/LtKGZJfzYMelYOHmoua1uvkrZwTYp94Sfrhxm
	kgDAxxLJmTz5R8+OEhuOjVF83kKioJfoNnvNKZG0lW0PYb/X+qyL8U89W3qJyb1q
	YinmVl3hbrLO9R692kVJXDa6BiLGYMBI3stELqDF3A0On7e+IYl4PrNqXv3mfL0b
	Anp7LIQp/C2XdE+HoSdmYb9vGkn0EzVIsknK7X3B8Q6SJ6ESpW378Z4aZLfek6W+
	r3v3AigangZq8zwEpPlOoJt8X2MkBI05W+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796808163; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CeKhB2VgACmpJT2a78izXoxoqbhWKUgYIpsQLTiD4MjigZu
	L8HWYaf1Ls8juu5lHyN0ijURSuSfF7UF2fsJTDPRluc4wV0fqiyu0m/fk5LPqHuW
	RUGPZQS1zUp2MGNe8CeLlbuwOOLqDXDHMoj4V92Q1TgL4ZByjMRFZ3PnAj8vIiY4
	LRu/OrTM/rDRCtB3Vqb5vJH67jDESFowcyF+PE/idjXf/u3JDcTZ4RLq77dAlrxP
	OxpPk2MGNJXTWH70U0L5ku4jW//BRfth2pfO5SMAz7K8kMMJ3yODCZOEEQXvCmZa
	UZ/GVZ13tJX2ihCU4h4dZXEfHZU4voIrWiTuI6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p5IGr2PQzhqoRBopiYA8f0D92HbNNK5/8Oo5k6yoY58=:etM8dIGCg8XJMogbfemaAOMhO5QQ7fx1Syy7VA35ChM=;
X-ME-Sender: <xms:4R0Za3UnXm9Q-yR3eV4xXQ2bgFBVdft_MAm_j5cYnkfhJuao2XXFeg>
    <xme:4R0Zax3vM9dEM1HXK_vNOEj87KUBtCW9ImtS5rGlnjx7AUmSDNDMy5EKZmdyWpbBS
    rDyJ9xG6RtsPZOYyWfep2AjU7ajwthq3lYW4oHE9q_mddEePMwNmk4>
X-ME-Received: <xmr:4R0Za1q58MnxD7imb_gog7ExHS_zX3w3ey6YVwFiwBhAtXj2Gorq12b8yAY3BdybipLrHg>
X-ME-Proxy-Cause: dmFkZTEUCotm3I7CfFv+EFji+/YB+Fu+EkLsLV7rDTxOne7yMZL2tvY2ASvpLT5C3ulipe
    dyNtRRlcgl145L8he9z1Cw3bFgp4AMyPIrd94xTymHdi6rd6dsrP+80RLx9Ae+4UEIDwHW
    t/15W+7tZW/pvMPiQ/VK10Mr9DNoUpQLM4YUquQv0WeCjX1lu/hPDMZ5DKqtl/NqCqmS2i
    cCyGGXQuLxfGaxvpNpL+pjluv5KG8XruUsaAjV2Euw8G8uDHILRZD4vXcSoQ/lzL/e3oyl
    Sz2sH27K3iHwf0aBSQeO5Gxz11geKKQ2zA3WvPZIblblJ0hhV82+r4V69EnUNHlrYSwMDl
    gBQ51gjCVy0NSyO8GgO9WcaHzoFUANqWnn+uLprVPUf33pJjcmTq5JBlTyR4A8bJeZ/bBu
    mt37RReogFosZwTgYJ3XAYIIqfC3kQpznEpQgH+UxN24tRT8IRh8pi++rfbXuZu2nTF2vB
    QKedMBQMgpiaAiT1CsK28Je1S/NHAKAChOxLnAKlBsNkV6QZgU4+Ow/QDAmjgOPxV0t4xA
    yQtDh3pxRtStA06FLYUTb4qZzTdAsE4+4fAa9PbMA0LjvpxL7jjRBg/rKAR8LHpxXdEi6S
    aJthTDFQEuRpcmiwk1n7LrllOyziYrSLztHaO1hDCD4VRkWRuE1SC26mpgmA
X-ME-Proxy: <xmx:4R0Za4U1rbsneAEbtqg4j17HpwvMF1u2maP-0oFynSwGxUCyN-DYDg>
    <xmx:4R0ZawYcJnuGmry-Yagpzc6aPkzK3FkJHUfYesKdvLb6Tf3EPqC0Gg>
    <xmx:4R0Za1eyPAiKFj326A9BmXZJoEwzneM3cYFwz3M93W8-n6PeI1V6ng>
    <xmx:4R0Za610IFiHaeHgVT24V8zgG3CrUuvRf_pIvbsFqItjXKAMLiRx_A>
    <xmx:4x0Za9DNbUHLRa5EZJafPq_Q3DWte-Lr8A-cvYiIU7bMQZ0W_0S0qhSv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:22:40 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id cf3c45b0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 09:22:39 +0000 (UTC)
Date: Wed, 9 Dec 2026 10:22:35 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Pfeifer <daniel@pfeifer-mail.de>
Cc: git@vger.kernel.org, Jiang Xin <zhiyou.jx@alibaba-inc.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>,
	Frantisek Hrbata <frantisek@hrbata.com>,
	Junio C Hamano <gitster@pobox.com>,
	Josh Steadmon <steadmon@google.com>
Subject: Re: [PATCH] transport-helper: negotiate dry-run before list
Message-ID: <axkd2_K1xdrDr3Oe@pks.im>
References: <20261205102246.47182-1-daniel@pfeifer-mail.de>
 <axfGZenOi_zmwj_2@pks.im>
 <7187B6CB-2664-4215-9B51-9D737DE6F179@pfeifer-mail.de>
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
In-Reply-To: <7187B6CB-2664-4215-9B51-9D737DE6F179@pfeifer-mail.de>

On Tue, Dec 08, 2026 at 03:17:02PM +0100, Daniel Pfeifer wrote:
> > On 8 Dec 2026, at 09:57, Patrick Steinhardt <ps@pks.im> wrote:
> 
> Thanks for the review!
> 
> > So that makes me question whether this really is the right design
> > choice. Being less ambiguous might be good, but I guess your goal is to
> > have no ambiguity at all.
> 
> Indeed. I had not considered the cases where the client decides not to
> proceed with the push after listing refs.
> 
> > Would it be better for example to introduce a "push-done" capability
> > that gets written to the helper at the end of the operation, regardless
> > of whether we actually performed a push or not?
> 
> I like this approach. It would also provide a natural point for the
> helper to perform operations that should happen once per push rather
> than once per batch of ref updates.
> 
> Should the helper be expected to respond to "push-done"? In my use
> case, publishing the repository state may itself fail, and I would
> like that failure to be reflected in the exit status of git push.

If there's a usecase for it then I don't see a reason why not.

> We should probably also consider partially successful pushes, where
> some refs have been updated and others have been rejected. In this
> case, publishing the resulting repository state would still be
> desirable.

Yeah, true.

Patrick
