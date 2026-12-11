Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949450;
	b=vKuWjvs7yntWJ5bOYcmeAlDClSTTd7xLY8RzXpdTEqWn2w7NZ/iXsUzzR6D4y+J3Rpb6
	 YeleUHmba5EqNnk3/cXTzVoyJXfbJVv6qUkOlOsr3hKQ/PwZ/G6uNa2IRxSIks60OaBUF
	 lQmTObiINUCE9ijtTIuEbKfJ1mnD4qd2UotthzUvFbVAo61e3AvjkqjjMViI/pCuIc8iz
	 TCvP7d2jpl1WQeT0E4vDvDfuK4cxiHln7Hj9fCfZ4zlEWZawktPWMz7oDQXoaTJ/kbg+p
	 rn3Uoc7+WB1EDZ46R1FVknWlY/lIKWDOx1kG/sdMweYv0dKtS2Uw5wC79ECxP2qEqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949450;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ssNibKfaqVZUpGtDFSJBRHnBLgxKFvaTjmTLf8u60RM=;
	b=TR98cpy6SJnG88VH+/mq692v9laKjhiVrYhOG1+EfAYtJeUnPC4hVA97y3u3+iew5i/T
	 V1s8hlGOllp6ku+kNHJQttEl1R8mNCn8KF+uArWsDDI0UJlCXJRY9AWJ5ibjBM7jgvOnh
	 wxiPBzegqHkqpuVWILa0G9lr9MhpGzX1h+SYEjZ35bA7kbk6dlqyyAUjculTwsxzovTwg
	 /KgDQiCwDNN5mbQi9KjGPGc+lUxtQUe3jhNVaOogZRqPWKGY1C1Nrcps/A1WnDouyqvQy
	 5PnxKUbc3Lls9XYOPFX4KJq55JB0nsz+59oaun0VXq2vAqmdenoBGLNx4XUnbMTYXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=V1WLZjrF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FtCbXOOP;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021D3606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 00:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=V1WLZjrF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FtCbXOOP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3A8271400130
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 19:37:29 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 19:37:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796949449; x=1797035849; bh=ssNibKfaqV
	ZUpGtDFSJBRHnBLgxKFvaTjmTLf8u60RM=; b=V1WLZjrFLD6XBsnKczVNaDnicd
	eo6V4r3HVdwlbBv23NMiia0nhzpgUfZ5m4jSZjvYeXcvGUzok3cy4QjlOx5OIubP
	KEUbVCqV7OJxKl55gMBKpCfjSMbIqJOpX+Zmccl3n6kToVkyLoC3Yn6B4mq0J/KP
	mVmdeoU/MsTaUHWfErDpzXeE49t2jCSKy+4hDgWAg2wk6rwKXcgt0TJWDAbL1WR5
	94geKWw1vL1F9YtQINNCx2uYL0sdKrzb2gaXJUM/r6Q8BHCWxeYUBsWt8MZt+84p
	45X7mBXEFmDshs0lnA85oKN8K2RP93gCvzGIoqSIvnroW4T/jA0pSzTRpXEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796949449; x=1797035849; bh=ssNibKfaqVZUpGtDFSJBRHnBLgxKFvaTjmT
	Lf8u60RM=; b=FtCbXOOP0Wfj4W0vkzN9fFXz7peErXQ5kUENoAatwroVhmmq//v
	Dfqn/mMlOjMTBXUIbMaSmiFsL9TG7LnCWTneNP2/tMUlNz+WuS4geHH2s3pvuskP
	1KoMfOk/VMZTJzAgwRk/x44rQXQz6vfkGRwgZbroprhvg6Nptb8lT8mbPDoVbtCv
	8eEFlIS9BGWsBtmtdVmVW2IuZ1Zs+8J7Vs4+VNGweQ0r1Fq5WwmVdLEIX9uxgUaP
	mTn4io/2MoejqCz2fDfitKHJQP24A9Gomiz53HVaLkoziXokUFIGX8tGSPPUe5MZ
	uYiGZoxLetha1+DJM/qcvic2LuDzwRXBZ+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796949449; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rlV1Wb9LxkkRhwwnbinAqLvbO9M9ckz6YRwjE603gGGHN6B
	Ga9bQmQE+eCx6xJok7hytZb0tZj4hUkuM82s1m/PzqoZ8iZp3n3mrxYMr5dh37Au
	SRXeI63g5U12omVDOjDxgk0YNxVNZZq4cnuGb9kvyEHW0xF3u5oFEbj/Ic65SXCE
	hGY1m01p1BDvknrPbWavWaEfU7F4hcTBgX39TOjt7mFKMxzzzXBumprzIMsg6agT
	3HjZJ/oSQUDBnWa39QbZWkLQWq2Fq6dduc4yXy4i50q8tP7X+K8U2Yj/HCCdSwg7
	t6JXZ6CoPxbr9XZ2oMzmeyEknkivBuCLRtsUFyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:5CHGWbhfB1g13CB9QriaAZXnohNyndmGEz8d9sc9O9Q=:GVbEHQT8Fct0LRfiwbx8g64hGc/JRzZNLfmu43JJ+Z4=;
X-ME-Sender: <xms:yUUba8CGROvsWoeIA8iqx3kMiyMT5vovGji6B4nc7VCvyrmw8rY5qQ>
    <xme:yUUba1igbNlzPUcjyKWnVllKiPg15nONn75L8E3NVdOA5wQBokIjCvNeHdeZg0p3l
    IC42VZWB3P9YUyakt6B0s3pX5O_PRq52pM790cMFQwOXWvc_XA4cDk>
