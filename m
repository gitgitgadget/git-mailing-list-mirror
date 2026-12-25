Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210702;
	b=xemFu39QQkuua3T0IKNytFCBfKdxJ7x/CZwCKLXKdo6Rrhv2VAiLZ8ZAtJkhTNeK81XG
	 8veicXXdi0YsHON9wZipLfMKPmg9iaNsXGLOBjGqQE0+IvmRwHmC5x/YyVqy2CanR7y9q
	 A5NhE1Ivq2ywifSj7qYF+X9XYsm6jnE1Dxl0Ag2tSGBBd/1f48vJBfdUKen3aZ3lHu8Sq
	 xi+D2edYk1zI3MFiZdyR6OAJ8iYoO7XtLosIQm4ViMRvr8oBJPlFQo7bvBHrFGcbfpS4S
	 xyLp7S6UzscMl/WF83M5annS0KhYqCmPuATe7I19tbXa8IBtJZzomntNxkd13FKWxzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KB8CeIS2fvNa0w14RaTuoHtMrVqGAEpBLms8ZAvW2aA=;
	b=sfYWmorFGOk9rDEgi9VoIYJSHX3jdOA/6vJtYOhsTmpTOEAqDqF+HMeBkAgjmtlgeII5
	 BfjZ1lEfewuxNwf9+/nKdYZL1SQCEq1sSZEw/PcUcNsU8gr4VjrWG4OolYZh3hmEjCclL
	 yn3JDbp152JuD4XbUT0lo/UFaUKmzrWrfL6aShgnv1/TnLKYKyPZNA8UCBlUjVCSLymcK
	 wpYu3dJC+5xykAWh4vZlYw2ZYO86OdHU9h0nkJsYUUWR3nvZ//99CVBe1UKunBB974/kG
	 81Cyy6GIOW5oq3sC0juZfo+cdmDdnUDwpHqbkdKZIY9BpdlSaUO4CRfJ6y4B5kbHaGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Z9Fw3Hln;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J7MVjn4g;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30516606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30516606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Z9Fw3Hln;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J7MVjn4g
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 57EB214000FE
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 09:58:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Fri, 25 Dec 2026 09:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798210701; x=1798297101; bh=KB8CeIS2fv
	Na0w14RaTuoHtMrVqGAEpBLms8ZAvW2aA=; b=Z9Fw3HlnqvyNZGBrjKtucNrNfI
	ei8Wrfprt3x/kUic1q57wo3CU34aZOQP5PUqNJzR91zestuE9+TE2BvgPztWzMte
	tdxXATU60N+VmsfWxeSjBdt5WkCHTQCzII+mkG0LPulCvQt2+T5l0i8td6UTUWF2
	nzb2ZG9BeS/WmaqeiThIpaZmJyywupWrO/43ZnrthImj6T4ph/RvshPbDA9kMytH
	pCWM4DkVKO9Bf5LhP22/6OYAf8HHQcPpl6vWK6FBEYAqJgeuQmXyLMfFxnC/jwby
	cqlKPiakflTL88mZx/SljCIbspnJjU4DJRaKBkt5tq49XWu0YC/Jthd9lXSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798210701; x=1798297101; bh=KB8CeIS2fvNa0w14RaTuoHtMrVqGAEpBLms
	8ZAvW2aA=; b=J7MVjn4g+M8mky++zmPbs7WMR/m4eAh1pULH0o9MjpvrlmMMG4D
	i2ZeJhFfeIEmxTIE5OQqP/ixVhjkKFZDE1PQVp9xrrmxieK7Z2U9PW/isUGcnDQN
	9muw+xJc30CS9Fq6uFLwupriaC69fplthdntYlCesngMiI+TfyrTz8/VxhoaHrfC
	kFEKMD8tXfgOqp5ayBLQb5FaBf5hBcw7MSl+lCoV2e2ntg1L2huK3tHF1CgdnV0z
	zT209/upyfY5o4x6X21Jr44a041hRTtWGvFIvQo4HeT/B4TvsXbpSzHZ9vnxbFK/
	1SRBtmqN15fgXHZRCgPZymtKxg2mH+iyJ8g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798210701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RkV4sgwIKppucgmixL502ltRANc6XfIxtOgEaAGJVIr+iwx
	6Kg26/KFamPho+thkMSkelmh/fGt3JgJ1qMzm/21GKdYSXkGkKP/nLMXq2rAunwt
	trVy9LHP9YTg/osBNvzv1GKAw4ioD8UWMGkVPDc8YdnWkRKed9yJMNvAxZ7g043g
	QaqhobVhGhzHz88kL8wnkfHehkRA4I72WT6eGtLcFTiMP//TGF1uHhPnl+B4YE2J
	YWr7wmz2dyGvT5NZmrxpXQRNXsu3hXr9acUd5eVGRmeNE90WXBXEudLarkekKhlc
	wvwF6adjRCCyMTgV6uzEe6t2zhvZAnXY7GDLBJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1aYPIGCko6uMGJF9pUasqGBdX4aAY6pZlBjxIqklNNo=:otdF/Pxw6wqGWtt1qzojZ6ynS6CC4xRMWt70rK5C3qw=;
