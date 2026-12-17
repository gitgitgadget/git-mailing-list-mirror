Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519651;
	b=PqVR/xkRts0YlDDT6PLJEqrxMMSraayvnp6bs7WmW0PKLe3uVw0NxYi/XYosf/iGPEwB
	 O7Q8tuTCVJ1jtdq6j4BZRdmWDoWEIYdutS82Uz4+wveQxXGT2Yu40WeLzDY0bhqaNWPen
	 rZ/kobRJJM0mHZAmzEYsleHiwV0Q6Vtmdx5AzGRaNgff8zdAj8rn6qzy8DgUOm7FGBnf0
	 i3zG0XFjURVOnuu4x39gemPyS8ExCU8ssNpV1mzLiCN3PjozbTDsC3FNoRRy2Wbd6zgFU
	 YnIAyjquyXOYlkbCiK3kEr/VO03CvaoFIo+4jpmDeb4xp6bhi8pW2W/yxuqjSFqcgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519651;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4MyXa3aaZRCauiAC67X/6PRg3mNrq5RG2/mEAWMinL0=;
	b=PbJXBDdkIMp+9YXMbTOVESNBvwNNhv+fQxwbprTE+QTSzuVGQRmFrpxUJsA6IrDoJU+3
	 JcvKf+hYgiEeuDzRyg18oFnkGIllAf9JF21oNXWH0iKN1p3Gt+Y7uqIG8aXxagbxQN22U
	 p3ec/xUkn8UD8/l2FQHrYjJ4rpR8TvntM/HGQDkAGHjr9pdD1gB//mI3ZWEBNm4pyN4bk
	 udirw3XI3uQ8rpzPzLAVZ6TBlEvMhieAazwi3F5y28OfHgb11kxHeya9ibchLmoWj7OTV
	 33zjoLshBrdFV9LVFFvL5xdMHt21DRmPiHX+MhtMskNhDkIi2tQ40ThaUDf6MotaDqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IwKQ7xru;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RQEYTwXT;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E43F606A323
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E43F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IwKQ7xru;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RQEYTwXT
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E0F667A0128
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:00:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 10:00:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797519650; x=1797606050; bh=4MyXa3aaZR
	CauiAC67X/6PRg3mNrq5RG2/mEAWMinL0=; b=IwKQ7xruQQfMZZz1aPpOSyUuYT
	xERFO86KyrO3rlKXug9aYcI4T3anZd65/ivXYw1bMNE+Nsr6bGjvEI+xy0f95uzb
	SGpTp2cJKmTEkxejbRWsZTPMv5Y7StwANDaJhXQbzLzwaT3bRBheZ29z/T+6FCPa
	WHjXv0MT7yAzld/HrjIcbxpRe/B4yCUfwAX4TQ2E6Mh/LZYLtQDdTDSp8chK4gOw
	/8Hha60BLtpVK0GIvWqzcVm20y9cBaHXKjwlNxnYp6BUw7swvYbiVZuGW1NpKnBH
	3ASMm7KhoDYXxz87Xrf2qbxaFmtLM4UL41VEyqT2wZhTXdnFZ6mhvNoizrwQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797519650; x=1797606050; bh=4MyXa3aaZRCauiAC67X/6PRg3mNrq5RG2/m
	EAWMinL0=; b=RQEYTwXT89wfJV/9E+cGtEP4mjcuJjpf1MtY1YPSkfV92RyvMwi
	mfeptiZuW73xb4UVtm+4AXVKK2gDVJZtTOjOm5FoqD6E3nRx2+UNZPqbOUBa/bJT
	xlMx/vbbi8CvI/E3Fl5vX6oast4RA7LSy5k/yMl/5yhc+nCFVgLwg9Ei1JhUCaJe
	rAhRXIqP0rPTL47MFwbeM7Hy2Zts8x2v604rPDOs7mEUH3U2CipI0b877Hdm+Buv
	8r0nsbbc7gG4deGi1LddC5D9xK/TrsTpL6wJ1f+bT//9kQWjAlO9gCAN7RU6kmCW
	AunjLCHxmPsbnnNdwIl/qnxzSc/+7+lq8KQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797519650; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Wg5Pi/p9PHllgD9Ks7AwYGnSSVT3iwaJsV/yEIvh87kgRob
	mvVTFc+Rjju5VyHYtsgf5zc8BS0xIeb0vh+DfejocQ8w4Qq9EXN4oH5GAM+MBSaE
	oo4BUEPp2QhQwejLgvgrh+pkS/0yahk0Xjg4zJoZ36mVXXbeNfrV6iG14Kiey2s6
	NwpkrWHNRtniqpw67B7sGySIj0slEuA7OeodhgGWoMjf69w7Zl2ETow2iuY+SnQ2
	xnUQIGXkw5Nc1poNHKr9zYG5hhxEYCoy8RsJ1A5HWRdFv/O6VJr6At3ASrFnvuPf
	KZw31bnncCIp7gBl/lbyVHAywM9BmmTb40bNo4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:u1REdViPEPM6+fysXjLAfGyNFR6Prisf9xMKg4puVww=:sJBMSs3QDBfnjZ4miefYsUki/jkZkkRuZ1rismd9tGk=;
