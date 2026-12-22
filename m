Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908759;
	b=ljgdoKqhVHgJClAqwZJUENbLs1kvCqezUCIi4uLIlPM9LAG8aWr8Ko6Jgb8tpcvF4lfG
	 0mW4f2EtP5vyMkxisgowxpVVLkY8AFR7vim/xUOl84aURadnxevAPpggirvFQR+iQCi64
	 vSc5RmBVb62AkJrnkWz27LhFBCoFKFip0ThGscieIb9JriK5P7pShwf/xGClIrhA4sAyL
	 HNRc14caT29bFpYD6ZXPL7TBrAXK1GMa16kcJfslA7/4WvXdMrMA6QkQqMLtetCm6C98n
	 fykPHGccVElsSVat5xdiT0HVOJ/+S9kPtCDGwL4BXxCxfPJOHid8CRkX6wzL6WERWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908759;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UzEw1yWxEuIofW2U238293kyCLaZX9qhjYvYVYvl/74=;
	b=F9+jnjYQr9897LTOU/n3ngu/EXbWSOt5jmuYqzZHQlol+WeUjQ++CTzS4tYBPUC+ybZg
	 LWQ8+rDI0RawfLsWlnK4PTcjsLnFJbd0KnJlW0FhQTpxl2rLfqGkk3+XgfqeQ4+rrAquR
	 hNoQBxBAg/dFWl9KLl8fujVbHjIsyBnt/7sVV19cMsJtwE2+3mbGxOlEqeMFjU7oSu18J
	 glYYg0rtiO0Tz7IPEDJLEXTrPwM+bbpWyUb8gX/OmBVZ9EU4P+ngXJOwA+o9HAkTmcUC4
	 zPGKjfsMI7GB42TctCUkqW8gYjdrdoksMhpr1WHZGmDtCQBeV6u1WYDaEZwCL9vdafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="GLUmiW/x";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jQqn7SQc;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523A1606A6AF
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 03:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523A1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=GLUmiW/x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jQqn7SQc
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 93AD07A0140
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:05:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 22:05:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797908758; x=1797995158; bh=UzEw1yWxEu
	IofW2U238293kyCLaZX9qhjYvYVYvl/74=; b=GLUmiW/xRsXeHHw070a8aEFfYH
	YjpybrfwIaywNZGjZW2IJ7oGPgJGJttwpAzh8eTiLuKv0jnJyGdw6Z1EvErQfK/r
	U2Jd/sLEY+1NYLIv7YvWZ1sZblqPH2MAQjLhYpSA172j6FnwWa5Bepow4Vivg3qZ
	oOYpduKWFbcXt85scmSUliMxhAPdYfmt2FpmJtvxUt1T3ydXZ7uMKJl4lHGK9q/H
	V31WSoQ2s9FTSFVnm4MmGOBlASTpTZoBt0OF7sbhwLz24qDmumetzhEs2IX2/azw
	GrWKoxH/ha4BxWGbLR8uiJhGtFJ8JPhgXLfevQHovT0L0Etkt/pEhpGxnGKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797908758; x=1797995158; bh=UzEw1yWxEuIofW2U238293kyCLaZX9qhjYv
	YVYvl/74=; b=jQqn7SQcV1XI60EEu/3JJkHvm2EWC8hMxEP4jTeNLNpcWZhOcg6
	v4/nkGME1sQ2zSbLeVT28MXWXlS61fbzw4WEz1oCIQuhfLZcWn9PA9pvor/sbgiO
	lElhgu76ZxDq8ePysX3ywOOY/XxkTfO9s/JpvPTG93W1ABpHPzhRib9QavDWDnc4
	8jEDCnOiUj3Z/5DLQSlWN0WwV6Wlz7JoniD0D+imEwvJWYl8qjAQbcalo3krY0yp
	FpJREioTGv7KI7DBf8Hw4IUrTb1TF7gsyZvRXI6TDsVQcUkt3JqZ3KAsdiWx/xYO
	hGmY76GzPPf8ZI9MvZ1RJ/4UYjp2kKCb2gQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797908758; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BoRLvlyIsSbl2E2lJxDKZB0x/fEivp8wqL0pWO5qgOIvQlu
	AF2z4J5GGwG+ixNLeopwrQWxU+Y6tnzCm+xCPP78v7aCtZaZEvIS/sww990FV83Q
	sBzgDaNkQ24nV2xzkbwaytqwL8xK7y+I+z9MWUF0AA2qSssFI3M5nRbUrNOfpoqf
	3la6HqnXfnNS46mkxjF691MZtAE1csGlHfb68KAmH4Xb9Qy0FPD9H7nEMDcgs10p
	R0C2rEGOnEYnNxXrOOK0Eu2dSTrdTA4nsT9TVVoSMYlHzt2tx4iiefHVVOsOVzGH
	47iJLP0CaYok8lsCbIclFBX5dw9I04EYIHn2KwQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:EpaUFVEazG1bohAs5zlvSXUYl03JEvQap7esklKsaKw=:bsFiExGF6Q09T7qirOXPJEXyJI9AJoiYgVO13nt6M4s=;
