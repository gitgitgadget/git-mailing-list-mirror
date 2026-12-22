Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906360;
	b=AFfh6VXu6dYP5eDwhS1l1E6CJHiDj+iGH/ugQU5W+adijI1aom+vNXdfXPWTTJO6FxlP
	 qbqjRSiC1pv6wugAWpJop0Xiocn1YwYkLuWxZYm+2xWrfDEu+mbuZKtnJA9oFWxML1lXK
	 HOoDWMhsbnFmfXJptR9a3R66LgknMUr1/QbJL+WaiBfXTdHRiJdqwkTxS6bckjqPOliDo
	 /Uzza+A5VZGOz0Ur3u23A2pDzJdYFG9VDBMGfQ/jSmORA6lw6W3sCtwwdEi0cunTs6zWi
	 5F/e6at1mA1ChqoKeusJ8J9pHRnsXbdFgh8MDQd7u2qBSMT+nc/DXjDKNqKeZvxsMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906360;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Yr5mTKvVYXdUjNc6xoni6miMgPSDu98jHDP/9z3qLec=;
	b=poi5zZZ02AbEFDgUTuiqcCx/DhDT1vqD4GDEd/Jb5qekFYChyd9+UkVgnuKXPnYFG8DK
	 xS93LUa5V9b+ECnt04kACKHinPESqfmIZx3W4HK+fy/naGWRz27GdpE/w6sarmRJyO3Te
	 g6i2D7kJHs5/c2yqw6vRBFkMlmgdI0weJeBFumSf8yUNMqTah/BaO3hSb6j6tdbgchgOH
	 nHQKSbsaWe5Pl4rl3Hs6KDa8PevBTVh1ExI+49GMV3nYGDsdkDc94fVVPpff8iQXbmrWW
	 N6mkc4iZFinWhOFDQBm1zqviXciAEGWZqIRUIbaHakbc1BnckWwBOWgvsFxJJ87tiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="VR/rm9xS";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0V5Fnf5L;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A14E606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 02:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A14E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VR/rm9xS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0V5Fnf5L
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CBD787A0155
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:25:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 21:25:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797906358; x=1797992758; bh=Yr5mTKvVYX
	dUjNc6xoni6miMgPSDu98jHDP/9z3qLec=; b=VR/rm9xStHZFhc/I8Dst8KZiIA
	h5+bQkwiz3A9meq8+T0u93PxqHcxUutPcmsJVVQryueELVkFr6rd3FDznZyBcxAh
	OJfBu1+++rakZBEyJ4s0Kr8+yIHiQd0nbACiJfGp3qRa9If+vYqH+AtfXLWqMCLw
	mDpcPjwpFWB7S4oOVDDtaeGHmn4BU/PcgddEL6DXZUQ3XmpkVorqoUSfyq0A+ljM
	nNj7mpFgHkaq4+6v7UBB1ASgfz31zVoWHrRexANgLNu/OWWQo0sSWMEGPaP2TMkk
	hwxiH+ypOg8SOWgeeHTpsBr6SXka+EBo5comRRn29F0nJW1xmXN9MhYwXVFQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797906358; x=1797992758; bh=Yr5mTKvVYXdUjNc6xoni6miMgPSDu98jHDP
	/9z3qLec=; b=0V5Fnf5LlMtZO6fHbRllQoyAhUP5+8FeBDSe5ufoid4cP5YePwr
	zg/IFkBwhxwwG8DJp2j5SYOPqvIIiplVPZhkAEi218R48gf8uSSbVZWjAHIVwwYr
	A8kc6SMFRVnDFkQk51awqSuFY8XgcxBsT73hkibtwDJG5oZs+7pxm5BT/HYyYUYi
	XsyFg5sWMTligtsLaaB9jwGOWdpGIiwYnJ8YhLmvwJyY7EojDYr2vLPMGi1Ym4ED
	hFj64Sgg/zYxSErMc4k7ibnk5EczQ0h+Nbb4iyLugBqsR5LWTG3C+Zk2GfAy59+t
	nzCQONEQmdOOsR3o3/TL7yC+waRathDDd+A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797906358; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XLFyVGvA+7yFxuK3CN4xasP4Bn1a7+Pl6/Gas9id9FeBPk0
	kKKrQ9kkyTwHvvgwoXnRJn4Thr1/1Az9h2jf6C/WfLHekIkScK5nAWfbXXFS1ucs
	kImFdAfbgWBfskhbT6+ndSDRTZ1om2NEwbdgCgmJdkCEsM92yynxgi5DOYzsZ80q
	WZEj4omBjxS07fEjKpNDuYIBo0c8OSeaYr2mNNSyazJfofd9A9rNxvLVCdwqeTMY
	rZJIjEOO8R5N89jkQVUwT92au4je0DsOWBgTdb9u9ZrFOvX6F5BE+mnqy4vArJV4
	xRJIUSMff8xTPOUzK/JuT+1owfXaqMkta7wKqzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yOUDC88l9jNFu7YY6K27xkajRRMEKIz7FyjYlLu4Jz0=:gCsZDUNpTrxAVjQveRlIZPttToYHN/31vIrzGEDrI8o=;
