Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331505;
	b=WLAu1Ccm3HBQDbCDS2gP379UR640lcvwQftug8t3CvgOhmmBxtZq5C5HoMdvp4FMjtBI
	 NjAr/lgou0lsZV3vRTLTsgJSDK0VEQ+rasOyBzLGWUY0iWmBkLUXsI68jbRnzaHrhymxx
	 IBKSZt8jbmyWNmDGg6igiWVDEikf9VqlJMQBoS6n2WED8F6F8z/udr1AMsP5HRt9jdJ4P
	 eYpu+NLWMwwltZXlC6ONC7vmiF299pcqubsqzrp/N/SpodT/GGOknLlMRSa68u0Auaru7
	 45etkVpIK+JpsQ82n0eohpOJ0qCLV4s5DNFvs5dZ+PkwdUlieFrsxLqoHS1+g4oRRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331505;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hq0N5ADWcs29ktsEzoGrGqWio3uAFDUthaBtG4giy9k=;
	b=1NF6UuG1KxVRfj4tEdYgAMiUnqvjSyolWE4oxSin0aBleH/n1CycQB/RrsCuIIAn+PDu
	 4T5yCm6rTknIKfcbAil00vty/rj5qKNqaIC6TzHdoJcGJuo5SSDqZx6UWDuMtXfFuddSG
	 LIQm8HOCdEH6AwR4+9WyuQbd9NGMhNit2DHfLUwIP3B3HNpJyyxmraujNc5q7hx+M9/Ss
	 pqiOQkjsLobm3ZHs0x4C4nzAqSbnP3+b3FAAZhPqw4itmL7OnBJb8fT3pn0NzC6cjJiiV
	 uvDv2X/ZxnezeKX1b7mHXHtHSYwkjeKzAEa/OZ97iO4ONlWDLjBafpVplIX0OWUYpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="ID/vXR0v";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="r/JmnTY3";
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DBB606A324
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DBB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ID/vXR0v;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r/JmnTY3
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4023B1400048
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:45:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Tue, 15 Dec 2026 05:45:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797331504;
	 x=1797417904; bh=hq0N5ADWcs29ktsEzoGrGqWio3uAFDUthaBtG4giy9k=; b=
	ID/vXR0vUizdX8PQ7VjSZ7/9uuMghrv7wy02WGHTQVl4HzF+85eg5jVdXfxgyQh/
	omhaZ18YBNkimpZQ5o0EsAZwTi6eLwMoCbTHm04B6yK0CznNhwGkQL3HDZ4EO7zW
	ZN3KwEQNvwVvJ5JN2HR8i3Agp/jIH3+3caRcJwumsvGoPMYfNz9C4/whVUbCz49g
	0+Q/RHj2ZJ2Q4FNsHgu6McFIrYfwMzfsJICCs5OG7mS304XLH8n1Fah8beG4ecb+
	pJZmxMcW4Zxzs5r0mMZOpNRK86OVL/lsRFy0NQbaMmzMJCRLIo8G+izqIUoY1ALY
	lBhHUYEcE0BETRks9Zvkrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797331504; x=
	1797417904; bh=hq0N5ADWcs29ktsEzoGrGqWio3uAFDUthaBtG4giy9k=; b=r
	/JmnTY3He2q07/bR3hvIRcM3561ksZAVMwHUjcBjYn3PNnerWy0k5x/JJHfMAIeb
	K7O6c7+cZ97XeZ+lCav/bIgWxfr59XtoO7AtCjQ+TiTcqZOGfGHnwylnVWdC+icd
	M7+TghhU6iyPUi9GYxp+4C2X6EgCLpi0NUvPSsXoOOUBwrIA7eoL5sM+MUFEdYV3
	Uwu8vzgBd9i0ckKTY8TMwbU8EGdhHSgfUYyh+UXawN2SkNQt4nc7JLPQjVmdb6qf
	sxUfAkYr1P1M9HA/rUaywys7oPgAGvvhuhdfviT4+DJF+8VGS8fzbO4n3b95snnH
	hgK+y1Nnf4AFho1dpFsiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797331504; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:D6G1O3OrkPu3jGO1aafrnlXJ8ONg03Dksv992DKDjrr+Qsf
	hw1g/DGr296bB3Mq8G7Q6SVXnWAJYhMCvxGJjrR9Y6NzjBb7Oyah5FCuKDpurvgf
	bCuqNg6xnzzlP4lYV+Kug/xAVFSw+AffCfh0tZzC96SQH7wg5DUUKShmNF76r5jr
	ZFDR3U9/3q5B1XHXGbkLOysh5oga6avAGuGWMFZI5XOziT5G1PoQEJjK7b1ZjjUg
	V4JEMOHpZAj9bJCHxuX7HkLJCoNOXZC1zaRT6q5u6hbqHGi5LbqTBUK20I096sd1
	W1oUY5Biaq6bjKvvnTwgxBFm0/ihvX1es1XkMrA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9VZhpF0HAldPpa9IIyGNsksjBqvsUnvtusfXGg9k/aE=:EMzSDCsvBIFWG1PI7skZRBqAvChGUQl9638w08lR9TQ=;
