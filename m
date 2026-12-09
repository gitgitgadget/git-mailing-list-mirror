Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800338;
	b=0yzYgTT0M7cxTpwP35nhLMCicue0CfLfgZWBkvumUMtEua2u7O9h1n/XLoZNV0x1WUys
	 pMSZGlC9wnzBgKjIm98n6sM8y4siGrYfzWS9nMNdrrHSaMbgp78xyuc4ryZkL7V9Y9+i4
	 78n1I92bgsIMefylCTnjC6O5iIOA6i+i7B1d5YW9c2YpwyEETZ5sekjNSs8oBxhqT4TDm
	 YRsKmFxvtF21o21M5g/6kBHeQIlspCCEQOadfeb2XsYjtiV0LlpPAGfPdRpCM4aLkVFq7
	 BIcJzDa/cmDAn19Ww97CBIkasucf0Ift5zlYlfYGhU3iMEYzDpiPpe91TaFiAY9oKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800338;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=+AaG0P4JG9fQ00PZjgnSmg3vZaRRpuzyVRZPTzsP5ds=;
	b=vfzlf+sIDJSiBSvOqKKt7SdiM4XI+qqUq6iGi6gY7pN61am1+8uzHW4WlMlxqvGEy0Q/
	 Q1DLZSPtDl1UBSoRXN92ua25ulbMDSgpd9NHa94Vf6VfzHUxk7gRJGn7QoSpqqMl1GLdx
	 4y7cAr8RQ7ZKGQYsib/10BNl+tfbPflFGbuWPb4hHW9NicOBHGljfKP4KjuAW9oXjzcVI
	 B4GSTqap1EadEabWLqP80BiAyMIvt8EVz0YAxkwieKVwHdtoc+E2YmofRt2UMHwV0rwN3
	 1GDwiR2S3Cfl5vFb/xjD8FBmRJulaKxojZ7FKCfh2BPPLtXcdSk9Qh22BGpNrovEfQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RXAyJdu7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iEfaeMVy;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C8606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RXAyJdu7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iEfaeMVy
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6C03B7A0230
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 02:12:16 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 02:12:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796800336; x=1796886736; bh=+AaG0P4JG9
	fQ00PZjgnSmg3vZaRRpuzyVRZPTzsP5ds=; b=RXAyJdu7onSULNpxoUZHPTyDKy
	uOP5nYzVIQGI28ZjGGgg6PUXFDRuyvzruYcSdlWr5ZHdTWACl9yIa+xRnwnj5jwR
	afZ4kyUH1dvI8fL/6dByzrIti3g9u95VwOo1Rw86+EbMMiKd9VWwTlEGqNB2JP2S
	HpVZ16s/1hxMJtNiSFSozXavXuQGS/VrTk+MQ7JnODw3KHH5vccfCiWsfXdJ2jDU
	Z07++Ml677DKiCfhhUDD2rGNVZLo8h2a8FtMYaKptEd2hBguUVqhW73eM23HG9nc
	Y/M98QFpYVenaZHlOl1G/Ivj5mqO9hkfP9cgmlWAMS9b2isSwIrLEF4xbXbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796800336; x=1796886736; bh=+AaG0P4JG9fQ00PZjgnSmg3vZaRRpuzyVRZ
	PTzsP5ds=; b=iEfaeMVyqTXa38tVii8RLuCHgEJLaPgRjVyrJ9Xn56O5f7Y86y9
	HpyzdvYnhuUKBJK0yjImbArYUp1HxS55JJCQ8MsTTGqUFJLAbZ1KGFXGzr+Khz+n
	/TGCwgcg/N7Dg1giMNZd5nT3zBsYcJTaedxwhksJA70wyv4NELr8rYzRCsyXmSJB
	yVuDD//2YDjOYE1N2adfCVg3LPld00YDRhdb9cKDLHQHs8sIB3guUsbWGC0aOdrD
	Tw98eiD5LsUwUuKAznVeRlDf8w3b3HMVFfRdf9gZ6v8vyAvMgiu0jYmHBwomBASA
	bzrKsc5Y+pZ01znP6k3X0u7Rqc7YY/PMynw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796800336; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hPIyuwy8yVLvjbIcXlqrXTYqKaneC0l3geXPxyIQijVYFnJ
	2w1q6Rt3Iph5Va8O7rMP9XTn5HUn+6b/l0JPz2n3DsWFKKQyQW785abMz7JKNpal
	wGPiEuTbytjTndL/c0hu3EcszEqyc/flwirE1tfGgZsappM8vTgzN2EcQLg6Nb4+
	VlQn7L4ey4HX/mdhFmBvOF2wLSSyudOy+g60ujJSPLdnQ6STqEknK4dlQVdnCZz6
	p3Si3vP5rt7EbNWBaFkjguAeqtf11yH+BvY/qozcjTMcU721wfJcIsIZ/nUhdKAt
	TiDUIDDXslEcqDsLNYHUkZjA16okKJf1poV2c+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:qwFH8INJQwBX20ldm4DF6p1xO4DK+XqMbeAefrKnyBc=:ExVC886ZUsMFSzeq/Ta3c+Zt3i6F+l6w7TEUCVc+oOE=;
