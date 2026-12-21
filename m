Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853102;
	b=AEPrjx/ALyYX/fssMOFm/0DeeEUS+9g2r2rEEol35HXeVO8FmNXbEo1kZ9U9zQHDuooM
	 BacRMIDNuKmz5b3kmdvVeLs4Jnz0yO1kSk245ZBXUM9R3g8pSnW3/c8fvzZmg0iCNdxXq
	 35KWpzJTqJ1LnsravwzS1dA0u9hT4NFQ3x6lbIEvj7Um0RQ8FQbOrRxWlCroarT+LrI0s
	 trw2nwB1R0/ivc9H6JVitmK/Tr7MkGY5ctQmZh+gemQ4ol4eRQD252Rrff5VFNUxg1K3N
	 Sfbl93RpW05DXofyARlORcJjfoX4wg1KYdmVWHeo0TKaVrfvWcibkHhO0u9+AxTangg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pnOm7yt6T4MapactPiiEH9qEhOIfCHUVYa7voG4DNhc=;
	b=ViNqPfSL218Tp23fj3tQQ6VJd2ZusT39y9yJSghcauSN0snJ1stJNkpXei9IMFjCr23n
	 t/kglc8fWrmeR4x0xwCjEfiaod2dZZfeeQFZjRpDCfjIYz3k3JcjAnkxRQ3BKllHKqXh4
	 idgsWKMRLoOO4HCv/sHxtHH7BK8Q7fQkvZFfvLfCGgTwU2cawEYuA3sowBpd67HD0dveJ
	 w9CYMIWd6jGxaav33+e2IQriZ/bJP0/m3LZJGi6n2jcmxNPEtuvdVioCLdXPGDLeQJls6
	 wE1xfi4Cohs1oFCB6gsAf4eERXXhfxUK3+huiFX2gnaayUH2/t3A8Q+g3vsKd/mOt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WXHSYkff;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pTZrCVyr;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A70606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WXHSYkff;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pTZrCVyr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 8F5B11D000E1
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:38:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 06:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797853101; x=1797939501; bh=pnOm7yt6T4
	MapactPiiEH9qEhOIfCHUVYa7voG4DNhc=; b=WXHSYkffO1f52uO3k7qirUxPIr
	hBW30yZJ8DxbL2yD5mr8G6LuXbcKLroVBmaF718HSKSKtvkF9MIFFm6EcussRE+p
	iZcCnYiUMhUnyBqp5myRFQK5DEj9iMajpod5ydcvfz9Defpzphn5lRj0vcXc/3R0
	OOO7ZaghApBtlZOqZ8XLHx5Lvb1OhZv7om/5UyVcmt6bXyiPgbCt9WbH2tiPTpk7
	PmY5TaR+ytODxeTCfzx2jpBp2Q8zCcp7iaor+fEOI1wXOoOAwEizLu4X1C99fzch
	hpnPZY0+6IsEyUkHKcyy1o7HmPg46B22UCSMGMlQ13erWdIs//HkJYqwjjmA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797853101; x=1797939501; bh=pnOm7yt6T4MapactPiiEH9qEhOIfCHUVYa7
	voG4DNhc=; b=pTZrCVyrTZRxBwr3nmD2blL6wDRzaL+As1drX2TakwbDzZPd4Sr
	1gr1x402uo/6vl4MvA2ZJXR/J2f9kDXpvrQJ7QYctzudseYZNzE0aRT9ddrjdPkh
	cPytLU+c5UOIdBFRUUIeO1xS59Jkn7EKIAqcWCWGvT1aehQC/0/DBxhQvOVUkEvj
	MJZgu7zlLEu5dk+66C1xxnOTFG8OOhyQPLB9T4AYXHhQXTVfD8RYpX3eZh+Tsw8I
	P5y9MEsbiLrm1ztowFhTCUBWtbmOVgCpR0Oe00hFdHJErU2QAWyFsteDPdi7qd/0
	5B3upT8eg+qBNdgHw5QUnShbbAlTIkjsRKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797853101; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CP6dA691fzx/FO4aTEn/hpXljfstgMEwrS6EWG3lZJc3Z4c
	87p3jw6UQES83d52uFv0fv23AY/lp2q+gm62PcYJ9cpkTK6hHN99Qcpnw5euRkwk
	YCQ0aD1DxIUh/islmuDwC3nR2j8mKC/JyARRHVifYZEnHaYxaMqxGGvStHUU1Vtc
	Iw93C26yl3fskDRzPK7qBhZV73iRGlYRlmQ+j3zEDICzHJjJlIbpjQ7CLAoQollu
	9IWgfNzDXvgGgq0gzxgkK8yIizrQ1eHNy4jmbLHeXnFEdUZLOdTbQrhUvadqhmwy
	IC+ilBezfQ8GnusBfbDPEXP0lwS5pho+S0q+zWQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:M6kixzV70IlINI6AsyQVanIuiVi5WGu0HABmfCpzMH0=:xmbN6QHLqvwSX7cC4mFpwyLLCRqpsbZ76HSLekGDA4U=;
