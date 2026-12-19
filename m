Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703797;
	b=mRPSHPyAuuHad+ks8rDxrkp2FM8+HZXFJH/tIv3JPqUFsTY2OF+PO6R9MsmO2rUa6iZN
	 MzFffVmboS5wYjDguX0wAhmplLExf21O+6tLRCgcSZTmYlO13U4xQSRJ/eiK6IdGaV1LP
	 M+qL77FuJbLFVRrRbrp8EpoaMykLCi9w5RcVVvD8AeoEPsvBKHmImxnzzwSYCrRkNYwCA
	 Rz/CihgOjhk55jRC2AVco3yCP5c+e+V8rOG9Ou/AmVeYb8Qn4CmOmQzCD4tujX0al+K1e
	 BR+fPX7RXz9otmsnE5XOc8yhmZwBhzISgsR/rNr8pV0ODGOI3JKLwfTjqYYQiLbadDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703797;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LtSvmkrrYS0+JthlQV6ces06/2nRzjSWltA1eAVUImQ=;
	b=UnIfJZjEN+/ri+AHd8BMCvxfzqVz7QTH67l9AGS5sKywAgXhNa6uEeK4i345SD8J1/Wd
	 R4jxYCHEPBahzOq7l+dewh0s6lMSVLoE1ko9c9xxU66yETIfrw2vswJR+bDgjJDGoCv+e
	 i+hEgQPe+2Zie0cnTFy33l77znIrEU4+nINvxKvzrg5MLMsZ+OT2Ovm3rMxLT8QUz6GU+
	 5JcxFmhx70fc8vNDGz0zCwGDMHG+a0MgSQGK0NH3pmu36V3YViJ/pawJQwalm7goFT2UG
	 wXTM+g9Q5TDyJSXTN+EUpQfVfNb+sVw3J9P9IWB0FdVm+GTBkWLfbgkbYU2SmtScfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Gaf1POTS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yyPt9Ul9;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB006606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB006606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Gaf1POTS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yyPt9Ul9
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 3A1EDEC01A2
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 13:09:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Sat, 19 Dec 2026 13:09:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797703796; x=1797790196; bh=LtSvmkrrYS
	0+JthlQV6ces06/2nRzjSWltA1eAVUImQ=; b=Gaf1POTSORyxo666Y8lt3AdFhF
	AmmXRBIgvax1G3i0YbZbB5grNkzqYA7KNxQGaGIGSCowl2NRHbo97mip0vRFoTlF
	3a7mtiT4iiw/A5qwb/Nf7L2P/54aS9IgJuvlEXDa7k5QY8CRgsbFBOjyAZ1TqWwD
	Xn0xvZrvkiWHFXtCA2NwB6YcJshWNTbyBEy+zI71pAC20eg3ksurpYNx+/4/sa9y
	QD5MW0oIETK9147dMJ6qiehZVcgl5OvEKAE1/n80tfz0XxdEk53Fjj9Fp3RtbiHd
	2ktQo32f4K/QncL+baunIuJIfS/QH53adIJP5/7glpbZ07gtaUqatx/wT42A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797703796; x=1797790196; bh=LtSvmkrrYS0+JthlQV6ces06/2nRzjSWltA
	1eAVUImQ=; b=yyPt9Ul9PyCWYosNtp3lFddTNYesQMQtGw6+pCfSGIz56S44A1u
	VtKjhB8qRoOPAiXmQS+MCkz92g6JC8USucqjuiAqWnI4DMZB/zZF2IzWvFr2I+xb
	nd2zDlLySD78xfX2kapmVKDeNPQ5d0QuJtLxKibwAK8gG2SO4RCu6wskwNTryEDY
	gWs1vpZI6WUUQSqHZozGy8kZCO/AutD9g9Q5GhRwXtaYL0glHaUsSe8mBNDTVbau
	XseXEcugF+K5r6aSjNuemNiHwWC6ENlfAwAV7BGSqwgEF1i5Z6kn7ggbEWOOFDyc
	lwQTDWJ+fSjdne82NCUyAGHxZcUq+2jfdPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797703796; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kesRayqRZh9pUGPkzcbT0cO8qMqgxesiPHuTfbS7HtgNzPY
	epUHa6Cna8FoFStXZQPU5FPs7URqauwC0B1R/DDgpKUmCwQfvUOXfPMhXe8ze8hX
	ra7x9HmdxUbfBnBV9PtgbJN8VpHDp7FT+BBg6atfwdIbjKGfecZoLsA9ZMl/bv/s
	+B0SvUqocR4E7bm6ZB/dC3MpzTvkEV9GtHS6rOSzqxYpo7tHd0rtIAff66TMaxzE
	YENe1Uciy+fR38rUtiADSYovPJ0c2I3CWTJQpYHLXfnI7NQgyUlWGdsTy+owdoM7
	Yg4xXTTY7s+uVyoOhuql/M65nhXCF3UZttIVQAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YlRCMb6XvsFjfd8ZQp8NUXshyuDnhQUvktsYRnJJOLM=:gm2S6c/EJlQMKEfnH5Gae0ojyi07t7eOUMhrfMVKtt0=;
