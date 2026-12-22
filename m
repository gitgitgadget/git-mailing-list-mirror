Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907560;
	b=mRPC7TXRBdJ7dXBZ8HHLiictOjGks+E3XA/tCZ4rmK4SKm6mMWlu1/ulUfCraaMb4/Fy
	 s/qVqDu+U3UmhMOnVgjnfL2VXpZV9oB0lo4JnFfKA4m2s/1B4QRXqNnYKt4oNaAKD6KmE
	 SDeL6dMlba/89eLMGKLbcLKaf7ghNJtIJRzGZTNvVRgmz02BtQzZn2udQI7137uqKoLP6
	 G5MGZP2HByaUnXG5vzRv5spxDboHs1OWyO6/h0IBb7L4FWqJBJaCHdpNSd8v2KOWXQVGT
	 T6Sq7QCEVhOaSD0jq2HzakyIkjXEfaKfTBqLk925UrktSJBomNr4zvIkZZSsHammMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907560;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=DZuBaEmPKsrGeH4SHTwRUAMwekKSoSPC2lrERvfLWy4=;
	b=NuZbqfmrLpBsceRUGDWFZA+cPS1Otosj6HbnK66syVRi0yfb5WghcpENlWpl73B1jKg/
	 qB57AJHnCRAqkqQ7AjxKHG9i3M04OW1kCqGfCM7ig+GCp27x0DswZ7SY5XKp1BW39+Qxp
	 v1sC9ut/gB1U9rPXlpy70FZWcBWGahi0LYsyFFAgQnB/REvJRj64VDSrBQdzKV72a3JBl
	 bHz2PRePgKIfU9O1dJhdeR4FcB1gGiEup7sa4L3U9LkxcefTWXb7rGsyfDbaGtcqSTngb
	 WxAC+f75uSmuJllPRUaVRo+IyGj/SdEG/LZ0veTtDZxLx0CFoFuFQhe2AV+ssK88RHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Rbkmbk2X;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=puUeztu4;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74D7606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 02:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Rbkmbk2X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=puUeztu4
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id EC2A71D0010B
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:45:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 21:45:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797907558; x=1797993958; bh=DZuBaEmPKs
	rGeH4SHTwRUAMwekKSoSPC2lrERvfLWy4=; b=Rbkmbk2X4AMt6++p7CjUTLv77K
	WI8V9qXMU/hX6YYNKDsjknJleMHhCLxXflOXYp1PMTap0inxvDcJuoL8K+yTY9s4
	q1aHTrH2mGwnFiCpxKFtcJCOU2WmWrnBAyQ/RRfY5TDAYFn4s+JZtDsjeYBf7yki
	YfG5mePVW+tQQ7MlRB9LlrZ+xHi39NrD8+JhlGFiZuK0T4WCsNE1XhTzfOUpvLIb
	/JyZpcSLZ8LG1TMuUvSG2KAHIAISmb6gSZmc/JgF5+H0HbgoBSIqilYeagADysUW
	ndCPh9GIY/VmeLydZcy+NjJePv4apaQe0a6w+9P0RbrlVePwaavlCCxn4jWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797907558; x=1797993958; bh=DZuBaEmPKsrGeH4SHTwRUAMwekKSoSPC2lr
	ERvfLWy4=; b=puUeztu4cS8KDTcUDcEOrZmcg/CbaDBoS+rDNLYysC4s8fw+QoN
	w3JGAqpQB/6zOZX0ctnku0lpNoaRMcd3JDwLXOFUNlD9zmEAG0IWt2QT+wkRT6eL
	cIoZrrkxD6x313+zJqxYYEgGQ5pjyl1pyJsp7UexAY8hDlVK6isYct/XCt7i+KxT
	ZNws2yKLyFxNeqMzR8FRiodiSpPmj8eV7Li8mpB41dhAcfbt1kq9U39Q/fTH5fPq
	+1hsUq4nhhbckG/bvV7bWrvsM3IfERaZQZa1oJ8LsBxTxLHX+mH/cvDQpo57WBfN
	T7pLS/jz08VFQUF132KkCeMywgUcR5zORGg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797907558; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Yzqf9EuSndAGaUboIupU7Ujik5PQwX78niHD3ssAOw/7BPL
	KGFJaH0s1eplR1D33mZJx5SJA5+DSVX0h4375zy4a6BzUbGPMDtXiQskE3D4lK0r
	nnJWn0jAx4Uh4qL6nJKpZLmcvksvzCNJX9IcIGg6nJGMisDJLj6UKGrbOdzUduJw
	agOgrVrfAjFWww8AsAXcirSknVDFcK+LG6V78vKqX98LGGADv1TnVoNpYnWT1aFg
	rtg/ZIj8Rl6THvt1CEBaCWPHCQ7FOTyrCmlc1jQ2EdNYqOiXS+mSOX8rZ+wyGhCE
	IXYfyZjRGHg/CxTWZriqGvE7n27Jjts036yrebg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ivR+I33+LVlLV8NZR87nspL5oVvfGD/J3GRQeA4/O2g=:7O1Hw5xsatwHdhNLRprTyNloNGkwR9AZU0tf/kgceSs=;
