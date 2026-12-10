Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905081;
	b=3667/3P17nix7nDe/SL1oZwt4g/dxvKIW12962YUEH3cDYOfgmxsaILxkju1cx7ji3yG
	 ieCT6MZsbvApO6W0xxG/TV2VDnjr6g7uZ3YuiQh3VnB4kHdqdn5ybzVvJMt/da05II/Dm
	 q00M6S3Br9//SF7ark1EQ0/BseE1EPCRGuvfSx2L5G0kBsZIAGuWgeLEO97L2R6ni1vQn
	 Qxte4ErxcsLwDi3EJcp/P0lDICH3WRFpt4ulx5z0wRmDvabT+KwwiTCRY4L3mkffYRYYe
	 zpbdwm+W67e89nvbuP0n6MhWRVTh02fOoY6AqQrflugYXybZbHp8aHj2ckZK9fleXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905081;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BX5pEZHkhyB2PcFGYZ2VbpFj44+sI9R0vc+On8HYSig=;
	b=vZuaDHyD+nZp+MM0la3qIRtPVo4fN9w/rHVIJqYDkW1Pm8yEyIVzKNMUO+3yw4PLmG83
	 4EbpdrtGbNI4FP7iljZfoDJKft3uuiVVUrvV+6YlQtlygf5S3JB1vPWR4tWd9EoV1TJGr
	 tnipOwTim8gUT9JxAlvfeaVxGcrLhnZZYrnnInjoH7fCfTgZtLhkKOgLEFhVZPve2Bc27
	 2By2WjVMLtre4gooaCqd0Lsvbg958V03YZdVH4Cb7576qJmtXBGjUR4L14xbp1mo6VmYq
	 QLecKa8RHY5b7FpJwS+heqnjOIRzB3XE8ak2tTbd5hUxbfubD8owjqQ5bE8gVqXGZAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KArDFHYB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m5ecT7Ba;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99563606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99563606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KArDFHYB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m5ecT7Ba
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id C0418EC040E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 07:17:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796905079;
	 x=1796991479; bh=BX5pEZHkhyB2PcFGYZ2VbpFj44+sI9R0vc+On8HYSig=; b=
	KArDFHYBHlvEZvf+0nEt/7RJxjvms6Dkx6eiwQnlKE22Pm4rzquvdM4T5Dzpo8Lj
	o4aMYaGFpE87qw/5etkQuLeSP3GwIWp3ZEGGOGRmXirxT6mD4mjTY5Pwv3vlEWBN
	Nppk2sOA8D7K67pgijA+fOz8wzuWDhwXid4zFDOH+PC2MALUQmWcKykKKNDJFz1U
	X0aGgiRC1wbkFyqUZMWSLIMBC/AvS03uDshJ3BwGvrv5gJWRhQNdGvK/Jc4TrxpP
	iVmNKUSRHRd6gcgI2dj/LO1+VBx+EMuKTuSWH4ug1MUKeBu9ucG5k7n08171gRRA
	jj7zqbONhrubRbkvqw/N9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796905079; x=
	1796991479; bh=BX5pEZHkhyB2PcFGYZ2VbpFj44+sI9R0vc+On8HYSig=; b=m
	5ecT7BaymGxnoHexgjsqh0dlrhtN+AppqJEJewhlqmhvvZ6jTVqPXqIB0zERbveY
	PF0sc42COiAfN7UicYvxpJQim1AXEOWj00KY1q5kO4+vsZhFUEhqOm+z/6K9EWaB
	7LHjlpbk7Os5L8kTbCNGh+IZdcI/fPjwsp1gBt2sRkA9ZBKj46KDUVtHOOKfRrfq
	ShSYe0x0pPRi++lXDDXGnfnB2+Uz48xICpcg/sFsSvRwV0pTJqvYJZ8rHecKoOpo
	ak5gPmXbGRQvtHlcJRSw/USL+KrFJMWzY2X3RmXrbFBPCPSfPAf4Z6P66cVQaPR1
	PzRiwF8VnwnQ1cO6Rr5XA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905079; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bakITgOL+lvsmzUCHZtbGc8I4e90f6ytd7csenxkEAQkh68
	rsu/uL7qoJ9zuGFnF/9MOgN+a3nrFtKfJqo0wUpPmTUJLRMzQnflrARFYkXbW/ft
	+fcS/f4je2NjQnFoXszkbImFQKwdFxGHVzVqYqORJXGbMAMb3rTgm3DpIWTthz6G
	jA/yGrh9UrRuu5pIO4c6n32Y3Va6wL1DbNyq5AsbBvTCb8wO4FjC4wWZ0FpFnApU
	r7gbIfqIFI+SEu80+ZWynKUGBxq/CJogjv9kX0+xpPIvsQbILBz5W9456pc9/6m/
	fg1P2rGAdOx0DxCHT+k/SABYSCZFO19yhlgsQuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ET9Qt00/ZVqLJywQjJldjYgJH5nIYlA68Ceax6goWSA=:pDn/2h8J/JCvZVXap5TsWQLlR8AgUaOt2y/FzTdj/0A=;
