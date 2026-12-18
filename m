Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570843;
	b=pdJYh3N0+o7rkX5l/sUosP98XpPjOHdx3lgXo6W/uvkM2rObAjOkuFN+wKjX+6S2H36/
	 Ha/dz8yq7VCJFLGN8LmldkKUNhsu5TXch0HFPs9zaGuh6ogZ95eBuyEXRauatQvx/AJ2i
	 KDzAEGPoQ1xPZHpTCxFJ1fP+eZocwjYzXb5I5bj50/AGKhOtw5TSh6o4dc+bptaXUWJIe
	 4nbcTFvyE9PMI6XB4hcQtJaqdLqyl2rnIu2dUIipsl9NRDa7VChnkUn7cXp7H598N3oY+
	 92a/wWgvspNf0Hkeb4YkKy8GWZ2eW2qnGvCUUGFPCQKBQp6uQfvs90uOIyFUSHZEgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570843;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=51IDQoG7PZdtvJBU9QPE470K/HFUyex/eLNstd66o+I=;
	b=QbcgtmYmHzbl9+ShtuqsHAXy9FPZJfLFWWFQsik6nAycW05QyDCD2n+dc3baIAT/uGd4
	 OAI91HCs6j7W0iv0yH/IFBAir2p0iMx73hAxR3MeoBUBbbUKRTvlf0A5JZeD9+0DkBx6H
	 b0fPGraxfPaUwScYGlOCqJ6N+8ivqVtXM83ptnZZO0DasIimjl4fi9NNZMoY0os5nIhNA
	 FPxb86EguX/AFtJY+QnZuz+ujLXXIhLt+sF2ubQKCrieNfTPY8olR2+d7zwWwcG38qplQ
	 LUDhqMt2DFc/lXkjK0x/Gss9PvEmfCwhrNDD1DKosKg6iDTUBmLcIlZvELfbqJDqSsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=dUOuG9PX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="wccyM/PB";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B16C606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 05:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B16C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=dUOuG9PX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wccyM/PB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id CC735EC0198
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:14:01 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 00:14:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797570841; x=1797657241; bh=51IDQoG7PZ
	dtvJBU9QPE470K/HFUyex/eLNstd66o+I=; b=dUOuG9PXbsSuAEDRDJqM0Wow7A
	W5v6ZPtnDu8pllrWmy3yUBEOFcAde7J5W4S0ByjeTv6if3d5K88iUSwwdOEfOyaB
	vvwC0p1xqCLNU7Ju8MAUzoZQMufdwBi0g9fdgUITjICFV+CREiQejaYCudBiPWLd
	HHfd4Gs/hoF4uZbfWl/sef/HATVXpgbb7kuz3J03GFc/6RwF03WpJKcFppcwE6V2
	XZIndX7iCHRkD2TEMyeGy/qOi8vkw8LiAndTa8e2IfBYDgMwQvZ4BQzMbe5O95JG
	7A0H9C/iRcl3Q8Av5tf80veRDmkvAoYmIltq0PX1VNR+qwNedzEgGeQrWMCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797570841; x=1797657241; bh=51IDQoG7PZdtvJBU9QPE470K/HFUyex/eLN
	std66o+I=; b=wccyM/PBRcSGs5RMMEwQm/C5Bs+jKBCUjvFr3BVLSSX6Z585rdr
	kSxzqAYX2OQZcBoJQ5PYguoHDzhOtZVh4olkFxOFsHc71fMQL8zUb6kUVhAU7x/a
	z13w3FK+hpJKrI+51lfnCk7zYGO1MP7DG/rpATxOSucr8K9xljKT7ijLzW4MATuF
	VRLvlvYpOG4sBeJ2RBZ1x35uDt+JjltNGz4lvttinBRVSXPI682aIgDEiy1SVTF0
	PN2x0D6sV9b9UbO7zG7XZ+/o184cmK2PLdiSJHxEjTPDDvb65ll0j5FdOjhi11IB
	hnzgLl+diySgmZgwn/89gCADAcz7Tw2cWag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797570841; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hu2ead+xHX5O/JG5ae3yIbv/HjFP4p52DaHmzpIRLrtlGb3
	Tn3Rfg41fBbwwiZcTqFZ6V/+2LHGHQGpywoqrTM1eVA/dOkltuWEz4SKkikaP06f
	DdJakZmMIPlgYbdDZS/WSgcNwdUn/LPjcLN/U55eJ5jFJXbS5qOk5ce+7kcwQwu+
	WoAz718ZpT1rB0uywwGcoETQD+x86OgJOrMEy/s0XiJNPpSEECt1pZiEFMZU41eW
	oM73TLl18sG6djV+mjYIq3Wno/ygYowDAOQHJqxS8I9zl+Ty9oHYu28IiaeEFviF
	O5yBuG6nSRJkDlErWd4oQcvG44XLr7FNhaEp69A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zyeHBdhOPMByibVgLLxgRldHv3WYmmP9jD92h1Z1AVA=:+dfoRw/MTZRvejiSsuY7YNlIWY41k9kFEzaoFUWqFZg=;
