Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326276;
	b=liD43X5JLE4tPjp1j3Uj/RC9liBrmVf6VkHwsC3M1Ri9LbZS0o97lWTcC52mp6ncfa/8
	 UvfPxW4bCAHvhHQ1ZOAiwD8UO2Bq5EbVRR9U64In2Q2lWyoQIqoAFUdz4/ncpn+SCfW5Z
	 QMsWW+5VZ8P1cInTBfGZ1TrFSBxDOhQOmKqYZdCnJJAxF9kceXgcsF5sFtCFz+50qsv95
	 h9uFi0rZ41RBFs3bXNlgKrP8hXgTfM42LKEDtiCXnePWFERT6rLUu/Ab+1ojWA6mCxwMg
	 R8DWtsNcNevwXcu7kMOmCvTKkElzzi84dgGDraeztgyGjURjZMxxIqw2IuzYr5P9iAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326276;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/CJXN8CBqWGc7pSho/1w0NoiYd7GUoqL0j8CbbRWVIw=;
	b=wtoS0NSzBWqXmzGpQoLVxN5F7wJtAcaoGEilq9ESohWmF5lL11HVthdtMtVMV6oTpQ5E
	 mC2IEPeVCBneDIJsorlaUFGyJtNraLFY5wiyYU3ldunc7rBFhU+xeKVcFlzF0rXr4OrZy
	 tLKRBdoOcLZHJsty1AwQ4yXywQ7CK8W6aGYvXCKto6qBuGrQMJ9cvCjm2EkWyKzDSH2tE
	 /uhPU6UYXLZCX7PrC4otWLrbPv2S7eQmwgatWmaHJBzB8+pG460abSXoJrYT/3LOpBxbG
	 HWCRmX7aGrItREP0j6Pkf3TQlRXLNTss8v8l5G2toEUbGunD3fOOAhFXGqUVId/VXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RaEwrfKN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RXiXj7XP;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29460606A33A
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29460606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RaEwrfKN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RXiXj7XP
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 26B68EC0074
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:17:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 04:17:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797326275;
	 x=1797412675; bh=/CJXN8CBqWGc7pSho/1w0NoiYd7GUoqL0j8CbbRWVIw=; b=
	RaEwrfKNW/7tX+VEL8qCOOT2mAi3vssL22bYxsuuh7rsIae/Jttq21/x0J8MjDoa
	WbvSGQXWFdHYjjo2eIUfWLhvE1HWHqtM3Eea+SxNXkVqkcCirYBuA0rWv1EwmPY4
	aah5V9QvY9U6JR6E+5+aYV1OgTRnHzZnZE/HXw/hcwgOvosoTD/S20nRWm16aMAE
	2JdQPBYHozpSE1LGc7hbuTIO71xyE8rwm5tJvT3XmT/soPvuFqIwAVtuf61AsT6p
	H2XPNbXuhtPtGAlEJ8AXfqVx0xwry7bGGcOUPNsTFEry30bfV2LEGzUvr68KioYL
	Lf/FDpwfnnS5h0X8yx0B2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797326275; x=
	1797412675; bh=/CJXN8CBqWGc7pSho/1w0NoiYd7GUoqL0j8CbbRWVIw=; b=R
	XiXj7XP1LuGPjuvdxtCn8GEV4+uZSh7ZLK7Kd2hVgcw5c7ZoMyHP3x5He68yyzgS
	hQej9jq7SCCVRoh4OeWGRgxFiziIng1lF+bYC67BYvb+gmlicBlPg9AAioC9dh7X
	QHQmwnjn7/qVZHa6jf391Hai6bmYrfoznCH+CuEoxjsNZvelIOlZ9l5lSP3VDSci
	Ml3j/DbaWw43a3kW0A7WpRbpqFSTrHXgWLuR9wpjSKy/Uc7ADAiZ+LFGoQpdUEzH
	NZpXiHf9/IKEWfco+RVZ1WlTOwEc+K1MC6iwOs/bMU3WukNPVF4hp8sFMZ26+1oj
	p4LPUB0mD5UE5hsj9GC4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797326275; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:c/O4tQr43P6tTCQmr23J8TXE7Mwt/Suw+8nyuJGpJrhgTgB
	xeAaWSscknTBHgmaupeP4D1m7LB3WRvIL6ZDCA0OHwIM+MsRKtLzX+fibHp63cpH
	TrZ1JeEYWYVyxOr7wv+tQhuUGNfrgR/KDLjcxnhyBJMeIFDz5QoEWX26YnPvT90z
	hXOVFGRzSLe7Oy8ZnMG9uJvCeVg8ycR8leW7+ynGi1LbHMNBSL29Uopij6KG/qE+
	U+ygx+T9f0tLHgNqhqtxwCWUoc5/N4EKZmIkeKixjyY/aA7vLHX7c+9x1DpoO7Yq
	Zu8z57wq9+IheMM4YO80rSjBY+CPpxvlfh78i6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:d54j3PQW5NwrpfRrIJtny4npf2YD34y0XAmrZA0wGDo=:B0xnvQfKqu+jcMU32Geps8mML6jcCrIjuv6qpC4L438=;
