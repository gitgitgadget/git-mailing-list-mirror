Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904543;
	b=yS7pvyAiLdz4bTHyJasGvNdomSnuZxxD5MXZ/PsiIDxPNuHRI7kNFbOM5j9Tf/xbdQRS
	 M9vVVZRUgKNyEeNRg3Fz5hsSHseyJOhoWMrAqIHBexUG7T+A5tNGVvLL1Nx/WZPrOyjBs
	 mBOD4lKxwR3FyH3zPfXRW8l01k6XPOOGr3azmMFF316dVaZm7P3quku6WscmsMQyjj5f7
	 Xp+4qDZ6U6ALRiP0vIzmO/CBRsw5gieRXFfozfTs7+EIhMXRipDIKChcd2OZmRfTva6wb
	 FhB4TivU9UJfmsCk5QkZRQcGfnAtk48Qz+324zYU5zTldaKZXjAzPBfi/mey3n1Nj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uA4T24CAq6/fiatPnnqqo9GqBx1vvdk9O7WY4nHtqs4=;
	b=j7XHcPpJa7bGkmoOa7k7m8AiN44OrfN6ck3+lpF16K2YmBiz01FRkOG782MsuAvKq+WJ
	 QgjyW9JWBhOKnkyhv2LXw5rSD7BAj6hPAQXXRbB0bkSiKLMgjMZZC+nTKJNPRb9j2ryba
	 Aun05a4LnFZMa+KAWdDKXAuuW6fLCayjpJ3xlY+hcEHOaD6Nf9YQW53x/VcCDaiH9I0Jf
	 VVWDbnrZygiEAFv4+S13brvp8z5TZ1aHqK57S7co7yoz60X4wCn4yE0Pb8Rexja+iyi9F
	 JDsmfUk0PUc8Om9lzm2Hs4if7z27HYdCiLz4/LeHr2AY3DppPA1Buswee3htkLUhdeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J8i1sou3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xPTmFQv6;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44ABF606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44ABF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J8i1sou3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xPTmFQv6
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 7A235EC04BC
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:09:02 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 07:09:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796904542; x=1796990942; bh=uA4T24CAq6
	/fiatPnnqqo9GqBx1vvdk9O7WY4nHtqs4=; b=J8i1sou3DQbtVJ18EdhKBvs5Ge
	UwwGxXV26iH6qni9udc9pn3iyFYcelq6vFdgdu8WVIUJnw4vgtNSR4U9VbI/KpGH
	2Rw2ONjxGQ6Aj/NQdb4FvFJJCLPcb308RapcRd7ofBnPPfz2gWDkJ8vRFmBUdRf9
	DUnXoCyka1VVmyEhkkf5lJct+/Js17BWxALmh3tk8zxhL3utBd7oHaX7bs9D5z2g
	rBbIz/48NDcaAnbdUpiC4PvxjaLsH/RtsPj8B7W1jj3Lk7nM4EsQmV6LGn06FfCh
	7Ks5fijw30Bi2FkaCOAz+8Cm/Et3N6lT/0cVx6Wwq8Pn37Ake9sd3e2YSSYw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796904542; x=1796990942; bh=uA4T24CAq6/fiatPnnqqo9GqBx1vvdk9O7W
	Y4nHtqs4=; b=xPTmFQv6jszLlQg0mIIoMuPfNWSBqWUkY1HA3BCOEe29qHXVMvR
	aBF9Bl4A/wGgLwJ01Q3CbSWbTFeYOSqEfBGZkI8KVbmyFNYvlL+T5xqegB9RLkjJ
	X3BVSpKrAeC78XOjM802udG3Z31y31tE7vUP9j5wEZc1U7k9gNvl83dw3ZVxj+up
	xmlV1EjdD/puOihkhYRq9Nvr6SYYNVMp51yirUolBeZDDqyu1gu1i9qICTBcTWJW
	WiG9LhX5Pb2tufqB4NOP4SWGQliFhsaJfIzn8F3pCdp+YACXzDd+ebCchTcQzKvi
	pa8kOnfqu4dz7PDK5My2u75pUYrBJyX/5mg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796904542; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q9TTIXBuNAS6k1N5PlmgohrdrkmdX1/UCsqy1FkbRHLcSt0
	1CGu+bSfMn97q0Bh7zNVYKr9xHm3Xvm8+d4ilqjKTDhTQh0U23VJk79dqL0chDW6
	IBwG2Q508OEh9xRohZIpYh54hOE8U0/jw+zd71LV31/SfsjQmaJVawx1cAa84NmQ
	siyeiI6ZgyARFI3mkTAKH+iPdeXoiLfX2pdN0v1R65GjEiiAR5sMmShzquOaaBwY
	Ue9tTJ30Su8OnwE8O2nlh52AIIjcDpGJIAdWH+r0i3ZiJo2VmnWbiaCqo1yZ9uI+
	s/+75KYNR7EoFaKDoBw+FPi7AhWW+j0lNF+0Jxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:LAfI7BP7sOSzrcu8o+TGZYIIcm2M73WgGRJUJbnnGgI=:uA4T24CAq6/fiatPnnqqo9GqBx1vvdk9O7WY4nHtqs4=;
