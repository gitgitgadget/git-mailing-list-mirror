Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867471;
	b=siY+yDdO14Pfs74CopkYAAS3pkvBq3UYLCILd2Twsnvbgr0M5T9/y+fwfE6NKmkdkJxO
	 ABw4tUXMLe2o+hUxNuMLZnIv45Qn5WGz7NlqWGL4p8sHewEy1YGtjCW2ZB705f4KKpc4P
	 ENpsdcxQTQ+XLO+bu/Ecbk8NkhFSkkrBd/Jkh0fx1nSuopS6NEEE9rl3jxd/xB4Sm+uWj
	 gm7UphOnnvE/CG8tgUC/mHtpACmaMDSi0AqlMwqEbjMR3uZFbfPa1K6VJQ7WZcaE3Dy6R
	 OTSZwxhMXytVS/mz4V3ZXUsqc7wwsAcotgzqY1HptA66J3+ZkmqHJl80+gTvF8sd0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867471;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xGdDhQ3BJtP0vbljcj9dWBgq0zTePD2KskUhuxCBDqE=;
	b=XLg6hg2bMu7OnCDK/yg+M53U+1jZSZkefohDF0yJxsNhU6wRCbUxs5Vya8UkEw74vXaE
	 9bGDtCmqCGUS3Z3S/qt9LWcHRdoB0aOwZWPYcxJU+qX8ZCnUoPOMuhhc9uq+yRfjjZ+dw
	 SVfzjPs+dTY/+qKqANjyP8lynsZRIQZmIqHLev9jmNaZl97KrvhEGc+I6JtBs0PC/F0d+
	 aP2737tHra7rhLgVwICwLs0N66BF+OHIi7yROY0X+6Kdeq4UUF+ioVPn81fi51YS4176h
	 Fa+kSf9DgxlcaKJ39RSuV91vnAf63gT+G3RtRRUSSwqvCA10/AvFoEMMdJ1M1h7EixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jvns.ca;
	spf=pass smtp.mailfrom=jvns.ca;
	dkim=pass header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm1 header.b=TFocWX9z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VlA2nPgg;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E261606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E261606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jvns.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jvns.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm1 header.b=TFocWX9z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VlA2nPgg
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 930C67A0172
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:37:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 10:37:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jvns.ca; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797867470;
	 x=1797953870; bh=xGdDhQ3BJtP0vbljcj9dWBgq0zTePD2KskUhuxCBDqE=; b=
	TFocWX9zZ1VjQawFior35FR7nZqnU9zJ9U2YmZMVMYe2eFOUHzlRo1xTDs4yzxT3
	Yk6Kp9ejT1f4lITMXeh56hGmpYAnVnqobnM1k+Z0mogoSaraXDVRteBTQraYfVCD
	2cqw79ZmfYBU6381GMQrlbWM5C2vYaojrVJpJkTNQriWiLXkg4X1+fIIQjol9X+z
	kg2SaNyjuO+/jyQflY+edZlj5+UZtvi03uU8ZNAdjL88vScCqCk0uJdzBrnY9PnJ
	xjYV4AS40V3B706bczMCvtIgZn226278MqGd6nzeGMDA7wXjm3sOw93J3LhHQtT4
	ED6+az537Naha8e3LrEZWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797867470; x=
	1797953870; bh=xGdDhQ3BJtP0vbljcj9dWBgq0zTePD2KskUhuxCBDqE=; b=V
	lA2nPggDleXOEUoXQiOxCk9oT+xHRoNZ4j5RJo9qh2sQwv+DSuKOvi7ZD5lPxdVq
	4EyzZZVwR3jcWKiOvg9mXz9YLrFC0S6sHFnAW231fqZ4ql7v9L4S/m3pIZWrgvm1
	COZuji2bSuJB4645YHFEdcT5J11Zmk3znyDN8IxyUqC/USL18cd3JsWJzIXwBFhL
	+FA2Kq92OraRFSgf2RX4a4t92TZCp3A2TN7c++Y2eslaLxq/D/YlbGzR5IHE5hKN
	33QWe1qO5VDEWKLBjn9IToa39H7a15gqtt0gNqdINaYstC2mwr+dpgBYk3JjOgc2
	/rer7ZBdvb/bpGXvXWkvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jvns.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797867470; d=jvns.ca;
	mf=PGp1bGlhQGp2bnMuY2E+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Lnw9xESM6S5i4jy0IWZ+arj6dDfTp6YAcItMM+pOCJGhCGd
	LgS9gZ85Na8UmMCEDvnlHif+aQSORUCmu28C2N+QL/8lKgffeIjxZ2q/qjzeViQp
	oWQfkVMBdpsM1/oHTfaIzgKXtLrRviTnW7tNMuoOluS1MOLU/NX2iNwS1Gd6IAzJ
	+rQolu/wVcZuJeLWmDayriKkEqwXX2jz4M5MHlMYGRBuXjPJGzLwR6pCY0+p/QEm
	bLdsBN/eOzkmfQCL+APxraXDqjRSYig8oWOsWe1MBI/nRxUajv7ctmmvxz+eE9Je
	IAZtoRlJFGfhBsjlSthCr/vYCPflIeoj/+yr3bw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:XFanS4kefFWBJg6ol2g6Y24KFHXGd8aE2C7AEHdaEas=:Ab1PXMRKTfFLOph2tHZvMSqqzZOD7K8jvmL92ndittE=;