X-ME-Sender: <xms:Ifkja9VVyXHHGXYtFk9gn8GgL5lK-VgU5Ii-uXmSSIm_UeikVebeMg>
    <xme:IfkjaxQrpCP7YEh80vDQtOz4pCnQoC6vmveftv-HxVIsah9NQe09uS8kcoeENAPv2
    u3mHqWTTLuzYhINGt4XiHbvgeuegg1Y883rmxNcGlLa3o9Lm5soP1k>
X-ME-Received: <xmr:IfkjazOqzQKfG3z_UUE5IlWlPtY_6d48ZHgAOX8rwmY84YhCjH3Yqdioip2Tvvq4-JbHUhc>
X-ME-Proxy-Cause: dmFkZTGRRNkuA84huUtopo8wzqP5FHvYhWGamgNMeWP+kqnaHY3qCTqq6nViGGeiG9QGaI
    Kdfnd78mQdEzqU6yjKO3Jy7+RwJ0zpcinmtfl4cm7W3uQh2TDQzk2Z0POTqSSXzjmkhmzO
    hT9LbXCUGxDoicXf8+Nmm89T4vDu49qduxqEFNPIafh2S9SkP8ALB2vHZPETMSjPgVyFmm
    NDeequAQsUNrJgXnmBsoruaAWJRkZdHzunJDLqTDhbAnXqY3XRMxdmOKlnQYM9RTvBY/6k
    59M3SrHEBkqo/yqkPt5NO2157DM3PX7dVyrL2DiGPmZbTSuU2vct6yTW1bRt/pTr0SbZD1
    EChIJapO9oxYnkGHWRPAbxSjQKSEYnhl+WBL11vBllO+VvS09JtYbSYS2aY4KUDmd73U1j
    8t8wzfRWB1MdV/uTl5jqNVH6S6DB+J6KidqEyoRAY3Ac7sKsJoSjluOqzaqMGeJG7roqmN
    P3jPR9YgURgNDCDFU8vEr53SG4xUARw7hVIUE+J2iyAQfyPP5eh/lcp4Dwk20EOeYLMjcs
    tX9qaDLZ+Gk7HNttW6XHtEv0Y0KYdzbl8IZnqtszseRmkhty9IBtI8T0YNSSl/JDEGAcV4
    /tK2HNGznpjJaGJj99AhID4EElUW+fY96+KVirDnLNu0VN2u4OGRyUERXSQQ
X-ME-Proxy: <xmx:Ifkja3S5bP2_3c9sq4PWggdl8I_U_ji8dnNvvI811637vBE7-s_uVg>
    <xmx:Ivkja5j9Totvl1oREE10MHNywIA5pVEFnTbDjmLCsDUE3DQ3ewoLWQ>
    <xmx:Ivkja4-oyG8iZLb9FTOL44gH53He9wPSFXHspaDDV4o3e79q0zAdMA>
    <xmx:Ivkja4G1vFOGdyL7EuP1i6HLwzpf01mcFE1pd_B-_wyDBsFpz9Zjiw>
    <xmx:IvkjawHbUhWmDrZtaTw9zFMeqb7jSMNcHmaAihw61zJo-xAuArv-LKqk>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:00:48 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id aa395aa3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:00:47 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:00:44 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>, Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 2/2] fetch: document that --prune-tags needs --force
 to update tags
Message-ID: <ayP5HCAVvzW49E-D@pks.im>
References: <cover.1797430656.git.orgads@gmail.com>
 <cover.1797497491.git.orgads@gmail.com>
 <ccb192c0d09cf71b67ad809442dce064ae375fd1.1797497491.git.orgads@gmail.com>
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
In-Reply-To: <ccb192c0d09cf71b67ad809442dce064ae375fd1.1797497491.git.orgads@gmail.com>

On Thu, Dec 17, 2026 at 08:51:45AM +0000, Orgad Shaneh wrote:
> The PRUNING section says --prune-tags will "force-update those tags
> that differ", and the -P option help says "clobber changed tags", but
> a changed tag is rejected unless --force is also given:

The "also" is inaccurate, as technically speaking you _only_ need
"--force" in this case. But that's splitting hairs, probably not worth a
reroll.

