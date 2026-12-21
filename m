Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867663;
	b=lwdaKdlT0wLxeVvI84Hg1OEnN6DYIBAhIJToItMGFYu2XlaRwDE8ZfuiEqIO1tJubibQ
	 yP8xmvm87vwwawA6LTvaGZ/olyr297DEQu17hv5jOvYnRxi2ia17Q3WGvq7e+cCjmgP0g
	 YGddKz1wyu+uD9DZgfOm1KOE/6ntNKrGV+DKDFLwoUvhN8i/65Yvru0m9tA8qE6mSXJkp
	 PlP7FlWPIc8hbtNPVbqzfDu+q1k0aZ/TvsaRuO/jJQwJMLYxzJsK+EujvhmynvDFcxsf0
	 KRH9AJEnBVWj6kjqdBHqJmB/7IPpYZh0febEyl7z95xqMZAPdtRpitCNtSt4ecbs/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=GlrGKysDO7vrD8yJZ8TQG5peKpQQLTAvJd/3T8UnRmg=;
	b=HqgW0Sjf+DpAp0Ap0lGwDCfYuucCnuUtaiCdEiBi7JWOhP2T9uOX+R0T6CXnw6kK4FBV
	 Z4SRcEVeP8/Sxls6HF3SAxKhVYbSkRwn1SrKoBKZJF3YMIyYnrmDzOjCIhjLhHXe+TbaS
	 bWPFu9VedGDB95Q/wCco22J+DTTtlKfJNG/YCL2axK0xksjzdIggKHeLxIBX5KLb3h7Qk
	 bnCnaC2KyTJW93utTCslgJh2zoENG+pG7j4OiFNUbGB9f61Uk/6qfsIugUhcK08UlJi1A
	 05HUnCXwCLVdVORl6VAdEXDkKvVUf/RMGRHn0sc2dfPQywFCoKiLj+jST16efpnMAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv3Ttjhu;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340AD606A686
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340AD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv3Ttjhu
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9243e459b1aso3004886d6.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867652; x=1798472452; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GlrGKysDO7vrD8yJZ8TQG5peKpQQLTAvJd/3T8UnRmg=;
        b=Fv3TtjhuIn01JjhgAVCtFU/2ZRM1JpiFcfjBoXANY7dl62ENm8MSOhLpfAU2D5eYE0
         pvT5pFqeNWoV5mbFvtCjKpcIpSh4GjpEuahjoSRfMxhc4FP7gvctodtMW8dAilEZDXjY
         ZUmodFKnXW0m9OCQ1YReIyRHla4s+kDeEwexvyfWYumpi05SX4TVeczGF7WnEHIhxqnK
         3UF4wOTcka6yvb4WB0Wab5tseSfCXzvat52uT890JC3C5b53O6wl8kP4l1vyZDfGMekX
         5zPMpC9Pe3ds4qjeR6gKyPFOZjTTz0DQY9gRfxTpcplxjalHUqUQe9pIwZAlOW5NNwpP
         pbrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867652; x=1798472452;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GlrGKysDO7vrD8yJZ8TQG5peKpQQLTAvJd/3T8UnRmg=;
        b=oEVACqD0vSv2MlVznGwtKX36XxbAeT/MFbBbX2Cf4oDZWa3RcdQXRrc5ZB004TQYcS
         FFl9pq6fSQsmY9Gq99A/uQ0jDVFio3dSHHfzhYflj9dULoGG2CKOo8WrvanvRNiFs5d0
         KpC7B91a7QrO7QiCqXs1xMaC7wY5KEDupTB6fxT5poDU0QW/1/IaWKc7oPLIc+xlUvKv
         kzyeDvnTnK1OLFM82HLvNVKDIeuqdtt6di85mUs9L61MYd3DyqFV4T5i7FUv86u/B0Y/
         3ihGtqhEIxQ5fLa/vul9HpOw3/Nl6RJyMMpL7T8j4KtrrxORdeXTcvjsSHADMrk2T2Lc
         fDuw==
X-Gm-Message-State: AB4q+uF3iU0mF5D44/xr7u9zExETLPhL25M8iYH0xvioiWnB1LMD/zds
	iiJxAM0oVlFwa7/Q2K3jlNrb71jPgdw1wRh1MgGOctU0BY3bzsrU6DxYWYLIIP4D
X-Gm-Gg: AZFdTZcTsNgb30hRq99AZs0Mjo+UMXMcICTL16OvcNlV9u4VAyZU3CKFB0WLcpN72a2
	Kfm76nJZFOmBDvspy4zXz/dj+S/1PBLfaorChkZ+9ukh5YfgONOjeiMZHIY8DObPzI4Bi1q33Oq
	RbvGLMMPi+xtTGeD6Ul2nCG7g+7o1dpjURNoDLOupX55PaDp9mgA34bYe6k0fSsYp8EfC+qG2P+
	bl/Re1GXXnS1jodzHE+tYaJQSztbU6uxwr3PaTraHAs+eFwubRLDK/E1laWUCJTu+zQQFKxYSfv
	DsVXKXW3fahKTlb86ZShslOHN5pSqf6ePVSLJYK0G2jn+zlBMpGXc+7zt3gT9THeySvv5VDgtRn
	EXu+gBCY6nfNWKr2/t3gTIv6v+DDv1SZXSXzjDBzhE1fHjtcRCsjcc82oem6ksTdWaoUfZIgqu7
	aYnNVr0dFm0frn5xaJL7029ddx1F25xTZ52GQ8iBd2XCVM3JqcNTsw8nhvY7h+boTc08CHbYnlQ
	Qx40bduuBwN7GlL1jFOmhGfeUlbWAIVqw6bgsuxGHX5mWAgEpAgaTAw5MB2sTHNljkaXiiPMPLQ
	NUkEBL+R6BX6S/EsWFf7bMDXqjIT/xCeOTyPuNCS1r0WppevVKB8bvY=
X-Received: by 2002:a05:6214:2a49:b0:921:4d59:d946 with SMTP id 6a1803df08f44-9249cf85a0cmr7494576d6.29.1797867651287;
        Mon, 21 Dec 2026 07:40:51 -0800 (PST)
