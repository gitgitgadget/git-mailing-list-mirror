Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108993;
	b=QqS4aP0aJv1I4g4tUP7/GL9kdvoSVXTORLW1/BKEZraslxyE18FuCIpxa5hlLCZw1j8s
	 xClXEhN0ehA1r/80pjYo7bnuBC6E8PEw87Kwrd4SbXkPlyl4fGHnGXjk21hZuCPStp5fy
	 IFveHxnME14nuRktC8hIjjpNuPv15vcUl4YYFIKJQtIzzs84Qq6AD1r8R/kbnjNyzOxq7
	 CXe3mlLpVuzX6BuATLgzniYR9e8n/2RImhnQozHBLuS5lv6kyxlZBQs6HJqo60QrJu8zB
	 gdabp7A0M1xzpSd+BimF0hFUoWz57Gxt93Bx6vCHoHsniKMGMPphIbLuLBOggg/y4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=77rvUiyYAJLw2t94/67RlIWwGdLv5leA1DkmQjYXTfY=;
	b=jdoKdTtzY9ja4sswJeCkCW4fdKs9sJg7QO96zVytswqH/uLp5f2ma+HDZcKcdJbJf1zU
	 awrPTr1Ez/rcGvQH8AvZXwjnL7wVwKWgWJ1CYDElUYwFBowl4pY22z1xBsHlqUYdVd5u2
	 mk2duLPfXl08U2SDNtMeSvUtXmyThpZOu9LhNxCDK6QQb8bUdH1kOpGIFEGzHDoxrk0ih
	 zv7Zw4KRwjfSIzJweRhO56e0/Fl/uPlTBaWtSPCn5iOlPVzblFw3ez5qdYgIVZ2Un85M3
	 IypPdDp5IEVXXRL+3Qd4YDsP/tUp6zAhUK9pLLzfITMCWK+vgHekur4M4aMgxLjBJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RKVe5/CS";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B872606A696
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B872606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKVe5/CS
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f721f49a7eso16436775ad.1
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108992; x=1798713792; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77rvUiyYAJLw2t94/67RlIWwGdLv5leA1DkmQjYXTfY=;
        b=RKVe5/CSyaAUp7gWnoUX2AVZruk6eB47yahQmzCEX7VDJ2X1w6eii+GUdhimvEmWH7
         WMMcOODBXP4voVOT9Fz5RkylmjF9HzTIPr2iz+8ghjTQoib2iPdyNvfRiClWXicvUi9w
         KO9/5V0aA7ldExtDUQPgYvQmwonmmEf05Z64nGjQ/tWaN5M0dYDZnqvJD+rHsXBdF4Nn
         BXCgpiQjfFYtK8NMiPIKM58tUjdbNZdfZKeb7Mc/ZI1eK/gXWLKpJoqDFwcB6OEVVpgl
         BylI5e/SqQqkRMkAA43+TY7FcBw/HqLHnmDFqqsNbWGy/cbYuYZ1lSYnRw0tTmus8Ijg
         TSqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108992; x=1798713792;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77rvUiyYAJLw2t94/67RlIWwGdLv5leA1DkmQjYXTfY=;
        b=bH4g+1XxUgkTutEC/JGt90Gebg2phwb8xoBsfzp9+A5kX1u0I5c0fOz7kjmFrEtSmY
         gviLxpaV3dR+kNU/T+LStBHUG7iYEL0148ahIsiZ1GXJ+LaEs0jwYZyQpmjYZ0QBMfVY
         /K9hOMjbJ/ObnHEGOWWkWhMRy+18lQmQwvlIe9LBXJ8BCBn6OXXy7dRH9taeIfAmvXP3
         AFkIhNYHsExtxRaPOFzAJcU+d6DnekvF/Fi4zjmQVVkVTlWcuXTQHLfMO2v2g/F8tCBV
         A+ttJJ0kEZRjOSSnppohMJW1g/9mPc1WU5+Wb11ZyaD2+3ijLd5MohOeFh05Nxeztxi7
         wqAQ==
