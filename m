Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108982;
	b=5JNw90SZSOJYDReqSVdODpKq/2+ammqtdPQwvmHx34hKxLW2p80A0itzoywHn2eFT81m
	 m5kzT0yol8R3iG3svQwtidiuwn87YdZ/4nWT1TT0yOQ6SosQwo4+N7/QmGb7IfAKvX6jR
	 sbQa7zYBVycaoDeJGH3mTt3b0FlDNP4wJiOMCt+9zOEyzw/CA5EqPe4znipN6p5+gFkYe
	 AyKAzJd1kZLMFLumQRuEgqdzVzUmJTONYHTQxf7Ncf2gXzuzEK6MZnTOmyad6pWJ8DDgM
	 CJCF+hQlGhblh5smwx6RgUDguDbsybeIyM4JfB+Z2hRF3f0Kaa08Jodb1OhIK+uetOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=MybjqZ5SRKywT3yxqKkhPMWiljz/syKKfoIakao/pic=;
	b=TY5Qtc5GTB+mKRJd+y9G3jjb9g/XDUU8GuxzAGzsdu8JjGWhct/mJ/hbPQqcFvXu3laV
	 if2Cp4+RHr61TEhNxUE/L11LpqDq7GuCegbaGicpeRE8924UjSDCQxvHH7hCCroI1uJPq
	 louBDnQpPfj+xg2pEaly3AfxAdAFGNVH7ErVHqV9SlV+JV8lGtaFgz/jJ3Kg67W2Z2trE
	 EeNDqPUf8WKxuEFRtAVQAc3TjWvAArrKzBTR7ALOE2vmL+UYJ6+mTv4EsZFFsFgIfwFUd
	 fOegaG+LT9IbG92JQNDcgjZy6wxWBb6myeBknauWR9uSD2yIgP2OznNsT1ecoNL/YHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKvh2TkM;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75FC606A337
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75FC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKvh2TkM
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce4444892a7so1106967a12.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108981; x=1798713781; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MybjqZ5SRKywT3yxqKkhPMWiljz/syKKfoIakao/pic=;
        b=hKvh2TkMhSEJaR0RvdUiz5DRd98NlJUe3s0tQaKEn7kaWgl6phtAwdxLSoNwe7hYQw
         JLfq7bpAyXvPBTsLL/VDy+LkcoZMcXkMfcl/GEj5iN+xnEyvSzo5FkCqNy+PyRyDaEeY
         s4dUzQZttua7GdyXocQtttP7z2PjaucUXIvzddz9NqQpMhzQrZPVOSrE6Y8qFHn7UOJh
         sPdDSqXLr1A/5TNpr50FHez4tHujKohQraNFnH15SAvRXFdOpd942n1eEET/PJS3mdYR
         SKdHs9Rr/WE0qz56fED6qmw8OCSwL6V0CbsdzYBt0UwdaUNwX1fLGZhlSkRYepdJAndk
         gaTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108981; x=1798713781;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MybjqZ5SRKywT3yxqKkhPMWiljz/syKKfoIakao/pic=;
        b=yv2udbicIuRpXI1phmUed5O2K/dNzj27NEVk2E8IBNH81kpuUKNoy3y1wT3WMKqGLA
         nEDvbo/QoCfv5zVT03uoVuglPZ0PHaf7d0ldhP4GnB5i7w2KOHBw9FVsTBV6c9d0VDno
         ba85MZ1qqOkoh3VEoNFmVFVxaOcOEuQcbCW12Nn0X59MnkHdFZtBL1Rn8WoV51Zb6Jmi
         JEYI+EfrIPQRfGWmh6qkNSr25MCnYGo6/ilKoEEEzXzxiqDCt/L2GocEeQ2UjeDFA3cu
         uz8Q7PL/XktAMP/DoTtevXfuyG2E+9fgDSU89UxusTRRy7tnvOSZmRNOyPmgx+ut3SRe
         DRFQ==
X-Gm-Message-State: AB4q+uGgGwT1Cp+lUCvlFRsOAoc5Gizhweqb+r06ZfuEAp0VuGLazVlh
	o/umyoD7iutFmCDHl5xdI67BghDDUi144R6sIIuSxCmv20hVq1UkbnhtkpG5mw==
X-Gm-Gg: AZFdTZc7KtInIzxDwm4NtD64sYVXR8K85A/sYSR5xIX4KEybFO1hClEDAxaCOvNAcdi
	MbN827qA8nKPRE868jo5LGhKLQKvSP82fmJ5z6KN7DX3XFL16kJE/Vor7iy9DGssyURXFsepULv
	9RLlFytpWnrHvbN2D1WCExb9vPnDbi0kzK3tHBAnr290aXV2NgrI6DCF12Hfgp5ndBvTcJ2EHSX
	72RoCJ6G97pPKyUaWrY63Yc8cG434fItPWib/N+Juupe4QoiM+kvsfoMBwslON4s4IttRoxA5SL
	XDIFD4oTdH2xvhh2k6Eb7d/z74OAtjw1T+xt0zGUix+/RDj5IyNOu9LDbYamST0SG2U54l0LT87
	GqMaElEg0yNg44z6wzEqAYzH60rUGXPrktL+RiGlKE7JJeOlMH7jyXi1pFSLux8VcjhbIDDRSCb
	Gq8405rxZ9PD/HpFKuhz6sD7xbfs1d3Ak8e4u2N5SHOLMrVZegJ2XIWqMGnv22DEs6bUY0olJet
	ZKWM0aMBDOEKDJBCnkaujmyNm8YvmDBe6JphcYi6I5vT1uzybVlEjIombxGiKapWsux//ffjRl7
	TX8O6D1eKdyTKZA576YcN3+OYZILV/r4y2dFfENjRqdx2bpoo+bmTvg=
X-Received: by 2002:a17:90a:10c2:b0:3bb:f047:8ad9 with SMTP id 98e67ed59e1d1-3bbf0479fb7mr2788588a91.0.1798108980393;
        Thu, 24 Dec 2026 02:43:00 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm22741730a91.1.2026.12.24.02.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:42:59 -0800 (PST)
Message-Id: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:46 +0000
Subject: [PATCH v13 00/13] branch, worktree: delete integrated branches and their worktrees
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
series takes care of both.

A branch merged with "Squash and merge" or "Rebase and merge" is never
deleted, because its tip is not reachable from the upstream. git branch
--delete-integrated <pattern> deletes it when an upstream commit contains
all of its changes, even if upstream changed the same files in the meantime,
and names that commit:

$ git branch --delete-integrated origin
Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).


A branch checked out in a linked worktree is never deleted either, so with
one worktree per topic most merged branches stay, each with a full checkout
on disk. git worktree remove takes --delete-merged and --delete-integrated
and removes such a branch together with its worktree:

$ git worktree remove --delete-integrated origin
Removed worktree '/src/proj-topic'.
Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).


A worktree with modified or untracked files or with submodules is skipped,
and a "Skipping" line gives the reason. --force removes it too, and --force
twice also a locked one.

