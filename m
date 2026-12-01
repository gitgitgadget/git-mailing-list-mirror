Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122701;
	b=k3DVCOzr/GLzdNWV0vg0yd+EAaaiEGNsuc2EtcjEhyAKdNlzoSL8uSFlFp1XbORjJTFZ
	 5ixBIzfXxJ53QfJOZVyrO9Y1n+DvBObI23AYn1bdWbBhzqhhxzzx3tH+NmPB4WRpAH9f5
	 lwwvt5e2ccd+ymsH9+J4ubjomIV6JcLlqICmrMrpiJNg7g09c7w7/kxnsdA52zTmGh/nP
	 HYkdjudOlkd33OvDkj+TosQ98ZVrhCE+CN7AKE5287DoholBhJUbO/FS3RWA3eh6ebKca
	 4QWEFBp6D+wKCe4q+O7PahpT8KYldFVnXr5JbVFtwyrdpvl/cQTIPaKx4TBphxn5x2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4TzSEr4rcEZ41iHyjnaov1NdM+klJqO6lDabz7KpPcI=;
	b=b+o/m3KaMxJkVFKtcdKsdI6KxI58WcOLTRG0gmR+KZJqC6BnYR0fOAdFDiydWHTB6SWr
	 OuZIoSWvofDL12ZCrkPBPecPLMCQ++dnv89erXKneCkIPskUHtc1jUjxxnBxre0cEnv4T
	 8wGJgvt/B2ep8GBhEdaZ0PEyCrVjoHOHkw6iL6VxmY2uo3y12mULVTnKLXq51sgaR6cso
	 3fOmtTGzZx5thvFdGYpvSFm1LuinT1CfJ90MLHm6/1i+dVZ4za9l6oNk+qeqC+fIN9CQ8
	 623e3A9fDS51JM8C5dpvBz8bhrdXmXHxiAkEtSBE6LgvnsrPSBYqtohgwYsWq8p8ocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=hixhCRHh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YwLnfoBS;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9753606A325
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9753606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=hixhCRHh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YwLnfoBS
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 36CEA7A056A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:58:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 05:58:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796122700; x=1796209100; bh=4TzSEr4rcE
	Z41iHyjnaov1NdM+klJqO6lDabz7KpPcI=; b=hixhCRHhkIUBR1r3wCavkIWd8Y
	y6fp8cQizdIpXvFtDZJbcuOYfNWrAOplHD/mflDmkSV1/cYvmgIVw6b0YXlgYQHz
	iV8+6x6IWgQF9Okl2IRN0Fp+ONuSBckrkksQ6TOFL1ACxmTqCIMXwuSg/BzZAdHL
	OIJIIVvVHrYWaT+LNfsgQXC/EnA8dkcRezofO2WoJTIgRl6o2+P8AOoghZDG9Tz0
	MBd0z/c3NRyZ7zDszFCAqXRxW27PQ3OctzfXGwpwyS0lUrC2Y4ua+m3/42eb3jNe
	me8UZ42OjgLmGQ7YLDVebz55rhmOenUl6AQJkbxOjJwPWYt/IiQSSe8egchA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796122700; x=1796209100; bh=4TzSEr4rcEZ41iHyjnaov1NdM+klJqO6lDa
	bz7KpPcI=; b=YwLnfoBSip4sP9Bb+36uAbSRGlSYxVAsGzhJanI+oGlTRQDyMz3
	xyTiPxwxk1ZRGRDp62m0LAOxD6CRKm2Ewky+EhM05s7SdrBFplzZGUcpp3YDnmlN
	vo/c54E6+PP4RMAcYztQbfGfJQCZtOCRm3KgY4/ORplnDlTuY+xCsmQmBFMhXlvS
	MbRpV4b51QsszaIUYPz7rUzFopVQKyH3EQFY/+LOpwn9/Uy/TfBovdNKqt73+ho0
	gc+qX+4oLVJN05I6PcoyOLny1bFGrebOBagl0a6zevnh8SQm5Pg32uxt3L10jshu
	Ydb+qRfTHFys562oEFqaB/XO4mPWdSX7WkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796122700; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KCizepdgDU7G8tVIlXo7rST7AEqQEbUSdnX3G3bjrf/1GqA
	yJGHTWPleyf7B9XhQtD847Lsr0lbwIpyX8GT5SBaHZSvyelCNgdKzdZCt3A7ucrJ
	nZXbe/F9YuDIn/BC+ETw8vcxJgTTMgpHRt1A/m7u/waTm5pi1S0VRAcHE+4VW+Au
	BurRXisjGjxF7bF71j1CuX053pOq0PV71RFKl7D5nuQOr5bjnCW8RLYcN+CVJDhP
	N3hBCZ36lF+mUqM4an9RKENyt+Ow0XZ+nTM4Seycy1qivzJTnomWIxss1n/QfRjk
	LBSPQxMbTSzz4HpQc4wZkfeT1e4EjP1Tb6wNZ7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:e2+cUzuaKfnT8lA1DFHyemK/yRJhaE2MZYcHa/5yZ3A=:GdQWsTkx76hhzZhVNSJwdr0KTfo49ztHtb5EutgIJZM=;
X-ME-Sender: <xms:S6gOaz5Wpo7QOVpv8MDr7u-Uj0pEUlsCkE37a-AdUcdpH9h-GM0Mjw>
    <xme:S6gOa-4LCkwPrIMt92B4lR6gtIHrM9kNnfp7ImcmGFauGRTGuTcf58M_U9TO1oYmd
    wdolbJR7lblmmvBCMsE9zS3b6s5euN6eRvdt6nZck_z2bmC0vQJhZk>
