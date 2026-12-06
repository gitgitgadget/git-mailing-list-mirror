Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546837;
	b=dqcn38AenZJrlfbBT5MF5pZcIjHRD/+b1sJnvWzTN0J0hr9/XcQ3S/1H0TN4/3wL1ISC
	 tK7RizQ0W4kWkqAkF4Nx/mSgPfQLVvw7jonAUGuhHOue+/M5yutDa7npkbaWRyY7GoHTP
	 Zm1nsvWCWJjM6nCuxoD4M2KwID1AN5qvImaGx/CRxb/qLKYYud7JyLXjF2vXeIJLVxuiL
	 AwIeeWw8/+WRnKEeCDlqelGltVEAgM2O6omN0vYaSJSgMCBs8diPknTs65LA2Qzknwj4S
	 2JQK497ixugJcmczd0fwBWD+Dz3f/bJbzjBho2eFj8MnjKzDbM0NV1vGc7dIJDk9QHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546837;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=erTQvaYn+aKNbIGyfo2EN5eK9gkR/VvWomiR5+vDbyM=;
	b=gDG7pAFt5SezXExf4Wj9WfRftJzpOB5IYaQANEuMDUu58XmrIS00qUHYdrPl/H9LsUlv
	 tDYAqP8NYujkU7Upy18tE2xHnvZDQvggUi9BQQrOJo9X1TrvlMlQ/WEp8y7RN6/Sla55h
	 z1VO3qUbcXR4Jku3v2hgxf6Mp2bIXipw1ZN26ciGkxHbNbtz4pNKtcnzPn9Wg4238Oslu
	 Tu2680qc8udA6JtRGUkoyHP7P2PV0kB1JSzkfgh/73ELu1CXzq6GbCRs+5dLJVP2xLDxi
	 y7JsvkMgjVS6nJpKxEygr9L0NkIyyBudMxc90qyfikMIcSV3lRnQFjXLsbWUzCIVjrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=s2BBLhJt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uyDA27GY;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80961606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 08:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80961606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=s2BBLhJt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uyDA27GY
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9B29B14000F3
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 03:47:15 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 03:47:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796546835; x=1796633235; bh=erTQvaYn+a
	KNbIGyfo2EN5eK9gkR/VvWomiR5+vDbyM=; b=s2BBLhJt9Cq9O7Z9tiqCNsjnmW
	AnEHF/Vyz/+2T9mrJ7ePpfd+aghv9LfGDRTWAYgC3lttxIaRuVV1ZslJ1WL4FyGM
	1sUjZFaT6P9L8c4pZLNiOn9OXrFrO3PVVCU4Uk+aHJULVt5QwYTSB3lHvRF93+qQ
	BtXlv4tHnUYCUhJbj/o1edHHeKhLQi2iuj9HjAk9dOjPyQ94xr/0hYw4IgBCmoEv
	ug3quNWI6s1np65t09Q17r0b8+giOVW22VH2rRAEDi59R4eLn/aoRPtWdmVqaCVF
	gUYpM+EpWShHuYwg7RW2UCZ6bH3hcyTXuvFirhk55W/N22plh/aOGB48TxSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796546835; x=1796633235; bh=erTQvaYn+aKNbIGyfo2EN5eK9gkR/VvWomi
	R5+vDbyM=; b=uyDA27GYYS/RbNTleqa33AjFJN5dwF51EBarRX6Q1UsqNdSbnnc
	eJLvHjegkctaKMrxMerRxhh4F7A0QaBMuSTH4imtlpqliK92DBC1nCHgMxth1oa9
	HSGuCzYAcuRiSjXh5hW7HLb4fy5kC3LHvWW7zjzbWNuBYRAOTMMaE5KxTNWBj3LM
	VRtaN0NshSvjisBzvmNNBPun/a7dOdT6grblksgPryhL0G+LIkkn+rJYwtC1pWlI
	JSm4ZZDoRi1C7847SWhaqf0pTQEZ4DHl/NnqZnBgaPJIlbyikLygQKnnkYManaS1
	4o2MCcO3Lv4KhAHA/8jWKmqcqM5emqpMdTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796546835; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HrYFz1xKvOkUHoBdR/vNFNRruGHVBv7YdTZ4+pTFSs5K3Rv
	CfYxYVw+mScKzOwplewKhdiRB1WliH9pTylknR0wCfVsLc7mdvkEGprgFsOTHFWH
	DiCRMohcF+g12P8geWe2a8XaHCWMksnIAWIP3ppIYQ4h3lswbzvAWeM62Ew3U3nm
	tOkIoo2GjDmM43PGhSQ13VStdZ+78TSA1TxCilnW1ggxsv51rAg/SzDVg0eF1ACo
	SZhjTme2LuQNwLxLneTyHY/hTJETG8O5nlLulf6TmPIrCsGAGnfprC8XN35Vg1Pr
	o4c+hr5UUqrw30cIBiSjRFZUQFMnRUqdaTroyeg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:gGrcklTYlZrzQ83t7nmVUvPYpAy4xesqU1hjxAsrduA=:imVgBWRBgccc4q/SbFs7IjxISCr2WKbyHf0sY9A+nXs=;
