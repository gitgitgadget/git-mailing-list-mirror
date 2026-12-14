Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289297;
	b=TNEdyy29IC/sfUTkpgAYTXcCw9o7p+LyTRS+yiqVkoBwuWtU/0Ae2U4f6nR7kmo/di+X
	 uPA9ehSshhp4DL7YFzWKMO6jPnaUkP1pdBf0/LkJK19o9B/T4OHsx4e2npWGIRXFSbRqT
	 wTZPnNyd6hx/72sw8O/zxT5jfCDLvxe//HiDKRpMMkoAhDdq3KnrV/L/FJ1MbSc/Ji/B+
	 wulf0nD1SX2z3GcCXi+GJxkC85Hrp+2ACmGVlyflBmiQ4valKYBISjKRck0YDpsvQ1gRJ
	 12P4PmAkDwXtCU1Zvcax6WfjzdEZ88Nz7jq1ioS7c7T3WSoj4H8mPESOxSxM08OXyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AEne2/Wc/MLX9fjj9JlB3H4Kfmvckej5uFvl/bQWfUs=;
	b=UPskbQ8RJ4XxQzsk8EodzqfL4zrSQ0EjKYnd4CeAPCOaDo9QRrYLwsdqYj8QHptdYU6o
	 yjga/UH8wkQvOjmh3sSS8tRpIJCcyEjgd+7GwOlOfTpsUxv7KkjlkatEZKQGcg+QNq+Qe
	 chFDsvchwhuC0v+hsGRrLA3XK2tDplpXQDTreXKYP74D7Ev16OirPizrfPzFh9TRGzGjD
	 PvCiKCm1SpNm/F2sSjPTpAOx7DlsPhIJoMM0b6fuTI5DdeMxdNhqqEhW2eacZrPcaZS5i
	 hD0hlcn/SgBgiWOWW+F9IYlK6dNFoJ0/AFiX3YarPcLo9i78BPHETzYvgfAPBrIv3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SINSDX5D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="HAnYUv/V";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC355606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 23:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC355606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SINSDX5D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HAnYUv/V
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 111ACEC039C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 18:01:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-08.internal (MEProxy); Mon, 14 Dec 2026 18:01:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797289295;
	 x=1797375695; bh=AEne2/Wc/MLX9fjj9JlB3H4Kfmvckej5uFvl/bQWfUs=; b=
	SINSDX5DGIIijh4IzWBDrtsqyxq+jHUBn/2Z0zfd5/Ny5s6DXq0wIDjpt0M49Qtr
	V4REQ6Sb+KMFB8RWQ7eSmTkXCNyMGh2WBFj+5ebTUp0NEX+JIzKJm2aJ8MLnmjvy
	WHgAE5LQf8qQ1LZwA+Uf4moah+XWd2x3o/Bd9W3YYlhOCxodWM5qvppbeQB8DHHn
	H9hgqLtgK5tO+XJWyfWB3cIPh3px92Z3oGYzV6e6lD/Fx7mPHimOwq+NCgm211g2
	t1x7kSxJFJKK1KNe3QGf0Kwwuy5OOkYHwSMtnWLo2dJCqVzdYVroo6QVkYEn24qh
	qf5IZYxDRYXOy14aHCBh4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797289295; x=
	1797375695; bh=AEne2/Wc/MLX9fjj9JlB3H4Kfmvckej5uFvl/bQWfUs=; b=H
	AnYUv/VNQjCC9ZC+jvItFdw1YbV6tvYdvgRMrwHEg9TpIQqOUDrrYvBIjt8wshGo
	k5R2038OdIsovss2l94wDf32tLo5DZ2HieDdaCEaaolb+wf6YAaSePymWDMsoN6g
	IfZ+PMS1R280PR5fZapy3hQCuv53WOpUpMgbXvTCEhJABriuSL7qWgDc6MxLBxqC
	TUanz+JzyjT+5lxLKYXOon1HpH982YCjAD6u1ZK5jaGNUc3z2/Jm8e4yWalKNPDs
	NJzqlq7IH9AI3vlSXYVwWp0v5NxCNMEWWm4da/1YFWQzh/JTuO1zBAixecYPr9AJ
	4bt09LsSFwdiZi/O5nVGg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797289295; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VLkQ/7IbzIKZN4E6hxSUSiquRwRa5dJxgChRDkspCJn+GgW
	2OINpvQxASzUQAMkwvSwC9vzZFpj8mbV5VLWMeldUL5MQr0HYnT9hYz3shBmUtdU
	nUO5gwqJsT0dx3RPl4ihcP0P4NlmI49/lxgUypCF9157cNpDGB+m45YMtjw7hEd4
	ARWnFfSwrDHn5Vlvt1341u0aU0JYVznETTtClj4d3K2JKrvYnRaRheugylJlB+3/
	u479Yoek/Db77SWuA2W5lg6SVHhzwAXMI3w0xvnHV5MLE5BQ4W/35dgOAZyzOhY+
	ngeTxr+x3ViWKQQC2fvnf6Sgyog0zg/ESuQeItQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:mrelWSMoMgGpMZVn8eweewvBtRLGZ/4lj6QXKQK7y9E=:dc0tF8BEOpqamOH2raI9YNJcBqma6EIfdN5CR64UyNY=;