> 
>    ! [rejected]        t1         -> t1  (would clobber existing tag)
> 
> This was true when --prune-tags was added in 97716d217c (fetch: add a
> --prune-tags option and fetch.pruneTags config, 2018-02-09), when all
> fetched tags were clobbered. 0bc8d71b99 (fetch: stop clobbering
> existing tags without --force, 2018-08-31), by the same author, then
> required "+" or --force for any tag update, and meant it for all
> fetches. The docs were not updated.

The last two sentences read quite weird to me.

> diff --git a/Documentation/config/fetch.adoc b/Documentation/config/fetch.adoc
> index 00435e9a16..20db14dbfd 100644
> --- a/Documentation/config/fetch.adoc
> +++ b/Documentation/config/fetch.adoc
> @@ -47,8 +47,9 @@
>  	`refs/tags/*:refs/tags/*` refspec was provided when pruning,
>  	if not set already. This allows for setting both this option
>  	and `fetch.prune` to maintain a 1=1 mapping to upstream
> -	refs. See also `remote.<name>.pruneTags` and the PRUNING
> -	section of linkgit:git-fetch[1].
> +	refs. Tags that changed on the remote are not updated unless
> +	`--force` is given. See also `remote.<name>.pruneTags` and
> +	the PRUNING section of linkgit:git-fetch[1].

Isn't the ordering a bit off now? We talk about "fetch.prune", then jump
to "--force", and then back to config with "remote.<name>.pruneTags". I
would have rather added this new note about "--force" to the end.

> diff --git a/Documentation/git-fetch.adoc b/Documentation/git-fetch.adoc
> index 61fed797af..8dcb814fd4 100644
> --- a/Documentation/git-fetch.adoc
> +++ b/Documentation/git-fetch.adoc
> @@ -155,10 +155,10 @@ references from multiple remotes to the same local namespace.
>  
>  Since keeping up-to-date with both branches and tags on the remote is
>  a common use-case the `--prune-tags` option can be supplied along with
> -`--prune` to prune local tags that don't exist on the remote, and
> -force-update those tags that differ. Tag pruning can also be enabled
> -with `fetch.pruneTags` or `remote.<name>.pruneTags` in the config. See
> -linkgit:git-config[1].
> +`--prune` to prune local tags that don't exist on the remote. Tags
> +that differ on the remote are not updated unless `--force` is also
> +given. Tag pruning can also be enabled with `fetch.pruneTags` or
> +`remote.<name>.pruneTags` in the config. See linkgit:git-config[1].

On the other hand, here the ordering reads fine to me. Probably because
we don't jump between talking about command line switches and config.

> diff --git a/builtin/fetch.c b/builtin/fetch.c
> index c646bc6698..77ffb1e814 100644
> --- a/builtin/fetch.c
> +++ b/builtin/fetch.c
> @@ -2627,7 +2627,7 @@ int cmd_fetch(int argc,
>  		OPT_BOOL('p', "prune", &prune,
>  			 N_("prune remote-tracking branches no longer on remote")),
>  		OPT_BOOL('P', "prune-tags", &prune_tags,
> -			 N_("prune local tags no longer on remote and clobber changed tags")),
> +			 N_("prune local tags no longer on remote")),
>  		OPT_CALLBACK_F(0, "recurse-submodules", &recurse_submodules_cli, N_("on-demand"),
>  			    N_("control recursive fetching of submodules"),
>  			    PARSE_OPT_OPTARG, option_fetch_parse_recurse_submodules),

Looks good.

> diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
> index 0c65d24e4c..21142bc59c 100755
> --- a/t/t5516-fetch-push.sh
> +++ b/t/t5516-fetch-push.sh
> @@ -1191,6 +1191,26 @@ test_force_fetch_tag () {
>  			child1_tag_matches_testrepo
>  		)
>  	"
> +
> +	test_expect_success "fetch --prune-tags needs --force to clobber an existing $tag_type_description" "
> +		mk_test testrepo heads/main &&
> +		mk_child testrepo child1 &&
> +		(
> +			cd testrepo &&
> +			git tag testTag &&
> +			git -C ../child1 fetch origin tag testTag &&
> +			>file1 &&
> +			git add file1 &&
> +			git commit -m 'file1' &&
> +			git tag $tag_args testTag &&
> +			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
> +			git rev-parse HEAD^ >expect &&
> +			git -C ../child1 rev-parse testTag >actual &&
> +			test_cmp expect actual &&
> +			git -C ../child1 fetch --force --prune --prune-tags origin &&
> +			child1_tag_matches_testrepo
> +		)
> +	"
>  }

Should this test maybe be extended to verify that "--prune-tags --force"
also prunes tags that don't exist anymore, together with updating a
divergent one?

Patrick
