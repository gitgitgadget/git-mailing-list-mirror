Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916113;
	b=IN5a4imDskQOy3CfLZX+XkJ+xpuD6Ny5XmOjTlJFAtHTIDjfuwUqGAuW32X1reH84PyE
	 QlDCT+p0vZpBf0apF4gjwGZmly0Tqc5/hsdvbEedcdlPCKa0UChvlDzUlLT13HCK8U1wG
	 LDXxRtTKnpBHbRnbt44cYt/UAP3X/YF45CC6qbgoaVeBq/Qh3nbjTS4iD4vHSmfyowfF7
	 s0eLR+4XLoQPy4wikCsLNGRHC2iFZwNsw1Br19jL4Wjpg6ev7S1fU1EQVLeF9z6gukNdK
	 b6TdZlv8+d84rUBtRCPfnhu9M4mPmbCqfP5uOyTDjEIA4dEfGZNY9kahIU+sc28uAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916113;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jKzAYUGrYuA8ehqvT3qz4ykmyzRlsLeKFOqM7UadHKo=;
	b=s3HVYH5T2l1nrlLMwNZcOwEungDF2zqEqWAP5xEiw77tlEcIlXacnGjFHKrWEYDlNqRj
	 QA19iVeRW1+jBVU1EQ6M+mpW/WEcLsNvOrvzL1bzW2rO4WQGeYLUhITxbEMpqB9yUs88J
	 tsBUX+l6bV0h87uY+nJLH6E27YLdxmJ0deVdcdUR8vDjO4P2Co8njOLCt6rl6qAAgHDXD
	 2fJUw4GcHVFUEjFQ5SS0pzenwO/bdRxHffvTJG0hQy++8ivNmSlI0wjdbKNB0pvglsU6b
	 CeJJcPZMMLN30+tnB3+5R3dO/ogsG12eKFGSp/Rf8JeKHWIgIiVrfSaCB9YGSJpukRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gaZ1UqFl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GWp7UYEo;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C01606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 15:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gaZ1UqFl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GWp7UYEo
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id EF423EC033F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:21:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 10 Dec 2026 10:21:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796916111; x=1797002511; bh=jKzAYUGrYu
	A8ehqvT3qz4ykmyzRlsLeKFOqM7UadHKo=; b=gaZ1UqFldtjPCm22xbiPIFIQoq
	pqr5dmJlPIQ8V05fozrFRSBJ6BWLKD0jI8CIuGZ8p5KE+Iaz7BgEWoMjrRCOXPN4
	lgYl/nmHeNmuEowfYudUhSzQnChgJfh4cYY0lN5gaWC0lbZIrq2iFvHFOaOFMLjj
	GqI7ClxjF3XdOBoSEYICFyuIUcdP9LPY4HTo5wMs0hVsSQ9iY1scxu+jDqB2rPGv
	qsVbrILQ28RL8VpTom2E7DH6IcU7H3EHSYjHaPOiFYL86Jraxrn3izom+5rSqpFV
	nmDQICOnIa9tVQTErNEyKVrJ/2nJPvgO8DKA82K3bZB/XsUbEneEY77iE0+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796916111; x=1797002511; bh=jKzAYUGrYuA8ehqvT3qz4ykmyzRlsLeKFOq
	M7UadHKo=; b=GWp7UYEo3BuI3/mRtb09ToappaLF1EQ6AS7p5aZ22plpkTSG8UN
	Np5J0pbUCgLaPaZlO54rqvfCZAdo7/jorKelIzrdzu+gYvsu2TwpPV8LZiAWOh0t
	g/wigiI33whl5UX/vY3fXFkUfqsXct9v3zVUNouvhv7y94GTKps18YHjT3oiJXxL
	QhHtg0ZMUp0mQRDi+OxR1ftz4qC99i2IuqljLF+fz2d2LA0XB4eKXVXdZp3I28WV
	blwJkGIrebru6gKpXIvA8fRgrZJcF6fkc6RkMqrjdaeXqK+joqy4lKiddhiZV0bK
	QqJl7xQ01T/mMOvsWzUntBnZGcCQowi4SAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796916111; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qFyUgKNcfwHRGYMKBRwPrR+xYC3C3DPwFX3FokO4FlobVf9
	7zbO4c/UpcAl5NCoDfsZxPGF6vRotuVF566/nYd4bM8yf03g0QFBrpx1rXcJNQMe
	hbqqmsos/iLjh63jxtfoL3TsllYPpeBViLrIuzFjQ228IEAX1Y+atwIr5b6CC5NJ
	208Curb2N3CDqFtaJIbxqPXdQXyaEmxNOKnmBye0R0T9zOqL9N/XghSRtQmMnj9Q
	qoSuVwjYR7/TmG5l5c+JjsuhdkaoFUOYqu9d8vuXC1AfzjI6Wot5cWUeodLV5dI6
	Z3CmVnGFuvKjIGn8XWITmGYSQOBAlLzc3kqHaWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:leA8vtS8F+dj/r3z44ykMryF0nufliw04pP5VT3lxI4=:qFcKGBPclU+d1HpTWjwMdLBwCYyf9FoVL49nGu1N7KA=;