X-ME-Sender: <xms:Lxoha9pecCOkhrPCseix3N7w474_IQ7Gjj9So-IHWJ_1qL4jskNXqg>
    <xme:Lxoha2glNaRFdqZL82AtSN6BLuKMIj-i_zo18GSgp9dq460_eJVMPg8a7lkyWj4xN
    CaJwqc6P4sq_Ptp38fKKY8k7xMheqsZ7nwTooR0TIYobP8AvyiepYU>
X-ME-Received: <xmr:LxohayjwLvm4_fuLPiV5g6bReDYXM1bIsMFmSBZwdkOABy7oQDT8TLBG221QUungkDlATw>
X-ME-Proxy-Cause: dmFkZTGoQt3k4r4AwVKrMsKEhkJ4x8fS2ENqPDHAS95/H6kr0VZ3dKuK5s9arHYkqNTNcn
    fYvjxV8ku45OCk5h0WKMFS1b6udDfCa+gtv2fiYtYxtoMOq3f/wH9gdTJR9yfaUJQvf8sp
    wp6RRACE0vE3MWEgVWlhOboL+s5lFtQLlfoJdCWYB+W3aydJVpRQddIkaef4H2Lg/hExpW
    2E9bxNxePvqlMXmY9I3yJY/jPP7KqKQ1MyrHD05EKWORq3w4hBwDWT4E6f8b3fysVFonui
    svEV3TbVNqGGGmNQFWA6NXtALvXFxuFKomrqtEmHSMNsYMUtARdxqdb2yOpdWqRlddtseS
    MzqvctKGLI2b37YlbTRWy3br4vFyQQawjHBDzVvvZBo4O/9oV8ERTbMhwCmRPLfElANM1v
    qI8FK+EDLvtOEszizQE7X4l2kSOEKm7onrBkWfk8Uf1gzvns4Chymt3G/oOcetWwdsLYbh
    s6J/AReuZ7ZJ9nzxyxXEaRvNmpsnZb693Zspdxe2wdhe5SnT1DlQDxAxTBbcwJEHcrhf7S
    nGvcs046oZsXhcmMC4p2Habp5oHAMsAHShwM6SdGF3Ncd5h1FiFpmf6XuEgkIwCrp6UBky
    9CgR6qMx38pV12YyEwb9C3jimi7Z3q42SykqF01lzPisxgd0C3Ws7sP8gObQ
X-ME-Proxy: <xmx:Lxoha0hbQd8J5w3FRxJ6XfxUu0vZwiJPiIlMG2DZ0EGROYFPaUFevg>
    <xmx:MBoha6JKTJKhvGCQPRnw9cCX96MV2yn0aJsm059EeHyys0fGYaaeJQ>
    <xmx:MBoha7Gs3SL31abMkOSqBySLrrAojf_FaCKfJtR4Gfz0Aaf9xETnBQ>
    <xmx:MBoha2TV7gj_DfjmbUvCL65XqA2yan2Qpse_zhJOmjp1LgCF91hj5A>
    <xmx:MBoha9LYlA_qCD_CCPCEi1ZJc_PSwahgTCL-jgj1UxsdL7qReFrXmFdP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 05:45:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 633b01b7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 10:44:59 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:44:55 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Philipp =?utf-8?B?TMO8dGpl?= <tech@philflow.io>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Taylor Blau <me@ttaylorr.com>, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH] commit-graph: do not expire graphs after a failed write
Message-ID: <ayEaJ5QD3MO2hMtk@pks.im>
References: <20261211170654.2433303-1-tech@philflow.io>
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
In-Reply-To: <20261211170654.2433303-1-tech@philflow.io>

On Fri, Dec 11, 2026 at 06:06:54PM +0100, Philipp Lütje wrote:
> Since 8d84097f96 (commit-graph: expire commit-graph files, 2019-06-18),
> write_commit_graph() calls mark_commit_graphs() and
> expire_commit_graphs() even when write_commit_graph_file() failed.
> The expiry deletes old ".graph" files that are not listed in
> commit_graph_filenames_after[], but that list is only complete after a
> successful write. In split mode the entry for the new top layer is set
> only after the base graph has been renamed into place. When that
> rename fails ("failed to rename base commit-graph file"), the entry is
> still NULL, and the first old ".graph" file that no earlier entry
> matches is compared against it:
> 
>   #0  strcmp (l=0x0, ...)
>   #1  expire_commit_graphs () at commit-graph.c:2493
>   #2  write_commit_graph () at commit-graph.c:2666
> 
> (line numbers from v2.52.1). Since the process dies, its tempfiles are
> never cleaned up. "commit-graph-chain.lock" stays behind and every
> later split write dies on it; with fetch.writeCommitGraph that is every
> later "git fetch", until someone removes the lock by hand. We ran into
> this on a Forgejo server, which always fetches with
> fetch.writeCommitGraph=true. There the rename most likely failed with
> ENOENT because a concurrent fetch into the same repository had already
> moved the single-file graph into the chain.
> 
> Even when no entry is NULL, expiring after a failed write is wrong: the
> chain file on disk has not been replaced, so it can still name layers
> that are not on the "after" list.