For a single worktree, git worktree remove --delete-branch ../topic is the
reverse of git worktree add -b topic ../topic. It keeps both when the branch
is not merged.

Changes in v13:

 * git branch --remove-worktrees is gone. git worktree remove takes
   --delete-branch, --delete-merged and --delete-integrated instead, as
   Junio asked.
 * New commits: move branch deletion to branch.c and the worktree removal
   checks to worktree.c, so that both commands use them.
 * A worktree that cannot be removed is reported as skipped, with the
   reason, and no longer makes the command fail. That includes one in the
   middle of git bisect start --no-checkout, which Junio caught. --dry-run
   skips the same worktrees, as Jasper asked.
 * New commits: --force also removes worktrees with modified or untracked
   files or with submodules, and --force twice also locked ones. Junio
   suggested --force.
 * Fix a branch checked out in two worktrees being deleted while the second
   one still used it.
 * Fix the base of a stacked branch being deleted when the branch on top of
   it was kept because of its worktree.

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

Harald Nordgren (13):
  branch: move branch deletion to branch.c
  branch: move the deleteMerged opt-out check into a helper
  branch: let delete_branches() name where a branch landed
  branch: let --dry-run preview -d and -D
  branch: add --delete-integrated for rebased or squash-merged branches
  branch: let --delete-integrated find branches merged onto changed
    files
  branch: list the branches --delete-merged deletes in name order
  branch: say which worktree keeps --delete-merged from deleting a
    branch
  worktree remove: add --delete-branch
  worktree: let other callers check what blocks a removal
  worktree remove: add --delete-merged and --delete-integrated
  worktree remove: let --delete-merged take --force
  worktree remove: let --delete-merged take --force twice

 Documentation/config/branch.adoc |   8 +-
 Documentation/git-branch.adoc    |  30 +-
 Documentation/git-worktree.adoc  |  31 +-
 branch.c                         | 867 +++++++++++++++++++++++++++++++
 branch.h                         |  51 ++
 builtin/branch.c                 | 486 ++---------------
 builtin/worktree.c               | 137 +++--
 t/t2403-worktree-move.sh         |  92 ++++
 t/t3200-branch.sh                | 779 ++++++++++++++++++++++++++-
 worktree.c                       |  71 +++
 worktree.h                       |  11 +
 11 files changed, 2021 insertions(+), 542 deletions(-)


base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2425%2FHaraldNordgren%2Fbranch-delete-squashed-v13
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2425/HaraldNordgren/branch-delete-squashed-v13
Pull-Request: https://github.com/git/git/pull/2425

