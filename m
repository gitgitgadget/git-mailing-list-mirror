Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632636;
	b=QABXROAy3TjZZ/S6u/VKb3yLmZe9djc2gL3cuKIbj43OcBGVyvkwAY1WdTLOQG3px+DJ
	 39v/Fmxrmyg1t2YfFaHu8jAhD3EHGmp18McsRmS6pRBXWQe2PzQY24c61EITTXykitHUU
	 d24lfvDFc3p0Lmwr0YyNg+4BZLS3O/vt49l6YIRn9SSAW4PJOiw3sxqbKVZ/gNiEjpvLB
	 N4BuhTgH8TkD5J/YtI9ChGDSqCpwA5yCEVE7Ef8eaLSm/A/6eUY892o7ZTqFoNs6rtCh0
	 xD/K8j/v65jg+IMaqGexETYe/hB9k3bK4KFgnIr+BHJ2PgtAyo/P5rbb7p4+S97bJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632636;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=M5Zj2nOPi6w+9a9qrh2OYT2wlDU1IX8P5trQi+dsBos=;
	b=edQ/Mjq37/JxS+Rj3VUMUs2CAxT14ut6nXKOOBaQ9RMWZWxFVSqogjYlveEnzB3uiXrP
	 RmXkSBZn+i+Hz2MwmJZgCPmu4OhFAuqwdvIJRCLpAGrKBU2OPgufwth1YZlCO4Y2WXoSU
	 Fi8oJ5vpsDcZZIFyWlHFO3DTCjYFQw++GyT7SMjVSOhQNKS0DzhIHaeVGw6abP1AUql9O
	 1ATKukHuiI92fuoRGs11pVFDlOBPe9UL+FyTtFnQO9rLq5LwP5ACoOrB0eHIBQQB9VejP
	 6nwrONMcXsKfTx9i9f7gd1tPO8KrXoypK0n2QGHihHY42BlgSVa9kCAmZQ9sqZ0Im6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gjjzzikP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tXvKDva1;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B98606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gjjzzikP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tXvKDva1
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CFBD37A00F8
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:23:55 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 17:23:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797632635; x=1797719035; bh=M5Zj2nOPi6
	w+9a9qrh2OYT2wlDU1IX8P5trQi+dsBos=; b=gjjzzikPWiK3/gkGhmoESJlN6K
	Jx1jyDzsVzeJXUyVCTvOeDx57Hfdy0Yx/gS+OlU5XPT2+rqswa6A77vPMaV7pz+l
	DaOyPc6ET4a4no+9PPSEFYGm6PZphgLLj/m7GVu1tfvfEAS4XkSJ/rRWNYOErAd/
	RVgqrFkcakohx98dSk3y4HxwzfWkxF76IEZVeQI0AYDIS82fwGETJG0WktatSnw/
	OWA5zZo72pFU1bFIbFO+kq+J2Tqa/ltB/YwPV3ZoGtjsWI6YpHDMWMcea4RQz0VG
	RLl6NGgSjOVRrl2wDHnCNfYLqB0O4EGl7+bJfGlybWZ3GD2s5BSrWSkyvxOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797632635; x=1797719035; bh=M5Zj2nOPi6w+9a9qrh2OYT2wlDU1IX8P5tr
	Qi+dsBos=; b=tXvKDva1qbBWXoqvoFe2ypMJ38aJ1ENOyKLxBwEGRPxk24h/u9n
	cfO963U+Y9noyFUjjJShZ838KtUbdjEaUaD3dDmAJQjajJIkgSWnjkhWxwphIEKG
	O67DArHWCPy+PyXvk79KV86vKFKmWdv2SIEoPIbGdyvLOSAMhmWvsa7HJOKT/Tfp
	El/8ooftKuPh2rLV4UUijrsEEu7Yxsqm9Ege/31dnPF0wGPTk1nc1CNN0tWXpWnW
	ynnnh6dA1GmMyfLrsxC0rOO3GE2r1N5Ihldj+FdCqAPx7KtYE4S8aCPVbClYrK9j
	uLCJ5vU+eCVc7wo2ODoZazi0vb6M6OyAKag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797632635; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EBJ1Qnr+lQD/kFCao1Bok/vOBryBfSG3NoLQPfG6j5jiDc7
	floz/s4A1jzTgowzazuJ6iWY5gUi9bB6pAx8R4oQfznIUfvVbDoL+pP7P4RkOsSr
	xfzX3LslaB4LPsJUpmENYol8bG6NO4MJWsUMAnBoWxaZ02TDN7AAeSCVFx6pm19P
	wK3cR2Ga1G/ELLBCOnRu5wOswFNQtKWdVmf1PN9A1/szY37ee2lCzFlLRJh/z6Kk
	LeAr321Cu/jeM7qGDTaammhdAEUz9pMBpa+KhmKFXWb9h3v/HmSvPI+5gWWq/i5O
	Cj3GfGAEE99Vv69BoZ51TAYgonAR+CrZcKAeCtg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:pjSJH5xYW8qFxU9Nk/goakVBObe1asyPIQBTUJ1kuFo=:OqSOowNij4ZVZ/1TYQHZohSLtpJwWXCTr1iiKtWeBxg=;
