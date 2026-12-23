Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.149.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041247;
	b=iny+qm5LLUZogeId3o+Terb63kht26Q5gTptHD+hEuRgTS04cTCixz128svz3x7XFrUU
	 jR5gjD3q7YQCUKibN17R6aVWkI0VkpqUqWqbvSXjK03wIVYZZia9PuJWZ/MdeD66rxmVZ
	 /kmWllbfR4idiytrgbvYvSwah/lQ8oStosQevXhp8tYHkBgjLbyvDZ4X9MrO+d2nqnckg
	 6XYzNd9lUh4bYn490/HOrg6Q9f+ctSBcl/lnr2SvVJzInR6NEKrc5GAcPRZ10HWfiwfUW
	 P4EoxqhU9U7lCEfPASQDCtBj6mRd6dBPpu1yw9vSG6iyo+PfZ5r7MG6kovm+apunRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Smurf-Spam-Score:X-Smurf-Whitelist;
	bh=blxQ7GMv/YX+FTZN2WOqDCIHKDjA1ZUAwswfLqo4mKI=;
	b=OASzvrKeRN+IRhFu1hUZ7dAye+1l93/oX7TzfVlu12Y1Dbb65cZcBNssKFrLgRK6nDsS
	 JK2CbCGfZzwD5vstpKbRDGkpMY2ednAAvBCDsQ6rzfUbwRqiugXjpsA72+2HoJ+VH08nD
	 EJGrrH1islEYhApGNCD78bPhCAp2O53FsYb8j25I1dHFmhZBJcmgAIasTpbtCW1F28wBj
	 t3rdMEh7loU/I/obnLjK3RiITV7xba2XybBhD8q4h6ZSrMsTzS+358I3CuS/QAdWIUo9Z
	 A3+wkdRaHaGLLl1lVG+Gzmf1FMOH+LS7wCOL2U1x7zB63zUZCU9LfPr5uOFek9/I47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=urlichs.de;
	spf=fail smtp.mailfrom=urlichs.de;
	dkim=pass header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=j3EPyg7k;
	arc=none smtp.remote-ip=213.95.149.21