X-ME-Sender: <xms:TnUga7cg40wQAtsMdTip9a5dlYaImUSAaD0lW1BVgWDSUBY8YrlICA>
    <xme:TnUga06ZPp7xeixOVi3FHF1f7FVKEGMzSQEyiLaWB0533ObZ4UGFBhpDtIWvCHlkT
    95xs8-i-7r-SobnzB_o3MZOMWGnMOPKzivUtbGroDgquo2lIPQDdng>
X-ME-Received: <xmr:TnUga-W0Dt_XsCpBSsgrORiDOxxACVoqxsqICq_TwUmNpClZIdiX4VW1KKe3od1FiJHamQzxWAs3SDFz9pkaZx9fZLZZvNab3g>
X-ME-Proxy-Cause: dmFkZTEbtdg/NiZlfpXqr2d23KMbfyjLuMCpdBW90uC2bbLrB1HYeSHlihXDAU2gXVom/v
    aoziOJ2LrU/O5oaFvfRnVI9eIwERFa5mxI41ushU0oAjrwfC/6KeAKDO0nbHcPXF1TRZKm
    ev4MZtTjUyXLIhjYvfgO+HfQ8kwd9CJuD57yrELKL85fr74O5t9nknWXWeKILVRSYjsIUo
    Oadd3JIUufrzgcJseJ/mRKa35f2ULcfnkVYXFwIwqfb80sNF8Q9ZzCDcmF0i7aPbasU6x2
    D1QDDGZOHjrGMPioqaTevqR9ZPX2jW0P4NTJqQHEcd1g8Fd6fr09v4uSmeaUKGSrzqR0Ca
    OgU03U6g8Jc13gY7ayR/E0Yk3yZ7s2Yw19+m1DcbiMR975FTuOJA74aFnvueGDKOM4VuZr
    lv/7R4Do2IEDPxXnqW+tl+A0t30jkT3sqOe+IYi3YLA1YnB9pFd57FUDJD9zwh7/Uaey75
    H05mQrM6Nh4hQhY8wkZBnhQ8bw6MHR6pCjZxf9IyX7TXu6R5u2UcRu9xXUud5nC/xMmfOY
    rpAyL2YaJj9ztaeZi5Pnm+cfDQ9iC3eh73xyorV8oD94094usjL0W+xTg2UMo9A+cGJsOl
    n30YmZdznGfBqhmyf3z4COVfpZJ63/e/8igLmRLhoY3naaysqjCDzBxG1aNg
X-ME-Proxy: <xmx:TnUgaz4z0mx3AtW_EEEwkuF0mG8SpKZ0Tqo6xQmOlidD7Hm79u6Q9A>
    <xmx:TnUga5pUJ5fqu9d_56vB8_MiY2j0VJ_ae0g8IPrksOLoe-T8jlSmRg>
    <xmx:TnUga2mA6coNIPv1UPREvu28QD5ZIZUH2rbJdBxvjfusql1g5ofpiA>
    <xmx:TnUga1N5nqtl2NnKFg6MsBYKn13tpFnxV-CPUearfD--7qjbLqvx8w>
    <xmx:T3Uga1bQUGDLw2WqnKPH7CNWLStPa5Uf4KYp3H_PHSM4afI8tccMOkDl>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:01:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Philipp =?utf-8?Q?L=C3=BCtje?= <tech@philflow.io>, Patrick Steinhardt
 <ps@pks.im>
Cc: git@vger.kernel.org,  Derrick Stolee <stolee@gmail.com>,  Taylor Blau
 <me@ttaylorr.com>
Subject: Re: [PATCH] commit-graph: do not expire graphs after a failed write
In-Reply-To: <20261211170654.2433303-1-tech@philflow.io> ("Philipp
 =?utf-8?Q?L=C3=BCtje=22's?=
	message of "Fri, 11 Dec 2026 18:06:54 +0100")
References: <20261211170654.2433303-1-tech@philflow.io>
Date: Tue, 15 Dec 2026 08:01:33 +0900
Message-ID: <xmqqld5r5uwi.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Philipp Lütje <tech@philflow.io> writes:

