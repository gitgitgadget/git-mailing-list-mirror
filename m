Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209395;
	b=h7rimgXqIvBEmvp6W1nXbooDxoOfZdSnnrEuDAL5YcRvdB+2L/uLiJ6/WHlVVEx+QP5g
	 IhSe1Oc8RRwheMImLXhqmE/OvlLLfPbuC/CrdkuDoVRCbbSJTgG79jaoOBzOPQRvJIOgE
	 e/8npKRH+ZEI3ROf52mujAfV5E+Aln1N4ctywMYcyGUkgMPCKWGMfx00nGa8EnRm36zGh
	 5dHsyjnlg/zNnWkmr6wrlyny7zXFCkd4qtOCsmYRLe8sIf2wiAWrqQR2xNVZxPC5VQOu1
	 +eZEuomB8uw98OWb5xDSJi4LbAIlEl3+1WX8xq9H1O7wokPgfLOHHBDdd8/8uwq8D9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0BnWGE/6pR/n4UCxUWnXlXFnf+yUTaaAoFlMP7n7ak=;
	b=FHEBY5fhcfWLymB+GWNQdAsWE+MTuFwg8LuouraXR/V68lg1ssHpIBYxfJFMxcploMh5
	 bKVfTtzkdtagDKKZg/uvtO04zaqKiEW0Vh+vz5TnR/400qlXPHu5eTMHSMeBYTabFP+ES
	 Ph+Dl4WvuMhvgeSv6O4L5jAJ4HkbAvWDqJIKuWBAG87Fx46jIzLC2L3l9qynAwfnODvWn
	 bJIk4czKietdQYQ22URGSEzuk37DMhU3jxyF12g4qLzGaFl6AJUjL+97pptv/Us6DuXWu
	 zfajPYy/ihZK6p0bDs8C+u0J3oDt1GTZXJTaPOTVFsPdvsWdickGF3oQhfOMQv7CISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edz6FSSB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9B9606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edz6FSSB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so5514565eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209394; x=1798814194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0BnWGE/6pR/n4UCxUWnXlXFnf+yUTaaAoFlMP7n7ak=;
        b=edz6FSSBLm/LS7+EuN28VIRkwNOX8EZBvDHPrccQBTtmZgGkU0oqtjVzwGhavtzb8X
         1PfoeoCL4IMeTB+eB4661ZEkSzcTKAS0RkwfvgLC2yr5aIkvX9SEFdq75ZdF/S6KmxbY
         eazBiLpv8HNhiJDNPVtFg5RfV62iR7elJSq2yvsl/AWqIpkSjkkZOlclVYP5AEjB0t1H
         iZUkqVsojF0aJoQ6p1ftdrBIgbMD/ZrW6UUAjKfYGJc156W1lGPM7VsQBuyqbLIK/OFZ
         JYvS8JVWaZI0Gf5FOfOE3ca4cVxgTflHkwA9byE/0FJtLjaDxgHu3cVUKqADkYLn7czh
         gv8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209394; x=1798814194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0BnWGE/6pR/n4UCxUWnXlXFnf+yUTaaAoFlMP7n7ak=;
        b=nfjdyJPI41tAGDBlRAEMiVSsXp2udVsu2uueBqOGRNP4kJYfnKEIsifh18EGHCXXRT
         bQQe0xH07G9LKL95Mmye8Mp9sPXGdquDiqjakmRo/rD94p5b1QyMjoYSEvpllbcfHOXn
         9B9aXyPV7T1zjKGDirp/9dgTAU22T0I7iwnNsKKGhbcM9GjsJq5whf8++19Mf5gYgZS4
         AD7E93TDMGdE9KmQBgj63+un/5nVWmyZtquH9puwoNlTN/z42JtIm0mSXhuCmjSpR+sd
         eDMv5kM/jBDWld9WZRR63LJoVwaGTkaNwJZnBSjTBX4ODU12sl+9Zi4taAaqYtyKdUEL
         w0kQ==
