Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898012;
	b=DL7fz5UenNOb9Fx9tyko50KWAkkrPLU9+Ek1iFrm398C/AfMlqJTwRlUqewDsHTrABll
	 2uT4c/AxXTCN2itDGeH8NFQw7wMh8pLYn4pijjX4u+u6pztsufn3EMtnHzfPQSpkzQpqz
	 mFQgE4RQrnU1ZfYeb/omeQtlHMNuUKhKwiTJxJEUSw3tRH9dvcF+yatAd9kvPqkYMrm0w
	 n+WYbWMRKEIzErr24P40R+FRMeiEMi6uIFNvoBfKDnzKeLJjXfVATpaK8dxKabXIlNlrV
	 xudkF599eTy68EzALm4lvade3g3UcH6ZC+u2X7BNUvUJkqXvXcJR7L2LROwIvByO2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898012;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=wdQbLJZRX1pCpbmjzIVwOxiMZTDVbugtsNQVielpETQ=;
	b=13DOwPH+3eg1dUaSkJSAYPy3UJYVg7qp2949zEC46YG0k7iDKQHI3F2bzkdqP3BI01BV
	 nJgxVHAw3X4YAP21+oTLjJ2TFejtbTOOJobOyVChAl0PfW/raoHDNDaKEqZTfO5GpQ6hT
	 GJLxP6xCyOypExETLI9Dl4Itt7NEX6lxKiB7YmiwHiy7XZodmABdobMBi4O5mjdjphg5I
	 OynGAUnIyYFuzLW9R2A0OdMlKc9cNnsS2dhbZN+q9JPD9sNY6Xcqm3u2buWSsX/3u36OL
	 wIRkiScfnYOhrmkEIu/2uZM+gaPF8q/XKuUJtILvxMDBPhUFDO0JcccEH/FhK27tbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UgoHBivc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cqP8EWln;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5253606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5253606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UgoHBivc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cqP8EWln
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id F2C1B1D00218
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 19:06:50 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 19:06:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797898010; x=1797984410; bh=wdQbLJZRX1
	pCpbmjzIVwOxiMZTDVbugtsNQVielpETQ=; b=UgoHBivcbO4HP3Z/Phxkdm3vZO
	Kx4yqEIzPkznwMZDFzQkc6xYXX/tE42rAs+Ew5tpIslc/enncu7IuXSMXuSHwI76
	gUiD/y2zm9Ek/IYD5Z1F0o2WVeS7283dphRy4LsJtnxt+Ux6ySy+ITfHBYxFOHnp
	9mRBA2uDy9eRIg36bsLruk/w5JD0mWgxQl/Ex5uhaW3dks0G5VvQZrOA4HkntTCr
	xWIF2PtoVqbE4rZfYFXJZaWd0GjVVUFzZLd0Tpaw54NoCM6eaFhPazSLlslDzLLv
	GmhxTVbKBXMHQtHcqL3LCcjXJUmwK0lTyEVYeWMPz4/6DJkJdTZ5Jz0qkCDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797898010; x=1797984410; bh=wdQbLJZRX1pCpbmjzIVwOxiMZTDVbugtsNQ
	VielpETQ=; b=cqP8EWlnlTKJCJJ2cmMnWauQ0KYQ0A9IjamiH/Rn5gOFcB3CF5T
	gLOeXQxHGzlGq4ZuDCAjOeQFck1hyfMTHl4nt4W8E+lBYGPTa4GCpHOcpvU+s+gq
	NoqHTnXZZaW/jJdao2BHinjgR5w+H6n/65Mfnu/maweDwCb05YTK2Uaq/c1XEtsZ
	7n2f5Sfq1U0nBmFGxMNZ8WyhV49UfGaJYgQYw0sM5qVBSeW9mfcpp2AEr3AyheII
	UyovrRy5W1tXusymmMWR7enBKkUco/DxROVSk2p6nODWaxIxZCtKp+JAAH9Co6xH
	oI2E4BjYGUBDf6sa1llVsGYbGovzxZTy1Mw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797898010; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sOusSI9xH972VkzX0U4V4KjCT5s1os/Ia3UUo/Ow9LHaCQ0
	obIbZAH93vZAQcHD1wqFSfX7IZyiWs5OiqoYPRPvwG6nQeK+oGN/FMtWftGMXJ4t
	647DQHDfVfyCNUvwJgs3y4tEuY1zV9kGaCJJxLmkRfYFSxHBvKLJFA9pLEadVuqq
	U3291zmvY2IaONo3W2mWe8qNaokUn8O3B83xYXgZIfEsrQtVjXjG8cePiVye/Zeu
	8J4JCeXlKkg9A+U+Zu2PfjnUaQCvQuYqgjk0IGDD4ikc7jr34+uJy1h94kk9ZVBL
	b411J6yc8OMOXDV0GncYPr+5fsvc1YxCx5eBtVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:u4ASPP4GdBfjPfLe34xxfZ1HE7xpjZ8eQ/ovCQdqItM=:CA2eL0+wlwOimZiG2zPWwo1efIjMqFXg+zlgMe2/Csc=;
