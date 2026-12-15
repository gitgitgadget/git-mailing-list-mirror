Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338529;
	b=ttIDY0jN5VY1td3Keicfjg7HbyRaCgkgJnlXbz+QQzyLARpxorNSVy52d7jNj/Fhv38e
	 Nw7bE4XzmzO5NR772bsYMaeqhAqbRYOQYd5CYjhIMFwyS2ZbypwyVwkQ1Jxx4UFDXr8t7
	 VRSYvpnSfdOMTCFF8lm1Lcxkd/RPskeE/taUZ++c9jAfpuYD/wWqkfVPQ0drcdU2pouYc
	 5lNy5UE259mKW7MPll7Iz3Pdk0N3Q7pZi4I6KKUfwte/CES6CaGsPR8Y+Sq3y1ltHAKh0
	 7malI2a8hTayiOvHCIIK6iPNNuFAhhHTinU9tBOVvou018t+CDUqsiDkPG87AymQWfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338529;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eYsAdyb/OpACeoooIr5Dn/ctvxmVlc34d77LaIzEpFM=;
	b=kojhrZznVa25c5iAFI/HGihx9VwwNiLraaUeiprx2zS0LWKc0g44PT4CeSScSVuIgVlw
	 8TFYiO7ct94wz9Da3ZzUJqZkRqzQ0DFAPgABiTXinpTPTxq6CSzeSU+cZK1Ci+0c+si9j
	 BFG6H1fpqJgzsYVz3NhF/vMwDEfSWeguJDgdU+GSeyRnDdkTUq0e4N9zje4SYONdwOAEv
	 R19iDRJLAsmx3TS41hK4Sdb9G5Q1mbXenq58Nt2otjuzOtjE6h3YH4xtNaSJRknRMNR/r
	 fskq+7nfsQhat4fAxqQLa0YfM2ZpDydT1KkeYK3pR1kEn7U9ZHjb0+cIM7rrdL+agfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=oIQ5Wc6w;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e6rRYikl;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168B5606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=oIQ5Wc6w;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e6rRYikl
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 6D5A91D000E2
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:42:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 07:42:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797338527; x=1797424927; bh=eYsAdyb/Op
	ACeoooIr5Dn/ctvxmVlc34d77LaIzEpFM=; b=oIQ5Wc6wxsfsXIpa78WqU9oyrZ
	rUvCZgJXjxggktPKIQk2y7ji4zpjWs2bCluPlZA7poZJnVyqguZqidq4jD2W+s+K
	B4KexLGHPPgXM5uUS17+C//mzdavDE8FFvQrJauyFb68w00lPPQdXJpeLGHAShPp
	DwfSvBnCXRCiXBuyFOgQrMgH66x4PRi22ui0FJ9pD5EEkMhCCfOWXM1vK+drYRRY
	5C7jUiFOBdzceQErAAXovNMhInEAaXv5iamXUqqSRsXNDbBj6bZYtrDIivn3u+9f
	KMCgFjUwz9frJqNS+OrX+G8/rkO/n1Tg48Keg2Q2ETfwa9mvp3SmsisEWpcg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797338527; x=1797424927; bh=eYsAdyb/OpACeoooIr5Dn/ctvxmVlc34d77
	LaIzEpFM=; b=e6rRYikl2gnFx6lWzVY15bSK+kXOSB560UOynsJ/yvYFCDf5Key
	ByFYw9sUVkRruIicqbz9LIEBII3ym8mwZXblcCoxALfmlkKG+2llLuLlLEQgj6x/
	PU1CxX9ouLxsrbbhtYkeHPw/YhRDGAcilzS3q8GfIwi5vDaaCvqAeeRSBNOESF4D
	xeqYlPX8AOroeqqMv2PzSW1vmQ8x9aQgoaLJeccdhB9htTEQnYvowyI91qfxoPvb
	UFJ/YT5UL6V0ssFJ+QnvYzrueoA53CQmK2Yb1vDGqkhvIl9W04QClQTJb/sjPlSi
	Xu3KuUV6dlCeJU2N6bDBWddDX1UyiRpuXnQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338527; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VTFaFdubO2B30ihgRx3kU0vAMUsvKgmECtD8WzG7Mq4XkvV
	jA2uNNk42DR67ZW0f07oeDPcHlUARaDRVU0Rprj3AqxkgYrnQO7mnaEBF/BV5oDB
	BfX6PFThWHwRvg5BeZIJwAKBePJP9wwCcROEirX+t/t6mIzHWbMoE/TinIj4148j
	T4rFrOFIs6owzra3cfjnQC5nEceklGdl++Q2Z7nMMdMbwcj55t/MQVoVXEJMcLiG
	YdKfJ7dCalHdnNGt9JZ1g1kiaVurn1m9/F+NGYVtzH0GhEJ2vY+DzszPI58+iiTX
	UmEyeqmDQQ+AWpPYsU0GDcs4DB3+F+XAh0VXqRg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:X+LsMDYJ3t+VgP5SJGi+bjNuV2GmaFX95a0g/XleC/I=:driVFnk6D6yFb2SVTCuLtVaIRo1ab9yBeR4Dfugre/U=;
