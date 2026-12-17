Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520985;
	b=1YNCUPfyZuQ3at5Ci5Xd4TChscGXs6iz7ZtZAzcI20Q8ZlL2uKg8e7DJt3Khcf2NdZuz
	 fvp+6a9jk5axAPgMmSw+K1PskxcWyoRZJrWskAb1ihpfScGWp/pfmtsZ/D0JkyeSpAYbF
	 AEyoM+GxprDeFM+xKfcBer0E+ONdowZzI4yyVezuOq/ATx6ZW9afCKxZZZEfrfSO+OMrm
	 +neLLWGoVukiWal7lVofMgUSiUF07v8ULc6+NelEzX3z6KnZ3glu2W8MxZMo6Cb+QXPYj
	 Y9D/jEuyPAqJFR3lh3vlqSAy6VoXashgqKzStQsOUSc1fJKyKlGhBQ9RdKx54cwHj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520985;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Vxo8pIB46dGJSuk7vB7TkbK+J/zL1pHevtuD8uJkw3w=;
	b=fsKi88bco6pPRFE8mReAAdcxGGOPG/c7IECXqwR3JPlwKLZslkM8rVFkM8roUb9+099E
	 NjeIW96xBwk3XGhx7Tu2O6PDtAIJJW+hOKrNX1EjMY8b6hS3BdJgfw6m5u4VIEiE2UQV2
	 bQrbcCX0DMjnk4PJP1c7DeMOEyAwhtCAZlztuBNto7yTjEFd64nNAoWWRDmk5y6OZMAkS
	 RPR+djZzS+0XXa3M/ccpIAaQ3dqjk7JlceS1oplqVPyiV0sc+/KXPazPIGhBTzRGimz+q
	 gI8cNZnQq0vxtO/KiYTo+w8ZzyCLPuQG2SnMEcfKBIg+voHbce2DLE87n3EjXqYViHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CmaB0OYP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UzBEbWU0;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18D5606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CmaB0OYP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UzBEbWU0
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E33747A0113
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:23:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 10:23:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797520983;
	 x=1797607383; bh=Vxo8pIB46dGJSuk7vB7TkbK+J/zL1pHevtuD8uJkw3w=; b=
	CmaB0OYPF59B9dvPycaRCaJVhAbfZQ+MxAonM5wFLhTRGAdPGNIMHzKIkxhq4La/
	Ru7Vixq6qpeMQH2p8hw+YyOxNT23GOSPHbWAWe/kjcP1sPPQRl49gDtjJ8saf99w
	w9i62eEDn46gDryqNbGI0+m5PUXCW+LefDWRByS2z/esQ4BhXvBK7w7uNDkKqa3d
	Kb8JDDObhS/hrBL6PbBOSWXyc7Mehkn6tFReF3/RHvdojwIZA+KrKuvOiW50XCFV
	1aPc6Zdgy9xz2SMN1zyGhvyjzuXCEJbHvHk9eUp/dHP+sfVU14fxuBb7Dlja5bup
	1I+kE08t8KG5PDsowJ6kWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797520983; x=
	1797607383; bh=Vxo8pIB46dGJSuk7vB7TkbK+J/zL1pHevtuD8uJkw3w=; b=U
	zBEbWU0mV/NPmTKDG9XO0yZj10FfoCtEBClgbLaSSeUcdKAHss3ns8wKoHnW4WTj
	drRgOnXQo4iPbbkgOAQWTpCWv+Z6QI6vw4ANlOTIYE+cz4qa2ZiYpGanI760UFQv
	pM1nV7QK+rifdOEJ3WOuimTuccz2LW3g1y9oEHQl5788BAqYMoIcXU4Xh9kSHgY/
	RGOxTDbev5utN+Id5uKwecTpIfFh+BMyI5uicc3RciSPElXpz5CzPQBrBBqtx9u3
	A4qfnoJReCDI7UTEoLOqdubuYZOphbJv0RJxco17W28W31RTCT0F2UJoGH2Vg4Ui
	uyy44A8duFQUveYM3Ftew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797520983; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fxqcwSI11wKMBz9TdFTN1PXDndCKL7cVkokHkFeAzBHDViJ
	cE++Xmh4DBM5d2hUuWWAzwCNmS/lbUqxNZrnY5huqZHjo/dpaZLP+JmgoW6PQcW/
	/R8qVerl01SVwgmuKyPKtnRWYmiC/s+OT/3kuQQSgY7xEPjXSYTpN+Xswfx7U4BL
	x2DabVil3XqA92wG8PjwdAvQebII2kIKxKzqREtiVT0hE7H4vsEPZXkBYPGm6mof
	ADZ2tCM6ZfOuHCuqv0QjA6oiQZLwh+FOyMFaKpmDMtpB3x5yI4VQ+Jb1uzF2LLLq
	Uiy9KFrRF9U2Qhj7LnPQY5HOA5XWnn7wqO9117Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ROLGQfWxpMEy3kShEAMTKAuFRDZMpNzBepuX3V6bSjY=:+T4dPfpbqjO+1ytJtjf8OKQPIwNL31JX2KlVJFKHHM0=;
