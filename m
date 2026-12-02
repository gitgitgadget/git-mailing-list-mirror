Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227467;
	b=p3Y3o68cRdnHz00yRqhaXPlodTSq1DP/IHulIjr7Yq2LMEKcg7ZlBy6wMuPlT3X2tOJc
	 qq35lU6O8Kv02zCE7hgl4uyXC3X+Yeut4SW6SwGXV7y58xWg/q8Qe9iVcF0GG6s7oiLNh
	 SCUllsO57zemXm5TkERbeD768T8+cluVguYtzxOVtieW70vhOjSq/sdZD5ur0ePR7+7z8
	 e1QWFJbncqBqpNxWhjNCv3+urR4+xDnCSzLjr+1PAtxM4svYx9a5AZ1ZaxASWl+vLtz1j
	 KjfVea9QVgm3GTMz/6hzMtVkhBOAzmHtm9XJ9QNOKQqjYqZ5HhelBBTyHoGL5wdON6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I8oSRzb0WqBEMt8EGn+oXwQMju9W4lTjOsBXwKgSsyQ=;
	b=mkkaNQ2nbUFJdi+/JyN/PEw1URQQiI8VKtUhYTWBfYL5NZndtY7QXanOURUFCy2g5bWM
	 Q1cTqggohHAAcXhikqzxw6rbvNiWV6OA91fg34zuEDSFqQsjdXHlq84YaKwBmgF0z9Ir6
	 +hQlezecad6dbmR5+LKJxeFBUPIAIKIefY1GBF48wsFL1LZtcQ3cN/knNZl/Jv35SUUw/
	 JwNW9HYhxNHMpztT8c+vZgNsaK20G0+oXEyzhNcNYopJgdrLw0Fvb+GU4DLoyzF5wdN9K
	 d8+56z4s+ctGUiABLLf0on53rGX/l0T6k/oL0pjradvzYT6hR57UuWyiYQ4yD+tB7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=cSBBfPbr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=T4fpviU+;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15AB606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=cSBBfPbr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=T4fpviU+
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2E7D17A01BC
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 11:04:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 11:04:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796227465; x=1796313865; bh=I8oSRzb0Wq
	BEMt8EGn+oXwQMju9W4lTjOsBXwKgSsyQ=; b=cSBBfPbriW006PNjdV1pvtnab/
	QkmW/fUDLDtvGCz/g5tDeazzkBBi4cZRVqjSpwcGgX1wIc4v8A2Oz5pOEOwJia5d
	cyzujAtrg57KFdFu+QI6sAeqfbjGd4bjVPwpPDAayh0kvD7CBEvFdPlKUsDqnLXi
	RUgy/UHKCnObgZRL9kI9jhyGdpmh+3+ha3aWarf2kpIjHU7bD886PPt8zmxwJ7E7
	iA/g2FaqgIb4VAd8W1SFIe7bZSbOjMstfQn1cdTn7RyPdSG2mYijOoO9czF4MDi6
	Hp/LCg9BIqMUVbnfeT2yixrEySF40MoqWvb6sjipMhGU84vC7yItEv/kjMHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796227465; x=1796313865; bh=I8oSRzb0WqBEMt8EGn+oXwQMju9W4lTjOsB
	XwKgSsyQ=; b=T4fpviU+3UVbkU4v3kNs6UjxiAmIGYSxnmyMqYYhQtIUorC6rpO
	E6ZoXzO9Z5wK716Ln/gUKOyqzM+i0URIHXtH/vefGLu86/TppvqXWS5wULpN+bQj
	FJpzFL8zNudADW3gswLHV0fICL5Fcy+0++xLJz3gBe8C/draTVssIGGzya9gmYvZ
	ArSq1bxgkTgKpXRc1gugnbUR9oOHKmHnqsyPGN80FMbNpiSeTHMTyZW0vAj8xQmr
	ShwPh3fN5opAi96VarVIFtPOZCpTc3fZ6GUHkTP1DZ1BsCEw7YIEIf5gQfK+FG1w
	iaZJTSMvlCuZUGIaXL6F0Nrr2pnwT1Ip//g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796227465; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oM8++ntK3J8zfBizrvYWEftKJ+zqsXCZPN8/8lkIgNbCWGT
	FcOCLmsjjJAqwn7+ofa/jIZMCBUwto6vzJ+qMY95A0E2NVTuTnonwFOMQklAhiUB
	4JSozy8OIre9+vR5CeJS057p4WMd+KY1d6zW8tyHf0qi2F9uqkEXs4PA94zhfK0t
	1f8CYzwNp4CrijTq4O7OlHh8z3kSp9kgZrv8Rg8CD8u4XE/CgXRj4GE4o7ViTUZc
	8pUP//4HxX+6cZ0yyU405gYglDWYzcOVdDKOlZzqEMDf/SeCmepiAOE7QNF1nWkc
	TVlh8+J356DU5DXzVSRjc1hk12RQl6uAM3kfP2w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yq2M3dezGvRpb7P8OxhTPSccbakJIM5dZXukTgF1CQo=:Q+0Y722MIUjqbZTRk3sNUNHc24FULnOA3ibXJj2sUpc=;