X-ME-Sender: <xms:wgUha6bpZVIsKHPKeKOYUjU_dw_MytvyUzQD2eT3NSkI-aRKU8SzAg>
    <xme:wgUhaxHhyPUn-9aO3HbCEeHIXqkRmrpUm6_VOM26-meW5PmIQvtw2hZQ9feQtzHGd
    x5nGusJ7AfnNikDwgA7KE1LWhL1Rk6XZWkA9u4q_uSsPqY2s8cAIEA>
X-ME-Received: <xmr:wgUha-x0LKMHgl1R1E5TRhmGlviAmPIWASSvRRSa20E16Eqjz2V0V2XjV6euh2y0yuDdgA>
X-ME-Proxy-Cause: dmFkZTFe7Ahpj4Va5uTvmwHNLEkkG5t/gLHDMyTm05GvktMJpvYVDXUB33sih5SZSiA/VU
    C0+xR4aTm35sYlJ4tjtGDaicYlM5zSNrb4HDxxXu/bfPM3Fa6BRYCl20Hi6bt0/mUJm5lR
    3Q7xuZaYIMqn9OBS+T6NL3un3HeMJxD4IoNEaWOrPIkuhThbo7/2mwjjcFBGhjOzZHHGk9
    jdZmYCVAvIHtQ7IcBFWFJ2JCZoJWQM5KhEQkJFJKFo1bhUSs+AXrqA+pEwI/iKgrJggVG3
    DUoVLhg4LuJsvJY0DgQtgpk3Qm7lGLnArybV94sGPZPrMizoVi89FWpKIGvkln/gl3mUT2
    KoCbNoQV8RytbNNf46HTUFH84wiYiyNq+N4RySj5PrqZFYm1qUIuA1oHwhtE4x6u0cKg+i
    ezY+VJM2H+My1rkWVLFp9KLNxvLExJLt0GRJS+D1omE95XGrFIbpkIjUIxkxfBH7QLFgz7
    KW5twCnNYSkiZIe+2t6nkG1LCmXZ0oDr6ghWG0E7tAQnsa5NRe9uML+3Htw/kdDvUgBHU9
    +NAEC7wVTvRmkbzW+J5QfxSR8qseRfU6H3GcpaSlil/Sk9ALz7l5ltaNS/c0BAJ6xccPFg
    JuYCQZGZUTgdEFYt4avtCNWZtsrT4DTgmFNM0LlFuCI/omF+pfc42WfEjanw
X-ME-Proxy: <xmx:wgUhazlAd8BK03K0IBputM9THOL-i7meu9RUPfIHcC4-RdZGVzSIFw>
    <xmx:wgUha3ldex90d2MC0eGj4kAF9JwK9UlTtqPnUPjOK-BEYqwTUC3JZg>
    <xmx:wgUha1yhPeaD0lmjYdEGceuNDD_a2-mNpaHKK-WevyJvTpPfqgFYSg>
    <xmx:wgUha8rSDv7GNrcKppQe9iKbXc8KjdHeAUcNalWC-v67blMrbgKxIQ>
    <xmx:wwUha1Mea273jfKpesS0toxP4p-Hzt8dV8nUahQwZFT-7h0dNMbLN_YN>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:17:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 51f89b1b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 09:17:49 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:17:47 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Subject: Re: [PATCH 1/3] commit-graph: die instead of BUG() on a missing
 parent
Message-ID: <ayEFrQrnNOkaXrqi@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>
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
In-Reply-To: <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>

