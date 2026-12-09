Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837348;
	b=mLpuFDrIQLzMSgG70rbl7ZD4fy1+K6xytKYnvgXIybGDHWkBux6qiuqLwBBJlCM9+5kw
	 bWc2OFkgkrpqJmV2LZkXIn/sWyMgVQ7bM4o8OJ1W1EzNrgKxV4GDu3sTAH2qFXCHE/cRb
	 aojds23cvFj+Anoz5dFEjqz1jaaPY5+kJD6y28g3EtFCC6hqYv+QbxS6CNztyORKnAFW5
	 CP1NaVn2YWezvf2M3X27VYpFhrCY8+Bbnaz9cL/yYxPbCHwMPloB2u6We+vHD8dyqJcdt
	 LJvVh9M9CVD1yjMuryYLcCLgokqBmGcUrIRlGiHdJToApmI0gUO//L5MuHD2iuA1FJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=3KwAV8ZAONbbafniBlGfonQzZQ+asanUjg84f0TfIZQ=;
	b=I/Pg8476zOnBEBPtx9vGerHrWTUwyDHsQ35/fGIFrDAofnDmZhSbWewEvNcMyPzfhvS4
	 ke1uUT4mixqJcmtqUfhHAhBxY2CBXe1qMUDb09QI+r+yMj9yeQu62r7FDsu/pvEu+btMq
	 6AN7pcsfPdPMRh8dBCUQKqg1cgCLVQwmz2L3COqdU/cHI8pL/VUrc5zUbCBN3Y7eJTYFZ
	 EGdC7Oxl/pyLBnS6ny7Y8hTvWuQQ3sj8kqmVn2u2uVFAuGEkIoKIOTtbcMDmVSPTgFgCG
	 0aXh7v3RYO2PAkHpK7J9K3vLZK4fBmYoWXYglejiLFr9u8gNRo9wkDOWr9suXlN7MNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D568kj/1";
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B56E606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B56E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D568kj/1
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-490d838b425so581821fac.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837347; x=1797442147; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3KwAV8ZAONbbafniBlGfonQzZQ+asanUjg84f0TfIZQ=;
        b=D568kj/1qvnDcbp9+bNzL7WMr9Qp9Nuea6jUUKU+3xPFvd/RG/GAetuRnhQlVDmoH3
         XSkSQgWk0Mv/cFn9Bl2w83D28EoerIWbckaDAwpSq4Ivr6gjUjhtqE8GCnDizI159qBk
         SoOBO1HA9KhpDJOBIoloZ2YH+0QbM9BRH1CunoHSKNiQ6rHiINeE6b5FQ8Xh45KoTy0m
         ie4lJ6ZEDcN84lewRZXRn5ilJpCk6Z2ALkf1qmhIAVtcUheT8xJvLBoQP8jK86HZEBqD
         RoyndURoL/zFTgW0lV8b5Q7Nr4InRTVag9FWDx9PdTgX7Os9TKQHVWXRsRjN5IOFYa0s
         RJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837347; x=1797442147;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KwAV8ZAONbbafniBlGfonQzZQ+asanUjg84f0TfIZQ=;
        b=f9EAfTeMVA63jFJFmLMl3qHj86K8ATGSsKkQ3ciSlOuwg7/W9/Tb0dmLJ+NgbpRpBe
         Lr+zveZWQejHpoBK4xB7VnEaNRQ79rkIUJhWsWc2/rhuoO3CwDhzw83kXZWFf9+odHJ8
         XenZyIyRl+Q3SsHP+nwL04geFKySjDJTF0GTDuAwueR8riFydAB3hV8yOQpCV73KKpxU
         h8bhqeYP5RI2Ipy8Kw/wf9IrPesxEpUT0jVvj955c1/pOxnO5KYZGyBV2/sbB4Jry77+
         8Fq2Awf2netNWpt/Jg4IspK0z9rIn+/VUnmsJQwbzRFIbYs+1hGxz09XrGRyyYVtUKYZ
         /jLw==
X-Gm-Message-State: AB4q+uGwnv5SJb86dRz/Z1YTK8ypLcpdIWPDNpKmG3+nmAH21uSqM60k
	GWmTziCpkEfhHDN+i7EZF/d+WLGepQyDJJr6Cn3lpxDzPrx3Hu4d6bSCgfIWXA==