X-ME-Sender: <xms:e7IlaxQ0eqajMNtKJEoveJFvmXlsoMswIrDQs2xRnzuPxXXagvHHjw>
    <xme:e7IlaxoLbyK9LLO6JoNhuPhrQjNc0oWNLrPjw__ddffxo9HX_Zd1r4aUGtPMeCvNL
    IhMGbMifAheNscOhVxDg0EexGbaWeqEI1MjVlZ2yhSDXDWSS_m0UTE>
X-ME-Received: <xmr:e7Ila_KoS9gwYHaamLRB-45UkNUNnMZPprTQyU9iySft1tuV98oodRGuTmVxZ82l0TnCkcefHaq9_vCbTmplMZcZLg7Mbf39mQ>
X-ME-Proxy-Cause: dmFkZTGbottpTm4ld6+lVE1G/cABqjnVNSAbVRXuaA9RKBNPZp04YDnRrJo729BlDAWwZ9
    BtvT//HHQbI6bD0w7fHDVjngKUIL3vhgYt6lFQKXJX12m4EqNFpKpdJ0X6tUGH92FYqNPe
    jQMEcwX+kbISm2JzirkcatpcSJnm6bTm41EL6L10jeZskDeomapBXhhCSCMYccwYS1OXil
    jiYJBXoDbUieGagvPHbiM6sYIoKwG0acmJV1vku19onOe711Wa7QInPLN9d8UFZ+s49epT
    ixfOHE/zRqqE0tAA2rGl5Mjn9U7FlWb6e9NIUtmvH8nAoczgqzt5Ns96PIoJNbJf0KhBmZ
    7AndfzOUcfklb1xvHTNCeGkjf1XsmR0PaspJrw8uBpCsP3aPNF18VhdK7gbwocGj/axXTv
    Ga37wRnkP3gA+jCI+AX8x8E+i05gN/DvOFS08tuBrkjBreypHErPqDo2EjFX7khxwh1YmY
    1LWfTqG0TXouVkzqVqy5wJJtoq9XMh4x+o6IWVvOBS2tBky7QljTSjsshKnGS/hq91K4OE
    Fm6hTcCjuV9Y0GJwp2VGbhs3JoFlM6T7WJ9K4JrMUdNpcG3JJC/25O9dlpYNhxXw8gYLWl
    FqkwetvGqAzMtVNRMrZPJR3CuuXOLMuoLTQvHBexL1AoV4CQmxRCYtsgV7uA
X-ME-Proxy: <xmx:e7Ila0qFuTIe5vc2iWoqobmIrVQFk8b5fNqEhhtk5P5FQPowj6hflA>
    <xmx:e7Ila3z5C4i_MfymI5Y9C-dq0ldb7oraXHylSSkqdSNPUMr-X_cWsg>
    <xmx:e7Ila4P7ijnGRijwuhdTng5LyXRWvXpb2iodkYCYCrTbGdlIsir5xg>
    <xmx:e7Ila84QIiuc8fq7-YdWgZdzxwNztd8B4lq_IyYMnRWgAL8dJnLgGw>
    <xmx:e7Ila_JthiGJ8q6G8ZPJX0yorAZ7DF3n1ciM8Awq-bppdCjaxVnXk9Qk>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:23:54 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>,  git@vger.kernel.org,  Justin Tobler
 <jltobler@gmail.com>
Subject: Re: [PATCH v4 0/9] Introduce pluggable commit graphs (pt.1)
In-Reply-To: <8f2bb91e-2c6e-471b-bb93-5ac74d2b5cb0@gmail.com> (Kaartic
	Sivaraam's message of "Thu, 10 Dec 2026 14:56:00 +0530")
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
	<20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
	<8f2bb91e-2c6e-471b-bb93-5ac74d2b5cb0@gmail.com>
Date: Sat, 19 Dec 2026 07:23:53 +0900
Message-ID: <xmqqmrq2ns7a.fsf@gitster.g>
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

Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:

> On 12/9/26 17:34, Patrick Steinhardt wrote:
>> Changes in v4:
>>    - Document `graph_read_expect ()` helper function.
>>    - Link to v3: https://patch.msgid.link/20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im
>> 
>> Changes in v3:
>>    - Add two commits that refactor and extend our test helpers that read
>>      commit graphs. This allows us to more directly test that we really
>>      only load the expected number of graphs when some of the layers of a
>>      commit graph chain are corrupt.
>>    - Some polishing for `commit_graph_validate_chain()`, which has now
>>      been renamed to `commit_graph_finalize_chain()`.
>>    - Only compute mergeable and chainable layers when writing a split
>>      commit graph.
>>    - The usual commit message polishing.
>>    - Link to v2: https://patch.msgid.link/20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im
>> 
>
>
>  From reviewing v4, I could confirm that the v2 comments have been 
> addressed. FWIW, I could also confirm that this version looks good to me.

Thanks, all, for writing and reviewing.  Let me mark the topic for
'next'.
