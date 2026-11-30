Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049137;
	b=LrdNd78ecnf/2uAT3XnWdxrsR4IsdNwrnxUu6zurpVW3lELWfslILhIPFjJYqAj0MMec
	 jqVwSx48tT09TTuj5QL+W44BAQ/m1Pm34AfdotxW4Y0Nh3oTkizwIRwD//0fhIXpEIVfK
	 0eQzxZrDQgAZY0mv5feBxIkIVnBJxAZG+ssXCvlgl3w121Gm7bt9OZwdmr9jHoHcq4GqG
	 W6LsB2sYtToIhXXYhvA3nwxgAln7KQCHnba2/LZpax0LXzKQ2JJvw/1pRqqyBnn4BPOcX
	 UqyROa+rg1FWR3FD5vCTpepUh89s2mHh18N++Tub8JzKgsGBvC4FfxibVu5voVl9sNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ge9cGbNKRgAqOP2kv3Ndz8AJA2SH0YFzW5l+R8oKO/E=;
	b=j/pG95uShIBvsmnDp6RGvQixVbRXQCNYpnaBBwUEuJA6Q7TNXC4Rb+6iRY6UdwgPnC6R
	 FtR/4ZPQAxpTCEw//vUEVI0ZPhy6BpEXem58yY7KP1ycf4JhlX78/LxieTqTlR5Xgjoqq
	 evbW+gNvYDoVK3FwJKxGIPRvM8Xm6JPtqKgOe2unJb42hxr+9vpGITOl+iYTgmZW+fqSf
	 exEO+GA7xzrAUra2tlkLIAG2Osc+4zh4x9bZgbp7d3S8r7Wj5P3hHaGhjLlo0NkaVHlCp
	 5dIC1htFy1OGBjl85VJytbW519V5QwqodZ0UY03I3KYKJ2L2oUN3fbeEC9u6T51gVKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhk8m+Mw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094C9606A338
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094C9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhk8m+Mw
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cddac941ed1so4710937a12.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:32:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049136; cv=none;
        d=google.com; s=arc-20260327;
        b=Lr/d298yyK5pmU306swjeQv33rqQYwYKYi/8wLT3t4pss02sJBg0H4mGvhr+flADVO
         icqDknCD+VY++lbeb0O8gLKTj2EKYhdNSSn5SIN2lkojp6tjPOnEULdU4OENSa+2Lr04
         kkrtc3zJ6keUhEnp/a3s4D41R/bLh984S3Zg7W6ikc3z14cF9e0ScJKYL9qU2zKEI/KB
         ixVKIdLaJKjQ8Ij4ueURk+q7JDu4aeC6dtO2AlC/pxzwkg0yX2P5Lou79Ht1ZsKRghAA
         rjTNJFGTTIJ4/F55Sg+YJVaWXv3LMSMH2wBl5Nm9UbaiLju3pLiXs1iKbmZUUXeJw61D
         syIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ge9cGbNKRgAqOP2kv3Ndz8AJA2SH0YFzW5l+R8oKO/E=;
        fh=eTbup3dHWFgd5UZJ4cdzvJklmut1XZ6A08VkPoZlo1k=;
        b=d+gu2PikJASGao0JZ08+vlscO5k6p6U8CPLLmtu4u7/dvJdTnLiu3+IrOqBrOrbMEB
         Ln0udjSV1MWT9zfL5GW4M0Yt8YksEcvzsXET3YMejDqxmFcXa1H3XiHBbolIsVIuBbXg
         ovalme0Uoc9r1mDzDz9gnXFjU/91vUjd5Niwtmjr3aLFXWjJ7Ee1921QX5wZ2vGAAn+0
         +ZtdnZoRN2lFSd7MAn4zbfLaeH+82fPY65ZCzByL6YCEVl1Jm2PQWgPMaWnoXsnmmtJg
         pVQ73SzDZK/SGgQP5Ptes6qHTixRQpNTrKbuS9xBxrh9UJq7gYRHbDawYWonUKGld5Gt
         D3eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049136; x=1796653936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ge9cGbNKRgAqOP2kv3Ndz8AJA2SH0YFzW5l+R8oKO/E=;
        b=lhk8m+MwVYtNcffRx6eJmyW1b4Btf6284g4L7p3DMZTR6iu4NaaL/T+IuT8pj+pAf/
         99cNJeHevTNJrrGnJYJDbpJ05W+iPDBDEWnKbuY9dzAeZTTuqEF9e8LhdQl1aHiGKMYe
         QEe7xMj3GKJDn42KpuL219HHfdQ12ckH3D+9OKJm+f8R508yhVolVRGwYNjKSldBXxAW
         3d1/cv0Vubc8MxWjI1ISzdTLPnu4xfkBAAJD81bDmw8yC7bBVDH33GEIqWyIKUJc62XR
         DlW2H1N0Qrkp+opht6Xx4CXQdGjWzDXljQKO4hrhiMWrQku9zFOIpbW4Nk+BjIGUX2MJ
         6Ujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049136; x=1796653936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge9cGbNKRgAqOP2kv3Ndz8AJA2SH0YFzW5l+R8oKO/E=;
        b=csv0BsmDEGXzPYiUrzVOFBg1tuqfBjTqGhPXjXsRqpGS2BFl8j2RW1kkkOfDlILRod
         nBW4WewbQ/Zxz2VTQV/o8XtdBfc5nlwiaajA7Ynb6LBJR3tLxzrwICu9odbm5XuwxCuE
         N4AlbN8WawYUltiV8gYV7BwQC09dnQr/8WzUTTGQi6U8piI1BDdFZCumyEPAy9O7Wgk5
         j58QQ1O12mPV75OlNvxAZynDNbVaH8F1LaLZcydlHKP6JoRHjuD/EGDIsxTK7610E5UE
         bawMfysTs+VLso2ts78QUfDmIeeobSOV46KVfl4+tQl4KXs+6Ahb3zDeL4UESAd1RdwJ
         NOSA==