X-Gm-Message-State: AB4q+uELled8Uxvvz5xHi7QWn9Y3epxXcWrHgN5KGZSzDoddN/6td6vt
	xTnZXXrLNrCFWghjhfa1yGz3KWe8B/ESMuiPnRDwd4V6oKpd6AXKx/s4M9xMMoRQ
X-Gm-Gg: AZFdTZdHOf7Gh8lnp0iDLgJgGi8YMGpU0qQAw/assIgWPEJMti3obL7WzUcSaxsMRvR
	oA3fpLy8tXAI01DKKS4AfQUBXDKJ5LMbR9rNKbRNWaHLHPeSyffKaVBEnIWez2x1fIfTYPhRclJ
	9kN2f7nNtDfqmjOd4pMutF7TwPEE4Lp2eopDYnuqnZAsKbWWCdm/ccCeEcrhlqrhpwbgKJ/dUhs
	F5znvXR0Ecc04TQw3/QFVkeFO1yHNweKrHDnALWqealDZIS3meTql6GyoNZSXLWICErvCVXbt/e
	DVXyNRqYOFn5++j9hfWjP1qNAcUlxobfspNBRnjHGyMymgBIxHNGcw9hLPK9qiwP/yzF4fmdiJX
	SaC4DDPBjU5DtPnN6/dXGEgSLRc60+At0Klxb+eI3EyUjm3mxVDkzYEiFCGgRHV6hIjYgqq1OYU
	gIZFpKSX7tfm1VRnXaUIZGNNiShrfN3cniYVn9cElrcMLOA2uJkn0KCi5a/FMApw9QOpDAEBJue
	w0Tq08pDdqRrR8ceYJ6b7ZgtzTdiSY4k/3wzGmpoqMjpO7IYsxM4/UkOOI/v4rFBS/OGJ2vw1DG
	ZWnl57mrGYIDvFWf2mHqUhio4JiXUcPCXh8JJKUnUQetPElYqY9nVtg=
X-Received: by 2002:a17:902:ef4e:b0:2f7:4025:d0e with SMTP id d9443c01a7336-2f772395ccdmr64757345ad.32.1798108992398;
        Thu, 24 Dec 2026 02:43:12 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm83406765ad.35.2026.12.24.02.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:11 -0800 (PST)
Message-Id: <4f675c10ab8218e6edcf2efe9c86f5ed492e2967.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:57 +0000
Subject: [PATCH v13 11/13] worktree remove: add --delete-merged and
 --delete-integrated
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
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

Someone who keeps one worktree per topic ends up with a directory for
every topic that has landed, each with its own checkout and build output
taking up disk space. "git branch --delete-merged" skips the branches
checked out there, so cleaning up takes a pipeline through "git
for-each-ref" and "git worktree remove" first.

Let "git worktree remove" find those worktrees. --delete-merged and
--delete-integrated pick the same branches as the options of "git
branch" with these names, limited to branches that are checked out in a
worktree. The worktree is removed together with its branch:

    $ git worktree remove --delete-integrated origin
    Removed worktree '/src/proj-topic'.
    Deleted branch topic (was 1a2b3c4, landed as 5d6e7f8).

A worktree with modified or untracked files, a locked one and one with
submodules are kept along with their branch, and the reason is printed:

    Skipping 'other' (worktree '/src/proj-other' is locked)

The main worktree, the one the command runs in and one in the middle of
a rebase or bisect are always kept. Ignored files such as build output
go with the worktree.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-branch.adoc   |   3 +-
 Documentation/git-worktree.adoc |  16 +++
 branch.c                        |  64 ++++++++++--
 branch.h                        |   4 +
 builtin/worktree.c              |  29 +++++-
 t/t3200-branch.sh               | 175 ++++++++++++++++++++++++++++++++
 6 files changed, 278 insertions(+), 13 deletions(-)

diff --git a/Documentation/git-branch.adoc b/Documentation/git-branch.adoc
index 20945a35ee..17abc1b7ec 100644
--- a/Documentation/git-branch.adoc
+++ b/Documentation/git-branch.adoc
@@ -219,7 +219,8 @@ A branch is not deleted when:
 +
 --
 * its configured upstream ref no longer exists,
