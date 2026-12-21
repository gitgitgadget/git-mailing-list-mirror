Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890887;
	b=l20MgG4y/UrTSTNF20CbZ76XIvoHL2myHSwZY8pWGBXUCDHm6s+HoNmzeOBqTslJDbGg
	 /0iTA0sb2RWTA25n9t3ioZQewiKf0njNjdTIRs0Z2pbg7EvBR9XNDSUKVrYI0dlgL+7u4
	 voyTDw4Sxim9tILUzsXdmyplSZOKPFYM5ygGAO27hcC4Yf/1IMSZMbz1sAbzKa7TnZDnf
	 H4GnYPPWAboMeVIkvCSw3NC+OK64mPqkas95c/GKhgTlMTXjbRH9Y4OXB/JX/b5vrtePI
	 fESphZ0M1v1SXyr+5iOVUocMqrdVIHB8ADFCo2GkSzk3N2rLuI9BkzblqzIp92+MabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dNZk2bXfoJV3QjukJDb2cxUSeHeo9SZex9I7pnkrh68=;
	b=bDYdQJSHAsWyW/FQSALDDLOKpkfCb0abYgiSg8DjJIa3w6vOJKayzul1y9kt7aJmbWxs
	 NWntPpcVEvbJx7Ugco//vkDoYnrIZVrax2vEQXh+r+tNEJ0SpCSm2H36/57OqYenYPaWI
	 MpKZIts+KbpnEp/vURebnppVH4E4JeidYV2gHiU3KVEWyp/6p0ycRvKbh1sDhqogEhtvp
	 Hm46xW3d7O5yvOgxJjNIe/NbVES71yPazMkCnHHSffFVpiXoo3gCvXXJ/F92I/q/XPKQA
	 Xb8aB1H/9qnu2ANBmu4dfCBR81cGLiOQUw/6vDmgqt76lcHQDnC4rzrn79i2U1+QTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SLhVKiVX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Bo3Oavgq;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42348606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42348606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SLhVKiVX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Bo3Oavgq
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 601D77A0147
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:08:06 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 17:08:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797890886; x=1797977286; bh=dNZk2bXfoJ
	V3QjukJDb2cxUSeHeo9SZex9I7pnkrh68=; b=SLhVKiVXqLxBR33aaEL+H7CAnp
	mrv7mjRzhHNSSejsFwQDEV6/gCVx2rbDMbN5OvdNfR9vhS6f2M1wOw96ZjMvQlzR
	HvLBIxE1YG4NjHA6iSRZw509pNEq+OKZ/8khoZul3cyMVEZjUx4MnV5NJyaObN4e
	ez8Wi1npmAhxX5DSrsVVVhQauRWwHAh6tyghCiKSf6VVMmPTBjfGomx/dX0FZ3uN
	kUhoW1V/cLjvsxnk3428ntUWvhzP5XF4YQtth6SOG8g+rz7Xc0/WTvn4YXQ0Q3ph
	k3vu1Nqg7YkovgP95Rt8uhVNSNZS/iOBPwZ4rVMYD3jRxYKAuvda8+qJzJvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797890886; x=1797977286; bh=dNZk2bXfoJV3QjukJDb2cxUSeHeo9SZex9I
	7pnkrh68=; b=Bo3OavgqjlBeD6BjsatQRtlq01nu4wG04VHXc9h4Pz97Uwk93ih
	dnAgPMojlqVD+m/N8f6J18100C2A9penF0coCYRv9AOjRAt929A8EuglsLRZVwVh
	1N8kcG+kjBf/ZhEHRvJl3VgbBOgdM3U1vaWGDesQv1j6TLmJed/wnE2erTuT5WAc
	rBCAfuHaPApVU/hfhcBFm2xBBtC52bSkSipjaOJEg/RJke0Nu3oChepPDNRTnY38
	fJeqetzbVHs9lZQfDsJk207ELRA6EJ2HkBGNIB9pi5ND+UBYGIFMp8wAcmPdGYz6
	il45dRmLKJMvLmboHEiEOrSRzfCPUEDDyiQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797890886; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cAc/qit+oI2sfRmRRa7lYbDy6VrlYbKAkBGHn0IhC+qGJ6C
	B9a06GhkpAd0nXX0g2tsAPrGUEKNPj5WIU795HJl/CeP5XPYfCP5fm68Bq17Fvz/
	cvdQKODKnIrYtaJYmgnQd6oeP1HI5L79/gbg6BP4lMm4B38t3/o67R7eZCt1OlgL
	pQnc7qlh3YiSINZsgd1iR1ADfK8i0+sZ4E4HQzGqcmVnjVOu4TouYvec8DM/InBr
	ao2LF5pnzzERnIM+/4W3+8nw7DcTfDHJN2+vOGwMWQKmQxzZboSY4By+lBiB0IQ4
	QfagnNOWtJBnVDpIk3VYxnbmUvNja8ZcZ1nsXpA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:U5FcwiHTR5lTk4m8th6MHlaJQRRD04v6WEvevoMpxC8=:Kvx7MrXqE71puPoTLq47zLU2726gh78l4YZ+Vx/0QQg=;
