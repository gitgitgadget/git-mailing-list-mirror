Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687235;
	b=dR8O4cWkGbV1n1q5Y6h4rZlGDcbuKU04iCwYCqmFsk7YtF+3qNa+2PZ2S5vGqPKbTmGI
	 2T5NsYOEMfrSN9tPrgzrZ2nTEBYEPRuYCTIMyJn2cyfKNyNDLrwoNl0t5IfzBpT2omiiI
	 8go5PRKibVWXzupdh7172uCFyi9CZMCRAkkdWQUG0De8isM4lHnb7f4OVIlNM+qXiM+Rq
	 ZdFFlgd82Zto6GT6Vl3QJmPhin7yLl3zIGJfnfG92kZz6AhyG6BqaBJ/ZJ5uCH5mm7zBQ
	 J02XW3M9dxIn/ijJzrRe2UpVEmu/7qoZYeaWmShF1I/3FQcn5R1P5fTlqeeKfCpI0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ToGdpm5Vyh7CvVknmMX1wHd0YaU/8MfXlYQkwLF83o=;
	b=r7Xm1NUGr9+DPz6LWyHYuW9NE2252iMGw3brBEtoPWd6VLRbRr82aYI+ttuehLBL17rL
	 ZC4IqU8U8sZqfYOuOYV0AGNROtwlgC18mIUfh683WUTjZyoiuQXyVyKWRj8XiEtNqrzgi
	 AbYqiw6S/qLa/gtP9KmTY3HHtyBhVof1j1FYopi69nC7fnxSopkienzSiB4Zu+mMpdDFL
	 NSFBB40oJwEF5y7tm1r8DSVyUmOjZ8MJ7Xtn/Ot0ijoj/+JLCagZ0SV7JkEr9wDU8L5rn
	 UlfduWcaU5roD4Y8ZZRqWzgvXmYLcJGfIlHAYWcyiKjZ6GeAZikhmL1EgzgcDTAUdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3Cb7cbh;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F06606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 13:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F06606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3Cb7cbh
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a43c0b706so4611730eec.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 05:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687233; x=1798292033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ToGdpm5Vyh7CvVknmMX1wHd0YaU/8MfXlYQkwLF83o=;
        b=b3Cb7cbhU++BRdk9PV6oobt9iSdwf+AKqCX5LsTIf86Nu6oMm8SGdsG0Lfp9QK7ebK
         s3CmsYttrbsHzBWxIjWX55StV49Z30JS7T31/mU1r87Kb7nvg9ZZWR84BKWMVkXskuWL
         Wv1/qXupUi3zzevYPVprgvNz26rfn+3895+1Eav0eJjOxsq+gXpM9VopInwiraOsAvzl
         vXsuioFULp41my5MWhN0wr5eBWwmld8/ibYnIzUqETUMZgtlkipvJC2bVox+3wk71h2G
         zVs0Die/mhEKimhCBTUWpgp4j9+vSV2LQQuOFPwdTkb7UWJzO+z4jVAVS0CHB5wZRAKy
         exjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687233; x=1798292033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ToGdpm5Vyh7CvVknmMX1wHd0YaU/8MfXlYQkwLF83o=;
        b=UBy1j7cvgAfJY6bl0U3euODi5QlHejJ0sLX4h9jC82jhldkWoJHW2+DigrFkDhkbvF
         I6L0ik6kIdxHW1tDVKLdoQlfUrBmdVEuqF1Dr991iWp13SkAB8ZLzATUHDX02gB9Ihby
         4EUJDi0HdF0eoikK72RvfCRMa5lcotCmpGKIN5QTSe5gGMxSZQQeEBugu+FjdHtvA2Z3
         Nqw599XtZN/KjRApZyiu88ltKqk7TVv3nXY6Po6el1Wqk55jmm+BzL/3CXBgzIfgmvSs
         siT9NAScL+PBoJHkXGkY/Dt8bKUIQWc70XxRefHOX8V5cpoVIOFRb3iFFyodeZd/qdFG
         vc8g==