X-ME-Received: <xmr:yUUba0ljWbpza1XDOWq1hEX9DG5DijdP-Yrb-fa7SM6St8nGA6nJ8Yxb1AzfupVtgUyDMrKJ29wVvzw5OQGqicOWG7JLlttQJWXA>
X-ME-Proxy-Cause: dmFkZTFascEBYLWCeP4yhuSYViCGAtVsKqFgKxibf6I+FlV0K4LsUtJpkgzCvkKac4kuqo
    Utp9R/haZD/x8IqGJpXJelS/xzB3YdZR+Lq30u/h0uQCRYK4pf8pPXa8mlccS3vvNpid8/
    548DDzmlcbxWNBLh/zgKQYGgXqEcmR+qQKmT/akYO3M6ADIycLyQpXupEDd5z5RMqRZzxx
    odYtz/eaZVxRGb10S5WkxvE2B5xVsAp5au6Lp+kQbIZx5N56Y2LV+OS2gUYksAddPmC/As
    wSr4VuL3PCj0Fjjn6ld85d8+X6qJHP0WTJeHNHjM/QfnHg5qJbGR/0997lTwLcvv7Tmebm
    zrTtoM4TdvF67Ct4yD5z+X3bEroM7eTZ6J3Trs4HdSXALbenhxBnv4qPNguBd8LkyDAY8Y
    3nk+LXGiTH2OK4QN4CauuWhkTbfMZbIjgjqsgksObiK0tErqUBWfSZuqgwXoNGk7xTzeP0
    EgAoZ37N8uALqbI3gEN1mxDNq+rF7xSzkqySacTQrB+PvPa+SncNGA4qvSJBDDSTAeqFVb
    xjFzIWbDC124ZM3Am50e1ef6gZqBVpDtdRo8UiKPFqeww2S6usytIluGtRagjL2BX52VP9
    MYsklDyhJHauG4vxXB296aDp8vKgPV3eMg+f6eCPtmdvar4tp9f3NNyoughg
X-ME-Proxy: <xmx:yUUbaxrqrlVQST72thC43wwv0DHNV6UWSolA7yL7jo5sHLEyzKlDVA>
    <xmx:yUUba9E-BquzYVQGK_7G6UUWqrKjPaqcv0czx-_qBGMviy-2bLNR-A>
    <xmx:yUUba9zSWuPw7dtraRnsYRAPTOHIz1Q1o4jazvAN8QYqY6-zaIp9pQ>
    <xmx:yUUbayqD2BlXLwQ-ZcZN6qU6a5P1NJ0rm-KLDO-BVseUqGmeKzLMNg>
    <xmx:yUUba8EedZrdd-n2_3WUCYHGnCpXnNHxSOsojvP_rp2UALOo5vgwE72g>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 19:37:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v2 4/7] fetch-pack: de-globalize handling of fsck config
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-4-d6e98cb12fbb@pks.im>
	(Patrick Steinhardt's message of "Thu, 10 Dec 2026 11:56:21 +0100")
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
	<20261210-pks-fetch-pack-honor-fsck-v2-4-d6e98cb12fbb@pks.im>
Date: Fri, 11 Dec 2026 09:37:27 +0900
Message-ID: <xmqqmrqchcu0.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> We rely on a set of global variables to store the fsck configuration,
> which makes it hard to understand their lifecycle. Refactor this logic
> so that we report the configuration via `fetch_pack_fsck_objects()`
> instead, which is somewhat trivial to do as there's only two different
> pieces of information:
>
>   - Whether consistency checks are enabled in the first place, which is
>     already communicated via the function's return value.
>
>   - Whether there are any overrides for specific consistency checks,
>     which is communicated via the global variable. Instead, this info is
>     now written into a caller-provided buffer.
>
> Besides allowing us to remove the global state, it also allows us to
> simplify callers in "bundle-uri.c" and "transport.c". This allows us to
> drop the external declaration of `fetch_pack_fsck_config()` as this
> information is now provided via `fetch_pack_fsck_objects()`.
>
> Note that this quite trivially shows that we're ignoring the configured
> overrides in `unbundle_from_file()`. This will be fixed in a subsequent
> commit.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  bundle-uri.c |  9 +++++++--
>  fetch-pack.c | 25 +++++++++++++------------
>  fetch-pack.h | 13 +++----------
>  transport.c  | 10 +++++-----
>  4 files changed, 28 insertions(+), 29 deletions(-)

It is a good preparatory move to pass repository through the callchain
if we plan to later move fetch_pack_fsck_objects() to a more library-ish
part of the system.

> -int fetch_pack_fsck_objects(void)
> +bool fetch_pack_fsck_objects(struct repository *repo,
> +			     struct strbuf *msg_types)
>  {
> -	strbuf_reset(&fsck_msg_types);
> +	int fetch_fsck_objects = -1;
> +	int transfer_fsck_objects = -1;
>  
> -	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
> -	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
> -	repo_config(the_repository, fetch_pack_fsck_config, &fsck_msg_types);
> +	repo_config_get_bool(repo, "fetch.fsckobjects", &fetch_fsck_objects);
> +	repo_config_get_bool(repo, "transfer.fsckobjects", &transfer_fsck_objects);
> +	repo_config(repo, fetch_pack_fsck_config, msg_types);
>  
>  	if (fetch_fsck_objects >= 0)
>  		return fetch_fsck_objects;

Making the three fsck state variables local removes the subtle
cross-call lifecycle from fetch-pack.c, and all callers (get_pack(),
fetch_refs_from_bundle(), and unbundle_from_file()) pass a freshly
initialized strbuf and release it afterwards.

The final "return 0;" at the bottom of fetch_pack_fsck_objects() may
better be "return false;" as the return type is now bool.
