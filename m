Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631388;
	b=vq2Jjo7aAUONwfz8yyqe6U6HInv8FWtjrttYIdIhGNqNkQ92TzNICioxAHJ0ID2fgZ/D
	 +SO+AQDHj5gVfrpo+ArIsfJfezaXoC4QiH3kptHc/oSA+zRkbZN+SPnvlGkULZvyo5zu7
	 oZcbbtL2OMfXLEsG0OHAs9mLzbxDqNXrAS4VY/hRRDQQF3qW1id8puKkih2/gmTraJnD/
	 88KfcEYCWxaCyTVvKLm03ngGyHaCm7V06Of1md8spkynOEGDPaSiasdBnqiu7Xc345UR1
	 eZPZwjO9OgEfCK7ylKnmiJfI/2hIODwY57QoSbhjS33vX+21hfGlggYPlUqDXRPyzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y75MATRgDVu1Lvad0prIBO1DcMqwjMlW9OvKJ6M9yP8=;
	b=vdSBfySd/4pbzfizqbN2iiy3eaAxZBhyYvFPzfhNWqdiPpzHgCDgCP6bQLaVOqZwBU3j
	 EBgUxa9zpP+KM4F9hbeje/zKlkqBXmU7t+t69cFoJ6nE5jb47U1bF+49BVjZgutJTRqFY
	 kD5Se+TdP9URjCQ5nG2WLDnqq3DGWse0+yjbWmNuqStDUNNOmDyh1qiZODXUZ5mSY1u1L
	 pAVmHNEsKae7+jhRjltA71yaDifw89d9I+ZsRymmwXgLlx1nWtD54l3gib1nxifXNMUZD
	 DLpIKckkaVVQQjYjc3TaRxiRPJjFn8t6FHV9VQ6WwBv0Bs7N0fj3cIvMyfNqIMcx9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C2qzuNu2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VixPm5p0;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803BE606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C2qzuNu2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VixPm5p0
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id C73681D000B0
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:03:07 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 17:03:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797631387;
	 x=1797717787; bh=y75MATRgDVu1Lvad0prIBO1DcMqwjMlW9OvKJ6M9yP8=; b=
	C2qzuNu2d1zBoaCRA46pBvvnMgIEc+8q2Z2BX4vR9eYpFVkrOo5lc4GzeDpZucby
	iQQS8hP+HFWr/o9hnPyZijNW7a7T4joVZ7gCmiS0J/WoZpxlVkztocD4pREX1HjP
	w/vch98WoxwcUv3jcwoiWe4+gQ0fHn74dGlGSV5ezjxNbrOJh2jWs8aRAKG6ZqqC
	BnKbdTwRGSWIiQnIeXbXaP7G3bxnLX7rEtSekj31Qe1SSnH7x4h82/eAzRh0eCuD
	lN3/TasDWqSN8J9IGD9LKIhkiHYd3OXzAviv8J31XIMTfaSsD6l5kGq+CZqslPmk
	jUEQzRIz7fotbcSOhVmdVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797631387; x=
	1797717787; bh=y75MATRgDVu1Lvad0prIBO1DcMqwjMlW9OvKJ6M9yP8=; b=V
	ixPm5p0/maVLhVQp15Ar1Jfvu0hObo04iR5rT40nHMLNnUYhx+6nH0bG7WSXvV9J
	T2RAX5r2hyJuAeJBSaMkE5Yz5YwyIug/qzlYfBQJ172VbSvnfABq1yTaMNHyNrhM
	FymT27WmHF49dHxubV//RskJrkodyIpTCQBOwxKEAWCmPTMGacXRDHKVr8hHkcQ1
	Z64NRbxCkKefqLp918g/9v+eH6XAmrexWRtVaaAJBnMZXs8QA5WaerQjH2JFc2R7
	DXZL+CAx+hnNbHxkCheHZx137HuQdqTS0IG8Gl7fA5RXMET3iszKpEq64o/hv3EV
	98sKh5PHfORtz0wGyM/WQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797631387; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jslc5YMkuDUk5eEDwXtVZOS2Jh7/EgKozFSHElDilQMUSKO
	0eEGOl+IshRmiYvQ7HkpDQG0KYTOZMx59oCRKj3iTHpVBh4egY9mV2y/uaNFsQMF
	J+8M0GwBFalKHhz5swzaEw3PDTmNb+XkNvKz7hi7YCT93ICZQcvZ7lZmdcp8v86T
	sOwQNwoCinJ2hO9eBkwy6OAkjXxRqF1OPD++JepO4qPFasbq8J6fcwSUV5BilXN8
	Vm2daiUMbyEhjN35OCAUJ9tSvnbh7DXgLvVs0HkWEAIkhXidDplK6gCK6tkhyNd4
	MIlHD6glJC8aJ4BZosvUqo57NRXs+1XNjU7qEuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:ItP6UfqX4Uva9PVztqJCJDI3ESznmdxGsOrahEDwXL8=:f6sDm9OsqjYGBa+98xyu9vazKESq5LzyB955gynnjzE=;
