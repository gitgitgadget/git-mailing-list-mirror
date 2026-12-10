Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884685;
	b=MJeVKKyJlI8ZkkQfSLZyJk9PKKz7CFiX9CXFIiViix0rci00KAUYRn8Ak7AgNI/yKQGS
	 gv4TJvrjwzK+/+R6/bHdVkTiX5W0icUtXksN2p+yIvAVg5IJNzrSK5tEgtRlmLikl8Zv8
	 AGI9Z/OfHuKbuYWD8pcT9LtVzRbbELx/aUHwtSW5P0hN88czxtkZF6P4aJRBdK4EI77Vk
	 5jmX8IyX8sWZJNMdUNdReXugnFJLcB9Pgvu3ijsCPerTQF/QSkOD7OaphveD8FqCX8xUp
	 qtoPADR16wZfhHIkpdU6aEiS54cQpLpj4NVd11SVXqj8svQ8mcjxqUO+ODTvzxMpBBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8ua5c+SLlzDQg15Fygu/4Mud0u0g4D1WAgCobTND0wA=;
	b=12LAXZCTjLCY/VqVzW3Avz9j9NX6lR1GebbIrB2ONvkyR/ffdTOGef+QG7kt7c3l/9Sx
	 gg+RIDyCCnxupBvSoLLfcV+Eoxw9EAhnxxnXzybMHvUx61rvWxmrUN/gO/hxKIz/vvOUc
	 b9CFvcvAc85x6D4x3o3+Z3INEtKZtaXhPAy/GGC+oYpKQYlr9+tSyDsVLaFpKKMyirO50
	 e3IaG+MjRyM5RdZvmgRfKS2gO5Fh3Q0QONd2v13DeOmSxrIXKkaaQF0SxqGhw2uYvxqZP
	 ozvbsRl5IS3iXRKC3H24JktGMSgLeFimhYO36z2HJMb6VZi/n1W/h6eHTeTayqjmDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hig6myDo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UwUhYIPS;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57B1606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hig6myDo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UwUhYIPS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 023921D0023B
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:38:03 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 01:38:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796884683; x=1796971083; bh=8ua5c+SLlz
	DQg15Fygu/4Mud0u0g4D1WAgCobTND0wA=; b=hig6myDoaA0SXGGIninA2w5XVl
	iSp3aKWVYmCFvcckzetGMJmz3d9Dy15W/Dvg69zhzX0yuu8BpJigmr08U5c8AOTn
	UJwcw9Ar22uQf0uwHZLW6+WBDH7zyw1pMCZUBK9fDhH8KDJKV8YXva6TzDDKYZSO
	JU/3GdJoGeBcQBYv86X6yRr93OfyOLuI4/+JwjafO+l+ywaiql4CEr2DB0UBxSsS
	xXsVkZ/UtKpph/BO+SB4gpOndXzbJ5uD2A5aHU6vICd4kvx+KCNmahJcXlnuh7Jx
	EYFv0/dT/Mq6Shx3RIiCORrimg0I83wvHz0DmY6ZVlC/Whhju6QUseUzTKbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796884683; x=1796971083; bh=8ua5c+SLlzDQg15Fygu/4Mud0u0g4D1WAgC
	obTND0wA=; b=UwUhYIPSnAgYHj5TI4WIKXnnEmi5XxKO0dHT3waQhWFZvUJOeAs
	rmNhX321iNqP3FlBdnEXgFeSGxnPiAHFn5rxbPzqiiDHq5pwqrjNcZYvDyoO6kyp
	1EJjOpaTxwg7KLSpsBoPb8K+SnnG9v8N5ZVxeActxfLs5HOfUDQ471nhRErLFpEn
	JiqWy5iWGprkcdZzOtbKRrKoxMtfvQXcoLHz/YlRYUeVUE2BkXD3tjGksngLOPMx
	2VJAB1tFpVfyeSBH0hXNUMPwciTZ2lCxijShIIrvI/7R79+H6Hk6pweBxdbWMW50
	OMGXydqEAdGzX8NWcmBilnF2FIq0MKT+Ofw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796884683; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lc9khVpKB/sTJAfRDo5it51qIK3xo89IT/ZWkojo4x5lP3O
	gKlitAg+N3L3I+RcMTfLy8YLoArSwN09H07rdhxf4aTdAz8yCNJoBrNZaojFBpN9
	5GZ95PwS9B4bfp4VbG8Vsgbo0G59FncfQuGSwac9xGmVxcdNuLx+1cLvHtnXS/MB
	jaOmRiKAizlINdzIGE8VG7/YDMyl58Ottd/H8BMmflcPH1v4SOR1krN3TTuIye4t
	1e/IviIn4/yK5suwbyTkI4fMkyDJLHL4amvTGy9SC3ZMnm3dACc2WSZOoVzJZVLc
	0rMQuHpHEVruoDwhWe/cyewUoORb45ofyC6z4mA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4gWE2JefcROwE5QmmPMRqSF0OJlSaij2ZLXR3+EpsrU=:zd+bKgA8NgOqD8wpXQpHsAxUok9oq3KB5gzQcyzFSX4=;