X-ME-Sender: <xms:T_8Ya-4doka4ujkTkMpw-7__LL2ir1VsYXlJLSQh7PEvhHa26nHQPA>
    <xme:T_8Ya2-Nu0P-K0Orr9ne3p5fvwrhE09RNrOL8rFXsmIr0n-sEydegigLKV6ktzkl6
    d53xfboCHnZPqMYtwCKl-fl6wFniqdf3mLwWj2qGEGeZTm3q1M-mgA>
X-ME-Received: <xmr:T_8YazqwzY_VVsqyYjfp6JqPmbzCHVwfD0eK51q4bc5dDsI706R-UX45GS8s8VymzJIJ_ds-651kqALoot3E9p7SBKlbDBwIMSQX>
X-ME-Proxy-Cause: dmFkZTEtfiouPwba4v+QD0584obv/FKrWSJcvtocO0TAQe8Vr3J/aCspMVplOi5b5oXsHF
    H008mqrOJDS3Qt8zt1TGN5key8ARde0TfOhqL5ZzG6k4vnAMPl3gpkTow4Qa9JpuIvyxo2
    20uHIFWkzlWU0IGtggqcMu5P8kJfOHUKOLcco34QTX7HRkbSmyjlmYK6p8fE5GMSyqWJo9
    q75NYg1hZz+Su1PXQcGDs9t+ny8Eux5saD7/js8VwUZPd4q91zjKJg3GOPH63xziIZr4JM
    rF+CqAtVX+KsPFM9FtCsCAauQzFN0MaW5agDxT5H1wbWPEDe8nKMJFrfp9P5nmeoH70Nan
    /WFwC8qMUXYkHR57YxRYjXtr2AvFG/u0CEIuj3YHpXgJeqqDJeWhfDhRL4S/NEKgO5CqKc
    NgQsLLWaP6vJ/6oF0inYeO3F1MSV3g+qHN0Ij4BF5wUW6HwMurYiNhwhgd27Wc3GoNAuPs
    8+s145mQtNrZWTG2jYvB2+21ziI8UZpEbhyW9bf2dpAGfwXD3MsH7wa5KvIZxc/up7TJD8
    MZyiyC411b7GmIbMwDp3rqNOBpWHaJUUdjfZgRyxMqIFnnWFqH4fkvjcHIfSwesHUR2kXS
    Fd7prPCIIskNwOP0jhNOABebdry+s6jTuzkt0tig4bADNomIObpUzM5gp7uw
X-ME-Proxy: <xmx:T_8Ya3pCST0hMNwxUoc7tkN1A2o5k3ILW2CJpGex0aoLgJZEDNdbSw>
    <xmx:T_8Ya214oSY5GUYDcR7Sb6BUE_TkXX_1uphyxw2-_1qOhhCTxTOcgA>
    <xmx:T_8Ya1EyJvDcs8g9y85UE1lInwswgiWe36qjzmKVNHB5SXYPGKC78A>
    <xmx:T_8YaxGD57SJM2UXR1h0FU3ec6a8WEqkxq8mJInpHi68ENaVTXXXJw>
    <xmx:UP8Ya4jDj7ep0O4Qdczv2I6liFdHgGtKhYyl_Y3Yx9bXSdm2QEuz-qcn>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 02:12:15 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 4/7] read-cache: add read_index_from_ext() with
 READ_INDEX_READ_ONLY
