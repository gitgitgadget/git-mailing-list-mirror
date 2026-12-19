Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643091;
	b=YeE6mKBUK600fVqOUnd0b8NFWMAnqDb4RIsyTmFBe9Fq8nASoQKHj0QcIwHTL6RWbJh+
	 K3mmfbaiFGjP8E1ADAmI9mwzNdY6EPmNjSPMYVDY6d2TiFo5VESe3RWebs+7KF5nU0YTz
	 a0ijaWPCJkZuasvi4mGETT9ZM0R1Dx2Lnz0bPf43bNNDD8Due7n295tnvaAfTr/CWhBj4
	 wrSUN/7X3LPYkVVCLUxcKIYJGsMzD5UNUaID/c89cXlSGQOO5anfblzOfGBY7MQyN4h7F
	 +mjNOFSFU4KR75Lzta/KFWP5scDQh7r4btLisrxugtxjtZ7aE58z9UsNnWoKN9S5Hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643091;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=OqVBAleQ15lF/IMqEAwtMXkURyg4Ooec/NBYQoWbFYo=;
	b=K3bBCOOMk+KhN9PAvuDyGpTjL8ryF1uIjCrTOPFveIKHEaQk4AFkpVVW8Tj94LkD7TU3
	 Wpu6osEusGIwGKkC5SAEnqUhxNzbFG8f5YFB992R69KLHLnQsY/4qtGUugz8OQRvDA4qR
	 uMvuaEi+sbRNMgDhzmComjUH1FfDPMOZQhJgih/EMMQAk50yd8yWckd73PK59ekQ9lXom
	 +kkncvmQ+3wi66fbrivHPNhy2xvQDLypFAuEmP4JOWmVXSr2K5XK5b44BMtyRiZg8d/Z3
	 DUM2cvBnxcAN7c9OC6IQrr3QGpwq0zM3tnHvDR+o0ZT6wlxmKNOnhkEvkKoi8C5jKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=At86MzhE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xotNN+kM;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B8A606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 01:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=At86MzhE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xotNN+kM
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 405131D000E4
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 20:18:10 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Fri, 18 Dec 2026 20:18:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797643089; x=1797729489; bh=OqVBAleQ15
	lF/IMqEAwtMXkURyg4Ooec/NBYQoWbFYo=; b=At86MzhEaS2nMGnBQ5lNGyqvE1
	rcKAY4ABYPmajsuH69BLGvUPBU/a9Ztue0YXftb42l8GvBDMsbYXJFBJW+IJpzYV
	EQdTcwC1wvBgx2hAOLW8yDPpn3c1sFJRYQ8fawY4sDuU9h8Lira9XWAPDi19k0V+
	RxK+PuDaF2kclvVgrKAO1ouEyYx+Kw0sJSuRua7wRg/QbwHMlEvwwqFB8k4pW3PC
	bpn3rkRVADo8RB3TSKwrszR/8DCCWouKqjzKONiUhQ8JI87Ez9JbKWtFVkcP71c5
	ys1DetPMEj3LM8TiFlrtZ9MMsYXSiCJqU17nHiMlOZSgUwLAELnl5yKtSlMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797643089; x=1797729489; bh=OqVBAleQ15lF/IMqEAwtMXkURyg4Ooec/NB
	YQoWbFYo=; b=xotNN+kM8tCdappBuBKDktBZSFL+rit76XoCUD+fHFgtKVvLCd9
	VMq5UZ9fM3Ca85c/Kj9InxTYbEcMGfNRPc53xnz+BKtABLsGevWa+dEAXOfTQwwk
	uSb7VjEpdDobsyrE+KfTnc8vDb8bTVyfdcUZcTqDqD2TQWYcNa9PRPVoddA/G2uU
	fiMFq5hsjTLyfGia2qkhTW+NKga1TJH8TBgJswKMGEZQI48g8Y/w85oTCzICdGcC
	30Xx/1j+oJyate/ivDmWJxmc4PtglvAxDgugX7OvvkrzAyAVnSihbnGsEg1mB9BF
	78qZhCWxLDejcYj6dsSTTrRG52XpsGmtXJA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797643089; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qiurAsBEUy43g00BPfXZNYaFfCyQHzWuHLHL/e2VIeeMIOP
	EOGTpgxoZFSJ8BCg8nhwAyF4qIoO4OTQvaCqwXwUNgOKQhgAHFj2e3D27yPDMuel
	VCF98x5i6LnMR3mMZblHZnOdZANGPfBARSu6Gs/A0/ZURDPgk2vgwrKTQW2GZJ3N
	GTQNlhOx/sXLpTh8h+7dusxyeyDoHZLWYvJj2Yd81/ipR5K5JzhTiQSnDjnenKwO
	PTtgBlwnLdpIen1VHgPjoYHTPqYAuj0e3mPD+KbDbbxTk72ugvjzEq4coIsvUcB9
	0oO5q60UWgOxgQRczZojR83bnMTq4qjxwP2Shug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:mONeEoDlS+oCbVaoh6rULUk51bpWMXBqERpYhDvtv18=:dRmy9fofdBSMamlIwujc5o6VrrJ7ynhC6jMkGtQJTtU=;