X-Gm-Message-State: AB4q+uF9t28O0X/O5sQVN/lmkyFoYvV2+4zSa0jvaFKaM0T8fC9PImq1
	ohFGX1D0Vie8hZG29FczEu9wVwTNSBakcOwIqFj7msQsxBdzhwxzChD6gBWt+w==
X-Gm-Gg: AZFdTZeQv5hHT81o32eLqC3pMpiE6jguhtELkPWodcBcWY+GxHgP+LPrzC5BAUIBOd1
	S2gXYbs+Qfn50gzCqFALfulElpmuCz2EBuSzbVtna3hQGmiAE9sIKGwmgAGguayR0zRh9cPCi4o
	+h4/eh1yaAcY86OEWYgiwhVEQZkmrXqW6B7iHbx6ubejg0gkGYaEbZH1feDkOeTHv2A+PSIaVf9
	FdrpzX0NJZm/0dY9oeqkjeao9ImhPH6xxX0Gao+QYNfNpJJb4FvaQD/EDERExIyEJek6taZWZVz
	u7xXKjXZJzS1xx61aVM3OLVfatiDsJUeHProTzCxhEJ6Y3dltoq4gVqkcIpEmc3nbh1ZJyx/Pn6
	wBAlURo1z2QgEJaxTroaZgTS4iA8o6ncENyVKIKzExnfVKdFs24li01I/3AYibiBAJI70/5DR4g
	yraDKQlT5H5pPlkAN8++gVpN8loWj21QV3vDnGxH3HDJmvBlu1QzH+EpuI9Wed8J6oITT/o9lng
	m0nDSTdNT+kVbVTSxlMsJrLk0JHgnhNcQ7RT/ef3NwXK96WKBx5Co/PqncEUa79fvWm0QuWgO2B
	EdTEcwZSmfrCRWEuXhY3T8JSDN/qFabMBn9+kgh71gW95tq9orj5gSZ+oclP1XDFGGlLMFtYZdk
	43Gtywu5I8kp3dryrwdFAiwAiRHDJMOH21M/S7g1W
X-Received: by 2002:a05:7300:5410:b0:387:4952:474c with SMTP id 5a478bee46e88-38a9a330797mr2556882eec.21.1797687232642;
        Sat, 19 Dec 2026 05:33:52 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm6722375eec.6.2026.12.19.05.33.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:33:52 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v3] history: refuse to rewrite branches used by other worktrees
Date: Sat, 19 Dec 2026 19:03:46 +0530
Message-ID: <20261219133346.87129-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127173252.7794-1-aniketgupta3001@gmail.com>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com>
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
hint, except when --update-refs=head would refuse as well.

Reported-by: Toon Claes <toon@iotcl.com>
Reported-by: Nikita Bobko <nikita@nbobko.com>
Helped-by: Phillip Wood <phillip.wood123@gmail.com>
Helped-by: Toon Claes <toon@iotcl.com>
Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
Changes in v3:

 - Also refuse a branch that another worktree's "rebase --update-refs"
   is going to update. branch.c already knows about those, so add
   branch_used_elsewhere() there and use it in "git history" (Toon,
   Phillip).
 - Do not suggest --update-refs=head when it would refuse as well, for
   example for a bare repository or a branch checked out twice (Toon).
 - Say in the log message what --update-refs=head refuses (Junio).
 - Reword advice.adoc, and explain in git-history.adoc why a branch that
   is checked out, rebased or bisected is refused (Junio, Phillip).
 - Use get_current_worktree(), drop the loops over all worktrees and
   drop the unused log-tree.h include (Junio, Patrick).

One side effect: the branches are now looked up before the editor
opens. If the editor moves a branch that is being rewritten, the
update fails with "cannot lock ref" and nothing changes. The files
backend already did this, and reftable used to follow the move.

