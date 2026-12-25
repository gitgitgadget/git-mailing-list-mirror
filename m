Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184306;
	b=EAcwGKzAXCYywCeGmJdbwgsUmqUHrSAbAc0y47Mvm5mzAcAxkjMgXtuH8YuJ9UAHvE99
	 /WNudTYA9m0rJnYaDgbzx9VpJTBbjZ5uF2QL89R7XdA1B72JofnNR8qWSdMIV4TkeWA3c
	 ckx5Z4E2SpxAd27FPuBngKNu24wpLaWJS14kloj5/PfwDZSMtzab+QVVZkLV7fSS0F3FF
	 fYo7f6JGhI5wvSngY5JMgrDaEwmkqhxxpnWKDzupp2GWZmyrrwFNywY8/8xgfTs0qiHza
	 /tE1IsTKI7TeKBA9lo7vXJYA25yzZU0gBU8rEXp9+HsKQcxrdx/tGGW36QEdpsYb3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184306;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=+oTfSOs4BiNiV2Zv5l0WkeDPK9KaSkOgiJLXFWWuyU4=;
	b=2E8khtRXL+l4nJSC5y1ITXTm9RxH5/5Bv0JOvii1RnmQAblTdncfD90VlX6aFAizVh37
	 p+JbVNQsWLgvg9qF7FFsPgNF+wEakUaUCQiGkwOuKv//jMHq+MPg7MSrJ9a0Mfo/gboXx
	 fmu0J6lAGGcxFKJyGEmNeOTu3Mmm6AU4kFFOZ5ShrEcksfkOXbPDUDqDjb/pxk56N4JEB
	 WJmSTWJVi+a0nzoSuofFNqhnRw2vAq8rVIpDsOdfkg8afeMZKJcU3eu9XZ3vuv2gzwkep
	 f8ypswanh8NlpTaG1ikcInvehBrDyIf4EhXVw+4tzwzMJpkI+izI5T2xE12hKkGJ0ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UZdX7+7C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3JIwYCx+;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B2E606A320
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UZdX7+7C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3JIwYCx+
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id ACF2AEC01C2
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:38:25 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 02:38:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798184305; x=1798270705; bh=+oTfSOs4Bi
	NiV2Zv5l0WkeDPK9KaSkOgiJLXFWWuyU4=; b=UZdX7+7Cw+S1nSaU7ppzsPkw7k
	kZ2VZ34hGHY1fD/D8nCl2eHB45dEu/+0v6/ND23PSkZS1vY+sdfwHu8rdMfDTFch
	t+vscef4wpzSUwE2Eg3ZYvyY8jSRTu9QSYyEaDJIxinlV1tHth9dk1ZYpIejXQSB
	nSRd8dSUvmG+8GtR2DtDe9Y1uNZ5BRS930m1s0dF4CKm5QqOU05s1c+x3xVDKaic
	7aEo5/Gw2yTWWPMy39wKzk5kmVsVVzvjRMCRjcH1uhKOGIUIuZdzXymXQS6+6xXn
	nYZUJLsUSH0vxW6w623jOMlsvbKa2pgYdZbWUuZuzgY6bYulMY89zJnDhmgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798184305; x=1798270705; bh=+oTfSOs4BiNiV2Zv5l0WkeDPK9KaSkOgiJL
	XFWWuyU4=; b=3JIwYCx+bisOL/58XSLm+QYoOmACvHYiKNqbunjgOoQ6ULym4NV
	92uY9zsaLLNJzKpFoonuNVkvfOH87woCyPy/Kc5Vf9lEiJUofx8aIwMUL/O2RgdQ
	vlpYNy1MlEkFwQ/smppCyNQRSPlQ3CkOdBAwkWiQjfeOPwzgVN28jXh6PfxP76DC
	i+/zSTlGGne7e65kywZtE8H+tKWsnauuKUZrfPTI2nW4TT5J1yIelNU4EpGKkc4l
	7jNevMh4E4uDIP2pHFFTLOtytRKHlGKkSwK6IFR//Hg9kxfNABI9X5SFkuCwwmCT
	jgj38mtf3S2TAzrM3BM5CGu3k5heiHg7itg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798184305; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YV0p5Ovu1+zzuawUmbE/RFTDqjh7+JO4YUzsCgGFNqSqUYm
	v/G94+LJEkB+ghvSPv3ULuxSUHNuOHqez+aMeFwWlrDPmGwTxsUF/EgmlM5uhNpc
	EOptjRDvyKI1nNHr/Z8uOChu5j8Una36K7CekTCIoxqIr3fEKdXqBewe5zeQOIer
	GVE62FKdBHzjSYUgy7PONlQ+VjB8CBt1oXNzpSTs93RVsOYK/fciibxU9iZoD9i0
	RdbVENad1UlD1/hP/g7xsXuA/WmNTlmnekoUcNVyVrmIpLpBMecjXrXq9dzBkZec
	nAJrl0OPINVQhntUEyNFk2XtRXC6AcESzdFNCyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:gWDTbgTXc62TCZa+XFpEuOXKQjEffD81dsV0kUnM7to=:Iqil9uPw7+D+brKqGzjCp73PhEH9+9S08rkkntfWyq4=;