Received: from mail.m-u.xyz (mail.m-u.xyz [213.95.149.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1525606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1525606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=urlichs.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=urlichs.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=j3EPyg7k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=urlichs.de;
	s=20160512; h=Message-ID:Date:From;
	bh=blxQ7GMv/YX+FTZN2WOqDCIHKDjA1ZUAwswfLqo4mKI=; b=j3EPyg7klWp3ABGx8XZcT0nUxG
	ehLhb/rrMRv1Q/CWUff+I5msgIrX9fXnaHqDdeqEUDzeHn+1Wkm+VTiBYL0OVhU3DLzSe76xlUlHt
	joawZOLLgt9UyOfhjLaf0aeP6nwMoYq8+KlRHj2gH6wq0uoO+/0lqoEFVOy7euzfRknJk9N8PD2js
	H96Q7od16QqPhzGkefatyetkTGQP5trjzqhmH7glHuczOeKT4aG032jm7PdNVD++K/QlQ+K39svNU
	OFLqHtQW/t/1P0B9jH9sxVevO7i0y2JhfUrp1cPdwBrBoPvipUau7iMiXEKo9exMHLyG/gajICk90
	H4pgqgYB6Qb9vnrWSJUAi3mTSVVoPsubUy2SzkCh6ibunrvM3rkKwZSQX/eb+u/ATGbQ1T1KQR1i4
	xARTNcgrjnJu9Q4gHyE79fdbxpy82hRWPHqpVcP2LPfDl6q4NNOfdGd19TtPKCV/+c237lxg9Uq6T
	ZRZPsV+8gc+30RRXfryuJb4oszIr01/g0nm+afkEIqX/9TUci5dmm2NbpAtHLbxHpQzqpE/+yo9HL
	IsYJX+pW9dB7bECAmGdbYWDny2WAv9dW7byv/vVdAdgNrHU/MJPTo+THbhdGVw/yQoZZ7+ZZXt6fE
	RnopHKjIYBPWn5xmSeeGksjcdnKqSW0wICp7EAFTQ=;
Received: from bea.m-u.xyz ([2001:780:107:300::3d] helo=s-bea.alias.smurf.noris.de)
	by vm-mail with esmtp (Exim 4.98.2)
	(envelope-from <matthias@urlichs.de>)
	id 1xgOPG-000000003n0-0fdH;
	Wed, 23 Dec 2026 16:37:40 +0100
From: Matthias Urlichs <matthias@urlichs.de>
To: git@vger.kernel.org
Cc: iayaou@groupbees.fr,
	me@jaspermayone.com,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com,
	Matthias Urlichs <matthias@urlichs.de>,
	Karthik Nayak <karthik@nayak.im>,
	Jacob Abel <jacobabel@nullpo.dev>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>,
	Caleb White <cdwhite3@pm.me>,
	Taylor Blau <me@ttaylorr.com>
Subject: [PATCH 2/3] worktree move: support worktrees with submodules
Date: Wed, 23 Dec 2026 16:36:19 +0100
Message-ID: <20261223153621.3834-3-matthias@urlichs.de>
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

Teach "git worktree move" how to move a worktree with submodules.

This was blocked since 78d986b252 (worktree move: refuse to move
worktrees with submodules, 2018-02-12), because the submodules' .git
files contain relative paths which the move may invalidate.

This commit lists the populated submodules, including nested ones,
before renaming the worktree (as they cannot be resolved afterwards),
and reconnects them when that is done. Does not use the recursive mode
of connect_work_tree_and_git_dir(): it acts on all active submodules
whether or not they are populated, and it assumes that their git
directories are at the default location.

Special cases:

 - A submodule whose git directory is located in the worktree moves as
   a unit, so its relative paths remain valid.

 - A submodule which is itself a linked worktree of some repository
   needs its administrative files there updated instead. This case
   cuases the rename to be refused.

Unpopulated submodules which have a git directory no longer prevent the
move. "git submodule update" sets core.worktree when it populates them.

Signed-off-by: Matthias Urlichs <matthias@urlichs.de>
---
 Documentation/git-worktree.adoc |   6 +-
 builtin/worktree.c              | 104 ++++++++++++++++++++++++++--
 t/t2403-worktree-move.sh        | 117 ++++++++++++++++++++++++++++++--
 3 files changed, 217 insertions(+), 10 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 2c9b37de9f..e45659f4a3 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -124,8 +124,10 @@ Optionally, specify a reason for the lock with `--reason`.
 
 `move`::
 
-Move a worktree to a new location. Note that the main worktree or linked
-worktrees containing submodules cannot be moved with this command. (The
+Move a worktree to a new location. Submodules in the worktree are
+adjusted to the new location, unless a submodule is itself a linked
+worktree of another repository; in that case the move is refused.
+Note that the main worktree cannot be moved with this command. (The
 `git worktree repair` command, however, can reestablish the connection
 with linked worktrees if you move the main worktree manually.)
 
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 04fe9b9628..53b9078495 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -22,7 +22,10 @@
 #include "remote.h"
 #include "run-command.h"
 #include "hook.h"
+#include "setup.h"
 #include "sigchain.h"
+#include "sparse-index.h"
+#include "string-list.h"
 #include "submodule.h"
 #include "utf8.h"
 #include "worktree.h"
@@ -1289,7 +1292,82 @@ static void validate_no_submodules(const struct worktree *wt)
 	free(wt_gitdir);
 
 	if (found_submodules)
-		die(_("working trees containing submodules cannot be moved or removed"));
+		die(_("working trees containing submodules cannot be removed"));
+}
+
+static void collect_submodules_in_index(struct index_state *istate,
+					const char *wt_path, const char *prefix,
+					struct string_list *submodules)
+{
+	/* TODO: audit for interaction with sparse-index. */
+	ensure_full_index(istate);
+	for (unsigned int i = 0; i < istate->cache_nr; i++) {
+		const struct cache_entry *ce = istate->cache[i];
+		struct strbuf common_dir = STRBUF_INIT;
+		struct repository subrepo;
+		char *name, *path, *dotgit, *git_dir, *sub_prefix;
+		const char *gitfile;
+		int err;
+
+		if (!S_ISGITLINK(ce->ce_mode))
+			continue;
+		/* Unmerged entries appear once per stage. */
+		if (i && !strcmp(ce->name, istate->cache[i - 1]->name))
+			continue;
+
+		name = xstrfmt("%s%s", prefix, ce->name);
+		path = xstrfmt("%s/%s", wt_path, name);
+		if (!is_submodule_populated_gently(path, &err)) {
+			free(name);
+			free(path);
+			continue;
+		}
+
+		dotgit = xstrfmt("%s/.git", path);
+		gitfile = read_gitfile(dotgit);
+		git_dir = real_pathdup(gitfile ? gitfile : dotgit, 1);
+		if (get_common_dir_noenv(&common_dir, git_dir))
+			die(_("submodule '%s' is itself a linked worktree, "
+			      "which cannot be moved or removed along with "
+			      "its superproject"), name);
+
+		string_list_append(submodules, name)->util = xstrdup(git_dir);
+
+		if (repo_init(&subrepo, git_dir, path))
+			die(_("could not open the repository of submodule '%s'"),
+			    name);
+		if (repo_read_index(&subrepo) < 0)
+			die(_("index file corrupt in repo %s"), git_dir);
+		sub_prefix = xstrfmt("%s/", name);
+		collect_submodules_in_index(subrepo.index, wt_path, sub_prefix,
+					    submodules);
+		repo_clear(&subrepo);
+
+		strbuf_release(&common_dir);
+		free(sub_prefix);
+		free(git_dir);
+		free(dotgit);
+		free(path);
+		free(name);
+	}
+}
+
+/*
+ * List the populated submodules of a worktree, including nested ones. The
+ * items' strings are paths relative to the worktree, their util pointers are
+ * the absolute paths of the git directories.
+ */
+static void collect_submodules(const struct worktree *wt,
+			       struct string_list *submodules)
+{
+	struct index_state istate = INDEX_STATE_INIT(the_repository);
+	char *wt_gitdir = get_worktree_git_dir(wt);
+
+	if (read_index_from(&istate, worktree_git_path(wt, "index"),
+			    wt_gitdir) > 0)
+		collect_submodules_in_index(&istate, wt->path, "", submodules);
+	discard_index(&istate);
+	free(wt_gitdir);
 }
 
 static int move_worktree(int ac, const char **av, const char *prefix,
@@ -1307,8 +1385,10 @@ static int move_worktree(int ac, const char **av, const char *prefix,
 	struct worktree **worktrees, *wt;
 	struct strbuf dst = STRBUF_INIT;
 	struct strbuf errmsg = STRBUF_INIT;
+	struct string_list submodules = STRING_LIST_INIT_DUP;
+	struct string_list_item *item;
 	const char *reason = NULL;
-	char *path;
+	char *path, *old_path;
 
 	ac = parse_options(ac, av, prefix, options, git_worktree_move_usage,
 			   0);
@@ -1336,8 +1416,6 @@ static int move_worktree(int ac, const char **av, const char *prefix,
 	}
 	check_candidate_path(dst.buf, force, worktrees, "move");
 
-	validate_no_submodules(wt);
-
 	if (force < 2)
 		reason = worktree_lock_reason(wt);
 	if (reason) {
@@ -1351,11 +1429,29 @@ static int move_worktree(int ac, const char **av, const char *prefix,
 		    errmsg.buf);
 	strbuf_release(&errmsg);
 
+	/* Once the worktree has moved, its submodules cannot be resolved. */
+	collect_submodules(wt, &submodules);
+	old_path = real_pathdup(wt->path, 1);
+
 	if (rename(wt->path, dst.buf) == -1)
 		die_errno(_("failed to move '%s' to '%s'"), wt->path, dst.buf);
 
 	update_worktree_location(wt, dst.buf, use_relative_paths);
 
+	for_each_string_list_item(item, &submodules) {
+		/*
+		 * A git directory inside the worktree has moved along with
+		 * it, so the relative paths are still correct.
+		 */
+		if (dir_inside_of(item->util, old_path) >= 0)
+			continue;
+		path = xstrfmt("%s/%s", wt->path, item->string);
+		connect_work_tree_and_git_dir(path, item->util, 0);
+		free(path);
+	}
+
+	string_list_clear(&submodules, 1);
+	free(old_path);
 	strbuf_release(&dst);
 	free_worktrees(worktrees);
 	return 0;
diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
index c227797655..c85d7dfa3f 100755
--- a/t/t2403-worktree-move.sh
+++ b/t/t2403-worktree-move.sh
@@ -146,11 +146,120 @@ test_expect_success 'move a repo with uninitialized submodule' '
 	)
 '
 
-test_expect_success 'not move a repo with initialized submodule' '
+# Create "$1/super" whose submodule "sub" has the nested submodules "inner"
+# and "unused", and a linked worktree "$1/wt" where all but "unused" are
+# populated. Requires protocol.file.allow=always.
+create_worktree_with_submodules () {
+	mkdir "$1" &&
 	(
-		cd withsub &&
-		git -c protocol.file.allow=always -C third submodule update &&
-		test_must_fail git worktree move third forth
+		cd "$1" &&
+		test_create_repo inner &&
+		test_commit -C inner inner &&
+		test_create_repo sub &&
+		test_commit -C sub sub &&
+		git -C sub submodule add "$PWD/inner" inner &&
+		git -C sub submodule add "$PWD/inner" unused &&
+		git -C sub commit -m submodules &&
+		test_create_repo super &&
+		test_commit -C super super &&
+		git -C super submodule add "$PWD/sub" sub &&
+		git -C super commit -m submodule &&
+		git -C super worktree add ../wt &&
+		git -C wt submodule update --init &&
+		git -C wt/sub submodule update --init inner
+	)
+}
+
+# Verify that the submodules in worktree "$1" are connected to it.
+test_submodules_connected () {
+	local dir &&
+	for dir in "$1" "$1/sub" "$1/sub/inner"
+	do
+		echo "$(pwd)/$dir" >expect &&
+		git -C "$dir" rev-parse --show-toplevel >actual &&
+		test_cmp expect actual || return 1
+	done &&
+	git -C "$1" status --porcelain >actual &&
+	test_must_be_empty actual &&
+	test_path_is_missing "$1/sub/unused/.git"
+}
+
+test_expect_success 'move a worktree with submodules' '
+	test_config_global protocol.file.allow always &&
+	create_worktree_with_submodules move &&
+	(
+		cd move &&
+		git -C super worktree move ../wt ../sibling &&
+		test_submodules_connected sibling &&
+		mkdir -p a/b &&
+		git -C super worktree move ../sibling ../a/b/deep &&
+		test_submodules_connected a/b/deep &&
+		git -C a/b/deep submodule update --recursive
+	)
+'
+
+test_expect_success 'move a worktree with a modified submodule' '
+	(
+		cd move &&
+		>a/b/deep/sub/untracked &&
+		git -C super worktree move ../a/b/deep ../a/b/dirty &&
+		echo "?? untracked" >expect &&
+		git -C a/b/dirty/sub status --porcelain >actual &&
+		test_cmp expect actual &&
+		rm a/b/dirty/sub/untracked
+	)
+'
+
+test_expect_success 'move a worktree with a submodule using worktree config' '
+	(
+		cd move &&
+		dir=$(git -C a/b/dirty/sub rev-parse --absolute-git-dir) &&
+		worktree=$(git config -f "$dir/config" core.worktree) &&
+		git config -f "$dir/config" extensions.worktreeConfig true &&
+		git config -f "$dir/config.worktree" core.worktree "$worktree" &&
+		git config -f "$dir/config" --unset core.worktree &&
+		git -C super worktree move ../a/b/dirty ../config &&
+		test_submodules_connected config
+	)
+'
+
+test_expect_success 'move a worktree with a deinitialized submodule' '
+	test_config_global protocol.file.allow always &&
+	(
+		cd move &&
+		git -C config submodule deinit -f sub &&
+		git -C super worktree move ../config ../a/deinit &&
+		git -C a/deinit submodule update --init --recursive sub &&
+		git -C a/deinit/sub status
+	)
+'
+
+test_expect_success 'move a worktree with an embedded submodule git directory' '
+	test_config_global protocol.file.allow always &&
+	create_worktree_with_submodules embedded &&
+	(
+		cd embedded &&
+		git -C wt submodule deinit -f sub &&
+		git clone sub wt/sub &&
+		git -C wt/sub submodule update --init inner &&
+		mkdir a &&
+		git -C super worktree move ../wt ../a/wt &&
+		test_path_is_dir a/wt/sub/.git &&
+		test_submodules_connected a/wt
+	)
+'
+
+test_expect_success 'refuse to move a submodule that is a linked worktree' '
+	test_config_global protocol.file.allow always &&
+	create_worktree_with_submodules linked &&
+	(
+		cd linked &&
+		git -C super worktree add ../wt2 &&
+		git -C super/sub worktree add "$PWD/wt2/sub" &&
+		test_must_fail git -C super worktree move ../wt2 ../wt3 2>err &&
+		test_grep "is itself a linked worktree" err &&
+		test_path_is_dir wt2/sub &&
+		test_path_is_missing wt3
 	)
 '
 
-- 
2.55.0