X-ME-Sender: <xms:nzUhaw7l5cx7F2fVsgv_Aafh1VuLKfL9ERBaYUAB808ABRaJdGS7KQ>
    <xme:nzUha5USZ8giOUDyd-LCYgugSfRPFG1I7ATwwJah1_c01m46VEzf5OQ7WHB87mqRy
    KhuDmjttVPystEVV1D-u5gEOsQ4RMNCyhxIATtZOCxAly68zSO_hDs>
X-ME-Received: <xmr:nzUha83Pbnq5kLo6Pjsp51GoXqOPRC7rhEO9coWr2kDM5MqmoK9fTIrM0MA6oArR-VMofQ>
X-ME-Proxy-Cause: dmFkZTFifSR3Hinq0MD2uxG15lrhXEXxEU6aRGlqz6XnmjG+D+FFsY9wDDvrPjVyYWnC9U
    z7d7rvUrQyGWTdXhUi79aHFfTiSzbZmBJmobMeexNCdW4YD0wvmtfBrcWubTzjlQBkuPMf
    DK7YRkUgabFEEsc2vrwd8H/DbPF/ldf9Y496avnK8Nq5mIJn1SFxDIFhGZtmxbsczd7OI/
    kZnPkw65fM0KqBLg53KNd1tsNxipl6gvZkzKo7TTbSz/BwYSWoS+KJvZVNSBGoLRVFjz+b
    4Ii78FeZd1XatprCFyZAr8YeHuUkNtVCXqb6pRPtGb3TYTrbhmizpSKpByDfQBCNkzQhGn
    1XclnPeppP6aZHApUWmgKoM5VYCp+7J3flT5rDC31fBMo/Vp/Pr3trksn+rywrUyWc+xTF
    nwdgg2ZAsh5vioxA7FeC0XrWdUI4DxsPjjXEThQ1NYW2WZFTgOg5OZmf082xKg1z4CcE26
    7tYZNjN8HSdf/Kwxay73iYGHyzcpPTz3WvHmicWp5smOMPjCRrNUXBO5GW9HwRx7APqyRQ
    dYCrKlAfex0a0y9yRYoS1xJ/c/BHqzi91qjMSC0zIer/5EGbY2Ck0p+MqbEv494nJxdefY
    BvmkdMyI1COEBosAlQM+az3NUYo1QfxT92bkE5/F95F7lwQI7whKR7WhacdA
X-ME-Proxy: <xmx:nzUha-0rp--f2XsenQ2JQUdy0aerF5jjt4COqHK8tnuRoLLPDeFlqA>
    <xmx:nzUha38dgqqoEtpSuxjl2_MQCcH9ppSmYrQxyfcPZmVw2ocBTfYgiA>
    <xmx:nzUhaz0qjN05hsWwVHFpOs0XFEQJuyhskEpckGSJI9vTUdUIys8hxg>
    <xmx:nzUha8_Tr4b5SSSuA6ZSsjZfelbn_8wJOwrQZJW0_1gMWCNpwc29iA>
    <xmx:nzUhaxXpeMEXzA2gJp2-JUIDYEy2BrQs_rdJG58U29k_TcEwVolE-C8b>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:42:07 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ff8a23d9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 12:42:06 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:42:01 +0100
