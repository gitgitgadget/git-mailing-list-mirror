Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628076;
	b=ComJYQugyl4BhJfYS6S6cOFCYoPPsGPOLnW2CVEf3IY4Jz6Tmsddsztcs2wZ8HBwq6Vk
	 sLRpcYy14DzomFA9t+OX3qE/glQwONh6Fwwt+gkHcEFX8XJ/pHqYeabOD/JvT5elVrYAb
	 Hl/cqDEVttKSuGPfMaBd4IpCeIWN1tf6up7PDINLRV1GRplf357kO9mozbaYYYLwpCsrq
	 1HjYb1OC9T5riw/j7D9K462olwk+CqeaK0LvtNX082AsBa+v/uT+qMgKwFCWvZD+JOFwx
	 H5mTZRNknouj97yUWO4IIBlBBC6YFSIc3hrBdCTtwoqHaO3z+yuG3Dsn4eeKIIYFS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628076;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XwML22aY6SNL5PQ7BZbT+yrwAAXgSPx33whx1fVs590=;
	b=UASiiVejL5jxwrdIm/tkU5mJ72EnFOzG+NJjeISU9nrtjawOFiuw3j69ZxsWHhtWg4VH
	 Fj+4GOgqxAcZ0UUMFoa3KHXP4AR8nOto0egyVW8ehW7x8L4s0wyuDrdFYlCYJZ1unKOWd
	 RCVn0DgAUpYQWwmtUlc7ORCatFHErNPGNk5KZa8VrC50gSmJl+BvO6PfpqthmbDh8yAf/
	 imy3e3BczJ1oOIGxVeJwOaoBM4skdeDtFGFVkoyOCBzE8xNWqkbQ2tNXr+zEDnf4zHTmv
	 n6SAWYshplbpeeVnOk/JixDxbx6mECXeyM68NWMq74w7/Fj7bS4/kU8ALRzU4ySeQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=b5z8WQSi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xMZ7GgvP;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D16606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=b5z8WQSi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xMZ7GgvP
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 9C51E1D00110
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:21:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 02:21:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796628074; x=1796714474; bh=XwML22aY6S
	NL5PQ7BZbT+yrwAAXgSPx33whx1fVs590=; b=b5z8WQSiBUrmWr8Aj12vJF05O8
	fI/NDyrynQssQF8gnI6D21Di110kO55pmblQHbo0Y9GdgSVtNrhjQ2clTylC37br
	CSaoa16YbKQE9IzGJIya2HPh5ThmqPAx0Vyy+jCSc2yV4OzOeuLTatH4FI3le6mC
	NqBdc5XQWyFM3hVtTk1q/VskGul0ajSRxC4O7ylawX+JLO7EZpsbSYXzr1Lk7n97
	wex0HRRwzyf38VH/l9h4ZY23+oYhSWO7f5yLEW5WQb05i0ENgg+rLIPbfPjbz/uw
	sHvtR/V+k2tmUPStgz5MWgjgDNDsyG6eekUJEqcdUMd6RDT8tidXTFpF2/Ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796628074; x=1796714474; bh=XwML22aY6SNL5PQ7BZbT+yrwAAXgSPx33wh
	x1fVs590=; b=xMZ7GgvPyLZl0K7zpiVm0uKkYf0Vq8CWhDUClUUb0b4EDcxMi9e
	VcTeh9ss8nWf4FBmnjweTaVIyPEeCJhl7u8FJ5n11e5/qQ4tXkHyEf5V8oeUTXsK
	W3ft4b4e+aMLEJiiiF6wr3jLxrUhze8+ZTH0ji/JhbreC1weTrzeBnx9EwgQ5lVY
	fbdHe4LXOovzF3mw78bU52YsAlY+4wIoqaGW6DT5wkYxzTVr0wy9Xk32J/9W/KCO
	dhfs20pjwPaQVwpkO3DXZ+q8zZKweEMVMyYdSzolfuO71Tl51JDBwfd3SFFNOJ04
	wVBbS2XYLMdYL2s0oStxB04AreXqXAPTaZw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628074; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:a9jGcFEUgFhKk+ah4owiOueVU15jkpsInxGcDCFg5f6XnE1
	zIXjSaTFpGcMl1G+oFQk5/P1PZiX/8lQRQQAIJjl3oecNef45FNrgfR5le0CPeKZ
	a08ZZJoJMWGTyfYjx5e8EuboKnhlrkARaLjjZQtGJTryU56avbXAgFII8IbixOMF
	Tbob4zSk9ryh+8yqv3xvJd12zUzyQIG92ZYD885pqMM6l+gEAv5OKydfJKcOltxN
	g4MeOBAPGi26ZVbR56wVgngqMAK1tuQYN/VFviklV9TDuj2+UYqIcSW1iu2p03L4
	qds9Ok9MNi70UptfiFj284Zo2JAC39G1B8jFyWQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p8YLsQJ0iGowfUdmdGjWtRU65oDrNWSiMBEi6XqnfA0=:UskBAHISIS3MWXwrT3JUYUBbMaDSQ616elWUR01emyc=;
X-ME-Sender: <xms:al4Wa12lmuUbP__v1yPPpVktg7yKLXbuM3L2gIDdK4suF-FycJRl5g>
    <xme:al4WayGWuaODfmxTKWDxy8sG9N2TXn30ZvyWe4qH-XYdE6s8Qzep9DBiqA4ah0LpY
    -47VJWYBCbdKAVHePmwnHmIYTNUIwwv6WBkuhqHwm6d288BSGis8w>
