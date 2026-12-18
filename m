Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552897;
	b=LXNe7gUSYMdXBDEUssngS71BVMNRuga4e7mFegp6OGA0QnEIIOyoz0LTk78zQ2u3wOxh
	 mfKjXqk2Bib/14TMHaOjDcf4HZWNEtTKcdohDaj4mx4VzN16UeNxSIKzyS2oYo5nAC6Vv
	 zM4Od5AWkO8Rsu0CxVsJa/gG4X8laPlk6q2IPufRlYQxVw59eGLcbOm/n+yLEyt0qbf1l
	 oq/0ZuYormyo6bqMc/Y3MQhAnS+ASIU4PWzHV3Iqe445oDLyYkyBnKY2QwmqwQCNWk/l3
	 GaGSlpAcVp+ezmaz5Pq2Bef1jRA3ZTL7auXnDPcfrRX/1VPu/V8WiKe91BhPnNdAkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WwF48ES060Z7nbUBvZcEalfKrf9DWmfb3ZgI6jwf98M=;
	b=WVyew0THHOLAwfObGrmhv6SFhO0MB6mdJm4tDkXuMqMuGGufFfB5akIGUhWMatZ2nJIt
	 7ZHs9GogsYkyqWhZp0+AjI6flq1s+boOy2iEwJhbKmHIk8MoKcsWKv/r5NxzCjnOtBWAS
	 aRKZknYT5Ldw3yPtBXzBxNur2RDzf/X4wM+jnljWlaXtsQyPOqU2rmNIxhmorH4mjFAkD
	 Oez+eSJxIfAT+cKIo+BvQIxhz/EqFZpcCtmm+5Y5bxeURxZ3GMrGgUEeJTrdlR9gQzfC0
	 Qxz+Brk6rpdOk6xTbHjCAAInh8ay31vJ2cIKZfiUB85+iJRj7lDh236TFt0ATbnL47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G4AfWSOx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pxvhQe0V;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A7F606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G4AfWSOx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pxvhQe0V
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id ABC951400159
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 19:14:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Thu, 17 Dec 2026 19:14:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797552896;
	 x=1797639296; bh=WwF48ES060Z7nbUBvZcEalfKrf9DWmfb3ZgI6jwf98M=; b=
	G4AfWSOx1pLIf7A+vbOt2vcYqZ4fx3HqOnyTUPkZWktiGciWvOpqsAD0HuvlECZj
	AMnfb15lnU7GGVgmx+n5ApxOcidHwzrvzYbo8NkRLr7Jg9/tMs+KCAz7oAkbBRlT
	FBu/FZM53QNiVQ4iZV03IcO3W3ayMA1+RWZlPINpvLWEo0P4Fde1Cz7pZsTeomYB
	66wtLiKDx2u1YD29DSg6OQaKAB6ygxDguoXaq698pK+Zmmaulc8brQG7gHIeU+QQ
	t+Q+pPeuzIEBCutPrLQjervVjl3uF5XwG/dRrbRSO7rCL8/vGe/YazGrNkJgWTpH
	9OTj0+ErZEJzK+jh4IoZgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797552896; x=
	1797639296; bh=WwF48ES060Z7nbUBvZcEalfKrf9DWmfb3ZgI6jwf98M=; b=p
	xvhQe0Vb1BYV2uFlx/A99jkqa0tRCLxU5XDXTNJF9w0GKkuUf7g0W8LJMSp81MZG
	G7GmxUMEVKVi/1P6cMbEDRhlPRm7UFI2TGuRH1BKNhsKp2UYXTiNNZD6SlYThV9c
	o5Ym1/xwf5wGLwwdkut4o21yPlqAGAcpWIESGKnVXFdWhNkPyedN7Gy0nZ3VckTj
	nzk9GRnTabWOIND8BGra0AHtRNrNcPuJpKbWT0ePzIyS4/nbn898q76yiulP8ZG4
	Oa1fQrVgT/PfMbZddMFQ66w9L2PeVkRFGvaXQAaPM1KgcjoqP/RbtYiz++KQhAlf
	+exB37/bNPC285Clj3NIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797552896; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fb0XGcf22pl/9B2ePxbI9sJhgFLiPuXhM007N1j2N+kRVGi
	l3zUIALlOyyYjbPP/K+qiSRmPbfKaveMIoCAtjaCO9onVCf+SlFje3yBdtEPioAF
	93fNqN3J6wozbOkB5lim4Cx6NwODILVO7+Xvo748KZKnVvLDGVMKPDhnV03N+Bkc
	ubMZCHlAlUBKRVUIn2l17kmawnwCm0BBSgzdbQefmRl3unSlal+hXLkcFOxWi5Gt
	/xfTIytagniFCvLPTyh4o9e4vGeu6KuQiEHF7Vehu9EXzlwiEc8JOpRvKa2NjLLL
	k9GhEwT8pGJseOJrh1RhkT1RDD6BufXdseFdB5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:qfjp6TS7573QAFGcBNR5sY8xWyJmYjxUwV6kbku+K5k=:qXJvXMhMSo0bYx8T0kwWakTwJkeJLTnMgh5uMsn0yPY=;