X-ME-Sender: <xms:y0gaa_-GXmJaaFAhxq03o1zKt_5l4AM1iKO1TGor7CXpl63Qlh7itg>
    <xme:y0gaa-R0UJcOAAeweyhVAuaFHkcp0A4vpk6cKewtY8yL7uNyn6JT91qXRJIl5hIzq
    bSMorB_UOCfuBi648OpOJzFnpWY5Q6D0fUXzdJEqHUQ7bdZvsFZXNA>
X-ME-Received: <xmr:y0gaawpylLes1eeFLASuh7gmNQbhps-UxmDMubd01wFeMkg6vtk1zEhtO2FMbHR_Zg9WPVgUV8eV9eZi6xfIaD8hAxo8jJHakh7x>
X-ME-Proxy-Cause: dmFkZTFi/7dGiMx5KKqNzZuxX4r9Q2aX+SI3AEgLxvX0LD3+x9QHENk57B3pbKblPtPe7a
    fk7J2L/6euWD9gwl4yhOxAoqZoSHnDCOaUgZWHIi8ZvMtuYIaJ4msTP2+Z50z+EOHukB4A
    CQRXO5Mmkk4uj4paNjYP79iXpekqhpfHTJ7sYDAK5J2z+5Z1vV3tSYvcsrvDih5hj/HXPe
    CUNFohi8VVVu6Rl2eIkiwjKC8Rr9QG1rZQMPlhELQg/YDAXvIT68SOX5nf6roDnoLImOIU
    Ucy9T1owDEvbQVoY3SabygnYDDQuR8di3XVSeCt6BYNJhEUjIs+jeDRCHdmW54+jq2QZrg
    WlbzCaPYJEHegHdFDuFxKvQu2iEIw5JlqDamWCIHrUqLZGYgmGywS9VOoHmf7kiuc1B8wE
    rcfGsB9IfrTj2bKzsPvy/sLYtx2pRg6Ut/+sdzsPuV9AjKOCJUzPPxiyNBO83tKsltmDJm
    T5EQsdBHXKujW2ott7RvuNNV18a9q7C90Md8eaeSmLZ8iBhT97AoPEX05B6cgkvYc84Qzn
    rPWmYHBAMHFc7VpnfbiHlcjCj/C7YTsJpV4SGkpDoXJNqzsBJHFqPiWapH3mb1UsJExGh8
    tFaOlsm2pOZQ4wtJ/x3yxGj5UZ3d18zuQRnafRN55kGeOyhnXx4zQOuJtdhw
X-ME-Proxy: <xmx:y0gaa7k_bmPfqoUGXtFCrYAGLVVFokW3CstGmom0BFoavomoL_KsHA>
    <xmx:y0gaa5eHPRFOVf_wjskacfRZsN711U_MWUrrKELWXwX3jD3GW0Mdeg>
    <xmx:y0gaa3ob2qFPqdNpKaMYFHQQ_kpsymHd41E2ln83CAXyKoqt0x3bsA>
    <xmx:y0gaazNLDMhn9RF7DIAmx3uYXcnPJlu2-VQ4FNBtfVWvrgeL09D2yw>
    <xmx:y0gaa8H_VHRXEiEuz0OnIuBwkW0L36c3uTSkkIrqu25qQPr-mTFtbS45>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 01:38:02 -0500 (EST)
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
Date: Thu, 10 Dec 2026 15:38:01 +0900
Message-ID: <xmqqjylhmyie.fsf@gitster.g>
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

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> Someone who keeps one worktree per topic ends up with a directory for
> every topic that has landed, each with its own checkout and build
> output taking up disk space. "git branch --delete-merged" skips the
> branches checked out there, so cleaning up takes a pipeline through
> "git for-each-ref" and "git worktree remove" first.
>
> Add --remove-worktrees. With --delete-merged, --delete-integrated, -d
> or -D, it removes the linked worktree that has a branch checked out
> and then deletes the branch:
>
>     $ git branch --remove-worktrees --delete-merged origin
>     Removed worktree '/src/proj-topic'.
>     Deleted branch topic (was 1a2b3c4).
>
> A worktree is removed the way "git worktree remove" does it, so one
> with modified or untracked files, a locked one and one with submodules
> are kept along with their branch. Ignored files such as build output
> go with the worktree, which is why this needs an option. The main
> worktree, the one the command runs in and one in the middle of a
> rebase or bisect are always kept.
>
> With -d, the worktree is only removed once the branch is known to be
> fully merged, so a branch that "git branch -d" refuses keeps its
> worktree too.
>
> With --dry-run the worktrees are listed without asking whether
> "git worktree remove" would refuse them.
>
> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---

