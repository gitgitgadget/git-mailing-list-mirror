Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905066;
	b=UADtK8OdIURTublO5U7UAAJ2xJv4YG/y/9wXv0n3nBtYrFgO2KtsZ0VLW89Ed2c5u5uc
	 QHVtt+l76NnAUufF1zLG+OMbvzZSlsmgUlsNDTL+7HFD5oypGAadII979t+VXpeup8hk5
	 GSfPibXk7t6xcAWyjvD6WKSrh5Cufq5s08u7nJEmh5eQLyhLN3mJDFIXqCB+JKDUX2Q2t
	 MqmKTDlbm3+7sVDA5i+vB06DobYEUnMKlcL9V18cA2gvir7BMxXqrIumnzjnVYOiEpipy
	 LzEb/robgFjWtQ4daDqCfitaZp0Hq6wo5A9NxxtYI0wi0yRkFHYgf1hchQ2PxT1/CIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZSMlwYy8iOvsAJ18d0867yxA1t22Zb8XIDVFJ2Mco+o=;
	b=DVMUUMZJTrmgKDU/Fr2YBKYPqRi77uEHNMD5gpukpJtoncfqwvQ2dplWerttftwGPvMs
	 whyhlcCrXAZCWsR/P1qZnJW/s+31lX90odQUIQgM2daksR8srai+nyCZ+pfOzuPaOqNfx
	 5mUhCAhCjTxS+LIzMUHlAsiyojonbzZ4GG3bLJ7atl+A887J7OBrmm5/yKFzkJGr9HBOn
	 oJGOf11SH7EjN6uBkvFavfCyatmPm6fHdMOsqven6yYZqz71oov20t5P+4N7h+oAiO+Qe
	 G3Wi9NwUDedA9bsAHC4Ge3JfS/+lP1saDLqqp+lZjb+pDdCqiI64FlpB+sxdjsvOczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Aa4GUKvi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OHXoXNwt;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99E8606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Aa4GUKvi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OHXoXNwt
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 1F94AEC0407
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 07:17:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905065; x=1796991465; bh=ZSMlwYy8iO
	vsAJ18d0867yxA1t22Zb8XIDVFJ2Mco+o=; b=Aa4GUKvi/f94HIRgfAYBhQnAYS
	FqN/lf33TR139gww5b1abgcOOXxo09D2kXdVIwJST4Sp6tMLL2/RyGlbdGlIzplJ
	aFti0nx6acFPfk/5fm51kkHmZKAUmvbmIvhsWCR3nwsbO3Rh5I0Mj3GJLs+rGwQ8
	99GRV7LQsJ1eIuvGcdeMVcQeRPenUCD+5fRAL9790UkAAoJjEnDOH618fCB4eIOQ
	FZpDPagsGb4RHjd6rooThyqdXHJTnvjqPcUigGoD4dMdZRtgu4uTYAlWrP8gjFF8
	FCXpRDtJNOX0BEZUoTx1aoDJMvHE/Sxu7meh3qKn/OAzlw01z1LYt2BbE6hA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905065; x=1796991465; bh=ZSMlwYy8iOvsAJ18d0867yxA1t22Zb8XIDV
	FJ2Mco+o=; b=OHXoXNwt0TYKjIp7IGres53KWvj4MadKvRa27ma+iW8VNPw11V3
	qxQaRWJaSgs+3nvYX4Yj7YmBmFrVw0GeZJQ7kmZfpor/sadRhn1qAal653v1EHb0
	2g47CSKbYtjvnb+NDoKJ8m27RqQv6rDixHKsQ3Od9/wg8rK/PtJQJu/lKUeOKNoF
	ZTW/Ealn7Utv7xc7Jo+qHOdZZUUGolRvNX2F61QWeRsFwemNW9jVJQ7RimMmOvib
	ODmo5ZbW/WemYc7jCRddBij6pM2FF8HnTaqKy8oQiiM2ppwzPLf0R8+C2HZK3T9u
	pAzMB3cek89BalKICf/qTZaNLSbMWVIJAbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905065; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NK8cZolyFgZsUtu5h9sDyzY8NKpk5rp0u/1o2ln+j1fMwfI
	MjtmdaXVDqvUB+AL5pifp+LB1u8gVXyZVqoyyipKgKaIEuZcVeThipu6AhIo2iep
	s4MFXKmq0kd0PgTRoiQKPMbBMcQiKAspRBAsuVYT3hrIwXMygI7b9t8fPfsiBYQB
	zS5joejNson+gQa6LxTp482BDxVmdgIytoDau1ql2frGNKrY8vtnZK3gpJMi8ZJ3
	89u17ASnHh0Z90BgVMxCypHA5agWP+hJ5WlWsXmxdLkJTYbwESJAPd8i00XVAq1n
	GVxkb55Yoaq/kzQ1CtCnpVEy76eUY7sGnhSDq/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FGuWp/NVDzTfyo5yc6Ggf1svqlFHOAn12REDb577cE8=:h6TLud2A3pFNMvvw6aNoPYdzod066BJWjKjgjSh0WYU=;
