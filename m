Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427093;
	b=2E3n+42rS2VOpyR+ezzKX6o7w/plXqat5IxHcbGz6wKQuNla8mYTkxRgA4UYt9A/N48x
	 olAdIHT3JvJa2cVMZd8Tq7JLgRnpJWDJfw8q/SB5RQlGNDDb6WCvTj7SlZHKVqIOi5Goe
	 XCm4fqdgOmuh70nTF5KuEf+EDlsg/jI9qN6OEkAYU714lC9GNGwt9V8IsFKFm11MLG+w5
	 eEzrCDsHFWUcmvWCTi7YYItVXebCiL5Lpz7FlNUWCdg8EI37LPFf0R7aQA4iVFIJ3jbqG
	 y6mJ7bg3MB8+wC2IJJ0lW5Irwd4gMOhfr0rVEXk0Pa0gElr16akoNGkIuUlgllCKRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427093;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=4CCl6uLkb94nEu5x6JPx98w6x99Go3v50Z51bAjelMA=;
	b=gptBfyj+o7VVYaOZ7m4dzwrAGHRMH7mGQ7MtkhSwZrZmM8s7PVn96cDe5JR0qjsXWAyR
	 7XiRcu7vpDHFrCYbD36o7RXScRFPkZ9bPgBBNDGs4lB1IQvSzyOhVweq/1duyqIDmKIy3
	 OeoxiCGAXxMvxVBwML+C8OLLYT9N5wfj6OshfNWm8IPB0MDl6dZw+oHP2eyKhVx1UlbE5
	 eUJCgs+gvs7WnnwICrGWObzgjbeYGbHs+G1ppB0OuGtOKCrzShSi0rdG96qVJ13cJjUFE
	 pTQCLt3NPHDLvuvaWwR5TWUaibHPeiEuK4MxLMEd8wHZtbA/LrtUzeRC3SESZXtD2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bO3m9t0d;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TTB+ethS;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2638606A321
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2638606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bO3m9t0d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TTB+ethS
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 074C7EC02AF
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:18:12 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 08:18:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797427092; x=1797513492; bh=4CCl6uLkb9
	4nEu5x6JPx98w6x99Go3v50Z51bAjelMA=; b=bO3m9t0dnvv+tMAXnXYQ3sno71
	CRvOvgg6Bvv1DCeJxu9JyJaCUhRVzXkevkNjzuYa5pQVhKfpKHj0AJnXBGSGvq0d
	w9pPENSs6hJhtp+TaV35xyLIizNMzeQquzzRFLKYiY/Fa5qT2KL/5cpvun+G6kc/
	NyZJMSjgKXsg+sGQXH7HXLMAIbSpHhVVDbXLQH3G+zHjEs6VGqse7Lkpds7fqgb6
	C0CBDHbC5vgY0jl4f6Dv7Yjh5BuzWcSqiTKoDiV6DC8AOInEUsPH5h8FFOBUzi0e
	agEmUcaty5VNzy4RdQe96h4T2TEJLBoByUszitRRqFg2B1YgFi9hm7PlJxRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797427092; x=1797513492; bh=4CCl6uLkb94nEu5x6JPx98w6x99Go3v50Z5
	1bAjelMA=; b=TTB+ethShsUGxEGdfnU9G0D8i5iRdYirCJmkmZ6xkeqPD/5KYvM
	8mZ9Sj9UULz006QS7dvdLZ6SzP3Ev2jnf6j9AK8QHfRTTDpMNr9+SfplL9JMD3RD
	g/IXPZsLeBBWKZCC/tuJpRTKMve0DWM30QqkePZh1Qc8SRvhtUVR3l7zW3l2vtBU
	bx1OAikiXssX6okWqqIVMAoZbfSGFY41qEAOYWxWPvuyWudHajZI7axE5X5cMblS
	cTGW6T3RwGd8fWfeuON1OJlowd+t3w8wnaqBqVeLibSj+kzNXjEaAW+mYq5BYIjf
	QiIGx95UfFIfLdfqNWp7FOpgnAezt2E91sA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797427092; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XH3cR0zqdqhqwSvZWCaHZv/ZKgevqi2ZnCxvKzJQHDpcw+F
	aNwNIxl5c2Ikeo8GX3xUOjgTKrA2TgEXyHQZAR1YcBFuwHNjv3DBsJruUItqUV6b
	apPoTPgZAmBf/xP7tJuoOADZqGzYPzoKFjkV3zq9Hh/iC5sZXN+AtZXcD0Yk4EUU
	9IuTTmuUFEy9mmgdHzQqcsISN8D0irWd1A+MifGI62jlq56uKp96D7fdIAeBZNj+
	q0mOU+EvIN123hzYAttT8QoMZP6nmgFTiFmdgAsKxfQdv6hl/QZ1QJSvbuWTd8ga
	pXWQNP/4zSyDMkb1Kksq0B6WOCKYnXkgjl+LjPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F55RkqLjoQEF83rH02RApOIbWnBrrVKii3v8B9XdaJM=:39SnYVq7ykbVrKkycketxW52eCdP3+AXy7VnIrIiF+Q=;
X-ME-Sender: <xms:k48ia6EkevrtQBi74kcC2aS_hc0opYdlC0oXCjztPG6drHYynJDa7w>
    <xme:k48ia81o90o632-zudrgKcYxZGNJ74RwkvJFM55A5LoTcmwL-wdTv3sRg6-S16EOG
    Ywj9mt-sVekAGaggYllxANF1SPI2kxdKH-NeeHpX7WvYlaPNTXqpg>