X-ME-Sender: <xms:EyEVa8Q6enxp9KnLQbp1k3Y0iWWdPNAguDTCTuDIv0Q4JD1r-4p9Og>
    <xme:EyEVawzetVgpnJ_WMO55Hpbw0mrS-wDw6HQezaZkUiQkPe0EBbDyrUzrVtAnEaTm_
    hPdbH9CjBYcJsW1fAZOBUgmmA_9zE5WPnmBDnroahibHhCSLjEBbQ>
X-ME-Received: <xmr:EyEVa-1g6LNFGLwegAcMOVQEfOmKtcSAogTQ2aH7qr-PwAD59BwVfgq2o55wjR3VTWa_1OgJvXeSJ0F0K3t8DkCKqxPOpnCOrg>
X-ME-Proxy-Cause: dmFkZTExm7Zr7ohBgoHAyRsfVBT7Mkgc1aDWSnryNIGFPJ2daCLQ2mN/QS8OID2K5P4dkg
    k+0j8uaM3J+HXdKAW8ok51SaFHzcZg+tfu78fHIcnpWsUFhAtAQdDIS8i6YYtk3qZKKH0P
    3BcAbkxX8nGovH1Ng/4qhql34D9we7RALDlUG3hXazcAUQccRPtMAx/z86+aT8SJL09FE6
    SnySLqbagxfheQWesreWjgbs0NTpk4/iwLsrUK0qo5Jr00NEKtNPjOZc7SMLlMfXMxOM+H
    RqHWFrlucgil1NeUjLZfLOR4IB5k6XJDlonznA/GAlbarLKwYydG//YZNw0mfzLdp7UFVo
    kIUiSv3Jm6Xfzox/sulb55wl2bgYuhERpa5me7QEOdN9aiIep6fFQytPxWEPOeZEWx9tt4
    q8xGwH9gH5v/DwMBx7mthUaeMMBlWdbkRBGUZ3ezH/iYBE04NTUzPs5qzhJva1PuQb9ftG
    rIMocGCwEDlDj2jZLrnnJrbrvUShZhmKejhCla7CkhA4FjkgEtgzQt4V+WLVwkb0koigth
    Wup9JKCgZTkOF2AmcA6NNPnGnJDHc0pktc73GUbe88T++Tq7reiUxY+FAQL0+TM6G32FPv
    GH1h4aoU+QbcDBj3jp2CC06qUals0DRROJ4bIaAHPuVOzguPmmt6HGGPbs1g
X-ME-Proxy: <xmx:EyEVa-5Aoho1SwmwvjA19Sk-zQHm5CQv2ThOdCiOvmTu2NhbmK4dPQ>
    <xmx:EyEVaxWvFAoJ8fA2L5T9Lote3Ero2zPphN74Gu9bInKHeqYEn2j0Vw>
    <xmx:EyEVa9C3DczpWHVc80xCf16ChIfqEX_t6i86hpsyuCfuWoUBz5y44g>
    <xmx:EyEVaw43p5A44bSch0Kan009YJNgc23Vjkq6ECWKza-6jBIXYQWdqQ>
    <xmx:EyEVa0PPGynFkiGLwGdbbanU_I7F6VEIcFvQArbQSLw_Ai6vTP8VPcIg>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 03:47:15 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: Re: [PATCH] cache-tree: do not start an ODB transaction for
 repair-only updates
