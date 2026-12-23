Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.149.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041249;
	b=p011jqnXyN12xEzgrZU14OgkBjNVGHpBX7fj6nem892cW0T7vSdTBuKa3pyjFr1Dirm+
	 r7eWG5Mp/14tZVHuQnWyc8YL4pxBHxIIrpP4UbYupdEJ5mmpkMrQL71PLTSIKttuTCWMp
	 Yrr7RK8qRWqOQqenXrMfJdCLtGZS8WWXYPK1dJLoskDxMP65kqeLV9eg6Q4HGwvff4RNQ
	 2Vn9Wct8+iQGuPoRQNoSuVeyxtaK0PpF4pv2dVyyihvx/+0Hu99m6ALyPrFXax6mRboTa
	 O/jhgbwFciDYWVnhGCRDyZ/+5DMRssG7cOf6I8h1D7tdJARpFXN6xreOnJqShoTJomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041249;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Smurf-Spam-Score:X-Smurf-Whitelist;
	bh=jNqDBRQ9Z8T7X5GCx5dHsdiYdH0U/PZpfb3U5X/L960=;
	b=AD4xHv0hnTJEk0Jizc/gJu0wcSEz1oWSfr42QPpMe1MkVGDhn5SawqeNgXfgTPOlRiuQ
	 yDR5LgrR7Ki+NLdiyxVTWnSFSJrGBjw5X5Ig2QpD0spaSfD7PWeiMey5rGlqpt4FaB4w/
	 8cdr3NiD/9hmUXQqhxP5iltYye33ZCC/PXqSlGDo+Co7KsrdH8pyMy2tepaZgCpDzbQ94
	 hFm0kp9QWheqQJ37v1ytVzlPCyUy+aUxnxL/ldlnVhyFwAbNt1iw1bjaJOI5zX1t6IZe8
	 Rv0uIK22hPLDcel9PsW8BHXLo8Bm5fJ/fw90R60qRwiBGmBFQhtQ+DATy9V4UiE26hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=urlichs.de;
	spf=fail smtp.mailfrom=urlichs.de;
	dkim=pass header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=HJR0vrg6;
	arc=none smtp.remote-ip=213.95.149.21