X-ME-Sender: <xms:rQ8pa-308rKwDAV0VzP4MzhV2vVfUYxjAD1rxwDu-AYh85AggqUoRg>
    <xme:rQ8pa4guzXtm1gvYzYjdI3-nlMjLdnh-JdEvlkMZoou-y2lzJ_Z92XOdI4ARXs5mn
    lZH1dKGFQsgfVZJdTFB-Fr4AjOwJvGOplODNkVz17DvJ0-L1uqahw>
X-ME-Received: <xmr:rQ8pa0QICRidfs9dPA6DkHg282NioAr4qwgrvik1xG-zVhgki0CWvg>
X-ME-Proxy-Cause: dmFkZTGzZkog6O7rDwrHUoHwQEMAWCZCUp61frgtEqH0gQwP/YawjGviAHCxjb6ErpDYKM
    +VW3XSHycgYbeW4J/K2CC5eiRH3oEJ1z8sgPzsctpsF+H+QFTg9VsM02xfFqwDzVlXKUp/
    2ym+3OzfJZ5AbjeYUWln++Ee1MpeYVb0v1NXSGuOP1ORWLe0Uh4T000AC7cT1csKHDVe6C
    hmn6XZujxF5az1hLZoC1axqiCpY3gemIpH2C5oFOn1RL7NFVAdcLkU0fzjq0mdywEybf5j
    Kq3i4UMhEfWif2pudFeR0wKi4ZnEWOSXJ/2L/JQ8icA0oHDCiCKsmcXhsLjGSSQ1ReLII/
    jhGr4I+ZMYS3FvD45St7wX1pPnLsEfDSAlIjvi01EIhKOHKmxutTcGTLAhcuX2EqGh6gKM
    46HusGIGO20S/NNoLhEj9K6Qe6k5917J6u7VVvvPBIOI9Gb1lzWX7JosnAEwjmpCE99gdC
    88+eqqTY8j6baQYUWrKdArwdn+eSz80Va6Xu9hIzhM+jrY+qKBcsB99nRswe0604Pm1Vs4
    uxQYfRO2ckUUpwiVWyviQ/7UzbwIvHsYjxWy18ZFvywwhp95OgvSEYbyCLF5dpjn5wXsZN
    FpunllUhg5BxCbWKud2chTOf5fePrc0u2bcFl3zoQHnhyjKE2ToOEJLuLAZA
X-ME-Proxy: <xmx:rQ8pa5ggwNj9QKxucjBvk6c74cPNc_bKYM-IXY7BUNe7RqASVVxgDg>
    <xmx:rQ8pa07sly3R7VZ-2KOqm6BsHGOl_8P78wCUeMM7rL_6J6N3h7Gyiw>
    <xmx:rQ8pa2Ayd27egT20_HnbAQphokDKbOvYNP36bPjIv6S6tPzuy3J6rA>
    <xmx:rQ8pa7a8VT4vlJ_19Heb_izw_AWFVXQdoZNS0JHwFRlFdzkigAIlmQ>
    <xmx:rQ8pa-JxnlQHlxTstQ2PRwU7USiCqZvrb9dHRJJ4QVjosfRQ9m59aqrx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:38:20 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 11878690 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 11:38:18 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:38:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 9/9] builtin/objects: introduce command to verify
 objects
