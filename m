Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327571;
	b=qnZKvuM9e54r2viIFmBHZS7cWCX8v5h9SSBar96pmNkl2zh2O+BS2fYpbtQS45+0w+ZD
	 PBbwztrmeby8FodjjMBFFqrevvtE7bndN7BQDQYKkFd+rg9THdo9W/97Ixak1riyNmYUC
	 K1l3Kf3i7DP2W+xYWLQjc7bkZeDFc3H+WU5+ImLplIPilGZ/6JKZvbCdT0VutJA5XS7T8
	 8WECoE4BFXHmM6wVYczvHBBHjq7kLtHzw4j/DnX3yutcS/O/nFFa+qev86KHjF5RHoC7q
	 MpauPu4V66Dz4I66e+8HnX9gkLHoOtjYN6GjDEYz+p5b6uCOVg/kctuA17wBYlhuszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327571;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GTvvdhx2g6q3y/JcRp7Xs5w8d4lbZaCSXQKmIC3JNwk=;
	b=bMdQtlHViyps02/uj17+NkECWlvSDL1zSsUVWMuLvQc5080A1y8SL4Y7TY+7JstyF16I
	 U7LSkGB8Y9baLhpZjbHfd5B1yBnFI2vrudctGczq2vt8kXY+14CkSiHUJQ2jMPyAjFBqm
	 EFGPs5eRc+XShoZz3QA65vGfUXtgL79ujWORSOmoD1/7Zax8E25I2nCiERx+4mv/b/nxO
	 WhHV+y2EzqmDWf4KYT+Au4AskPIEV/983KI8kTXOhLRFYi/NSFnwX3UfWMgI5q5sa7Vc+
	 K3ZAyksJkyZ5ll8bYBmn0J7nyOwEwV9zWV4hJVPxIxuWgoVW2gU7qoa+647zQnvPvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="hEKT/5zk";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zzEHg1ZY;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67A6606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hEKT/5zk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zzEHg1ZY
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id E2FC2EC0188
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:39:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 04:39:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797327569; x=1797413969; bh=GTvvdhx2g6
	q3y/JcRp7Xs5w8d4lbZaCSXQKmIC3JNwk=; b=hEKT/5zkIcbz0Msjk3vxVZMue2
	i/GeOl++lrYkDDpIS24V9Nb3l19hRugwlOIQOg4wbjxI0wp7+dAVWwLCYlUgYCVc
	ZCMyXIoNSowUB2QTSqEoC7SgSDt77+z1fI4/AF1Ssqxg8UGiktA988OeRkkkeNrc
	DRRBQPzfIcDqfyyZBLNDyJeqw0B76ThDvJ+GHpem39TuxXYTrBcECzrDug82alKb
	7sCRf6G21ChXyqXnomc0aiblwXFq2xI37CjHsfHDQ3GN6RwK9qiqaaiLHxGKHrbw
	6yCxxJurhix2dmsL/YTnPscns4glxxLH5sN7mNXtq5fYzwK0OiwI35tAq4qg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797327569; x=1797413969; bh=GTvvdhx2g6q3y/JcRp7Xs5w8d4lbZaCSXQK
	mIC3JNwk=; b=zzEHg1ZYwZ3Sx+GjcbzhXWQfR8/R+OBB3z5YyL8hx+R53KX/BXq
	sMsekKUfJT/TU5OFLwhhnYQpTrh0LeVna1kRiBqJg1CPtMG4nnWMA+7GyO8UY7T+
	v56bdyV2wI0nQsRMMoXJCOyepcrDUvK+/wGaVPmbSUG1C3DYSj+VpUA18JSCMEhN
	3/IL2Vygky+Z3vfrqkczmsG7xY7zg7kdwGzboCnsDRQH28Wqyxu46KIi9BoqFWqt
	l3kimWKYC6M+JEIA3zIVRi1TG8rVZq9zkggMGF/OKYojSK4NSRfsSFdvmQZvEaOz
	zlZBBlXecl2goOJWcEzb4TLzzgczPoBT4pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797327569; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TOg/wuhVNS877+sjoP7WIRaKdURfpc8nVpvVbypU+uE1DZJ
	cVOHiolV0wBA1FvdJu3+3fvj51pBFRMOhPYX8GKpHRqGvQILm77d3d2kDlaA5JDY
	cbGFXb6wjoycQNo2hkr6+1/srU6pNqLcxhVo7zgIBrXfsSU2TRBPuQ9zKug9pjww
	reH2jjluaZ+5QGIOxQ3WEQN/5AXWE4k94Jzu7H5Qyn6Gt/BxGoMhca1Ro1YaD69m
	yckFGPDFmaGc8EL7zNHhuzL5sv7hyzSSmlcf5+elDdrGiXdKkhJx0efk9EeCTUH4
	jX+RZ+4G/E5zGwA133FpiNTqVcSDpq5LEqiaW3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SHu1qeiGTZ5KWvZSd9hC+Zis+QHScJdDoNT7i7BPB3o=:Jeu6ZYnBYslO2sWJFLYdN4p/W8g4VOITb+gpDVFRWac=;