X-ME-Sender: <xms:AHska44y1X-PWBbad4-iCfDYKwnIQTdBP_gc5fwkD5Cs-UsGD9pB-g>
    <xme:AHskawwBR9PWmYXYGDnLoGb-8oluyVhhrdE8uHWkXrB3NtSR28fq-L1gCzc7Ryy8o
    3PYnBUJPQdiss9JN7UT2ranDLFoBE371JQ64jM7Vr_Vo0Fv2Sn3wvrU>
X-ME-Received: <xmr:AHska_zMTsJeV0YXWcV2QPpjsl0erN6SYWqHec8PxaaB7CQpqXtrCvft4RoKlvK11pwAoNnjAsAPEWb4P9wEi6bJLM10NSdTrw>
X-ME-Proxy-Cause: dmFkZTEdFEBIZKWAj/1WYXmwOmepqhfESRNxjWuE00TNnhAez930K/Gzd/AFQfxjS/zn9b
    e4yXFF9JyNIA1GY7mN04NT4/VoOxzM/gcDFcDBOs6C69YoC9ou6XqXhDT8UmSvgctdVRFd
    +6oTZz8KojCHsNFVuIYSEyCRndJFxgqnUURIMvbgsCYrRbpY8zU0h95bpE+KS5UePtFONf
    kcqSARp4BztBsH8+eiY1SkCwV+lOoRRUXv0zIk4d+tFBma7MkNUSAXIx5SX697DmoVrsDf
    YJFaUr1ibyQa30ATFdiqvIzZUSRrKKCoIr524/Lpf9nL0UIIo818Cc97bpkseDIUBnPnAT
    rsOIB0LapxjFTFpahNi8a+K4Gl+8uf2LKmrHn+QzUuJiZBNGi88J8XDjp8sYjE3F9WlPIe
    5A4S05+qWvETyjXeLINsgNz4xFug9Uo0abLNs6Cxlr9nMbHjoYBpsJwYbA0bZOtXhnTgFa
    uskr1BMDC9KlAD2HsVsHeiBHzPVkL5IthcixGRBEtUjBkGRmdeCrXIulNerglfl/BkIiK0
    sF2Qpi4St9I93dVKOCFHjQhkyI7cjtNPzLdiXKbeW4IvbQ9OSajQfwSFswqBkqRj5tQ3Q6
    o6tiTmjOo6GslP1z9fBxA03JRmVjd9K/JZ4zMFTFQtK/8Nc/uxqquTI6Vm0Q
X-ME-Proxy: <xmx:AHska4zZqI3bmGPJvgiYwxIf45qKXxFfugiT0h48GwshkcEiuDi82A>
    <xmx:AHska5Ylfi4ov7jkuspN8RksCsYrAIMrNcE1-29Ni1cPDtmzp-ADEQ>
    <xmx:AHska5Uev9-riAWZ5T7tUrAnNTI_aA6VVhulps4PXS1pYFAOdmKhxw>
    <xmx:AHska3grb7cCJzc_qq7MvvnwSmfxPx71b8LAfoJEh2CtPhzfyzCKwg>
    <xmx:AHskayLTh1qwH8PLr1wqr3bv9kGXquspMiyayaZou79n9o4_Ctxx0QkR>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 19:14:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Miklos Vajna <vmiklos@collabora.com>
Cc: szeder.dev@gmail.com,  ps@pks.im,  git@vger.kernel.org
Subject: Re: [PATCH] log: fix -m --follow=merges losing the history of later
 parents