X-Gm-Gg: AZFdTZds/buP5FwIjk4rI1aMXoek7w4e2Kv0Kimb0pZjTTZ8NCwpQekFHMamCGCSM4X
	A1LMjtQBJj279+D8cuhyguvs8IbFzYHtRPU35WEKwadh80RWZglq4lFx+8iR6S4JfBOLuyA6PZq
	2SzpcfNrrUZDzc57aaOo63vqqbgmktYysRtHGHx3iq9fA89r4bz+GttVNWS8OQ5USidm8oyoy9U
	Lq1kbFkbMy6qjHd4Ssj8uNRgkyy7r5fep0XJ87ElEVNotV6rYjkUHsYvHWpLVQ3kfxbsOb34l5x
	fcG/3v9hNAupWIx/PTKjQMBnQpEsfyx3O0DVzUkBmXvhqKViQC3nVEGO94bT7OL6zuIi4lED8Wj
	hJ4UBQ7uVGFjYQ2xwrs4WjUII6T5VzMqyKe5FMh78bzWvBd4eZVhbOlHrgXeBtOJBXt/TtLWhSX
	wNPo79ZaQnJR49VgXqVvWjHweliLMSsDFexWewamFaNoR3zPiwa2N627Xt0Fslcv+mbbNMnNWCo
	zRqP4beDXm2lBD6MNMLKUgnaVOk8c+1APY3pOLC5VYVPRAXC+X1z3J974GbowjshQhnQZJQNT2C
	kIQJ06Bll/XXrltPfNkFpQ3mhQbhUki/
X-Received: by 2002:a05:6808:250d:b0:4f7:8bdd:b74 with SMTP id 5614622812f47-57f93f2db08mr2833142b6e.51.1796837346954;
        Wed, 09 Dec 2026 09:29:06 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9600b3cbsm1970564b6e.3.2026.12.09.09.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:05 -0800 (PST)
Message-Id: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:28:55 +0000
Subject: [PATCH v12 0/8] branch: add --delete-integrated and --remove-worktrees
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
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Jasper Mayone <me@jaspermayone.com>,
    Tuomas Ahola <taahol@utu.fi>,
    Harald Nordgren <haraldnordgren@gmail.com>

git branch --delete-merged leaves two kinds of merged branches behind. This
series adds an option for each.

Branches merged on GitHub with "Squash and merge" or "Rebase and merge" are
never deleted, because their tips are not reachable from the upstream. The
new --delete-integrated <pattern> works like --delete-merged and also
deletes such a branch when some upstream commit contains all of its changes,
even if upstream changed the same files in the meantime. It names that
commit in the output:

$ git branch --delete-integrated origin
Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).


Branches checked out in a linked worktree are never deleted either, so
someone who keeps one worktree per topic keeps most of their merged
branches, along with a full checkout of each on disk. The new
--remove-worktrees removes such a worktree and then deletes the branch. A
worktree that git worktree remove would refuse, for example one with
modified files, is kept along with its branch:

$ git branch --remove-worktrees --delete-merged origin
Removed worktree '/src/proj-topic'.
Deleted branch topic (was 1a2b3c4).


--remove-worktrees works with -d, -D, --delete-merged and
--delete-integrated. A branch whose worktree is kept is reported with a
"Skipping" line that names the worktree.

Changes in v12:

 * New commit: --remove-worktrees, with -d, -D, --delete-merged or
   --delete-integrated, removes the linked worktree that has a branch
   checked out and then deletes the branch. A worktree that git worktree
   remove would refuse is kept along with its branch, and so are the main
   worktree, the current one and one in the middle of a rebase or bisect.
 * New commit: a merged branch that is checked out in a worktree is reported
   as Skipping 'topic' (checked out in '<path>'). It used to be skipped
   without a message. Jasper asked for this in review of v2.
 * New commit: --delete-merged and --delete-integrated list the branches
   they delete in name order. The order used to depend on a hash table and
   changed with the set of branches.

Changes in v11:

 * --dry-run with an operation that does not delete branches now names that
   operation in its error, for example --dry-run is not supported for branch
   renaming. It used to say --dry-run can only be used when deleting
   branches.
 * The --dry-run documentation says that other operations do not support it.

Changes in v10:

 * The file merge is now a plain text merge that ignores merge drivers set
   in .gitattributes. With a driver that favors one side, such as union, a
   branch could be deleted although its change was nowhere upstream. This
   also drops the index read added in v6.
 * Fix a branch that replaced a file or a submodule with a directory never
   being found as landed.
 * New commit: --dry-run also works with -d and -D. It is still rejected
   with options that do not delete branches.
 * Print the "Deleted" and "Would delete" messages in delete_branches() from
   one table of templates.
 * Rename branch_opted_out() to opted_out_of_delete_merged().
 * Reword the subject of the --delete-integrated commit to say "rebased or
   squash-merged branches".
 * Add tests for --dry-run, --quiet and branch.<name>.deleteMerged=false
   with --delete-integrated.