X-Gm-Message-State: AB4q+uEwi5v58aOBe1r2f1UcG9iY5F0j/MzUIdELLJSXQ79N0wIzf03p
	Vz5hY9T4DrFx/XspzaZhwetGiy8b99ZmIWfMP8HDD3y9qujY3EE2DD775YqfWg==
X-Gm-Gg: AZFdTZec+pc+LfHaEl70OCEKx2raj5aYcv6fdwlN1qU9prK9+ksTFryGDkBV0+oEDCM
	qjldoY1aXuHMDZkbapEnai55q2SL23BUkevqkxkpFM07BHzp57U0bHKQNpBqL90mSTjpqQjHaAn
	gpXbL1RDUQ0lzLRkB4WvChJ4XkbdFsVe8TDCv0ky9iOzkL2vUaq0PR+aEqrfrHTN7a33itpgAtS
	6Z9loRS5wwUmto+pf91uUymdxMJXUd4L8HtBcifSnJPprKENPmP21dFSxKDwlv84a46t+/NmS8i
	mfKXi/Y+pSsh16iXe3Q4JQnsBAkpEJKiJ1Of+6YzI39U7K95g5hi8CEdnGV1hGmpKfXE78D0hxG
	Desz52iw1rZoPknMSIxcElX4x6FOPdJKEhnzr9l7HShHZBaj7WyiVIt1Nqeewoxi5Y0vXvpGe4m
	iX4AHjGzBgOTBwgsOhoWaIjrb7mT3k0VoJCWqtsKZ3o8mHVhn6IMRluHjlsQS3sK2jLEYIrvEzV
	cyCz3s1pvS2baNobTctcqRJV4B1IwrGi9/lHQEI84LcXUQTC3aa2BjdGAdYmRov4Xel0Znx0meh
	rrtCXDCwmjStzS7JV+8bhriJwP4wgFYSD1wlWA0tF0+HN9Ja9MDxrU0K9TTEhzd3qtn5nnqGz/t
	ErzjvKyc/qVEdFbNqcitNedIDDBe5RYZK2BzvfL198Q==
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr1490172eec.29.1798209393782;
        Fri, 25 Dec 2026 06:36:33 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm33965577eec.0.2026.12.25.06.36.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:36:33 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v4 3/4] history: refuse to rewrite branches used by other worktrees
Date: Fri, 25 Dec 2026 20:06:15 +0530
Message-ID: <20261225143616.96847-4-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143616.96847-1-aniketgupta3001@gmail.com>
References: <20261219133346.87129-1-aniketgupta3001@gmail.com>
 <20261225143616.96847-1-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

By default "git history" rewrites every local branch that descends from
the commit it changes. If another worktree has such a branch checked
out, the branch moves but the index and working tree of that worktree
stay behind, so it can show the rewrite as staged changes. If a worktree
is in the middle of rebasing the branch, "git rebase --continue" later
fails because the branch is not where the rebase expects it.

"git branch -f" refuses to move such branches and "git rebase
--update-refs" skips them. Do the same here: before replaying anything
look for local branches that contain the commit and are used by a
worktree and refuse to go on if there is one. branch.c already records
the branches that a worktree has checked out, is rebasing or bisecting.
It also records the ones that a "rebase --update-refs" is going to
update, which is_shared_symref() does not see. Updating clean worktrees
would be another way, but refusing is simpler. Refuse with --dry-run as
well because it will show what a real run will do.

The branch that the current worktree has checked out is fine, since the
command already takes care of the index and working tree of that
worktree: "drop" updates them, "reword", "split" and "squash" keep the
tree of the tip, and "fixup" takes the staged changes.

branch_checked_out() reports that branch too, and it keeps only one
worktree per branch. Add branch_used_elsewhere(), which skips only the
checkout of the current worktree. It also handles a bare repository,
which has no such worktree, and a branch that two worktrees have checked
out.

--update-refs=head leaves the other branches alone and only refuses if
the branch that HEAD points to is used by another worktree, or if a
rebase is in progress in the current worktree.