X-ME-Sender: <xms:GcEka1QYfs_5BsYnKUIjsS0gB6QI9aGeFjeVO_rgxDWL8aoOKRpgyQ>
    <xme:GcEka3MuvzAzeSRgAPH6Ssw_PWbWMeaEFHR6GZ7CEfS6D3C2pdkrIGlxaPG7WB0ZT
    NmD8MOejv8Zgf9mwyqmLwWTI1jAniGgGyme6N7zhI9TJZKP_uO3nGI>
X-ME-Received: <xmr:GcEka7SIE_WQVXXbwpbGXNZEVs2YacF_0zJgw1C4L7DhihyBtRSb7OdHhCzbMKZsot-TrFCoh0x_Y2qhYyDVlRTXfFV3btJmFg>
X-ME-Proxy-Cause: dmFkZTENetIKGPvxKpuhskiiFeWeQxEEABCrbIM7N77Ei9nk3wyLRKbw8PYrbVdu0qn01c
    HokuXUiJeOX7TbAdG5qseGZl/PdDE2UetnpTge1kvnTA9bPkTsfdh4lvKykjNW3cALryQ+
    G0mzGc1sn9SERsVD0Xyb3cOWzG7rYv55tpTef4gXhZOscsXwuT2LAYTR002658xYel9NLY
    GJMKA6lYUeATrw4qCPbbSmlOtc+ZrNSiSC+0WJ/jsFenv8tCHRn24NoS+PYBHPtXgKmGHh
    bhlQknFqDbqSjw3HjVsHVp4RQz7kPfBLar9mfiIwbdhahMC2NagxJbmMNxco+inijYKoV1
    Ce7xGGA1EkuH1QizpAKxn9Q/V9XGzmIYj6Y20CbOJujgVPrkcnbOxXU/3SyNCaOexDF2qa
    SMfrEU9uUMTdyEnSxDno8EUv0K+WWK/05KG1nioc9aj1VgcmT0yWFgRuhomzkVOrcHp84F
    RwJHk1sx8JMolleeReWDUeH/HSIDdPH7NRsZxXYngyWqX2DLyuRA1pFaiK7/KPzPuJbrff
    lWWJqadmboyqDqLqbMz4QYwCcauM55aABkqHsOTPwBPbuSvbJ4On2fPOi6b4+17gz76SVI
    Vmf98/Mx9vmkbUUnehE6LYdZektCsQn0L+aosKg7QmWrBXmdXisp335JFP3Q