X-ME-Sender: <xms:RaMpa5MZXrUNCIs9GFTXeMLDju45Kz0BR6jpxHfYy1qkCJ-5c0N-pA>
    <xme:RaMpa-jVQgR2BOU1h6JOsAZ8gEhkT8TkApqoCRw4lytvhsSma6QRzQivdNY6M3QO6
    uJYYPExh9k7iTkEh1rh7QwG-ORXTOJQXktJ8u8O2OPHDXIB184QIsFE>
X-ME-Received: <xmr:RaMpa75YocXbvq_SY3uAK9fS1wA2inCkIHkCm55cae5UmmtjvFXuQF_3nLxAB2Kb-UrWKR6zuZyWV4dKqtKjPe-jzwP-QJZ1_g>
X-ME-Proxy-Cause: dmFkZTFk2B1MX+0a0HDEWjHPfcPJ68+3KOuqXewZmtfuI4IotHFvyd9X78MW92zbUs1FUQ
    1UWzpIbnOObL4rAHJtQEwtvduMo+rMYXlbBfimM4ahE1/5lwqQ7PrcwX6ryjWf4D3RHXiN
    kEFppilkqw3J69VYWs98mVgNr/5/mUsCTSdJuFVjmO9MB7SsNU/TsBkUi7p0pUd/GGYPFs
    C2YbFU+31WVlkPaavKVojSj0KTVUMfkPlUSBGdvZyhkHpB6AAs53SCZEqndIB+yQEVIbTC
    4t7BHBj/qVryLU62VFhml6p3tV1Q6bJVj22ihvYQnfBCFudx2cC9E0Ret8Gc/dyX/mxORk
    8kPXKe+h2lIIlhkJzUSguHeZFNcyrQTGjMfabaJnVki2Chr48vFJl3izPI4T5/AI+y4ozz
    lJ/oaptenPT4zaxQOT7XUa8erejtnlCZ4+9SF/0mtxRZrDgn7PP4NiRbkZCbPh/O92epUo
    1HQrjA0TtmhWFmadIRvKqIAAt/svJf0CKG96WzU/dpMr+t9EMjiOq9T4IxHkCSVBNnfOUU
    y3TJ7LpiKnaxT1d6Hu7DjIR499joxaNTpXF2I4MODUY+B9Hx+ykTmAEBvliwMAfKq97GgF
    svmhf2mvZB+7Vaby4gY55TtRQt/wKXICyZOVAHmqqbsamBGl76/OZHNJyqZA
X-ME-Proxy: <xmx:RaMpa10yIrxpKHSr9Ibh06p5kcwphilRm6HKHSGH_8PMsgHnc9vLMw>
    <xmx:RaMpa2svC2mYIGo91Dv5uLDmLeXcbVaHeb-3TtRKwmo152oHv_yptQ>
    <xmx:RaMpa74Io1gZo36ifRba7agC2KYrcauaZ8qWm5tdhfapX0RtsVMWFg>
    <xmx:RaMpaydpdNPFfBv4I4UXx1EpLoXR_ZdW3pw2p9SKCnIoDuJxneJdHA>
    <xmx:RqMpa1V7J0-GfwVQlNIerzG7PmD45kqlrh81TIrGl0jX1s7bS5nYO6BT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 17:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Jasper
 Mayone <me@jaspermayone.com>,  Tuomas Ahola <taahol@utu.fi>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the
 worktrees of merged branches
In-Reply-To: <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Wed, 09 Dec 2026
	17:29:03 +0000")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
	<58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 07:08:03 +0900
Message-ID: <xmqqfqvq8eyk.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> A worktree is removed the way "git worktree remove" does it, so one
> with modified or untracked files, a locked one and one with submodules
> are kept along with their branch. Ignored files such as build output
> go with the worktree, which is why this needs an option. The main
> worktree, the one the command runs in and one in the middle of a
> rebase or bisect are always kept.

Keeping worktrees that "git worktree remove" refuses (dirty, locked, or
with submodules), as well as the main, current, and rebasing/bisecting
worktrees, is a sensible design.  Two small things caught my eye in the
implementation below.