Refuse to rewrite HEAD while a rebase is in progress, with either
--update-refs mode, since "git rebase --abort" would throw the result
away.

Mention --update-refs=head with the existing advice.historyUpdateRefs
hint, but only if HEAD contains the commit and --update-refs=head would
not refuse as well. Apply the latter condition to the hint of "squash",
too.

Reported-by: Toon Claes <toon@iotcl.com>
Reported-by: Nikita Bobko <nikita@nbobko.com>
Helped-by: Phillip Wood <phillip.wood123@gmail.com>
Helped-by: Toon Claes <toon@iotcl.com>
Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 Documentation/config/advice.adoc |   7 +-
 Documentation/git-history.adoc   |  12 ++
 branch.c                         |  23 ++
 branch.h                         |   7 +
 builtin/history.c                | 124 ++++++++++-
 t/t3450-history.sh               | 359 +++++++++++++++++++++++++++++++
 6 files changed, 521 insertions(+), 11 deletions(-)

diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
index 3d91c90eda..5d8264da13 100644
--- a/Documentation/config/advice.adoc
+++ b/Documentation/config/advice.adoc
@@ -60,9 +60,10 @@ all advice messages.
 		Shown when the user tries to delete a not fully merged
 		branch without the force option set.
 	historyUpdateRefs::
-		Shown when `git history squash` refuses because a local branch
-		cannot be rewritten as a descendant of the squashed commit, to
-		tell the user about `--update-refs=head`.
+		Shown when `git history` refuses to rewrite a local branch that a
+		worktree uses, or when `squash` cannot rewrite a local branch as
+		a descendant of the squashed commit, to suggest
+		`--update-refs=head` if that would work.
 	ignoredHook::
 		Shown when a hook is ignored because the hook is not
 		set as executable.
diff --git a/Documentation/git-history.adoc b/Documentation/git-history.adoc
index c133708561..ac7ac09663 100644
--- a/Documentation/git-history.adoc
+++ b/Documentation/git-history.adoc
@@ -216,6 +216,18 @@ empty.
 	`branches`, all local branches that point to commits which are
 	descendants of the original commit will be rewritten. With `head`, only
 	the current `HEAD` reference will be rewritten. Defaults to `branches`.
++
+A branch that is checked out in another worktree cannot be rewritten,
+because the index and working tree of that worktree would no longer
+match it. A branch that is being rebased, or that a `rebase --update-refs`
+is going to update, cannot be rewritten either, because the rebase would
+then fail or discard the rewrite. A branch that is being bisected is also
+refused: a rewrite gives the commits new IDs, so bisect could end up
+reporting a commit that is no longer on the branch. With `branches`, the
+command refuses to run if it would rewrite any such branch. With `head`,
+the current branch is the only one it can rewrite, so no other branch is
+checked. In both modes the command also refuses to rewrite `HEAD` while a
+rebase is in progress in the current worktree.
 
 EXAMPLES
 --------