X-Gm-Message-State: APuU4Z9BicJ6cLniU/6ghxVA/7BDGm9JWeulGy62yVwmriMdBTWSNcx3
	qnSILRxzspEDvfjrHnC8+sw8R/wO229jrNzSfEERrRuDaEvxkvqbwuWHNTBfMVoB4Y1tavySlBx
	GSZqkzZr1MB1n4bOhCfQeEaDYm05PE5A=
X-Gm-Gg: AZFdTZdqbG6bnd3ccxWus6aYtaj9NCc+7NOJLx1Aefbp2cuib4E1lSfEU5pxgKr9/o7
	0DDm9zaAqj3HszhnJfCQdKijaVJzWJrvVH45nqQOPTr6U793pfL1c510p7/p0Aw5Mr9kJGIF9SV
	ScTYytP2vazoRsg9uio/EOmKYNOC3K3L5hDFxF2XG1QcxykpCB0aWh6NHb5N2bmjkSHJ8pZEqkF
	xuJaCKFoQk2b1T7NnH67UjbSthKVzNN/8Q/gLe8OWwzbr+nRnR+FDkvfpIEZV0Ei654hgCi5eeM
	G9zF/zAIplKvvc5BTkansi8JHLNJf8Qm0drfw+1Sld+sQQhDz76aQr1J6dOc0jtNvsqq+/OTHLx
	iX+oOcChRZd4mKXmT8womQRP/Bz5tQxY3K1cXZuv+HvhewdYIvnUqunU85tIxMWdAFVxmjEcSGj
	oGzpHZFaRvaNfYqQ8bGl1hqRG+gMaz4ogM0igJA/mIYoeJgis0fZvSJD6pHG05ZsKg
X-Received: by 2002:a17:90b:2f8f:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b41c942998mr29988261a91.33.1796049136132; Mon, 30 Nov 2026
 06:32:16 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2250.git.1791384721919.gitgitgadget@gmail.com> <pull.2250.v7.git.1794843180501.gitgitgadget@gmail.com>