-* it is checked out in any worktree,
+* it is checked out in any worktree (`git worktree remove` has an option
+  with the same name for those, see linkgit:git-worktree[1]),
 * pushing it to the remote configured by
   `branch.<name>.remote` would update its upstream, so it cannot be
   distinguished from a branch that just looks fully merged right
diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 630204ffd0..f5908f1acd 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -16,6 +16,8 @@ git worktree lock [--reason <string>] <worktree>
 git worktree move <worktree> <new-path>
 git worktree prune [-n] [-v] [--expire <expire>]
 git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>
+git worktree remove [-n] [-q] (--delete-merged <pattern>)...
+git worktree remove [-n] [-q] (--delete-integrated <pattern>)...
 git worktree repair [<path>...]
 git worktree unlock <worktree>
 
@@ -207,6 +209,20 @@ To remove a locked worktree, specify `--force` twice.
 	the branch and the worktree are kept, even with `--force`. This is
 	the reverse of `add -b`.
 
+`--delete-merged <pattern>`::
+`--delete-integrated <pattern>`::
+	With `remove`, find the branches that the option of the same name
+	in linkgit:git-branch[1] would delete if they were not checked out
+	in a linked worktree, then remove those worktrees and delete the
+	branches. Branches without a worktree are left alone. This option
+	can be given more than once.
++
+A worktree with modified or untracked files, a locked worktree and a
+worktree with submodules are kept, and so is their branch. So are the main
+worktree, the worktree the command runs in and a worktree in the middle of
+a rebase or bisect. The reason is printed for each of them. Files that are
+ignored by Git, such as build output, are deleted with the worktree.
+
 `-d`::
 `--detach`::
 	With `add`, detach `HEAD` in the new worktree. See "DETACHED HEAD"
diff --git a/branch.c b/branch.c
index ffa874c761..46e98f4efe 100644
--- a/branch.c
+++ b/branch.c
@@ -8,6 +8,7 @@
 #include "commit-slab.h"
 #include "diff.h"
 #include "diffcore.h"
+#include "dir.h"
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
@@ -1603,19 +1604,54 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 	return true;
 }
 