From: Patrick Steinhardt <ps@pks.im>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH 3/5] revision: report errors from add_reflogs_to_pending()
Message-ID: <ayE1mZ_wO3PtyS6H@pks.im>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
 <20261209182341.50308-4-amanganapathy@gmail.com>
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
In-Reply-To: <20261209182341.50308-4-amanganapathy@gmail.com>

On Wed, Dec 09, 2026 at 10:23:39AM -0800, nams1570 wrote:
> diff --git a/revision.c b/revision.c
> index c8bf2ea64a..372d15a97f 100644
> --- a/revision.c
> +++ b/revision.c
> @@ -1713,9 +1713,10 @@ static int handle_one_reflog(const char *refname_in_wt, void *cb_data)
>  	return 0;
>  }
>  
> -static void add_other_reflogs_to_pending(struct all_refs_cb *cb)
> +static int add_other_reflogs_to_pending(struct all_refs_cb *cb)
>  {
>  	struct worktree **worktrees, **p;
> +	int ret = 0;
>  
>  	worktrees = get_worktrees(the_repository);
>  	for (p = worktrees; *p; p++) {
> @@ -1725,25 +1726,32 @@ static void add_other_reflogs_to_pending(struct all_refs_cb *cb)
>  			continue;
>  
>  		cb->wt = wt;
> -		refs_for_each_reflog(get_worktree_ref_store(wt),
> -				     handle_one_reflog,
> -				     cb);
> +		ret = refs_for_each_reflog(get_worktree_ref_store(wt),
> +					   handle_one_reflog,
> +					   cb);
> +		if (ret)
> +			break;
>  	}
>  	free_worktrees(worktrees);
> +	return ret;
>  }
>  
> -void add_reflogs_to_pending(struct rev_info *revs, unsigned flags)
> +int add_reflogs_to_pending(struct rev_info *revs, unsigned flags)
>  {
>  	struct all_refs_cb cb;
> +	int ret;
>  
>  	cb.all_revs = revs;
>  	cb.all_flags = flags;
>  	cb.wt = NULL;
> -	refs_for_each_reflog(get_main_ref_store(the_repository),
> -			     handle_one_reflog, &cb);
> +	ret = refs_for_each_reflog(get_main_ref_store(the_repository),
> +				   handle_one_reflog, &cb);
> +	if (ret)
> +		return ret;
>  
>  	if (!revs->single_worktree)
> -		add_other_reflogs_to_pending(&cb);
> +		ret = add_other_reflogs_to_pending(&cb);
> +	return ret;
>  }
>  
>  static void add_cache_tree(struct cache_tree *it, struct rev_info *revs,

These changes of course cause a change in behaviour for any existing
caller. And I guess that's fine for those callers that get adapted to
check for the newly introduced return code, because those would get
adapted to bubble up the error.

For `add_other_reflogs_to_pending()` we only have a single caller, which
is `add_reflogs_to_pending()` and which you already adapt here. But you
don't adapt the callers of `add_reflogs_to_pending()`, so those may now
regress even more compared to the previous status quo because we may now
process even less references.

> @@ -2951,7 +2959,8 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
>  			return error(_("could not read references"));
>  		clear_ref_exclusions(&revs->ref_excludes);
>  	} else if (!strcmp(arg, "--reflog")) {
> -		add_reflogs_to_pending(revs, *flags);
> +		if (add_reflogs_to_pending(revs, *flags) < 0)
> +			return error(_("could not read reflogs"));
>  	} else if (!strcmp(arg, "--indexed-objects")) {
>  		add_index_objects_to_pending(revs, *flags);
>  	} else if (!strcmp(arg, "--alternate-refs")) {

But there's only two callers anyway, one of which you adapt here already
to bubble up the error. But it still leaves "reachable.c", which we need
to fix.

Given that it's only one more callsite I'd propose to fix it in the same
commit and then document in the commit message that all all callsites
are adapted accordingly.

Patrick