X-ME-Sender: <xms:0Qoha0maAA8C1IdrGjWpwmnAXYJFNrBHKmnC_ufdx9vTS9NaQ8YQWg>
    <xme:0Qoha7Q-_Sj6JCJ__wlMdGU0peJkR1_9rbk9I5IyDE3j6mI_aZturqn8tQyIKJ_ye
    bMtjj_nkDMsyoSYktwb4tku8m6Qruq_n1QSIc02jocEm-yzagoQIXsh>
X-ME-Received: <xmr:0QohawBzlxR7VCGAFyROW9xdIBy1T5hbj0kPBM35Lu9ct4CJOIJtO_2S4HKd5vDUJ_sZgw>
X-ME-Proxy-Cause: dmFkZTESMbT/VsjNdz6Fd6CwF8grwLKSUU23flXQHEBPaKDdxAMqcnlQGEGWxGcCcwxxpf
    64S5KFZIIs7Q7kHK7xqI2+qfUFIY+TDW3LXDz/hiAghQhYtMroECWuVt5yzNmWMj6o+/s6
    33OrHn741obBqC2VgScYeEhdp+yy+l3cfaDn17XS4g1eDY+KTrCDcLUch26H6FuCP1VsDh
    A4MOwNyBtG1501a5lPnnxOQN3uY+OCULCvqIFhoskAtYrvMZ9pitZZ+0e4bwqZtyKHgLc+
    sWwlHTey1DerEvJ8pP4VzdYNI9cGQlOFa+jcfctdfijCEAdJmMKv2RA0r92cnFX+OkDvYv
    6X5YL+OmL/9ao1u1vtNhoflU45Ylczcyf+SnyGe4fI70p1Rr6qkBuqpFGn3N9nK0G3R90h
    lPeSwJAZ0MHkV0UqxkNx2rTqhqV86c4VMIbZCl4IdJFH0OG4nB6fqJ196Dv6vgCV7YJdPz
    0VdzDOmoBIoGvECNgaGIj+GjVDeCLiRDXH4FTEvjyZS+zU1aEHupBGursMmhFLJVvrFjcU
    WZelqgt4WZerYvrMPA8pvTkH8pfI5u7uc3PtNCmStDmEtcqG3ZGHnXapm1vWHkdDqr/ZG0
    fScEzJLZ8Ufx1WWJaaeyZJ2uOLCA2Xl1BYY8vbqaES8yFeBv3xHHhMyIAu6g
X-ME-Proxy: <xmx:0Qoha6R6mMKIytwMCe3avJ4RrXEidQij9jAD1rMSSOvSgdKvUvqLaQ>
    <xmx:0Qoha2oLrYqZSp1P7LyNEsuin_r1lBmypqx6xr7lc5X1MMhU8vatIA>
    <xmx:0Qoha0yZOAANtmk_r7lM8FBo_DYGXwQutIZkglO1Ts6wbHnw5MEj7g>
    <xmx:0QohazKXtpl_W0vwHLWV8iHIEZcLNNZr-WP8S1zZEiLAl0aN600csw>
    <xmx:0Qoha_TRdM0vsVGxHFVPxwiyTryMfnbEOnh2wjr9L8oC9jxVzRZd4y9b>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:39:28 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f0eedf36 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 09:39:27 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:39:22 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
Message-ID: <ayEKykU8ULiShSFR@pks.im>
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>

On Tue, Dec 15, 2026 at 09:03:47AM +0000, Daniel Lockyer via GitGitGadget wrote:
> From: Daniel Lockyer <hi@daniellockyer.com>
> 
> Since 519e17ff75 (pack-bitmap: prepare to mark objects from multiple
> packs for reuse, 2023-12-14), try_partial_reuse() calls
> offset_to_pack_pos() on the delta base unconditionally, ignoring its
> return value, before branching on bitmap_is_midx():
> 
>   - In the MIDX case, base_pos is never read; the base is located via
>     midx_pair_to_pack_pos() instead.
> 
>   - In the single-pack case, the same call is immediately repeated
>     with its return value checked.
> 
> This appears to be a leftover from splitting the original checked
> call into the two branches.

Indeed.

> The call's only side effects are lazily loading the pack's reverse
> index, which load_reverse_index() has already done for every relevant
> pack before try_partial_reuse() is reached, and emitting "bad offset
> for revindex" on a corrupt base offset, which the slow path reports
> in more detail anyway.

Right, there's only a single callchain for `try_partial_reuse()`, and
that callchain already calls `load_reverse_index()` indeed.

> diff --git a/pack-bitmap.c b/pack-bitmap.c
> index d3c7997fb3..522cee160b 100644
> --- a/pack-bitmap.c
> +++ b/pack-bitmap.c
> @@ -2315,8 +2315,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
>  		if (!base_offset)
>  			return 0;
>  
> -		offset_to_pack_pos(pack->p, base_offset, &base_pos);
> -
>  		if (bitmap_is_midx(bitmap_git)) {
>  			/*
>  			 * Cross-pack deltas are rejected for now, but could

Yeah, the diff makes sense. But can't we make the diff even more
obviously correct by also moving the declaration of `uint32_t base_pos`
into the block that uses it?

Thanks!

Patrick