> +static struct worktree *removable_worktree(struct worktree **worktrees,
> +					   const char *refname)
> +{
> +	for (; *worktrees; worktrees++) {
> +		struct worktree *wt = *worktrees;
> +
> +		if (!is_main_worktree(wt) && !wt->is_current &&
> +		    wt->head_ref && !strcmp(wt->head_ref, refname))
> +			return wt;
> +	}
> +	return NULL;
> +}

Relying solely on 'wt->head_ref' catches normal rebases and bisects
because HEAD is detached there ('wt->head_ref' is NULL).  However, when
a linked worktree runs "git bisect start --no-checkout", HEAD stays
attached to the original branch ('wt->head_ref' still equals 'refname')
while BISECT_START records that branch.

In that state, kept_by_worktree() sees removable_worktree() return
non-NULL, so it does not skip the branch and passes it to
delete_branches().  There, branch_bisecting() catches it and emits
"error: cannot delete branch '...' used by worktree at '...' for bisect"
with a non-zero exit status, rather than printing "Skipping" and exiting
0 as for other rebasing or bisecting worktrees.  Checking
!branch_bisecting(refname) (or is_worktree_being_bisected() and
is_worktree_being_rebased()) in removable_worktree() would handle that
consistently.


> +static int remove_worktree(const struct worktree *wt, unsigned int flags)
> +{
> +	struct child_process cp = CHILD_PROCESS_INIT;
> +	bool dry_run = flags & DELETE_BRANCH_DRY_RUN;
> +
> +	if (!dry_run) {
> +		cp.git_cmd = 1;
> +		strvec_pushl(&cp.args, "worktree", "remove", wt->path, NULL);

If wt->path begins with "-", "git worktree remove -foobar" would not
work.  Add "--" as necessary, perhaps.

>  static int delete_branches(int argc, const char **argv, int kinds,
>  			   unsigned int flags, struct strmap *landed_commits)
>  {
> @@ -259,6 +292,7 @@ static int delete_branches(int argc, const char **argv, int kinds,
>  	enum interpret_branch_kind allowed_interpret;
>  	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
>  	struct string_list_item *item;
> +	struct worktree **worktrees = NULL;
>  	int branch_name_pos;
>  	const char *fmt_remotes = "refs/remotes/%s";
>  	static const char *const msg_templates[2][3] = {
> @@ -298,9 +332,13 @@ static int delete_branches(int argc, const char **argv, int kinds,
>  	    !(flags & DELETE_BRANCH_NO_HEAD_FALLBACK))
>  		head_rev = lookup_commit_reference(the_repository, &head_oid);
>  
> +	if (flags & DELETE_BRANCH_REMOVE_WORKTREES)
> +		worktrees = get_worktrees(the_repository);
> +
>  	for (i = 0; i < argc; i++, strbuf_reset(&bname)) {
>  		char *target = NULL;
>  		int ref_flags = 0;
> +		struct worktree *wt = NULL;
>  
>  		copy_branchname(the_repository, &bname,
>  				argv[i], allowed_interpret);
> @@ -317,11 +355,15 @@ static int delete_branches(int argc, const char **argv, int kinds,
>  				continue;
>  			}
>  			if ((path = branch_checked_out(name))) {
> -				error(_("cannot delete branch '%s' "
> -					"used by worktree at '%s'"),
> -				      bname.buf, path);
> -				ret = 1;
> -				continue;
> +				if (worktrees)
> +					wt = removable_worktree(worktrees, name);
> +				if (!wt) {
> +					error(_("cannot delete branch '%s' "
> +						"used by worktree at '%s'"),
> +					      bname.buf, path);
> +					ret = 1;
> +					continue;
> +				}
>  			}
>  		}
>  
> @@ -367,6 +409,11 @@ static int delete_branches(int argc, const char **argv, int kinds,
>  			goto next;
>  		}
>  
> +		if (wt && remove_worktree(wt, flags)) {
> +			ret = 1;
> +			goto next;
> +		}
> +
>  		item = string_list_append(&refs_to_delete, name);

Running check_branch_commit() before remove_worktree() and
remove_worktree() before refs_delete_refs() keeps worktrees intact when
-d rejects an unmerged branch, and avoids leaving a dirty or locked
worktree pointing at a deleted branch.

If a user runs "git branch -d --remove-worktrees foo foo" with the same
branch twice, 'worktrees' and branch_checked_out() stay cached across
iterations, so the second iteration tries to remove the already-removed
worktree and errors out.  I do not know if we care, or if it falls into
the "if it hurts, don't do it" category.

