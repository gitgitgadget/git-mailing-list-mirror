Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949635;
	b=qGIiG18yX3BZPBptZ8HgGI7cLvGiYyKl/8SGxl3hvvEkGOwzOAIANDHq5pHi5G9kUvyk
	 trgZIb4hqcD4Yl6vJ01vKyBBqXuPR3tABIFFkxyCKjHNeBruH4YYtTuGv43I2mTLfZb/O
	 j5dtbVqv09LBrTZZxnszmkQrsBkxwlKRnORO6UmZk9ZuhvWT8vHDsR1Q7dctsbe6Uas+b
	 aRJonNxor7G8DiW7a6Gi3IZ+HXXl//+JVBuqh7H0vZMBq5tO5GhJjTP284PCoTKDIS7rf
	 /q+pc7/pskQ1Ki1C0NlJZ5lcfWBxJbBxA1F2mE9sz+enlPU9bd4v1eliKa6PN7gMRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949635;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=RZDL0TlgsieFni8Cdyc0DguGzuCvDXD7Yp/yYbI0pBU=;
	b=5iUQBJOrHLBaeRc2VYpTEAeyYLmCtzz6yVzJHtFHk0vjlrsLFcauqPo3b0pzfx8cqVKE
	 jQ2A7oSwOzM9gzMuP2lvvlGsBhUVZobVlgly4m5YQd4N/urat/tTKffqf2NyOSor9uEtd
	 tHZLdkkYWUP9yFXD2aiMsuynU/Qzd8+Gzt14WoPc9pXzyfFFWQL9iivETFiC3sBF6tYsl
	 bZPA1FnjisyX9RORA9Ge9V4AlruwgwXj/MMU2mgZOft9/E5IVuHfdSmLLDD6IO+lysGdr
	 RVblHvUFg8zGjllMTUfRuDns3ucNbczRupLDH1fgC8Qb52lgKPpJ0TNrPEtaLA9NfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EgBpRluY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U3TWKtVP;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9DF606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 00:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EgBpRluY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U3TWKtVP
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id BA66AEC2AFC
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 19:40:33 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 19:40:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796949633; x=1797036033; bh=RZDL0Tlgsi
	eFni8Cdyc0DguGzuCvDXD7Yp/yYbI0pBU=; b=EgBpRluY8OzxWnXoZeIIQxiLjE
	8zKbPWf/Tkuv/NXF2PKGd6kmW4COi2gKIT5QREu0lglr0NrD1URuF0XDAcSNvmZD
	IdwF7uc9hcHxgn3oqf01nysWTcd6B2qlfaoLhemIgE+gJhwwLgOpPQzvf79cBE6W
	HNwh22v5z/u3kF39Ooqcb1cSZDGAIgTLzI2OOZ7kQpg7LEdRKw/2fkHCC2cVgf5K
	BisMFK/OhbQPSS47xLNJktFnjANcKVFVFMT/NVwEhuHrlfpcOzy576lzj4ShZ8PF
	wjjvsdR5IIj1OJF9dFUxQ+mI80iqiIAzpgbptnnSUSft+OWxb/Yujab4JFuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796949633; x=1797036033; bh=RZDL0TlgsieFni8Cdyc0DguGzuCvDXD7Yp/
	yYbI0pBU=; b=U3TWKtVPxb3CzxYgP/9tghvfUt+hJ14rmgyEOw5Oj8wpELnCwph
	em2a6tuchAvTYwosQhf4hkTyuVV1gaQbc2W+38EFj9ZwGGZtiqIsgAlToigzWtu1
	7KGZegUgEYjRRCKnQ131dTdSYVYDtCtAJfKOr1qqaFz3YSWfnx28ntL9zbijxNzU
	nojLlfO4HpQ+YvH6BDphajxQlYQtimAfkY2v77KEHSCAGPvgbf4DDZzR1RdNMLcR
	hB1ujzmKV8Catho4m15LINJhsAUklECCUsvZKsX7F+slM+ulxTGO1i8hUEgJJKnr
	agwwhev56xEEkpGck48nt9vaWw44m+N3WtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796949633; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:paKL6Iqg54o4S+AxVTep2/i71l8xg6oYQlmupx5u/cL5K+U
	AboKoAAOLAqN42OwxX+ggOYB2xdj5nFp4kT4iQIdW7+DjXcvyrWhhO6g4Z9OI41J
	j49qpflDpBX4pxAi5rhS2Lsddf5mYBYxiQJczJggKbHZ7HA5gbYY93ApFxKZEBwT
	kLCW1Zkv6JklR75VDjrLm+qOYm2Ot/2jLKhUmtW+U1lk1KD9k8szUFmuQgZ9P74s
	7mwkgHAC1fWNYI7mjoQPg8m+5ix9mfr2k5Ny8yJFV57Ro+Kkl83UyDtmOBgbIGi2
	ltvOr93secQIKuI6lXosDiV0kA323roaZCcZScw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YY8xb3gEhBUf/cIvPLl+/DEbsFZddBt0o2Ljcz+fv18=:UsVwoJSM56W3ediAMq8VTZ8lPbjPNn6yMeUceeoG1Tg=;