X-ME-Sender: <xms:c8gmay8nKTENtjd_tU0_7gi1YzDyokHoOAriKqzE5lBI40nZgvZm2w>
    <xme:c8gma5upPCyblg_BqHw9U8h_TZ8msBfVWtjXz5wuQhzq2ONC8IpgewzQdee1IyK34
    XtojUn2RhNDOnaM5l6c1qskpDaLSQRExLrUH9CAbI-I44b0ek0HiSE>
X-ME-Received: <xmr:c8gma9CGA4nQ7pzbBkX4j3zBDfVqNtPnD3Ar3ZZ0rrReftvO3fx6w7zDN1JBFtAFLtYzlDCWPrQ7MWZWAFz6jXm-gPEz350Ong>
X-ME-Proxy-Cause: dmFkZTFK+J2k0qd0rfCDw3xD+gG76T1WbmyAss66GY8X8k4pdM6Ug09DREu1eb3FpEfpQQ
    5iy117Pw+urMSdHusMmnxTlGumM9foFy1wcpU5jLz9sL7926aWShtlkBgVY0ZJvyzojzbI
    RpHvhrhMICucDExvDJ1Z6r9kqmee0ipuaSR1JEXzL2YC7BW0XFwCHiyYdHkuUTvGoJt8U7
    RdHiog54eEoQs0dUMVxDOP/5rA4QppDTW6kQycwh4/wjqvOkiyH2yNCyUTK/RuWchxAa40
    G2PHVPo81/dFWQWtsnFKSRE2pZmW3e5wCO5uhTjZ17ASnKdEE7FutaGO4MjbBZatqzEuko
    EqAvrKR7Naqy+ozoBlq4iUjQIk7rTBBqkk+BGPBftPFkbnzQM+XynpyY3kRr99w1mzZs1f
    GwUaRH9RIVVbXaqXKoUhM5dz/y1HyV+wOWXyYeHB7HFtuyG8gjLPFQaSiYLIVaRqFmVZSO
    TN5POYryAyTgh2dc5ieJp0VrupD5IBOpMvcDX3Mmx8W7zFUnxCWDZWLBgQ4KMJfsc2UoWe
    V0mCsuCca2YAJP7NBKyTtII0uPCR0patkYey71LemzLojkFzUEXaYsUCnfYQLiabpga9kb
    7eh/7Sj8n6oXp08TyYR5ajh2uDh5WcpiBrL4FfviJcJUtshXwZ5abG0VVq7g
X-ME-Proxy: <xmx:c8gma5VUfwKVUdrNzBiDs7Ck-pJQMwGJpKGmK5OXcD6kxKYmt6Jcuw>
    <xmx:c8gmazAX0lLnVM7JSzexNosNZty7--qHpLxltJ8Ojewlb9MZoqKZWA>
    <xmx:c8gma09NH1MJt1cpjq2dRx3eZuHBNgHJZpUuVsHmlXidplkeqAdSeg>
    <xmx:c8gmayH4h9JKNJK2XyQV3iRWPhCjq9mgD5i3Z_iVgDU_3P6dI9N2qA>
    <xmx:dMgmax8gndnLYkvOTzBYd6WZK3E0NEqLdYxhFPjdg-n41bevbEQ88R7x>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 13:09:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 3/9] odb: add ability to pack individual objects