Received: from mail.m-u.xyz (mail.m-u.xyz [213.95.149.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65425606A339
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65425606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=urlichs.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=urlichs.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=HJR0vrg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=urlichs.de;
	s=20160512; h=Message-ID:Date:From;
	bh=jNqDBRQ9Z8T7X5GCx5dHsdiYdH0U/PZpfb3U5X/L960=; b=HJR0vrg6sH8kmRt1GReU90Ztak
	9OBsrwA+U6i7Z78glONF3E8oyetDfVwOXCnPZc1l9tJRYL9X0+WrOvqGG3Lpyd89uv5b7m7RruIKQ
	PShNeXw6bOl8yg+Ndw1rb8FjPUd2Xyo6UeTmZPonO3EzLTLj12W2GEhS8UwfNOzuPe6L9MTEh/2tC
	HhfLxMnuPjvhJqGi8fgshnlr/149bDRP5ffLTP02E5zz2d8tUGjrImwyVtrBHXK9Bcdz5oPPux4oO
	oOmwduT7nHAPlHjkYFrSt9qPKtIgH4Pr3GrBoGPLYOVbWXgEiqiLbH6Rnp89LYAneIf0gghYAoEYD
	UBhM3iGPl5zQtQoMWrPSXw2rndej824R7isl1YUvCqNNpmdk7q27Nb/gw7XKrbLNcGs25t+9Q0MWd
	6yiBRuPnZkhWvUbHK6NsIUxjBc8PQkUBxG1ccpLl1OiSJYottXh5PrVXDydDx4z5zq7d72aKRAikM
	VhIFyTdCjOvOUn0j3f8cWZvyR29sTputKdq5lAVEjlTk/C8qK20nc3rbHpRjumYmxrqB5ViZ0r559
	80ciRCVsL8KA4GK4FM+BEGnImQ5kcpvWAIZoCGbIuL/0kIXeSFjJUjxjLwBrjwBKZPk1o7mNBW89R
	3ioTEnnI3xfPoX+pidFIer7itbROqg1vVIhOj/Fhs=;
Received: from bea.m-u.xyz ([2001:780:107:300::3d] helo=s-bea.alias.smurf.noris.de)
	by vm-mail with esmtp (Exim 4.98.2)
	(envelope-from <matthias@urlichs.de>)
	id 1xgOPO-000000003n0-1cjv;
	Wed, 23 Dec 2026 16:37:45 +0100
From: Matthias Urlichs <matthias@urlichs.de>
To: git@vger.kernel.org
Cc: iayaou@groupbees.fr,
	me@jaspermayone.com,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com,
	Matthias Urlichs <matthias@urlichs.de>
Subject: [PATCH 3/3] worktree remove: accept submodules unless something would be lost
Date: Wed, 23 Dec 2026 16:36:20 +0100
Message-ID: <20261223153621.3834-4-matthias@urlichs.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223153621.3834-1-matthias@urlichs.de>
References: <20261223153621.3834-1-matthias@urlichs.de>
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
X-Smurf-Spam-Score: 1.2 (+)
X-Smurf-Whitelist: +relay_from_hosts

This commit teaches "git worktree remove" to remove worktrees that have
submodules *if* that operation wouldn't delete unpublished work.

Removal is refused if

 - a populated submodule has modified or untracked files. While
   the superproject's status already covers this, the submodule's
   configuration can hide files from it.

 - a submodule git directory that would be deleted has commits that are
   not reachable from its remote-tracking branches, is in the middle of
   an operation like a rebase, or is used by some other worktree.

 - a submodule is itself a linked worktree.

A commit that is only reachable from a tag is considered to be local.
Commits that are only reachable from reflogs are not considered,
just like those of the worktree itself.

Signed-off-by: Matthias Urlichs <matthias@urlichs.de>
---
 Documentation/git-worktree.adoc |  13 +-
 builtin/worktree.c              | 243 +++++++++++++++++++++++---------
 t/t2403-worktree-move.sh        | 137 +++++++++++++++++-
 3 files changed, 314 insertions(+), 79 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index e45659f4a3..dceeefadcc 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -148,11 +148,20 @@ Remove a worktree. The main worktree cannot be removed. Without
 +
 --
 * The worktree has untracked files or modifications in tracked files.
-* The worktree has submodules.
-* The worktree is in the middle of a `git rebase`, `git am`,
+* A submodule has untracked files or modifications in tracked files,
+  or is itself a linked worktree of another repository.
+* The git directory of a submodule would be deleted along with the
+  worktree, and it contains commits (including stashes) that are not
+  reachable from any of its remote-tracking branches, or is in use by
+  another worktree. This also applies to submodules that are not
+  currently checked out, e.g. after `git submodule deinit`.
+* The worktree or a submodule is in the middle of a `git rebase`, `git am`,
   `git bisect`, `git cherry-pick` or `git revert`. Removing the
   worktree would lose the state of that operation.
 --
++
+Commits in a submodule which are only reachable from its reflogs are not
+considered.
 
 `repair [<path>...]`::
 
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 53b9078495..e1d5e7ec5d 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -1253,48 +1253,6 @@ static int unlock_worktree(int ac, const char **av, const char *prefix,
 	return ret;
 }
 
-static void validate_no_submodules(const struct worktree *wt)
-{
-	struct index_state istate = INDEX_STATE_INIT(the_repository);
-	struct strbuf path = STRBUF_INIT;
-	int i, found_submodules = 0;
-	char *wt_gitdir;
-
-	wt_gitdir = get_worktree_git_dir(wt);
-
-	if (is_directory(worktree_git_path(wt, "modules"))) {
-		/*
-		 * There could be false positives, e.g. the "modules"
-		 * directory exists but is empty. But it's a rare case and
-		 * this simpler check is probably good enough for now.
-		 */
-		found_submodules = 1;
-	} else if (read_index_from(&istate, worktree_git_path(wt, "index"),
-				   wt_gitdir) > 0) {
-		for (i = 0; i < istate.cache_nr; i++) {
-			struct cache_entry *ce = istate.cache[i];
-			int err;
-
-			if (!S_ISGITLINK(ce->ce_mode))
-				continue;
-
-			strbuf_reset(&path);
-			strbuf_addf(&path, "%s/%s", wt->path, ce->name);
-			if (!is_submodule_populated_gently(path.buf, &err))
-				continue;
-
-			found_submodules = 1;
-			break;
-		}
-	}
-	discard_index(&istate);
-	strbuf_release(&path);
-	free(wt_gitdir);
-
-	if (found_submodules)
-		die(_("working trees containing submodules cannot be removed"));
-}
-
 static void collect_submodules_in_index(struct index_state *istate,
 					const char *wt_path, const char *prefix,
 					struct string_list *submodules)
@@ -1462,44 +1420,46 @@ static int move_worktree(int ac, const char **av, const char *prefix,
  * delete a whole worktree. Untracked files and changes in submodules
  * are asked for explicitly, so that status.showUntrackedFiles and the
  * submodule ignore settings cannot hide them.
+ *
+ * The caller must set up the environment in "cp".
  */
-static void check_clean_worktree(struct worktree *wt,
-				 const char *original_path)
+static void check_clean_status(struct child_process *cp, const char *path,
+			       const char *display_path)
 {
-	struct child_process cp;
 	char buf[1];
 	int ret;
 
-	/*
-	 * Until we sort this out, all submodules are "dirty" and
-	 * will abort this function.
-	 */
-	validate_no_submodules(wt);
+	strvec_pushl(&cp->args, "status",
+		     "--porcelain", "--ignore-submodules=none",
+		     "--untracked-files=normal", NULL);
+	cp->git_cmd = 1;
+	cp->dir = path;
+	cp->out = -1;
+	ret = start_command(cp);
+	if (ret)
+		die_errno(_("failed to run 'git status' on '%s'"),
+			  display_path);
+	ret = xread(cp->out, buf, sizeof(buf));
+	if (ret)
+		die(_("'%s' contains modified or untracked files, use --force to delete it"),
+		    display_path);
+	close(cp->out);
+	ret = finish_command(cp);
+	if (ret)
+		die_errno(_("failed to run 'git status' on '%s', code %d"),
+			  display_path, ret);
+}
+
+static void check_clean_worktree(struct worktree *wt,
+				 const char *original_path)
+{
+	struct child_process cp = CHILD_PROCESS_INIT;
 
-	child_process_init(&cp);
 	strvec_pushf(&cp.env, "%s=%s/.git",
 		     GIT_DIR_ENVIRONMENT, wt->path);
 	strvec_pushf(&cp.env, "%s=%s",
 		     GIT_WORK_TREE_ENVIRONMENT, wt->path);
-	strvec_pushl(&cp.args, "status",
-		     "--porcelain", "--ignore-submodules=none",
-		     "--untracked-files=normal", NULL);
-	cp.git_cmd = 1;
-	cp.dir = wt->path;
-	cp.out = -1;
-	ret = start_command(&cp);
-	if (ret)
-		die_errno(_("failed to run 'git status' on '%s'"),
-			  original_path);
-	ret = xread(cp.out, buf, sizeof(buf));
-	if (ret)
-		die(_("'%s' contains modified or untracked files, use --force to delete it"),
-		    original_path);
-	close(cp.out);
-	ret = finish_command(&cp);
-	if (ret)
-		die_errno(_("failed to run 'git status' on '%s', code %d"),
-			  original_path, ret);
+	check_clean_status(&cp, wt->path, original_path);
 }
 
 /*
@@ -1534,6 +1494,148 @@ static void check_no_operation_in_progress(struct worktree *wt,
 		    original_path);
 }
 
+/*
+ * Find the submodule git directories in "path", which is either such a
+ * directory or a "modules" directory (or a subdirectory of one, as submodule
+ * names may contain slashes). Submodules may be nested.
+ */
+static void collect_submodule_git_dirs(struct strbuf *path,
+				       struct string_list *git_dirs)
+{
+	size_t baselen = path->len;
+	struct dirent *d;
+	DIR *dir;
+
+	if (is_git_directory(path->buf)) {
+		string_list_insert(git_dirs, path->buf);
+		strbuf_addstr(path, "/modules");
+		if (is_directory(path->buf))
+			collect_submodule_git_dirs(path, git_dirs);
+		strbuf_setlen(path, baselen);
+		return;
+	}
+
+	dir = opendir(path->buf);
+	if (!dir)
+		die_errno(_("could not open directory '%s'"), path->buf);
+	while ((d = readdir_skip_dot_and_dotdot(dir))) {
+		strbuf_addf(path, "/%s", d->d_name);
+		/* This might be what is left of a damaged repository. */
+		if (!is_directory(path->buf))
+			die(_("'%s' does not belong to a valid submodule git directory, use --force to delete it"),
+			    path->buf);
+		collect_submodule_git_dirs(path, git_dirs);
+		strbuf_setlen(path, baselen);
+	}
+	closedir(dir);
+}
+
+/*
+ * Commits (including stashes) that are not reachable from a remote-tracking
+ * branch might exist nowhere else.
+ */
+static void check_no_local_commits(const char *git_dir)
+{
+	struct child_process cp = CHILD_PROCESS_INIT;
+	struct strbuf out = STRBUF_INIT;
+
+	/*
+	 * "--all" includes HEAD. Override core.worktree, which may be stale
+	 * if the submodule is not populated.
+	 */
+	prepare_other_repo_env(&cp.env, ".");
+	strvec_pushf(&cp.env, "%s=.", GIT_WORK_TREE_ENVIRONMENT);
+	strvec_pushl(&cp.args, "rev-list", "--max-count=1", "--all",
+		     "--not", "--remotes", "--glob=refs/prefetch/*", NULL);
+	cp.git_cmd = 1;
+	cp.dir = git_dir;
+	if (capture_command(&cp, &out, 0))
+		die(_("could not check '%s' for local commits, use --force to delete it"),
+		    git_dir);
+	strbuf_trim(&out);
+	if (out.len)
+		die(_("submodule git directory '%s' contains commits that are not on any remote-tracking branch, such as %s; use --force to delete it"),
+		    git_dir, out.buf);
+	strbuf_release(&out);
+}
+
+static void check_submodule_git_dir(const char *git_dir)
+{
+	struct repository subrepo;
+	struct worktree **worktrees;
+
+	if (repo_init(&subrepo, git_dir, NULL))
+		die(_("could not open submodule git directory '%s', use --force to delete it"),
+		    git_dir);
+
+	worktrees = get_worktrees(&subrepo);
+	check_no_operation_in_progress(worktrees[0], git_dir);
+	for (struct worktree **wt = worktrees + 1; *wt; wt++)
+		if (file_exists((*wt)->path) || worktree_lock_reason(*wt))
+			die(_("submodule git directory '%s' is used by the worktree '%s', use --force to delete it"),
+			    git_dir, (*wt)->path);
+	free_worktrees(worktrees);
+	repo_clear(&subrepo);
+
+	check_no_local_commits(git_dir);
+}
+
+/*
+ * The git directories of a worktree's submodules are deleted along with the
+ * worktree, no matter whether the submodules are currently populated. Unlike
+ * the worktree's own commits, those of the submodules are then gone.
+ */
+static void check_submodules(const struct worktree *wt,
+			     const char *original_path)
+{
+	struct string_list submodules = STRING_LIST_INIT_DUP;
+	struct string_list git_dirs = STRING_LIST_INIT_DUP;
+	struct string_list_item *item;
+	struct strbuf path = STRBUF_INIT;
+	char *wt_gitdir = get_worktree_git_dir(wt);
+	char *real_gitdir = real_pathdup(wt_gitdir, 1);
+	char *real_path = real_pathdup(wt->path, 1);
+
+	strbuf_addf(&path, "%s/modules", real_gitdir);
+	if (is_directory(path.buf))
+		collect_submodule_git_dirs(&path, &git_dirs);
+
+	collect_submodules(wt, &submodules);
+	for_each_string_list_item(item, &submodules) {
+		struct child_process cp = CHILD_PROCESS_INIT;
+		const char *git_dir = item->util;
+		char *sub_path = xstrfmt("%s/%s", wt->path, item->string);
+		char *display_path = xstrfmt("%s/%s", original_path,
+					     item->string);
+
+		/*
+		 * The status of the superproject covers submodules, but
+		 * is subject to their own configuration.
+		 */
+		prepare_submodule_repo_env(&cp.env);
+		check_clean_status(&cp, sub_path, display_path);
+
+		if (dir_inside_of(git_dir, real_path) >= 0 ||
+		    dir_inside_of(git_dir, real_gitdir) >= 0) {
+			strbuf_reset(&path);
+			strbuf_addstr(&path, git_dir);
+			collect_submodule_git_dirs(&path, &git_dirs);
+		}
+		free(display_path);
+		free(sub_path);
+	}
+
+	for_each_string_list_item(item, &git_dirs)
+		check_submodule_git_dir(item->string);
+
+	string_list_clear(&submodules, 1);
+	string_list_clear(&git_dirs, 0);
+	strbuf_release(&path);
+	free(real_gitdir);
+	free(real_path);
+	free(wt_gitdir);
+}
+
 static int delete_git_work_tree(struct worktree *wt)
 {
 	struct strbuf sb = STRBUF_INIT;
@@ -1590,6 +1692,7 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 		if (!force) {
 			check_no_operation_in_progress(wt, av[0]);
 			check_clean_worktree(wt, av[0]);
+			check_submodules(wt, av[0]);
 		}
 
 		ret |= delete_git_work_tree(wt);
diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
index c85d7dfa3f..e6ebc44a2e 100755
--- a/t/t2403-worktree-move.sh
+++ b/t/t2403-worktree-move.sh
@@ -351,14 +351,137 @@ test_expect_success 'remove a repo with uninitialized submodule' '
 	)
 '
 
-test_expect_success 'not remove a repo with initialized submodule' '
+test_expect_success 'setup for removing worktrees with submodules' '
 	test_config_global protocol.file.allow always &&
-	(
-		cd withsub &&
-		git worktree add to-remove HEAD &&
-		git -C to-remove submodule update &&
-		test_must_fail git worktree remove to-remove
-	)
+	create_worktree_with_submodules remove
+'
+
+# Add a worktree "$1" with populated submodules.
+add_worktree_with_submodules () {
+	git -C remove/super worktree add "../$1" &&
+	git -C "remove/$1" submodule update --init &&
+	git -C "remove/$1/sub" submodule update --init inner
+}
+
+# Check that removing worktree "$1" fails with a message matching "$2", and
+# that it succeeds with --force.
+test_remove_needs_force () {
+	test_must_fail git -C remove/super worktree remove "../$1" 2>err &&
+	test_grep "$2" err &&
+	test_path_is_dir "remove/$1/sub" &&
+	git -C remove/super worktree remove --force "../$1" &&
+	test_path_is_missing "remove/$1" &&
+	test_path_is_missing "remove/super/.git/worktrees/$1"
+}
+
+test_expect_success 'remove a worktree with submodules' '
+	git -C remove/super worktree remove ../wt &&
+	test_path_is_missing remove/wt &&
+	test_path_is_missing remove/super/.git/worktrees/wt
+'
+
+test_expect_success 'remove a worktree with a deinitialized submodule' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules deinit &&
+	git -C remove/deinit submodule deinit -f sub &&
+	git -C remove/super worktree remove ../deinit &&
+	test_path_is_missing remove/deinit
+'
+
+test_expect_success 'remove refuses untracked files hidden by submodule config' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules untracked &&
+	git -C remove/untracked/sub/inner config status.showUntrackedFiles no &&
+	>remove/untracked/sub/inner/file &&
+	test_remove_needs_force untracked "sub/inner.* contains modified or untracked"
+'
+
+test_expect_success 'remove refuses a submodule with an unpushed branch' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules branch &&
+	git -C remove/branch/sub checkout -b topic &&
+	test_commit -C remove/branch/sub topic &&
+	git -C remove/branch/sub tag -d topic &&
+	git -C remove/branch submodule update &&
+	test_remove_needs_force branch "not on any remote-tracking branch"
+'
+
+test_expect_success 'remove refuses a submodule with a recorded unpushed commit' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules detached &&
+	test_commit -C remove/detached/sub --no-tag detached &&
+	git -C remove/detached commit -am "update sub" &&
+	test_remove_needs_force detached "not on any remote-tracking branch"
+'
+
+test_expect_success 'remove accepts a pushed submodule commit' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules pushed &&
+	test_commit -C remove/pushed/sub --no-tag pushed &&
+	git -C remove/pushed commit -am "update sub" &&
+	git -C remove/pushed/sub push origin HEAD:refs/heads/pushed &&
+	git -C remove/super worktree remove ../pushed &&
+	test_path_is_missing remove/pushed
+'
+
+test_expect_success 'remove refuses a nested submodule with a stash' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules stash &&
+	echo change >remove/stash/sub/inner/inner.t &&
+	git -C remove/stash/sub/inner stash &&
+	test_remove_needs_force stash "modules/inner.*not on any remote-tracking branch"
+'
+
+test_expect_success 'remove refuses a deinitialized submodule with local commits' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules deinit-local &&
+	test_commit -C remove/deinit-local/sub --no-tag local &&
+	git -C remove/deinit-local submodule deinit -f sub &&
+	test_remove_needs_force deinit-local "not on any remote-tracking branch"
+'
+
+test_expect_success 'remove refuses a submodule in the middle of an operation' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules bisect &&
+	git -C remove/bisect/sub bisect start &&
+	test_remove_needs_force bisect "in the middle of a bisect"
+'
+
+test_expect_success 'remove refuses a submodule whose repository has a worktree' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules shared &&
+	git -C remove/shared/sub worktree add --detach "$PWD/remove/user" &&
+	test_remove_needs_force shared "is used by the worktree"
+'
+
+test_expect_success 'remove refuses a submodule that is a linked worktree' '
+	test_config_global protocol.file.allow always &&
+	git -C remove/super worktree add ../linked &&
+	git -C remove/super/sub worktree add --detach "$PWD/remove/linked/sub" &&
+	test_remove_needs_force linked "is itself a linked worktree"
+'
+
+test_expect_success 'remove checks embedded submodule git directories' '
+	test_config_global protocol.file.allow always &&
+	git -C remove/super worktree add ../embedded &&
+	git clone remove/sub remove/embedded/sub &&
+	git -C remove/embedded/sub checkout --detach \
+		"$(git -C remove/embedded rev-parse :sub)" &&
+	git -C remove/embedded/sub branch local \
+		$(git -C remove/embedded/sub commit-tree -m local HEAD^{tree}) &&
+	test_must_fail git -C remove/super worktree remove ../embedded 2>err &&
+	test_grep "sub/.git.*not on any remote-tracking branch" err &&
+	git -C remove/embedded/sub branch -D local &&
+	git -C remove/super worktree remove ../embedded &&
+	test_path_is_missing remove/embedded
+'
+
+test_expect_success 'remove refuses a damaged submodule git directory' '
+	test_config_global protocol.file.allow always &&
+	add_worktree_with_submodules damaged &&
+	git -C remove/damaged submodule deinit -f sub &&
+	rm remove/super/.git/worktrees/damaged/modules/sub/HEAD &&
+	test_remove_needs_force damaged "does not belong to a valid submodule"
 '
 
 test_expect_success 'move worktree with absolute path to relative path' '
-- 
2.55.0