X-ME-Sender: <xms:zUcpa6SNG4nObdi5N-BMHbsVHxUNkLV-y6Eo5clwcwG_ngRhfAy-Kw>
    <xme:zUcpa2qNWQj1KcopI20ltRmlv1eOP6GvE-4OfHXtAvZ7_AUp2w8OQ943s3K8AOq4r
    5gdkpNqVYZh6VloHft2UNsDPhFgMAiWCmz-QK0KfjPFUszSeYi8_ghW>
X-ME-Received: <xmr:zUcpawIF-e9ahkfvv8Bos3lEv6u3KKSyLp_Y2Zn5El1x29tTAanSYZKGj6eBM36CD23W0LMhWSLGL-Vzmn6JJo3BriyGwfzLxDs7t0ophc7dGZoPcw>
X-ME-Proxy-Cause: dmFkZTGdc6idhRKQp5z5qY3sz9ZiLfsyBBpJaYzR6yS2ieLbmS0kq6PlaLbYRSCfMtklj9
    3iGOnm4mL7cnK2ejB1cf7VegP5sPVK4dhgNjzmG9SJzCI2MmOtv9wY2D4bgU6bVTnN91PW
    +l3ndlSTwpuEram+8t2uY33slNzYlrHuQj+7/Debmeu3qdj0jhW7OKM5zYo2E2HQnKzRDE
    2tAWmGIXjMV0VRZsOo0I6mbbW2JUYzD0c1J38XLRIXDIwHta7yT785sdgLY1zjPOM4NlPa
    FVKsNfTJcZmERogtjgDLxy0i19o7OPT0kOxKPvQovmsOaeg3oI0YlcMD9hWND8Dvnp4Tk7
    2HBhXkoW9ccWVSqSpnYl6rlVRAZnVW9sq7w9PmjOtcwJug3ZO5b6LO7OYHTHWI7o3mxztI
    9OhvFFhhS9oU/7rFY3ZcaLL1vw148IRN6WH/Rf8v38q4z4Q1M8QTIBDv80tozuuKBJF4j0
    7HbNRGC8aOFhtHhDYXarTw4FB91b1TuB5281vhIJzFD2IEFCxRouvPky0Vi2NVWt71iQD0
    wkcpFT1MRNUYzQ7XrZnLrCDkwB6k3XX7YTYQY0OECtygHXEUF7ThRLMummXxmSfPeTAtsA
    VEny27FR0xCJ9S4lNV5AtDyTx0iUBUnvsmpX4fvyjrOfmgygqINhm0Ad0N8g
X-ME-Proxy: <xmx:zUcpaxoYAMdR58_WqSw0WA2ORumrNL6o6pAE4oB0-B-Uvihgu8hAsg>
    <xmx:zkcpawxcv8n-HHWoS-8YTbdGpzOOXmybVEjfyjgVJtloK5mOrGdXoQ>
    <xmx:zkcpa9NSORpK3YBnzFlHZAp6IUg5-S674lqUNkXu3CyDYgTxN3suXQ>
    <xmx:zkcpa94dj1UDy8Mlugt225wMcz5w8jA7EysjxC2aGbhILfbDiAsI4w>
    <xmx:zkcpa87eyR2Jq1VxEAnmGZdejuRyM8c4DgMdew-d1q36BOZOoAuVctK2>