In-Reply-To: <pull.2348.git.1796395037799.gitgitgadget@gmail.com> (Johannes
	Schindelin via GitGitGadget's message of "Fri, 04 Dec 2026 14:37:17
	+0000")
References: <pull.2348.git.1796395037799.gitgitgadget@gmail.com>
Date: Sun, 06 Dec 2026 17:47:13 +0900
Message-ID: <xmqqo6ayssmm.fsf@gitster.g>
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

"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>
>
> Since e928a32355dc (object-file: create ODB transaction temporary
> directory eagerly), every ODB transaction in the "files" backend
> immediately creates `<objects>/tmp_objdir-transaction-XXXXXX/pack`.
>
> The `cache_tree_update()` function begins such a transaction whenever
> none is in flight, even with `WRITE_TREE_REPAIR`. A repair never writes
> objects, though: it only hashes tree buffers and checks whether those
> objects already exist. Because `unpack_trees()` and `git checkout` both
> request repair-only updates, a checkout can now create and then remove a
> temporary object directory for nothing.
>
> On Windows without `core.longPaths=true` (which only exists only in Git
> for Windows so far, anyway), that is not just wasteful. The `mkdir()`
> refuses paths of 248 characters or more on that platform.

Doubled "only" makes it sound truly exclusive ;-)

> diff --git a/cache-tree.c b/cache-tree.c
> index 671d4165bf..3c86144cd1 100644
> --- a/cache-tree.c
> +++ b/cache-tree.c
> @@ -525,7 +525,8 @@ static int update_one(struct repository *repo,
>  
>  int cache_tree_update(struct index_state *istate, int flags)
>  {
> -	int inflight = !!istate->repo->objects->transaction;
> +	int start_transaction = !istate->repo->objects->transaction &&
> +		!(flags & WRITE_TREE_REPAIR);
>  	struct odb_transaction *transaction;
>  	int skip, i;

Previously cache_tree_update() checked only whether a transaction was
already in flight in istate->repo->objects->transaction, so a repair
update from unpack_trees() or builtin/checkout.c still started a fresh
ODB transaction.  Since e928a32355dc (object-file: create ODB
transaction temporary directory eagerly, 2026-11-18), starting that
transaction immediately creates tmp_objdir-transaction-XXXXXX/pack via
tmp_objdir_create().

Checking !(flags & WRITE_TREE_REPAIR) here skips the transaction for
repair-only calls while keeping the existing inflight guard intact.

If a caller already has an active transaction in
istate->repo->objects->transaction, start_transaction stays 0, so we
neither attempt a nested transaction nor commit the caller's
transaction.  In update_one(), the write path at the end looks like

    if (repair) {
            struct object_id oid;
            hash_object_file(repo->hash_algo, buffer.buf, buffer.len,
                             OBJ_TREE, &oid);
            if (odb_has_object(repo->objects, &oid,
                               ODB_HAS_OBJECT_RECHECK_PACKED))
                    oidcpy(&it->oid, &oid);
            else
                    to_invalidate = 1;
    } else if (dryrun) {
            hash_object_file(repo->hash_algo, buffer.buf, buffer.len,
                             OBJ_TREE, &it->oid);
    } else if (odb_write_object_ext(...)) {

With repair set, update_one() only hashes tree buffers and checks
whether those objects already exist, never calling
odb_write_object_ext().  So skipping the transaction is safe.

One small observation from that same branch in update_one().  The
dryrun case (WRITE_TREE_DRY_RUN, used by test-tool dump-cache-tree)
likewise only hashes the tree buffer and never writes to the ODB.
Excluding !(flags & (WRITE_TREE_REPAIR | WRITE_TREE_DRY_RUN)) would
cover both non-writing modes, though that is optional and not worth a
reroll on its own, I think.

> @@ -542,11 +543,11 @@ int cache_tree_update(struct index_state *istate, int flags)
>  
>  	trace_performance_enter();
>  	trace2_region_enter("cache_tree", "update", istate->repo);
> -	if (!inflight)
> +	if (start_transaction)
>  		odb_transaction_begin_or_die(istate->repo->objects, &transaction, 0);
>  	i = update_one(istate->repo, istate->cache_tree, istate->cache, istate->cache_nr,
>  		       "", 0, &skip, flags);
> -	if (!inflight)
> +	if (start_transaction)
>  		odb_transaction_commit_and_finalize_or_die(transaction);
>  	trace2_region_leave("cache_tree", "update", istate->repo);
>  	trace_performance_leave("cache_tree_update");

Because start_transaction is a local variable that update_one() cannot
modify, odb_transaction_begin_or_die() and
odb_transaction_commit_and_finalize_or_die() stay strictly paired.

As a minor optional suggestion for testing in upstream Git, even
though t7429-submodule-long-path.sh is specific to Git for Windows,
t/t0004-unwritable.sh could verify under POSIXPERM,SANITY that a
repair-only update (such as "test-tool cache-tree --empty update" or
"git checkout" with a scrapped cache-tree) succeeds when .git/objects is
read-only.

Overall the fix is clean and well-scoped for the v2.98.0.

Let's fast-track it and get it in -rc1.

Thanks.