X-ME-Sender: <xms:j8MaaxGQHzAULRkJkgaKEmu9iOJoh6NPFmT2cmFmkxKCqYeYTn7_Aw>
    <xme:j8Maa9ODuIHeJRNQmoQl1kqNzabhwjGlPXEAfv6R-BTfYCGMmH1ThPpGy3Y58DgIi
    O_ez3iaD4uGZlg5qNL05I9aJP5-oM4uHkS9RDuH36Mk7WWyqkAslFQ>
X-ME-Received: <xmr:j8Maa7dFliWH96J8I0glrJ9NIt-wlcTa-Ak9i83s7g-3ooPLRrrOelTbkUx8oYzaS_r0CA>
X-ME-Proxy-Cause: dmFkZTFqpA/5EqHuLCC83J5lSAMK/d/MmipAcPIZcrMr5eUUvN2OvQo89U6rrceQmcirlO
    bhIhrI36tmCdgbu7YtpmYE+L288NMuKRwkxv7+r3OTS8hE11BrOAXLWwbHEq0F/Ij9FBXp
    4WwY0Mz2oqLNRblPLK+zrUbqf0WlE06klHtJ34qlgE5psQKgb/ZWevLus67eNCc209Ztqn
    3SyAFjeTUTn7RebfdV9u4my6b4X1kf8P+1oEDsUQ2/QF7BRJ8YXSaFUpQ28yH8W9KiPhSl
    tsyXe1WO79N30zmE+jnv57TtdkXl7Cozg07haNYVO+a0C3JgKJz94Tp9zTra/jLxXBLvKf
    7bAQBgx8RytEW9sHQ7jLR2rUlyL6CO4lPR0n1pR89Gyzr1xPSgX6uFx1DbulkScgMvw4O4
    TIhiNG5ec4ZwoWDWgFIab7ZNe3gd6qUC71PMdyCj6R67Pp5VzCiyZ7PVJK9zAndWtG0H85
    ba90Xxc+O4EfFqaUdOjMNHsZY4qs/Q9in/Ua4Dd1IQl0gr7TR1VTXOIR6h28aEm1H0t1i5
    wI9E/mXwJeTCLPmB9BX5fYgO74cs9hzH0fLvZaW3lxH8wgc5C+BMVdSJ/WIvshbcDQ0xFU
    ySBP2/i2ucerS0HZUj4Q4nWQ1uGj3/FNALmy5jpET+0OnLCBUCqWvcql/Xyg
X-ME-Proxy: <xmx:j8MaaytD83_MAJ7U6WamFoPEE4C-wHqbbcT9Rcaffbhtad3evWbJdg>
    <xmx:j8Maa0n4pXMt0g1oM1KlLZ1x5QznaXNKjhe_iMGhPl6y4pGoRl67MQ>
    <xmx:j8Maa8ymBJDthB44SYemPlwAy7Kr1q38EWLLLXygCiRPUgcxbpLKuQ>
    <xmx:j8Maa-OUH4K_sHb3EIz3JzKo2yQz4nXUvniBpkr1lns193p1QSdeew>
    <xmx:j8Maa_Rw7JOrtSXKsqDolihHfAbCHL8cJM0eKs3YFF-Xsembt6SSv-IO>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 10:21:50 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f8ef46d6 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 15:21:48 +0000 (UTC)
Date: Thu, 10 Dec 2026 16:21:40 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Message-ID: <axrDhIrBgtqSUD1k@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261210143938.1453845-1-agab0323@gmail.com>
 <20261210143938.1453845-2-agab0323@gmail.com>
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
In-Reply-To: <20261210143938.1453845-2-agab0323@gmail.com>

On Thu, Dec 10, 2026 at 08:09:35PM +0530, Abhishek Agarwal wrote:
> diff --git a/Documentation/technical/api-parse-options.adoc b/Documentation/technical/api-parse-options.adoc
> index c0ebe50e1b..9f32139b33 100644
> --- a/Documentation/technical/api-parse-options.adoc
> +++ b/Documentation/technical/api-parse-options.adoc
> @@ -343,6 +343,14 @@ with `flags` set to `0`.
>  	scale the provided value by 1024, 1024^2 or 1024^3 respectively.
>  	The scaled value is put into `unsigned_long_var`.
>  
> +`OPT_JOBS(short, long, &int_var, description)`::

Options like `OPT_VERBOSE()` use hardcoded short and long names. Should
we do the same for `OPT_JOBS()`? At least it seems like all current
users pass the same short and long names.

> +	Introduce an option for a number of parallel jobs. The argument must
> +	be a non-negative integer that fits into an `int`, and may include a
> +	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`.

Does it really make sense to support those suffixes here? As a user I
wouldn't ever expect that "--jobs=1g" works.

> +	The value is put
> +	into `int_var`, and `--no-<long>` sets it to 0. As negative values
> +	are rejected, a negative initial value of `int_var` can be used to
> +	tell that the option was not given.

It's a bit curious that "--no-jobs" sets it to 0. I would have expected
it to set it to 1, which essentially means "don't use threads".

Patrick