In-Reply-To: <pull.2250.v7.git.1794843180501.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 09:32:05 -0500
X-Gm-Features: Aa3M54rfnc2VlzgiN0C8sh0mjgXCsUWPS-v8YRcI6rEIzI3DHoZB4EAB2T7ZvaA
Message-ID: <CALnO6CDDQ9o0CBKLSyBOu+PN3ugyApiLevYjxmjn3_gw1S-XLw@mail.gmail.com>
Subject: Re: [PATCH v7] doc: add new detached HEAD state guide
To: Julia Evans via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, Julia Evans <julia@jvns.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I think we may be nearing (or at?) the final version.

On Mon, Nov 16, 2026 at 10:33=E2=80=AFAM Julia Evans via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Julia Evans <julia@jvns.ca>
>
> Add a new guide (`git help detached-head`) to help users who
> accidentally end up in detached HEAD state without understanding why.
> Make it dual-purpose so that it can also be used as the DETACHED HEAD
> section in `git-checkout.adoc`. The result is a shorter guide that
> covers more material than the previous section.
>
> This fixes the following issues with the current DETACHED HEAD section:
>
> - Says detached HEAD state is useful but doesn't explain why
> - Takes many paragraphs before explaining what detached HEAD state is
> - It's common for users to accidentally end up in detached HEAD state,
>   but it doesn't explain why that might happen
> - One of the UI improvements in `git switch` is to make it harder
>   to detach accidentally, but that isn't advertised.
>   See 7968bef06b (switch: only allow explicit detached HEAD, 2019-03-29)
> - Too many confusing diagrams
>
> To help users who end up in detached HEAD state by accident, explain
> the following, making all the explanations dual-purpose so they also
> work in the context of `git-checkout.adoc`.
>
> 1. What detached HEAD state is
> 2. What the risks of detached HEAD state are, to help show folks that
>    the risks are pretty limited and there's no need to be afraid
> 3. How you might end up there accidentally (or on purpose)
> 4. How to avoid entering detached HEAD state accidentally by using
>    `git switch`
> 5. The options for getting out of detached HEAD state
>
> The framing that "Git considers commits that aren't on a branch/other
> reference to be garbage" is taken from Steve Klabnik's tutorial
> https://steveklabnik.github.io/jujutsu-tutorial/branching-merging-and-con=
flicts/anonymous-branches.html.
> It's funny and it's consistent with the way Git uses the term
> "garbage collection".
>
> Co-authored-by: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
> Signed-off-by: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
> Signed-off-by: Julia Evans <julia@jvns.ca>
> ---