X-ME-Sender: <xms:Udsla5lPPitOgWwU7GKYFcHyXKNUsqjUspUcgqj2ww2qY3NGQcr15Q>
    <xme:Udsla4ibiGv53uNsYlE4aWkBN5ziAPUfEVDKBL1uz9-NazwuzCL-QTLDRJeHmjHBH
    XV-KMw1wOLSVaHYgQFHIxcRGmaeXG9Wc7dWkZO-SojdAuU4VvqRGSI>
X-ME-Received: <xmr:Udsla5fDCR9OZZUekd2-XH6qSsrouql0TXNE8yaWjMMJrCNwa27zusYUWwYdBtX2GsgOtL37m43dAdiHKYhTrxpeiA4TK2dwHA>
X-ME-Proxy-Cause: dmFkZTFowaoWjQe5NedZpQ4xHMAmi1WZLLHpFNOg13oFb0BuKmg7rbr13HGMe5qM4hfVdO
    ONq3m2+yG6L3yh+kIENem552XXC2vNOedE9qjgD75ODJj0j4FrGV2OfshnUerQ9VPY7FuI
    pEoSi14uSfIrsXQ3rdaQ3XcmZKILpBANkKYNA642rzzP2wTkdVh8lEnDhO24dnpA7chFIX
    dphJU0jU/8pDpQUuSgQhG9Kg+x7aX2c4RoE950fymVvm58HLCARKg4eiUqYDOxzolfllsq
    JK3LtMlhz+l3XBpSRgW0c89omYiTQ71U8je/eAofUHSFWGaOhLF/NAhxv+RrU3EttCkBtD
    znh/tv71xOKIFpBjTME+HTpI5Ij+bFBrgVcPHMQLrTb3ojsiym0sty9fsaaz5gtWJiDmbI
    zxymV1BR1qCwuYknHxHw78LqARykdPxdF+A4HhCTwx3Vzbdvk15EpJn5ZWt02q4AdTwFXq
    s8TAzA2AiJeGCeFfN4hPRjW4YO3KBTmvbSAE9j2NhDZ9E0TL4qm3wASqT0YmihC9vfWC96
    9OtIJv18EDs91WBuHDu46GBeepZ/yARZoHTCd+N7tfQ18jJANhugFbPfWUGjFHpdKzsCW9
    XKWySqJyGNSrXJf08QJgTP4Ki1gb7ClrjcP5WvVMaAXh0kDhYP5lhBWjjgkw
