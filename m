Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571966;
	b=z/1+JQOMfkZ+wIdPJB0NzztbH3GCONiijau/SZb+KGygBXmKgNXfT+cWqrMm+L7pb2UO
	 i7Vvf99H7cJUFo+GlbOFBuuI7VgQfzg+d829gp6c7LKLJ0EVdZaPIciMA0BUich9s1hbs
	 6HJUMFZhCXPIJM+TBe/4Gjc0U4t51DquvV+z52X6aESy0GjXpd8su0aB+CXcS4uqMpncL
	 c7u9pZ4Q5V7zgSks8IqZn991IrPANR+OSiOTZ8E3ynSkBYySgJJU0m7LfiGLE1LbI0pPl
	 X8pVrFUydr1cqxd07wqliwCijH9nshYjyh2NXvajSTmruUWkHDgBV5oE2Osxutlgodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571966;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fUqp4LrSdMraufQUeCW5LLsFqFLPMmmYcwmafikMRbY=;
	b=Brxr9ST48XZrho/eJDLYgTkIIKvoSH3RNvSN+qGORYIrUTwvj42/S4K86LYpAWmV8KVP
	 YF7H1d3GllwyA4jseOyuJ2DPIHVidp20O1zsxWx6cFr1xk9pmcamvGCtwcEPIynldyG9w
	 cu1t28kBZ2VoWQ86elN4nR2c/6Mfyg2/GeJJ4qRNDBsg5KLaZTh8d+/kYPvonf0WIAZff
	 oC2sbLRB8AiSi6CLBBUh5OWzmELLt86g+VdLOjVkdtfAIho2MACCg1BDOQE8C2vx0V2aD
	 qedOxC7WYpmsQNASGAwoSoS7woACzvLjyELXueQ1FZqVXRE0tHFz8FNEoYqAH7C9J6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ir+1py8o;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xg3EcnmS;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AA1606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 05:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ir+1py8o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xg3EcnmS
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 551E6EC0184
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:32:45 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 00:32:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797571965; x=1797658365; bh=fUqp4LrSdM
	raufQUeCW5LLsFqFLPMmmYcwmafikMRbY=; b=Ir+1py8oRdVQoP+MO6ikP8HYYY
	7JZ6ZYhGiuH12zwNsxB/xo8S9rbY9FlcEI/880TxftbbMYE/jpD7O3ZpjaYWKKpG
	of56CEJNY+MUZmJQ0lL3aiLiBJAX9y4OUAIG7o3vxlxklzHmFpOTy2Y8Ah661cn6
	pIaXuMCQu4Qc01P6FKpoLsyuj2fJUweM2op6LTe9Pr60n7Bwc3Iiub80wS1IrN1a
	6a7YYhZQZJ+bhrVXTpZNouhuyC1YtrGKWFhYShsDX73PlZtnExf1myARn4cjFkq/
	KiTN3jh7t3WvaELRQ0QZ/w2kUA1526xlEoMLUzU2gbBwz/dXPmdDvWBDRAMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797571965; x=1797658365; bh=fUqp4LrSdMraufQUeCW5LLsFqFLPMmmYcwm
	afikMRbY=; b=Xg3EcnmSsNc01wmMPVIOKO9ZM3AoIlY/SJJ4ZGf90p27QTQA99i
	/hxyg6Sh4Lhv4xLhxuu+MgTOA0hDdnmiUue5zzWXf//XEJLh4clLeGu39Uz8oBw0
	WgnNoYrW4/6lLuowqncy4taPt21edL9icHO5w4m8DRNb5A04OWilczryh9WZbeEv
	bC3AjIOzyRo5oGyK+erc7qVCaslFSqtMr+mEJyl21OpWQsQxrnafOJYHT+fRxptv
	OX20tvceHVNPBzKu1BLPK8vIYeQMRMp9v3lrKf0tAL7QAGfjIMtquSxzHXEm2qEh
	79Rxh7OwpPNj6LsN7qGjH34pCvV2wgcoQ9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797571965; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CSMY6qpZLscQ9SdRoVOSwUdedXlqw8BUB2maPuR28NUpo9H
	JV2ogUjp7vHRrH/4bEaU1lsdYuFmJDJUDeUbbIl5Axxr3i/T92tXBtzWyVV6Bgcw
	l2rCB1wnK4mm1pCn21qWadFNBMDefkDNgRSlP2tAqdlx5wO/B/W3n0CJb0OXH1bm
	XCi4jwV8sVv+n58BTzzihEYXDxzwl5U+sN3ZgYcghhK4e7CAlfD+wl7iUYl1OuSl
	OuNa8jHHCHBDs1OScIECgXSwYpgo1WkGf+SF3keBChoP2+1ueSFDF0KdgAV7xtYG
	W9nE8zua6Cll/4oOlhD/vwGAHnYMuL0XqNBO6wA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:PO8HTDdOt7fVM0n7Wy45nMCEe9KALqPMkUCe/RDdpw0=:TctUCANmqWX6ICPY4OVqfb3R5iOoNhHSePReu9ApPxI=;