Message-ID: <aykPpxw-RYwtPd41@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
 <20261215-pks-objects-builtin-v2-9-c5b31a759bc2@pks.im>
 <xmqqwlp5gg2u.fsf@gitster.g>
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
In-Reply-To: <xmqqwlp5gg2u.fsf@gitster.g>

On Sun, Dec 20, 2026 at 05:39:53AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > git-fsck(1) can be used to verify whether a repository is well-formed.
> > And while it supports several flags that allow the user to specify which
> > parts should or should not be checked, it does not have a way to very
> > specifically only verify one data structure. Doing so can be helpful in
> > several contexts though, which is why we have introduced commands that
> > allow us to verify specific parts of a repository, only, This comes in
> 
> You meant "verify only specific parts of a repository." probably?  At
> least end the sentence with a full-stop, not a comma.

I don't know where I picked up this construct, but I always thought that
this was idiomatic English. Will adapt.

> > the form of "verify" subcommands for git-refs(1), git-commit-graph(1)
> > and other commands.
> 
> > +static int cmd_objects_verify(int argc,
> > +			      const char **argv,
> > +			      const char *prefix,
> > +			      struct repository *repo)
> > +{
> > +	const char * const objects_verify_usage[] = {
> > +		OBJECTS_VERIFY_USAGE,
> > +		NULL,
> > +	};
> > +	struct fsck_options object_opts;
> > +	struct odb_fsck_options fsck_opts = {
> > +		.flags = ODB_FSCK_FULL | ODB_FSCK_PROGRESS,
> > +		.object_cb = verify_object_cb,
> > +		.object_payload = &object_opts,
> > +	};
> > +	struct option opts[] = {
> > +		OPT_BOOL(0, "strict", &object_opts.strict, N_("enable stricter checking")),
> > +		OPT_BIT(0, "progress", &fsck_opts.flags,
> > +			N_("show a progress meter"), ODB_FSCK_PROGRESS),
> > +		OPT_END(),
> > +	};
> > +	int ret;
> > +
> > +	fsck_options_init(&object_opts, repo, FSCK_OPTIONS_DEFAULT);
> > +
> > +	argc = parse_options(argc, argv, prefix, opts, objects_verify_usage, 0);
> > +	if (argc)
> > +		usage(_("command does not accept positional parameters"));
> > +
> > +	repo_config(repo, git_fsck_config, &object_opts);
> > +
> > +	ret = odb_fsck(repo->objects, &fsck_opts);
> > +	if (fsck_finish(&object_opts))
> > +		ret = -1;
> 
> Shouldn't cmd_objects_verify() call disable_replace_refs() and set
> repo->fetch_if_missing = 0, just like cmd_fsck() in builtin/fsck.c does,
> or do we specifically want this to work differently from fsck?
> 
> During odb_fsck(), a .gitmodules or .gitattributes blob can be visited
> before any tree that references it.  As fsck_blob() does not see the
> blob in '.gitmodules_found' or '.gitattributes_found' yet, fsck_tree()
> queues it for fsck_finish().  When fsck_finish() runs fsck_blobs(), it
> calls odb_read_object(), which passes OBJECT_INFO_LOOKUP_REPLACE to
> do_oid_object_info_extended().  We end up checking the replacement,
> never checking the true object, and miss breakage in the replaced
> object, no?
> 
> Wouldn't it cause another problem to leave repo->fetch_if_missing
> enabled in a partial clone, too?  The call to odb_read_object() in
> fsck_blobs() does not use OBJECT_INFO_SKIP_FETCH_OBJECT, either, so
> it would trigger a lazy-fetch which may fail.  cmd_fsck() disables
> the lazy fetching and cleanly skips instead, right?

Yup, will fix these.

Thanks!

Patrick