X-ME-Proxy: <xmx:GcEka9i7iGojO84BcO8DQGnR6EJ2guysC8kYJ9lCQwaxOWq6yNzZSg>
    <xmx:GcEka88pTD_7RFd7L1HiDoFKk6iSBbUheXEJDU31cjkH87bzdz2wgw>
    <xmx:GcEka8E92ntdQS8Lcm9fX4NKarCsC5M7sdJZk--334KtaOefUVgo2A>
    <xmx:GcEka3m1IRpOD7nSqv__rMCRELrYEUL6pJPjoKqvxtfsuu8kR18r-g>
    <xmx:GcEka9OxdvLXVpMU6WNukp76KHHSsjJxqk1OeVjAAFYNzZ9ECCclbwfq>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 00:14:00 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Eric Sunshine <sunshine@sunshineco.com>,  Caleb
 White <cdwhite3@pm.me>,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 0/5] worktree repair: avoid breaking unrelated .git
 file and gitdir
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com> (Yoichi
	NAKAYAMA via GitGitGadget's message of "Thu, 17 Dec 2026 15:34:24
	+0000")
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 14:13:59 +0900
Message-ID: <xmqq7bh7tbl4.fsf@gitster.g>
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

> git worktree repair does not sufficiently validate the cross-references
> between a linked working tree and its administrative data before repairing
> them. This can cause the repair to modify the wrong .git file or gitdir in
> certain situations.
>
> This patch series addresses these issues by validating the worktree ID and
> the inferred gitdir path before modifying the cross-references.
>
> I have rebased this series onto Git 2.98-rc2 and made a few refinements
> after another self-review. Could someone please take another look?
>
>
> Changes in v4
> =============
>
>  * Rebased onto Git 2.98-rc2.

Please do not say just "rebased".  State why you had to rebase (and, no,
"the upstream 'master' has advanced" is *not* a reason you have to
rebase).

> The first four commits are unchanged.

These early ones are probably OK by now.  My eyes have rotten from
seeing these patches so many times (this is v4 iteration), and I cannot
claim to have done a good job reviewing them, but I do not see anything
majorly suspicious in any of them.

I have a bit of ocmments on the last one.

Thanks.

> Yoichi NAKAYAMA (5):
>   worktree repair: align .git file handling with repair_gitfile()
>   worktree repair: centralize inferred backlink selection
>   worktree repair: use read_gitfile_raw() in infer_backlink()
>   worktree repair: reduce .git file reads
>   worktree repair: avoid breaking unrelated .git file and gitdir
>
>  t/t2406-worktree-repair.sh |  57 +++++++++++--
>  worktree.c                 | 160 ++++++++++++++++++++++---------------
>  2 files changed, 148 insertions(+), 69 deletions(-)
>
>
> base-commit: 2b8f67cf026274450a444a363100d33b45040298
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2225%2Fyoichi%2Fworktree-repair-keep-unrelated-gitfile-v4
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2225/yoichi/worktree-repair-keep-unrelated-gitfile-v4
> Pull-Request: https://github.com/gitgitgadget/git/pull/2225
>
> Range-diff vs v3:
>
>  1:  e336afa029 = 1:  c234a53ab0 worktree repair: align .git file handling with repair_gitfile()
>  2:  86021f31af = 2:  5c2bcc2cfb worktree repair: centralize inferred backlink selection
>  3:  7087e829bb = 3:  273103386c worktree repair: use read_gitfile_raw() in infer_backlink()
>  4:  e35285a4ea = 4:  08dd4a70de worktree repair: reduce .git file reads
>  5:  f1d5c7b5f7 ! 5:  39b747bd81 worktree repair: avoid breaking unrelated .git file and gitdir
>      @@ worktree.c: done:
>        }
>        
>        static void repair_noop(int iserr UNUSED,
>      +@@ worktree.c: static int is_main_worktree_path(struct repository *repo, const char *path)
>      + }
>      + 
>      + /*
>      +- * If both the main worktree and linked worktree have been moved, then the
>      +- * gitfile /path/to/worktree/.git won't point into the repository, thus we
>      +- * won't know which <repo>/worktrees/<id>/gitdir to repair. However, we may
>      +- * be able to infer the gitdir by manually reading /path/to/worktree/.git,
>      +- * extracting the <id>, and checking if <repo>/worktrees/<id> exists.
>      ++ * Try to infer the backlink by extracting the worktree ID from
>      ++ * the .git file and checking whether the corresponding worktree's
>      ++ * Git directory exists in this repository.
>      +  *
>      +  * Returns -1 on failure and strbuf.len on success.
>      +  */
>       @@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
>        			      const char *dotgit_contents,
>        			      struct strbuf *inferred)
>      @@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
>        }
>        
>       @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
>      + 		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
>      + 	}
>      + 
>      +-	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
>      ++	if (!inferred_backlink.len) {
>      + 		fn(1, dotgit.buf,
>      ++		   is_git_directory(backlink.buf) ?
>      ++		   _("unable to locate repository; .git file is not for a linked worktree") :
>      + 		   _("unable to locate repository; .git file does not reference a repository"),
>        		   cb_data);
>        		goto done;
>        	}
>      -+	if (!inferred_backlink.len) {
>      -+		fn(1, dotgit.buf,
>      -+		   _("unable to locate repository; .git file is not for a linked worktree"),
>      -+		   cb_data);
>      -+		goto done;
>      -+	}
>        
>        	/*
>      - 	 * If we got this far, either the worktree's .git file pointed at a
>      -@@ worktree.c: void repair_worktree_at_path(struct repository *repo,
>      - 	 * in the *original* repository, not in the "copy" repository).
>      - 	 * Therefore, we prioritize inferred_backlink over backlink.
>      +-	 * If we got this far, either the worktree's .git file pointed at a
>      +-	 * valid repository (i.e. is_git_directory() returned true) or
>      +-	 * the .git file did not point at a repository but we were able to
>      +-	 * infer a suitable new value for the .git file by locating a
>      +-	 * .git/worktrees/<id> in *this* repository corresponding to the <id>
>      +-	 * recorded in the worktree's .git file.
>      +-	 *
>      +-	 * Even if the worktree's .git file pointed at a valid repository,
>      +-	 * it doesn't always mean that the backlink is correct. For example,
>      +-	 * the user might have *copied* the main and linked worktrees to a
>      +-	 * new location as a unit rather than *moving* them (the copied
>      +-	 * worktree's .git file actually points at the .git/worktrees/<id>
>      +-	 * in the *original* repository, not in the "copy" repository).
>      +-	 * Therefore, we prioritize inferred_backlink over backlink.
>      ++	 * Even if the worktree's .git file points to a valid repository,
>      ++	 * the backlink may still be wrong. For example, when the main
>      ++	 * and linked worktrees are copied together, the copied worktree's
>      ++	 * .git file still points to the original repository. Therefore,
>      ++	 * prefer inferred_backlink over backlink.
>        	 */
>       -	if (inferred_backlink.len && fspathcmp(backlink.buf, inferred_backlink.buf))
>       +	if (fspathcmp(backlink.buf, inferred_backlink.buf))
