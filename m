Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889089;
	b=xT5t+OMCtEEunas+InDRNfVm8jV/eboLVxCc8F2KwPOYMrDo0LwQNJ2pFXh+vDdbvua3
	 jg+N/ksiTU3GcJBxlCfDKKy6VBOZTnymT7mkRI55rI2uS1QSEyGCOaMr52k7hf0bFJlt8
	 7vigSmvr7buqd4gm55EHqElIyx7gPh1MgSbENG2nK6+WWCwzkGeX15FathoHOQmkBOrXk
	 lLAHzj5KUpW5zHs7JNoTb6IYc3M43DM/V/fo1keJlI2csrbw2veF9yFHKALWirnDwTVnL
	 qVYWDrDLG9Q6qymv0tVYOT9Zt6Cuy7QhE86RxOp03FzPiyOlSwDmhJkFhPlqSPVj5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889089;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fTMtMrZT/zdSzFgkHF1C2h36sfI5UIiVCVzW/kgbTNU=;
	b=oIt+KNvHXkqL1I10GaLQk1h51RA93eGnnhCzzgdQFpgLS6V8x5KzR0FWTGq+kymfMsQ2
	 IqG+KQVbCjOj05/PipIXCfd5HNcg22SdqxracBMPcuPCum3KG1V0CkPy8kjOqOnsTqrpL
	 HUMVeB3RHeaIRaqcW741pYggVgL8oSsMzroH0KBtoT1WfyQzDSSk4zexyz3IPnDK9l4r2
	 8M0gXxjrmUwWse2mcNhL9IGNqzLZ68ZMFSAUpDB2mL7MsDcYgytvS3XM6n/Hds9idGJAL
	 7NlijGyVYm61B+bdr+hygK7ucmsuZMvq1g0/pOQxPNYPEh7hOBb0MBTxK+gVaqZmatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="X3h/Xovt";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X5Kj+axt;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4BB606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=X3h/Xovt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X5Kj+axt
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id E24D81D00173
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:38:08 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 16:38:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797889088; x=1797975488; bh=fTMtMrZT/z
	dSzFgkHF1C2h36sfI5UIiVCVzW/kgbTNU=; b=X3h/Xovt3n1j9yQGS+C19CjP5q
	yhgoX3Ymttefae9h3+iyt5jIRgzzIvqUxtU1OogO2OCZWFj5nFV55BznrbeeEkCm
	fewr/E0X5qcvc1m1aC36CbIRXsuO3OqbEeCE3aSj9f3/gJM/xLWFdF4SAjAWwCu5
	TSb9TIimyJsW8EdQ9C8lLmNKpaeBTlvbAXumy3acVT6r1000zMSaPQSlPC+mMAJa
	VKuBsYgex2ZsZhrJSMNYfAY6eb3pliL6U/96Oq9CjX+JzS/7S/4k6kuPAufCRBES
	3uomYMlAzoMqF82CB4T0GQOWlh0LTXRKu3pX0x1ciWzaYmQV9mW7bzY0T9JQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797889088; x=1797975488; bh=fTMtMrZT/zdSzFgkHF1C2h36sfI5UIiVCVz
	W/kgbTNU=; b=X5Kj+axtd4+CXtkf2AJ5jgOPxRGc7LlaVaYjeMkNJhmvJJK4qdX
	0wMkAH/T4RFV5YawIH0KR+R7koHbthWcbHiUEyq7dA85WYwZqNxgO0E9b6vgMMaY
	nS4DSBWJYSSlcpGno+eQ+hcB7wSXBz5RLBXFMrgd7Olbnaumn40AvgVv4i3y7sR3
	qZz1kgXo2KRt0pioaoICNyJ3ys4RNbSbrXlBTIMxSqde4xiToXDjv07x1gq77iBy
	VgaNoAN8UoQe8LdRqU72lmvBWu8T27Cb9vLyBlaIYj0TSJrG4fYKfnjOu4PeGw5g
	JZW2fA0TSXaFXJMZ9hf1XGBKUKp3Qj+R0Jw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797889088; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ACCHFRDDx7HgVm08D1LovHgyjam9mzFIhmQTyuqmc6Varai
	8VIJJoWVZX5AHfiaKCirIQPPZDxTYjf35HVFpn0BatvgQEwehi0G9cfDVz2cANx0
	bUq5TnappmBj3sX26bW5+85jAEaukFtp6aHf3BjfrS5F1HRMgVHH2w7dPoyHzwVM
	3x5GYpslGmTiT/OKu8iqBJTns2hbAfNEHNOFct9yo70Hd48FLdnd81btw4MwdQjk
	uhkh6pgyC78TsyvXKT28EpV6DJAyo6BnsECR6iKebytSdmr/n8SgF7X+MXY43gr+
	aukP1fOxUL4iMsJNsbk08qHGbLaA8XfUhozSTog==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0oFmP2+FpuBLpzq5e/ILArrA6FhSATsPqWbp7mStnkA=:ONlPm+1cHnUgihbEHsm9PYBhjdE9N04suR4K0ylNnJw=;