Changes in v9:

 * Fix --delete-integrated dying with "unable to read blob object" when a
   path was a submodule at the fork point and both the branch and upstream
   replaced it with different regular files. Such a branch is now kept.
 * Add a test for that case.

Changes in v8:

 * Reword commit messages.

Changes in v7:

 * Added a test that --delete-integrated keeps a branch whose changes did
   not land.
 * Read the index once before the walk in find_landed_commits(), instead of
   for every file merge at every candidate commit.
 * The commit message now says the merge uses this repository's attributes
   from the working tree and the index.

Changes in v6:

 * Read the index before the file merge, so .gitattributes that are only in
   the index are honored too.
 * Renamed the diff_options variables from opt to diffopt.

Changes in v5:

 * git branch -h lists --delete-integrated in the usage lines
 * Giving both --delete-merged and --delete-integrated dies with a short
   "cannot be used together" message instead of the full usage text

Changes in v4:

 * --delete-merged works as it does on master again: it only deletes
   branches whose tip is reachable from their upstream
 * New --delete-integrated <pattern> also deletes branches that were rebase
   or squash merged, including those squashed after upstream changed the
   same files. It replaces --squashed
 * New prep commit lets delete_branches() take a map of where each branch
   landed, so "landed as" is printed there
 * Added Junio's test that --delete-merged keeps a branch when an unrelated
   upstream commit adds an identical file
 * --dry-run works with either option, and the two options can't be combined

Changes in v3:

 * Split into multiple commits, one for rebase merges and one for squash
   merges.
 * By default a branch counts as merged when an upstream commit has its
   exact version of every file it changed. This never reads file contents,
   so it stays cheap in a partial clone. It finds rebase merges, and squash
   merges where upstream left those files alone.
 * Replace --no-squashed with an opt-in --squashed, which also finds
   branches merged after upstream changed the same files by merging those
   files.
 * Add a test for a rebase merge, and check that a squash onto changed files
   is kept without --squashed and deleted with it.

Changes in v2:

 * Diff each upstream commit once and share the result between all branches,
   faster than v1.
 * Fix a branch merged with a merge commit being reported as "landed as" the
   merge when another branch was searched first, and add a test for it. Show
   the topic commit itself in "landed as" for work that arrived through a
   merge.
 * Use git merge --squash as the example in the commit message and mention
   GitHub's squash and rebase buttons.
 * Add --no-squashed to skip the squash search.

Harald Nordgren (8):
  branch: move the deleteMerged opt-out check into a helper
  branch: let delete_branches() name where a branch landed
  branch: let --dry-run preview -d and -D
  branch: add --delete-integrated for rebased or squash-merged branches
  branch: let --delete-integrated find branches merged onto changed
    files
  branch: list the branches --delete-merged deletes in name order
  branch: say which worktree keeps --delete-merged from deleting a
    branch
  branch: let --delete-merged remove the worktrees of merged branches

 Documentation/config/branch.adoc |   8 +-
 Documentation/git-branch.adoc    |  46 ++-
 builtin/branch.c                 | 517 +++++++++++++++++++++---
 t/t3200-branch.sh                | 667 ++++++++++++++++++++++++++++++-
 4 files changed, 1177 insertions(+), 61 deletions(-)


base-commit: 77904e546de3bd940621092ecec47a88d0cede5d
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2425%2FHaraldNordgren%2Fbranch-delete-squashed-v12
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2425/HaraldNordgren/branch-delete-squashed-v12
Pull-Request: https://github.com/git/git/pull/2425

Range-diff vs v11:

 1:  ea62fc8787 = 1:  ea62fc8787 branch: move the deleteMerged opt-out check into a helper
 2:  15f4787502 = 2:  15f4787502 branch: let delete_branches() name where a branch landed
 3:  339a1d1f2c = 3:  339a1d1f2c branch: let --dry-run preview -d and -D
 4:  4b8282f2a5 = 4:  4b8282f2a5 branch: add --delete-integrated for rebased or squash-merged branches
 5:  daed6147ec = 5:  daed6147ec branch: let --delete-integrated find branches merged onto changed files
 -:  ---------- > 6:  09e1a177e3 branch: list the branches --delete-merged deletes in name order
 -:  ---------- > 7:  587391fa53 branch: say which worktree keeps --delete-merged from deleting a branch
 -:  ---------- > 8:  58d75ada68 branch: let --delete-merged remove the worktrees of merged branches

-- 
gitgitgadget