X-ME-Sender: <xms:Fukpa3prboZetgtH8c67eJP92p8XjY8smRx_JzHfjn9Owz81Ch6k1A>
    <xme:Fukpaz5j2VDMVe4QD9NvyexgtZ7TUHHG1gWgnuFO2uXawb2dwakoq_EXrbl8WB0px
    vHqFjjETyrgU3ZKQD00t3xtcPbCuEEoSY-ClyME_OsyssjwHcDi4R4>
X-ME-Received: <xmr:Fukpa2fRJOjnOMYOxAP6vt0ZipD_d7aws9vIeD2dwqX0E2PubGNGfPOLmCmEd6BmO0AziqShchhDdFxShN7UKr_-e_zUj4Tanw>
X-ME-Proxy-Cause: dmFkZTGHgW/YOtRtdKUkwVbWevD1rr/ezrIwbuo57o+brcO8fxeDKd3AHtURMKbRP56gbP
    gsdz2rD8S8nzEYaDLji3iVGGYZ9Vrb6poV8hXo+P8Wdk1Lr8birnrdSwwvHH83vMw7REkR
    tuDd3kUGGy3VNPpnnyUOhAiqQNaXW6u2y046lKtbuwTLw4AL5Re3DlYysgA9E5oeZ6Pv19
    /RL62duvd7+DQV+N2BWseys8bwyyN4cu56MIeqWQ0CiTxoZKkKIL/AHClxJyLQYmq8gJzc
    mzajsu8Ry7lG0m3TjIZIKbqV74fgzi/WTeMRBd1L56QH/UXJae4k2MWugjF99jB5d7wPFw
    Zi/ALtbn8FotXKOj4ZTYn16ZYAQqtDArcfj87tNLkN7f72tEsI8bBdyGF4ksFPBBZ05+7R
    HA5dK22DJ48t2kEouDA9omSYi35QckYxd5Gyt9/PdhTuxZvRtA0t6G2Eg/9G5wWBmk7GdA
    Yns9DGAvJyRc1EWcAOI8TPet7/5CMHAc/Xwc2jHcJtMz/1Z8bjmGHR1kXGRANNl5zCQcx9
    ViB5aOfGhy0KiPH0+ZRvSrDCSbTZeOFhcWMfIbfC1r328lUsdhKFKpngPqrKzt/Vw+ZmDN
    g+U8o3MXaLZ8D0NJ/c5IqB3OIK7cmcUsNESA18J3/iQqGy1kLfChzfapzCWA
X-ME-Proxy: <xmx:Fukpaw4hc9cvQHfbVGH-PybGR9S_mh4NyYCkADv92p2jV67umEEhow>
    <xmx:Fukpa1t7VBDqrm4AppeR3xjotsDKuctjW3BHQ1JMGXeBP1LeBZks-g>
    <xmx:Fukpa4in_c6ppikrm5NOlb73Y_ofh6C2EsFabHRGqDz4OYdDJgtMaw>
    <xmx:Fukpa4rgvtvWumsD1oXu3nrZP1oG8FF-OhRpPorNJEsDHVHiivcPtA>
    <xmx:Fukpa67zJgnPiuBPeIfEjpAUqrQW5CgVtf75-4iN4_z1EkeaMZfLlFnn>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 22:05:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>,
  "brian m. carlson" <sandals@crustytoothpaste.net>,  Patrick Steinhardt
 <ps@pks.im>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 0/2] http: log retry status code and add
 http.maxTotalRetryTime
In-Reply-To: <pull.2385.git.1797876574.gitgitgadget@gmail.com> (Ravi Mistry
	via GitGitGadget's message of "Mon, 21 Dec 2026 18:09:32 +0000")
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 12:05:56 +0900
Message-ID: <xmqqcxqu2ewb.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> This follow-up to 18369fe38b (Merge branch 'rm/http-retry-improvements',
> 2026-12-06) addresses two remaining gaps when retrying HTTP status codes
> such as 429, 502, and 504:
>
>  1. Once http.retryStatusCodes enables more than 429, trace2 events no
>     longer show which status code triggered a retry.
>  2. http.maxRetryTime caps only the delay before an individual retry, so a
>     slow request that stalls before returning 502 or 504 can still be
>     retried and multiply the overall wait.
>
> Patches:
>
>  * Patch 1/2 logs the triggering HTTP status code in trace2
>    ("http/retry-status-code") alongside "http/429-retry-after" so trace2
>    consumers can distinguish 429 from configured 5xx responses.
>  * Patch 2/2 adds http.maxTotalRetryTime (and
>    GIT_HTTP_MAX_TOTAL_RETRY_TIME), defaulting to 0 (unlimited), to bound the
>    total elapsed time spent retrying a single HTTP request. Before each
>    retry, Git checks elapsed time plus the planned delay and fails
>    immediately if it exceeds the budget, without aborting an in-flight
>    request.

Both gaps follow naturally from the retry improvements in 18369fe38b,
and splitting the trace2 logging change from the total retry budget
makes each step straightforward to review.  Looks like a sensible
series.

Thanks.