X-ME-Sender: <xms:V_4ja8uG_5EOa-mf02rNcQLoQXy2GiNG8a7K83pXI_v2sGsVLZB3pw>
    <xme:V_4ja_dlnuJl40OQhNGsOV3Aqmm6V76mHXz-4P6r7YeSQzJOS817elJIc-ziRm_cT
    sGMZXCx4Z0a1qmx6LXp7lCuN4JMjRvQzgA6H5diQwthxu0y7ufdxQ>
X-ME-Received: <xmr:V_4ja1ZKCjN_4mARs6-_fAMqm-BN8NqMTy-L-j-U8OsEiD38D8IamVLA-8D4zFDNR5gcB8Y>
X-ME-Proxy-Cause: dmFkZTFsA9FlxKLv4DbKjIaOUxpQCJbRxlpSXDkK7eHR20cInAVw2oZyRXVu5MXpfV2EGm
    Qnunv7OVs4+IwU/B8iXP0gBMBCmTh2Kg/YMuEB4rS+7nHDSDC0pt0bRlbOQ6fWIPKZuFqv
    wtOlesI9qobeeeF7mKn8UMV7/ur721T2uJKazotKbCinzc4GbOSf31QAiCadMRs1Nuwo0C
    lIVB8S6U9n/y9MKVL/hSXXpBA1SkzFU1eWVBgXlrlToR8apvfZ2tw1TkaG9WHHewW+3pB0
    pexiDF7m47hlP09q/Gl0o/xs1M/FkdZH55nhcHS/cku8ehVi8GyJKbrxEZR2JqPCbKzIkI
    WKNSek6JeZydFA9m2d9UDiLQ/h0uw1XGizf1TDlyT8IvonwirHViZs8qD7fu/AoOVG4lIN
    jExTi4svlCR5YJ2+IVb/i1z8llSbMSY1C/83cHDCf+rI5oA0vCPg5rlxwK10vIPfVaQaCM
    12xult73DaUXtvAU4GvHw7aNCeM4UVOliJLuaDiX+NqbqiUHHy3AgXJJ96USjBPj+JnyKL
    H5rnIfqxZ2n1FXbxQVxnxgV2IUmhhUgHPsdWyk6Z2QvxpsD2LKAmVf/D01rVaDubI6cAMu
    YC/vqhxz+FQqWQztCTELCBskGZSKxlGLPmueYeJcTIms2Wje5o7eclhuV8wQ
X-ME-Proxy: <xmx:V_4ja6UzTT39JCv69YCfG_VdTvv0MnQN5hy0eJ_TGsAFGabiWzn3MA>
    <xmx:V_4ja_i4JxJ8R6SXpdym4I2Rhs5v78B56epVVOsFog8CRBiUU_2W6Q>
    <xmx:V_4jawV9UJ0_xfeoHIw_OtwzkxTIBXkanhb2cH35fhEqrWjpOFygOg>
    <xmx:V_4ja-NryL1QWaLFFj1CTj1MRkqKmN1Hc5pTYWQ_0haA1dgC1-XLUg>
    <xmx:V_4ja4HWjiY2TzhPmB1LCFxGXLwyqeHhh5E_cV54KptmK-q5K8gApT7Q>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:23:02 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1b91dc6b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:23:01 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:22:57 +0100
From: Patrick Steinhardt <ps@pks.im>
To: =?utf-8?B?UmVuw6k=?= Scharfe <l.s.r@web.de>
Cc: Git List <git@vger.kernel.org>
Subject: Re: [PATCH] archive: separate --no-add-file and --no-add-virtual-file
Message-ID: <ayP-UZy8JfErKHVb@pks.im>
References: <25761d5e-b8ac-404b-9c50-763595c17522@web.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <25761d5e-b8ac-404b-9c50-763595c17522@web.de>