Received: from [127.0.0.1] ([172.190.94.217])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm56860436d6.25.2026.12.21.07.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:40:50 -0800 (PST)
Message-Id: <pull.2307.v4.git.1797867650002.gitgitgadget@gmail.com>
In-Reply-To: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
From: "Julia Evans via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 15:40:49 +0000
Subject: [PATCH v4] doc: add tutorial on branches for beginners
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Julia Evans <julia@jvns.ca>,
    Julia Evans <julia@jvns.ca>

From: Julia Evans <julia@jvns.ca>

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

Co-Authored-By: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
Signed-off-by: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
Signed-off-by: Julia Evans <julia@jvns.ca>
---
    doc: add tutorial on branches for beginners
    
    This was reviewed by 17 test readers who overall said it helped them
    understand branches. We addressed the feedback from the test readers to
    improve it before submitting it here.
    
    I think it would be good to add a little table of contents to
    gittutorial.adoc to match this one's TOC as well. I'm not sure what the
    best way to do that is since my understanding is that rebasing on the
    latest master causes problems.
    
    Changes in v2:
    
     * Use a $ for the commands for consistency (thanks to Junio)
     * Add more details in the example workflows to make sure they make
       sense logically (thanks to Junio)
     * Make sure the characters are alphabetized in the section order and in
       sentences. Rename Emilia -> Anita, Abdul -> Bruno, Betsy -> Carmen,
       Carmen and Daniela -> Daniela and Emilia. Keep the genders the same
       so we don't have to change all the pronouns. (thanks to Junio)
     * Deal with the poorly structured sections that Ben pointed at the end
       as follows:
       * Add a summary at the beginning to explain the overall structure
       * Move "3 ways to think about a branch" to the middle, right after
         creating the branch we're using as an example
       * Move the merge conflicts section to a note at the end of Step 13
       * Rename some of the headings to more clearly explain the structure
         (around "the step by step tutorial" and "Examples of using branches
         to collaborate")
     * Delete the "We normally start from main because if you create a
       branch called two..." explanation and instead just say that we want
       to keep branches independent (thanks to Ben)
     * One test reader said that in "3 ways to think about a branch", it was
       confusing to them than #1 and #3 were the same (just one commit). Add
       an extra commit to the add-fruits branch so that the branch has 2
       commits, to make it more clear what a branch with multiple commits on
       it looks like.
    
    Changes in v3:
    
     * Rebased on master & updated gittutorial.adoc to include a table of
       contents for the series that mentions the branches tutorial
    
    I didn't include the syntax git switch -c <new-branch> origin because I
    think it would be more confusing.
    
    Note: I used this script
    https://gist.github.com/jvns/bcd36fdd42952b9ec9a67ec139dba13e to create
    the example repository used in this document and to copy and paste the
    example output from. Not sure if we should store the contents of that
    script somewhere: it's very annoying to update the examples without it.
    I also realized there's an issue with that script where, because it
    hardcodes GIT_COMMITTER_DATE, all the commits happen at the same time,
    which makes the order of git log a bit weird. I manually adjusted Step
    12 to account for that.
    
    Changes in v4:
    
     * Replace the commit message with Junio's suggested message
     * Various typos and minor wording changes (thanks to Junio)
     * Use git init --initial-branch=main since we're not assuming the
       reader has read gittutorial, and explain how to rename the branch if
       you accidentally ended up with a branch called master (thanks to
       Junio)
     * Be more consistent about the commit IDs we use (thanks to Junio)
     * Mention that git branch -D is the more "dangerous" version of git
       branch -d (thanks to Junio)
     * Update the section at the end of gittutorial to point to the branches
       tutorial. It's no longer true that this tutorial doesn't cover
       collaboration so update that as well. (thanks to Junio)

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2307%2Fjvns%2Ftutorial-branches-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2307/jvns/tutorial-branches-v4
Pull-Request: https://github.com/gitgitgadget/git/pull/2307

Range-diff vs v3:

 1:  a219d00429 ! 1:  7cf7f9090e doc: add tutorial on branches for beginners
     @@ Metadata
       ## Commit message ##
          doc: add tutorial on branches for beginners
      
     -    Because Git's branches are so flexible and the meaning of a branch is
     -    only what people assign to it, it's important to talk about some of the
     -    social context about branches. Do this in two ways:
     +    gittutorial(7) introduces commits and 'git push' for beginners, but
     +    leaves out branches, and gittutorial-2(7) has been retired as an
     +    obsolete stub.  Beginners lack a standalone, up-to-date guide
     +    covering basic branch concepts, workflows, and collaboration
     +    patterns.
      
     -    1. Introduce some imaginary characters who are learning branches for the
     -       first time and examples of workflows they might use. Test readers
     -       said this was helpful because it helped them see different ways
     -       they might use branches.
     -    2. Explain the importance of a "main" or "master" branch in many
     -       projects, and give a few examples of how projects might use it.
     +    Add Documentation/gittutorial-branches.adoc as Part 2 of the
     +    beginner tutorial series, cross-link it with
     +    Documentation/gittutorial.adoc, and register it in the
     +    documentation build and command list so "git help -g" and "git
     +    help tutorial-branches" find it.
      
     -    On `git log`:
     -
     -    - Use the output of `git log --graph` to visualize branches instead of
     -      a more abstract ASCII diagram, since it serves a double purpose of
     -      teaching people how to read `git log`'s output.
     -      But also mention that folks may prefer to use a GUI to visualize
     -      branches.
     -    - Include two sections to explain the output of `git log`, since several
     -      test readers found it very hard to understand. In that explanation,
     -      only explain `HEAD` fairly briefly and instead keep the focus on the
     -      idea of a "current branch", since that's the term Git's UI normally
     -      uses.
     -
     -    On the conceptual introduction at the beginning:
     -
     -    - One of the biggest issues with explaining branches is that there are 3
     -      ways in Git to think of branches and it's not straightforward to
     -      explain how to reconcile them:
     -      1. just the commits that "branch off"
     -      2. the latest commit on the branch
     -      3. the full history since the beginning of time
     -      Handle this by starting with the "tree" metaphor where branches
     -      "branch off" a central trunk (way 1), since this makes sense with how
     -      people actually want to use branches. Point out some issues with the
     -      tree metaphor and talk about how it relates to the way Git represents
     -      branches (way 2).
     -    - Avoid using computer science jargon, because it's a major barrier to
     -      folks without a CS background. It's not useful or realistic to teach
     -      most beginners the term "directed acyclic graph" just so they can
     -      learn branches. Mention the term "directed acyclic graph" briefly in a
     -      note for folks who are already familiar with that term and link folks
     -      to the data model if they'd like more information.
     -    - Include some basic facts about commits. Folks seemed to find this
     -      helpful, one person said they didn't realize it would be so hard to
     -      change their email address later.
     -
     -    To keep it readable:
     -    - Don't assume that the reader has read `gittutorial`, and instead
     -      refer back to it explicitly if it's relevant.
     -    - Always include the output for every command. Test readers said
     -      this was helpful.
     -
     -    Other choices about material that is/isn't included:
     -
     -    - `git-prompt.sh` (yes): Mention how important it is to be aware
     -      what branch you're on, and suggest using `git-prompt.sh`. Link to
     -      git-prompt.sh on GitHub since several test readers couldn't find it on
     -      their machine. The test readers liked this.
     -    - fast-forward merges (yes): Explain the difference between a fast-forward
     -      merge and a merge commit by giving examples of what each one looks
     -      like.
     -    - upstreams/rebase (no): Don't explain what an upstream is or introduce
     -      rebase, since we're already introducing a lot of concepts. Instead
     -      include a "Where to learn more" section with some pointers to where to
     -      continue learning.
     -    - GUIs (yes): Some readers wanted a suggestion for what GUI to use. It's
     -      very hard to suggest an appropriate GUI because there are so many and
     -      so many of them are not open source, but give a couple of suggestions
     -      of open source tools that seem to be popular with the community. Also
     -      mention that many non-open-source IDEs have built-in Git integrations
     -      for folks who are already using those tools who might not be aware,
     -      since they're a popular way to use Git.
     +    Design choices in the new tutorial include introducing four
     +    illustrative user scenarios and the role of the 'main' branch to
     +    supply social context, teaching 'git log --graph' alongside a brief
     +    explanation of 'HEAD' and "current branch", reconciling the tree
     +    metaphor with how Git stores branch refs while avoiding CS jargon
     +    outside a note on directed acyclic graphs, and keeping the guide
     +    readable without assuming the reader completed gittutorial(7)
     +    first (while deferring upstreams and rebase to "Where to learn
     +    more").
      
          Co-Authored-By: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
          Signed-off-by: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
     @@ Documentation/gittutorial-branches.adoc (new)
      +DESCRIPTION
      +-----------
      +
     -+This is part of series introducing Git for beginners:
     ++This is part of a series introducing Git for beginners:
      +
      +- Part 1 (linkgit:gittutorial[7]): Introduction to commits and `git push`
      +- Part 2 (this document): Introduction to branches
     @@ Documentation/gittutorial-branches.adoc (new)
      +examples at the end of how this might change if you're using Git to
      +collaborate, like one of the example users at the beginning.
      +
     -+Step 1: Create an empty repository with two commits
     -+---------------------------------------------------
     ++Step 1: Create a new repository with two commits
     ++------------------------------------------------
      +
      +Before we start working with branches, we need a Git repository to work
      +with.
     @@ Documentation/gittutorial-branches.adoc (new)
      +----
      +$ mkdir myproject
      +$ cd myproject
     -+$ git init
     ++$ git init --initial-branch=main
      +----
      +
      +Then open your text editor and create a file called `README.md`, with
     @@ Documentation/gittutorial-branches.adoc (new)
      +Next, edit README.md and make another commit, like this:
      +
      +----
     -+$ git commit -am "Update README.md"
     ++$ git commit -a -m "Update README.md"
      +----
      +
     -+`git commit -am` commits the current version of all files that Git is
     ++`git commit -a` commits the current version of all files that Git is
      +tracking.
      +
      +Now we're set up and we can start creating branches.
     @@ Documentation/gittutorial-branches.adoc (new)
      +
      +----
      +$ git status
     -+
      +On branch main
      +----
      +
     ++If you see `On branch master` here, you can run `git branch -m master main`
     ++to rename your branch to match the tutorial better.
     ++
      +Step 3: Look at the commits on your current branch
      +--------------------------------------------------
      +
     @@ Documentation/gittutorial-branches.adoc (new)
      +Now make a third commit, by editing `README.md` again, and running this command:
      +
      +----
     -+$ git commit -am "Another update to README.md"
     ++$ git commit -a -m "Another update to README.md"
      +----
      +
      +Now run `git log --oneline` again to see how our branch looks now.
     @@ Documentation/gittutorial-branches.adoc (new)
      +This command:
      +
      +1. Updates the files in your working directory to match the `main` branch.
     -+   For example, if `main` is at the commit `aa33bb`, then `git switch main`
     -+   will give you the files from the commit `aa33bb`.
     ++   For example, if `main` is at the commit `37634fd`, then `git switch main`
     ++   will give you the files from the commit `37634fd`.
      +2. Sets your current branch to `main`, so that any new commits
      +   you make will be on that branch
      +
     @@ Documentation/gittutorial-branches.adoc (new)
      +$ git branch -D rewrite-chapter-5
      +----
      +
     ++`git branch -D` is a more dangerous command than `git branch -d` which
     ++we introduced earlier: it will delete the branch even if it hasn't been
     ++merged. It can be annoying to get those commits back later, though it is
     ++possible with linkgit:git-reflog[1].
     ++
      +Example: Bruno the open source contributor
      +------------------------------------------
      +
     @@ Documentation/gittutorial.adoc: gittutorial - Introduction to Git for beginners
       Git is a program that lets you collaborate with others on code, back up
       your code, roll back to an earlier version of your project, track how
       your project has changed over time, and much more.
     +@@ Documentation/gittutorial.adoc: Then <<step_14,Step 14>> should work.
     + More useful Git commands
     + ------------------------
     + 
     +-We're not going to cover collaboration at all in this tutorial, but here are a
     +-few more commands that might be useful when using Git on your own:
     ++To learn more about how to collaborate with Git, see
     ++linkgit:gittutorial-branches[7] (`git help tutorial-branches`).
     ++
     ++Here are a few more commands that might be useful when using Git on your own:
     + 
     + * To download a Git repository to use on your computer you can run
     +   `git clone https://example.com/some/repo` (linkgit:git-clone[1]).
      
       ## Documentation/meson.build ##
      @@ Documentation/meson.build: manpages = {


 Documentation/Makefile                  |   1 +
 Documentation/gittutorial-branches.adoc | 971 ++++++++++++++++++++++++
 Documentation/gittutorial.adoc          |  11 +-
 Documentation/meson.build               |   1 +
 command-list.txt                        |   1 +
 5 files changed, 983 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/gittutorial-branches.adoc

diff --git a/Documentation/Makefile b/Documentation/Makefile
index 11208591d0..8d73320d78 100644
--- a/Documentation/Makefile
+++ b/Documentation/Makefile
@@ -66,6 +66,7 @@ MAN7_TXT += gitrevisions.adoc
 MAN7_TXT += gitsecurityboundary.adoc
 MAN7_TXT += gitsubmodules.adoc
 MAN7_TXT += gittutorial-2.adoc
+MAN7_TXT += gittutorial-branches.adoc
 MAN7_TXT += gittutorial.adoc
 MAN7_TXT += gitworkflows.adoc
 
diff --git a/Documentation/gittutorial-branches.adoc b/Documentation/gittutorial-branches.adoc
new file mode 100644
index 0000000000..ef24e8e280
--- /dev/null
+++ b/Documentation/gittutorial-branches.adoc
@@ -0,0 +1,971 @@
+gittutorial-branches(7)
+=======================
+
+NAME
+----
+gittutorial-branches - How to use branches
+
+DESCRIPTION
+-----------
+
+This is part of a series introducing Git for beginners:
+
+- Part 1 (linkgit:gittutorial[7]): Introduction to commits and `git push`
+- Part 2 (this document): Introduction to branches
+
+This tutorial contains:
+
+1. <<intro,An introduction to branches>>
+2. <<tutorial,A step-by-step practical tutorial>>
+3. <<workflows,Example collaboration workflows>>
+4. <<tip,Tips, GUI tools, and where to learn more>>
+
+
+Meet some example Git users
+---------------------------
+
+To start, we're going to introduce a few imaginary people who are learning
+to use Git branches for the first time. This is because people use
+branches differently in different situations, so it might be useful for
+you to think about which is closest to your situation.
+
+1. Anita is using Git on her own to write her PhD thesis with LaTeX.
+2. Bruno is making his first contribution to Python, a large open
+   source project.
+3. Carmen is a Go developer for a social media website which has 100
+   other software developers. All of her changes need to be reviewed by a
+   coworker before they're released.
+4. Daniela and Emilia are building a website for their local cat
+   shelter. They're the only two people on the project.
+
+[[intro]]
+Why use branches?
+-----------------
+
+Branches are a tool to organize your work and collaborate. For example,
+if you're working on a website, you might be working on multiple
+unrelated changes at the same time, like:
+
+* an update to the FAQ
+* making the website faster
+* adding a translation into Bengali
+
+With branches, you can work on each change at its own pace without them
+interfering with each other.
+
+The "tree" mental model of branches
+-----------------------------------
+
+A useful mental model for Git branches is a tree where the "trunk"
+is the main branch, and there are other branches branching "off" of
+main.
+
+Each of the branches branching off has only a few commits of their own.
+When you finish working on a branch, you can merge its commits back into
+the main branch. This is where the metaphor starts to break down: in a
+real tree, branches that branch off from the trunk don't merge back in
+later, but in Git they can.
+
+For example, here's an ASCII art diagram of a Git repository. The most
+recent commits are at the top. The main branch is in the center and the
+others come off the sides.
+
+---------
+  \ |
+   \| /
+    |/
+    |
+    |
+    |
+---------
+
+This mental model doesn't represent every single thing you can do with
+Git branches, but you can go a long way with it.
+
+[NOTE]
+When the Git documentation uses the word "tree", it means something more
+like "directory tree of files", which is a completely different concept.
+If you want some jargon: the computer science term for "a tree where the
+branches can come back together" is "directed acyclic graph".
+
+The main branch
+---------------
+
+When you run `git init`, Git creates a default branch. Usually this is
+called `main` or `master`. Git mostly doesn't treat this branch in any
+special way (you could even delete that branch if you really want!),
+but for most people using Git this branch does have a special meaning.
+For example:
+
+* In an open source project like Python, the "main" branch might have
+  changes that the maintainers have approved to be in a future release
+* A website's "main" branch might be deployed to the server every time
+  it's updated
+* A PhD student's "main" branch might have the latest version of their
+  PhD thesis
+
+When joining a new project, it's important to understand how that
+project uses its main branch.
+
+In this tutorial we'll call this branch `main`.
+
+Some important facts about Git commits
+--------------------------------------
+
+Before explaining how branches work, here are some important facts about
+Git commits.
+
+**Every commit has an ID**. The ID is made of the numbers 0-9 and letters
+a-f, for example `501584c1bf29ab88e815c09ffb99c887da81241c`. You can
+find the current commit's ID by running `git log`: it's on the first
+line. In this tutorial you're going to see a lot of "short" commit IDs
+(for example `501584c`), which are the first 7 characters or so of the
+commit ID.
+
+**Commits never change**. If you have a commit ID, then the files,
+author, and history of that commit with that ID will never change in any
+way. This is one of Git's biggest strengths, but it also has drawbacks.
+It guarantees that if you have a commit's ID then you can always get
+back its exact contents, but it also makes it difficult to change old
+commits. For example, if someone changes their email address and wants
+to update it on their old commits, it can be very disruptive. You'd need
+to replace all the old commits with new commits with a different email
+address.
+
+**Every commit has a parent** (except the first commit).
+This means that if you have a commit ID, you can follow the pointers to
+the commit's parent(s) to get the whole history of the project up to that
+point.
+
+See linkgit:gitdatamodel[7] for more about how Git represents commits.
+
+
+How Git represents branches
+---------------------------
+
+Even though the way people think about the "main" branch and other
+branches is quite different (one is the "trunk", the others "branch off"
+of main), Git represents all branches in the same way.
+
+Git stores branches as a name and a commit ID. They're stored in the
+`.git` directory in your local Git repository, for example:
+
+----
+main: 37634fd
+add-fruits: cd4bb48
+----
+
+At first, this might seem totally unrelated to the "tree" mental model
+we talked about before. But because every commit has a reference to its
+parent, Git can follow the links from a commit to its parent to get the
+structure (the "tree") of the whole repository.
+
+For example, in this ASCII diagram, the commit below a commit is its
+parent:
+
+-------
+  * cd4bb48 (latest 'add-fruits' commit) Add fruit list
+ /
+* 37634fd (latest 'main' commit) Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+-------
+
+Branches are very cheap to create: when you create a new branch, Git
+just needs to store one commit ID. But this also means that we don't
+always know the history of how a branch evolved over time. For example
+`Another update to README.md` could originally have been created on a
+different branch that was deleted after merging it into `main`.
+
+[[tutorial]]
+Step-by-step tutorial
+---------------------
+
+Now let's talk about how to actually use branches.
+
+This tutorial is from the point of view of someone who's using branches
+to organize their own work, because it's simpler. There are some
+examples at the end of how this might change if you're using Git to
+collaborate, like one of the example users at the beginning.
+
+Step 1: Create a new repository with two commits
+------------------------------------------------
+
+Before we start working with branches, we need a Git repository to work
+with.
+
+First, create an empty directory, move into it, and start a new Git repository:
+
+----
+$ mkdir myproject
+$ cd myproject
+$ git init --initial-branch=main
+----
+
+Then open your text editor and create a file called `README.md`, with
+these contents:
+
+-----
+This is an example file.
+It has two lines.
+-----
+
+Then add the file and commit it, by running these commands:
+
+----
+$ git add README.md
+$ git commit -m "Initial commit"
+----
+
+Next, edit README.md and make another commit, like this:
+
+----
+$ git commit -a -m "Update README.md"
+----
+
+`git commit -a` commits the current version of all files that Git is
+tracking.
+
+Now we're set up and we can start creating branches.
+
+Step 2: Find your current branch
+--------------------------------
+
+In Git, you normally have a "current branch". You can see your current
+branch by running `git status`. It's usually on the first line, like this:
+
+----
+$ git status
+On branch main
+----
+
+If you see `On branch master` here, you can run `git branch -m master main`
+to rename your branch to match the tutorial better.
+
+Step 3: Look at the commits on your current branch
+--------------------------------------------------
+
+Run this command to get a list of all commits on your current
+branch.
+
+
+----
+$ git log --oneline
+----
+
+The output should look something like this, though with
+different commit IDs:
+
+----
+e9c0b17 (HEAD -> main) Update README.md
+2e018a5 Initial commit
+----
+
+In this tutorial, we're going to use `git log --oneline` over and over
+again to visualize our branch. If you have a Git GUI installed, its
+visualization might be easier to read.
+See <<guis,GUI tools>> for a list of GUIs.
+
+[[read_oneline]]
+How to read `git log --oneline`'s output
+----------------------------------------
+
+In `git log`'s output, the latest commit is at the top.
+Here's an example of what the output might look like:
+
+----
+e9c0b17 (HEAD -> main) Update README.md
+2e018a5 Initial commit
+----
+
+Each line has 3 parts:
+
+1. The commit ID (like `e9c0b17`)
+2. Optional extra info (like `(HEAD -> main)`). Git calls this a "decoration".
+3. The commit message (like `Update README.md`)
+
+We're only going to talk about 2 kinds of decorations here:
+`(main)` and `(HEAD -> main)`. Here's how to read each of them:
+
+- `e9c0b17 (main)` means that `e9c0b17` is the latest commit
+  on the `main` branch.
+- `e9c0b17 (HEAD -> main)` means that `e9c0b17` is the latest commit on
+  the `main` branch, AND that `main` is the current branch.
+
+[NOTE]
+`HEAD` is a special file in the `.git` directory where Git stores the
+name of your current branch. So you can read `HEAD -> main` as "current
+branch is main".
+
+Step 4: Make another commit
+---------------------------
+
+When you make a new commit, Git updates your current branch to point
+at that commit. Right now, `git log --oneline` looks like this, because
+we've made 2 commits:
+
+----
+e9c0b17 (HEAD -> main) Update README.md
+2e018a5 Initial commit
+----
+
+Now make a third commit, by editing `README.md` again, and running this command:
+
+----
+$ git commit -a -m "Another update to README.md"
+----
+
+Now run `git log --oneline` again to see how our branch looks now.
+
+----
+37634fd (HEAD -> main) Another update to README.md
+e9c0b17 Update README.md
+2e018a5 Initial commit
+----
+
+This shows us that the latest commit on the `main` branch is now
+"Another update to README.md".
+
+Step 5: Create a branch
+-----------------------
+
+Here's how to create a new branch and make a commit on it. We're going
+to create a branch called `add-fruits` that adds a list of fruits.
+
+First, create the branch and switch to it, by running this command:
+
+----
+$ git switch -c add-fruits
+----
+
+The `-c` flag stands for "create". You should see the output:
+
+----
+Switched to a new branch 'add-fruits'
+----
+
+Now, in your text editor, create a new file called `fruits.txt` with
+some fruits in it. Then add it and commit, like this:
+
+----
+$ git add fruits.txt
+$ git commit -m "Add fruit list"
+----
+
+Now edit `fruits.txt` again and commit it again, so that we can see what
+it looks like when you make 2 commits on a branch.
+
+----
+$ git add fruits.txt
+$ git commit -m "Update fruit list"
+----
+
+Run `git log --oneline` again to get a list of all the commits on the
+current branch.
+
+----
+36d0cbf (HEAD -> add-fruits) Update fruit list
+cd4bb48 Add fruit list
+37634fd (main) Another update to README.md
+e9c0b17 Update README.md
+2e018a5 Initial commit
+----
+
+See <<read_oneline,How to read `git log --oneline`'s output>> above for
+an explanation of how to interpret this output.
+
+To summarize, this tells us that there have been 2 commits
+("Add fruit list" and "Update fruit list") since our `add-fruits` branch
+split off from the `main` branch.
+
+3 ways to think about a branch
+------------------------------
+
+In Git there are always 3 ways to think about a branch, and different
+commands will treat a branch in different ways. For example, let's look
+at the 3 ways to think about this `add-fruits` branch.
+
+-----
+* 36d0cbf (HEAD -> add-fruits) Update fruit list
+* cd4bb48 Add fruit list
+* 37634fd (main) Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+-----
+
+We can think of the `add-fruits` branch as:
+
+1. Just the 2 commits that "branched off" of the `main` branch
+   (`cd4bb48` and `36d0cbf`).
+2. The full history of the branch since the beginning of the repository,
+   including all the commits on `main` (5 commits in this case).
+   For example, `git log add-fruits` will show you the full history.
+3. Just the latest commit on that branch (`36d0cbf`).
+   For example, `git show add-fruits` will show you the latest commit.
+
+Step 6: Get a list of all branches
+----------------------------------
+
+You can get a list of all branches by running this command:
+
+----
+$ git branch
+----
+
+The output should look like this:
+
+----
+* add-fruits
+  main
+----
+
+This says that you have 2 branches (`main` and `add-fruits`). The one
+with the `*` next to it is the current branch.
+
+Step 7: Switch branches
+-----------------------
+
+Change your current branch to `main` by running:
+
+----
+$ git switch main
+----
+
+This command:
+
+1. Updates the files in your working directory to match the `main` branch.
+   For example, if `main` is at the commit `37634fd`, then `git switch main`
+   will give you the files from the commit `37634fd`.
+2. Sets your current branch to `main`, so that any new commits
+   you make will be on that branch
+
+
+Run `ls`. You should see that the new `fruits.txt` file you created is gone:
+
+-----
+$ git switch main
+$ ls
+README.md
+-----
+
+Of course, `fruits.txt` is not actually gone: it's stored in the `.git`
+directory and we can switch back to the `add-fruits` branch to get it
+back.
+
+Run `git switch add-fruits` to switch back to the `add-fruits`
+branch, and run `ls` again. The `fruits.txt` file should reappear:
+
+-----
+$ git switch add-fruits
+$ ls
+fruits.txt
+README.md
+-----
+
+[NOTE]
+Older Git tutorials used `git checkout` to switch branches.
+`git switch` is a newer command which is easier to learn because it
+only has one job.
+
+Step 8: Create another branch
+-----------------------------
+
+Now create a second branch called `add-animals`. We're creating two
+branches to show what the process of working on multiple changes at the
+same time looks like.
+
+You'll usually want to start all new branches from the `main` branch
+to keep your branches independent from each other. Right now
+we're on the `add-fruits` branch, so we need to switch back to the
+`main` branch:
+
+-----
+$ git switch main
+-----
+
+Then create a branch called `add-animals`.
+
+-----
+$ git switch -c add-animals
+-----
+
+Now create a file named `animals.txt` with some animal names in it, add
+it, and commit it.
+
+-----
+$ git add animals.txt
+$ git commit -m "Add animal list"
+-----
+
+Step 9: Look at our branches and commits
+----------------------------------------
+
+In Git it's extremely useful to be able to visualize your branches.
+There are many GUIs built by the community which can do this, but in
+this tutorial we're going to use the command line because it's the only
+interface we can guarantee everyone reading the tutorial has.
+
+Run this command to show all branches and commits:
+
+-----
+$ git log --oneline --graph --all
+-----
+
+The output should look like this:
+
+-----
+* 1ceb7b4 (HEAD -> add-animals) Add animal list
+| * 36d0cbf (add-fruits) Update fruit list
+| * cd4bb48 Add fruit list
+|/
+* 37634fd (main) Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+-----
+
+How to read `git log --graph`'s output
+--------------------------------------
+
+`git log --oneline --graph --all` prints out a text-based visualization
+of all your Git branches and their history.
+
+This isn't the best visualization, but to use branches well you need
+some way to get this information, and it's the only visualization the
+command line Git interface has. Almost every Git GUI will have another
+visualization you can use.
+
+Here's some example output:
+
+-----
+* 1ceb7b4 (HEAD -> add-animals) Add animal list
+| * 36d0cbf (add-fruits) Update fruit list
+| * cd4bb48 Add fruit list
+|/
+* 37634fd (main) Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+-----
+
+How to read this:
+
+* Every `*` is a commit
+* As usual with `git log`, the latest commit is at the top
+* The `|` and `/` are ASCII art lines that Git uses to show
+  what the parents of a commit are. Here they're showing that `37634fd`
+  is the parent of both `cd4bb48` and `1ceb7b4`.
+
+See <<read_oneline,How to read `git log --oneline`'s output>> above for
+how to read the decorations like `(main)` or `(HEAD -> add-animals)`.
+
+Overall this shows that the `add-animals` branch has added 1 commit and
+`add-fruits` has added 2 commits since they split off from the `main`
+branch.
+
+Step 10: Merge the `add-animals` branch into `main`
+---------------------------------------------------
+
+Now imagine that you're done with your work on the `add-animals` branch, and
+you're ready to bring that work onto your `main` branch.
+
+Right now `add-animals` is one commit "ahead" of the `main` branch.
+To bring all the work in `add-animals` into `main`, we can just move
+`main` forward to match the `add-animals` branch.
+
+This is the simplest possible situation when trying to bring the work
+from one branch into another branch, and Git calls it a **fast-forward
+merge**.
+
+Merge `add-animals` into the main branch by running these two commands:
+
+----
+$ git switch main
+$ git merge add-animals
+----
+
+The output should look like this:
+
+----
+Updating 37634fd..1ceb7b4
+Fast-forward
+ animals.txt | 1 +
+ 1 file changed, 1 insertion(+)
+ create mode 100644 animals.txt
+----
+
+The `Fast-forward` output means that this was a fast-forward merge.
+
+Step 11: Delete the `add-animals` branch
+----------------------------------------
+
+Now that you've integrated the `add-animals` branch into `main`, you can
+safely delete it. Delete the branch by running this command. `-d` stands
+for "delete":
+
+-----
+$ git branch -d add-animals
+-----
+
+Running this is safe: it'll refuse to delete any branch that hasn't
+already been integrated into the current branch.
+
+It's useful to delete branches after they've been merged because it
+stops them from cluttering up your branch list (from `git branch`).
+
+Step 12: Look at our branches and commits again
+-----------------------------------------------
+
+Now that we've made some changes, run this command to show all branches
+and commits again:
+
+-----
+$ git log --oneline --graph --all
+-----
+
+The output should look like this:
+
+-----
+* 1ceb7b4 (HEAD -> main) Add animal list
+| * 36d0cbf (add-fruits) Update fruit list
+| * cd4bb48 Add fruit list
+|/
+* 37634fd Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+-----
+
+Step 13: Merge the `add-fruits` branch into `main`
+--------------------------------------------------
+
+The output from the last step shows that we still have an `add-fruits`
+branch that's branched off a previous version of the `main` branch.
+
+In this situation where `main` and `add-fruits` both have new commits,
+we say that the two branches have "diverged". Having diverged branches
+is very common when working together on a team, because usually on a
+large team many people are making commits at the same time.
+
+If two branches have diverged, you still use the command `git merge`
+to combine them, but it does something different from our previous merge
+in Step 10.
+
+Now run `git merge` to see what happens:
+
+----
+$ git merge --no-edit add-fruits
+----
+
+The `--no-edit` option tells `git merge` to use the default commit
+message. Normally `git merge` will open a text editor to ask you to
+write a commit message, but we're skipping that step here.
+
+You should see the output:
+
+----
+Merge made by the 'ort' strategy.
+ fruits.txt | 1 +
+ 1 file changed, 1 insertion(+)
+ create mode 100644 fruits.txt
+----
+
+Once the branch is merged, delete it by running:
+
+----
+$ git branch -d add-fruits
+----
+
+To see what `git merge` did, run `git log --oneline --graph` again.
+
+----
+*   576d053 (HEAD -> main) Merge branch 'add-fruits'
+|\
+| * 36d0cbf Update fruit list
+| * cd4bb48 Add fruit list
+* | 1ceb7b4 Add animal list
+|/
+* 37634fd Another update to README.md
+* e9c0b17 Update README.md
+* 2e018a5 Initial commit
+----
+
+Here you can see that it created a new commit `576d053`. This commit
+looks different from the other commits because it has two parents:
+`36d0cbf` ("Update fruit list") and `1ceb7b4` ("Add animal list"). This kind
+of commit with two parents is called a "merge commit".
+
+[NOTE]
+If you merge two branches which both edited the same lines of the
+same files, Git will ask you to decide how to handle it. This is
+called a "merge conflict". See linkgit:gitmergeconflicts[7]
+(`git help mergeconflicts`) for a guide to handling merge conflicts.
+
+[[workflows]]
+Examples of using branches to collaborate
+-----------------------------------------
+
+There are lots of ways to use branches to collaborate with other people.
+We don't have space for a full guide to collaborating with Git here, but
+we'll give a quick introduction to `git pull` and examples of
+how each of our characters from the beginning might use branches.
+
+In these examples we're going to use `git push`, `git pull`, `git
+clone`, and `git remote add`. For a basic introduction to `git push` and
+`git remote add`, see Step 14 of linkgit:gittutorial[7].
+
+Intro to `git pull`
+-------------------
+
+Here's the simplest way to use `git pull`.
+
+When you use `git clone` to clone a repository, it checks out a branch
+by default. The branch it checks out is usually the "main" branch.
+This is the one exception to "Git mostly doesn't treat the main branch
+in any special way". Technically the repository's owner can set the
+default branch to anything, but normally they'll set it to the main
+branch.
+
+-------
+$ git clone https://example.com/example.git
+-------
+
+After cloning a repository, you can run `git pull` while on the main
+branch to update it with the latest version, like this:
+
+-------
+$ git switch main
+$ git pull
+-------
+
+This is all you need to know about `git pull` to understand these
+examples.
+
+Example: Anita the PhD student
+------------------------------
+
+Anita is writing her PhD thesis. She follows the steps from
+linkgit:gittutorial[7] to set up a Git repository on the Internet so
+that she can back up her work.
+
+To back up her work after making a commit, she runs:
+
+----
+$ git push origin main
+----
+
+Sometimes, she creates a branch to make an experimental change she's not
+sure that she's going to keep, like `rewrite-chapter-5`.
+
+She does this by running:
+
+----
+$ git switch -c rewrite-chapter-5
+----
+
+Then she makes an experimental change, like rewriting Chapter 5 and commits it.
+If she decides that the change should be merged, she merges
+it into `main` like this:
+
+----
+$ git switch main
+$ git merge rewrite-chapter-5
+----
+
+Or if she decides the rewrite of chapter 5 was a bad idea, she can
+switch back to `main` and delete the branch:
+
+----
+$ git switch main
+$ git branch -D rewrite-chapter-5
+----
+
+`git branch -D` is a more dangerous command than `git branch -d` which
+we introduced earlier: it will delete the branch even if it hasn't been
+merged. It can be annoying to get those commits back later, though it is
+possible with linkgit:git-reflog[1].
+
+Example: Bruno the open source contributor
+------------------------------------------
+
+Bruno is contributing to an open source project for the first time.
+
+First, he finds the official Git repository for the project and clones
+it, like this:
+
+----
+$ git clone https://example.com/project/project
+----
+
+He doesn't have permission to push changes directly to that
+project, so he creates his own copy of the repository at
+https://example.com/bruno/project.
+
+Then he adds that repository as a second remote, like this:
+
+----
+$ git remote add bruno https://example.com/bruno/project
+----
+
+Before starting work on his branch, he makes sure that he has the
+latest version of the `main` branch using `git pull`, like this:
+
+----
+$ git switch main
+$ git pull
+----
+
+Then he creates a new branch, like this:
+
+----
+$ git switch -c new-feature
+----
+
+Once he's done with his branch, he pushes the branch to his Git
+repository, like this:
+
+----
+$ git push bruno new-feature
+----
+
+Then he goes through the open source project's process to submit his
+branch for review.
+
+Example: Carmen the corporate employee
+--------------------------------------
+
+On her first day of work, she clones the company's Git repository by
+running:
+
+----
+$ git clone git@example.com:company/project
+----
+
+She has access to push new branches to this repository with her work,
+but their system doesn't allow pushing to the `main` branch directly.
+
+Before starting work on her new feature, she makes sure that she has the
+latest version of the `main` branch using `git pull`, like this:
+
+----
+$ git switch main
+$ git pull
+----
+
+Then she creates a new branch, like this:
+
+----
+$ git switch -c new-feature
+----
+
+Once she's done with her branch, she pushes the branch to the company
+Git repository, like this:
+
+----
+$ git push origin new-feature
+----
+
+Then she goes through her company's process for getting branches merged.
+
+Example: Daniela and Emilia with the cat shelter website
+--------------------------------------------------------
+
+Daniela and Emilia create a Git repository for their cat shelter website.
+
+They both clone it onto their computer like this:
+
+----
+$ git clone git@example.com:cat-shelter/kitties.git
+----
+
+They decide to work together by just pushing all of their commits to the
+`main` branch, without using any other branches.
+
+When Emilia wants to do work, she first runs `git pull` on the main
+branch, like this:
+
+----
+$ git pull
+----
+
+She also checks in with Daniela to make sure they won't be working on
+the same files. Then she works on her changes and commits them.
+Then, before pushing her changes, she runs this command to merge any
+changes Daniela has made.
+
+----
+$ git pull --no-rebase
+----
+
+We don't have space for a full introduction to linkgit:git-pull[1]
+here, but `git pull` fetches Daniela's changes and merges them into the
+current branch. The `--no-rebase` flag tells Git to use `git merge` to
+do the merge.
+
+Then she pushes her changes with:
+
+----
+$ git push
+----
+
+[[tip]]
+Tip: put your current branch in your shell prompt
+-------------------------------------------------
+
+Accidentally doing a Git operation on the wrong branch can be really
+annoying to undo. Because of this, it's extremely useful in Git to
+always know what your current branch is.
+
+To help with this, Git comes with a shell script called `git-prompt.sh`
+that has instructions for how to make sure your current Git branch is
+always in your shell prompt. If it's not already on your machine, you can
+find it in the https://github.com/git/git/blob/master/contrib/completion/git-prompt.sh[official Git repository here].
+There are also many shell plugins to do this.
+
+For example, if you're on the `main` branch, this can make your shell
+prompt look like this:
+
+----
+[user@host myproject (main)]$
+----
+
+[[guis]]
+GUI tools
+---------
+
+Here are a few open source GUI tools. All of them work on Linux, Mac,
+and Windows unless otherwise mentioned:
+
+- `gitk` and `git gui` both come with Git. `git gui` focuses on making
+  commits and `gitk` visualizes the project's history.
+  See linkgit:gitk[1] and linkgit:git-gui[1] for more info, and
+  https://git-scm.com/install/ for install instructions.
+- TortoiseGit (https://tortoisegit.org/) for Windows
+- GitUp (https://gitup.co/) for Mac
+
+Interactive terminal UIs:
+
+- LazyGit (https://github.com/jesseduffield/lazygit)
+- tig (https://jonas.github.io/tig/)
+
+Many text editors have Git integrations, for example:
+
+- Magit (https://magit.vc/) for Emacs
+- Fugitive (https://github.com/tpope/vim-fugitive) for Vim
+- Many IDEs (VS Code, Eclipse, JetBrains, etc) have built-in Git
+  integrations. This can be a good option if you're already using one
+  of them.
+
+Where to learn more
+-------------------
+
+- When merging two branches, there can be a conflict if both sides
+  edited the same lines of a file. linkgit:gitmergeconflicts[7]
+  (or `git help mergeconflicts`) is a guide to handling merge conflicts.
+- The UPSTREAM BRANCHES section in linkgit:git-pull[1] explains how to
+  configure where `git push` or `git pull` will push or pull from.
+- Some teams prefer to use linkgit:git-rebase[1] and a fast-forward
+  merge to combine branches instead of using merge commits.
+- linkgit:gitdatamodel[7] explains how Git represents branches and
+  commits.
+
+GIT
+---
+Part of the linkgit:git[1] suite
diff --git a/Documentation/gittutorial.adoc b/Documentation/gittutorial.adoc
index 18b2d28d84..53a041acba 100644
--- a/Documentation/gittutorial.adoc
+++ b/Documentation/gittutorial.adoc
@@ -8,6 +8,11 @@ gittutorial - Introduction to Git for beginners
 DESCRIPTION
 -----------
 
+This is part of a series introducing Git for beginners:
+
+- Part 1 (this document): Introduction to commits and `git push`
+- Part 2 (linkgit:gittutorial-branches[7]): Introduction to branches
+
 Git is a program that lets you collaborate with others on code, back up
 your code, roll back to an earlier version of your project, track how
 your project has changed over time, and much more.
@@ -778,8 +783,10 @@ Then <<step_14,Step 14>> should work.
 More useful Git commands
 ------------------------
 
-We're not going to cover collaboration at all in this tutorial, but here are a
-few more commands that might be useful when using Git on your own:
+To learn more about how to collaborate with Git, see
+linkgit:gittutorial-branches[7] (`git help tutorial-branches`).
+
+Here are a few more commands that might be useful when using Git on your own:
 
 * To download a Git repository to use on your computer you can run
   `git clone https://example.com/some/repo` (linkgit:git-clone[1]).
diff --git a/Documentation/meson.build b/Documentation/meson.build
index c7469df1f8..f331e99546 100644
--- a/Documentation/meson.build
+++ b/Documentation/meson.build
@@ -209,6 +209,7 @@ manpages = {
   'gitsecurityboundary.adoc' : 7,
   'gitsubmodules.adoc' : 7,
   'gittutorial-2.adoc' : 7,
+  'gittutorial-branches.adoc' : 7,
   'gittutorial.adoc' : 7,
   'gitworkflows.adoc' : 7,
 }
diff --git a/command-list.txt b/command-list.txt
index bc361aac8c..6f4a6d2de3 100644
--- a/command-list.txt
+++ b/command-list.txt
@@ -246,6 +246,7 @@ gitrevisions                            userinterfaces
 gitsecurityboundary                     guide
 gitsubmodules                           guide
 gittutorial                             guide
+gittutorial-branches                    guide
 gitweb                                  ancillaryinterrogators
 gitworkflows                            guide
 scalar                                  mainporcelain

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
