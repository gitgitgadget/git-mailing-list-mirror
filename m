Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829686;
	b=ze9bdGPbYVvYRKT6FrzSBp7URLgW24wY1x9q2Sh9gR//pPn22vYVSGHqBnICm6SdXmR+
	 0IwYcNBTGy3gFGy8UL8LV2nLYEHwOB5CJdEHVmDU+QVWBI8314R9uCUvT/yUYmK/bMGod
	 k8NbnENBY7cjGiwfXVOJHE6ksPG++nAQzpXXgwd9ZZjOTpTMQJxJBI1AtucHXFA6LZ1pk
	 98OxGyTj4KA6YEdBgcNdeioE2TFhiDv1+kklkEArcKAgyHz1B8iITR+c8d8vLHxK8AI7h
	 4n0IfYo2SVbPx7n08zR1OS8Rl17WmSs8eMV1Vg5a8Hr8UpENmgHgj133GmgB/ww40yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=83VNoEfoSrtIVLoOSJyvRz53QSYbH9TusqOePqP77is=;
	b=dKcPy2RPD5ubGyjqKHTiYUmrOyLNcHo938kZsV5yWZ4jqT0scjHuu81knhLanXYIdPBs
	 C/LfwO1IuzEiCsBJ47AvtD+xnjnnivJgHsVAPf1OdNya0jiH1AyhSGnHeAJmKNGCXJk4S
	 SCVaGxmhFrSvkJ+wR04FbyHvjaRZyl55U5rBzm7c+xzWfBm14em4t7kWs0uvqK5nS2gQM
	 CZd1hwH18RwPNYxGv9MqhNoMvtQgzWEZZkDgCE4yULjt9ackrnL3UTjbhgjPeXGG4qb0q
	 iB+3sgbTvRYIWpnnPWwg60u7EOOC+B63kiOUqbpW+BmpbRrEmh0qCNMnaGK2Oppd6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=i30lPBay;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S3j4i4YQ;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A76606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 05:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=i30lPBay;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S3j4i4YQ
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id BB3481D000EE
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 00:08:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 00:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797829685; x=1797916085; bh=83VNoEfoSr
	tIVLoOSJyvRz53QSYbH9TusqOePqP77is=; b=i30lPBay/ONsnOev1uWs8O8HYb
	EeZN0wz1GWBxl4zwzShUN2L/VqEt4zdFT23wKrsDnJM8pZScFkg6JVx2YuTQ+mGi
	MV1eF+tXjB+jx8TopT1esTDZ983LCExEYxdiXvktkRtW64fXFa76nJJyXSTYtAgP
	fgOx6zDfo2fZPjOA2AC9cZLkvtBPNTV9YIvgsULc3blZ7BJeZ8FeN1l7cjaiVCbt
	q1L8C79Z8Ndl7Nf0JxdXXgdktLcasowA0CCVKxZNcnoA4st9Qo6BifznW+v565Vs
	7g1fU3sXJtHDJBAXCHfUf/wM8xkpniLnodzh2Yvbv/fn5Vb+JXcFlw8ZhNog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797829685; x=1797916085; bh=83VNoEfoSrtIVLoOSJyvRz53QSYbH9TusqO
	ePqP77is=; b=S3j4i4YQMhn0844ltUAxfm3dyQT/Pk2E2LcXtZvbWw1lIyxjVPe
	EPkp+4xWqFU2oE8QKfEcsuCNagfDgwwS2yvOckqTYc6S6QboUi95/BzJKa3Utxbs
	6K2sazcpdgenbyTU9wh1Sx404pAyIiHyIlyc9uyTQf6Zzy8K01rKlq7Z0+r606DO
	w9uEmxNGH07XD4gg+YG39rDDPC8bJklvyUrKVDGVMK5dhWR/kVou/+nYk7hp+n85
	WDoLGZIbMpi9RVrZsQxUfJqD1kr7tju6b3FoZuw6yfPFlwV6DBGJG5yOHYNL8Xir
	tKHwEgCr1CMrxgkACMAC4eiax33+gEi+txA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797829685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hUXFcoW+cXOgl6cJkgtCo7+Evx4bcNpgdhLpJNVKhGWSa4+
	g6AH9ki8DcE7aZ4G29TbO0ZX61EI8D/C6s5GB7sBZoKJumE4FASJsvLzvEeLM9ci
	wDcwnyFpjcVfKzZ04gs2EdWWj/4JOzj0udDt8JyqwXIvTgsczTi5tI/jHKHheo8D
	auV1psbCdEA8t2MNzhCbBxI/kkNx4UaP+jmmLbaqofZcKRad7mMuB6wiprrGZzpT
	XO53a/KnmmpXUB4BdknVnf7qZoFSiofnXDNtW2WOGjj/qq8QZspmXJXg1g/VAR5G
	kMQKCiEwZx86O/WyX61Q8fOJSx2q/9euDP22Ciw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:h274YyYziSRmWMLaAixNXVg1E28ALVZ/o3w2hgJ3cXw=:/EBq6EPzZ+/sz/ttbs2l0wZADBOBb8sc/E8xgRBq3CY=;