X-ME-Proxy: <xmx:UdslawhhAyK6ValI-QXDftxhupZu94anwLgueLCBZIdCM9wI5IV2FA>
    <xmx:Udsla5xPc05TDraSaDFYXGV0XWStIkinwm612pSWLBGzfBB2luG1xA>
    <xmx:Udsla0MsnzvglL-Qy3bslotfIEEZ7jRrIGCfj7v6peN0JMTpongzRA>
    <xmx:UdslayWBVlpzPp04aXUdrZC6z3hX1zKJci9RD2qrA0Ff4w7saEoyiQ>
    <xmx:Udsla8IOho07guVl9nXi-aJHOXhWWxb2V0dNanqly1REwZpwqhHJcq9P>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 20:18:09 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Julia Evans via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Patrick
 Steinhardt <ps@pks.im>,  Julia Evans <julia@jvns.ca>
Subject: Re: [PATCH v3] doc: add tutorial on branches for beginners
In-Reply-To: <pull.2307.v3.git.1797630291814.gitgitgadget@gmail.com> (Julia
	Evans via GitGitGadget's message of "Fri, 18 Dec 2026 21:44:51 +0000")
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
	<pull.2307.v3.git.1797630291814.gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 10:18:08 +0900
Message-ID: <xmqq8q1mm5kf.fsf@gitster.g>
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

"Julia Evans via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Julia Evans <julia@jvns.ca>
>
> Because Git's branches are so flexible and the meaning of a branch is
> only what people assign to it, it's important to talk about some of the
> ...
>   for folks who are already using those tools who might not be aware,
>   since they're a popular way to use Git.

The overall tutorial and the v2/v3 structural improvements look very
helpful.

There are a few nits to pick in the actual patch text before this gets
ready.  The proposed log message, however, needs a bit more work.  It
currently reads like notes written to the author ("Do this in two ways",
"Don't assume...", "`git-prompt.sh` (yes)") rather than a standard log
message explaining what gap exists today and commanding the codebase to
change.  It also claims "Always include the output for every command",
while several commands in the tutorial (git init, git add, git commit,
git switch, and git branch -d) omit their output, and it does not
mention the cross-link added to Documentation/gittutorial.adoc or the
build and command-list updates.

The commit log message can be rewritten along the following lines

    gittutorial(7) introduces commits and 'git push' for beginners, but
    leaves out branches, and gittutorial-2(7) has been retired as an
    obsolete stub.  Beginners lack a standalone, up-to-date guide
    covering basic branch concepts, workflows, and collaboration
    patterns.

    Add Documentation/gittutorial-branches.adoc as Part 2 of the
    beginner tutorial series, cross-link it with
    Documentation/gittutorial.adoc, and register it in the
    documentation build and command list so "git help -g" and "git
    help tutorial-branches" find it.

    Design choices in the new tutorial include introducing four
    illustrative user scenarios and the role of the 'main' branch to
    supply social context, teaching 'git log --graph' alongside a brief
    explanation of 'HEAD' and "current branch", reconciling the tree
    metaphor with how Git stores branch refs while avoiding CS jargon
    outside a note on directed acyclic graphs, and keeping the guide
    readable without assuming the reader completed gittutorial(7)
    first (while deferring upstreams and rebase to "Where to learn
    more").

perhaps?

> diff --git a/Documentation/gittutorial-branches.adoc b/Documentation/gittutorial-branches.adoc
> new file mode 100644
> index 0000000000..704d211ccb
> --- /dev/null
> +++ b/Documentation/gittutorial-branches.adoc
> @@ -0,0 +1,964 @@
> +gittutorial-branches(7)
> +=======================
> +
> +NAME
> +----
> +gittutorial-branches - How to use branches
> +
> +DESCRIPTION
> +-----------
> +
> +This is part of series introducing Git for beginners:

"This is part of a series introducing Git for beginners:" would match
Documentation/gittutorial.adoc better.

> +Step 1: Create an empty repository with two commits
> +---------------------------------------------------
> +
> +Before we start working with branches, we need a Git repository to work
> +with.
> +
> +First, create an empty directory, move into it, and start a new Git repository:
> +
> +----
> +$ mkdir myproject
> +$ cd myproject
> +$ git init
> +----

"Create an empty repository with two commits" sounds slightly
contradictory once the two commits are made ;-)

"Create a new repository with two commits" would read more naturally.

More importantly, I thought that this tutorial aims not to assume the
reader has already read gittutorial(7) (where Step 2 sets
init.defaultBranch to 'main')?  Until Git 3.0 changes the built-in
default, running plain "git init" without init.defaultBranch configured
creates 'master', not 'main'.  A reader following this guide standalone
will then see "On branch master" in Step 2, and "git switch main" in
Steps 7, 8, and 10 will fail with "fatal: invalid reference: main".

Using "git init -b main" here (or noting that 'master' may appear if
init.defaultBranch is unset) avoids that trap.

> +
> +Then open your text editor and create a file called `README.md`, with
> +these contents:
> +
> +-----
> +This is an example file.
> +It has two lines.
> +-----
> +
> +Then add the file and commit it, by running these commands:
> +
> +----
> +$ git add README.md
> +$ git commit -m "Initial commit"
> +----
> +
> +Next, edit README.md and make another commit, like this:
> +
> +----
> +$ git commit -am "Update README.md"
> +----

Spell them as two independent options "-a -m <msg>"; there is no need to
expose new users to squished form, which will promote misleading
instruction ...

> +
> +`git commit -am` commits the current version of all files that Git is
> +tracking.

... like this.  "-am" is not what makes the command commit everything
tracked in the working tree.  "-a" is.

> +
> +Now we're set up and we can start creating branches.
> +
> +Step 2: Find your current branch
> +--------------------------------
> +
> +In Git, you normally have a "current branch". You can see your current
> +branch by running `git status`. It's usually on the first line, like this:
> +
> +----
> +$ git status
> +
> +On branch main
> +----

Real Git does not place a blank line between the command line and its
output here.  The comment on "git init -b" earlier applies here.  My
recommendation is

 (1) explicitly use "init -b main" in the initial set-up

 (2) add "If you see 'on branch master'", you must have botched your
     'init -b main'." here, and then optionally teach how to rename the
     current 'master' branch to 'main' here.

> +Step 7: Switch branches
> +-----------------------
> +
> +Change your current branch to `main` by running:
> +
> +----
> +$ git switch main
> +----
> +
> +This command:
> +
> +1. Updates the files in your working directory to match the `main` branch.
> +   For example, if `main` is at the commit `aa33bb`, then `git switch main`
> +   will give you the files from the commit `aa33bb`.

Instead of an arbitrary 6-character placeholder 'aa33bb', referring to
the actual '37634fd' commit on 'main' from earlier steps would keep the
running example consistent.

> +Or if she decides the rewrite of chapter 5 was a bad idea, she can
> +switch back to `main` and delete the branch:
> +
> +----
> +$ git switch main
> +$ git branch -D rewrite-chapter-5
> +----

Step 11 only introduced "git branch -d" and emphasized that it refuses
to delete an unmerged branch.  Using "-D" here without a brief note
explaining that uppercase "-D" forces deletion of unmerged commits may
puzzle a careful beginner.

> +She also checks in with Daniela to make sure they won't be working on
> +the same files. Then she works on her changes and commits them.
> +Then, before pushing her changes, she runs this command to merge any
> +changes Daniela has made.
> +
> +----
> +$ git pull --no-rebase
> +----

Passing --no-rebase here is a nice touch, as it prevents "git pull"
from stopping on divergent branches when pull.rebase is unset and even
overrides pull.ff=only so the merge proceeds cleanly.

The updates to Documentation/gittutorial.adoc, Documentation/Makefile,
Documentation/meson.build, and command-list.txt all look right.  Adding
a brief pointer to Part 2 inside the "More useful Git commands" section
at the end of Documentation/gittutorial.adoc might also help readers who
finish Part 1 find this guide.

Thanks.