X-ME-Sender: <xms:fcUkaxAqm635WUajBrjqiLpafNrbPZRVN3CmKOA4UHYRMxF6IxGm9Q>
    <xme:fcUkazOKDPGaG0XyFskGrQlu4KaOQ2BWqi1McfwzdXfSQ9-ffoU3SmOGmaVDZwniN
    rv_Zy85pKsToj_hE1dksHDBEWHoQ0tuPI_K4Xa5Hb8TjtA5TLAE4jc>
X-ME-Received: <xmr:fcUka2YESNB_mM984V0ReygqPq47dOTBJW1FHgwoEneI4Vok841wHJ79Pfh2PlHOybRymUUSnPZTGgfPThgJQTx97JhG7ZQmmw>
X-ME-Proxy-Cause: dmFkZTFHALP8ea/cd2BF0FjD/Pdm3G6LlK+E/89RT9wukK1L/2HBz+QIjxURfKliBwTRt/
    zEvU4D4QlDhluYc6/kwUKtqG8xPR3DGWUCrV0BupAIrfq2xMH3nWm/cMvUjlBO3kOGN998
    I0QE85eh8yCfq7CTwgE5p4IDUHetpr9pX4yyr1oxcb1qJ+FQ78naJE1l2z26HuPzEEwdW2
    VMxCUclSHX/Elfo2RBW9OnIHmctkkPC+UH5CX5MqeqgnYpmXJGGnGevrIIf5b+2QfodUQE
    MrdNXsJmpq4hJ0AvRkotKlHmBMNM6AcWC0Ema5K9vf+XREAHw2jzDQp+Lav6nLMxY1igel
    yEQ8sYdwSCPSy+w4orXC2OnmASM1qg1WRtsAxovlLAg9yPMryF6IOqf5a9N7PltECbvAE2
    JYowAGYKWjM222V208gLM5Wr2uqJOwNfWn+1F0zsVvnkg5nBML46uYiGp/4xLCD+p2jkwR
    G2fsC2B3WOC+vxmBRp+7TL2NK/7oq+35Jbe2yTY3Y+exUSQ1aLPvO8gu42Pq0bYsWGs4Vv
    LyXMG1IOoxrPntvzVrIk9hUho47MBmdlkUPloL8Avlh4BeBpfkuKDYjB+wB71PTAR3OxQI
    WFKEN5pjWSLHixmtZJFh/OzX30DQGyR1e0r4vH2rB71/Wlumsy2/oUU0+58A
X-ME-Proxy: <xmx:fcUkayvzkshIKoRKJhgmbbsVTKeZXBOAmFtTVn8b4nYr9UiZ1tgVQw>
    <xmx:fcUka4P6I0nw8aHIRPBVczIFMCn2ioUV3x4OnK3UJRWpmv07BdygdA>
    <xmx:fcUka556V5EF_C10i8OZEJ0n6qE-7aFkLAhrVFJeIK5iwFk7EvM9GQ>
    <xmx:fcUka-SfGZaJ13iefab0oeJYyKJ6fiPD0iM7HGl6lzcGygYyRKnB4Q>
    <xmx:fcUka1fJJRF6f6hXCVvX76Cw_LAuoAZET3ldwvGVLaQc5mPrCKHHim_P>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 00:32:44 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Eric Sunshine <sunshine@sunshineco.com>,  Caleb
 White <cdwhite3@pm.me>,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 5/5] worktree repair: avoid breaking unrelated .git
 file and gitdir
In-Reply-To: <39b747bd8163e43e56f3a45352d976ea195e8c6a.1797521669.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Thu, 17 Dec 2026
	15:34:29 +0000")
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
	<39b747bd8163e43e56f3a45352d976ea195e8c6a.1797521669.git.gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 14:32:43 +0900
Message-ID: <xmqqy09nrw5g.fsf@gitster.g>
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

"Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>
> Currently, `repair_gitfile()` does not verify whether the worktree ID
> recorded in the .git file matches the worktree being repaired, which
> can result in an unrelated .git file being corrupted. For instance,
> if two worktree directories are swapped without using 'git worktree
> move', running 'git worktree repair' in the main worktree accidentally
> swaps the links between their .git files and gitdirs.

We make observations of the current codebase (status quo) in the present
tense, so "Currently" is redundant.