X-ME-Sender: <xms:cR0ua_Q7cVmiEpoRLz20FhCDX7cV47ah9ZTMl04D6ixPoae4bh6M2w>
    <xme:cR0ua0cAdaW0SeGrQoq3hpa9IKY5ss_coUGXIGtoj7bOM80mPmRIeG_cm3g_gZQVK
    _3pjIahWeysKl_LkWANloX0owT-HR8Ur5klc4sx1w8hRm8HoOcpPA>
X-ME-Received: <xmr:cR0ua-pCSK2S6Ip2m1EEHSgoks3Qy5kIc93WnDdQU1p_EIuZYZJ6FJHx20uHl4aULeZXwnW7Fvo1KAvSMTanU1pqlwbbM-zVYw>
X-ME-Proxy-Cause: dmFkZTFiZpVDFJ8UnHrv+CJu0p5s0J2f4wpri7poj/YVcWZZcSC/5Z0qKiF6NPtdAV3kaO
    D99MkuZmZAzgLCJxR1wZ0uLb4z18gJn3so/10C7JrQdrZvJmKtsu/xgTHqP5XIXWFnDOHF
    5U9tRPj9uxZXIyU/PCg+t9Gz6wzuO4U8IAvwdJoF0iDkCT//H586Zqvwg4PZKYlJxSSXLz
    OmZjubwDAzg6r+Q028gsKG3lXyPUaznKw6G5AwLP4BbUHfhY92Us7WwqdsjQ8tHT2K+dgZ
    8GKUiiweaBzVl37YCK+WVv6UBNbTAj3pYvp+w2iAWzpr0milSPMZS2oyCa20RalU/zuLOg
    Ys4tDAnEwgBUirUTobZyc527eVPJ+tUgwfPCiknVLJZIaTUAoLlWdWdQjJvIU16qwwsJIJ
    /V0Uuf7ig1EhB1mJaA0uDUL0d+hp7+1Qn/vSde9pHnrMWpUOAeKhDzlHIApjbdcme0ACVL
    Z7JMXdglxOnERnUvlCIrW9JGFsvLLqPOnjlj5Azt8/HouzXHv/+l9yzNgxCzsFPPa16x6F
    TldTOHAfAAQDa5xQwW+szKvtRD5T+LYTX6Gc0E4baprbotNvNF1vdzvK2s6hwA+Iq23EZp
    E91wDFQqmq1+28e/GCK0kLd0SjAzP7CLVjaP+XFISk/AJQF4s5c9ockBcTKA
X-ME-Proxy: <xmx:cR0ua18piDPd_lFBp0BbgGLYLZZkgNiT9MVBUVT3xZSUvpq6KkQEOA>
    <xmx:cR0ua6fGLjLLCU2k3ghuSHRpmAxAu1TfWaGFJYIUwqQCZ1PUfGxLTA>
    <xmx:cR0ua_K9iOfeyaH7IdB9tUvTYcWBHyraDeYJpdgpWpocDzclqQXy5g>
    <xmx:cR0ua6jCAHXhOg4CvzT_j7lDXqmVFfJlhMOc7hZFUAQeXCPzhMxCHg>
    <xmx:cR0ua2xMa-dICHMcjVhb8ipagT82rRsgEbTi4Bc-7jecsxqAD_7myv5Q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 02:38:25 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Paul Tarjan <github@paulisageek.com>,  Johannes
 Schindelin <johannes.schindelin@gmx.de>,  Ju Liu <ju.liu@shopify.com>