In-Reply-To: <axqDHI6KRQs7Qqm_@collabora.com> (Miklos Vajna's message of "Thu,
	10 Dec 2026 11:46:52 +0100")
References: <axqDHI6KRQs7Qqm_@collabora.com>
Date: Fri, 18 Dec 2026 09:14:54 +0900
Message-ID: <xmqq7bh7qwap.fsf@gitster.g>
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

Miklos Vajna <vmiklos@collabora.com> writes:

> With 'git log -m --follow=merges', a merge is diffed against each of its
> parents, with rename following. Take the diamond case of t4219: the two
> sides of a fork rename path0 to path1 and to path2, and the merge
> renames the file to path. Here 'git log -m --follow=merges path'
> doesn't show "A: add path0", "C: modify path0 on lower" and "Y: rename
> path0 to path2".
>
> The problem is that the parent loop in log_tree_diff() doesn't restore
> the followed path between parents. When the diff against the first
> parent finds a rename, the followed path is updated, and this has two
> effects. First, the second parent is diffed with the already renamed
> path, not with the path of the merge. Second, the path that
> propagate_follow_pathspec_to_parent() records for each parent also
> starts from that updated path, so history is lost on the side of the
> second parent. Without -m, merges are not diffed, so the followed path
> is not updated there.

This explains both the missing second-parent diff of the merge commit
itself and the lost history on the second parent's side.  Without -m,
opt->separate_merges is zero, so log_tree_diff() returns early before
entering the parent loop and never mutates opt->diffopt.pathspec.  If
the user wants to compare a merge with all its parents individually by
giving "-m", the diff against the later parents needs to be made with
the diff pathspec before the diff against earlier parents modifies it.

> Fix the problem by saving the path of the merge before the parent loop,
> and restoring it before diffing each parent and after the loop.

For a single-parent commit, log_tree_commit() records the path left in
opt->diffopt.pathspec for that parent via remember_follow_pathspec().
With plain --follow, no per-parent slab entry is propagated, so
restoring the merge's path after the loop would discard the rename found
against the first parent.

A natural and naïve reaction to the above is how we would still follow
renames, if the effect each parent made to the diff pathspec during the
loop completely gone by restoring.  I think the mechanism why it works
correctly is that propagate_follow_pathspec_to_parent() keeps track of
the set of paths necessary to do so separately from the diff pathspec
used in the parent loop.  Am I reading this correctly?

> diff --git a/log-tree.c b/log-tree.c
> index 6fca377ed1..2c80c06074 100644
> --- a/log-tree.c
> +++ b/log-tree.c
> @@ -1191,6 +1191,7 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
>  	struct object_id *oid;
>  	int is_merge;
>  	int all_need_diff = opt->diff || opt->diffopt.flags.exit_with_status;
> +	char *path = NULL;
>  
>  	if (!all_need_diff && !opt->merges_need_diff)
>  		return 0;

Mental note.  We set 'path' to NULL here and defer xstrdup_or_null()
until after all early returns for !all_need_diff, line-level traversal,
root commits, remerge/combined diffs, and non-separate merges.  The
variable 'path' gets in the picture only after that, when we are doing
follow-renames and follow-merges both at the same time.

> @@ -1242,10 +1243,19 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
>  			return 0;
>  	}
>  
> +	if (is_merge && opt->diffopt.flags.follow_renames &&
> +	    opt->diffopt.flags.follow_merges)
> +		path = xstrdup_or_null(
> +			pathspec_single_path(&opt->diffopt.pathspec));
> +
>  	showed_log = 0;
>  	for (;;) {
>  		struct commit *parent = parents->item;
>  
> +		/* Diff each parent with the path of the merge */
> +		if (path)
> +			set_pathspec_to_single_path(&opt->diffopt.pathspec,
> +						    path);
>  		parse_commit_or_die(parent);
>  		diff_tree_oid(get_commit_tree_oid(parent),
>  			      oid, "", &opt->diffopt);

When follow_renames is set, diff_setup_done() enforces a single pathspec
with at most FROMTOP or LITERAL magic, so pathspec_single_path() returns
the followed path and xstrdup_or_null() safely handles the NULL fallback
if opt->diffopt.pathspec were ever empty.

On the first iteration of the loop, opt->diffopt.pathspec already equals
path, and on merges where no rename is detected, it still equals path
afterwards.

Checking whether pathspec_single_path(&opt->diffopt.pathspec) differs
from path before calling set_pathspec_to_single_path() would avoid
clearing and re-parsing the pathspec unnecessarily.  I think it is
already done in log_tree_commit() when recalling from the slab?

As an aside outside the scope of -m, in the earlier merge handling of
log_tree_diff(), we have do_remerge_diff() call

    if (opt->remerge_diff) {
            ...
            return do_remerge_diff(opt, parents, oid);
    }

which passes &opt->diffopt directly to diff_tree_oid() and returns
before the loop.  If --remerge-diff is combined with --follow=merges and
try_to_follow_renames() triggers against the remerged tree,
opt->diffopt.pathspec would still be mutated before log_tree_commit()
calls propagate_follow_pathspec_to_parent(), no?