On Sun, Nov 22, 2026 at 12:59:40PM +0100, René Scharfe wrote:
> The options --add-file and --add-virtual-file of git archive add
> different types of files.

Right. I had to look this up because the commit message didn't mention
it, but it seems like "--add-file=" adds an untracked file that exists
in the filesystem, whereas "--add-virtual-file=" adds a file at a
specific path with the provided string.

> They register them in the same string-list
> variable though.  Their negative forms clear the whole shared list,
> which is surprising.  Make them remove only the entries added by their
> respective positive form instead.

So the issue is that "git archive --add-virtual-file=foo:bar
--add-file=baz --no-add-file" would also clear "foo:bar"? That's indeed
not the most straight-forward behaviour.

Taking a step back though, isn't it already surprising that
"--no-add-file" and "--no-add-virtual-file" even work at all? That
behaviour certainly doesn't seem to be documented anywhere, so maybe a
simpler fix would be to disallow the negative form altogether?

We do have a handful of tests exercising the current behaviour, but that
may not be good enough of a reason by itself.

> diff --git a/archive.c b/archive.c
> index 59790be986..33bd2c3d5c 100644
> --- a/archive.c
> +++ b/archive.c
> @@ -559,6 +559,14 @@ static void extra_file_info_clear(void *util, const char *str UNUSED)
>  	free(info);
>  }
>  
> +static int keep_file(struct string_list_item *item, void *cb_data)
> +{
> +	struct extra_file_info *info = item->util;
> +	bool is_regular_file = !info->content;
> +	bool keep_regular_file = !!cb_data;
> +	return is_regular_file == keep_regular_file;
> +}
> +
>  static int add_file_cb(const struct option *opt, const char *arg, int unset)
>  {
>  	struct archiver_args *args = opt->value;
> @@ -569,8 +577,10 @@ static int add_file_cb(const struct option *opt, const char *arg, int unset)
>  	struct extra_file_info *info;
>  
>  	if (unset) {
> -		string_list_clear_func(&args->extra_files,
> -				       extra_file_info_clear);
> +		bool keep_regular_file = !!strcmp(opt->long_name, "add-file");
> +		filter_string_list_func(&args->extra_files,
> +					extra_file_info_clear, keep_file,
> +					keep_regular_file ? (void *)1 : NULL);
>  		return 0;
>  	}
>  

The implementation looks easy enough though.

> diff --git a/string-list.c b/string-list.c
> index d260b873c8..b469ba9576 100644
> --- a/string-list.c
> +++ b/string-list.c
> @@ -151,6 +151,24 @@ void filter_string_list(struct string_list *list, int free_util,
>  	list->nr = dst;
>  }
>  
> +void filter_string_list_func(struct string_list *list,
> +			     string_list_clear_func_t clearfunc,
> +			     string_list_each_func_t want, void *cb_data)
> +{
> +	size_t dst = 0;
> +	for (size_t src = 0; src < list->nr; src++) {
> +		if (want(&list->items[src], cb_data)) {
> +			list->items[dst++] = list->items[src];
> +		} else {
> +			clearfunc(list->items[src].util,
> +				  list->items[src].string);
> +			if (list->strdup_strings)
> +				free(list->items[src].string);

Should we also zero out `list->items[src]` so that it doesn't retain the
dangling pointer?

> diff --git a/string-list.h b/string-list.h
> index b86ee7c099..b08282b78f 100644
> --- a/string-list.h
> +++ b/string-list.h
> @@ -134,6 +134,16 @@ typedef void (*string_list_clear_func_t)(void *p, const char *str);
>  /** Call a custom clear function on each util pointer */
>  void string_list_clear_func(struct string_list *list, string_list_clear_func_t clearfunc);
>  
> +/**
> + * Apply `want` to each item in `list`, retaining only the ones for which
> + * the function returns true.  Call `clearfunc` on the util members of
> + * any items that have to be deleted.  Preserve the order of the items
> + * that are retained.
> + */
> +void filter_string_list_func(struct string_list *list,
> +			     string_list_clear_func_t clearfunc,
> +			     string_list_each_func_t want, void *cb_data);
> +

Given our naming best practices, this should probably be called
`string_list_filter_func()` instead. I know that the other function that
doesn't take a function is misnamed, too. But I think we should not make
the situation worse.

Thanks!

Patrick