In-Reply-To: <20261215-pks-objects-builtin-v2-3-c5b31a759bc2@pks.im> (Patrick
	Steinhardt's message of "Tue, 15 Dec 2026 12:04:39 +0100")
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
	<20261215-pks-objects-builtin-v2-3-c5b31a759bc2@pks.im>
Date: Sun, 20 Dec 2026 03:09:54 +0900
Message-ID: <xmqq5wwpi1l9.fsf@gitster.g>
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

> The function `odb_generate_pack()` is the backend-agnostic way to
> generate a packfile. As all of its current users want to perform a graph
> walk given with haves and wants as the boundaries it does not yet have a
> way to pack only those objects that have been explicitly named.
>
> Introduce a new `NO_WALK` flag to plug this gap and implement it for the
> "files" backend. This flag will be used in a subsequent commit.
>
> Note that we also need to change how we handle uninteresting objects:
> we unconditionally write "--not" and an empty line even in the case
> where there are no boundary objects. But with "--no-walk" we now end up
> calling `read_object_list_from_stdin()`, which expects each line to be a
> valid object ID. Consequently, we have to avoid writing those lines in
> that case.

This last paragraph is new.  It makes the extent of the changes in this
step clear nicely.

> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  odb.h              |  6 ++++++
>  odb/source-files.c | 24 +++++++++++++++++++-----
>  2 files changed, 25 insertions(+), 5 deletions(-)
>
> diff --git a/odb.h b/odb.h
> index 72d322b3b2f..06ff7b8d3d0 100644
> --- a/odb.h
> +++ b/odb.h
> @@ -672,6 +672,12 @@ enum odb_generate_pack_flags {
>  
>  	/* Do not use bitmap indices when computing reachability. */
>  	ODB_GENERATE_PACK_DISABLE_BITMAPS = (1 << 5),
> +
> +	/*
> +	 * Do not perform an object walk and instead treat the wants as the
> +	 * exact set of objects that shall be packed.
> +	 */
> +	ODB_GENERATE_PACK_NO_WALK = (1 << 6),
>  };
>  
>  /*
> diff --git a/odb/source-files.c b/odb/source-files.c
> index 8b1df3e559f..d0947a08e10 100644
> --- a/odb/source-files.c
> +++ b/odb/source-files.c
> @@ -1124,6 +1124,18 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  	struct child_process *cp;
>  	FILE *in;
>  
> +	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
> +		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
> +			return error(_("cannot generate thin or shallow packs "
> +				       "without an object walk"));
> +		if (opts->haves.nr || opts->shallows.nr)
> +			return error(_("cannot limit the packed objects "
> +				       "without an object walk"));
> +		if (opts->filter_spec)
> +			return error(_("cannot filter objects "
> +				       "without an object walk"));
> +	}

Don't these flag invariant checks belong to odb_generate_pack() in odb.c
instead of odb_source_files_generate_pack()?  Putting them at the
generic ODB layer would keep future backends from having to duplicate
the same validation, wouldn't it?

> +
>  	CALLOC_ARRAY(generator, 1);
>  	child_process_init(&generator->cp);
>  	cp = &generator->cp;
> @@ -1151,7 +1163,8 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  		strvec_push(&cp->args, "");
>  	}
>  	strvec_push(&cp->args, "pack-objects");
> -	strvec_push(&cp->args, "--revs");
> +	if (!(opts->flags & ODB_GENERATE_PACK_NO_WALK))
> +		strvec_push(&cp->args, "--revs");
>  	strvec_push(&cp->args, "--stdout");
>  	if (opts->flags & ODB_GENERATE_PACK_THIN)
>  		strvec_push(&cp->args, "--thin");
> @@ -1205,10 +1218,11 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  		fprintf(in, "--shallow %s\n", oid_to_hex(&opts->shallows.oid[i]));
>  	for (size_t i = 0; i < opts->wants.nr; i++)
>  		fprintf(in, "%s\n", oid_to_hex(&opts->wants.oid[i]));
> -	fprintf(in, "--not\n");
> -	for (size_t i = 0; i < opts->haves.nr; i++)
> -		fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> -	fprintf(in, "\n");
> +	if (opts->haves.nr) {
> +		fprintf(in, "--not\n");
> +		for (size_t i = 0; i < opts->haves.nr; i++)
> +			fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> +	}
>  	fflush(in);

If we were adding to the rev-list command line even more after this
block, I would care a lot more about "sandwitching" opt->haves.oid[] in
between "--not" and "--not", so that later addtions would not be added
as UNINTERESTING to surprise the code that adds them, but if it is not,
dangling "--not" without anything to negate does not hurt ;-).

Of course, cleaning it up for haves.nr == 0 case is a good thing to do,
so there is no need to revert this hunk ;-).

>  	if (ferror(in)) {
>  		error(_("error writing to pack-objects"));