On Mon, Dec 14, 2026 at 04:14:25PM +0000, Patrick Lühne via GitGitGadget wrote:
[snip]
> Replace BUG() with die() to fail cleanly and remove the lock, and add a
> test that merges all layers while a commit in them is missing.

Yeah, that feels reasonable to me. A condition that can be triggered by
a corrupt repository is not a bug in our codebase.

> diff --git a/commit-graph.c b/commit-graph.c
> index 983c11ce85..8089229ac0 100644
> --- a/commit-graph.c
> +++ b/commit-graph.c
> @@ -1255,7 +1255,7 @@ static int write_graph_chunk_data(struct hashfile *f,
>  			}
>  
>  			if (edge_value < 0)
> -				BUG("missing parent %s for commit %s",
> +				die(_("missing parent %s for commit %s"),
>  				    oid_to_hex(&parent->item->object.oid),
>  				    oid_to_hex(&(*list)->object.oid));
>  		}
> @@ -1286,7 +1286,7 @@ static int write_graph_chunk_data(struct hashfile *f,
>  			}
>  
>  			if (edge_value < 0)
> -				BUG("missing parent %s for commit %s",
> +				die(_("missing parent %s for commit %s"),
>  				    oid_to_hex(&parent->item->object.oid),
>  				    oid_to_hex(&(*list)->object.oid));
>  		}
> @@ -1430,7 +1430,7 @@ static int write_graph_chunk_extra_edges(struct hashfile *f,
>  			}
>  
>  			if (edge_value < 0)
> -				BUG("missing parent %s for commit %s",
> +				die(_("missing parent %s for commit %s"),
>  				    oid_to_hex(&parent->item->object.oid),
>  				    oid_to_hex(&(*list)->object.oid));
>  			else if (!parent->next)

The changes look obviously good to me.

> diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
> index bf7ba0e558..ac0b0de667 100755
> --- a/t/t5324-split-commit-graph.sh
> +++ b/t/t5324-split-commit-graph.sh
> @@ -765,4 +765,46 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
>  	)
>  '
>  
> +# Create commit X and its child Y and write them as a new commit-graph
> +# layer to trigger the problematic layer merges below. The merge must
> +# reach X before Y because reading Y first would cause X to be loaded as
> +# well and not dropped. To ensure that, separate Y from the new commits
> +# by a child Z, avoid tags, and generate X and Y until the object ID of
> +# X sorts before that of Y.
> +prepare_layer_with_missing_parent () {
> +	i=0 &&
> +	while true
> +	do
> +		X=$(git commit-tree -p HEAD -m X$i HEAD^{tree}) &&
> +		Y=$(git commit-tree -p $X -m Y$i HEAD^{tree}) || return 1
> +		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
> +		i=$((i + 1))

I had to check what `sort -c` even does, I don't think we ever used this
anywhere else in our codebase. Essentially, what we want to do here is
to verify that X sorts lexicographically before Y, and if not we retry
and write another pair of commits.

Instead of using sort(1), can't we simply use `test "$X" < "$Y"`?

> +	done &&
> +	git update-ref HEAD $Y &&
> +	test_commit --no-tag Z &&
> +	git commit-graph write --reachable --split=no-merge
> +}

The test setup feels rather fragile to me. Do we have a way to
explicitly test the property that we're after in the newly written
commit graph layer?

> +test_expect_success 'merging all layers fails gracefully if a commit is missing' '
> +	git init merge-all-missing-parent &&
> +	(
> +		cd merge-all-missing-parent &&
> +
> +		test_commit --no-tag A &&
> +		git commit-graph write --reachable --split &&
> +		prepare_layer_with_missing_parent &&
> +
> +		# Delete the object of commit X, even though the commit graph
> +		# still points to it.
> +		rm $objdir/$(test_oid_to_path $X) &&
> +
> +		# Add two commits so the second layer gets merged with the base
> +		# layer, leaving no layer that contains commit X.
> +		test_commit_bulk 2 &&
> +		test_must_fail git commit-graph write --reachable --split 2>err &&
> +		test_grep "missing parent $X for commit $Y" err &&
> +		test_path_is_missing $graphdir/commit-graph-chain.lock
> +	)
> +'

Okay, makes sense. We want to see the expected error, but even more
importantly we also want to double-check that the lockfile has been
removed.

Patrick
