Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821287;
	b=mK8LyXc49NkOkhUJ66DAUNiseJmo7JPmj8Tcbgxr3BCR7VYXfDXwkOBAY5VQoqtww9bU
	 iCzb4n/HTGK2AOa/Vt0l3rSwlq+IGQbSNSwB6ueZj0Zm2MRNDi2K+VzsSXGotTX9vASrH
	 ZfCvjDHS9zb4sAsNbpWFXqHbep3CpjYMgndTbdYiMUTjf1ggoWWfv0Q1Vp2L/Plm98ygT
	 7uLpqOr0PuHpTTHjzfCT0i/zqnIOMCJbExjIwmLM1UnlOabOQRC1s+Z+f3+AUbvE3VoY7
	 POYothia1Yd1EHXsnMkmxul0/pnqrz8Gza6DbsK+mAXgCE5U4uHPv5PAe+O49GGQ4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=GDjJCi341rSY0+/0YXe7U+xmnm6ydlBFOaRPwhrIL5k=;
	b=XNwdHS+I3lpYnJc1z/a5pUALLfiukJZK4nz1/krGiha468kBRGs8X45B+nRyDuj2EkMA
	 AYsl39aFuQ12UwEJaW1ccwUUntaHVCjoJI/GoxltWtYlRq7vRlFmRhv6XjIN6Dm3r48cj
	 pJqMz8F1jcq1rICcJgdReTNEXc4CPxwnUNEzsBxJsEKmLmVbOQj9g7IXUraaZNKYwEepV
	 iIRxEYzKU2P//mgdp2g1e6RJ189BzQLPvtiT8YkAu4Oyb/zR2aU+h3UmcP2/DglR0yC7M
	 Kn0LIIUNQylKNX3M0LjDKoyTvTC1kId/+QAZdXBhVty7HyyoDhP0k10d8DJLd2b0aJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Jq5LrbBS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki6ta885;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB24D606A332
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB24D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Jq5LrbBS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki6ta885
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 184041D000F4
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:48:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 20 Dec 2026 21:48:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797821285; x=1797907685; bh=GDjJCi341r
	SY0+/0YXe7U+xmnm6ydlBFOaRPwhrIL5k=; b=Jq5LrbBSb4MmXF5ylgDfSWJb4O
	zMXbE+AA0+HFqlBwT1YaYBp2z8ZQBV8uiPRJhuyxXrLkPYeoL84QaqKjfIj8rEO2
	q2BH93o8hf0lefgr/ZDorvqRGfcms9qSOFj6DCmI/mw3BLi2AxW7oZXL60Y2XKzN
	xwOB1VtZimycmUkiwGFl2EXQDTlPNU0I3mPKhBeTkKVQuOuH9Qhe+kzGJnVB42vo
	oD1z58PJ/zWuLthGDnelacWvl3Sdx8QhCb/Xu54VZtvGHfds1wq1XiswAYMkbagl
	VJfDRjMhoqb/P714bWSn+7mHT2cWfXtnXQFsVjLd5l+VPBrDEIMHbjjWGgzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797821285; x=1797907685; bh=GDjJCi341rSY0+/0YXe7U+xmnm6ydlBFOaR
	PwhrIL5k=; b=Ki6ta8858wtuxcVxespiakSmt9GFGqnC0DjnehX7q78TQBCY53f
	SIeZ/miusYqgyC6fSvG3juyxXnKb0EL/I1l3hxmpwdqcIcW03NsIsRPpF0IcHXfG
	28+D5/TDeCVlqWv6NViO4H3le48B1agzOEp7CeVJHFckgMp7qVFhBzOaqk8b+Bwr
	SuDJgoteLiWe5wj+C5Bp+Nqq+AHssVqMEnmI3jjjwj7+ZOBcZZFQRwoDtUI9pwxp
	R4GWgAkOKe01IVVhjdVPZKAmRIlC/ckCRZRtp3scN3LvC3/jH3Kaxs19+qv08XGR
	0oUUf+2YgQS8AujeRc3dCtJGe8U7PZEKE8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797821285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QdMxDp3/tJbnz507DEeR94W5yzx3IwbDjJX2e7XfYqDWKEH
	SC8klsMBbqhqPYPFlAmj38UAnYjZNKm+UgP1u+OQkyr6xk0w2oeN04wdYN3l8LkM
	2wNHzbfKoOYVcvUJZ1R1hEVZ3xjzTN8JpIgZwSb/IXxQUIWojGpQb52jOiyeEZ1X
	orCCUmsnElMFdP+CTwNsV7mxiYgU9dO13EW7dpCLWlVRVyzlGQaZN6UtSW5XY4gQ
	S191KV51VAJs9HGvW57GiWBh2IGIzC2Kme4kQQRsYNy8OtTpLOckDDSi75KRxe53
	D1iAphVuyUyPGgqW4vpabfXeTYcXYECL3AhDv9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yQmB0yzAJWovWg0MPqDdyDAmdr5+JCQRuIURV3v5qUI=:Ww5/ck0E9VP0ySZmLLl59ij7XSksthh3TYx/HfmgchQ=;
X-ME-Sender: <xms:ZZMoazlw3MSARcOD7ARp9TaU3gsZB35K2TXXBNZlylfXD8UUk8Jnww>
    <xme:ZZMoa175o0-b-n-6qwvf0BaoG4Ldhw8oNggemfqwkzJ8Tl1P6j8l8B8El9cRuJsAO
    k24RLklQQXLnnedkBc2f0_5skpMOLv6dybOPZX7nwjEIV3ZPVBI62s>