In-Reply-To: <381dfab0dd58205de318f46f3d2c15ba6ee7e7ad.1796672422.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Mon, 07 Dec 2026 19:40:19
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<381dfab0dd58205de318f46f3d2c15ba6ee7e7ad.1796672422.git.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 16:12:13 +0900
Message-ID: <xmqqcxrbszaq.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Ravi Mistry <rmistry@google.com>
>
> read_index_from() converts the loaded index's sparsity using the
> current repository's settings and runs post-load hooks that update
> untracked-cache, split-index, and fsmonitor state.
>
> When a caller only needs to inspect another worktree's index (such as
> "git repack --drop-filtered" checking which blobs are checked out),
> converting sparsity can expand a sparse index, write loose trees to
> disk, or trigger lazy fetches from a promisor remote.

True.

> Add read_index_from_ext() with a READ_INDEX_READ_ONLY flag that loads
> the index and merges any split-index base without changing sparsity or
> causing disk or worktree side effects. Free istate->fsmonitor_dirty in
> release_index() so skipping the fsmonitor hook does not leak the FSMN
> bitmap, and keep read_index_from() as a thin wrapper passing 0.

Hmph, for the purpose of seeing which blobs are checked out, the index's
current sparsity by definition matches what is in the working tree, so I
can see that not exploding the sparse entry is absolutely the right
thing to do.  But I somehow feel that READ_ONLY is a lot broader concept
than that, in that as long as you do not add or replace or remove an
entry from the index, you are doing a read-only operation (e.g., you may
have directory t/ sparsed out, and then 'git cat-file blob :t/README',
which is a read-only operation from the user's point of view).

Having said that, (1) I do think what you have _is_ definitely a
read-only, just at a lower level, that no entries in the cache[] array
are ever modified, (2) I do not think of a better name to call this
read-only at a lower level, and (3) the comment you have for 'enum
read_index_flags' is clear enough.

> Signed-off-by: Ravi Mistry <rmistry@google.com>
> ---
>  read-cache-ll.h | 21 +++++++++++++++++++
>  read-cache.c    | 55 +++++++++++++++++++++++++++++++++++--------------
>  2 files changed, 61 insertions(+), 15 deletions(-)
>
> diff --git a/read-cache-ll.h b/read-cache-ll.h
> index 182fe0a08c..12ddb53f09 100644
> --- a/read-cache-ll.h
> +++ b/read-cache-ll.h
> @@ -279,6 +279,27 @@ void prefetch_cache_entries(const struct index_state *istate,
>  struct lock_file;
>  int do_read_index(struct index_state *istate, const char *path,
>  		  int must_exist); /* for testting only! */
> +
> +/* Flags for `read_index_from_ext()`. */
> +enum read_index_flags {
> +	/*
> +	 * Load the index for read-only inspection without converting its
> +	 * sparsity (neither expanding a sparse index nor collapsing a full
> +	 * index) and without modifying on-disk or repository state (no
> +	 * shared-index freshening, untracked-cache, split-index, or fsmonitor
> +	 * tweaks). Any split-index base is still merged. An index loaded with
> +	 * this flag must not be written back to disk.
> +	 */
> +	READ_INDEX_READ_ONLY = (1 << 0),
> +};
> +
> +/*
> + * Load the index from `path` (resolving any split-index base relative to
> + * `gitdir`) into `istate`. Pass 0 for default `read_index_from()` behavior,
> + * or `READ_INDEX_READ_ONLY` for side-effect-free inspection.
> + */
> +int read_index_from_ext(struct index_state *istate, const char *path,
> +			const char *gitdir, enum read_index_flags flags);
>  int read_index_from(struct index_state *, const char *path,
>  		    const char *gitdir);
>  int is_index_unborn(struct index_state *);
> diff --git a/read-cache.c b/read-cache.c
> index 595497d14c..fc454c664e 100644
> --- a/read-cache.c
> +++ b/read-cache.c
> @@ -25,6 +25,7 @@
>  #include "tree.h"
>  #include "commit.h"
>  #include "environment.h"
> +#include "ewah/ewok.h"
>  #include "gettext.h"
>  #include "mem-pool.h"
>  #include "name-hash.h"
> @@ -2219,7 +2220,8 @@ static void set_new_index_sparsity(struct index_state *istate)
>  }
>  
>  /* remember to discard_cache() before reading a different cache! */
> -int do_read_index(struct index_state *istate, const char *path, int must_exist)
> +static int do_read_index_1(struct index_state *istate, const char *path,
> +			   int must_exist, enum read_index_flags flags)
>  {
>  	int fd;
>  	struct stat st;
> @@ -2240,7 +2242,8 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
>  	fd = open(path, O_RDONLY);
>  	if (fd < 0) {
>  		if (!must_exist && errno == ENOENT) {
> -			set_new_index_sparsity(istate);
> +			if (!(flags & READ_INDEX_READ_ONLY))
> +				set_new_index_sparsity(istate);
>  			istate->initialized = 1;
>  			return 0;

when we did not have the index file ourseles, so does "READ_ONLY" mode
matter, and how?

>  		}
> @@ -2345,11 +2348,13 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
>  	 * to be full. Otherwise, correct the sparsity based on repository
>  	 * settings and other properties of the index (if necessary).
>  	 */
> -	prepare_repo_settings(istate->repo);
> -	if (istate->repo->settings.command_requires_full_index)
> -		ensure_full_index(istate);
> -	else
> -		ensure_correct_sparsity(istate);
> +	if (!(flags & READ_INDEX_READ_ONLY)) {
> +		prepare_repo_settings(istate->repo);
> +		if (istate->repo->settings.command_requires_full_index)
> +			ensure_full_index(istate);
> +		else
> +			ensure_correct_sparsity(istate);
> +	}

This avoids expanding the sparse entries.  Even though we skip sparsity
conversion, we still call load_index_extensions().  I wonder this
interacts with extensions like "sdir"?

> @@ -2385,14 +2395,17 @@ int read_index_from(struct index_state *istate, const char *path,
>  	trace2_region_enter_printf("index", "do_read_index", istate->repo,
>  				   "%s", path);
>  	trace_performance_enter();
> -	ret = do_read_index(istate, path, 0);
> +	ret = do_read_index_1(istate, path, 0, flags);
>  	trace_performance_leave("read cache %s", path);
>  	trace2_region_leave_printf("index", "do_read_index", istate->repo,
>  				   "%s", path);
>  
>  	split_index = istate->split_index;
>  	if (!split_index || is_null_oid(&split_index->base_oid)) {
> -		post_read_index_from(istate);
> +		if (flags & READ_INDEX_READ_ONLY)
> +			check_ce_order(istate);
> +		else
> +			post_read_index_from(istate);
>  		return ret;
>  	}

This somehow feels a bit brittle.  Shouldn't post_read_index_from()
learn about READ_INDEX_READ_ONLY flag and skip the processing it does
that are against the spirit of the flag itself?  This caller instead
knows that check_ce_order() is (1) a part of post_read_index_from(), and
(2) the only part of post_read_index_from() that is safe to perform
under the READ_INDEX_READ_ONLY flag.

> @@ -2429,14 +2442,24 @@ int read_index_from(struct index_state *istate, const char *path,
>  		    base_oid_hex, base_path,
>  		    oid_to_hex(&split_index->base->oid));
>  
> -	freshen_shared_index(base_path, 0);
> +	if (!(flags & READ_INDEX_READ_ONLY))
> +		freshen_shared_index(base_path, 0);
>  	merge_base_index(istate);
> -	post_read_index_from(istate);
> +	if (flags & READ_INDEX_READ_ONLY)
> +		check_ce_order(istate);
> +	else
> +		post_read_index_from(istate);

Ditto.