Feedback-ID: i2aa947c3:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:37:49 -0500 (EST)
Message-ID: <fa33004c-d831-47d1-88aa-da1236f8adfb@jvns.ca>
Date: Mon, 21 Dec 2026 10:37:49 -0500
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] doc: add tutorial on branches for beginners
To: Junio C Hamano <gitster@pobox.com>,
 Julia Evans via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, "D. Ben Knoble" <ben.knoble@gmail.com>,
 Patrick Steinhardt <ps@pks.im>
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
 <pull.2307.v3.git.1797630291814.gitgitgadget@gmail.com>
 <xmqq8q1mm5kf.fsf@gitster.g>
Content-Language: en-US
From: Julia Evans <julia@jvns.ca>
In-Reply-To: <xmqq8q1mm5kf.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 2026-12-18 8:18 p.m., Junio C Hamano wrote:
> "Julia Evans via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
>> From: Julia Evans <julia@jvns.ca>
>>
>> Because Git's branches are so flexible and the meaning of a branch is
>> only what people assign to it, it's important to talk about some of the
>> ...
>>    for folks who are already using those tools who might not be aware,
>>    since they're a popular way to use Git.
> The overall tutorial and the v2/v3 structural improvements look very
> helpful.
>
> There are a few nits to pick in the actual patch text before this gets
> ready.  The proposed log message, however, needs a bit more work.  It
> currently reads like notes written to the author ("Do this in two ways",
> "Don't assume...", "`git-prompt.sh` (yes)") rather than a standard log
> message explaining what gap exists today and commanding the codebase to
> change.  It also claims "Always include the output for every command",
> while several commands in the tutorial (git init, git add, git commit,
> git switch, and git branch -d) omit their output, and it does not
> mention the cross-link added to Documentation/gittutorial.adoc or the
> build and command-list updates.
>
> The commit log message can be rewritten along the following lines
>
>      gittutorial(7) introduces commits and 'git push' for beginners, but
>      leaves out branches, and gittutorial-2(7) has been retired as an
>      obsolete stub.  Beginners lack a standalone, up-to-date guide
>      covering basic branch concepts, workflows, and collaboration
>      patterns.
>
>      Add Documentation/gittutorial-branches.adoc as Part 2 of the
>      beginner tutorial series, cross-link it with
>      Documentation/gittutorial.adoc, and register it in the
>      documentation build and command list so "git help -g" and "git
>      help tutorial-branches" find it.
>
>      Design choices in the new tutorial include introducing four
>      illustrative user scenarios and the role of the 'main' branch to
>      supply social context, teaching 'git log --graph' alongside a brief
>      explanation of 'HEAD' and "current branch", reconciling the tree
>      metaphor with how Git stores branch refs while avoiding CS jargon
>      outside a note on directed acyclic graphs, and keeping the guide
>      readable without assuming the reader completed gittutorial(7)
>      first (while deferring upstreams and rebase to "Where to learn
>      more").
>
> perhaps?
That sounds completely accurate to me, I'll use that commit message 
instead. Thanks for writing it.
>> diff --git a/Documentation/gittutorial-branches.adoc b/Documentation/gittutorial-branches.adoc
>> new file mode 100644
>> index 0000000000..704d211ccb
>> --- /dev/null
>> +++ b/Documentation/gittutorial-branches.adoc
>> @@ -0,0 +1,964 @@
>> +gittutorial-branches(7)
>> +=======================
>> +
>> +NAME
>> +----
>> +gittutorial-branches - How to use branches
>> +
>> +DESCRIPTION
>> +-----------
>> +
>> +This is part of series introducing Git for beginners:
> "This is part of a series introducing Git for beginners:" would match
> Documentation/gittutorial.adoc better.
Oops, thanks for catching that typo. Will fix.
>> +Step 1: Create an empty repository with two commits
>> +---------------------------------------------------
>> +
>> +Before we start working with branches, we need a Git repository to work
>> +with.
>> +
>> +First, create an empty directory, move into it, and start a new Git repository:
>> +
>> +----
>> +$ mkdir myproject
>> +$ cd myproject
>> +$ git init
>> +----
> "Create an empty repository with two commits" sounds slightly
> contradictory once the two commits are made ;-)
>
> "Create a new repository with two commits" would read more naturally.
Agreed, will change.
> More importantly, I thought that this tutorial aims not to assume the
> reader has already read gittutorial(7) (where Step 2 sets
> init.defaultBranch to 'main')?  Until Git 3.0 changes the built-in
> default, running plain "git init" without init.defaultBranch configured
> creates 'master', not 'main'.  A reader following this guide standalone
> will then see "On branch master" in Step 2, and "git switch main" in
> Steps 7, 8, and 10 will fail with "fatal: invalid reference: main".
>
> Using "git init -b main" here (or noting that 'master' may appear if
> init.defaultBranch is unset) avoids that trap.
Great catch, thanks. I'll use `git init --initial-branch=main` to make 
it more obvious to the reader what that flag is doing.
>> +
>> +Then open your text editor and create a file called `README.md`, with
>> +these contents:
>> +
>> +-----
>> +This is an example file.
>> +It has two lines.
>> +-----
>> +
>> +Then add the file and commit it, by running these commands:
>> +
>> +----
>> +$ git add README.md
>> +$ git commit -m "Initial commit"
>> +----
>> +
>> +Next, edit README.md and make another commit, like this:
>> +
>> +----
>> +$ git commit -am "Update README.md"
>> +----
> Spell them as two independent options "-a -m <msg>"; there is no need to
> expose new users to squished form, which will promote misleading
> instruction ...
>
>> +
>> +`git commit -am` commits the current version of all files that Git is
>> +tracking.
> ... like this.  "-am" is not what makes the command commit everything
> tracked in the working tree.  "-a" is.
Sure, will do.
>> +
>> +Now we're set up and we can start creating branches.
>> +
>> +Step 2: Find your current branch
>> +--------------------------------
>> +
>> +In Git, you normally have a "current branch". You can see your current
>> +branch by running `git status`. It's usually on the first line, like this:
>> +
>> +----
>> +$ git status
>> +
>> +On branch main
>> +----
> Real Git does not place a blank line between the command line and its
> output here.  The comment on "git init -b" earlier applies here.  My
> recommendation is
>
>   (1) explicitly use "init -b main" in the initial set-up
>
>   (2) add "If you see 'on branch master'", you must have botched your
>       'init -b main'." here, and then optionally teach how to rename the
>       current 'master' branch to 'main' here.
Makes sense, will do both of those.
>> +Step 7: Switch branches
>> +-----------------------
>> +
>> +Change your current branch to `main` by running:
>> +
>> +----
>> +$ git switch main
>> +----
>> +
>> +This command:
>> +
>> +1. Updates the files in your working directory to match the `main` branch.
>> +   For example, if `main` is at the commit `aa33bb`, then `git switch main`
>> +   will give you the files from the commit `aa33bb`.
> Instead of an arbitrary 6-character placeholder 'aa33bb', referring to
> the actual '37634fd' commit on 'main' from earlier steps would keep the
> running example consistent.
Agreed, will do.
>> +Or if she decides the rewrite of chapter 5 was a bad idea, she can
>> +switch back to `main` and delete the branch:
>> +
>> +----
>> +$ git switch main
>> +$ git branch -D rewrite-chapter-5
>> +----
> Step 11 only introduced "git branch -d" and emphasized that it refuses
> to delete an unmerged branch.  Using "-D" here without a brief note
> explaining that uppercase "-D" forces deletion of unmerged commits may
> puzzle a careful beginner.
Agreed, I'll mention that it's a more "dangerous" command.
>> +She also checks in with Daniela to make sure they won't be working on
>> +the same files. Then she works on her changes and commits them.
>> +Then, before pushing her changes, she runs this command to merge any
>> +changes Daniela has made.
>> +
>> +----
>> +$ git pull --no-rebase
>> +----
> Passing --no-rebase here is a nice touch, as it prevents "git pull"
> from stopping on divergent branches when pull.rebase is unset and even
> overrides pull.ff=only so the merge proceeds cleanly.
>
> The updates to Documentation/gittutorial.adoc, Documentation/Makefile,
> Documentation/meson.build, and command-list.txt all look right.  Adding
> a brief pointer to Part 2 inside the "More useful Git commands" section
> at the end of Documentation/gittutorial.adoc might also help readers who
> finish Part 1 find this guide.
Good idea, will do.
>
> Thanks.
Thanks for the review!