X-ME-Sender: <xms:d5gaayhmqflzph-39n3HRODzd1vlTNoJcKDHnW4dcBFcmgENNCB7GQ>
    <xme:d5gaa5AOXDSC50LvAip5wNbqJNPLvAcCjMNAFRRJ4zCT3l92azWYeqG7m3KGheBLx
    SDV24TGMIJQ04ONTKITS-r7Y0oICu0trHX6FWVf8wHUxCGhotW2QQ>
X-ME-Received: <xmr:d5gaa3uJUIHOouVlNJ4-RyYci95kkA-tR9cdV2Ptg9k_Rogq5g_BBLOR9DnQjg9Bg9l_Rw>
X-ME-Proxy-Cause: dmFkZTGzUkltL3si1NSmnZjJjrTQ5afFYHdznyAV9w5vWfm02LxjdXKmsfgPjj8Ch4XAzP
    rgbPxzN9ooAH/JJy2tQS5HIBRwEAc9rrK02+saCeKNo6rtTWjlHvLmwsOPlO8U89gX7Xzl
    358Qh5FUtxYeMp0b5u0/2eAtzQ/wgUzWH3bZyfUORlMDA4HRePgVgKrHcGfbRga7ilXJDc
    /TTEw9FXUYYFh+flDe2olYd/TN9vQZVSj5DNoRe9eI7gxw6aTmT2Ucdz2mXgJPDal2EJst
    oNhC2QuCJiIGRWJRGkMAU8zKRZWeKH++d/oV+HqfrIrtI9CkP8VV8BKOIJXeWvFvySW0f1
    fxl2oiG2lkZrq9ghCDTKZ7iHjv0BlPFO2BbxMA0bmYBw/8CZ922tSnX/UgXuiImuG7ceuc
    6P+ADEIR4WQvE8+nsYJOfAyX/wtnzeOj0yVKTt6mRw9qnObxtc947SvJ0okVuSKopoV8yu
    EaHdJwJATHIbCWvr3AkkptOLV1lYsYzXLpkYWGV31v+4j7WgjS9Y3sDa/KjxT/9Jq3OJp2
    z53XCPhnVINaZ6kCQ69TcIuiuqwlquNayiyEBFMisahJEv3pDNDJa3w2quIe1RUIKz34UE
    k1U0G7es4hX7s1dHi8OczFgzoFs96JQKqjeUsGZjAhkcLDYlOhUqPf+HgSDg
X-ME-Proxy: <xmx:d5gaa2ZUDfpSqvi5W4Luk32nZ1IojcUgpsLLcBf5qzoNXTaYfvU_pw>
    <xmx:d5gaayURT50oYMiQhS0N4F73URlHGJrEvigvj5jv6liobmhR0MSyoQ>
    <xmx:d5gaay52xYV9orLxwYgrfMz_6-OOrMZ9zzGY3dxNpqHDyLraZ6UmTQ>
    <xmx:d5gaa1hYPQ-5PqhB24xLcdB7yJk0LDmIhLUOLw-1dvqB_lLo2XoCjw>
    <xmx:d5gaa6SDtB-50Mu4wC7sj5RC5AQne70tI60rLUEGDhqBJiT18QgMYbna>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:17:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1a5114cc (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:17:58 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:17:55 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 5/7] log-tree: recreate temporary object directory per
 remerge diff
Message-ID: <axqYc3Ez6hOZmaoM@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <c3868a455b9b61bc62dbd3fdf2ed31d8eff2f73a.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <c3868a455b9b61bc62dbd3fdf2ed31d8eff2f73a.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:50PM -0600, Justin Tobler wrote:
> When computing a remerge diff, the objects written while re-merging the
> parents of a merge are staged in a temporary object directory. The
> directory is created for the first merge, its contents are discarded
> after each merge, and it is only removed once the revision walk
> completes.

Only having read the first paragraph, I assume the problem is that we
prune the staging directory's _contents_ instead of pruning the staging
directory itself. That's of course quite different semantics compared to
creating a proper transaction, where we'd discard the transaction
itself, which is equivalent to discarding the complete quarantine.

So fixing that makes sense. But taking a step back... why do we even
discard the objects repeatedly anyway? Can't we just keep the same
quarantine directory going forward?

Also, another side note: now that we have a proper in-memory object
database we could in theory even avoid writing any data to disk and
instead write it into the in-memory store. The one downside of course is
that this may cause us to allocate a bunch of memory, but I guess we'll
have to hold the objects in memory for a brief amount of time anyway.