diff --git a/branch.c b/branch.c
index 0d2dd7bf35..09a776b20c 100644
--- a/branch.c
+++ b/branch.c
@@ -405,6 +405,7 @@ struct checked_out_branches {
 	struct strmap paths;
 	/* Like "paths", without the "update-ref" branches. */
 	struct strmap worktree_paths;
+	char *current_worktree_path;
 };
 
 static void register_checked_out_branch(struct checked_out_branches *branches,
@@ -451,6 +452,9 @@ get_checked_out_branches(struct repository *r)
 		if (wt->is_bare)
 			continue;
 
+		if (wt->is_current)
+			branches->current_worktree_path = xstrdup(wt->path);
+
 		if (wt->head_ref) {
 			register_checked_out_branch(branches,
 						    "", wt->head_ref, wt->path,
@@ -506,6 +510,7 @@ void checked_out_branches_free(struct checked_out_branches *branches)
 		free(branches->items[i].path);
 	}
 	free(branches->items);
+	free(branches->current_worktree_path);
 	strmap_clear(&branches->paths, 0);
 	strmap_clear(&branches->worktree_paths, 0);
 	free(branches);
@@ -535,6 +540,24 @@ const char *branch_bisecting(struct repository *r, const char *refname)
 	return NULL;
 }
 
+const char *branch_used_elsewhere(struct repository *r, const char *refname)
+{
+	struct checked_out_branches *branches = get_checked_out_branches(r);
+	const char *current = branches->current_worktree_path;
+
+	for (size_t i = 0; i < branches->nr; i++) {
+		struct checked_out_branch *b = &branches->items[i];
+
+		if (strcmp(refname, b->refname))
+			continue;
+		if (b->kind == BRANCH_CHECKOUT_KIND_CHECKOUT &&
+		    current && !strcmp(b->path, current))
+			continue;
+		return b->path;
+	}
+	return NULL;
+}
+
 /*
  * Check if a branch 'name' can be created as a new branch; die otherwise.
  * 'force' can be used when it is OK for the named branch already exists.
diff --git a/branch.h b/branch.h
index 40101454af..460077ca40 100644
--- a/branch.h
+++ b/branch.h
@@ -134,6 +134,13 @@ const char *branch_checked_out_worktree(struct repository *r,
  */
 const char *branch_bisecting(struct repository *r, const char *refname);
 
+/*
+ * Like branch_checked_out(), but ignore the checkout of the current
+ * worktree of 'r'. A branch that the current worktree is rebasing or
+ * bisecting is still reported.
+ */
+const char *branch_used_elsewhere(struct repository *r, const char *refname);
+
 /*
  * Check if 'name' can be a valid name for a branch; die otherwise.
  * Return 1 if the named branch already exists; return 0 otherwise.
diff --git a/builtin/history.c b/builtin/history.c
index cae5690d96..86abc38055 100644
--- a/builtin/history.c
+++ b/builtin/history.c
@@ -2,6 +2,7 @@
 
 #include "builtin.h"
 #include "advice.h"
+#include "branch.h"
 #include "cache-tree.h"
 #include "commit.h"
 #include "commit-reach.h"
@@ -27,6 +28,7 @@
 #include "tree.h"
 #include "tree-walk.h"
 #include "unpack-trees.h"
+#include "worktree.h"
 #include "wt-status.h"
 
 #define GIT_HISTORY_DROP_USAGE \
@@ -260,15 +262,73 @@ static int parse_ref_action(const struct option *opt, const char *value, int uns
 	return 0;
 }
 
-static int revwalk_contains_merges(struct repository *repo,
-				   const struct strvec *revwalk_args)
+/* "git rebase --abort" would throw away a rewrite of the detached HEAD. */
+static bool rebase_in_progress(struct repository *repo)
 {
+	struct worktree *wt = get_current_worktree(repo);
+	struct wt_status_state state = { 0 };
+	bool ret;
+
+	wt_status_check_rebase(wt, &state);
+	ret = state.rebase_in_progress || state.rebase_interactive_in_progress;
+
+	wt_status_state_free_buffers(&state);
+	free_worktree(wt);
+	return ret;
+}
+
+static bool head_mode_would_refuse(struct repository *repo)
+{
+	char *head_target = refs_resolve_refdup(get_main_ref_store(repo),
+						"HEAD", 0, NULL, NULL);
+	bool ret = (head_target && starts_with(head_target, "refs/heads/") &&
+		    branch_used_elsewhere(repo, head_target)) ||
+		   rebase_in_progress(repo);
+
+	free(head_target);
+	return ret;
+}
+
+static void collect_used_branches(struct repository *repo,
+				  const struct commit *commit,
+				  struct string_list *used,
+				  bool *rewrites_head)
+{
+	const struct name_decoration *decoration;
+
+	for (decoration = get_name_decoration(&commit->object);
+	     decoration;
+	     decoration = decoration->next) {
+		const char *path;
+
+		if (decoration->type == DECORATION_REF_HEAD)
+			*rewrites_head = true;
+		if (decoration->type != DECORATION_REF_LOCAL)
+			continue;
+		path = branch_used_elsewhere(repo, decoration->name);
+		if (path)
+			string_list_append(used, decoration->name)->util =
+				xstrdup(path);
+	}
+}
+
+static int validate_revwalk(struct repository *repo,
+			    enum ref_action action,
+			    struct commit *original,
+			    const struct strvec *revwalk_args)
+{
+	struct string_list used = STRING_LIST_INIT_DUP;
 	struct strvec args = STRVEC_INIT;
 	struct rev_info revs;
+	struct commit *commit;
+	bool rewrites_head = action == REF_ACTION_HEAD;
+	char *head_target;
 	int ret;
 
+	head_target = refs_resolve_refdup(get_main_ref_store(repo), "HEAD",
+					  0, NULL, NULL);
+
 	strvec_pushv(&args, revwalk_args->v);
-	strvec_push(&args, "--min-parents=2");
 
 	repo_init_revisions(repo, &revs, NULL);
 
@@ -281,17 +341,64 @@ static int revwalk_contains_merges(struct repository *repo,
 		goto out;
 	}
 
-	if (get_revision(&revs)) {
-		ret = error(_("replaying merge commits is not supported yet!"));
+	if (action == REF_ACTION_BRANCHES)
+		collect_used_branches(repo, original, &used, &rewrites_head);
+
+	while ((commit = get_revision(&revs))) {
+		if (commit->parents && commit->parents->next) {
+			ret = error(_("replaying merge commits is not supported yet!"));
+			goto out;
+		}
+		if (action == REF_ACTION_BRANCHES)
+			collect_used_branches(repo, commit, &used,
+					      &rewrites_head);
+	}
+
+	if (action == REF_ACTION_HEAD && head_target &&
+	    starts_with(head_target, "refs/heads/")) {
+		const char *path = branch_used_elsewhere(repo, head_target);
+
+		if (path)
+			string_list_append(&used, head_target)->util =
+				xstrdup(path);
+	}
+
+	if (used.nr) {
+		string_list_sort(&used);
+		for (size_t i = 0; i < used.nr; i++) {
+			const char *refname = used.items[i].string;
+			const char *path = used.items[i].util;
+			const char *branch;
+
+			if (!skip_prefix(refname, "refs/heads/", &branch))
+				BUG("'%s' is not a local branch", refname);
+			error(_("cannot rewrite branch '%s' used by worktree at '%s'"),
+			      branch, path);
+		}
+		/* "rewrites_head" also tells us that HEAD contains "original" */
+		if (action == REF_ACTION_BRANCHES && rewrites_head &&
+		    !head_mode_would_refuse(repo))
+			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
+					  _("Use --update-refs=head to rewrite only "
+					    "the current branch and leave such branches "
+					    "untouched."));
+		ret = -1;
+		goto out;
+	}
+
+	if (rewrites_head && rebase_in_progress(repo)) {
+		ret = error(_("cannot rewrite HEAD while a rebase is in progress"));
 		goto out;
 	}
 
-	reset_revision_walk();
 	ret = 0;
 
 out:
+	reset_revision_walk();
 	release_revisions(&revs);
+	string_list_clear(&used, 1);
 	strvec_clear(&args);
+	free(head_target);
 	return ret;
 }
 
@@ -354,7 +461,7 @@ static int setup_revwalk(struct repository *repo,
 		strvec_push(&args, "HEAD");
 	}
 
-	ret = revwalk_contains_merges(repo, &args);
+	ret = validate_revwalk(repo, action, original, &args);
 	if (ret < 0)
 		goto out;
 
@@ -1544,7 +1651,8 @@ static int resolve_squash_range(struct repository *repo,
 		 */
 		ret = error(_("the following branches cannot be rewritten as "
 			      "descendants of the squashed commit:%s"), branches.buf);
-		if (head_mode_can_rewrite(repo, tip))
+		if (head_mode_can_rewrite(repo, tip) &&
+		    !head_mode_would_refuse(repo))
 			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
 					  _("Use --update-refs=head to rewrite "
 					    "only the current branch and leave "
diff --git a/t/t3450-history.sh b/t/t3450-history.sh
index f513463b92..00976558db 100755
--- a/t/t3450-history.sh
+++ b/t/t3450-history.sh
@@ -14,4 +14,363 @@ test_expect_success 'raises an error with unknown argument' '
 	test_grep "unknown subcommand: .garbage." err
 '
 
+test_expect_success 'refuses to rewrite a branch checked out in another worktree' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add ../wt -b other &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
+		test_grep "^hint: .* --update-refs=head" err &&
+		test_grep ! "branch .main." err &&
+		test_must_fail git history drop --dry-run second >out 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at" err &&
+		test_must_be_empty out &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
+test_expect_success 'advice.historyUpdateRefs silences the hint for checked out branches' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add ../wt -b other &&
+
+		test_must_fail git -c advice.historyUpdateRefs=false \
+			history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at" err &&
+		test_grep ! "hint:" err
+	)
+'
+
+test_expect_success '--update-refs=head leaves branches of other worktrees alone' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add ../wt -b other &&
+		git rev-parse other >other-expect &&
+
+		git history drop --update-refs=head second &&
+
+		git rev-parse other >other-actual &&
+		test_cmp other-expect other-actual &&
+		git log --format=%s main >actual &&
+		test_write_lines third first >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'rewrites the branch of the current worktree' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		git worktree add ../wt -b other &&
+		test_commit -C ../wt second &&
+		test_commit -C ../wt third &&
+
+		git -C ../wt history drop second &&
+
+		git log --format=%s other >actual &&
+		test_write_lines third first >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'refuses to rewrite a branch that is being rebased' '
+	test_when_finished "rm -rf repo" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		test_must_fail git rebase -x false first &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .main. used by worktree at" err &&
+		test_grep ! "^hint:" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual &&
+
+		git rebase --abort
+	)
+'
+
+test_expect_success 'refuses to rewrite a branch that is being bisected' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add ../wt -b other &&
+		git -C ../wt bisect start HEAD first &&
+
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at" err
+	)
+'
+
+test_expect_success '--update-refs=head refuses a branch that has ongoing rebase in another worktree' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		test_commit fourth &&
+		git branch other third &&
+		git worktree add ../wt -b topic &&
+		test_must_fail git -C ../wt rebase --update-refs -x false first &&
+		git checkout other &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history drop --update-refs=head second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
+test_expect_success 'refuses a branch that a rebase of a detached HEAD will update' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		test_commit fourth &&
+		git branch other third &&
+		git worktree add --detach ../wt fourth &&
+		test_must_fail git -C ../wt rebase --update-refs -x false first &&
+		git checkout other &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
+		test_grep ! "^hint:" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
+test_expect_success 'refuses to rewrite HEAD while a rebase is in progress' '
+	test_when_finished "rm -rf repo" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit base &&
+		git checkout -b topic &&
+		test_commit topic-one &&
+		test_commit topic-two &&
+		git checkout main &&
+		test_commit main-new &&
+		git checkout topic &&
+		git rev-parse topic >orig &&
+		test_must_fail git rebase -x false main &&
+		git rev-parse HEAD >head-expect &&
+
+		test_must_fail git history drop HEAD~1 2>err &&
+		test_grep "^error: cannot rewrite HEAD while a rebase is in progress" err &&
+		test_must_fail git history drop --update-refs=head HEAD 2>err &&
+		test_grep "^error: cannot rewrite HEAD while a rebase is in progress" err &&
+		git rev-parse HEAD >head-actual &&
+		test_cmp head-expect head-actual &&
+
+		git rebase --abort &&
+		git rev-parse topic >actual &&
+		test_cmp orig actual
+	)
+'
+
+test_expect_success 'rewrites commits unrelated to HEAD while a rebase is in progress' '
+	test_when_finished "rm -rf repo" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit base &&
+		git checkout -b other &&
+		test_commit other-one &&
+		test_commit other-two &&
+		git checkout -b topic base &&
+		test_commit topic-one &&
+		git checkout main &&
+		test_commit main-new &&
+		git checkout topic &&
+		test_must_fail git rebase -x false main &&
+		git rev-parse HEAD >head-expect &&
+
+		git history drop other-one &&
+		git log --format=%s other >actual &&
+		test_write_lines other-two base >expect &&
+		test_cmp expect actual &&
+		git rev-parse HEAD >head-actual &&
+		test_cmp head-expect head-actual &&
+		git rebase --abort
+	)
+'
+
+test_expect_success 'refuses to rewrite the branch a bare repository names in HEAD when a worktree uses it' '
+	test_when_finished "rm -rf repo repo.git wt" &&
+	git init repo --initial-branch=main &&
+	test_commit -C repo first &&
+	test_commit -C repo second &&
+	test_commit -C repo third &&
+	git clone --bare repo repo.git &&
+	git -C repo.git worktree add ../wt main &&
+
+	git -C repo.git refs list >refs-expect &&
+	test_must_fail git -C repo.git history drop second 2>err &&
+	test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
+	test_grep ! "^hint:" err &&
+	test_must_fail git -C repo.git history drop --update-refs=head second 2>err &&
+	test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
+	git -C repo.git refs list >refs-actual &&
+	test_cmp refs-expect refs-actual
+'
+
+test_expect_success 'refuses to rewrite a branch that two worktrees have checked out' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add --force ../wt main &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
+		test_grep ! "^hint:" err &&
+		test_must_fail git -C ../wt history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .main. used by worktree at .*repo" err &&
+		test_must_fail git history drop --update-refs=head second 2>err &&
+		test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
+		test_grep ! "^hint:" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
+test_expect_success 'refuses to rewrite the commit that a branch of another worktree points at' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		git worktree add ../wt -b other second &&
+
+		git refs list >refs-expect &&
+		test_must_fail git history reword second 2>err &&
+		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
+		test_grep ! "branch .main." err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
+test_expect_success 'every subcommand refuses before it does anything' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		test_commit fourth &&
+		git worktree add ../wt -b other &&
+		echo changed >first.t &&
+		git add first.t &&
+		write_script fail-editor <<-\EOF &&
+		>editor-ran
+		exit 1
+		EOF
+		test_set_editor "$(pwd)/fail-editor" &&
+
+		git refs list >refs-expect &&
+		git diff --cached >index-expect &&
+		for cmd in "drop second" "reword second" "split second" \
+			   "fixup second" "squash first..third"
+		do
+			test_must_fail git history $cmd </dev/null 2>err &&
+			test_grep "^error: cannot rewrite branch .other. used by worktree at" err &&
+			test_path_is_missing editor-ran &&
+			git refs list >refs-actual &&
+			test_cmp refs-expect refs-actual &&
+			git diff --cached >index-actual &&
+			test_cmp index-expect index-actual || return 1
+		done
+	)
+'
+
+test_expect_success 'no hint if HEAD does not contain the commit' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		git checkout -b topic &&
+		test_commit second &&
+		test_commit third &&
+		git checkout main &&
+		test_commit on-main &&
+		git worktree add ../wt topic &&
+
+		test_must_fail git history drop second 2>err &&
+		test_grep "^error: cannot rewrite branch .topic. used by worktree at" err &&
+		test_grep ! "^hint:" err
+	)
+'
+
+test_expect_success 'squash gives no hint if --update-refs=head would refuse' '
+	test_when_finished "rm -rf repo wt" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit base &&
+		test_commit one &&
+		test_commit two &&
+		test_commit three &&
+		git branch mid HEAD~2 &&
+
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^hint: .* --update-refs=head" err &&
+
+		git worktree add --force ../wt main &&
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^error: the following branches cannot be rewritten" err &&
+		test_grep ! "^hint:" err &&
+		git worktree remove ../wt &&
+
+		test_must_fail git rebase --exec false HEAD~1 &&
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^error: the following branches cannot be rewritten" err &&
+		test_grep ! "^hint:" err
+	)
+'
+
 test_done
-- 
2.54.0 (Apple Git-157)