Range-diff vs v12:

  -:  ---------- >  1:  99ff3b645b branch: move branch deletion to branch.c
  1:  ea62fc8787 !  2:  b49028eec9 branch: move the deleteMerged opt-out check into a helper
     @@ Commit message
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     - ## builtin/branch.c ##
     -@@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
     + ## branch.c ##
     +@@ branch.c: static int branch_pushes_to_upstream(struct branch *branch,
       	return ret;
       }
       
     @@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
      +	return true;
      +}
      +
     - static int delete_merged_branches(const struct strvec *upstreams,
     - 				 const char **argv, unsigned int flags)
     + int delete_merged_branches(const struct strvec *upstreams,
     + 			   const char **argv, unsigned int flags)
       {
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       		const char *branch_name;
       		struct branch *branch;
       		const char *upstream_refname;
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       
       		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
       			BUG("filter returned non-branch ref '%s'", branch_refname);
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       					FILTER_REFS_BRANCHES, DELETE_BRANCH_SKIP_UNMERGED))
       			continue;
       
  2:  15f4787502 !  3:  8328821072 branch: let delete_branches() name where a branch landed
     @@ Commit message
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     - ## builtin/branch.c ##
     -@@ builtin/branch.c: static void delete_branch_config(const char *branchname)
     + ## branch.c ##
     +@@ branch.c: static void delete_branch_config(const char *branchname)
       }
       
     - static int delete_branches(int argc, const char **argv, int kinds,
     --			   unsigned int flags)
     -+			   unsigned int flags, struct strmap *landed_commits)
     + int delete_branches(int argc, const char **argv, int kinds,
     +-		    unsigned int flags)
     ++		    unsigned int flags, struct strmap *landed_commits)
       {
       	struct commit *head_rev = NULL;
     - 	struct object_id oid;
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     + 	struct object_id head_oid, oid;
     +@@ branch.c: int delete_branches(int argc, const char **argv, int kinds,
       	struct string_list_item *item;
       	int branch_name_pos;
       	const char *fmt_remotes = "refs/remotes/%s";
     @@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int ki
       
       	switch (kinds) {
       	case FILTER_REFS_REMOTES:
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     +@@ branch.c: int delete_branches(int argc, const char **argv, int kinds,
       		}
       
       		if (!(ref_flags & (REF_ISSYMREF|REF_ISBROKEN)) &&
     @@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int ki
       		    check_branch_commit(bname.buf, name, &oid, head_rev, kinds,
       					flags)) {
       			if (!(flags & DELETE_BRANCH_SKIP_UNMERGED))
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     +@@ branch.c: int delete_branches(int argc, const char **argv, int kinds,
       		free(target);
       	}
       
     @@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int ki
       		}
       		free(describe_ref);
       	}
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       				      FILTER_REFS_BRANCHES,
       				      DELETE_BRANCH_SKIP_UNMERGED |
       				      DELETE_BRANCH_NO_HEAD_FALLBACK |
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       
       	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
       		clear_deleted_upstreams(&protected_branch_names,
     +
     + ## branch.h ##
     +@@
     + 
     + struct repository;
     + struct strbuf;
     ++struct strmap;
     + struct strvec;
     + 
     + enum branch_track {
     +@@ branch.h: enum delete_branch_flags {
     +  * branches (FILTER_REFS_BRANCHES) or remote-tracking ones
     +  * (FILTER_REFS_REMOTES). 'flags' is a combination of delete_branch_flags.
     +  *
     ++ * 'landed_commits' maps the name of a branch whose changes are already
     ++ * upstream to the commit they landed as. Such a branch is deleted even if it
     ++ * is not merged. It can be NULL.
     ++ *
     +  * Returns 0 on success, or 1 if any of the branches could not be deleted.
     +  */
     + int delete_branches(int argc, const char **argv, int kinds,
     +-		    unsigned int flags);
     ++		    unsigned int flags, struct strmap *landed_commits);
     + 
     + /*
     +  * Delete the local branches that are merged to their upstream, for the
     +
     + ## builtin/branch.c ##
      @@ builtin/branch.c: int cmd_branch(int argc,
       			die(_("branch name required"));
       		ret = delete_branches(argc, argv, filter.kind,
  3:  339a1d1f2c =  4:  7f7453cd05 branch: let --dry-run preview -d and -D
  4:  4b8282f2a5 !  5:  016185c8c5 branch: add --delete-integrated for rebased or squash-merged branches
     @@ Documentation/git-branch.adoc: A branch whose work has not yet been merged into
       `-v`::
       `-vv`::
      
     - ## builtin/branch.c ##
     + ## branch.c ##
      @@
     - #include "help.h"
     - #include "advice.h"
     + #include "config.h"
     + #include "branch.h"
       #include "commit-reach.h"
      +#include "commit-slab.h"
      +#include "diff.h"
      +#include "diffcore.h"
     -+#include "hex.h"
     + #include "environment.h"
     + #include "gettext.h"
     + #include "hex.h"
     +@@
     + #include "refspec.h"
     + #include "remote.h"
     + #include "repository.h"
      +#include "revision.h"
     + #include "sequencer.h"
     + #include "commit.h"
     + #include "worktree.h"
     + #include "submodule-config.h"
     + #include "run-command.h"
     + #include "strmap.h"
      +#include "tree-walk.h"
       
     - static const char * const builtin_branch_usage[] = {
     - 	N_("git branch [<options>] [-r | -a] [--merged] [--no-merged] [(--forked <branch>)...]"),
     -@@ builtin/branch.c: static const char * const builtin_branch_usage[] = {
     - 	N_("git branch [<options>] [-r | -a] [--format]"),
     - 	N_("git branch [<options>] (--delete-merged <pattern>)... "
     - 	   "[<branch-pattern>...]"),
     -+	N_("git branch [<options>] (--delete-integrated <pattern>)... "
     -+	   "[<branch-pattern>...]"),
     - 	NULL
     - };
     - 
     -@@ builtin/branch.c: enum delete_branch_flags {
     - 	DELETE_BRANCH_SKIP_UNMERGED = (1 << 2),
     - 	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
     - 	DELETE_BRANCH_DRY_RUN = (1 << 4),
     -+	DELETE_BRANCH_INTEGRATED = (1 << 5),
     - };
     - 
     - static int check_branch_commit(const char *branchname, const char *refname,
     -@@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
     + struct tracking {
     + 	struct refspec_item spec;
     +@@ branch.c: static int branch_pushes_to_upstream(struct branch *branch,
       	return ret;
       }
       
     @@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
       static bool opted_out_of_delete_merged(struct strbuf *key,
       				       const char *branch_name,
       				       unsigned int flags)
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       	struct ref_array candidates = { 0 };
       	struct strset deletable_branch_names = STRSET_INIT;
       	struct strset protected_branch_names = STRSET_INIT;
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	struct strvec branches_to_delete = STRVEC_INIT;
       	struct strbuf key = STRBUF_INIT;
       	struct hashmap_iter iter;
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       			continue;
       		if (check_branch_commit(branch_name, branch_name,
       					&candidates.items[i]->objectname, NULL,
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	protect_stacked_branch_bases(refs, &deletable_branch_names,
       				     &protected_branch_names);
       
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       				      FILTER_REFS_BRANCHES,
       				      DELETE_BRANCH_SKIP_UNMERGED |
       				      DELETE_BRANCH_NO_HEAD_FALLBACK |
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       
       	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
       		clear_deleted_upstreams(&protected_branch_names,
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       
       	strbuf_release(&key);
       	strvec_clear(&branches_to_delete);
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	strset_clear(&protected_branch_names);
       	strset_clear(&deletable_branch_names);
       	ref_array_clear(&candidates);
     +
     + ## branch.h ##
     +@@ branch.h: enum delete_branch_flags {
     + 	DELETE_BRANCH_SKIP_UNMERGED = (1 << 2),
     + 	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
     + 	DELETE_BRANCH_DRY_RUN = (1 << 4),
     ++	DELETE_BRANCH_INTEGRATED = (1 << 5),
     + };
     + 
     + /*
     +@@ branch.h: int delete_branches(int argc, const char **argv, int kinds,
     + 
     + /*
     +  * Delete the local branches that are merged to their upstream, for the
     +- * branches whose upstream matches one of the patterns in 'upstreams'. 'argv'
     +- * is a NULL-terminated list of patterns that limits which branches are
     +- * looked at.
     ++ * branches whose upstream matches one of the patterns in 'upstreams'. With
     ++ * DELETE_BRANCH_INTEGRATED, also delete those whose changes landed there in
     ++ * another form. 'argv' is a NULL-terminated list of patterns that limits
     ++ * which branches are looked at.
     +  *
     +  * Returns 0 on success, or 1 if any of the branches could not be deleted.
     +  */
     +
     + ## builtin/branch.c ##
     +@@ builtin/branch.c: static const char * const builtin_branch_usage[] = {
     + 	N_("git branch [<options>] [-r | -a] [--format]"),
     + 	N_("git branch [<options>] (--delete-merged <pattern>)... "
     + 	   "[<branch-pattern>...]"),
     ++	N_("git branch [<options>] (--delete-integrated <pattern>)... "
     ++	   "[<branch-pattern>...]"),
     + 	NULL
     + };
     + 
      @@ builtin/branch.c: int cmd_branch(int argc,
       	int delete = 0, rename = 0, copy = 0, list = 0,
       	    unset_upstream = 0, show_current = 0, edit_description = 0;
  5:  daed6147ec !  6:  767af4e561 branch: let --delete-integrated find branches merged onto changed files
     @@ Documentation/git-branch.adoc: remove it anyway.
       `--dry-run`::
       	With `-d`, `-D`, `--delete-merged` or `--delete-integrated`,
      
     - ## builtin/branch.c ##
     + ## branch.c ##
      @@
     - #include "hex.h"
     - #include "revision.h"
     + #include "run-command.h"
     + #include "strmap.h"
       #include "tree-walk.h"
      +#include "xdiff-interface.h"
       
     - static const char * const builtin_branch_usage[] = {
     - 	N_("git branch [<options>] [-r | -a] [--merged] [--no-merged] [(--forked <branch>)...]"),
     -@@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
     + struct tracking {
     + 	struct refspec_item spec;
     +@@ branch.c: static int branch_pushes_to_upstream(struct branch *branch,
       	return ret;
       }
       
     @@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
       };
       
       struct landing_search {
     -@@ builtin/branch.c: static void collect_branch_changes(struct landing_search *search,
     +@@ branch.c: static void collect_branch_changes(struct landing_search *search,
       			   search->changes_alloc);
       		change = &search->changes[search->changes_nr++];
       		change->path = xstrdup(p->two->path);
  6:  09e1a177e3 !  7:  38e2c0d4c1 branch: list the branches --delete-merged deletes in name order
     @@ Commit message
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     - ## builtin/branch.c ##
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     + ## branch.c ##
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       	size_t searches_nr = 0, searches_alloc = 0;
       	struct strvec branches_to_delete = STRVEC_INIT;
       	struct strbuf key = STRBUF_INIT;
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	int ret = 0;
       
       	for (size_t i = 0; i < upstreams->nr; i++)
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       	protect_stacked_branch_bases(refs, &deletable_branch_names,
       				     &protected_branch_names);
       
  7:  587391fa53 !  8:  63d11a5d49 branch: say which worktree keeps --delete-merged from deleting a branch
     @@ Commit message
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     - ## builtin/branch.c ##
     -@@ builtin/branch.c: static bool opted_out_of_delete_merged(struct strbuf *key,
     + ## branch.c ##
     +@@ branch.c: static bool opted_out_of_delete_merged(struct strbuf *key,
       	return true;
       }
       
     @@ builtin/branch.c: static bool opted_out_of_delete_merged(struct strbuf *key,
      +	return true;
      +}
      +
     - static int delete_merged_branches(const struct strvec *upstreams,
     - 				 const char **argv, unsigned int flags)
     + int delete_merged_branches(const struct strvec *upstreams,
     + 			   const char **argv, unsigned int flags)
       {
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       
       		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
       			BUG("filter returned non-branch ref '%s'", branch_refname);
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       
       		branch = branch_get(branch_name);
       		upstream_refname = branch_get_upstream(branch, NULL);
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       			continue;
       		}
       
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       			strset_add(&deletable_branch_names, branch_name);
       	}
       
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       		const char *branch_name = searches[i].branch_name;
       
       		if (strmap_contains(&landed_commits, branch_name) &&
  -:  ---------- >  9:  f2ff08911a worktree remove: add --delete-branch
  -:  ---------- > 10:  5c08f1f754 worktree: let other callers check what blocks a removal
  8:  58d75ada68 ! 11:  4f675c10ab branch: let --delete-merged remove the worktrees of merged branches
     @@ Metadata
      Author: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## Commit message ##
     -    branch: let --delete-merged remove the worktrees of merged branches
     +    worktree remove: add --delete-merged and --delete-integrated
      
          Someone who keeps one worktree per topic ends up with a directory for
     -    every topic that has landed, each with its own checkout and build
     -    output taking up disk space. "git branch --delete-merged" skips the
     -    branches checked out there, so cleaning up takes a pipeline through
     -    "git for-each-ref" and "git worktree remove" first.
     +    every topic that has landed, each with its own checkout and build output
     +    taking up disk space. "git branch --delete-merged" skips the branches
     +    checked out there, so cleaning up takes a pipeline through "git
     +    for-each-ref" and "git worktree remove" first.
      
     -    Add --remove-worktrees. With --delete-merged, --delete-integrated, -d
     -    or -D, it removes the linked worktree that has a branch checked out
     -    and then deletes the branch:
     +    Let "git worktree remove" find those worktrees. --delete-merged and
     +    --delete-integrated pick the same branches as the options of "git
     +    branch" with these names, limited to branches that are checked out in a
     +    worktree. The worktree is removed together with its branch:
      
     -        $ git branch --remove-worktrees --delete-merged origin
     +        $ git worktree remove --delete-integrated origin
              Removed worktree '/src/proj-topic'.
     -        Deleted branch topic (was 1a2b3c4).
     +        Deleted branch topic (was 1a2b3c4, landed as 5d6e7f8).
      
     -    A worktree is removed the way "git worktree remove" does it, so one
     -    with modified or untracked files, a locked one and one with submodules
     -    are kept along with their branch. Ignored files such as build output
     -    go with the worktree, which is why this needs an option. The main
     -    worktree, the one the command runs in and one in the middle of a
     -    rebase or bisect are always kept.
     +    A worktree with modified or untracked files, a locked one and one with
     +    submodules are kept along with their branch, and the reason is printed:
      
     -    With -d, the worktree is only removed once the branch is known to be
     -    fully merged, so a branch that "git branch -d" refuses keeps its
     -    worktree too.
     +        Skipping 'other' (worktree '/src/proj-other' is locked)
      
     -    With --dry-run the worktrees are listed without asking whether
     -    "git worktree remove" would refuse them.
     +    The main worktree, the one the command runs in and one in the middle of
     +    a rebase or bisect are always kept. Ignored files such as build output
     +    go with the worktree.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## Documentation/git-branch.adoc ##
     -@@ Documentation/git-branch.adoc: git branch (--set-upstream-to=<upstream>|-u <upstream>) [<branch-name>]
     - git branch --unset-upstream [<branch-name>]
     - git branch (-m|-M) [<old-branch>] <new-branch>
     - git branch (-c|-C) [<old-branch>] <new-branch>
     --git branch (-d|-D) [-r] [--dry-run] <branch-name>...
     -+git branch (-d|-D) [-r] [--dry-run] [--remove-worktrees] <branch-name>...
     - git branch --edit-description [<branch-name>]
     --git branch [--dry-run] (--delete-merged <pattern>)... [<branch-pattern>...]
     --git branch [--dry-run] (--delete-integrated <pattern>)... [<branch-pattern>...]
     -+git branch [--dry-run] [--remove-worktrees] (--delete-merged <pattern>)... [<branch-pattern>...]
     -+git branch [--dry-run] [--remove-worktrees] (--delete-integrated <pattern>)... [<branch-pattern>...]
     - 
     - DESCRIPTION
     - -----------
      @@ Documentation/git-branch.adoc: A branch is not deleted when:
       +
       --
       * its configured upstream ref no longer exists,
      -* it is checked out in any worktree,
     -+* it is checked out in a worktree that `--remove-worktrees` does not remove,
     ++* it is checked out in any worktree (`git worktree remove` has an option
     ++  with the same name for those, see linkgit:git-worktree[1]),
       * pushing it to the remote configured by
         `branch.<name>.remote` would update its upstream, so it cannot be
         distinguished from a branch that just looks fully merged right
     -@@ Documentation/git-branch.adoc: remove it anyway.
     - 	committing to the deletion.  Other operations, such as creating
     - 	or renaming a branch, do not support it.
     +
     + ## Documentation/git-worktree.adoc ##
     +@@ Documentation/git-worktree.adoc: git worktree lock [--reason <string>] <worktree>
     + git worktree move <worktree> <new-path>
     + git worktree prune [-n] [-v] [--expire <expire>]
     + git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>
     ++git worktree remove [-n] [-q] (--delete-merged <pattern>)...
     ++git worktree remove [-n] [-q] (--delete-integrated <pattern>)...
     + git worktree repair [<path>...]
     + git worktree unlock <worktree>
       
     -+`--remove-worktrees`::
     -+	With `-d`, `-D`, `--delete-merged` or `--delete-integrated`,
     -+	remove the linked worktree that has a branch checked out, then
     -+	delete the branch. The worktree is removed the same way as
     -+	with `git worktree remove`, so a worktree with modified or
     -+	untracked files, a locked worktree and a worktree with
     -+	submodules are kept, and so is their branch. Files that are
     -+	ignored by Git, such as build output, are deleted with the
     -+	worktree. The main worktree, the worktree the command runs in
     -+	and a worktree in the middle of a rebase or bisect are never
     -+	removed.
     +@@ Documentation/git-worktree.adoc: To remove a locked worktree, specify `--force` twice.
     + 	the branch and the worktree are kept, even with `--force`. This is
     + 	the reverse of `add -b`.
     + 
     ++`--delete-merged <pattern>`::
     ++`--delete-integrated <pattern>`::
     ++	With `remove`, find the branches that the option of the same name
     ++	in linkgit:git-branch[1] would delete if they were not checked out
     ++	in a linked worktree, then remove those worktrees and delete the
     ++	branches. Branches without a worktree are left alone. This option
     ++	can be given more than once.
      ++
     -+With `--dry-run`, the worktrees that would be removed are listed
     -+without checking whether `git worktree remove` would refuse them.
     ++A worktree with modified or untracked files, a locked worktree and a
     ++worktree with submodules are kept, and so is their branch. So are the main
     ++worktree, the worktree the command runs in and a worktree in the middle of
     ++a rebase or bisect. The reason is printed for each of them. Files that are
     ++ignored by Git, such as build output, are deleted with the worktree.
      +
     - `-v`::
     - `-vv`::
     - `--verbose`::
     + `-d`::
     + `--detach`::
     + 	With `add`, detach `HEAD` in the new worktree. See "DETACHED HEAD"
      
     - ## builtin/branch.c ##
     + ## branch.c ##
      @@
     + #include "commit-slab.h"
     + #include "diff.h"
       #include "diffcore.h"
     ++#include "dir.h"
     + #include "environment.h"
     + #include "gettext.h"
       #include "hex.h"
     - #include "revision.h"
     -+#include "run-command.h"
     - #include "tree-walk.h"
     - #include "xdiff-interface.h"
     - 
     -@@ builtin/branch.c: enum delete_branch_flags {
     - 	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
     - 	DELETE_BRANCH_DRY_RUN = (1 << 4),
     - 	DELETE_BRANCH_INTEGRATED = (1 << 5),
     -+	DELETE_BRANCH_REMOVE_WORKTREES = (1 << 6),
     - };
     - 
     - static int check_branch_commit(const char *branchname, const char *refname,
     -@@ builtin/branch.c: static void delete_branch_config(const char *branchname)
     - 	strbuf_release(&buf);
     +@@ branch.c: static bool opted_out_of_delete_merged(struct strbuf *key,
     + 	return true;
       }
       
     -+static struct worktree *removable_worktree(struct worktree **worktrees,
     -+					   const char *refname)
     +-static bool kept_by_worktree(const char *branch_name,
     +-			     unsigned int flags)
     ++static bool worktree_blocks_removal(struct worktree *wt, struct strbuf *reason)
      +{
     -+	for (; *worktrees; worktrees++) {
     -+		struct worktree *wt = *worktrees;
     -+
     -+		if (!is_main_worktree(wt) && !wt->is_current &&
     -+		    wt->head_ref && !strcmp(wt->head_ref, refname))
     -+			return wt;
     ++	if (worktree_lock_reason(wt)) {
     ++		strbuf_addf(reason, _("worktree '%s' is locked"), wt->path);
     ++		return true;
      +	}
     -+	return NULL;
     -+}
     -+
     -+static int remove_worktree(const struct worktree *wt, unsigned int flags)
     -+{
     -+	struct child_process cp = CHILD_PROCESS_INIT;
     -+	bool dry_run = flags & DELETE_BRANCH_DRY_RUN;
     -+
     -+	if (!dry_run) {
     -+		cp.git_cmd = 1;
     -+		strvec_pushl(&cp.args, "worktree", "remove", wt->path, NULL);
     -+		if (run_command(&cp))
     -+			return -1;
     ++	if (validate_worktree(wt, reason, WT_VALIDATE_WORKTREE_MISSING_OK))
     ++		return true;
     ++	if (!file_exists(wt->path))
     ++		return false;
     ++	if (worktree_has_submodules(wt)) {
     ++		strbuf_addf(reason, _("worktree '%s' contains submodules"),
     ++			    wt->path);
     ++		return true;
      +	}
     -+	if (!(flags & DELETE_BRANCH_QUIET))
     -+		printf(dry_run ? _("Would remove worktree '%s'.\n") :
     -+				 _("Removed worktree '%s'.\n"),
     -+		       wt->path);
     -+	return 0;
     ++	if (worktree_has_changes(wt)) {
     ++		strbuf_addf(reason,
     ++			    _("worktree '%s' contains modified or untracked files"),
     ++			    wt->path);
     ++		return true;
     ++	}
     ++	return false;
      +}
      +
     - static int delete_branches(int argc, const char **argv, int kinds,
     - 			   unsigned int flags, struct strmap *landed_commits)
     - {
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     - 	enum interpret_branch_kind allowed_interpret;
     - 	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
     - 	struct string_list_item *item;
     -+	struct worktree **worktrees = NULL;
     - 	int branch_name_pos;
     - 	const char *fmt_remotes = "refs/remotes/%s";
     - 	static const char *const msg_templates[2][3] = {
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     - 	    !(flags & DELETE_BRANCH_NO_HEAD_FALLBACK))
     - 		head_rev = lookup_commit_reference(the_repository, &head_oid);
     - 
     -+	if (flags & DELETE_BRANCH_REMOVE_WORKTREES)
     -+		worktrees = get_worktrees(the_repository);
     -+
     - 	for (i = 0; i < argc; i++, strbuf_reset(&bname)) {
     - 		char *target = NULL;
     - 		int ref_flags = 0;
     -+		struct worktree *wt = NULL;
     - 
     - 		copy_branchname(the_repository, &bname,
     - 				argv[i], allowed_interpret);
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     - 				continue;
     - 			}
     - 			if ((path = branch_checked_out(name))) {
     --				error(_("cannot delete branch '%s' "
     --					"used by worktree at '%s'"),
     --				      bname.buf, path);
     --				ret = 1;
     --				continue;
     -+				if (worktrees)
     -+					wt = removable_worktree(worktrees, name);
     -+				if (!wt) {
     -+					error(_("cannot delete branch '%s' "
     -+						"used by worktree at '%s'"),
     -+					      bname.buf, path);
     -+					ret = 1;
     -+					continue;
     -+				}
     - 			}
     - 		}
     - 
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     - 			goto next;
     - 		}
     - 
     -+		if (wt && remove_worktree(wt, flags)) {
     -+			ret = 1;
     -+			goto next;
     -+		}
     -+
     - 		item = string_list_append(&refs_to_delete, name);
     - 		item->util = xstrdup((ref_flags & REF_ISBROKEN) ? "broken"
     - 				    : (ref_flags & REF_ISSYMREF) ? target
     -@@ builtin/branch.c: static int delete_branches(int argc, const char **argv, int kinds,
     - 		free(describe_ref);
     - 	}
     - 	string_list_clear(&refs_to_delete, 0);
     -+	if (worktrees)
     -+		free_worktrees(worktrees);
     - 
     - 	free(name);
     - 	strbuf_release(&bname);
     -@@ builtin/branch.c: static bool opted_out_of_delete_merged(struct strbuf *key,
     - 	return true;
     - }
     - 
     --static bool kept_by_worktree(const char *branch_name,
     --			     unsigned int flags)
      +static bool kept_by_worktree(struct worktree **worktrees,
      +			     const char *branch_name, unsigned int flags)
       {
       	char *refname = xstrfmt("refs/heads/%s", branch_name);
       	const char *path = branch_checked_out(refname);
     -+	bool removable = path && worktrees &&
     -+			 removable_worktree(worktrees, refname);
     ++	struct worktree *wt = NULL;
     ++	struct strbuf reason = STRBUF_INIT;
     ++	bool kept = false;
     ++
     ++	if (path && worktrees)
     ++		wt = removable_worktree(worktrees, refname);
     ++	if (wt) {
     ++		kept = worktree_blocks_removal(wt, &reason);
     ++	} else if (path) {
     ++		strbuf_addf(&reason, _("checked out in '%s'"), path);
     ++		kept = true;
     ++	}
     ++	if (kept && !(flags & DELETE_BRANCH_QUIET))
     ++		fprintf(stderr, _("Skipping '%s' (%s)\n"),
     ++			branch_name, reason.buf);
       
     ++	strbuf_release(&reason);
       	free(refname);
      -	if (!path)
     -+	if (!path || removable)
     - 		return false;
     - 	if (!(flags & DELETE_BRANCH_QUIET))
     - 		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +-		return false;
     +-	if (!(flags & DELETE_BRANCH_QUIET))
     +-		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
     +-			branch_name, path);
     +-	return true;
     ++	return kept;
     + }
     + 
     + int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       	size_t searches_nr = 0, searches_alloc = 0;
       	struct strvec branches_to_delete = STRVEC_INIT;
       	struct strbuf key = STRBUF_INIT;
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	for (size_t i = 0; i < upstreams->nr; i++)
       		if (ref_filter_forked_add(&filter, upstreams->v[i]) < 0)
       			die(_("'%s' is not a valid branch or pattern"),
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
     + 
     + 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
     + 			BUG("filter returned non-branch ref '%s'", branch_refname);
     ++		if (worktrees && !branch_checked_out(branch_refname))
     ++			continue;
     + 
     + 		branch = branch_get(branch_name);
     + 		upstream_refname = branch_get_upstream(branch, NULL);
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       		}
       
       		if (!opted_out_of_delete_merged(&key, branch_name, flags) &&
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       			strset_add(&deletable_branch_names, branch_name);
       	}
       
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       
       		if (strmap_contains(&landed_commits, branch_name) &&
       		    !opted_out_of_delete_merged(&key, branch_name, flags) &&
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       			strset_add(&deletable_branch_names, branch_name);
       	}
       
     -@@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstreams,
     +@@ branch.c: int delete_merged_branches(const struct strvec *upstreams,
       	strmap_clear(&landed_commits, 0);
       	strset_clear(&protected_branch_names);
       	strset_clear(&deletable_branch_names);
     @@ builtin/branch.c: static int delete_merged_branches(const struct strvec *upstrea
       	ref_array_clear(&candidates);
       	ref_filter_clear(&filter);
       	return ret;
     -@@ builtin/branch.c: int cmd_branch(int argc,
     - 	struct strvec delete_merged = STRVEC_INIT;
     - 	struct strvec delete_integrated = STRVEC_INIT;
     - 	int dry_run = 0;
     -+	int remove_worktrees = 0;
     - 	const char *new_upstream = NULL;
     - 	int noncreate_actions = 0;
     - 	/* possible options */
     -@@ builtin/branch.c: int cmd_branch(int argc,
     - 			PARSE_OPT_NONEG, parse_opt_strvec),
     - 		OPT_BOOL(0, "dry-run", &dry_run,
     - 			N_("only print which branches would be deleted")),
     -+		OPT_BOOL(0, "remove-worktrees", &remove_worktrees,
     -+			N_("remove the worktrees that have the deleted branches checked out")),
     - 		OPT__FORCE(&force, N_("force creation, move/rename, deletion"), PARSE_OPT_NOCOMPLETE),
     - 		OPT_MERGED(&filter, N_("print only branches that are merged")),
     - 		OPT_NO_MERGED(&filter, N_("print only branches that are not merged")),
     -@@ builtin/branch.c: int cmd_branch(int argc,
     - 		die(_("--dry-run is not supported for this operation"));
     - 	}
     +
     + ## branch.h ##
     +@@ branch.h: int delete_branches(int argc, const char **argv, int kinds,
     +  * another form. 'argv' is a NULL-terminated list of patterns that limits
     +  * which branches are looked at.
     +  *
     ++ * With DELETE_BRANCH_REMOVE_WORKTREES, only look at branches that are checked
     ++ * out in a worktree, and remove that worktree together with the branch. A
     ++ * branch is kept if its worktree is unclean, locked or has submodules.
     ++ *
     +  * Returns 0 on success, or 1 if any of the branches could not be deleted.
     +  */
     + int delete_merged_branches(const struct strvec *upstreams,
     +
     + ## builtin/worktree.c ##
     +@@
     + #define BUILTIN_WORKTREE_PRUNE_USAGE \
     + 	N_("git worktree prune [-n] [-v] [--expire <expire>]")
     + #define BUILTIN_WORKTREE_REMOVE_USAGE \
     +-	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>")
     ++	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>"), \
     ++	N_("git worktree remove [-n] [-q] (--delete-merged <pattern>)..."), \
     ++	N_("git worktree remove [-n] [-q] (--delete-integrated <pattern>)...")
     + #define BUILTIN_WORKTREE_REPAIR_USAGE \
     + 	N_("git worktree repair [<path>...]")
     + #define BUILTIN_WORKTREE_UNLOCK_USAGE \
     +@@ builtin/worktree.c: static int remove_worktree(int ac, const char **av, const char *prefix,
     + 			   struct repository *repo UNUSED)
     + {
     + 	int force = 0, dry_run = 0, quiet = 0, delete_branch = 0;
     ++	struct strvec delete_merged = STRVEC_INIT;
     ++	struct strvec delete_integrated = STRVEC_INIT;
     + 	unsigned int flags = DELETE_BRANCH_REMOVE_WORKTREES;
     + 	struct option options[] = {
     + 		OPT__FORCE(&force,
     +@@ builtin/worktree.c: static int remove_worktree(int ac, const char **av, const char *prefix,
     + 		OPT__QUIET(&quiet, N_("suppress informational messages")),
     + 		OPT_BOOL(0, "delete-branch", &delete_branch,
     + 			 N_("also delete the branch checked out in the worktree")),
     ++		OPT_CALLBACK_F(0, "delete-merged", &delete_merged, N_("pattern"),
     ++			N_("remove worktrees together with their merged branches whose upstream matches <pattern> (repeatable)"),
     ++			PARSE_OPT_NONEG, parse_opt_strvec),
     ++		OPT_CALLBACK_F(0, "delete-integrated", &delete_integrated, N_("pattern"),
     ++			N_("like --delete-merged, but also for branches whose changes landed upstream (repeatable)"),
     ++			PARSE_OPT_NONEG, parse_opt_strvec),
     + 		OPT_END()
     + 	};
     + 	struct worktree **worktrees, *wt;
     +@@ builtin/worktree.c: static int remove_worktree(int ac, const char **av, const char *prefix,
     + 	int ret = 0;
       
     -+	if (remove_worktrees && !delete && !delete_merged.nr &&
     -+	    !delete_integrated.nr)
     -+		die(_("--remove-worktrees can only be used when deleting branches"));
     + 	ac = parse_options(ac, av, prefix, options, git_worktree_remove_usage, 0);
     ++	die_for_incompatible_opt3(delete_branch, "--delete-branch",
     ++				  !!delete_merged.nr, "--delete-merged",
     ++				  !!delete_integrated.nr, "--delete-integrated");
     + 	if (quiet)
     + 		flags |= DELETE_BRANCH_QUIET;
     + 	if (force)
     + 		flags |= DELETE_BRANCH_FORCE_WORKTREES;
     + 	if (dry_run)
     + 		flags |= DELETE_BRANCH_DRY_RUN;
     +-	if (ac != 1)
      +
     - 	if (recurse_submodules_explicit) {
     - 		if (!submodule_propagate_branches)
     - 			die(_("branch with --recurse-submodules can only be used if submodule.propagateBranches is enabled"));
     -@@ builtin/branch.c: int cmd_branch(int argc,
     - 		ret = delete_branches(argc, argv, filter.kind,
     - 				      (delete > 1 ? DELETE_BRANCH_FORCE : 0) |
     - 				      (quiet ? DELETE_BRANCH_QUIET : 0) |
     --				      (dry_run ? DELETE_BRANCH_DRY_RUN : 0),
     -+				      (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
     -+				      (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0),
     - 				      NULL);
     - 		goto out;
     - 	} else if (delete_merged.nr) {
     - 		ret = delete_merged_branches(&delete_merged, argv,
     - 					     (quiet ? DELETE_BRANCH_QUIET : 0) |
     --					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0));
     -+					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
     -+					     (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0));
     - 		goto out;
     - 	} else if (delete_integrated.nr) {
     - 		ret = delete_merged_branches(&delete_integrated, argv,
     - 					     (quiet ? DELETE_BRANCH_QUIET : 0) |
     - 					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
     -+					     (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0) |
     - 					     DELETE_BRANCH_INTEGRATED);
     - 		goto out;
     - 	} else if (show_current) {
     ++	if (!ac && delete_merged.nr) {
     ++		ret = delete_merged_branches(&delete_merged, av, flags);
     ++		strvec_clear(&delete_merged);
     ++		return ret;
     ++	}
     ++	if (!ac && delete_integrated.nr) {
     ++		ret = delete_merged_branches(&delete_integrated, av,
     ++					     flags | DELETE_BRANCH_INTEGRATED);
     ++		strvec_clear(&delete_integrated);
     ++		return ret;
     ++	}
     ++	if (ac != 1 || delete_merged.nr || delete_integrated.nr)
     + 		usage_with_options(git_worktree_remove_usage, options);
     + 
     + 	worktrees = get_worktrees(the_repository);
      
       ## t/t3200-branch.sh ##
      @@ t/t3200-branch.sh: test_expect_success '--delete-merged names the worktree that keeps a merged bran
       	)
       '
       
     -+test_expect_success '--delete-merged --remove-worktrees removes clean worktrees' '
     ++test_expect_success 'worktree remove --delete-merged removes clean worktrees' '
      +	test_when_finished "rm -rf clean-wt dirty-wt" &&
      +	setup_repo_for_delete_merged &&
      +	create_merged_branch clean &&
      +	create_merged_branch dirty &&
     ++	create_merged_branch no-worktree &&
      +	create_merged_branch current &&
      +	(
      +		cd repo &&
     @@ t/t3200-branch.sh: test_expect_success '--delete-merged names the worktree that
      +		clean_wt=$(git -C ../clean-wt rev-parse --show-toplevel) &&
      +		dirty_wt=$(git -C ../dirty-wt rev-parse --show-toplevel) &&
      +		clean=$(git rev-parse --short clean) &&
     -+		dirty=$(git rev-parse --short dirty) &&
     -+
     -+		git branch --dry-run --remove-worktrees \
     -+			--delete-merged origin/next >actual 2>err &&
     ++		cat >expect.err <<-EOF &&
     ++		Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})
     ++		Skipping ${SQ}dirty${SQ} (worktree ${SQ}$dirty_wt${SQ} contains modified or untracked files)
     ++		EOF
      +
     ++		git worktree remove --dry-run --delete-merged origin/next >actual 2>err &&
      +		cat >expect <<-EOF &&
      +		Would remove worktree ${SQ}$clean_wt${SQ}.
     -+		Would remove worktree ${SQ}$dirty_wt${SQ}.
      +		Would delete branch clean (was $clean).
     -+		Would delete branch dirty (was $dirty).
      +		EOF
      +		test_cmp expect actual &&
     -+		echo "Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})" >expect &&
     -+		test_cmp expect err &&
     ++		test_cmp expect.err err &&
      +		test_path_is_dir ../clean-wt &&
      +
     -+		test_must_fail git branch --remove-worktrees \
     -+			--delete-merged origin/next >actual 2>err &&
     -+
     ++		git worktree remove --delete-merged origin/next >actual 2>err &&
      +		cat >expect <<-EOF &&
      +		Removed worktree ${SQ}$clean_wt${SQ}.
      +		Deleted branch clean (was $clean).
      +		EOF
      +		test_cmp expect actual &&
     -+		cat >expect <<-EOF &&
     -+		Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})
     -+		fatal: ${SQ}$dirty_wt${SQ} contains modified or untracked files, use --force to delete it
     -+		EOF
     -+		test_cmp expect err &&
     ++		test_cmp expect.err err &&
      +		test_path_is_missing ../clean-wt &&
      +		test_path_is_file ../dirty-wt/untracked &&
      +		check_branches <<-\EOF
      +		current
      +		dirty
      +		main
     ++		no-worktree
      +		EOF
      +	)
      +'
      +
     -+test_expect_success '--remove-worktrees keeps a worktree in the middle of a rebase' '
     ++test_expect_success 'worktree remove --delete-integrated removes the worktree of a squashed branch' '
     ++	test_when_finished "rm -rf squashed-wt" &&
     ++	setup_repo_for_delete_merged &&
     ++	push_topic squashed-in-wt squashed-in-wt-one squashed-in-wt-two &&
     ++	squash_merge_upstream squashed-in-wt &&
     ++	(
     ++		cd repo &&
     ++		git fetch origin &&
     ++		git worktree add ../squashed-wt squashed-in-wt &&
     ++		squashed_wt=$(git -C ../squashed-wt rev-parse --show-toplevel) &&
     ++		squashed=$(git rev-parse --short squashed-in-wt) &&
     ++		landed=$(git rev-parse --short origin/next) &&
     ++
     ++		git worktree remove --delete-merged origin/next >actual 2>&1 &&
     ++		test_must_be_empty actual &&
     ++
     ++		git worktree remove --delete-integrated origin/next >actual 2>&1 &&
     ++		cat >expect <<-EOF &&
     ++		Removed worktree ${SQ}$squashed_wt${SQ}.
     ++		Deleted branch squashed-in-wt (was $squashed, landed as $landed).
     ++		EOF
     ++		test_cmp expect actual &&
     ++		test_path_is_missing ../squashed-wt &&
     ++		check_branches <<-\EOF
     ++		main
     ++		EOF
     ++	)
     ++'
     ++
     ++test_expect_success 'worktree remove --delete-merged keeps a worktree in the middle of a rebase' '
      +	test_when_finished "rm -rf rebasing-wt" &&
      +	setup_repo_for_delete_merged &&
      +	create_merged_branch rebasing &&
     @@ t/t3200-branch.sh: test_expect_success '--delete-merged names the worktree that
      +		rebasing_wt=$(git -C ../rebasing-wt rev-parse --show-toplevel) &&
      +		test_must_fail git -C ../rebasing-wt rebase --exec false HEAD~1 &&
      +
     -+		git branch --remove-worktrees --delete-merged origin/next >actual 2>&1 &&
     ++		git worktree remove --delete-merged origin/next >actual 2>&1 &&
      +
      +		echo "Skipping ${SQ}rebasing${SQ} (checked out in ${SQ}$rebasing_wt${SQ})" >expect &&
      +		test_cmp expect actual &&
     @@ t/t3200-branch.sh: test_expect_success '--delete-merged names the worktree that
      +	)
      +'
      +
     -+test_expect_success 'branch -d --remove-worktrees keeps the worktree of an unmerged branch' '
     -+	test_when_finished "rm -rf merged-wt unmerged-wt" &&
     ++test_expect_success 'worktree remove --delete-merged keeps a worktree in the middle of a bisect' '
     ++	test_when_finished "rm -rf bisecting-wt" &&
      +	setup_repo_for_delete_merged &&
     -+	create_merged_branch merged &&
     ++	create_merged_branch bisecting &&
      +	(
      +		cd repo &&
     -+		git checkout -b unmerged --track origin/next &&
     -+		git commit --allow-empty -m "unmerged work" &&
     -+		git checkout --detach origin/next &&
     -+		git worktree add ../merged-wt merged &&
     -+		git worktree add ../unmerged-wt unmerged &&
     -+		merged_wt=$(git -C ../merged-wt rev-parse --show-toplevel) &&
     -+		merged=$(git rev-parse --short merged) &&
     ++		git checkout --detach &&
     ++		git worktree add ../bisecting-wt bisecting &&
     ++		bisecting_wt=$(git -C ../bisecting-wt rev-parse --show-toplevel) &&
     ++		git -C ../bisecting-wt bisect start --no-checkout &&
      +
     -+		test_must_fail git branch -d --remove-worktrees \
     -+			merged unmerged >actual 2>err &&
     ++		git worktree remove --delete-merged origin/next >actual 2>&1 &&
      +
     -+		cat >expect <<-EOF &&
     -+		Removed worktree ${SQ}$merged_wt${SQ}.
     -+		Deleted branch merged (was $merged).
     -+		EOF
     ++		echo "Skipping ${SQ}bisecting${SQ} (checked out in ${SQ}$bisecting_wt${SQ})" >expect &&
      +		test_cmp expect actual &&
     -+		cat >expect <<-EOF &&
     -+		error: the branch ${SQ}unmerged${SQ} is not fully merged
     -+		hint: If you are sure you want to delete it, run ${SQ}git branch -D unmerged${SQ}
     -+		hint: Disable this message with "git config set --global advice.forceDeleteBranch false"
     ++		test_path_is_dir ../bisecting-wt &&
     ++		check_branches <<-\EOF
     ++		bisecting
     ++		main
     ++		EOF
     ++	)
     ++'
     ++
     ++test_expect_success 'worktree remove --delete-merged keeps a branch that is checked out twice' '
     ++	test_when_finished "rm -rf twice-wt twice-wt2" &&
     ++	setup_repo_for_delete_merged &&
     ++	create_merged_branch twice &&
     ++	(
     ++		cd repo &&
     ++		git checkout --detach &&
     ++		git worktree add ../twice-wt twice &&
     ++		git worktree add --force ../twice-wt2 twice &&
     ++
     ++		git worktree remove --delete-merged origin/next 2>err &&
     ++
     ++		test_grep "^Skipping ${SQ}twice${SQ} (checked out in " err &&
     ++		test_path_is_dir ../twice-wt &&
     ++		test_path_is_dir ../twice-wt2 &&
     ++		check_branches <<-\EOF
     ++		main
     ++		twice
      +		EOF
     -+		test_cmp expect err &&
     -+		test_path_is_missing ../merged-wt &&
     -+		test_path_is_dir ../unmerged-wt &&
     ++	)
     ++'
     ++
     ++test_expect_success 'worktree remove --delete-merged keeps the base of a branch with a locked worktree' '
     ++	test_when_finished "rm -rf lower-wt upper-wt" &&
     ++	setup_repo_for_delete_merged &&
     ++	create_merged_branch lower &&
     ++	(
     ++		cd repo &&
     ++		git checkout --detach &&
     ++		git branch --track upper lower &&
     ++		git worktree add ../lower-wt lower &&
     ++		git worktree add --lock ../upper-wt upper &&
     ++		upper_wt=$(git -C ../upper-wt rev-parse --show-toplevel) &&
     ++
     ++		git worktree remove --delete-merged origin/next \
     ++			--delete-merged lower >actual 2>&1 &&
     ++
     ++		echo "Skipping ${SQ}upper${SQ} (worktree ${SQ}$upper_wt${SQ} is locked)" >expect &&
     ++		test_cmp expect actual &&
     ++		test_path_is_dir ../lower-wt &&
      +		check_branches <<-\EOF
     ++		lower
      +		main
     -+		unmerged
     ++		upper
      +		EOF
      +	)
      +'
      +
     -+test_expect_success '--remove-worktrees requires deleting branches' '
     -+	test_must_fail git -C forked branch --remove-worktrees 2>err &&
     -+	echo "fatal: --remove-worktrees can only be used when deleting branches" >expect &&
     -+	test_cmp expect err
     ++test_expect_success 'worktree remove --delete-merged does not take a worktree' '
     ++	test_expect_code 129 git -C forked worktree remove --delete-merged origin wt
      +'
      +
       test_expect_success "branch -d still deletes a deleteMerged=false branch" '
  -:  ---------- > 12:  10831ac43b worktree remove: let --delete-merged take --force
  -:  ---------- > 13:  892ba88f26 worktree remove: let --delete-merged take --force twice

-- 
gitgitgadget
