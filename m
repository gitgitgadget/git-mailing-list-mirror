Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997167;
	b=FiHn6opE+US28SEhJ0FOOHm2koMyqZCA/7PsQ9KJLz1XQl0B+CoExPfpx9Zbfyyuhn1i
	 72eQS+CMzB0L68ZaeBAjP76KzWCdZAdLIw81aA/yXmUDNyXHTa0pJCWaHqhn31SLICARm
	 sH8PTYuGFKWuHLZbBcrncLPhFCsQBcDmBbYz/UCC+RZ6lbHuwYU4+NdiWlE8spf7gYE0z
	 wQ7ru/ZIxmires27mSp8nKG7nWiLizI1Y3+ATyioQBxe+ae0qhEbwfEJar+zwk/Pv8wLY
	 5aRamZGVfAiXA81qkI9illSOZRPQx61A+rRlBipDPuY9ZJH9wRiyoZaqm+EySlucSjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997167;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=G3JTHz0FEuBPdbXlwo63ClPJNWdXMDWNHZEA7XYiU2c=;
	b=DU1q3XyLj2v2lg3NWldY8S930e46eRdGzEKPKqP6x63mfeDQlS4wuGK0mjsG80rnF1Tk
	 LiqT4PwqYZYLWBEmVysTWpsh5Bx7oqpi4nMAsNj8UoOH0VicmXeaBCYgufd2xe3JFNRtv
	 bFBwB8GRukPOD6pXpA5ILm1J3GhuJrkJFW6e+LYcDs8WcHks4iuJzzONfoiP68LsFNiNm
	 cyTo0XFpGG5T/cRZHRFXFPyEKJzUfzfKi4T8SRu+SDJleH7yERZuibunFf6qHsfS1w1Vl
	 7rxabpnQev0BpKHJRZIdr80TtJi0SjA89a2ms+XDaE8tEQXD9P8f9TPs3wwFaj7CNWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ZEd4esji;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="4DIm/ixf";
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0A9606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 03:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ZEd4esji;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=4DIm/ixf
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 61A3D14002D3
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:39:26 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Tue, 22 Dec 2026 22:39:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797997166; x=1798083566; bh=G3JTHz0FEu
	BPdbXlwo63ClPJNWdXMDWNHZEA7XYiU2c=; b=ZEd4esjif+DXfiyhCCuWXRAJVc
	7QPFv60jBZSCZnIXTfyx6o/eu8HHTU98BhH/JlXY8M2z8yZ1WsVNa/AnZHc1jE+6
	c8jM4PQ93EiN8FZG8iNXDjnBNJDM0ZmA1GY8JR+ORxWvOpn1S0XBr0ShzswPSQmu
	atPQClgVWsgS+K1kQN5fn5frVp1RY69QT8JZ7aB2G0XYomzP25VPl+3/IVXnBCJe
	rC+SJ4aQb5Kbw85iKvyvSBRLGhQcrNYD/p16dIB1d4Tdj3SVP9YjSe88iJTKDvi8
	as1XnIdbq3LNBVbXtCpJ8ZegNXSrAZF/wwojCVRY4Cmx4phbN5aXuS3lRueA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797997166; x=1798083566; bh=G3JTHz0FEuBPdbXlwo63ClPJNWdXMDWNHZE
	A7XYiU2c=; b=4DIm/ixfTdU49aUvBPOjMsH+LKUwsqu4h5k7TDbi2FifbPPHNOv
	Yhue71LJGGVwYs/9ZhO1EoiLSf+QXejHYOp7wIvzF/rSGKjinaIM1+5HX+IEgG+a
	JTzKfv3Y6epbAflgsF/XyBxHzrfxkscHVKGV64UmCeqzKIyYmI8+9xFZTdyXrwuC
	qiPYoeqgLsAfjbkurdHGhKJCf4Hla9kPr+VuQyS5NWWrTPCCz5shKl4EuQJx4cie
	DIb4QwQOvyKOwNG1vDJknIPvf1HZeyKU9j5XEOz4pLw5zHA7NJTDD4ow2vnLE3Qj
	IXwZGztXIP3ko/4ktYUpk6vTT6tEUwfs7Wg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797997166; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gY6Vz4nNNoGW/OpCO4cdTaHldPnt0i2DcFtiou+hyUVq/FV
	jX9mU6Gl7hERXuZfXFONUFDsSD1RPl6C5J2A8zw3ud92d5v0ekYMjGOwy41m5de0
	/SVj/d91rxzd8Y2jEGdH2dseq9U4QZRp1zWb6d8FRDGRtsreO+5mSX+qTGl/ecfP
	rAFQG2A0mm3jiE/K2qDkZy7Qk9hPytql47r91Vko9mdvMe6tf/K+N976NdLSkL2P
	4IfwX4ac63QFAMH3JNMOTBfZj790HHs23KLyRgKdF/coKCpjzjPbKmb848OPBlyQ
	Pf4TCueUFkBa7XG5LEelHG5wwIlk4Se0DHGf3PA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:je4gwC+s0ATZVaa4owNQkuYOFg12SJ9fSUHxkk36alc=:DD4pA4V0A+eoPMeaTthWFSis7t96kq03t4i2GkNEvLo=;