X-ME-Received: <xmr:ZZMoa_1eEDW1eFxPuNY4sNpgeoN3TEC9UxNeR5iq6oG4U8ILSzWnGBQlUTQZJkfHes8frxEYbfMlFAdefwcZ_9-ypev-_XykfA>
X-ME-Proxy-Cause: dmFkZTE9SboZCjQbUH2RBf/EGsvVmHYfmeF/A4NAEl8MfJ58MJpUHTRdiao7bq7cGl/Pqk
    zPR65YAdYITXF6J/9TxpQEESGZH/Z4r1Mdl/u8m2to03jQhol75MqcTF64z9NQFxSpmpqI
    tomEmCXQqdq2Clc+iTOVBB6Uh1Ro/3FIwlUnISbkAIpS0aGNbT+IWCTK+RS1VOfldT7Q9s
    y8CpuFlr0PP/bVoWaAbRO1bSHOiWBLYpp5mCwSLsf1WttxBIp6aFQn7bkwn4oNwohM9TRy
    /+y6MRqt6GtCqrB1GEgW1t4XI91EN8JJJywIqA99b6j30Otb2v1j4c7BhJlLFESWVZivKr
    O0DKkFhJeNBqGJzxNQbkV2Mvtk44rG3tWVn6mMgoxPREM4Kpir18mouxAiSz4fKItI97FJ
    grJuLBMAV0ke7VPV/aXERQjedWbgB++gaBuQhY7Q4cznUedYkyLH6q5INK7IaTFJsGM55J
    EpwHbd8gbO4J/i4Kv3kEwm9CDc+jBs+312sIsQG6/BirA/AZER/JMA8oH0bgmO9du13Egf
    I5UezCDR78SNtmYsLUWFXQS12kr73DBGF22thgqKGDubaru8vJ6XPKq61dhxUjhYiA0U5c
    7rYRFLvQ2rshyUk+aFSoGh9fF1gIQ67H2fKmMqDjGaio3Mx1auLeotuSbbIA
X-ME-Proxy: <xmx:ZZMoa4HddLntKHK6fzDx_9QKJdnMRaHXnlSej9YcRvjw_EZJru91sQ>
    <xmx:ZZMoa2jE7i5Yp4Il_tsIAj8joljrOtG0rLzZNzR-ZuC2cx_jvgGhaQ>
    <xmx:ZZMoazAOt6BNVsVwfMxZc_fL4HTAjgpn61uBTnMsG6GO3-5GUPCbnQ>
    <xmx:ZZMoawR7sxv5IjZ_inrAdtp46c9ZVpunXPWKDfN8LiDNUMF_4X-pmA>
    <xmx:ZZMoa5w1mAI7ynOW3d9um8hu6Obeg0qj6LVWe56azniLXxwtXq9lDUB4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 21:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elijah Newren <newren@gmail.com>
Cc: Patrick =?utf-8?Q?L=C3=BChne?= via GitGitGadget
 <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Derrick Stolee <stolee@gmail.com>,  Patrick
 Steinhardt <ps@pks.im>,  Taylor Blau <me@ttaylorr.com>,  Patrick
 =?utf-8?Q?L=C3=BChne?=
 <patrick@luehne.de>
Subject: Re: [PATCH v2 2/2] commit-graph: =?utf-8?Q?don=E2=80=99t?= write
 stale parent positions
 when merging layers
In-Reply-To: <CABPp-BHyhsRaqLXS=8+vPu4LrcMrnb+NkP=TBKAfBxsSum33=g@mail.gmail.com>
	(Elijah Newren's message of "Sat, 19 Dec 2026 20:24:28 -0800")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
	<54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
	<xmqqcxqxlszi.fsf@gitster.g>
	<CABPp-BHyhsRaqLXS=8+vPu4LrcMrnb+NkP=TBKAfBxsSum33=g@mail.gmail.com>
Date: Mon, 21 Dec 2026 11:48:03 +0900
Message-ID: <xmqq1p7bqrh8.fsf@gitster.g>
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

Elijah Newren <newren@gmail.com> writes:

>> OK.  I didn't see anything dubious in the patch, but can others validate
>> that everything brought up in the discussion for the previous iteration
>> is now covered?
>
> I went back through the v1 thread; as far as I can tell, everything
> raised there is either addressed in v2 or was resolved in discussion:
>
>  - OID ordering (Patrick S.): kept 'sort -c' by agreement; string
>    comparison in 'test' only became POSIX in 2024. [1]
>
>  - Test setup (Patrick S.): kept it as-is; checking for the exact
>    missing-parent error catches a setup that no longer hits it. [1, 2]
>
>  - Tests with the fix (Patrick S., Stolee): squashed the three
>    wrong-parent tests into 2/2.
>
>  - Log and comments (Patrick S., Junio): command lines are quoted,
>    and 2/2 extends the test helper comment instead of rewriting it.
>
>  - Wrong parent (Patrick S.): 2/2 explains that the stale position
>    names whatever commit now occupies it, or is invalid if past the
>    end of the chain. The author confirmed this happens when the merge
>    drops a parent whose object it can't look up. [3]
>
>  - Range check (Patrick S.): moved into find_commit_pos_in_graph();
>    out-of-range cached positions fall back to an OID lookup.
>
>  - Global slab (Patrick S.): a NEEDSWORK records the per-graph refactor
>    as follow-up work.
>
>  - Release timing (Elijah): the v2 cover says this isn't a 2.98
>    regression and doesn't need fast-tracking.
>
> [1] <ayJSNXnaHu23rkcO@pks.im>
> [2] <32b59c43-c20e-4f15-8e30-f3e791af0960@luehne.de>
> [3] <ffcd02a4-35be-4161-be18-c578560988f5@luehne.de>


Thanks.