X-ME-Sender: <xms:mq0la7RHyRbuzILaCMQ6Iq3pOXSFF2jnhyhZC1aW7IBtYk_t-1dfMw>
    <xme:mq0la3VN-SmtekXg4xaAypICfjfwL0-DtxMoxXtrJR4Zm6duDqHBZHgxNkrHRomJB
    nRaaB-C-WuV0V99e1gswJFC33U6-mk1JYY7FDGhxkOHjIimPwlNVg>
X-ME-Received: <xmr:mq0la9YmuZFJ3PxMF5g3Ed_brWhojW3AaVhmWaAwMu72vZXAy4rAtOTg0bnx4qzUP3fg7SM0F4eYx_02aOjXLaT_2T2RSZj8Hg>
X-ME-Proxy-Cause: dmFkZTE6VyKqly61Va+g3pVs0qx7ItmhtutsoIE5Q8gQNydxcCHBjmCcFGpAyvqlAo7lXY
    zuVnmXHyl1ip6gNZWI1k3YCxyhr+Mn8G6FGu0pzl1K+cBUa9i30g+Ppqh1dBh8AXJ3cYQO
    j+v2o1VaEnQDYRhJXXIJGWCh8SHsIBBUPiPAz8CTSebpBSuwM+ajd3+OTBPLDqK2RX6FeZ
    REg55rnbqHBrG6Kl4suW70NuLzJYeDPQXSCxlhQCRmm30+2oFLpgqF8qLa4WT97YLbnzh/
    bSCEOa+0e0PctPDOcgV2On1OekW1UAGDcEuQRzTs/FnX6F1fyO11aANz6qBbIWmOZEY3Uz
    dgC8SmIRKTowJ5GIZXOtPInItuNHWe5L1d3NYlEGUmzVQ3djD0q8lBsMs2mDwzwpcS0S75
    HD9VbQrNLw90eircGZcui8riq/LqfZ39UMSuufu0HJKhbPS+p4e8UAuBf3QvSvHgIoqVqn
    tIxZwIBz1mD3WHMCC2aIQ18z9gFN2K/iM/zKVr7DkLeZFH8Gl9ZndAKselKwekJdMAbVW2
    34yU9oqLBUiMtmjDMQEelsThP2kP1daA6ormCbNu6FmKdLV4txIRJcchgh6PhiQGh2CKfm
    591HpTA5JPHZOTkVC508/llIwRfF2bGHW8sBPGK/eO0qqtN/6uLLokbUSQuQ
X-ME-Proxy: <xmx:mq0la90CQ3P3e3ifh8ui90shpbMZNlFXIgG5vTsNNS1Teej6nEFwaw>
    <xmx:mq0la_gTbeBtOfO3fNKo04liCkCQ0ufFqpcJpsASRdBTes0ju8UDDQ>
    <xmx:mq0laxZk7Y4ogmrSpss1R3GdRc6L5QPFKNjQnP-o8ltXhnY8RhkkqA>
    <xmx:mq0la_RHdJaWfPMDtEK6v5qImrXWALv1p8mGUlsnl9dACB7rg0DXfg>
    <xmx:m60lawp1HlR4UaGx4t8rfCN3jw4MadQaWdw8m_pCMjqGqvkljFq7XwJL>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:03:06 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: Patrick Steinhardt <ps@pks.im>,  git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
In-Reply-To: <87wlp6ponz.fsf@dev.null.iotcl.com.invalid> (Toon Claes's message
	of "Fri, 18 Dec 2026 16:57:20 +0100")
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
	<87wlp6ponz.fsf@dev.null.iotcl.com.invalid>
Date: Sat, 19 Dec 2026 07:03:05 +0900
Message-ID: <xmqq33rup7qe.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Toon Claes <toon@iotcl.com> writes:

> The "Documentation/SubmittingPatches" document has this sentence:
>
>> They can also use AI to help with debugging, or with checking for
>> obvious mistakes, things that can be improved, things that don’t match
>> our style, guidelines or our feedback, before sending it to us.
>
> Depending on how you read it, the "things that can be improved" might be
> contradict to what you're adding here. Maybe that phrase should be
> rewritten to something like "refine the code changes"? (might be
> considered outside the scope of this patch)

Very good point.  It is a smaller change that we can make before we
agree on this new file.  The intent in SubmittingPatches was never about
allowing people to write "find typos and thinkos in this foreign code
base I do not understand and I do not bother to" as a prompt.  It was
intended to allow use of tools to fix typos or thinkos in what _you_ as
a human wrote, to make it clear that it is not our intention to rob
non-native speakers of spellcheckers.

    ... with debugging, or with checking your patch submission you
    prepared yourself for obvious mistakes, ..., before sending it to
    us.

would make our intention clearer.

Thanks.