Yeah, I agree. Doing destructive operations is already scary enough on
its own. But doing that after an operation that has _failed_ is even
more so.

> Skip marking and expiring when the write failed. That also keeps a
> failed write without --split from deleting the chain file, which
> expire_commit_graphs() otherwise does in that mode.

Okay.

> Without --split, num_commit_graphs_after is 1 while the filename arrays
> are never allocated, and so far only expire_commit_graphs() set the
> count back to 0 before the cleanup loop. Check the array before freeing
> its entries, so the early exit does not dereference NULL; the new test
> in t5318 covers that path.

That's ugly.

> diff --git a/commit-graph.c b/commit-graph.c
> index 983c11ce85..b05a552b89 100644
> --- a/commit-graph.c
> +++ b/commit-graph.c
> @@ -2707,6 +2707,14 @@ int write_commit_graph(struct odb_source *source,

I was confused at first because this function does not exist on master.
But you mentioned that this commit is based on v2.56.1, and there we
still have the old function name.

>  	if (ctx.changed_paths)
>  		deinit_bloom_filters();
>  
> +	/*
> +	 * After a failed write the "after" state describes a chain that
> +	 * was never completed, and its final slot may still be NULL.
> +	 * Expiring against it could delete layers that are still in use.
> +	 */
> +	if (res)
> +		goto cleanup;

I feel like the comment is way too verbose for an obvious action:
writing the commit graph has failed, so we skip any subsequent work.
I'd either slim it down or just drop it.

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

Okay, this is what you hinted at in the commit message. The question to
me is whether we can fix this issue at the root by ensuring that these
variables are all in sync with one antoher so that we don't even have to
add the guard here.

Like, why do we even set `num_commit_graphs_after = 1` if we later on
reset it to 0 anyway?

In any case, I'd say that it makes sense to split out this fix into a
preparatory commit so that it can be discussed standalone.

> diff --git a/t/t5318-commit-graph.sh b/t/t5318-commit-graph.sh
> index 6cecfbeaa1..c2f1384e2b 100755
> --- a/t/t5318-commit-graph.sh
> +++ b/t/t5318-commit-graph.sh
> @@ -1010,4 +1010,20 @@ test_expect_success 'config commitGraph.changedPaths acts like --changed-paths'
>  	)
>  '
>  
> +test_expect_success 'failed write does not crash' '
> +	git init failed-write &&
> +	test_when_finished "rm -rf failed-write" &&

Ordering is wrong here: we should first queue the cleanup before we
create the repository so that it would be cleaned up even if git-init(1)
were to fail.

> +	(
> +		cd failed-write &&
> +		test_commit A &&
> +
> +		# A file where the info directory belongs makes the write
> +		# fail before any graph is written.
> +		rm -r .git/objects/info &&
> +		>.git/objects/info &&
> +		test_must_fail git commit-graph write --reachable 2>err &&
> +		test_grep "unable to create leading directories" err
> +	)
> +'
> +
>  test_done
> diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
> index bf7ba0e558..9596e592c4 100755
> --- a/t/t5324-split-commit-graph.sh
> +++ b/t/t5324-split-commit-graph.sh
> @@ -765,4 +765,37 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
>  	)
>  '
>  
> +test_expect_success 'failed split write does not expire graphs' '
> +	git init failed-split-write &&
> +	test_when_finished "rm -rf failed-split-write" &&

Same here.

> +	(
> +		cd failed-split-write &&
> +
> +		test_commit A &&
> +		test_commit B &&
> +		test_commit C &&
> +		git commit-graph write --reachable &&
> +
> +		# Turning the single-file graph into the base of a chain
> +		# renames it to "graph-<hash>.graph". A non-empty directory
> +		# of that name makes the rename fail after the new layer
> +		# has been written.
> +		base_hash=$(tail -c $(test_oid rawsz) $infodir/commit-graph |
> +			    test-tool hexdump | tr -d " \n") &&
> +		mkdir -p $graphdir/graph-$base_hash.graph/blocker &&
> +
> +		# An old graph file that an expiry pass would look at.
> +		stale=$graphdir/graph-$(test_oid zero).graph &&
> +		>$stale &&
> +		test-tool chmtime =-3600 $stale &&
> +
> +		test_commit D &&
> +		test_must_fail git commit-graph write --reachable --split 2>err &&
> +		test_grep "failed to rename base commit-graph file" err &&
> +		test_path_is_missing $graphdir/commit-graph-chain.lock &&
> +		test_path_is_file $stale &&
> +		test_path_is_file $infodir/commit-graph

It would make sense to verify that the rename succeeds and prunes the
stale commit graph when you remove the blocking directory.

Thanks!

Patrick
