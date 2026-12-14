Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222096;
	b=yF3b64brL57+spVo4/WErM/D8mEBQnEHD3UfRSPZrW80xEU4B+XSOKg+dZ3yg1kl5aRZ
	 QRtoJZusbUlWXU03MnANqTqdFc0VRf4IbUJMVaek0+/1E02Xsg6ti0BLSTLBq5CMRKfir
	 NkKfLt1o+Jr7fOA/MI5cHU44rjxSmLJiz67jxXbZid2W2vBflpdiOoFKbBki87r6auzPX
	 uTndvsPpfrXeT/sgWwAwBm44uUoemWuFpFGT2Zg3a3ywcr6t5b37WXzy9DdmeKPYhtLXR
	 TAajcuDblAqRWXJZ24YS6i+pYOLoYP0nkS1e7xyaJ6oPQJMIY1dij6GZyjpxorxx5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=CSuBuVXp0luOSG9Z6rejfPC4LbH7iriGBkYoOq1Ovuw=;
	b=ffyg4/D+FxvQ+DhApqwNd3GKSrGFgjISqbJhIjgOnxsJ+aIX1PSzq1Cz7gMdRrklhgoj
	 fBrGhyLP/n6u3a6sHOxjUCKxsNV4ikZLgpTe5EISzB3DXsr+rXXkkBubEUFzVpa0h1zf7
	 HRa4ARlJ/fZqUC9jPmOGN/wyiLRWIpmZdvTovj4eAeX/6U1zueAgoMD7wLdPEmPmHYSTV
	 79ivbNwupy6m1F59BdXVBZDUBaQBted/h7LsJoFw5keeQLsat/OycCk2tUJ54lI7wwlzR
	 LKJx+Z9U52LLlsdkA6ob1yAzF2+d3h8wUSQTUNjws59Jgs6NKhefGr9VtlWyPkRHwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RrUYdkK+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r0rEEqol;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A8606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RrUYdkK+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r0rEEqol
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2C1057A002C
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 23:21:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 23:21:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797222094; x=1797308494; bh=CSuBuVXp0l
	uOSG9Z6rejfPC4LbH7iriGBkYoOq1Ovuw=; b=RrUYdkK+3fcVzY++vehFCeRK9G
	W25TARHODdGi0SNOGf5yd4moUbcNg3ts8PMvYLnQJlPbVpxnjlQa/89OoaiVIXJ+
	U7ZmNNp5R4W8nPVh9oe1ZMhHNXkoRukA/uQrSwqE+IgsTBPGMPYLJ4WOcB/8DSPq
	psclToi3bRPAWN5G8Tg8n4JxqR61WoezHuT64Y5vkCfE7WdfnH893VfxZefhOX2S
	BLprVD03cvmhS2wAxas4unAseTGYOrmE+6PCLfgbOfleRMKQNQBRos/1CPkY5JxM
	sgRo+LxX8AO8wS5radTLr8PKhjtmDxTPjP64GnPyoET4yAlGoY/p62Gc25NQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797222094; x=1797308494; bh=CSuBuVXp0luOSG9Z6rejfPC4LbH7iriGBkY
	oOq1Ovuw=; b=r0rEEqolCQVkXzmInLtBN+BFl0qVadin0/YwYg+K54Rzvnii+tc
	PAiMg9eHgDc0XbgTZ2IBaH8tOkbw9tv5f16f+o0ciYQ3hpG8AqWSkJkIh5hPPwZ7
	msvD+sMcPfqUsZgU8nr/ZeR7CWPcLY3Y3XG8+3AugmGwzLPLaU16MZkOF29xVULf
	g5p9zxL/LYmWpa2lnS9pmG6FKn2DK5S3ZfEN5gFMZjpGtDHRzvdtFcTuX3ulclIB
	6uYtgeb/SBp4bp2/FMyWOXCJV0k8YBzSWYw18/w/wehT87X+R5Sf/gHf63FYRmvE
	+9lJXqe7sujP4tQzqYYav7Fw+YPayS7hzfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797222094; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EX0XXqKBhmLlj7lBUm1A20qPsGmHcgAOoL7t62kNKxVaVvo
	agfNuUv41i/9yyeV60il4yqAc89l6TbIWxF3CLkp3PHh8irSOd6V6jhwzBC/g4AE
	Lx1ueo6QTAWHG+A22cIA0YpukH0mx77cW0XTRBBwmZ2+WoiGALsSSrEqKG3ACoVd
	uked8nXSYb1mjElCLJJhJj/Ix74gVWd3Z2gmZrvswYEvORCg7oPZQIDNFj8V+4CW
	SV0MB06DV6Zyhg3X8Nshkhpr3JRMGlIb+ZchceKpqA5wTk1KszGgNlXTNL0I3AOg
	thxheT1spTt3n+P7U5BI+PtK13hzgPtoOFo7EgQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:+M8RHpvKgf/D3HoQIFLiQx4rVs9dT1EJ9oIRPfQ/yAU=:GFtrHjNP8Optmzi/suwCxY5gCTO8cKKL/V0zt6oVaFA=;
X-ME-Sender: <xms:zm4faxWHLx4zHKVdpojHWYuL3EwwWIgw1ODuQswQRHKdS5sX8G5G8Q>
    <xme:zm4fa5BZx_wneJuqciMjoWOfcqK5MikU0t5I4DJIeENFR6RDshukXGMRZlegkWP9g
    0ShTEhvECvujiT1WRgiv8CYk1b6nvGv20P7k5iXSVhTuJtGBU0wSSI>