Anyway, that's something we could think about eventually, I don't really
think we should focus on that now.

> A subsequent commit converts remerge diffs to ODB transactions. A
> transaction can be aborted to discard its objects, but it cannot
> discard them while staying open. Prepare for this by creating and
> destroying the temporary object directory for each merge instead, which
> maps onto beginning and aborting a transaction per merge.
> 
> Recreating the directory for every merge is somewhat more expensive, as
> each merge now has to create the directory and rotate it into the list
> of object sources. The following benchmark computes remerge diffs for
> 3000 merges in git.git.

Okay, this confirms my understanding above. Still, it raises the
question why we even discard the staging directory repeatedly in the
first place.

>   Benchmark 1: git log --merges --remerge-diff -3000 (rev = HEAD~)
>     Time (mean ± σ):      8.708 s ±  0.288 s    [User: 8.318 s, System: 0.323 s]
>     Range (min … max):    8.340 s …  9.112 s    10 runs
> 
>   Benchmark 2: git log --merges --remerge-diff -3000 (rev = HEAD)
>     Time (mean ± σ):      8.807 s ±  0.268 s    [User: 8.276 s, System: 0.461 s]
>     Range (min … max):    8.515 s …  9.190 s    10 runs
> 
>   Summary
>     git log --merges --remerge-diff -3000 (rev = HEAD~) ran
>       1.01 ± 0.05 times faster than git log --merges --remerge-diff -3000 (rev = HEAD)
> 
> So while we do pay a small price for recreating the directory, the
> difference is likely negligible.

Certainly looks acceptable to me.

> diff --git a/diff.c b/diff.c
> index 6f92c97c1724..f91629d47a17 100644
> --- a/diff.c
> +++ b/diff.c
> @@ -7511,11 +7510,6 @@ int diff_result_code(struct rev_info *revs)
>  	struct diff_options *opt = &revs->diffopt;
>  	int result = 0;
>  
> -	if (revs->remerge_diff) {
> -		tmp_objdir_destroy(revs->remerge_objdir);
> -		revs->remerge_objdir = NULL;
> -	}
> -
>  	diff_warn_rename_limit("diff.renameLimit",
>  			       opt->needed_rename_limit,
>  			       opt->degraded_cc_to_c);

So instead of maintaining the directory here in the rev walk we can now
maintain it in `do_remerge_diff()` completely. Nice.

> diff --git a/log-tree.c b/log-tree.c
> index 6fca377ed190..a9026a417688 100644
> --- a/log-tree.c
> +++ b/log-tree.c
> @@ -1037,16 +1037,11 @@ static int do_remerge_diff(struct rev_info *opt,
>  	struct commit *parent2 = parents->next->item;
>  	struct strbuf parent1_desc = STRBUF_INIT;
>  	struct strbuf parent2_desc = STRBUF_INIT;
> +	struct tmp_objdir *objdir;
>  
> -	/*
> -	 * Lazily prepare a temporary object directory and rotate it
> -	 * into the alternative object store list as the primary.
> -	 */
> -	if (opt->remerge_diff && !opt->remerge_objdir) {
> -		opt->remerge_objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
> -		if (!opt->remerge_objdir)
> -			return error(_("unable to create temporary object directory"));
> -	}
> +	objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
> +	if (!objdir)
> +		return error(_("unable to create temporary object directory"));
>  
>  	/* Setup merge options */
>  	init_ui_merge_options(&o, the_repository);
> @@ -1083,8 +1078,7 @@ static int do_remerge_diff(struct rev_info *opt,
>  	strbuf_release(&parent2_desc);
>  	merge_finalize(&o, &res);
>  
> -	/* Clean up the contents of the temporary object directory */
> -	tmp_objdir_discard_objects(opt->remerge_objdir);
> +	tmp_objdir_destroy(objdir);
>  
>  	return !opt->loginfo;
>  }

Okay, with this change it becomes quite obvious for how we can now
switch over to a transaction.

I assume you'll also drop `tmp_objdir_discard_objects()` in a subsequent
commit?

> diff --git a/revision.h b/revision.h
> index e5dabd18ce1e..afbf83e20fab 100644
> --- a/revision.h
> +++ b/revision.h
> @@ -391,9 +391,6 @@ struct rev_info {
>  	/* misc. flags related to '--no-kept-objects' */
>  	unsigned keep_pack_cache_flags;
>  
> -	/* Location where temporary objects for remerge-diff are written. */
> -	struct tmp_objdir *remerge_objdir;
> -
>  	/* Missing commits to be tracked without failing traversal. */
>  	struct oidset missing_commits;

Nice that we can even get rid of this in `struct rev_info` completely.
Being more encapsulated to a specific subsystem is very much welcome.

patrick