X-ME-Sender: <xms:iUEQa2523gP9A89fb-1oOtI1Uz8yRctcj6WVWutClY4tMF8B0D41VA>
    <xme:iUEQa17gGu5tzI2G0U2VhNVYtZUmRgyLqIft8OgHgwmwBUOTlRppzOrIeUvYuo07-
    Zm8zlqJNG_EvYIFEgVjBge1gjOMjUGEyHpyr8c0F_a_YgDf3J2thuE>
X-ME-Received: <xmr:iUEQazHy9hWG5XLr1c7F3UaN_4mCU6l6YqM4qsN9KZEzurU2nz_YGA>
X-ME-Proxy-Cause: dmFkZTEWfF+qL2QrjVOmmLPSySnUCKt3uJX/eWjhwITgx6nWy3WU4QbW5tUKdkiSEcxAJe
    17kI/lYqyiM+IUVwjAj2b+WY4CSrXCWVcuVjm4prOgAOiOoxM5kMyuFP1fwjP+QqbuvkS1
    mZxHAtojDW5UzRYVkD7PaW+WJgxdAKWFvqypcsQQZZ6Hu2q/V+5G+eG+Y/OOFXFLKMZDtV
    AiVS8dRtFEyq9Cj0QHTFdFIa0gEru3lgJpjAcEyq/lft2r3uWxafn/cHDVMlClmzdMhOL1
    L1ZVyGoRF4MbGlZid5cobm2FpzlPd3ZcY3rrX4VX7/LGPX5hnmRgIUbqQAKy3nWuiJrcAc
    wWC48xDrwLi4Q1w2/z73abUQtanQgWnsGjRlhPsVOyb/+3J6/JvKqB+GffqbYd6DqcCMVg
    B40rICAEiPUp07y54xAHiNctgOLGV66/+ck4/E3O0zyz9F6d1RC3k/rDj2k224h3LrQDbQ
    w3o52S/RnENAgUgQ1z7mlisPdCp7nqhodQuF0MivLeM8CN9ZsD2iMYY6fLqWeXba1Cegkz
    +v4qlYoscV0nHHDjGAkItsjkw6Mu05M7CYrQ5uEpPRPQWc8ipX81m+6076A8IHRJ80PyCE
    wzlbuEXuMjrzC//ebjKn50UWrPfexLNTf7lnDN7L4qUxkWNxuzTlEcZF/21Q
X-ME-Proxy: <xmx:iUEQa-RtwyI9S_q6pMNowtOS90QkQxi6wy7v9DviF35qHsnNDrxMGQ>
    <xmx:iUEQa8sf51Gnv5-pf9SEgNDP9IUDtaUewRDzlPrHsHIwDywbT4cKag>
    <xmx:iUEQa9zWtHzbDgALOrdWciHwLlMkNyfzk5-zueaObTP1H2_b-AF1Ew>
    <xmx:iUEQa27WbUj-FiMitR0NNCkSKxZdRm_4t2aNBdnFop8jP4GqxURaQA>
    <xmx:iUEQa0qoAjDBq5xq0ArR4iANKmpP_rV86Ces7Wzmm1YHXcHad_43V20n>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:04:24 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3617b681 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 16:04:23 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:04:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2 0/5] builtin/multi-pack-index: remove global state
Message-ID: <axBBhZVBmKH4N_uI@pks.im>
References: <cover.1796075503.git.jltobler@gmail.com>
 <cover.1796147221.git.jltobler@gmail.com>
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
In-Reply-To: <cover.1796147221.git.jltobler@gmail.com>

On Tue, Dec 01, 2026 at 12:16:11PM -0600, Justin Tobler wrote:
> Changes since V1:
>   - "--object-dir=" is now parsed via `OPT_STRING()`, so the option
>     value no longer needs to be allocated or freed.
>   - Clarified in the message of patch 2 that the repository may still be
>     `NULL` until `parse_options()` has been called.
>   - The synopsis and usage strings now explicitly list the common
>     options instead of using the `[<options>]` placeholder.
>   - The common options are now added at the front of each options array,
>     so the order of the "-h" output stays the same.

The range-diff is rather verbose, but all of the changes look sensible
to me. I'm a bit indifferent whether the more verbose synopsis with the
common options repeated is actually better, but I don't think we have an
established way of spelling common options out. So that's nothing that
really makes me pause for too long.

Thanks!

Patrick