X-ME-Sender: <xms:gUYba1CbgWiApeZBHEPYVAqZo8x1W5FC5pAyFAzZz7a4UCe-NaL6GA>
    <xme:gUYba6jBp-FCSssd8yHbO2IOP6se1GTYXVge_fvfxmSp6vh-7qt4Bj8rC6pOT1_ET
    kyjey4qfOi1rlE2VRqmsqzE0zZFdKVbOu92fA26Jin7hKzexrqy_zRS>
X-ME-Received: <xmr:gUYba1lyNHEQVChGkyklYAqNdrEEKcugbRKhrOkt9gKqkuJsZwpprwOGH3gdBc8J8o-2chcxqJTybKkeXALY0JCOxA2wEF7ZT5FP>
X-ME-Proxy-Cause: dmFkZTFk7IRAVoUb1/SOEq7X9wbQjBw6MfXhrYQxYiabGvp1zuM8bQgZ25pEcmCwe25m8o
    lqg4VNXb+js1Zfag6Lcusdma8o6mpEXeO6fgTXOTWSk4OIHGHrHfafaNX0+PuMgy8YMIyP
    7VWVd+l5ouBlohrQIQrugYMSbLq4ZL7iYDK4JtFi+Q1YeObdtA7Elo3WEGC5yw3S/5kH9A
    CY0cmt4FA7jNyQL/MkSRpx02QvUo51Ph6DKmmjx7Da0IQ2SKqZyWP22SFs2AHfjjgtPgrk
    hvXusU8dvXu4cCJmSKMiXo53f5XtIzJTFwRgAIYrNlAPpuKJFmcV6GWOY+lzDjoPvn8/CV
    WxXVsDOosBPIZJrldNUxnZRIGx0p+LPFOtt/aW8GOR7GBscRTCauY0iFD/JpT1OcQ/h0qR
    SOoCd4xy3R65WN02hX/wtkmFyQ7LuYulTDAWr1WH6V6mPW4vzXKXTGwXBYk723a8J1aFeK
    q6rbLnU8YZt2tbUBn2tUZ51CgPXmO+SdL2cCZ8oUePd97TdAD7O/UuIJkjG1Xn4/sNwFH0
    NcvEO4jiMaNHvcWJpwMhMcFOByv/7P9tDX+sl2C0WFEWZNJX8+cC2n4Ryu3f43SBRmWTQR
    YnLqKMupbwnEJ/bq9184EUcQOMZwP8S8puUljbP8bLyAk28se/UZYbUzIcig
X-ME-Proxy: <xmx:gUYba-qzPMMIKdXNeB7bs6qir975_-3Rh1cGeoSBXtYCA0t7WqC0ew>
    <xmx:gUYba2EMdh-GCEXZ5HZI-3GQCSEDW0eb-O_k8_oGFAUuBLRI7iPVlA>
    <xmx:gUYbayy5ZEqRhgDRybKjhrvdO8PGghm6ZoBfHuw9mnbgHdtHqjOrkA>
    <xmx:gUYbazpzu48snMtNfpMku-MCKP0f2qdph6G_PY5loWVKzOEVnpbZiQ>
    <xmx:gUYba9GhA7NAcUzevZpiQUO5hyY8UVdBDlgQfxqo9Fz2hY9JqFbsClG->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 19:40:33 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v2 7/7] bundle-uri: respect fsck config when unbundling
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-7-d6e98cb12fbb@pks.im>
	(Patrick Steinhardt's message of "Thu, 10 Dec 2026 11:56:24 +0100")
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
	<20261210-pks-fetch-pack-honor-fsck-v2-7-d6e98cb12fbb@pks.im>
Date: Fri, 11 Dec 2026 09:40:32 +0900
Message-ID: <xmqqik10hcov.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

>
> diff --git a/bundle-uri.c b/bundle-uri.c
> index c8476f8f32b..287e851be49 100644
> --- a/bundle-uri.c
> +++ b/bundle-uri.c
> @@ -421,9 +421,10 @@ static int unbundle_from_file(struct repository *r, const char *file)
>  		.flags = VERIFY_BUNDLE_QUIET,
>  	};
>  
> -	/* NEEDSWORK: we currently ignore configured `fsck_msg_types`. */
> -	if (fetch_pack_fsck_objects(r, &fsck_msg_types))
> +	if (fetch_pack_fsck_objects(r, &fsck_msg_types)) {
>  		opts.flags |= VERIFY_BUNDLE_FSCK;
> +		opts.fsck_msg_types = fsck_msg_types.buf;
> +	}

Some reviewers react negatively to add a buggy or limited code in an
earlier part of a series, only to be corrected in a later step, but I
think this is an example of a good use of the pattern to first lay out
the structure, and later filling in the details.

Looking good.