X-ME-Sender: <xms:tt8pa0PAid3KQ06E-otTA6hb4ot_B1LFk_yalqVi8-wVAxByOswGWw>
    <xme:tt8pa9MS9WzYlWjcElS2YsLCZs0xl2tHrumCfTm0TuC3jntD1eqgaC36TqVO_b6AU
    8eF2lQhKUG6mWnVWw6SMeDs9S4sK4YgcTjhl4DJokbyOxHal37xOK4>
X-ME-Received: <xmr:tt8pa9hxCtO1U9FJcGBAkVteM2XwNL6tQA0-C_0Uf0vbDSxQDbu3d7Or04LufC9vDZCf9UGolltnCXIcKyFtxfS6mmPqMso-MQ>
X-ME-Proxy-Cause: dmFkZTFmP4WQE13njwzUiLCN6dodVMqznLoAb3QNmG/hbxCB0TVaGBIvVCmYEFDR4YGpLr
    C2I3bKltHUpDP/rmrcoNWrYOgowA31itOwCGTTk9vl8A3lH+UBEylm+A1HQa8KYntosZ0P
    c/yj+5QTuGJUn1XzxPGMb25Z6bnaz2xAdWmQXf0YhUWalFg3I68YUgqbTQa6S7rpdPWL5G
    dBogTY715MKG8S6wncJ6SykufrVQcTmTgAKneJP5QQ9m9VRbpTWn/JM/5fboHD6U50126g
    jS68kWMS6FlLO0/+f2DhiFb9XZsFIL9USzPv+Ckb+Iw1gU1Y0TreJnZZH3+EJ3kBLCXiXo
    z5RS98Tn+cMt+xVvDn/XAsCfhzdj3PfIu3IhScN+t0fQrc1uaBPUCOHkI0QD2BC8kMkau+
    hLIZqA6KO6ANgN590TCy4wm9JA7aiAcpgtmeuMPZy4eY9pHSQriZqqmQBPGy8gu3FUWDRJ
    5sHxPka4zs5eDgnFEuJWhs5wnHre292BYf3rOQBT0ovR+reM8YmY5EHODqHpffIKgmN1eU
    GKNbHlEUUrhEkbf/RWT3/q0uqJVukElNoXSjVU360gTP3pa95zQUCSGyxwMZKaxTAwAA2h
    L9a7r3f2gtmKGl/pZ6VUWFLYkyjLDHVW6yH5F6CVZrx1jdAxfrEtnVqvvcnw
X-ME-Proxy: <xmx:tt8payv3iQ9MZRhX37XgJG24yBA6KBUao4FTYdmKm-Z1k-eK-eVreQ>
    <xmx:tt8pa7SzJ_-yvxpIwhKxlKcDN1gffwSITpcQCD6pV9IZfMgiNvNpfQ>
    <xmx:tt8pa22bmGOR7E7yUfCrJonPmKQPiLzOlKZWklYCQrPH-Mx2ivnCkw>
    <xmx:tt8pawt39MXdRjkq1zXYWyhldOV_09J5Mu78LhQ0FbT--tYqZjZmIQ>
    <xmx:tt8pa4NsbTQyRHOa1mKvi3TSrA4IsRNr9nXQSgWcTmIR25qXalo5Uup->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 21:25:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>,
  "brian m. carlson" <sandals@crustytoothpaste.net>,  Patrick Steinhardt
 <ps@pks.im>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 1/2] http: log retryable HTTP status code in trace2
In-Reply-To: <52f6e96af83902683f0bd2845426a3c74ddebad6.1797876574.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Mon, 21 Dec 2026 18:09:33
	+0000")
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
	<52f6e96af83902683f0bd2845426a3c74ddebad6.1797876574.git.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 11:25:56 +0900
Message-ID: <xmqqld5i2gqz.fsf@gitster.g>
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

> From: Ravi Mistry <rmistry@google.com>
>
> When handling a retryable HTTP response, handle_curl_result() logs
> "http/429-retry-after" and returns HTTP_RATE_LIMITED, so the trace2
> event stream does not record which status code triggered the retry
> once multiple codes are configured via http.retryStatusCodes.
>
> Log "http/retry-status-code" alongside "http/429-retry-after" so trace2
> consumers can distinguish 429 from configured 5xx responses, including
> when http.maxRetries is 0, and cover it in t5584.
> ...
> diff --git a/http.c b/http.c
> index 7839234b30..2991d629a9 100644
> --- a/http.c
> +++ b/http.c
> @@ -2052,6 +2052,9 @@ static int handle_curl_result(struct slot_results *results)
>  	} else if (is_retryable_http_code(results->http_code)) {
>  		trace2_data_intmax("http", the_repository, "http/429-retry-after",
>  			results->retry_after);
> +		trace2_data_intmax("http", the_repository,
> +				   "http/retry-status-code",
> +				   results->http_code);
>  		return HTTP_RATE_LIMITED;
>  	} else {
>  		if (results->http_connectcode == 407)

handle_curl_result() is static in http.c and only called from
run_one_slot().  When is_retryable_http_code() matches,
results->http_code is a long in the 400..599 range, which converts
cleanly to intmax_t for trace2_data_intmax().

Emitting "http/retry-status-code" right next to "http/429-retry-after"
before http_retry_wait() or can_retry_rpc() means trace2 records the
response status even when http.maxRetries is 0 or when a POST cannot be
retried, matching the existing retry-after event.