X-ME-Sender: <xms:bkIraxA1vaq3EVkfePCIDr7IVDjPEIoP7vcoRSYmnTzpnFZsUXcNMg>
    <xme:bkIra2beKJbUf77yZlvVjsdmJ7yU0O6fOwAYa5FI_sdaN3FtEa_4Eyfo9FTInI_2o
    41iVR7f2IiSghv_ZyfdQwwAmu-LYzfCguPSeLN_-i5UU0VG-mE6zpQ>
X-ME-Received: <xmr:bkIra07oUMQ8s3lSh6u8Y6JVoElo7-llmK9XTg3Ubx6MGSkKe8ky_DT3iRnMvDIRCrjQxW5qpLHOR4xsI4Aa_XE8tarJ7pBqTw>
X-ME-Proxy-Cause: dmFkZTE9/IHsHbfM7IZdQeFpS60zcU/GQtE8SqSR4RRWyIi+oY08HP612iVcup7I4rnspF
    Us1I42csIBilJl1E/Zn0vJiPLOyPyJEhGqTEmp9szhaaqNiQUXm+3gO24WG/YzEHfrab2l
    mKgkdSTwxT5+CuRRqLrw8DJZDK/oTZ4Fzoy+HUNS5zknz8zi0bEZOCiPXiQqm1YBQNdzwX
    GUuF6wloYCRd5WVbV1unOAAit71EZNc3TQKzEhMMw2AlBUvPaD1kiVtvqpvS70nZh2oghQ
    oLPPANEpY57KgDJNEWqfdxduppumTBcpp5ZZgRwhHESejIEGuP1aAB1LRwVYVEfxlARMcS
    07nMffriPjuAcgJLQAIiwEeJnNjvfUBGjOkFWqaXHZVUQ6fHXcRkTsb69C+Mvtrqc6koIP
    +CE0lLZAus6LdRP7nhdGhi47fN8EvvgzDIeXP+bjGNKIL9aGJgB/fPumXS6GK2e6l0jnW2
    VeQv4C/IxmHfJ1gUXFDWERvKUGJ1V6ESMKSEhsn2117+DvP0X0kQnLTCp5zjsp1QsPbSQP
    iPfQzVcQJKCjCHzNC/H124Lb6tlm0p3H5AuKRtLiZzrB+kVqZFtk5nDJLzofT/wUG59C+Z
    A1oTB3MFLu4sIRzmtUipq66nfy7ecY0t3XV210HZbxRjoRHJhxCsKYsFARxw
X-ME-Proxy: <xmx:bkIra3Ynsph_WSxnauhy8e74JMoyBcVXdp4-j6bdlFaQT2iQEwRulA>
    <xmx:bkIraziOLP3p6ha99WrEllmw-EgiDF3ngabXuqe2X2XXEhwTyRdlnw>
    <xmx:bkIra483W4Mlgl3USxBa75lgYHi5YMWD0GZywklDW4o2Y0930CpZzQ>
    <xmx:bkIra-ppznG5SuJIupDGQJq7yKgE4rBpHN_c7Yf9OTMRAhrzp_yGCQ>
    <xmx:bkIra-01alniHjkaWOOZLJXb62G_x6f4mpPOykAUqekIP-DoPbIq0dM6>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:39:25 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kristofer Karlsson <krka@spotify.com>
Cc: git@vger.kernel.org,  Linus Torvalds <torvalds@linux-foundation.org>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] describe: count the distance correctly when commit
 dates are skewed
In-Reply-To: <CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
	(Kristofer Karlsson's message of "Tue, 8 Dec 2026 09:54:29 +0100")
References: <20261031065525.19883-2-torvalds@kernel.org>
	<auiGP4XhObUzC9vD@pks.im>
	<CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
	<aumKXUS7_x0i7ZU1@pks.im> <xmqq5wyd4epv.fsf@gitster.g>
	<xmqqo6awzgk2.fsf@gitster.g>
	<CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
Date: Wed, 23 Dec 2026 12:39:24 +0900
Message-ID: <xmqqtsk4k6mr.fsf@gitster.g>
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

Kristofer Karlsson <krka@spotify.com> writes:

> I think this is a bug -- we can't have a git option here...
>
>>   test_expect_${outcome} "describe $describe_opts" '
>> + $env_override \
>>   git ${indir:+ -C "$indir"} describe $describe_opts >raw &&
>
> ... because then this expands to "-c core.commitGraph=false git",
> which fails with "-c: not found", so describe is never actually
> run.
> ...
> the same as one that gives the wrong answer.  I am experimenting
> with some type of way to improve that, will send as a separate
> topic if I get anywhere.

Did anything happen since this exchange?

Thanks.