Checking again at the time of the ref update, as Patrick suggested, is
not part of this patch. A worktree that starts using a branch after the
check, for eg while the editor is open, goes unnoticed.

 Documentation/config/advice.adoc |   7 +-
 Documentation/git-history.adoc   |  12 ++
 branch.c                         |  21 +++
 branch.h                         |   7 +
 builtin/history.c                | 114 ++++++++++-
 t/t3450-history.sh               | 313 +++++++++++++++++++++++++++++++
 6 files changed, 464 insertions(+), 10 deletions(-)

diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
index 3d91c90eda..154752da3f 100644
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
+		worktree uses, if `--update-refs=head` would avoid the refusal.
+		Also shown when `squash` cannot rewrite a local branch as a
+		descendant of the squashed commit.
 	ignoredHook::
 		Shown when a hook is ignored because the hook is not
 		set as executable.
diff --git a/Documentation/git-history.adoc b/Documentation/git-history.adoc
index 1fcc30150a..950f63dd5b 100644
--- a/Documentation/git-history.adoc
+++ b/Documentation/git-history.adoc
@@ -215,6 +215,18 @@ empty.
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
+only the current branch is rewritten, so the command refuses only if
+another worktree uses it. In both modes the command also refuses to
+rewrite `HEAD` while a rebase is in progress in the current worktree.
 
 EXAMPLES
 --------