X-ME-Sender: <xms:NbQoawnFEHOSMPQsP0udXy5oo8Uu1zC-ziyd9ujBDMmwCDa1mB1B8Q>
    <xme:NbQoayH_Q4CCSNJB9inR-VEAZ8giCJ1IXP1pazDce24byBHt0wPD7Tvy2YrZ2mNyT
    pFswjADrhnBB7Wn4Lv_ITK15e9m1w87Esupsv9K-LYMIrsB9GG5kgM>
X-ME-Received: <xmr:NbQoaw4j22-_5lZiQh0tkgKSL6Hf7kW5V7i0YNbkEKGg3IMZJCfJMgCc5xtVd-CDnThyzHim7JRy3U69OjNFUnG-TSc3XqRutA>
X-ME-Proxy-Cause: dmFkZTFCOYnO0TW7mwRVm/PcBf4UwiFTmz6FPGQxByvjs1O192Mng957zJ3ePNafgkJ4MT
    bWeYJMXlnqviJbONKwiH9bL3X2A+XBcd36/YdRcROXVP/3yNcdC+RFcu0XoXpv/LWtGjAd
    UpxhzzXS7wEMac836RSgIyFAv1rbjcyNU84q1qatPRf46C1IFkFVLchGkPJqYIottf8upW
    oCN/d/Aqaz7QhY7PdGP9RY6964mspo7R+WAwrEHVOISb8PBJ3gAHMGMp9UaV1YcHeZgUnQ
    QvkLgWGDiZ/C9eCF4DkZPXfszDRqJQ0cBaJmQ2nJiCJCdWgnEtYzKY/6O3j10ets7SBbbh
    rZ/cKxye4TKslA3yyEmSIfgnVzlRFFwNFuBs1ddPgCRxhoy4ElYX9HVyMnelqkvRm3oUaE
    wpEyOFUooAOQyles3/ZNP/XKk5xG4ab6hgViRWfvm9wBuciSNpyzLWbn+fPJOnn34x+FQY
    rkBILm45rLiOno/jcHp+Mf+qc9qxtFmo7wKFHujUZe7LBo8zUXE4voBz3C7RBZC2bOJVPD
    +N9AGJeJbsh7AAAa19HZ2mCctlo5xb7A8ETOvnxv8qjIYpRcQiHSeKvqlZmMH9N+COMxDV
    VW4g9MOuCM2ICZ9yDmsHMZcKI0C0FKM+vjwv14e2ei40u0WX+2Re7xD1aRsg
X-ME-Proxy: <xmx:NbQoaynvY4WapC_xFmYb4M3QWKgIYbwM7lGyw5hZC6zvKzw_bBKzcQ>
    <xmx:NbQoa9p-7OO81GLmCNxtvPUtQwvfNjz4r0ULs7Anc-zKXbG15a_5_w>
    <xmx:NbQoa5s-79ShIO8pxuqR6lmYEbr_gUbGK3bg19hU8XZdPYsBrSDO3Q>
    <xmx:NbQoa6FF2zDkEYDp3VR5QLO7316axUueGl5xkjbD99Qa9NEX7bfIfg>
    <xmx:NbQoa7h-wJuF7CU_qgzjUAAyK5Xb7X4aBRBbluiSJA03HZINhyhYLPX7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 00:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Toon Claes
 <toon@iotcl.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Nikita Bobko
 <nikita@nbobko.com>
Subject: Re: [PATCH v3] history: refuse to rewrite branches used by other
 worktrees