X-ME-Received: <xmr:zm4fa6yKlmDWScqasFnwTGzKf9xgTI-dsUyoGMU5eVmY8I4qAemu_INi32QNr2XX7ynVxo9aG-stxdt4covGGg0fKNIQZCuJ-Q>
X-ME-Proxy-Cause: dmFkZTF5WPMdWLpBwMokZd1ZjmmPvO25nfCDpi++FcKsdiXahS7AsV9y3m0QoDc8IqswyD
    ktRWP20QJxbXMh67ekeOTD4yt7WdW8xpTtU5sRerpSbq6zYr0XiaOmRTQj9/pUXwIlCeFJ
    7Qt/v6lf6Vlo6jrtUDqvFalf3tsuqdr5A0Ste3jF9aeDRH/M4F3dbxXFqW4lPW0YpHjp51
    8nSqAzvkHBr2G7IoT5IJ4XS/NRgI933RzWkTKLK+tfhCtGoVN3m3s+vUiOgFg7o+ybEmvQ
    brtJ+KzCmNcua+we2Wqox8E6lh39+CL6M3fAR4p29K8x66g+OsfdDhnYOkr6YBw9efLYJc
    ZVOJttV1c2ohPFgZeukVBsNdpSxeNtMT0EO0CpcPy5eY+mctUUb+jsUowFjcWhGbKuTzdg
    Dietxprvqx9IjN1hFRWZL60UZTR/UVMq+hADP7L2nK+QRQMN0WEduJ07UxP65VnennL8NL
    GmVDcjaIt2dkSLAWivtT8GSNXueLvGPNE+s1Bkj1dudrYTdsjqgCbhPSsmXK/WT3pbsnuI
    TfHIuA4l+4B6V8rrgBUdmqGj/atHlnRmtEbY1zyDfLHDURDHfrVPWuf0zoSY5qRz6y8777
    uHyJ8lfredQ5NCaxrT7YLN/ojFS9bd94HPJMmfMWD+k8SIQVyFtcPafKewtg
X-ME-Proxy: <xmx:zm4fa-AWCkiGRMIgT9r9lyXgJJU-0T-iWz-wJxzi6fwstoD0joenFg>
    <xmx:zm4fa_Z4un1dnmNu6Ho8Oof38B9Li-drC9BYhWnAVi5iI6oX8BZlew>
    <xmx:zm4fa-gFbPLOVDh-AfvjV9UOsGsEsJ4Ot1Jj_T6iaVe4-RVgwCVuWw>
    <xmx:zm4fa579_1SDtsiuLKJ3nXMBEq2sUyNF-hBuziMGVSOTWEq48bzsEw>
    <xmx:zm4fa9CXfly_iaV7qrrxio6jo0mQ5UHgvfsr1bjs8zvmOpHXx9YCzXO2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 23:21:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Vansham Bhatia <vanshambhatia66@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [GSoC PATCH] t6407: avoid suppressing git's exit code
In-Reply-To: <20261213214408.605485-1-vanshambhatia66@gmail.com> (Vansham
	Bhatia's message of "Sun, 13 Dec 2026 21:44:08 +0000")
References: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
	<20261213214408.605485-1-vanshambhatia66@gmail.com>
Date: Mon, 14 Dec 2026 13:21:33 +0900
Message-ID: <xmqqse00fq5u.fsf@gitster.g>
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

Vansham Bhatia <vanshambhatia66@gmail.com> writes:

> The setup test pipes the output of "git ls-files -s" into sed. The
> pipe hides the exit code of the git command before it, so a crash in
> git would go unnoticed. Write the git output to a file first, so that
> a crash in git is no longer hidden.
>
> Signed-off-by: Vansham Bhatia <vanshambhatia66@gmail.com>
> ---
> I checked again on lore, with "git log" on master, next and seen, and
> the open GitGitGadget pull requests, and found no other work on the
> pipes in t6407, so here is my patch.
>
> I ran the full test suite and CI passes:
> https://github.com/vansham22/git/actions/runs/49161262338

This obviously needs testing this single script with various
configurations and there is no need to spend extra cycles on other test
scripts, but unfortunately our test suite is not set up to easily allow
that.

>
>  t/t6407-merge-binary.sh | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/t/t6407-merge-binary.sh b/t/t6407-merge-binary.sh
> index e8a28717ce..4d8078f3ed 100755
> --- a/t/t6407-merge-binary.sh
> +++ b/t/t6407-merge-binary.sh
> @@ -11,7 +11,8 @@ test_expect_success setup '
>  
>  	cat "$TEST_DIRECTORY"/test-binary-1.png >m &&
>  	git add m &&
> -	git ls-files -s | sed -e "s/ 0	/ 1	/" >E1 &&
> +	git ls-files -s >out &&
> +	sed -e "s/ 0	/ 1	/" out >E1 &&
>  	test_tick &&
>  	git commit -m "initial" &&
>  
> @@ -21,14 +22,16 @@ test_expect_success setup '
>  	echo nitfol >>m &&
>  	git add a m &&
>  	git ls-files -s a >E0 &&
> -	git ls-files -s m | sed -e "s/ 0	/ 3	/" >E3 &&
> +	git ls-files -s m >out &&
> +	sed -e "s/ 0	/ 3	/" out >E3 &&
>  	test_tick &&
>  	git commit -m "main adds some" &&
>  
>  	git checkout side &&
>  	echo rezrov >>m &&
>  	git add m &&
> -	git ls-files -s m | sed -e "s/ 0	/ 2	/" >E2 &&
> +	git ls-files -s m >out &&
> +	sed -e "s/ 0	/ 2	/" out >E2 &&
>  	test_tick &&
>  	git commit -m "side modifies" &&

An extra 'out' file left on the working tree in a script that tests
the behaviour of ls-files means authors and reviewers need to be careful
with the other tests as it can affect them if they check what untracked
files there are.  It seems there isn't any fallouts from this change.

In any case, the patch looks good.