X-ME-Received: <xmr:al4WaziIm6uO5TY5jywBnEiNALClD5_0PQfaeenfl6IPDBAwUh9FgDhnWDYQAVrvt34Ny5o>
X-ME-Proxy-Cause: dmFkZTFr4OTg4DkCdG4nkumAXoKrB9caeWThqAamHoZUvP+b3Ta6TNDsnuL9mVGGw00adi
    Mytl12jadZ5bsvZpFjBz5RUo8/9AJEA8sJoAxeT+L6etsO5S9aN4RTKVJuOipRdnVTmvKg
    0tLtuDxvwcmVgrR09CEUsUVEGMxEsbKkGtQK88ohWtZ902kxkNEKVRj3kjeXIfIe/Z5tqv
    p55DEICYKdRWRIQIV6SfuIxQCkmdPU4OCm06K6+TCjOG24hMp2phBYNl4LIWeHBGlgFEgg
    HJ0+msgKcPhqThP8SZooJEDgFZU1IbIb/qNEfVUzb8jxih1BMncK5Tpj75X0MLxLlycuMB
    4vsHKUZ69aQ1R9eRO1bM4WeC4V7NShx35Pe7/g1KS1cOyQn/5FP2y6wXp0SUWS71qv6/bI
    ti1DQZ6ZnDwcew/xOqD9+xoyYVcVpaR9KdG2Qlk0Pp2dQQD2O/y2IS0Zv0mYpEg0cyVnss
    JSnF60FJAjcFgo77CJv8lFCjcYSiYFY0K3i2ldzPRqb3jucdudQ4UDnV2UjI+8bI8RxjGu
    kQ+ZHxFes+aollqppMzYx6oyeXOHFPIKNA51AgjmiBJpegc6q7Jk23DqMsXTkhfA3exyvl
    HM5XoMTSRrGvhB7g/11Hk+X7xdLfbLL9o/5GUS3tzbDqkdoAlHaSlYLv7Bsg
X-ME-Proxy: <xmx:al4Wa9-YFRlqT2c9lChzjymw_catEnHp-X1WyJLv0BZW31hLfP3LKQ>
    <xmx:al4Wa6ru5E4oFXmUwb6FKyMyhbtmA9n9b-Zmck2bNTc6-wvq4GAGtA>
    <xmx:al4Wa89FNlQ0ajPytQjOSz1dK0hWtdmGnagFWZ0HjJooAR9EHR12Bg>
    <xmx:al4Wa-VlPFZKG2YdbFG8oWb4jtadHM-C1ghhaZWmY3M6B-oAdTsztw>
    <xmx:al4WaynumwwRlOlAzo6D20YAW0zrPVtitujc4xZaUaIsEE5HNwVIQGUN>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:21:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id cb5622ed (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:21:12 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:21:07 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
Message-ID: <axZeYz9qftExVjIA@pks.im>
References: <20261204225641.12294-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261204225641.12294-1-amanganapathy@gmail.com>

On Fri, Dec 04, 2026 at 02:56:41PM -0800, Aman Ganapathy wrote:
> When core.fsync is set, the expected result is that whatever components
> it lists get synced to disk, no matter which command writes them.
> Implementation wise, core.fsync is only parsed when a command loads the
> default config with git_default_config(). "git mktree", "git bisect"
> and "git remote" never do this, so they keep the built-in default,
> which doesn't sync loose objects or refs. What this means is that even
> with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
> and "remote rename" don't sync the refs they write.

Oops.

> mktree is where this hurts the most. A script that builds a commit with
> hash-object, mktree, commit-tree and update-ref would expect all of it
> to be synced, but the tree isn't. On XFS and ext4, a crash shortly
> after can leave the branch pointing at a commit whose tree is an empty
> file, and "git status" then fails with "loose object ... is corrupt".
> 
> Fix this by loading the default config in all three, like 29c83fc23f
> (interpret-trailers: load default config, 2019-06-19) did.

Makes sense.

> diff --git a/builtin/bisect.c b/builtin/bisect.c
> index 1cfb8a794b..9bb886a9bf 100644
> --- a/builtin/bisect.c
> +++ b/builtin/bisect.c
> @@ -1615,6 +1616,9 @@ int cmd_bisect(int argc,
>  		OPT_SUBCOMMAND("run", &fn, cmd_bisect__run),
>  		OPT_END()
>  	};
> +
> +	repo_config(repo, git_default_config, NULL);
> +
>  	argc = parse_options(argc, argv, prefix, options, git_bisect_usage,
>  			     PARSE_OPT_SUBCOMMAND_OPTIONAL);
>  

Almost makes me wonder whether we should just unconditionally read the
Git configuration in every Git command.

> diff --git a/t/t1010-mktree.sh b/t/t1010-mktree.sh
> index cecba55d45..893b6e4628 100755
> --- a/t/t1010-mktree.sh
> +++ b/t/t1010-mktree.sh
> @@ -117,4 +117,15 @@ test_expect_success PIPE 'mktree --batch survives a concurrent repack retiring a
>  	)
>  '
>  
> +test_expect_success 'mktree syncs the tree' '
> +	test_when_finished "rm -f input trace2.txt" &&
> +	blob=$(echo sync | git hash-object -w --stdin) &&
> +	printf "100644 blob %s\tsync\n" "$blob" >input &&
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
> +		mktree <input &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
> +'
> +

Can we use `test_trace2_data` instead? Maybe not though, as Junio
rightfully points out that alternative backends may end up with
different flush counters.

It might be helpful to introduce a helper that extracts the value of a
specific key from trace2 data instead.

Thanks!

Patrick