X-ME-Sender: <xms:XpYaaxSp2l9_vfRUkXRh36qV2mfHFnVjOKs_jMOpffd60BQMoUxwHA>
    <xme:XpYaa9D5P3mCF7CsksfJnJLfWNCemVQ1uxukys0YLT7XcZCZjYeZKTvmzkHXBfjOW
    XOjgN3DzybbDE70SwHJVjifPq7R0Qm7jZSoL8Y1332H2Qe4WlppVw>
X-ME-Received: <xmr:XpYaa5EZsrGvXMQu-R5-AStHri8e4mZlGjYqYbcmcQA9_rZZ-tAXShBxralU41kG-QQl19zbqPUq6rdDwLn0Ncp35PkYvy_LnKNa>
X-ME-Proxy-Cause: dmFkZTEjlJbxGRWLHBFcsRV2KLllmWnf/+1dJLZLEzvZ+4/e87Y+z9FHKomNgD4H6NWbJz
    VaIel1p+GkZTFTphLQ1xKEKm/mqeXH9RzRQdRC+/PyIsBmI5KiqIstYktVdwlZXlHq+v09
    5wGOEblYcJ/VNrdsvmUv+Dcql6UQtA4osoyOwO0bgBCmUtqlpqnCW35i6wrQYOBrCO8q9L
    qTZj/ssRpK0BCMnwDxqUBJz8QVs2Hi1hsrML2uU0BmvL+j7ASZQlNcjLYEXBUJjXlouqXL
    yTGoLTtOK2qjbVp1Sdk4NSatcMADNdJa846RJIselO1i9LRn9hKw9WSgI8oB0sovIWAYVp
    twLz6SH//E32ATRes2cgKDHmlaLKbyuBAAXN5Gc6Zr0FSd7LFSTyoJNG4YPYdS1IBayRMD
    0eVSZxtiQFBXKZyFD1x9+pqf35iTgEVk6hjinzSOdLWsf9lpJEIBfjqNr+m9gxoeEXf4cc
    NwtogbJO6rLXdXbCutX7OJHrdHhMwpgFM3HRe6OjoyY080K1LeTVCoBdUaODBJiMxUBUAA
    L7MBIEJDiPu+DSdeSEeca4IN/6pqu9m6ybMZHd6xe/DOnE7gpKG2MFMUu7d/yiXRmyCrUm
    TAWOeNeyT8vBYOPz66IhKoztFIAdR5oP5jZvqNa46Lu6XibSFwQulC1G9U/Q
X-ME-Proxy: <xmx:XpYaa_CWKIqRAuOnWjTV_7PdJBAiIDa7CsCQfxVeR77wUbf5SNkW6w>
    <xmx:XpYaa5W42Ndz-HovxoQgV4XamldTsA3sSmD3WA1SBsM-_8xcIj2gXw>
    <xmx:XpYaazrVxU5A4lj540v2o8x0P5kaSVL5JDGV7iPpKL7KkQ5up0kfPQ>
    <xmx:XpYaa1RBIJlVZ0c_xVARkFmrRwGIcV3aQIE0Qj5asyRyF0MVe1NYlQ>
    <xmx:XpYaazp3qH4Dn-fBKLAVBTT2Rtp3SiSADquKwseV52CUkOgmlrReWOlq>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:09:01 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Elia Pinto <gitter.spiros@gmail.com>,  git@vger.kernel.org,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Kristofer Karlsson
 <krka@spotify.com>,  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 0/2] tree-walk: preserve large entry path lengths
In-Reply-To: <_07LZtZxfH7WUb4g-O1D0Ok-k9RPnmls7HjQjdJU-QjtYeTvzQcCMfFZT2j0RGpu1KipBuMbgiEqO1vZ1OeM_SMUqSjRFXXpwApdEdCFpiw=@protonmail.com>
	(ATTILIO ALESSIO's message of "Wed, 09 Dec 2026 23:15:23 +0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
	<20261209193014.744502-1-gitter.spiros@gmail.com>
	<_07LZtZxfH7WUb4g-O1D0Ok-k9RPnmls7HjQjdJU-QjtYeTvzQcCMfFZT2j0RGpu1KipBuMbgiEqO1vZ1OeM_SMUqSjRFXXpwApdEdCFpiw=@protonmail.com>
Date: Thu, 10 Dec 2026 21:09:00 +0900
Message-ID: <xmqqy09xl4mb.fsf@gitster.g>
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

ATTILIO ALESSIO <attilio.alessio@protonmail.com> writes:

> Hi Elia,
>
>> One question. The PR also has a third commit, "grep: keep tree name
>> length as size_t", pushed shortly after you sent v3, and it is not on
>> the list. Junio mentioned tn_len in grep_oid() as optional in his
>> review of v2. Do you plan to send it in a v4, or leave it for later?
>> Junio picks up patches from the list, not from the PR.
>
> Yes, I'll send a v4 with that commit included. I pushed it shortly
> after v3 and held off on sending another round right away to avoid
> spamming the list.
>
> Thanks for the review!

OK, I'll keep an eye on the list to make sure I'll look at it when v4
comes.

Thanks, all.