X-ME-Sender: <xms:ZuQpa3WAiW5eALrpER0UBSaky0vMmrm61u3hJJkZuPG2Dv8124dkxA>
    <xme:ZuQpax3Unnq7MlbbFQxjs0IkHrJasODi6IirE_t0AVcBaSLDIoyzgQv-0cyl5rP2L
    7P8G5y-ZDgATOMdDQlea8L2mgxAdMHjjJiHRQT2r6iAylEDASfLY18>
X-ME-Received: <xmr:ZuQpa1o6MoTCQRxVhYRWur9eAwxc1zS0b_EG4C5t3YRH1zbcNlplPJZ0su5DOrowxFXP2zSB_EF7yJvbbbZB-DZTy16xXg9vfA>
X-ME-Proxy-Cause: dmFkZTFWxMhY5RZ1MD/JPJ/IsFobhxTd2Td/jxIHSaNx+LobjpIOwrObv9f3Ic3h7gr9J8
    R9WEBgVeypl0VMJoF91j2nQqG5SFO8GYOSERNnrY5cLD++xYyCgnRTs0afwQ8Gag95PkHb
    42SNSysBiAKtpJTq3vrCJPduP9NTvMIRLn/ETahECMf5WmBV00m/uOwyVYr+ahQDJV3sLD
    P6plqdiiBa2zVyvTbk5aeveADstUZX3iQQ5iFy844vqWVsCGqAUB5Q+sgESabhEiDr5teO
    i+ymGQF3/6Qbq+12RRVJw5Y2MAnQf1FZns6GKOjZQ4v675sejxq1ftQj8BTe8W4F6rOaTJ
    Badn5CLj6f3gMydAlMR8um34vgp43Yo5TN73Tc+8Q2gJU01dmM1ZKmt+pFCiUmuUbAmw+6
    UJW8VIAXtt7cVf+TzNPTY3lb/w1lesvqZ8nghoDXckHoUkOr2iAVem/ZH8Bvz0Br5F5b/g
    WSoXQOb/HjTFns1mTJGv2mYWqtI/e1Sn9GLX+Sf4CnWM2XgAFoClU1hQuNYdCVCbcH0yLj
    u7t60TPzD9MhuZSvKWtU9RCwmYh8Xwitk6XhLInrfkjHSdcPccTI+xjtJBFR0zdbsVcQuW
    5Mjgwyo371SPR7r+frKrXZ5qdkUzq/WKsxUvVtR62IZGHC1GxSQnlzdoAu3A
X-ME-Proxy: <xmx:ZuQpa4Uid89sI33FB5hRz9H2kmgVR4wF-IauBMpWJZ-1JX72YT0aqw>
    <xmx:ZuQpawYFDs8M5Ljl50yAW_zoQIQNs0F_o6TV2dPzFdUYk3vWDJ5Kcw>
    <xmx:ZuQpa1fnUOlBoDtN7zcULgnpL8T7Zh7CD_C4L8keC1EFtqeWxJ5rcg>
    <xmx:ZuQpa60FWTE3g9htLCCm074oCnm0kIYhxmcIEJBkXkRiJ28dvNIi2w>
    <xmx:ZuQpa03Idyxf50T42lO8nmA-MgzKYB4C-JhWIru1Q2FkupvJHQ4hXZrs>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 21:45:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>,
  "brian m. carlson" <sandals@crustytoothpaste.net>,  Patrick Steinhardt
 <ps@pks.im>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 2/2] http: add http.maxTotalRetryTime config option
In-Reply-To: <2070c150afa9adfbf4c83a4cd7f2dd68a16a038b.1797876574.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Mon, 21 Dec 2026 18:09:34
	+0000")
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
	<2070c150afa9adfbf4c83a4cd7f2dd68a16a038b.1797876574.git.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 11:45:56 +0900
Message-ID: <xmqqh5g62ftn.fsf@gitster.g>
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
> http.maxRetryTime caps only the delay before a single retry, not time
> spent waiting on a slow failed attempt or across multiple retries. When
> a request stalls before returning 502 or 504, retrying it can multiply
> the wait even when http.maxRetryTime is small.
>
> Add http.maxTotalRetryTime (and GIT_HTTP_MAX_TOTAL_RETRY_TIME),
> defaulting to 0 (unlimited), to bound total elapsed time spent retrying
> a single HTTP request from the start of the initial attempt (excluding
> initial reactive 401 authentication). Before each retry, compare elapsed
> time plus the planned delay against the budget; if exceeded, fail
> immediately rather than clamping backoff, log
> "exceeds-max-total-retry-time" under "http/429-error", and stop retrying
> without aborting in-flight requests.