>  Documentation/Makefile              |   1 +
>  Documentation/detached-head.adoc    |  65 ++++++++++++++
>  Documentation/git-checkout.adoc     | 129 +---------------------------
>  Documentation/gitdetached-head.adoc |  14 +++
>  Documentation/meson.build           |   1 +
>  advice.c                            |   1 +
>  command-list.txt                    |   1 +
>  t/t2020-checkout-detach.sh          |   2 +
>  8 files changed, 86 insertions(+), 128 deletions(-)
>  create mode 100644 Documentation/detached-head.adoc
>  create mode 100644 Documentation/gitdetached-head.adoc
>
> diff --git a/Documentation/Makefile b/Documentation/Makefile
> index f8dea4b395..5892f48b06 100644
> --- a/Documentation/Makefile
> +++ b/Documentation/Makefile
> @@ -54,6 +54,7 @@ MAN7_TXT +=3D gitcore-tutorial.adoc
>  MAN7_TXT +=3D gitcredentials.adoc
>  MAN7_TXT +=3D gitcvs-migration.adoc
>  MAN7_TXT +=3D gitdatamodel.adoc
> +MAN7_TXT +=3D gitdetached-head.adoc
>  MAN7_TXT +=3D gitdiffcore.adoc
>  MAN7_TXT +=3D giteveryday.adoc
>  MAN7_TXT +=3D gitfaq.adoc
> diff --git a/Documentation/detached-head.adoc b/Documentation/detached-he=
ad.adoc
> new file mode 100644
> index 0000000000..36fa422753
> --- /dev/null
> +++ b/Documentation/detached-head.adoc
> @@ -0,0 +1,65 @@
> +In Git, you can always use `HEAD` to refer to the commit you have
> +checked out. But `HEAD` is also where Git stores the name of your
> +current branch. Internally in Git, `HEAD` can store either:
> +
> +1. A branch name, which is your current branch.
> +   The commit you have checked out is the latest commit on that branch.
> +2. A commit ID, when you don't have a current branch.
> +   This is called "detached HEAD state".
> +
> +It can sometimes be useful for `HEAD` to be a commit ID, because
> +it lets you easily check out an old version of your project. For
> +example, a data scientist could use this to run an old version of a
> +data pipeline or a programmer could use this to figure out when a bug
> +was introduced. You can also use this to make experimental commits
> +without being on a branch. By detaching `HEAD`, you don't need to create
> +a temporary branch.
> +
> +But it's important to know that if you create new commits while in
> +detached HEAD state, those commits won't be on a branch. This makes
> +those new commits much harder to find later. Also, Git considers commits
> +that aren't on any branch (or a tag or other reference) to be garbage.
> +Git will eventually permanently delete those "garbage" commits during
> +garbage collection. Those commits will be deleted after 30 days by
> +default, see linkgit:git-gc[1] for more.
> +
> +There are 3 main ways you can end up in detached HEAD state:
> +
> +1. `git checkout COMMIT_ID` or `git switch --detach COMMIT_ID`,
> +   where `COMMIT_ID` is a commit ID.
> +2. `git checkout v1.3`, where v1.3 is a tag name
> +3. `git checkout origin/main`, where `origin/main` is
> +   a remote-tracking branch

A small nit, probably not worth re-rolling for on its own: what do you
think about backtick-quoting "v1.3" (in part for parallelism with the
other examples)?

> +Checking out a tag puts you in detached HEAD state because `HEAD` can
> +only be a branch or a commit, not a tag or any other reference.
> +So `git checkout TAG` will set HEAD to the tagged commit.

Related: I'm not sure I understand the rules for when "HEAD" is
backtick-quoted and not. It seems that "detached HEAD state" or
similar avoided quotes, but the rest I'm not clear on.

> +The easiest way to avoid accidentally ending up in detached HEAD state
> +is to use linkgit:git-switch[1] instead of linkgit:git-checkout[1] to
> +switch branches. `git switch` won't let you detach unless you explicitly
> +pass the `--detach` argument.
> +
> +To get back onto a branch, you can:
> +
> +1. Switch to the branch you want to be on, with `git switch BRANCHNAME`.
> +2. Create a new branch at the current commit, with `git switch -c BRANCH=
NAME`.
> +   You might want to do this if you've created new commits, so that you =
can
> +   find the commit later and so that it won't be garbage collected.
> +
> +If you switch branches after making commits in detached HEAD state, Git
> +will warn you that you might be about to "lose" those commits and print
> +out the commit ID. You can also always find those commits later using
> +linkgit:git-reflog[1].
> +
> +Here's what that warning looks like:
> +
> +-------------------------
> +Warning: you are leaving 1 commit behind, not connected to
> +any of your branches:
> +
> +  48c09f6 fix bug
> +-------------------------

Is it worth mentioning that we can make that commit findable again
(and not garbage) with "git branch BRANCHNAME ID" (or "=E2=80=A6 HEAD@{1}")=
?

Other than that, all looks good to me. I do sometimes wonder about
lots of "include" documents in our documentation (vs. having a central
doc and having, say, git-checkout(1) refer to gitdetachedhead(1)), but
that's not something we need to deal with in this series.