The situation you describe above does seem to lead to breakage, and as
long as we still have clear indication that uniquely identifies what
happened (e.g., "worktrees A and B are swapped" and "there is no other
possibility like worktrees A and B were independently removed and
recreated".  Ensuring the latter is more important for automated work),
we may want to attempt automatically.  But we should draw a line at some
point, and I find "swapping directories A and B" a bit beyond that line.
"The user did 'mv A X; mv B A; mv X B'" sounds more like they are
shooting themselves in the foot.

> `repair_worktree_at_path()` proceeds even if it fails to infer the
> gitdir path. This can result in the corruption of an unrelated
> gitdir. For instance, if we copied a linked worktree to a new location
> X, running 'git worktree repair X' in a working tree which does not
> belong to the original repository can accidentally overwrite the
> gitdir in the original repository (the scope of impact should be
> limited to the repository where the command was executed).

I find this proposed log message a bit redundant yet still
uninformative.  For example, after spending 7 lines, it is still not
clear what makes us fail to infer where the gitdir is.  Was it the act
of copying, or was it because of some particular attribute of the
location where the ".git" gitlink points at?

This patch also changes how repair_gitfile() behaves when a worktree's
.git file points to an arbitrary path (such as "gitdir: /nowhere") or
another repository's main .git directory rather than
".../worktrees/<wt->id>", no?

Before the patch, it repaired both as ".git file broken" or ".git file
incorrect", whereas with the patch, it rejects them as "unrelated .git
file", and pointing at a nonexistent ".../worktrees/<wt->id>" reports
".git file incorrect" instead of ".git file broken".

That is why two existing tests in t/t2406-worktree-repair.sh had to be
rewritten, so explaining why non-worktree targets cannot safely be
distinguished from unrelated .git files would help future readers.

> Resolve these issues by validating the worktree ID and stopping the
> repair when the ID does not match or the gitdir path cannot be
> inferred.
>
> Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
> ---
>  t/t2406-worktree-repair.sh | 57 ++++++++++++++++++++---
>  worktree.c                 | 95 +++++++++++++++++++++++++-------------
>  2 files changed, 114 insertions(+), 38 deletions(-)

> +	/* find the last separator */
> +	while (dotgit_contents < id && !is_dir_sep(*(id - 1)))
> +		id--;
> +	if (id == dotgit_contents || id == id_end)
> +		return 1;
> +
> +	prefix_end = id - 1;
> +
> +	/* skip repeated separators */
> +	while (dotgit_contents < prefix_end && is_dir_sep(*(prefix_end - 1)))
> +		prefix_end--;
> +
> +	/* check for "/worktrees" */
> +	if (prefix_end - dotgit_contents < prefixlen + 1 ||
> +	    strncmp(prefix_end - prefixlen, prefix, prefixlen) ||
> +	    !is_dir_sep(*(prefix_end - prefixlen - 1)))
> +		return 1;
> +
> +	strbuf_add(worktree_id, id, id_end - id);
> +	return 0;
>  }

The backward scan handles trailing and repeated separators cleanly
without reading past the start of dotgit_contents.  However, it does not
reject "." or ".." as the extracted worktree ID.

Imagine a .git file contains "gitdir: /path/to/repo/.git/worktrees/..".
get_worktree_id() extracts ".." and returns 0.  Then infer_backlink()
formats ".git/worktrees/.." with repo_common_path_replace(), which
leaves ".."  intact, and calls is_git_directory(".git/worktrees/..").

Because ".git/worktrees/../HEAD", "objects", and "refs" resolve to the
main repository's .git directory, is_git_directory() returns 1.
repair_worktree_at_path() then resolves inferred_backlink to
"/path/to/repo/.git" and calls write_worktree_linking_files(), which
creates a stray gitdir file inside the main .git directory and rewrites
the worktree's .git file to point directly at .git before
repair_worktrees() runs.  Oops?

> @@ -882,30 +920,23 @@ void repair_worktree_at_path(struct repository *repo,
>  		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
>  	}
>  
> -	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
> +	if (!inferred_backlink.len) {
>  		fn(1, dotgit.buf,
> +		   is_git_directory(backlink.buf) ?
> +		   _("unable to locate repository; .git file is not for a linked worktree") :
>  		   _("unable to locate repository; .git file does not reference a repository"),
>  		   cb_data);
>  		goto done;
>  	}

When a linked worktree belonging to another repository is passed to
"git worktree repair", is_git_directory(backlink.buf) is true while
inferred_backlink.len is 0.  Reporting ".git file is not for a linked
worktree" in that situation is misleading, because the .git file IS for
a linked worktree, just one belonging to another repository (as
exercised by the new "repo not found; .git not for worktree" test).