X-ME-Sender: <xms:jYQuaxJOHsWLqNePNGAHGveUPLPKmboQ9J2FKBy-rXW55Wdb9xX_lg>
    <xme:jYQua0BQ0NdtBWMkPgi6_fOzY4Z-GxsX8J-ZdDyEIInkO0Drc0vP_QnnjVmugTPuy
    g6DT5YOYYdea9rE7jhIhlthZ8XePRgFQd4DbZZAp4X7upMA-CR7SU4>
X-ME-Received: <xmr:jYQuayA-3imFYigAueIs2xgWa4AyhtBpcMjO0WZ2Nqye8vMADv5ITbJOBBFwtSe75UuF5sviaNLxpF8kqHEnH-33RTQ1zUw3fg>
X-ME-Proxy-Cause: dmFkZTEo+NHsKncPU8sSOgaJFoJV9LctWN7Ns9yvu2FIl3k2QzrZBkWdhjV/TmdBOShiq8
    YjTnL0GJyDsoHXu3608GFEiNm0uc0fbin9gp77cwvUjg/ETQzAcqeHLpLk9d3G8+VrR+wR
    T+AAWPQzooCaax5lDy7wsksQaegySLxFZewh00Uj7cVAQF4dd4nKgN++3gQISLeYZzO4BD
    q2RKx+LeD/eGEy4fHem7W8Tx/ccREHzPfdeVhfgiP6ZxIvRqhESXILqTQFdOmr4yVTlvFX
    KziAMiww6o11rbvTbsoDS/YD1atxV+V+sqkFrmnRZ23WRGh/b9+WD7k8A+oZQwZIp2JveG
    UvpCRtIDfEdRiX1+ooTR+XjM0xVYDQl+bZMS7Ie9GNMbd9ndrMkddrpoBsyNyhIimc2Ab4
    y0M9qPO5CH1HlkZ/ydZeD3Ax3/U/1Stc4sZMoo2YjCPNET3bJeQC1ea2ADeCc+4zFJPs24
    La2YZbQ0kSktQE//i/PCrGALbj03zWlPT6nPLBAIKzdfWgCS/QhyryplUpt3dwqVVvpYSV
    3NY2DCm6ERuKXWLF1PqRQPBb9OZlbk+1QyO5PlbRYU3T8G/Jl0sXhm+wIVp5CyU2YANW8Q
    Q2RAAfGcMH/GUAM+eVKfusmLD9GR2MI8ny973k0Lqf+QP2BCLCX0Sr8LNTKQ
X-ME-Proxy: <xmx:jYQua-BdkgpRxJ86w1vCR-zxc9HgzjmpAqeygqc1QGQPQMqRGBJwrQ>
    <xmx:jYQua1r1PgCxxpcfU9wBqii1mfSQrT0up1olWjQJvIdRr7FBlR74WA>
    <xmx:jYQuawmtMeoKNdH3gVHU_0NtsMMiVpkAYptLs1NY5kfgy5bDvTBMDA>
    <xmx:jYQua9wKIgHLwPLlvve8cV8SBa4iqMLw3aX9fhb65xUcsp_jFBQDJQ>
    <xmx:jYQuaxdJiKa_UaYGwA-wrEyH_CbBF9aSurG7tdFlQYYPARQ0Ays4yLzu>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 09:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Matheus Tavares <matheus.tavb@gmail.com>,
  Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Subject: Re: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