In-Reply-To: <20261219133346.87129-1-aniketgupta3001@gmail.com> (Aniket
	Gupta's message of "Sat, 19 Dec 2026 19:03:46 +0530")
References: <20261123103911.98860-1-aniketgupta3001@gmail.com>
	<20261127173252.7794-1-aniketgupta3001@gmail.com>
	<20261219133346.87129-1-aniketgupta3001@gmail.com>
Date: Mon, 21 Dec 2026 14:08:03 +0900
Message-ID: <xmqqld5jkyq4.fsf@gitster.g>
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

Aniket Gupta <aniketgupta3001@gmail.com> writes:

> By default "git history" rewrites every local branch that descends from
> the commit it changes. If another worktree has such a branch checked
> out, the branch moves but the index and working tree of that worktree
> stay behind, so it can show the rewrite as staged changes. If a worktree
> is in the middle of rebasing the branch, "git rebase --continue" later
> fails because the branch is not where the rebase expects it.
> ...
> branch_checked_out() reports that branch too, and it keeps only one
> worktree per branch. Add branch_used_elsewhere(), which skips only the
> checkout of the current worktree. It also handles a bare repository,
> which has no such worktree, and a branch that two worktrees have checked
> out.

The updated commit message clearly explains the motivation, how each
subcommand handles the current worktree, and why branch_used_elsewhere()
replaces the separate worktree loop from v2.

> diff --git a/branch.c b/branch.c
> index e8613d9640..efdb2a0e9c 100644
> --- a/branch.c
> +++ b/branch.c
> @@ -404,6 +404,7 @@ struct checked_out_branch {
>  
>  static struct checked_out_branch *checked_out_branches;
>  static size_t checked_out_branches_alloc, checked_out_branches_nr;
> +static char *current_worktree_path;

Unlike things in builtin/, "branch.c" is supposed to be a collection of
library-ish helper functions that are reusable.  You need to think
things through before piling more and more file scope static variables
here.  For example, what unit should "own" an enumeration "here is a
list of checked out branches"?  I _think_ it probably should belong to
"a repository".  The fact that a branch 'foo' in a repository is being
used in a worktree that is linked to that repository should not prevent
a different repository from checking out a branch whose name happens to
be 'foo'.

Having said that, I'll pretend as if I didn't say any of the above in
the rest of the review.  Making a preliminary clean-up to properly
encapsulate the data structures used may affect the implementation of
the below, though.

>  static void register_checked_out_branch(const char *prefix, const char *name,
>  					const char *path,
> @@ -442,6 +443,9 @@ static void prepare_checked_out_branches(void)
>  		if (wt->is_bare)
>  			continue;
>  
> +		if (wt->is_current)
> +			current_worktree_path = xstrdup(wt->path);
> +
>  		if (wt->head_ref) {
>  			register_checked_out_branch("", wt->head_ref, wt->path,
>  						    BRANCH_CHECKOUT_KIND_CHECKOUT);
> @@ -500,6 +504,23 @@ const char *branch_bisecting(const char *refname)
>  	return NULL;
>  }
>  
> +const char *branch_used_elsewhere(const char *refname)
> +{
> +	prepare_checked_out_branches();
> +	for (size_t i = 0; i < checked_out_branches_nr; i++) {
> +		struct checked_out_branch *b = &checked_out_branches[i];
> +
> +		if (strcmp(refname, b->refname))
> +			continue;
> +		if (b->kind == BRANCH_CHECKOUT_KIND_CHECKOUT &&
> +		    current_worktree_path &&
> +		    !strcmp(b->path, current_worktree_path))
> +			continue;
> +		return b->path;
> +	}
> +	return NULL;
> +}

Earlier in prepare_checked_out_branches(), bare worktrees are skipped
before current_worktree_path is recorded, and both '.path' and
current_worktree_path come from xstrdup(wt->path).  In a bare repository
current_worktree_path remains NULL, so any linked worktree using a
branch is still reported; in a non-bare worktree only that worktree's
own BRANCH_CHECKOUT_KIND_CHECKOUT entry is skipped, while active
rebases, bisects, and "rebase --update-refs" targets in any worktree (as
well as checkouts in other worktrees) are caught.

There is another in-flight topic that touches branch.c and branch.h and
adds branch_checked_out_worktree().  Since branch_used_elsewhere()
intentionally keeps those entries, the two helpers serve complementary
needs and touch non-overlapping lines.

> +		if (action == REF_ACTION_BRANCHES &&
> +		    !head_mode_would_refuse(repo, &used, head_target))
> +			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
> +					  _("Use --update-refs=head to rewrite only "
> +					    "the current branch and leave such branches "
> +					    "untouched."));

Suppressing the hint when head_mode_would_refuse() is true handles bare
repositories, shared checkouts of HEAD's branch, and active rebases
cleanly.

Imagine HEAD is on 'main' at commit A, and another branch 'other' at
commit B (not an ancestor of commit A) is checked out in a linked
worktree.  Running "git history drop B" from 'main' fails because
'other' is used elsewhere, and head_mode_would_refuse() returns false,
so the hint suggests --update-refs=head.  However, running with
--update-refs=head then fails in setup_revwalk() because B is not an
ancestor of HEAD.