Subject: Re: [PATCH 1/2] fsmonitor: store batch paths in an owned buffer
 instead of strintern()
In-Reply-To: <e3916b1cdcce08eed0226977723b3110bdc21dcf.1797009244.git.gitgitgadget@gmail.com>
	(Ju Liu via GitGitGadget's message of "Fri, 11 Dec 2026 17:14:03
	+0000")
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
	<e3916b1cdcce08eed0226977723b3110bdc21dcf.1797009244.git.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 16:38:24 +0900
Message-ID: <xmqqik0hzu6n.fsf@gitster.g>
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

"Ju Liu via GitGitGadget" <gitgitgadget@gmail.com> writes:

> @@ -481,26 +477,17 @@ void fsmonitor_batch__free_list(struct fsmonitor_batch *batch)
>  void fsmonitor_batch__add_path(struct fsmonitor_batch *batch,
>  			       const char *path)
>  {
> -	const char *interned_path = strintern(path);
> -
> -	trace_printf_key(&trace_fsmonitor, "event: %s", interned_path);
> +	trace_printf_key(&trace_fsmonitor, "event: %s", path);
>  
> -	ALLOC_GROW(batch->interned_paths, batch->nr + 1, batch->alloc);
> -	batch->interned_paths[batch->nr++] = interned_path;
> +	strbuf_add(&batch->paths, path, strlen(path) + 1);
> +	batch->nr++;
>  }

We used to use the familiar <alloc, nr> pair to manage a growing array
of .interned-paths[] array, but now we just use a single strbuf and
appened new tokens at its end, separated with NUL.  We still keep nr
because...?

Because fsmonitor_publish() compares the count of these strings with
MY_COMBINE_LIMIT and decide to call fsmonitor_batch__combine().

        /*
         * We try to combine small batches at the front of the batch-list to avoid
         * having a long list.  This hopefully makes it a little easier when we want
         * to truncate and maintain the list.  However, we don't want the paths array
         * to just keep growing and growing with realloc, so we insert an arbitrary
         * limit.
         */
        #define MY_COMBINE_LIMIT (1024)

The comment still talks about the paths array, which no longer match
reality.

>  	strset_init_with_options(&shown, NULL, 0);
>  	for (batch = batch_head;
>  	     batch && batch->batch_seq_nr > requested_oldest_seq_nr;
>  	     batch = batch->next) {
> -		size_t k;
> +		const char *s = batch->paths.buf;
> +		const char *end = s + batch->paths.len;
>  
> -		for (k = 0; k < batch->nr; k++) {
> -			const char *s = batch->interned_paths[k];
> -			size_t s_len;
> +		while (s < end) {
> +			/* Each path is stored with a trailing NUL */
> +			size_t s_len = strlen(s) + 1;
>  
>  			if (!strset_add(&shown, s))
>  				duplicates++;
> @@ -903,9 +888,6 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
>  						 "send[%"PRIuMAX"]: %s",
>  						 count, s);
>  
> -				/* Each path gets written with a trailing NUL */
> -				s_len = strlen(s) + 1;
> -
>  				if (payload.len + s_len >=
>  				    LARGE_PACKET_DATA_MAX) {
>  					reply(reply_data, payload.buf,
> @@ -917,6 +899,8 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
>  				strbuf_add(&payload, s, s_len);
>  				count++;
>  			}
> +
> +			s += s_len;
>  		}
>  	}
>  
> @@ -925,6 +909,8 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
>  		total_response_len += payload.len;
>  	}
>  
> +	strset_clear(&shown);
> +

Because 'shown' is initialized with strdup_strings set to 0, its entries
hold pointers directly into the pinned batches' '.paths' buffers.  As
long as we do not add to .paths buffers once we start populating shown
strmap, we should be safe.

Clearing 'shown' here before reacquiring '.main_lock' ensures those
borrowed pointers never outlive fsmonitor_free_token_data() or
fsmonitor_batch__free_list(remainder).

The existing strset_clear(&shown) under the 'cleanup' label remains safe
on both the trivial-response path and this path, since hashmap_clear_()
returns early when the table is NULL.

So, overall, except for a somewhat stale comment on MY_COMBINE_LIMIT,
the patch is looking good.