In-Reply-To: <pull.2391.git.1797963952483.gitgitgadget@gmail.com> (Alexandre
	Zollinger Chohfi via GitGitGadget's message of "Tue, 22 Dec 2026
	18:25:52 +0000")
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 23:58:19 +0900
Message-ID: <xmqq1p75z9tg.fsf@gitster.g>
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

"Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
writes:

> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
>
> Before queuing a file for parallel checkout, checkout_entry_ca() calls
> lstat() to check whether something already exists at that path. During a

Not just lstat() but check_path() verifies that leading directories
(before the base) exist, that they are all real directories (after the
base), and then runs an lstat() on the leaf to notice a collision.

> fresh checkout, most directories are created by Git itself, so these
> lookups usually fail. For nodejs/node, this means about 48,000
> unnecessary lookups out of roughly 52,000 files.

Where does "most" come from?  Do we have other mechanisms to worry about
that would also muck with the filesystem while we check out?

Also, how much does the patched code rely on the fact that the operation
being carried out is "a fresh checkout" and not a "check out these paths
from the tree of the HEAD" (aka "restore") or "check out this other
branch" (aka "switch"), and if we rely on the operation being "a fresh
checkout", what would the consequences of applying the optimization in
"non-fresh" cases be, and how does the code avoid it (if there are
negative consequences, that is)?

> Keep track of directories created during checkout and skip the lookup
> when queuing regular files inside them. Before doing so, verify that the
> directory is still a directory and hasn't been replaced by a symlink.

So, is the idea to collect cache_entries being checked out into the same
directory together, run the leading directory check only once, and then
check these entries out?  That does sound like a worthwhile optimization.

> This is safe because workers already use O_EXCL when creating files. If
> a file exists, whether from another checkout entry or an external
> process, the worker reports a collision. The entry is then retried
> sequentially through the existing code, including its lstat() check.

Doesn't checkout not just create but remove files with CE_WT_REMOVE?
How would it help that workers use O_EXCL there?

>  entry.c                                 | 37 ++++++++++++++++++++++++-
>  parallel-checkout.c                     | 28 +++++++++++++++++++
>  parallel-checkout.h                     | 10 +++++++
>  t/t2081-parallel-checkout-collisions.sh | 32 +++++++++++++++++++++
>  4 files changed, 106 insertions(+), 1 deletion(-)

It is a pleasantly small diffstat for a huge payoff.

> diff --git a/entry.c b/entry.c
> index 03959a6c2d..3a1c9ba6e1 100644
> --- a/entry.c
> +++ b/entry.c
> @@ -49,10 +49,13 @@ static void create_directories(const char *path, int path_len,
>  		 */
>  		if (mkdir(buf, 0777)) {
>  			if (errno == EEXIST && state->force &&
> -			    !unlink_or_warn(buf) && !mkdir(buf, 0777))
> +			    !unlink_or_warn(buf) && !mkdir(buf, 0777)) {
> +				parallel_checkout_add_new_dir(buf, len);
>  				continue;
> +			}
>  			die_errno("cannot create directory at '%s'", buf);
>  		}
> +		parallel_checkout_add_new_dir(buf, len);
>  	}
>  	free(buf);
>  }

In create_directories(), pre-existing directories (including case-folded
matches on case-insensitive filesystems) already hit the earlier
has_dirs_only_path() check and continue without reaching mkdir().
Recording a directory only after mkdir() succeeds may be an attempt to
guarantee that new_dirs never contains an existing directory that might
already hold untracked files, but after a directory is created like so,
a process external to us (e.g., unrelated scheduled maintenance jobs)
may drop untracked files in it.  Would that cause an issue?

> @@ -439,6 +442,22 @@ static int check_path(const char *path, int len, struct stat *st, int skiplen)
>  	return lstat(path, st);
>  }
>  
> +/*
> + * Is the path in a directory that this checkout created, and that is still a
> + * directory? Then nothing but other entries of this checkout can be there.
> + */
> +static int in_new_dir(const char *path, int len, const struct checkout *state)
> +{
> +	const char *slash = path + len;
> +
> +	while (path < slash && *slash != '/')
> +		slash--;
> +	if (slash - path <= state->base_dir_len)
> +		return 0;
> +	return parallel_checkout_is_new_dir(path, slash - path) &&
> +	       has_dirs_only_path(path, slash - path, state->base_dir_len);
> +}

Checking for slash - path <= state->base_dir_len keeps top-level
files under checkout-index --prefix on the normal check_path() path.

It is also good that this still checks has_dirs_only_path().  When
entries arrive in sorted index order, the first entry in a new directory
populates the lstat cache in symlinks.c, and subsequent entries hit that
cache with no extra syscalls.  When checkout-index receives paths in
arbitrary order via --stdin or command-line arguments, an earlier entry
d/a can create directory d, a colliding symlink D can then remove d via
remove_subtree() (which calls rmdir() and invalidates the lstat cache),
and a later d/b still sees d in new_dirs, where has_dirs_only_path()
catches that d is no longer a directory.

> +int parallel_checkout_is_new_dir(const char *path, size_t len)
> +{
> +	struct strbuf dir = STRBUF_INIT;
> +	int ret;
> +
> +	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
> +		return 0;
> +	strbuf_add(&dir, path, len);
> +	ret = strset_contains(&parallel_checkout.new_dirs, dir.buf);
> +	strbuf_release(&dir);
> +	return ret;
> +}

Unlike checkout_entry_ca(), which keeps a static struct strbuf for path
construction to avoid per-entry allocations, this allocates and frees a
fresh strbuf on every call just to NUL-terminate the directory prefix.
Where does the difference between the two come from?  Does this function
need to be thread-safe while the other one does not?

Thanks.
