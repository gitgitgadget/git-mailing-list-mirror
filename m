Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141200;
	b=Ei+UDS7mwBKtQPX8f/1YTu225YjqdXOOK3rpNe7A8s+DAka9ogKOZNPMDRHVw8ZSgm/4
	 2kOmACd9kiPvI4BLwdbaU2bt1iNDqYIzSZ55Sjv+J6udL6bozkdGY6GhKlQrKJyuLjonq
	 C0tp8lUL+R4J0xttl8Xhz+AFCAqKqzDVJh+CEQKqOoCLIZ8lwoN2hdDuJf8rDziI5X6ie
	 oh5eDcfoTLRHn/xIj3bTTbXcd9uj5GoaFVWaU4C8Qo6meY4U+ixGY1g9MCiPGpzkGD7be
	 6iNooXg8a8AtbttYgblFWqhEc6tCVNt14rhAtyV8MDc1ejIId2wAnu8b+CEfxvyw1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141200;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h/+fecTwXYAGad60nu2X+FWetf5LgogCae69HmNJY7o=;
	b=UYEMmOJcxhtcbTNuM3uaEIiIBwytg2btAnM1W0e+AtM/1Id/OeunN6SVWRyHHk6futFg
	 zQUWinD4HRIyLha/8MHGmGn3HKq/HFSq1NMUMqLBtfVGmUASYtSHx8e5QxnMU9O4Rdlet
	 j8QD39izXmuEZ/M5Gq2mMj0lCxdgPWUBReBVPoRDTNT5UHgMk9dZ7XwGQOVsYFgEW6wxl
	 8g0gVodQD3vjafTYPX7prmOXJ9+UtBzTySEbK4ti8Fk/yo14nQftGuzLY0cSCcB3Q6Bs3
	 vktV7trwGscUXe6sE+rQG7EvrBSjtvXBMrexTzc7CGEZqpTy5ispWwR777sQdg9Ifbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=FOuuIZFU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TsvUbqvL;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E504E606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 16:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E504E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=FOuuIZFU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TsvUbqvL
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1C1027A03C3
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 11:06:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 11:06:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796141198; x=1796227598; bh=h/+fecTwXY
	AGad60nu2X+FWetf5LgogCae69HmNJY7o=; b=FOuuIZFUfaaJg648tEwb6m81pC
	R836BrjUAuHfMqETFEUeNYl66RB9wvX7geHmNKEnYnvcrRx3vo0rlvA77iAeyGyF
	PVk6CG0HUAJuOZqnEFQkouZrrZeVJ+6C3/PaqsVO3wx/USgEKimi0pU8BCJM8eez
	w8+xw/Z44PzXBRpqgYLn1o+1LsiJEO2yNxRQuRT5nIyYJDH82KrTSh+2+pYPwLLB
	q8/p4DOtbtU5b900A9K0QZ+LdpCV60FywRvW1BQozbeeU4zc9MMFF5v3jBSA+B18
	w1gpn13xn5+AotsTJR629vSInikM6LanfnKQnBez0rKsN+61V4shtpayDDOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796141198; x=1796227598; bh=h/+fecTwXYAGad60nu2X+FWetf5LgogCae6
	9HmNJY7o=; b=TsvUbqvLQ5aB2C9XtT6sIKt7FYxHAfLTOaLfJvKilykgo+s0dDs
	8AXD7dVu1UHFSs7JByMXO5zo3PWz27mvp75dDAE4TcAoQktRR5kiD07Kf/kBGvM+
	dKnZl/G3JtyEz01ttq0Kz3z2PuPCavpUqSudZ7iWZdCeOzoxfFn+xjen8upibd1A
	pAywf0ZSOYWzowtcM7BH5gaQNCDy1tpXRi7JFJH0GFi67eVtoB0ZUFz96j0JbgZ0
	xANS+woiY5fwswzOF6oMs8kFhS0TUwS17qGSy/Pz6e1Zm7ThHoFfOmu2+nsDlFDx
	EEvHSIds9zCibnEWlsfZSDUGwASmOlqcjUg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796141198; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:i9zapOB5blzFkkFyIz/2BeuSU3cP05aITLVX3iYtJJpMkiM
	hcE4pE/2vKOqKSacI8N/eSFEnOIKU2SyYsB2GU4y4BuJSxmopK3LfM9NRyoFdw62
	bhewcyGNrCYRcMgmHVKtX+BZVYYhXLuYnEd5eT04lESnOh87O/ol/XpllzPoTejH
	nvmbuEZj0GcijnsadpC3b+4HlhtTUBHiTcksa0piRC4OjKEhNiZoWyQnHm3SAIRG
	A/1LSpUMHvHeafggT6qD7zS+D7JMOPLCJpUYrHAxPr7LgcMub2N26WNk32WZDO0z
	D6bJ+pKhwdeFkRd2EieTIDfpRU3HtfQ27Xf82KA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cn1AsYxglFXVYDfJLzEwQDXa1ihMqyStiom6GP4b7ZU=:tSOQ2RAntnLVAXe3WPqEDVxQFDbqxxlNAR0Yt3rcGRU=;
X-ME-Sender: <xms:jvAOa7rlQ-oDBfbOnZinfmsmBeCGoethkocflyNd8FtNxGX5b04OVw>
    <xme:jvAOa8qs9DVmPkE5xBfyxM7aSKNFBh5udZhtKb4t0cPHIRfiBRwJkknooXgBuTaeQ
    4ySispDo6v2dZGE6C2Fgs7TgT35GQX7uaa_XNm4KH5it3tuJ3nmYoNn>