X-ME-Sender: <xms:aZgaa0y_DPLMOmuSQEIzT6GL5oTw6rf-kAV3Tj9xrH-g0B2z8eti2A>
    <xme:aZgaa-Ra753AgVR9juctstrrLucO-azDIw2t5NADUBUe4o9aJhOtC_A9ODw3D-jWP
    GpIzeeDmWzRJioYfcpUS1sGQ94UmF6Av_BeR6fJKRNRP4MO2B69>
X-ME-Received: <xmr:aZgaaz-BCwGqE1zkF9eyMjecgOjw1lfCqBsvD_Tk-jksk98ELYuZ5vobcGimc8mu_CL7YA>
X-ME-Proxy-Cause: dmFkZTEwnXDSNKAf0RaN7yvjb0GZX5IYLzZOevVxWEh7G4LZw9VKIFT64Xvnuorvo5zGvv
    erCeFo9GTfN20MT/9qvhUUe+nGEzZq9FjQbnYPpuNXUyO/cOMkIsJDl8zystXqWMXIiS2W
    Nn4TOgipBkVJPSIOQhq6Ky1by9Vtgj9lnJJQn4hon2YJwbIwKf4zc8JpYdlwGLmHy+eeMe
    JAhGe4APZA5DLJULrbHT0dOutipbUVdtIXv9T7+kH3h+8kinv/QHJUDg11O+ciq5tN+rxS
    JEM4eVc5xiRlzkAx55E5pBuILVqaHGHSj1aQvCbqQnlhBWeJ2/jxLj5RPDawNm4+4TMEEv
    +Fm8N4vyBGhlQNNnhM/0YMgf02uZ1yank6ybj9ZPehoWTmi9BSGrvyKqqBiOAaWqDq+ML3
    0YKCDJKRDVKR02VRdsnpffI4UpYrYxGRKAJpymVYmmMbzha66E0ijwguydpsT5ZAz5K0A3
    jkApIc/Kyy57ZEaY8p3RXQtjakqJVFB00bcLkpBXo32hBXBCevt9Gu7TO4m5Oojag9BPQg
    u/oN/j2D0zTBhNAZ47m8M/wNRY3du/QYc1/w0mL9kN8TZgdUl9bn+OjZwHfc+A7SWHeIhZ
    mQ04RR76iYR4Bk8BQiUQPKd/EOaIWgOD15AtphQn6+Zu1kJ3GLky3aD7u3Qg