X-ME-Sender: <xms:Gr8pa7ACBuWaM49W0mCvziTEvXuaLx4QTiR52Cr250ycVUo3r5GKpw>
    <xme:Gr8pa4YrZh9c1wTcCzxGY1-ox7b8C3vk67TzLXSOejN5u1K6b1z3rxbPlQDdOX5uk
    VaImmsfg9kcnp-Y_-SlHPRCcJ8phA0RTjYiSz8Z5dms7dZa9hW_Vw>
X-ME-Received: <xmr:Gr8pa-5-NSBn5MFsJVqaosI2tO7PHYuKdSrXlUmKxx_lgUiUdxdjY46W9Nks1HAyD_zVlNl08IbsOn96Xgy6k2qPtkU54kdprA>
X-ME-Proxy-Cause: dmFkZTE7/b0Ne6xzQoR9NCF8mh+uU0HjPMGWW2FwzAOwMEP1FfUZJNg33/VDw9JeXMx4Q+
    IUmGd71Vx9u0k7qjKXczHahukZYsl/e0rfqFa3inotlmiucxrKnB5A+gQTrt7TDR//qzD2
    +hlvTDnEBBWSfqQP69nak1mcc1h85RGXroP6EhQYFq2Fx2fQLpthwNV8BS56N8AlNe6nTJ
    smNFfEIDEzr9yLOKnXyxzNvFACx7NIHQtyFukdD878FCditYLLzQRy7vSjzNOHrJM7DY5y
    WWOKuae+xB2mg2HAODCvNBywMfKY3PLrc6JqCwSt91C7zzHP85X5kZ7nrxrPBYtdGWVhcM
    HkeHVu8AiZdSOuL+xoLN5x+XLolNx8wT19NU/Em4Pxi+wlN25koreiP6Hp85WPSZgNHCcp
    PXCUKII5UQF87ltULWW1e5vlmXTyrqwqExBHD5JTEjzbl+qKQ+LBBeYHDswdcZjnRiZHo7
    1EGcAHTM/wOMembazTaLJJFjQ6QMw1/SuX891UvD8R8mvSAiNGS2S0NGAtXCBIg5GfgVAK
    p/FJ4TBOvbb6jGQDuX63ilyyr7e/RIb8APdB2Sk9X4BBrC6VAmRMAeXBvSoDkeL6zEFIqC
    uuoOrC5cJHJrzqGj+S8WzQJu9U5SGKVyLuXmycuvqmH6STPHfEKiASH7UzmA
X-ME-Proxy: <xmx:Gr8pa5YJ2rPJ2PxUHYq1QN2Ivfzs4SS7OH7HjPrADamMKhU1-uwrZg>
    <xmx:Gr8pa9iV0JdzrCrXqlNy80Hs6dBnlBKBvTHmBV45ST9sRUFmzrZtWg>
    <xmx:Gr8pa682jIG66H2Hdmr7qBo0qsQtWK0cScw9kgm7_TRpArCqCoWWmA>
    <xmx:Gr8pa4rKYaOr9nqCqGOqbGxQjCK4y_QcOpPOegpgCOec_DRsG8Q9eQ>
    <xmx:Gr8pazyqIM-rjOttU7xxv-KNhZ7OE6E8egnak4a9-Fv_b-peBe6Sm91s>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 19:06:49 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Miklos Vajna <vmiklos@collabora.com>
Cc: szeder.dev@gmail.com,  ps@pks.im,  git@vger.kernel.org
Subject: Re: [PATCH v2] log: fix -m --follow=merges losing the history of
 later parents
In-Reply-To: <aylV6Yvin4gLAaf_@collabora.com> (Miklos Vajna's message of "Mon,
	21 Dec 2026 17:38:01 +0100")
References: <ayWfKQ3s99bHtJGo@collabora.com> <xmqqjyl6p8ft.fsf@gitster.g>
	<aylV6Yvin4gLAaf_@collabora.com>
Date: Tue, 22 Dec 2026 09:06:48 +0900
Message-ID: <xmqqbj6e6uw7.fsf@gitster.g>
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

Miklos Vajna <vmiklos@collabora.com> writes:

> Hi Junio,
>
> On Sat, Dec 19, 2026 at 06:47:50AM +0900, Junio C Hamano <gitster@pobox.com> wrote:
>> > Indeed. I've moved this check to set_pathspec_to_single_path() so all
>> > callers benefit.
>> 
>> Nice.  This explanation and the actual change since the previous lound
>> is probably a strong sign that I am talking to a human? ;-)
>
> Yes, probably it was too long ago, commit 1c7b76be7d (Build in merge,
> 2008-07-07) was also my fault.

Ah, no, I didn't question that you do exist ;-)

The thing is, people's appetite changes over time.

I wouldn't be surprised if a person who once was very much interested in
learning and improving our system and made valuable contributions
now finds it more interesting to learn to use AI tools on various
projects, and is in the process of trying the output from their
AI tools out on us.

My "strong sign" was a reference to the lack of apparent "slop"-piness
in what I saw in the message I was responding to.

Thanks.