X-ME-Received: <xmr:S6gOa4Her_6Y9e9Y4C-O3AC9lGKDCvHUDOE0ytob7TxBaLyKMm1qIQfD33XQML-nInu0Dw>
X-ME-Proxy-Cause: dmFkZTFbogIhWptYMh5yqra/ZFpaesHjvTXgVXlqeOD7Ddz74CnYTzRYB01EM7zIprv3nT
    fkclU+WX1o4zNC7Txw2c2Y9ivQRj2CRZe8MoRLP6EiAGumZj/tS+Rwyos2w7lHEAWQn9kR
    Yi1MV6X+v9lOzp+ecHgQl1SOJmd3Bwq5kosAL+M40uo8+blk2G2mv/WdoyYbfs6B12J4Wo
    zgeZSbqn4qOCFQTHEdG1aw04PAp/P0/yf/sLaK8cAsLLuY1W97ZG+QZBhrS3SnmHnR5FSZ
    6/01OXsaOv7ctAdVxIKnA9eaDgyRvgPPasqOBDzQLaet/mTrITc4b5419PAPdgXX6WKXkW
    3DWHoQ13pcDHpAnH4NJEiv98hFPPvxbtCgtM1z+MyBaI4xDHgF27yZLWXrNBSBaVJ0+eoT
    fRm112MBD60SQOSwrOp26iKqlpsbxwWX0Fpm+ChpYnDfoDNDLNy9MwtLi/ndfAlzOV4Z20
    7b1R7ykQ8rwpxmtBVggX+UB1J+QFO0HTDTdXumwOHsS28rfgp/WYMEWJfPuAwwocE5mMVR
    3zJH9MlLv5uozL+vGx9FkyMzx8A9iHSwlInH9fpvIfya5UG5+SRjnCebE0QIPrbG+QWTwc
    SlbuNFdlHGQr9FYEKGNrQHXvwnDivRAZZK1GONCLxytDq/YxALD7jZCfsY0w
X-ME-Proxy: <xmx:S6gOa_Trj5dHy0vdWeXqwIsBXBJCgImh1pNcZBW8HWz00BnORH6bBA>
    <xmx:S6gOa5ss-9xzSEGNY4EFHMtgFncYmz39J7sEsjN_8HXB8EaVr3kt_Q>
    <xmx:S6gOa2wrgedwfVAfuxT9HnkO2AFY5BysnBvicM-RrYrvSufHHG56aQ>
    <xmx:S6gOa743JyoePmDJruEL-A6OZsm1Kgy1DmaF1-HNQAKLw-shQby38A>
    <xmx:TKgOaxoFuAIOwlslLcn83ED9eCQP3gJVOuxV4zw2hyDTT9kuNp-oNAJ0>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 05:58:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 59e4357e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 10:58:15 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:58:13 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/5] builtin/multi-pack-index: resolve default object
 directory lazily
Message-ID: <aw6oO92LKQJM9TwS@pks.im>
References: <cover.1796075503.git.jltobler@gmail.com>
 <c381afb0da593080ae8fc96a6187b579da829658.1796075503.git.jltobler@gmail.com>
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
In-Reply-To: <c381afb0da593080ae8fc96a6187b579da829658.1796075503.git.jltobler@gmail.com>

On Mon, Nov 30, 2026 at 03:54:57PM -0600, Justin Tobler wrote:
> diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> index c48212290cf8..1a27d523c7ab 100644
> --- a/builtin/multi-pack-index.c
> +++ b/builtin/multi-pack-index.c
> @@ -80,7 +80,7 @@ static int parse_object_dir(const struct option *opt, const char *arg,
>  	char **value = opt->value;
>  	free(*value);
>  	if (unset)
> -		*value = xstrdup(the_repository->objects->source->path);
> +		*value = NULL;
>  	else
>  		*value = real_pathdup(arg, 1);
>  	return 0;

Makes me wonder whether we could avoid allocating the value altogether
and just assign the static string?

> @@ -88,10 +88,16 @@ static int parse_object_dir(const struct option *opt, const char *arg,
>  
>  static struct odb_source_packed *handle_object_dir_option(struct repository *repo)
>  {
> -	struct odb_files_dir *dir = odb_source_files_find_dir(repo->objects, opts.object_dir);
> +	const char *object_dir = opts.object_dir;
> +	struct odb_files_dir *dir;
> +
> +	if (!object_dir)
> +		object_dir = repo->objects->source->path;
> +
> +	dir = odb_source_files_find_dir(repo->objects, object_dir);
>  	if (!dir)
>  		die(_("object directory is not an alternate of the current repository: '%s'"),
> -		    opts.object_dir);
> +		    object_dir);
>  	return dir->packed;
>  }

Okay, so instead of handling the default value in `parse_object_dir()`
we set it up here. Makes sense.

> @@ -424,11 +430,6 @@ int cmd_multi_pack_index(int argc,
>  
>  	repo_config(the_repository, git_default_config, NULL);
>  
> -	if (the_repository &&
> -	    the_repository->objects &&
> -	    the_repository->objects->source)
> -		opts.object_dir = xstrdup(the_repository->objects->source->path);

We previously handled the case where there is no repository, but we
don't do that in `handle_object_dir_option()`. But this command does not
run without a repository anyway, so that looks like a sensible change to
me.

Patrick