X-ME-Proxy: <xmx:aZgaa9rq8rdthuu2C9aQL99xhGCtavbKmlygGMAo-dxC8yxZbYEbAQ>
    <xmx:aZgaa4lYLAhq_vW3B1-6RxC5GIU-S7It_KOFNR6AkLzYUaWYzRacxA>
    <xmx:aZgaa8KzUFz3jOJcOUb28LdNu06XhA4xvMveo6RBp1ilV-pDKuRNfA>
    <xmx:aZgaa1yISZ7EFwhCjb1_RTSrKvuHK_KvEndVoZA4O47DpNYWcZUfdw>
    <xmx:aZgaawjPESCTZdpGPWWFTtXE6EuGzNnkhYitEx3dj-Itril_p0sonLTY>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:17:44 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id bd3350e2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:17:39 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:17:34 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/7] odb/transaction: split freeing out of
 `odb_transaction_finalize()`
Message-ID: <axqYXlgFbLxV3ZK5@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <2d3d3ce7293d75e9dbc989eb1cbcef56ce8b70d2.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <2d3d3ce7293d75e9dbc989eb1cbcef56ce8b70d2.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:47PM -0600, Justin Tobler wrote:
> Since ecdda043e0e2 (odb/transaction: add transaction finalize interface,
> 2026-08-20), an ODB transaction is ended by committing it via
> `odb_transaction_commit()` and then finalizing it via
> `odb_transaction_finalize()`. Finalizing performs deferred post-commit
> cleanup, such as removing the ".keep" lockfiles of the "files" backend,
> and also frees the transaction.
> 
> In a subsequent commit, `odb_transaction_abort()` is introduced to end a
> pending transaction without making its objects visible. An aborted
> transaction also needs to be freed, but finalizing a transaction that
> was never committed would be confusing.
> 
> Introduce `odb_transaction_free()`, which dispatches to a new backend
> specific callback, and stop freeing the transaction when finalizing it.
> Finalizing is now only expected after a successful commit. Callers are
> updated accordingly.

The lifecycle of a transaction is becoming somewhat complex by now. It
might make sense to maybe add a comment to "odb/transaction.h" near the
top (e.g. on the `struct odb_transaction`) that documents it.

I assume that the free function is not expected to have any side
effects besides releasing the underlying memory?

> diff --git a/cache-tree.c b/cache-tree.c
> index 3c86144cd16c..94bf8568353e 100644
> --- a/cache-tree.c
> +++ b/cache-tree.c
> @@ -547,8 +547,10 @@ int cache_tree_update(struct index_state *istate, int flags)
>  		odb_transaction_begin_or_die(istate->repo->objects, &transaction, 0);
>  	i = update_one(istate->repo, istate->cache_tree, istate->cache, istate->cache_nr,
>  		       "", 0, &skip, flags);
> -	if (start_transaction)
> +	if (start_transaction) {
>  		odb_transaction_commit_and_finalize_or_die(transaction);
> +		odb_transaction_free(transaction);
> +	}
>  	trace2_region_leave("cache_tree", "update", istate->repo);
>  	trace_performance_leave("cache_tree_update");
>  	if (i < 0)

I would have expected more of the functions to clean up the transaction
at a `goto out`, but I guess that's simply never necessary.

> diff --git a/object-file.c b/object-file.c
> index 0d691a94d15b..efa6f8b902a6 100644
> --- a/object-file.c
> +++ b/object-file.c
> @@ -1533,13 +1535,18 @@ static int odb_transaction_files_finalize(struct odb_transaction *base)
>  {
>  	struct odb_transaction_files *transaction =
>  		container_of(base, struct odb_transaction_files, base);
> -	int ret;
>  
> -	ret = delete_pack_lockfiles(transaction);
> +	return delete_pack_lockfiles(transaction);
> +}
> +
> +static void odb_transaction_files_free(struct odb_transaction *base)
> +{
> +	struct odb_transaction_files *transaction =
> +		container_of(base, struct odb_transaction_files, base);
> +
>  	free(transaction->pack_lockfiles);
>  	strvec_clear(&transaction->pack_names);
> -
> -	return ret;
> +	free(transaction);
>  }
>  
>  static int odb_transaction_files_env(struct odb_transaction *base,

Okay, as expected this function does not have any side effect, good.

Patrick