> Since 8d84097f96 (commit-graph: expire commit-graph files, 2019-06-18),
> write_commit_graph() calls mark_commit_graphs() and
> expire_commit_graphs() even when write_commit_graph_file() failed.
> The expiry deletes old ".graph" files that are not listed in
> commit_graph_filenames_after[], but that list is only complete after a
> successful write.

Good catch.

split_graph_merge_strategy() allocates commit_graph_filenames_after[]
with CALLOC_ARRAY() and copies entries from the corresponding _before[]
array only up to the number of layers being kept.  When no existing
layer is merged, the final slot for the new top layer stays NULL until
write_commit_graph_file() renames the base graph and finalizes the new
layer's hash.  If write_commit_graph_file() returns -1 before that,
expire_commit_graphs() compares any unmatched ".graph" file against that
NULL slot and segfaults in strcmp().

> ... Since the process dies, its tempfiles are
> never cleaned up. "commit-graph-chain.lock" stays behind and every
> later split write dies on it; with fetch.writeCommitGraph that is every
> later "git fetch", until someone removes the lock by hand. We ran into
> this on a Forgejo server, which always fetches with
> fetch.writeCommitGraph=true. There the rename most likely failed with
> ENOENT because a concurrent fetch into the same repository had already
> moved the single-file graph into the chain.

Interesting.  This is surprisingly clearly written for a patch from
somebody we have never heard from on this list so far.  It is a tad on
the overly verbose side, though.

Because sigchain_push_common() in sigchain.c only registers signal
cleanup for SIGINT, SIGHUP, SIGTERM, SIGQUIT, and SIGPIPE, dying on
SIGSEGV bypasses both signal and atexit() tempfile cleanup, leaving
commit-graph-chain.lock and the temporary graph layer on disk.  With the
early jump to cleanup, a normal exit runs atexit() and removes the
lockfile and temporary file as expected.  But not strcmp(NULL, _).

> +	/*
> +	 * After a failed write the "after" state describes a chain that
> +	 * was never completed, and its final slot may still be NULL.
> +	 * Expiring against it could delete layers that are still in use.
> +	 */
> +	if (res)
> +		goto cleanup;
> +

Skipping mark_commit_graphs() and expire_commit_graphs() here also
covers the two non-crashing failure cases, (1) when layers were planned
to be merged (so no slot is NULL, yet the on-disk commit-graph-chain was
never updated to stop referencing them), and (2) when a non-split write
fails (where expire_commit_graphs() would otherwise unlink
commit-graph-chain).

> @@ -2732,9 +2740,15 @@ int write_commit_graph(struct odb_source *source,
>  		free(ctx.commit_graph_filenames_before[i]);
>  	free(ctx.commit_graph_filenames_before);
>  
> -	for (i = 0; i < ctx.num_commit_graphs_after; i++) {
> -		free(ctx.commit_graph_filenames_after[i]);
> -		free(ctx.commit_graph_hash_after[i]);
> +	/*
> +	 * Without --split, num_commit_graphs_after is 1 but the arrays are
> +	 * never allocated; on success expire_commit_graphs() resets it to 0.
> +	 */
> +	if (ctx.commit_graph_filenames_after) {
> +		for (i = 0; i < ctx.num_commit_graphs_after; i++) {
> +			free(ctx.commit_graph_filenames_after[i]);
> +			free(ctx.commit_graph_hash_after[i]);
> +		}
>  	}

In non-split mode, write_commit_graph() sets num_commit_graphs_after to
1 only to cause write_commit_graph_file() to write 0 base graphs into
the file header.  Previously expire_commit_graphs() reset that count to
0, masking the fact that neither commit_graph_filenames_after[] nor
commit_graph_hash_after[] is allocated.

Because split_graph_merge_strategy() always allocates both arrays
together and nothing else does, using the null-ness of these arrays
as the if() condition makes sense.

Having said all that, the in-flight topic ps/odb-pluggable-commit-graphs,
specifically fab973a910 (commit-graph: derive layer info from the
passed-in chain, 2026-12-09) at its tip, reshuffles the data structures
quite a lot and commit_graph_filenames_before[] and _after[] arrays are
all gone.  Do you want to review that series at

  https://lore.kernel.org/r/20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im/

to help usher it forward, and if you find the series reasonable, perhaps
then rebuild this fix on top of the series?  I have a vague hunch that
these three issues (i.e., feeding NULL to strcmp() leading to SEGV,
premature deletion of live '.graph' layers (in split mode) or the chain
(in non-split mode) on write failure, and dereferencing unallocated
_after[] arrays in the cleanup leading to SEGV) may no longer exist
there.