-static bool kept_by_worktree(const char *branch_name,
-			     unsigned int flags)
+static bool worktree_blocks_removal(struct worktree *wt, struct strbuf *reason)
+{
+	if (worktree_lock_reason(wt)) {
+		strbuf_addf(reason, _("worktree '%s' is locked"), wt->path);
+		return true;
+	}
+	if (validate_worktree(wt, reason, WT_VALIDATE_WORKTREE_MISSING_OK))
+		return true;
+	if (!file_exists(wt->path))
+		return false;
+	if (worktree_has_submodules(wt)) {
+		strbuf_addf(reason, _("worktree '%s' contains submodules"),
+			    wt->path);
+		return true;
+	}
+	if (worktree_has_changes(wt)) {
+		strbuf_addf(reason,
+			    _("worktree '%s' contains modified or untracked files"),
+			    wt->path);
+		return true;
+	}
+	return false;
+}
+
+static bool kept_by_worktree(struct worktree **worktrees,
+			     const char *branch_name, unsigned int flags)
 {
 	char *refname = xstrfmt("refs/heads/%s", branch_name);
 	const char *path = branch_checked_out(refname);
+	struct worktree *wt = NULL;
+	struct strbuf reason = STRBUF_INIT;
+	bool kept = false;
+
+	if (path && worktrees)
+		wt = removable_worktree(worktrees, refname);
+	if (wt) {
+		kept = worktree_blocks_removal(wt, &reason);
+	} else if (path) {
+		strbuf_addf(&reason, _("checked out in '%s'"), path);
+		kept = true;
+	}
+	if (kept && !(flags & DELETE_BRANCH_QUIET))
+		fprintf(stderr, _("Skipping '%s' (%s)\n"),
+			branch_name, reason.buf);
 
+	strbuf_release(&reason);
 	free(refname);
-	if (!path)
-		return false;
-	if (!(flags & DELETE_BRANCH_QUIET))
-		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
-			branch_name, path);
-	return true;
+	return kept;
 }
 
 int delete_merged_branches(const struct strvec *upstreams,
@@ -1631,8 +1667,12 @@ int delete_merged_branches(const struct strvec *upstreams,
 	size_t searches_nr = 0, searches_alloc = 0;
 	struct strvec branches_to_delete = STRVEC_INIT;
 	struct strbuf key = STRBUF_INIT;
+	struct worktree **worktrees = NULL;
 	int ret = 0;
 
+	if (flags & DELETE_BRANCH_REMOVE_WORKTREES)
+		worktrees = get_worktrees(the_repository);
+
 	for (size_t i = 0; i < upstreams->nr; i++)
 		if (ref_filter_forked_add(&filter, upstreams->v[i]) < 0)
 			die(_("'%s' is not a valid branch or pattern"),
@@ -1650,6 +1690,8 @@ int delete_merged_branches(const struct strvec *upstreams,
 
 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
 			BUG("filter returned non-branch ref '%s'", branch_refname);
+		if (worktrees && !branch_checked_out(branch_refname))
+			continue;
 
 		branch = branch_get(branch_name);
 		upstream_refname = branch_get_upstream(branch, NULL);
@@ -1680,7 +1722,7 @@ int delete_merged_branches(const struct strvec *upstreams,
 		}
 
 		if (!opted_out_of_delete_merged(&key, branch_name, flags) &&
-		    !kept_by_worktree(branch_name, flags))
+		    !kept_by_worktree(worktrees, branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1690,7 +1732,7 @@ int delete_merged_branches(const struct strvec *upstreams,
 
 		if (strmap_contains(&landed_commits, branch_name) &&
 		    !opted_out_of_delete_merged(&key, branch_name, flags) &&
-		    !kept_by_worktree(branch_name, flags))
+		    !kept_by_worktree(worktrees, branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1728,6 +1770,8 @@ int delete_merged_branches(const struct strvec *upstreams,
 	strmap_clear(&landed_commits, 0);
 	strset_clear(&protected_branch_names);
 	strset_clear(&deletable_branch_names);
+	if (worktrees)
+		free_worktrees(worktrees);
 	ref_array_clear(&candidates);
 	ref_filter_clear(&filter);
 	return ret;
diff --git a/branch.h b/branch.h
index 353b70a28d..ae46a19520 100644
--- a/branch.h
+++ b/branch.h
@@ -205,6 +205,10 @@ int delete_branches(int argc, const char **argv, int kinds,
  * another form. 'argv' is a NULL-terminated list of patterns that limits
  * which branches are looked at.
  *
+ * With DELETE_BRANCH_REMOVE_WORKTREES, only look at branches that are checked
+ * out in a worktree, and remove that worktree together with the branch. A
+ * branch is kept if its worktree is unclean, locked or has submodules.
+ *
  * Returns 0 on success, or 1 if any of the branches could not be deleted.
  */
 int delete_merged_branches(const struct strvec *upstreams,
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 5116aaad7d..f58c3f5a8a 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -40,7 +40,9 @@
 #define BUILTIN_WORKTREE_PRUNE_USAGE \
 	N_("git worktree prune [-n] [-v] [--expire <expire>]")
 #define BUILTIN_WORKTREE_REMOVE_USAGE \
-	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>")
+	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>"), \
+	N_("git worktree remove [-n] [-q] (--delete-merged <pattern>)..."), \
+	N_("git worktree remove [-n] [-q] (--delete-integrated <pattern>)...")
 #define BUILTIN_WORKTREE_REPAIR_USAGE \
 	N_("git worktree repair [<path>...]")
 #define BUILTIN_WORKTREE_UNLOCK_USAGE \
@@ -1366,6 +1368,8 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 			   struct repository *repo UNUSED)
 {
 	int force = 0, dry_run = 0, quiet = 0, delete_branch = 0;
+	struct strvec delete_merged = STRVEC_INIT;
+	struct strvec delete_integrated = STRVEC_INIT;
 	unsigned int flags = DELETE_BRANCH_REMOVE_WORKTREES;
 	struct option options[] = {
 		OPT__FORCE(&force,
@@ -1375,6 +1379,12 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 		OPT__QUIET(&quiet, N_("suppress informational messages")),
 		OPT_BOOL(0, "delete-branch", &delete_branch,
 			 N_("also delete the branch checked out in the worktree")),
+		OPT_CALLBACK_F(0, "delete-merged", &delete_merged, N_("pattern"),
+			N_("remove worktrees together with their merged branches whose upstream matches <pattern> (repeatable)"),
+			PARSE_OPT_NONEG, parse_opt_strvec),
+		OPT_CALLBACK_F(0, "delete-integrated", &delete_integrated, N_("pattern"),
+			N_("like --delete-merged, but also for branches whose changes landed upstream (repeatable)"),
+			PARSE_OPT_NONEG, parse_opt_strvec),
 		OPT_END()
 	};
 	struct worktree **worktrees, *wt;
@@ -1383,13 +1393,28 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 	int ret = 0;
 
 	ac = parse_options(ac, av, prefix, options, git_worktree_remove_usage, 0);
+	die_for_incompatible_opt3(delete_branch, "--delete-branch",
+				  !!delete_merged.nr, "--delete-merged",
+				  !!delete_integrated.nr, "--delete-integrated");
 	if (quiet)
 		flags |= DELETE_BRANCH_QUIET;
 	if (force)
 		flags |= DELETE_BRANCH_FORCE_WORKTREES;
 	if (dry_run)
 		flags |= DELETE_BRANCH_DRY_RUN;
-	if (ac != 1)
+
+	if (!ac && delete_merged.nr) {
+		ret = delete_merged_branches(&delete_merged, av, flags);
+		strvec_clear(&delete_merged);
+		return ret;
+	}
+	if (!ac && delete_integrated.nr) {
+		ret = delete_merged_branches(&delete_integrated, av,
+					     flags | DELETE_BRANCH_INTEGRATED);
+		strvec_clear(&delete_integrated);
+		return ret;
+	}
+	if (ac != 1 || delete_merged.nr || delete_integrated.nr)
 		usage_with_options(git_worktree_remove_usage, options);
 
 	worktrees = get_worktrees(the_repository);
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index dc53fc2148..d704be89ca 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2682,6 +2682,181 @@ test_expect_success '--delete-merged names the worktree that keeps a merged bran
 	)
 '
 
+test_expect_success 'worktree remove --delete-merged removes clean worktrees' '
+	test_when_finished "rm -rf clean-wt dirty-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch clean &&
+	create_merged_branch dirty &&
+	create_merged_branch no-worktree &&
+	create_merged_branch current &&
+	(
+		cd repo &&
+		git worktree add ../clean-wt clean &&
+		git worktree add ../dirty-wt dirty &&
+		echo work >../dirty-wt/untracked &&
+		repo=$(git rev-parse --show-toplevel) &&
+		clean_wt=$(git -C ../clean-wt rev-parse --show-toplevel) &&
+		dirty_wt=$(git -C ../dirty-wt rev-parse --show-toplevel) &&
+		clean=$(git rev-parse --short clean) &&
+		cat >expect.err <<-EOF &&
+		Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})
+		Skipping ${SQ}dirty${SQ} (worktree ${SQ}$dirty_wt${SQ} contains modified or untracked files)
+		EOF
+
+		git worktree remove --dry-run --delete-merged origin/next >actual 2>err &&
+		cat >expect <<-EOF &&
+		Would remove worktree ${SQ}$clean_wt${SQ}.
+		Would delete branch clean (was $clean).
+		EOF
+		test_cmp expect actual &&
+		test_cmp expect.err err &&
+		test_path_is_dir ../clean-wt &&
+
+		git worktree remove --delete-merged origin/next >actual 2>err &&
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$clean_wt${SQ}.
+		Deleted branch clean (was $clean).
+		EOF
+		test_cmp expect actual &&
+		test_cmp expect.err err &&
+		test_path_is_missing ../clean-wt &&
+		test_path_is_file ../dirty-wt/untracked &&
+		check_branches <<-\EOF
+		current
+		dirty
+		main
+		no-worktree
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-integrated removes the worktree of a squashed branch' '
+	test_when_finished "rm -rf squashed-wt" &&
+	setup_repo_for_delete_merged &&
+	push_topic squashed-in-wt squashed-in-wt-one squashed-in-wt-two &&
+	squash_merge_upstream squashed-in-wt &&
+	(
+		cd repo &&
+		git fetch origin &&
+		git worktree add ../squashed-wt squashed-in-wt &&
+		squashed_wt=$(git -C ../squashed-wt rev-parse --show-toplevel) &&
+		squashed=$(git rev-parse --short squashed-in-wt) &&
+		landed=$(git rev-parse --short origin/next) &&
+
+		git worktree remove --delete-merged origin/next >actual 2>&1 &&
+		test_must_be_empty actual &&
+
+		git worktree remove --delete-integrated origin/next >actual 2>&1 &&
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$squashed_wt${SQ}.
+		Deleted branch squashed-in-wt (was $squashed, landed as $landed).
+		EOF
+		test_cmp expect actual &&
+		test_path_is_missing ../squashed-wt &&
+		check_branches <<-\EOF
+		main
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-merged keeps a worktree in the middle of a rebase' '
+	test_when_finished "rm -rf rebasing-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch rebasing &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../rebasing-wt rebasing &&
+		rebasing_wt=$(git -C ../rebasing-wt rev-parse --show-toplevel) &&
+		test_must_fail git -C ../rebasing-wt rebase --exec false HEAD~1 &&
+
+		git worktree remove --delete-merged origin/next >actual 2>&1 &&
+
+		echo "Skipping ${SQ}rebasing${SQ} (checked out in ${SQ}$rebasing_wt${SQ})" >expect &&
+		test_cmp expect actual &&
+		test_path_is_dir ../rebasing-wt &&
+		check_branches <<-\EOF
+		main
+		rebasing
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-merged keeps a worktree in the middle of a bisect' '
+	test_when_finished "rm -rf bisecting-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch bisecting &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../bisecting-wt bisecting &&
+		bisecting_wt=$(git -C ../bisecting-wt rev-parse --show-toplevel) &&
+		git -C ../bisecting-wt bisect start --no-checkout &&
+
+		git worktree remove --delete-merged origin/next >actual 2>&1 &&
+
+		echo "Skipping ${SQ}bisecting${SQ} (checked out in ${SQ}$bisecting_wt${SQ})" >expect &&
+		test_cmp expect actual &&
+		test_path_is_dir ../bisecting-wt &&
+		check_branches <<-\EOF
+		bisecting
+		main
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-merged keeps a branch that is checked out twice' '
+	test_when_finished "rm -rf twice-wt twice-wt2" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch twice &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../twice-wt twice &&
+		git worktree add --force ../twice-wt2 twice &&
+
+		git worktree remove --delete-merged origin/next 2>err &&
+
+		test_grep "^Skipping ${SQ}twice${SQ} (checked out in " err &&
+		test_path_is_dir ../twice-wt &&
+		test_path_is_dir ../twice-wt2 &&
+		check_branches <<-\EOF
+		main
+		twice
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-merged keeps the base of a branch with a locked worktree' '
+	test_when_finished "rm -rf lower-wt upper-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch lower &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git branch --track upper lower &&
+		git worktree add ../lower-wt lower &&
+		git worktree add --lock ../upper-wt upper &&
+		upper_wt=$(git -C ../upper-wt rev-parse --show-toplevel) &&
+
+		git worktree remove --delete-merged origin/next \
+			--delete-merged lower >actual 2>&1 &&
+
+		echo "Skipping ${SQ}upper${SQ} (worktree ${SQ}$upper_wt${SQ} is locked)" >expect &&
+		test_cmp expect actual &&
+		test_path_is_dir ../lower-wt &&
+		check_branches <<-\EOF
+		lower
+		main
+		upper
+		EOF
+	)
+'
+
+test_expect_success 'worktree remove --delete-merged does not take a worktree' '
+	test_expect_code 129 git -C forked worktree remove --delete-merged origin wt
+'
+
 test_expect_success "branch -d still deletes a deleteMerged=false branch" '
 	setup_repo_for_delete_merged &&
 	create_merged_branch kept &&
-- 
gitgitgadget