X-ME-Received: <xmr:jvAOa9MbjbA3M9euhMsQK6nHWpgADFsB7NfIrF_wKHILOjAVRfxoPGFueR0X1VW4-EsHSA>
X-ME-Proxy-Cause: dmFkZTEEEbfhMsEgKFasTcoYuWxq3kOz9JQ3Z72y3WkZDfnNrGeDppOiSpwsEeo2hm4sUH
    zsR1q1Hm3hSTiUvoELOdI50nsAx416NObWtfXfI2TG7IjifqR6+QpuKM4EHOzEbQqSv6jV
    kb5HKlSNqcM8XMf02mD5a1DF1yGa1+JVaYpvFFwyYNdjUn3XNxU03BdboJ703lLO5rq7aN
    LDUJIfqGWGmWAqibmoiz73vQTJqY3Yux9IFFrZp/pq9Kz4OjkrmgDWWr4Dlw3pnkM2Md3V
    zsmT3JXeU7I40D6ZN0RCgfD9EHZsRu8LkCvFcxvp65dO1pzqdLdtuBecf3dAS45quN/VM/
    bi3YcJ2jkKbTECzQF3YDJS39Kb/7TiwTXBNLFsR+eh3ttSrnetNsDv/IV1cdkHe5QPpaAS
    9yJkM+HSYmxhJ4dnJ5wmvcrIX9I0TFdHERE43v+W75A1pvr4hH4LCzCUnrAwDaizLWJVSe
    v2nDSr6sy/orAdv5r1jV/+cgc7dG3q7ul6oud1wXOn8i7UkjeKAIXc65bN2Ob6iMGrMW1N
    ZXvtPORNtn7872aJGOERHqGPmHcb+oRwi89mbJjOQg4Q6iKQ65SXLzvYmXtNJeYrUMjP7r
    xAW4pZS4w1aENCVMiwuFdSR4qK3gRiym2AcxK15R3gF4+aK+mnGnUF7bdjyw
X-ME-Proxy: <xmx:jvAOa9x4uGyVtpcxV4WnlClfzYISdWUsVMNpEXrsqR3eu2e7Baw29w>
    <xmx:jvAOa2tTMufGsfVySWuN4_Mmx-y7Zy149dFsLikGX4sDnrj3pgnaMA>
    <xmx:jvAOa270maaFoQhfABxHVEEcckvcLhCOiUkHd41dUeXA2q30tjMcZA>
    <xmx:jvAOa1T6eoLlc3Hnp3gLHVAqcQvxNtefBjPuL27N7r6MXVGmNeALSw>
    <xmx:jvAOazduCdgf_gEZuYdyDs9UMD4dxcNegpGCoqSHf2xkzwOrCucXDgLc>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 11:06:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0787b26e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 16:06:35 +0000 (UTC)
Date: Tue, 1 Dec 2026 17:06:33 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Laveesh Bansal <laveeshb@laveeshbansal.com>
Subject: Re: [GSoC PATCH v3] fsck: report the number of objects in the
 connectivity message
Message-ID: <aw7wiYY8acDYHzYL@pks.im>
References: <20261020102134.42151-1-aniketgupta3001@gmail.com>
 <20261129100214.46634-1-aniketgupta3001@gmail.com>
 <20261130123613.75255-1-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130123613.75255-1-aniketgupta3001@gmail.com>

On Mon, Nov 30, 2026 at 06:06:13PM +0530, Aniket Gupta wrote:
> diff --git a/builtin/fsck.c b/builtin/fsck.c
> index c4558efcf1..3aca0736d4 100644
> --- a/builtin/fsck.c
> +++ b/builtin/fsck.c
> @@ -377,11 +377,14 @@ static void check_connectivity(struct repository *repo)
>  
>  	/* Look up all the requirements, warn about missing objects.. */
>  	max = get_max_object_index(repo);

Micronit: It's a tiny bit confusing that you now assign this variable
before the `if (verbose)` block, because we don't actually need it in
there. I would have moved the assignment down to the second loop.

> -	if (verbose)
> -		fprintf_ln(stderr, Q_("Checking connectivity (%d object)",
> -				      "Checking connectivity (%d objects)",
> -				      max),
> -			   max);
> +	if (verbose) {
> +		unsigned int nr = get_object_count(repo);
> +
> +		fprintf_ln(stderr, Q_("Checking connectivity (%u object)",
> +				      "Checking connectivity (%u objects)",
> +				      nr),
> +			   nr);
> +	}
>  
>  	for (i = 0; i < max; i++) {
>  		struct object *obj = get_indexed_object(repo, i);
> diff --git a/object.h b/object.h
> index 46cade33fb..21e0837ed2 100644
> --- a/object.h
> +++ b/object.h
> @@ -173,6 +173,14 @@ int type_from_string_gently(const char *str, ssize_t, int gentle);
>   */
>  unsigned int get_max_object_index(const struct repository *repo);
>  
> +/*
> + * Return the number of objects currently in the object hashmap. This
> + * is smaller than the value get_max_object_index() returns when the
> + * object hashmap is not empty, as that counts the buckets, which are
> + * not all in use.
> + */
> +unsigned int get_object_count(const struct repository *repo);

Nit: The function name is rather generic, and it may for example lead
the reader to believe that it is about the total number of objects
contained in the object database. It's not though, it's only about the
total number of _parsed_ objects.

So should this be called `get_parsed_object_count()` instead?

The patch looks otherwise good to me, thanks!

Patrick