This design fits cleanly alongside http.maxRetryTime and avoids letting
slow 502/504 responses multiply waits across retries.

>  http.maxRetryTime::
>  	Maximum time in seconds to wait for a single retry attempt when
> @@ -380,8 +380,20 @@ http.maxRetryTime::
>  	capped at this maximum rather than causing an immediate failure.
>  	Default is 300 seconds (5 minutes).
>  	Can be overridden by the `GIT_HTTP_MAX_RETRY_TIME` environment
> -	variable. See also `http.retryAfter`, `http.maxRetries`, and
> -	`http.retryStatusCodes`.
> +	variable. See also `http.retryAfter`, `http.maxRetries`,
> +	`http.maxTotalRetryTime`, and `http.retryStatusCodes`.
> +


> +http.maxTotalRetryTime::
> +	Maximum total time in seconds to spend retrying a single HTTP request,
> +	measured from the start of the initial attempt, before giving up on a
> +	retryable HTTP status code. Before each retry, Git checks the elapsed

The commit message notes that initial reactive 401 authentication is
excluded from this timer, which may be worth a parenthetical mention
here too.


> @@ -2536,6 +2546,26 @@ int http_retry_wait(long http_code, long slot_retry_after, size_t attempt)
>  	retry_delay = handle_rate_limit_retry(slot_retry_after, attempt);
>  	if (retry_delay < 0)
>  		return -1;
> +	if (http_max_total_retry_time > 0) {
> +		uint64_t now = getnanotime();
> +		uint64_t elapsed_ns = now > start_ns ? now - start_ns : 0;
> +		/* Round up so fractional seconds count against the budget. */
> +		uint64_t elapsed_sec = elapsed_ns / 1000000000ULL +
> +				       !!(elapsed_ns % 1000000000ULL);
> +		uint64_t budget_sec = (uint64_t)http_max_total_retry_time;
> +
> +		if (elapsed_sec > budget_sec ||
> +		    (uint64_t)retry_delay > budget_sec - elapsed_sec) {

The integer ceiling arithmetic is exact here.

Because both budget_sec and retry_delay are whole seconds, rounding
elapsed_ns up to elapsed_sec makes the test equivalent to checking
whether elapsed_ns + retry_delay * 1e9 exceeds budget_sec * 1e9.

The short-circuit check on "elapsed_sec > budget_sec" prevents unsigned
underflow in budget_sec - elapsed_sec.

> +			error(Q_("retry would exceed http.maxTotalRetryTime (%ld second)",
> +				 "retry would exceed http.maxTotalRetryTime (%ld seconds)",
> +				 http_max_total_retry_time),
> +			      http_max_total_retry_time);

Using Q_() here gives translators proper plural handling, and in
http_request_recoverable() returning -1 while attempt is still within
http.maxRetries causes it to return HTTP_ERROR rather than reporting a
misleading "rate limited, please try again" message.

> -		if (ret == HTTP_REAUTH)
> +		if (ret == HTTP_REAUTH) {
>  			http_reauth_prepare(1);
> +			if (!attempt)
> +				retry_start = getnanotime();
> +		}

Resetting retry_start only when !attempt is a nice touch.  An initial
401 prompt via GIT_ASKPASS does not eat into the retry budget, whereas a
401 encountered after a retry delay has already started will not reset
the clock.


> diff --git a/remote-curl.c b/remote-curl.c
> index 7e5917493d..a4908e2c20 100644
> --- a/remote-curl.c
> +++ b/remote-curl.c
> @@ -22,6 +22,7 @@
>  #include "setup.h"
>  #include "protocol.h"
>  #include "quote.h"
> +#include "trace.h"
>  #include "trace2.h"
>  #include "transport.h"
>  #include "url.h"
> @@ -924,6 +925,7 @@ static int post_rpc(struct rpc_state *rpc, int stateless_connect, int flush_rece
>  	int needs_100_continue = 0;
>  	int can_retry = can_retry_rpc(rpc);
>  	size_t attempt = 0;
> +	uint64_t retry_start;
>  	struct rpc_in_data rpc_in_data;
>  
>  	/* Try to load the entire request, if we can fit it into the

http_request_recoverable() and the probe_rpc() and small-request loops
in post_rpc() are the only call sites of http_retry_wait().  Setting
retry_start after reading from rpc->out ensures waiting on the local
helper does not count against the HTTP retry budget, and each post_rpc()
call bounds a single HTTP request.