X-ME-Sender: <xms:QJwpa8DwiOCNp8VpRsMdlSEvHSzfQBxGa8NSH2gF95eaZwJXHxk5Gg>
    <xme:QJwpayNDDAuh_UtkPBkZvjj9W3J_rDxYlWG3RaFGZRCuyi8LsfRqJrI3PBP9USMWN
    S-Ve2lVqkEWK6J8H_4CRpDAeIWB5c-W7N_VwpybOFy3NDwJjPuF6E8>
X-ME-Received: <xmr:QJwpa5ZikT_D7EReTEQo8o-HypGoG4KnETA297_6IwOxsPPFkP5gGAn95CLkWapG4MW6_D7e8OayMJh4wg9hh8afxjRF0h1S0Q>
X-ME-Proxy-Cause: dmFkZTFKV/yVfqWlEBKyJ5eD087qN5tZMIFgkiVVJiS+E2sDWAc2M8WAVa6Z7Vfbvj2pV0
    anyhBwkVOQuHIWms58Ki9qNdO6HRI3vdYjZ+i9xPCggPh6JZUlTFrvkKnsnsBl302HpJ74
    p9Lifh/8q2nH6ODDzeacjLseUpdDpEyKLJvd/yhrhTq1kWqky0jlMqjqq5rPk1P2kHuRV6
    WW6g4RlTa+sXmah4ARKvws1jfnDJC8xgby25PxdvxINWfuQkWxgljJkXPF4z1skj/diuHX
    a9aB5KhHIkRauG13drYgnsFpgoOn8+MEanQqgJ/4sxKDgBYNYiL+pNJfWqSdVsiLToivRe
    ANMJtgqrVKEh4MThpJRlere6R1V2F6k9UTPwHqJSowHZNcGow+Bppjhdo0asAqQbsC6zVe
    pmr7lOpUbN6WFsI+qpW8CrGXaYFkcTEW6ercM3OJJvN3H1j4Dj3p7HmuQpjF+mlcUXVHbb
    0aHwpouKah2gl7/FnHhatAgXmmxakip+2T1g9FmFJ7Au4KNnHTLvX6fS24pL+FfkLMFPWa
    L/3pGNCd8bxGvTcqYIgYVdSPGt7zdJyHT5E2qtsWDWECABHTW5IBFgmjpYs1QRVs/qSIqH
    E3fZCrD5AiO58dI7p3GPyZ1JJgDEjbc0B4c+q5ZGZE6Dk+cbaW+qNNiYN/Ag
X-ME-Proxy: <xmx:QJwpa5str4mEQjP_YdPBZ_PsFFsOUPNThzOjBiwmsQZn8XOydpu3fw>
    <xmx:QJwpazN86d2LadcqrJ7-zhr3BVxzof9VvzWdKj0chbwH2bzc7Kx4HQ>
    <xmx:QJwpa47SM4qoZW9AZW7y7YAAq8Bk0TA3FaTzRpWXXOJAFe9Ph9WjSQ>
    <xmx:QJwpaxSxLLTh2Q4G7m613nAr97Js5V-vUDtosFR_O-2IfRp0PyOTFA>
    <xmx:QJwpayCgIYuXdGlp-rxXwLZyPuZW-w4YHxUWOheUnZpXGtS7K3jw6PpG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 16:38:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Michael Montalbo
 <mmontalbo@gmail.com>,  Eric Sunshine <sunshine@sunshineco.com>
Subject: Re: [PATCH 0/4] t: run greplint checks inside chainlint
In-Reply-To: <20261025063508.3026136-1-tyler@tylercipriani.com> (Tyler
	Cipriani's message of "Sun, 25 Oct 2026 00:35:04 -0600")
References: <xmqqjynueq81.fsf@gitster.g>
	<20261025063508.3026136-1-tyler@tylercipriani.com>
Date: Tue, 22 Dec 2026 06:38:06 +0900
Message-ID: <xmqqjyl28gch.fsf@gitster.g>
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

Tyler Cipriani <tyler@tylercipriani.com> writes:

Tyler Cipriani <tyler@tylercipriani.com> writes:

> Following Peff's suggestion, this series teaches chainlint.pl to run the
> greplint checks while running checks on its own tokens. So "make
> test-lint" parses each file once, in parallel.
>
> Keep greplint.pl as a standalone for GIT_TEST_CHAIN_LINT=0.

Amortizing file reading and shell parsing across chainlint and
greplint is the right direction, and splitting out the interop
fixup, the standalone optimization, the library extraction, and the
chainlint/Makefile wiring makes the series easy to follow.

> Peff: Can I add your Signed-off-by to your patch in the series? It does,
> indeed, cut time in half when greplint does its own parsing.

We will indeed need Jeff's Signed-off-by on patch 2/4 before
picking this up.  Aside from that DCO point, I left a few small
comments on the commit log of 3/4 and on t/chainlint.pl and
t/Makefile in 4/4.