I agree that it is a useful feature to find and remove a worktree that
was created to only support a single branch, when such a branch has lost
the reason to be further upstreamed (e.g., by getting merged, or getting
rebased, or otherwise a moral equivalent appearing in the upstream).
It, however, somehow feels like the tail wagging the dog to add that
feature to "git branch".

Stepping back a bit, how would we create such a worktree whose sole
purpose is to grow a single branch?  Wouldn't the user have done

    $ git worktree add -b fix-blah ../fix-blah maint

or something like that?  Adding an operation that is the reverse of it
to a different command "git branch" and not "git worktree" feels like
quite screwed-up UI design.

Also, a worktree is a *lot* heavier thing than a branch at the physical
level, and "creating or removing a worktree" ought to be the primary
part of the "creating or removing a worktree dedicated to help grow one
branch" operation, and creation or removal of the associated branch
ought to be the secondary thing.  That argues for using "git worktree"
as the primary command that optionally can manipulate the associated
branch.

Having said that, if the way to create such a pair of branch and
worktree were

    $ git branch --with-dedicated-worktree ../fix-blah fix-blah maint

then I would be a lot more receptive to the idea of "git branch"
performing the reverse, but because it is not, I do not think it is such
a great idea.

To avoid any misunderstanding, I am not advocating to add "git branch
--with-dedicated-worktree" to deprecate "git worktree add -b", at least
not yet, even though the symmetry with what is being proposed here is
certainly appealing.

At the conceptual level, a worktree may be a mere implementation detail
of the primary thing the user wants, which is to work on a specific
branch.  The user can check it out in their primary working tree and
work on it, and check out another branch when taking a break from the
work on that branch[*].

    Side note.  To allow themselves to multitask, they may have a few
    worktrees to work on a far larger number of branches, i.e., their
    worktrees are not dedicated to any particular branches.  That is
    one valid workflow, and a "git worktree"-centric worldview.

But if disk space is abundant, the user may keep a worktree dedicated to
each branch and instead of "git switch" in the single working tree, "cd"
to a different worktree may be how the user switches their workspace.
And from that point of view, making the "branch" the central concept to
build the workflow around is also valid.

And in that worldview, the "git branch --with-dedicated-worktree" and
"git branch --delete[=(merged|integrated)] --with-worktree" combo does
make certain sense.

So, while I am not supportive of the feature being proposed in the
current form, I can see how it might make sense in an alternative world
where "git branch --with-dedicated-worktree" were the way you create a
new worktree (and "git worktree" would not be a primary end-user facing
command, rather primarily a command for maintenance).

Isn't there an alternative way to surface this useful feature (i.e., "I
am done with the branch, so retire the worktree that was created for the
sole purpose of supporting it") in a command that is more appropriate in
the current world order, i.e., "git worktree", or would it make it more
cumbersome to use?

The asymmetry and inconsistency in "To create such a branch+worktree
pair, use the worktree subcommand, but to remove, use the branch
subcommand." introduced by this patch really bothers me.

>  Documentation/git-branch.adoc |  23 +++++--
>  builtin/branch.c              |  91 ++++++++++++++++++++++----
>  t/t3200-branch.sh             | 120 ++++++++++++++++++++++++++++++++++
>  3 files changed, 218 insertions(+), 16 deletions(-)
>
> diff --git a/Documentation/git-branch.adoc b/Documentation/git-branch.adoc
> index 20945a35ee..4a22e5629d 100644
> --- a/Documentation/git-branch.adoc
> +++ b/Documentation/git-branch.adoc
> @@ -23,10 +23,10 @@ git branch (--set-upstream-to=<upstream>|-u <upstream>) [<branch-name>]
>  git branch --unset-upstream [<branch-name>]
>  git branch (-m|-M) [<old-branch>] <new-branch>
>  git branch (-c|-C) [<old-branch>] <new-branch>
> -git branch (-d|-D) [-r] [--dry-run] <branch-name>...
> +git branch (-d|-D) [-r] [--dry-run] [--remove-worktrees] <branch-name>...
>  git branch --edit-description [<branch-name>]
> -git branch [--dry-run] (--delete-merged <pattern>)... [<branch-pattern>...]
> -git branch [--dry-run] (--delete-integrated <pattern>)... [<branch-pattern>...]
> +git branch [--dry-run] [--remove-worktrees] (--delete-merged <pattern>)... [<branch-pattern>...]
> +git branch [--dry-run] [--remove-worktrees] (--delete-integrated <pattern>)... [<branch-pattern>...]