diff --git a/branch.c b/branch.c
index e8613d9640..efdb2a0e9c 100644
--- a/branch.c
+++ b/branch.c
@@ -404,6 +404,7 @@ struct checked_out_branch {
 
 static struct checked_out_branch *checked_out_branches;
 static size_t checked_out_branches_alloc, checked_out_branches_nr;
+static char *current_worktree_path;
 
 static void register_checked_out_branch(const char *prefix, const char *name,
 					const char *path,
@@ -442,6 +443,9 @@ static void prepare_checked_out_branches(void)
 		if (wt->is_bare)
 			continue;
 
+		if (wt->is_current)
+			current_worktree_path = xstrdup(wt->path);
+
 		if (wt->head_ref) {
 			register_checked_out_branch("", wt->head_ref, wt->path,
 						    BRANCH_CHECKOUT_KIND_CHECKOUT);
@@ -500,6 +504,23 @@ const char *branch_bisecting(const char *refname)
 	return NULL;
 }
 
+const char *branch_used_elsewhere(const char *refname)
+{
+	prepare_checked_out_branches();
+	for (size_t i = 0; i < checked_out_branches_nr; i++) {
+		struct checked_out_branch *b = &checked_out_branches[i];
+
+		if (strcmp(refname, b->refname))
+			continue;
+		if (b->kind == BRANCH_CHECKOUT_KIND_CHECKOUT &&
+		    current_worktree_path &&
+		    !strcmp(b->path, current_worktree_path))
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
index 4902ef4821..6ac9ee8eb8 100644
--- a/branch.h
+++ b/branch.h
@@ -117,6 +117,13 @@ const char *branch_checked_out(const char *refname);
  */
 const char *branch_bisecting(const char *refname);
 
+/*
+ * Like branch_checked_out(), but ignore the checkout of the current
+ * worktree. A branch that the current worktree is rebasing or bisecting
+ * is still reported.
+ */
+const char *branch_used_elsewhere(const char *refname);
+
 /*
  * Check if 'name' can be a valid name for a branch; die otherwise.
  * Return 1 if the named branch already exists; return 0 otherwise.
diff --git a/builtin/history.c b/builtin/history.c
index 43ba76f5a1..1cb4ab1a88 100644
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
@@ -260,15 +262,68 @@ static int parse_ref_action(const struct option *opt, const char *value, int uns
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
+static bool head_mode_would_refuse(struct repository *repo,
+				   const struct string_list *used,
+				   const char *head_target)
+{
+	return (head_target && string_list_has_string(used, head_target)) ||
+	       rebase_in_progress(repo);
+}
+
+static void collect_used_branches(const struct commit *commit,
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
+		path = branch_used_elsewhere(decoration->name);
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
 
@@ -281,17 +336,62 @@ static int revwalk_contains_merges(struct repository *repo,
 		goto out;
 	}
 
-	if (get_revision(&revs)) {
-		ret = error(_("replaying merge commits is not supported yet!"));
+	if (action == REF_ACTION_BRANCHES)
+		collect_used_branches(original, &used, &rewrites_head);
+
+	while ((commit = get_revision(&revs))) {
+		if (commit->parents && commit->parents->next) {
+			ret = error(_("replaying merge commits is not supported yet!"));
+			goto out;
+		}
+		if (action == REF_ACTION_BRANCHES)
+			collect_used_branches(commit, &used, &rewrites_head);
+	}
+
+	if (action == REF_ACTION_HEAD && head_target &&
+	    starts_with(head_target, "refs/heads/")) {
+		const char *path = branch_used_elsewhere(head_target);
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
+		if (action == REF_ACTION_BRANCHES &&
+		    !head_mode_would_refuse(repo, &used, head_target))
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
 
@@ -354,7 +454,7 @@ static int setup_revwalk(struct repository *repo,
 		strvec_push(&args, "HEAD");
 	}
 
-	ret = revwalk_contains_merges(repo, &args);
+	ret = validate_revwalk(repo, action, original, &args);
 	if (ret < 0)
 		goto out;
 
diff --git a/t/t3450-history.sh b/t/t3450-history.sh
index f513463b92..1ada3e416a 100755
--- a/t/t3450-history.sh
+++ b/t/t3450-history.sh
@@ -14,4 +14,317 @@ test_expect_success 'raises an error with unknown argument' '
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
 test_done

Range-diff against v2:
1:  ba9679a108 ! 1:  935bdb3548 history: refuse to rewrite branches used by other worktrees
    @@ Commit message
         By default "git history" rewrites every local branch that descends from
         the commit it changes. If another worktree has such a branch checked
         out, the branch moves but the index and working tree of that worktree
    -    stay behind, so it shows the rewrite as staged changes. If the current
    -    worktree is in the middle of rebasing the branch, "git rebase
    -    --continue" later fails because the branch is not where the rebase
    -    expects it.
    +    stay behind, so it can show the rewrite as staged changes. If a worktree
    +    is in the middle of rebasing the branch, "git rebase --continue" later
    +    fails because the branch is not where the rebase expects it.
     
         "git branch -f" refuses to move such branches and "git rebase
         --update-refs" skips them. Do the same here: before replaying anything
         look for local branches that contain the commit and are used by a
    -    worktree and refuse to go on if there is one. Use branch_checked_out()
    -    so that a branch that is being rebased or bisected, in any worktree,
    -    counts as used. Updating clean worktrees would be another way, but
    -    refusing is simpler. Refuse with --dry-run as well because it will show
    -    what a real run will do.
    +    worktree and refuse to go on if there is one. branch.c already records
    +    the branches that a worktree has checked out, is rebasing or bisecting.
    +    It also records the ones that a "rebase --update-refs" is going to
    +    update, which is_shared_symref() does not see. Updating clean worktrees
    +    would be another way, but refusing is simpler. Refuse with --dry-run as
    +    well because it will show what a real run will do.
     
         The branch that the current worktree has checked out is fine, since the
         command already takes care of the index and working tree of that
         worktree: "drop" updates them, "reword", "split" and "squash" keep the
    -    tree of the tip, and "fixup" takes the staged changes. A bare repository
    -    has no such worktree, and branch_checked_out() records only one worktree
    -    per branch, so ask the other worktrees whether they use the branch
    -    instead of skipping it by name. --update-refs=head refuses in the same
    -    cases.
    +    tree of the tip, and "fixup" takes the staged changes.
    +
    +    branch_checked_out() reports that branch too, and it keeps only one
    +    worktree per branch. Add branch_used_elsewhere(), which skips only the
    +    checkout of the current worktree. It also handles a bare repository,
    +    which has no such worktree, and a branch that two worktrees have checked
    +    out.
    +
    +    --update-refs=head leaves the other branches alone and only refuses if
    +    the branch that HEAD points to is used by another worktree, or if a
    +    rebase is in progress in the current worktree.
     
         Refuse to rewrite HEAD while a rebase is in progress, with either
         --update-refs mode, since "git rebase --abort" would throw the result
         away.
     
    -    Mention --update-refs=head, which leaves the other branches alone, with
    -    the existing advice.historyUpdateRefs hint.
    +    Mention --update-refs=head with the existing advice.historyUpdateRefs
    +    hint, except when --update-refs=head would refuse as well.
     
         Reported-by: Toon Claes <toon@iotcl.com>
         Reported-by: Nikita Bobko <nikita@nbobko.com>
         Helped-by: Phillip Wood <phillip.wood123@gmail.com>
    +    Helped-by: Toon Claes <toon@iotcl.com>
         Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
     
      ## Documentation/config/advice.adoc ##
    @@ Documentation/config/advice.adoc: all advice messages.
     -		Shown when `git history squash` refuses because a local branch
     -		cannot be rewritten as a descendant of the squashed commit, to
     -		tell the user about `--update-refs=head`.
    -+		Shown when `git history` refuses to run because a local branch is
    -+		used by another worktree, or, for `squash`, because it cannot be
    -+		rewritten as a descendant of the squashed commit, to tell the
    -+		user about `--update-refs=head`.
    ++		Shown when `git history` refuses to rewrite a local branch that a
    ++		worktree uses, if `--update-refs=head` would avoid the refusal.
    ++		Also shown when `squash` cannot rewrite a local branch as a
    ++		descendant of the squashed commit.
      	ignoredHook::
      		Shown when a hook is ignored because the hook is not
      		set as executable.
    @@ Documentation/git-history.adoc: empty.
      	descendants of the original commit will be rewritten. With `head`, only
      	the current `HEAD` reference will be rewritten. Defaults to `branches`.
     ++
    -+A branch that is used by another worktree, or that the current worktree is
    -+in the middle of rebasing or bisecting, cannot be rewritten, as the index and
    -+working tree of that worktree would not match the rewritten branch. With
    -+`branches` the command refuses in that case, so use `head` to rewrite only
    -+the current branch. The command refuses to rewrite `HEAD` while a rebase
    -+is in progress in the current worktree.
    ++A branch that is checked out in another worktree cannot be rewritten,
    ++because the index and working tree of that worktree would no longer
    ++match it. A branch that is being rebased, or that a `rebase --update-refs`
    ++is going to update, cannot be rewritten either, because the rebase would
    ++then fail or discard the rewrite. A branch that is being bisected is also
    ++refused: a rewrite gives the commits new IDs, so bisect could end up
    ++reporting a commit that is no longer on the branch. With `branches`, the
    ++command refuses to run if it would rewrite any such branch. With `head`,
    ++only the current branch is rewritten, so the command refuses only if
    ++another worktree uses it. In both modes the command also refuses to
    ++rewrite `HEAD` while a rebase is in progress in the current worktree.
      
      EXAMPLES
      --------
     
    + ## branch.c ##
    +@@ branch.c: struct checked_out_branch {
    + 
    + static struct checked_out_branch *checked_out_branches;
    + static size_t checked_out_branches_alloc, checked_out_branches_nr;
    ++static char *current_worktree_path;
    + 
    + static void register_checked_out_branch(const char *prefix, const char *name,
    + 					const char *path,
    +@@ branch.c: static void prepare_checked_out_branches(void)
    + 		if (wt->is_bare)
    + 			continue;
    + 
    ++		if (wt->is_current)
    ++			current_worktree_path = xstrdup(wt->path);
    ++
    + 		if (wt->head_ref) {
    + 			register_checked_out_branch("", wt->head_ref, wt->path,
    + 						    BRANCH_CHECKOUT_KIND_CHECKOUT);
    +@@ branch.c: const char *branch_bisecting(const char *refname)
    + 	return NULL;
    + }
    + 
    ++const char *branch_used_elsewhere(const char *refname)
    ++{
    ++	prepare_checked_out_branches();
    ++	for (size_t i = 0; i < checked_out_branches_nr; i++) {
    ++		struct checked_out_branch *b = &checked_out_branches[i];
    ++
    ++		if (strcmp(refname, b->refname))
    ++			continue;
    ++		if (b->kind == BRANCH_CHECKOUT_KIND_CHECKOUT &&
    ++		    current_worktree_path &&
    ++		    !strcmp(b->path, current_worktree_path))
    ++			continue;
    ++		return b->path;
    ++	}
    ++	return NULL;
    ++}
    ++
    + /*
    +  * Check if a branch 'name' can be created as a new branch; die otherwise.
    +  * 'force' can be used when it is OK for the named branch already exists.
    +
    + ## branch.h ##
    +@@ branch.h: const char *branch_checked_out(const char *refname);
    +  */
    + const char *branch_bisecting(const char *refname);
    + 
    ++/*
    ++ * Like branch_checked_out(), but ignore the checkout of the current
    ++ * worktree. A branch that the current worktree is rebasing or bisecting
    ++ * is still reported.
    ++ */
    ++const char *branch_used_elsewhere(const char *refname);
    ++
    + /*
    +  * Check if 'name' can be a valid name for a branch; die otherwise.
    +  * Return 1 if the named branch already exists; return 0 otherwise.
    +
      ## builtin/history.c ##
     @@
      
    @@ builtin/history.c
      #include "cache-tree.h"
      #include "commit.h"
      #include "commit-reach.h"
    -@@
    - #include "gettext.h"
    - #include "hex.h"
    - #include "lockfile.h"
    -+#include "log-tree.h"
    - #include "merge-ort.h"
    - #include "oidmap.h"
    - #include "parse-options.h"
     @@
      #include "tree.h"
      #include "tree-walk.h"
    @@ builtin/history.c: static int parse_ref_action(const struct option *opt, const c
      
     -static int revwalk_contains_merges(struct repository *repo,
     -				   const struct strvec *revwalk_args)
    -+/*
    -+ * Return the path of the worktree that uses "refname", if rewriting it would
    -+ * leave the index and working tree of that worktree behind. The branch that
    -+ * the current worktree has checked out is fine, unless another worktree has
    -+ * it checked out as well.
    -+ */
    -+static char *branch_used_elsewhere(struct repository *repo,
    -+				   const char *refname,
    -+				   const char *head_target)
    -+{
    -+	char *path = NULL;
    -+
    -+	if (head_target && !strcmp(refname, head_target)) {
    -+		struct worktree **worktrees = get_worktrees(repo);
    -+
    -+		for (int i = 0; worktrees[i]; i++) {
    -+			if (!worktrees[i]->is_current &&
    -+			    is_shared_symref(worktrees[i], "HEAD", refname)) {
    -+				path = xstrdup(worktrees[i]->path);
    -+				break;
    -+			}
    -+		}
    -+		free_worktrees(worktrees);
    -+	} else {
    -+		const char *checked_out = branch_checked_out(refname);
    -+
    -+		if (checked_out)
    -+			path = xstrdup(checked_out);
    -+	}
    -+
    -+	return path;
    -+}
    -+
     +/* "git rebase --abort" would throw away a rewrite of the detached HEAD. */
     +static bool rebase_in_progress(struct repository *repo)
    -+{
    -+	struct worktree **worktrees = get_worktrees(repo);
    + {
    ++	struct worktree *wt = get_current_worktree(repo);
     +	struct wt_status_state state = { 0 };
    -+	bool ret = false;
    -+
    -+	for (int i = 0; worktrees[i]; i++) {
    -+		if (worktrees[i]->is_current) {
    -+			wt_status_check_rebase(worktrees[i], &state);
    -+			ret = state.rebase_in_progress ||
    -+			      state.rebase_interactive_in_progress;
    -+			break;
    -+		}
    -+	}
    ++	bool ret;
    ++
    ++	wt_status_check_rebase(wt, &state);
    ++	ret = state.rebase_in_progress || state.rebase_interactive_in_progress;
     +
     +	wt_status_state_free_buffers(&state);
    -+	free_worktrees(worktrees);
    ++	free_worktree(wt);
     +	return ret;
     +}
     +
    -+static void collect_used_branches(struct repository *repo,
    -+				  const struct commit *commit,
    -+				  const char *head_target,
    ++static bool head_mode_would_refuse(struct repository *repo,
    ++				   const struct string_list *used,
    ++				   const char *head_target)
    ++{
    ++	return (head_target && string_list_has_string(used, head_target)) ||
    ++	       rebase_in_progress(repo);
    ++}
    ++
    ++static void collect_used_branches(const struct commit *commit,
     +				  struct string_list *used,
     +				  bool *rewrites_head)
    - {
    ++{
     +	const struct name_decoration *decoration;
     +
     +	for (decoration = get_name_decoration(&commit->object);
     +	     decoration;
     +	     decoration = decoration->next) {
    -+		char *path;
    ++		const char *path;
     +
     +		if (decoration->type == DECORATION_REF_HEAD)
     +			*rewrites_head = true;
     +		if (decoration->type != DECORATION_REF_LOCAL)
     +			continue;
    -+		path = branch_used_elsewhere(repo, decoration->name, head_target);
    ++		path = branch_used_elsewhere(decoration->name);
     +		if (path)
    -+			string_list_append(used, decoration->name)->util = path;
    ++			string_list_append(used, decoration->name)->util =
    ++				xstrdup(path);
     +	}
     +}
     +
    @@ builtin/history.c: static int revwalk_contains_merges(struct repository *repo,
     -	if (get_revision(&revs)) {
     -		ret = error(_("replaying merge commits is not supported yet!"));
     +	if (action == REF_ACTION_BRANCHES)
    -+		collect_used_branches(repo, original, head_target, &used,
    -+				      &rewrites_head);
    ++		collect_used_branches(original, &used, &rewrites_head);
     +
     +	while ((commit = get_revision(&revs))) {
     +		if (commit->parents && commit->parents->next) {
    @@ builtin/history.c: static int revwalk_contains_merges(struct repository *repo,
     +			goto out;
     +		}
     +		if (action == REF_ACTION_BRANCHES)
    -+			collect_used_branches(repo, commit, head_target, &used,
    -+					      &rewrites_head);
    ++			collect_used_branches(commit, &used, &rewrites_head);
     +	}
     +
     +	if (action == REF_ACTION_HEAD && head_target &&
     +	    starts_with(head_target, "refs/heads/")) {
    -+		char *path = branch_used_elsewhere(repo, head_target, head_target);
    ++		const char *path = branch_used_elsewhere(head_target);
    ++
     +		if (path)
    -+			string_list_append(&used, head_target)->util = path;
    ++			string_list_append(&used, head_target)->util =
    ++				xstrdup(path);
     +	}
     +
     +	if (used.nr) {
     +		string_list_sort(&used);
     +		for (size_t i = 0; i < used.nr; i++) {
    ++			const char *refname = used.items[i].string;
    ++			const char *path = used.items[i].util;
     +			const char *branch;
     +
    -+			if (!skip_prefix(used.items[i].string, "refs/heads/", &branch))
    -+				BUG("branch decoration without refs/heads/ prefix");
    ++			if (!skip_prefix(refname, "refs/heads/", &branch))
    ++				BUG("'%s' is not a local branch", refname);
     +			error(_("cannot rewrite branch '%s' used by worktree at '%s'"),
    -+			      branch, (const char *)used.items[i].util);
    ++			      branch, path);
     +		}
    -+		if (action == REF_ACTION_BRANCHES)
    ++		if (action == REF_ACTION_BRANCHES &&
    ++		    !head_mode_would_refuse(repo, &used, head_target))
     +			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
     +					  _("Use --update-refs=head to rewrite only "
     +					    "the current branch and leave such branches "
    @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument'
     +		git refs list >refs-expect &&
     +		test_must_fail git history drop second 2>err &&
     +		test_grep "^error: cannot rewrite branch .main. used by worktree at" err &&
    ++		test_grep ! "^hint:" err &&
     +		git refs list >refs-actual &&
     +		test_cmp refs-expect refs-actual &&
     +
    @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument'
     +	)
     +'
     +
    ++test_expect_success '--update-refs=head refuses a branch that has ongoing rebase in another worktree' '
    ++	test_when_finished "rm -rf repo wt" &&
    ++	git init repo --initial-branch=main &&
    ++	(
    ++		cd repo &&
    ++		test_commit first &&
    ++		test_commit second &&
    ++		test_commit third &&
    ++		test_commit fourth &&
    ++		git branch other third &&
    ++		git worktree add ../wt -b topic &&
    ++		test_must_fail git -C ../wt rebase --update-refs -x false first &&
    ++		git checkout other &&
    ++
    ++		git refs list >refs-expect &&
    ++		test_must_fail git history drop --update-refs=head second 2>err &&
    ++		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
    ++		git refs list >refs-actual &&
    ++		test_cmp refs-expect refs-actual
    ++	)
    ++'
    ++
    ++test_expect_success 'refuses a branch that a rebase of a detached HEAD will update' '
    ++	test_when_finished "rm -rf repo wt" &&
    ++	git init repo --initial-branch=main &&
    ++	(
    ++		cd repo &&
    ++		test_commit first &&
    ++		test_commit second &&
    ++		test_commit third &&
    ++		test_commit fourth &&
    ++		git branch other third &&
    ++		git worktree add --detach ../wt fourth &&
    ++		test_must_fail git -C ../wt rebase --update-refs -x false first &&
    ++		git checkout other &&
    ++
    ++		git refs list >refs-expect &&
    ++		test_must_fail git history drop second 2>err &&
    ++		test_grep "^error: cannot rewrite branch .other. used by worktree at .*wt" err &&
    ++		test_grep ! "^hint:" err &&
    ++		git refs list >refs-actual &&
    ++		test_cmp refs-expect refs-actual
    ++	)
    ++'
    ++
     +test_expect_success 'refuses to rewrite HEAD while a rebase is in progress' '
     +	test_when_finished "rm -rf repo" &&
     +	git init repo --initial-branch=main &&
    @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument'
     +	git -C repo.git refs list >refs-expect &&
     +	test_must_fail git -C repo.git history drop second 2>err &&
     +	test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
    ++	test_grep ! "^hint:" err &&
     +	test_must_fail git -C repo.git history drop --update-refs=head second 2>err &&
     +	test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
     +	git -C repo.git refs list >refs-actual &&
    @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument'
     +		git refs list >refs-expect &&
     +		test_must_fail git history drop second 2>err &&
     +		test_grep "^error: cannot rewrite branch .main. used by worktree at .*wt" err &&
    ++		test_grep ! "^hint:" err &&
     +		test_must_fail git -C ../wt history drop second 2>err &&
     +		test_grep "^error: cannot rewrite branch .main. used by worktree at .*repo" err &&
     +		test_must_fail git history drop --update-refs=head second 2>err &&
-- 
2.54.0 (Apple Git-157)