X-ME-Received: <xmr:k48ia0OKkcu9L3kvOctYnQ026pL3fd3rR7MLPbZr8VYzqL1hQcQO-IJ7zJFj6HfAjbnHy-GnkQJ8-IDjtaXGmkXxGN9-BtUp1A>
X-ME-Proxy-Cause: dmFkZTFOytCN+ze69N4E6+ZZco6p0HusBCuWD4q0PC3iaxb0PW75dEwA4rZW9N22r2exGz
    FGRPzZ6J/jDLWjUb3fZn+1sM1BgE5VzB+GA7FixYbhcBU85WXwCIohy+4OFXZ8ZcQEdkwC
    ODO4fgDD2apV6Yv8m/rdl1UovwQ2eOeLScw+ZCkvW8MuGfQlnRc1tEiGpPOrs33hzbf7Y8
    cxSkMBQqOHivHBxo2SWmjrK9IExKvqmO10GoU6z+t4Z+em9GgiIPxU+bQcNLEmkauPWOfZ
    TEWchv04pSGhJB9r9vaEOuCJLeV0F9ZAo9r71xrboprFm+8SAeQsDSTwB30FjRM+Swj7sz
    SUAzLYlnC02VSvSAjq04vv/tDmHeqxJMkCGKOO75VC/roCnppBRro6zDh8zVGJtcV9JLDG
    1u3BsZ/QdVYM5CUuQH/QJjCklfOtGgdbOMVdmO2cxRJPkk7dA9i+PM1xjWcTJ1shibNidu
    8yazBXZf7OLiBsccWt342qt2An/XZ3XilumwmEjE/dT5WxoNl4g6GpM6/KXoFwuzY3tyf5
    B6lIf4sW1seLkBokzmglwLPyHB33D4RnFlLIa8NZ3iVcx7Gw1vSPckk/XpjNugE2hHL6IY
    WW6K9/9JRQOakcFkKgf58Xuw5ZhOv5THsH7i/F1cld5m8BH+4rLR9k62eDIg
X-ME-Proxy: <xmx:k48iaz5q8AIejokk_Eic2OP89G4XqELjk_Q21xjSzCem2JJ2kX9A5A>
    <xmx:k48ia204Mkv19HhkZaLunhW1yiBcHFxAgpVCyGm4eJ5gIstJh6AdJQ>
    <xmx:k48ia8w1AaVJkoWVlpUVuGsqSc5I5dFYeQvFVKMR0hWODWeT8w9AlA>
    <xmx:k48ia4uKrCB9xqXFj2H8hEffw9AJfIhv8-6EC3Qcagw9kgdphZAlnQ>
    <xmx:lI8ia0JgMDz2pTtJP8JOVP3rPXbyL6oeTeSNOUAN1Ntm_TcxbmGYUvd9>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 08:18:11 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: git@vger.kernel.org,
    Phillip Wood <phillip.wood@dunelm.org.uk>,
    Patrick Steinhardt <ps@pks.im>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
In-Reply-To: <CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
	(Harald Nordgren's message of "Wed, 16 Dec 2026 09:47:40 +0100")
References: <xmqqv74v7ntm.fsf@gitster.g>
	<CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
	<xmqqa4m60ysw.fsf@gitster.g>
	<CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
Date: Wed, 16 Dec 2026 22:18:09 +0900
Message-ID: <xmqq1p7hz7n2.fsf@gitster.g>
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

Harald Nordgren <haraldnordgren@gmail.com> writes:

> To me it's a bit of a mystery why we are reviewing before it's decided
> if the feature is worth having. Reasons I could think of why:

Thanks.  That is a very good way to frame the problem.

> - It's fun to review?
> - It itches to point out something sub-optimal someone is doing?
> - Fear that it might later get merged in its current state?

For me, it mostly used to be the last one, and still is to some degree.
Many topics on the list have much lower design quality than in the past,
yet look passable.  Seeing so many patches numbs the reader's mind, and
I fear overlooking rare good ones or something obvious to others about
why a patch is a good idea.  In such a case, I can only respond with a
review and often say "assuming that the goal of this patch is a good
one, which its documentation and proposed log message fail to convince
me of, the implementation seems to be consistent with it (or fails to
achieve it in this and that way)".  Such a respohnse is already a
review.

> For me it's implicit that reviewing something is the indicator that
> the reviewer sees value and wants to help drive it across the finish
> line. But I have learned over time that this is not the case here.
>
> We are saying that reviews are the scarce resource, and yet it gets
> spent on topics that the reviewer sees no value in. And that
> contributes to the aforementioned scarcity.

I as a reviewer often do not see value at all (yet) when I send a review
message.  What I see is a possibility of missing a potentially valuable
topic, and I am merely trying to gauge if it is worth helping.  Reviewer
resource is spent already by doing so, and in many cases wasted before I
start to help move it forward.

Thanks.

P.S.

Phillip Cc'ed as he discouraged me from picking up only topics that have
not received positive human reviews, which has somewhat contributed to
the proliferation of unreviewed topics listed in the "What's cooking"
report.  Patrick Cc'ed as he helps greatly by giving a lot of reviews to
promising topics (there are many others who help by reviewing, but his
contribution is visibly the largest).

