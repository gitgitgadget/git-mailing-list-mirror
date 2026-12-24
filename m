Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108991;
	b=e7hnG1OHmOOZr3OikoO4o2LtpwaZdDw0s/wkwKmSCu8HqyFcW44v8ImliuprhXraU6Kf
	 0R/sN5AFQhEnyHBW1N8Ldwf8CXxraMs3hCE5UP3OCOg9cTpHayYZqLHvfX6GKW8M8ldhC
	 QPIXSLf9UNAZzGqVwil1ryNEOlGOP55jwb27URi0EyFsmSfHulxN6RRjQe92d1jziDmGj
	 y5G0n3EQ9aX2V0oEjSkPPo0FhEIybBs/UFGm/Rs5hsloMl02U+XwWoZ1Wqtgy6oiROK2t
	 BQo7A209qrJzGxGURo50RJfXeoQ88QPhuawHq533disbh+ash9rkDLKI4+C7fRRVhag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1fT534ydd6HL3dCPFxvR7IKvgrJ5NJsFoR1Aor5SkZ8=;
	b=T7tqaWTGm+ZHzCcEe3Pn8A8gkqcvyVh70+6cymRvLBQOYfyPzfQnIfJsVBPyRjJKYkKJ
	 4iB1Wlsd6kK1bXL6AUl9kjgh+fk3t763dQ63v1k1UpNwmEZ0gPWQO4hm/HBSZfjoeOBiw
	 tcrGe193QULHAt87E3CiIqjQUYR02BnhrAOmkKUQWWztLQgkSdkC8SpThXdKMg2uA62mJ
	 K12AwPQK0zhx5UMeDlp21qYDRXK3KzaHPA7V14JeepeAb2NpMaUfe0hFMgp37FPUuYmRS
	 BbG8vbn57uQbp1ccH3odjeF2304zhaIEW61WCK6+gxtVDkMAghpIhAZRvDdho+GdVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNW3ILzK;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3479B606A68B
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3479B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNW3ILzK
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so1583305a91.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108990; x=1798713790; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fT534ydd6HL3dCPFxvR7IKvgrJ5NJsFoR1Aor5SkZ8=;
        b=GNW3ILzKHAk5hSTE9EHoGJU/7feHRUoNiqjBxbWLiBvVDKnIVv1dGKNtj2qeUmhWaZ
         v4/5r7eMnRYIU3XRy07xVSmKzodt9uUlip13HO0NRm+FURiH6q1jFcQidUppqY7aZcqn
         5HUcFCltvwQBuquCJYyKGkNIunbfEb0vXnJ7bbTmHzCiFyAHp2rNMMxNW93JPsIaQFyA
         ebcl6l/wbUD/8KTbrrGVDlWktkGy0qTkvpjqN5eUhyy/nyWSnyn165DcYyNHV8MmMSuN
         07GhwLyT1hjZ+gcG+SbpqQ2rB4fTH7hVe5XFFn+qVzWYlUBNy+l3pH7vhiuW2AKl/zSg
         Yk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108990; x=1798713790;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fT534ydd6HL3dCPFxvR7IKvgrJ5NJsFoR1Aor5SkZ8=;
        b=bWAz0Tsn035OnS+GNCOHLFseplhkMsLTofyw89sBlygRrEhd/C1FMGQkiJSQr4129Q
         RC3VjQDZ+q0Tgyk3IdSi1zLG6TbND9E+ReJ063VicO3wdy5nn1KPbr0nbNtvxR3SzalH
         GlaDD9wxRIcw/2eu5oMMKx41QdtoVNmXvoMPfp/GuipOyb/oZ5QEkkQTuc5W8HLhwGzF
         gMJVCGnqqddbrj+GDKk8dw5sG8pSj1Er0Ugo0Whj7kb6QsnzUGxgYvkMjaYL9IgWToNe
         bqKL/G5tF6+Li5T9jj6xukXzExz2HqXidE/y3K0avfvDivTy/zPUxFqH3pa5LJOAIGRH
         q9KQ==
X-Gm-Message-State: AB4q+uGA97i6yKLeKWzpwc+vUv81jTZorxGIEeXwIohCkvkGzXksSiop
	J9EhMxE7nJ+EwkXf4DorI8sLStp5x61CKPcIYaUdB8t2Hx6+NbTC2lerzmImTzsf
X-Gm-Gg: AZFdTZdldil/BscQ/BH6KgVKrN0+RYhcQDkmm/c+6CyJmtwNxih2AAm/IpSON184cce
	PE9UItLkI/YfL/hAIQSFhBcBFfZj55pUN0WDEDtcIgw88Wx4sN46ETltIDc28zTysNDGFJYQN8E
	3D6v4x7XGcyuCT+eq/JGCJ273JcSsUiTvUte4UcsEFg03JXO5AZnh6nzylGmdQ/NzE1qwK8sHpx
	CF8ZtHUVwqfp2o3+HMF/rkkRGPklk6L5bRsCm0jOpENjzgph0XUbgMjARYuO+r4bXFboIH1IG1m
	NxeG2JkTRCRG96EqEmNwZD014Uuo4FtYjCr27Hd+s3t3eKIQSH1LZ+ujAloGNGF74gcmGySsUxC
	4Z/ydaBF7NxOHF39Shzp0ND6Fmon/efuhBk6Ao2xn5YGsyHiJ1hPBbLGMJcL0llqL0g7/LAWUG6
	ToLDcykd8DToEIL74X2bcLIaPKNKdEa0TNRKiVDnzLMU6zHaMDrxIIEaT3e0CXMWIZhqFbR/SGu
	gQGPZ044qjzSgritJHg3517qZuKzQbGRTxSA7WlLyAgrriJ/vsYG6wLEZfGb0oXRLSeOXqB57PC
	JxAosmd+qev8EvZ0zVWnOgCq8Mlu/SQhJLwyaZu6mL0V5YWq6oJgYdk=
X-Received: by 2002:a17:90b:3849:b0:3bb:7551:85ce with SMTP id 98e67ed59e1d1-3bbbb420f74mr6656712a91.23.1798108990295;
        Thu, 24 Dec 2026 02:43:10 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm5966747a91.6.2026.12.24.02.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:09 -0800 (PST)
Message-Id: <f2ff08911a3dee17fbe43f0465ea08316d230e0a.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:55 +0000
Subject: [PATCH v13 09/13] worktree remove: add --delete-branch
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

Someone who keeps one worktree per topic creates each one together with
its branch, using "git worktree add -b topic ../topic". Taking the pair
apart needs both "git worktree remove ../topic" and "git branch -d
topic". If the branch turns out not to be merged, the worktree is
already gone by then.

Add --delete-branch to "git worktree remove" as the reverse of "add -b".
The branch is deleted the way "git branch -d" deletes it:

    $ git worktree remove --delete-branch ../topic
    Removed worktree '/src/topic'.
    Deleted branch topic (was 1a2b3c4).

A branch that is not fully merged is kept together with its worktree.
--force only applies to the worktree, so it does not delete such a
branch either. A branch that is also checked out in another worktree is
kept too. The worktree the command runs in is never removed this way.

Also add --dry-run to show what would be removed, and --quiet.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-worktree.adoc | 14 +++--
 branch.c                        | 73 +++++++++++++++++++++++---
 branch.h                        |  7 +++
 builtin/worktree.c              | 41 ++++++++++++---
 t/t2403-worktree-move.sh        | 92 +++++++++++++++++++++++++++++++++
 5 files changed, 208 insertions(+), 19 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index eee645d4c2..630204ffd0 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -15,7 +15,7 @@ git worktree list [-v | --porcelain [-z]]
 git worktree lock [--reason <string>] <worktree>
 git worktree move <worktree> <new-path>
 git worktree prune [-n] [-v] [--expire <expire>]
-git worktree remove [-f] <worktree>
+git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>
 git worktree repair [<path>...]
 git worktree unlock <worktree>
 
@@ -201,6 +201,12 @@ To remove a locked worktree, specify `--force` twice.
 	exists. `-B` overrides this safeguard, resetting _<new-branch>_ to
 	_<commit-ish>_.
 
+`--delete-branch`::
+	With `remove`, also delete the branch checked out in the worktree,
+	as `git branch -d` would. If the branch is not fully merged, both
+	the branch and the worktree are kept, even with `--force`. This is
+	the reverse of `add -b`.
+
 `-d`::
 `--detach`::
 	With `add`, detach `HEAD` in the new worktree. See "DETACHED HEAD"
@@ -249,8 +255,8 @@ mismatch, even if the links are correct.
 
 `-n`::
 `--dry-run`::
-	With `prune`, do not remove anything; just report what it would
-	remove.
+	With `prune` and `remove`, do not remove anything; just report what
+	it would remove.
 
 `--orphan`::
 	With `add`, make the new worktree and index empty, associating
@@ -270,7 +276,7 @@ mismatch, even if the links are correct.
 
 `-q`::
 `--quiet`::
-	With `add`, suppress feedback messages.
+	With `add` and `remove`, suppress feedback messages.
 
 `-v`::
 `--verbose`::
diff --git a/branch.c b/branch.c
index aadeb2c0b6..ffa874c761 100644
--- a/branch.c
+++ b/branch.c
@@ -997,9 +997,10 @@ static int check_branch_commit(const char *branchname, const char *refname,
 		if (!(flags & DELETE_BRANCH_SKIP_UNMERGED)) {
 			error(_("the branch '%s' is not fully merged"),
 			      branchname);
-			advise_if_enabled(ADVICE_FORCE_DELETE_BRANCH,
-					  _("If you are sure you want to delete it, "
-					  "run 'git branch -D %s'"), branchname);
+			if (!(flags & DELETE_BRANCH_REMOVE_WORKTREES))
+				advise_if_enabled(ADVICE_FORCE_DELETE_BRANCH,
+						  _("If you are sure you want to delete it, "
+						  "run 'git branch -D %s'"), branchname);
 		}
 		return -1;
 	}
@@ -1015,6 +1016,46 @@ static void delete_branch_config(const char *branchname)
 	strbuf_release(&buf);
 }
 
+static struct worktree *removable_worktree(struct worktree **worktrees,
+					   const char *refname)
+{
+	struct worktree *found = NULL;
+
+	for (; *worktrees; worktrees++) {
+		struct worktree *wt = *worktrees;
+
+		if (!is_shared_symref(wt, "HEAD", refname))
+			continue;
+		if (found || is_main_worktree(wt) || wt->is_current ||
+		    is_worktree_being_rebased(wt, refname) ||
+		    is_worktree_being_bisected(wt, refname))
+			return NULL;
+		found = wt;
+	}
+	return found;
+}
+
+static int remove_worktree(const struct worktree *wt, unsigned int flags)
+{
+	struct child_process cp = CHILD_PROCESS_INIT;
+	bool dry_run = flags & DELETE_BRANCH_DRY_RUN;
+
+	if (!dry_run) {
+		cp.git_cmd = 1;
+		strvec_pushl(&cp.args, "worktree", "remove", NULL);
+		if (flags & DELETE_BRANCH_FORCE_WORKTREES)
+			strvec_pushl(&cp.args, "--force", "--force", NULL);
+		strvec_pushl(&cp.args, "--", wt->path, NULL);
+		if (run_command(&cp))
+			return -1;
+	}
+	if (!(flags & DELETE_BRANCH_QUIET))
+		printf(dry_run ? _("Would remove worktree '%s'.\n") :
+				 _("Removed worktree '%s'.\n"),
+		       wt->path);
+	return 0;
+}
+
 int delete_branches(int argc, const char **argv, int kinds,
 		    unsigned int flags, struct strmap *landed_commits)
 {
@@ -1029,6 +1070,7 @@ int delete_branches(int argc, const char **argv, int kinds,
 	enum interpret_branch_kind allowed_interpret;
 	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
 	struct string_list_item *item;
+	struct worktree **worktrees = NULL;
 	int branch_name_pos;
 	const char *fmt_remotes = "refs/remotes/%s";
 	static const char *const msg_templates[2][3] = {
@@ -1069,9 +1111,13 @@ int delete_branches(int argc, const char **argv, int kinds,
 	    !refs_read_ref(get_main_ref_store(the_repository), "HEAD", &head_oid))
 		head_rev = lookup_commit_reference(the_repository, &head_oid);
 
+	if (flags & DELETE_BRANCH_REMOVE_WORKTREES)
+		worktrees = get_worktrees(the_repository);
+
 	for (i = 0; i < argc; i++, strbuf_reset(&bname)) {
 		char *target = NULL;
 		int ref_flags = 0;
+		struct worktree *wt = NULL;
 
 		copy_branchname(the_repository, &bname,
 				argv[i], allowed_interpret);
@@ -1088,11 +1134,15 @@ int delete_branches(int argc, const char **argv, int kinds,
 				continue;
 			}
 			if ((path = branch_checked_out(name))) {
-				error(_("cannot delete branch '%s' "
-					"used by worktree at '%s'"),
-				      bname.buf, path);
-				ret = 1;
-				continue;
+				if (worktrees)
+					wt = removable_worktree(worktrees, name);
+				if (!wt) {
+					error(_("cannot delete branch '%s' "
+						"used by worktree at '%s'"),
+					      bname.buf, path);
+					ret = 1;
+					continue;
+				}
 			}
 		}
 
@@ -1138,6 +1188,11 @@ int delete_branches(int argc, const char **argv, int kinds,
 			goto next;
 		}
 
+		if (wt && remove_worktree(wt, flags)) {
+			ret = 1;
+			goto next;
+		}
+
 		item = string_list_append(&refs_to_delete, name);
 		item->util = xstrdup((ref_flags & REF_ISBROKEN) ? "broken"
 				    : (ref_flags & REF_ISSYMREF) ? target
@@ -1177,6 +1232,8 @@ int delete_branches(int argc, const char **argv, int kinds,
 		free(describe_ref);
 	}
 	string_list_clear(&refs_to_delete, 0);
+	if (worktrees)
+		free_worktrees(worktrees);
 
 	free(name);
 	strbuf_release(&bname);
diff --git a/branch.h b/branch.h
index 7308d4c607..353b70a28d 100644
--- a/branch.h
+++ b/branch.h
@@ -175,6 +175,8 @@ enum delete_branch_flags {
 	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
 	DELETE_BRANCH_DRY_RUN = (1 << 4),
 	DELETE_BRANCH_INTEGRATED = (1 << 5),
+	DELETE_BRANCH_REMOVE_WORKTREES = (1 << 6),
+	DELETE_BRANCH_FORCE_WORKTREES = (1 << 7),
 };
 
 /*
@@ -186,6 +188,11 @@ enum delete_branch_flags {
  * upstream to the commit they landed as. Such a branch is deleted even if it
  * is not merged. It can be NULL.
  *
+ * With DELETE_BRANCH_REMOVE_WORKTREES, the linked worktree that has a branch
+ * checked out is removed before the branch is deleted, with
+ * DELETE_BRANCH_FORCE_WORKTREES even if it is unclean or locked. The main and
+ * the current worktree are never removed.
+ *
  * Returns 0 on success, or 1 if any of the branches could not be deleted.
  */
 int delete_branches(int argc, const char **argv, int kinds,
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 203456bd23..ed71b36e29 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -17,6 +17,7 @@
 #include "path.h"
 #include "strvec.h"
 #include "branch.h"
+#include "ref-filter.h"
 #include "read-cache-ll.h"
 #include "refs.h"
 #include "remote.h"
@@ -41,7 +42,7 @@
 #define BUILTIN_WORKTREE_PRUNE_USAGE \
 	N_("git worktree prune [-n] [-v] [--expire <expire>]")
 #define BUILTIN_WORKTREE_REMOVE_USAGE \
-	N_("git worktree remove [-f] <worktree>")
+	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>")
 #define BUILTIN_WORKTREE_REPAIR_USAGE \
 	N_("git worktree repair [<path>...]")
 #define BUILTIN_WORKTREE_UNLOCK_USAGE \
@@ -1427,11 +1428,16 @@ static int delete_git_work_tree(struct worktree *wt)
 static int remove_worktree(int ac, const char **av, const char *prefix,
 			   struct repository *repo UNUSED)
 {
-	int force = 0;
+	int force = 0, dry_run = 0, quiet = 0, delete_branch = 0;
+	unsigned int flags = DELETE_BRANCH_REMOVE_WORKTREES;
 	struct option options[] = {
 		OPT__FORCE(&force,
 			 N_("force removal even if worktree is dirty or locked"),
 			 PARSE_OPT_NOCOMPLETE),
+		OPT__DRY_RUN(&dry_run, N_("do not remove, show only")),
+		OPT__QUIET(&quiet, N_("suppress informational messages")),
+		OPT_BOOL(0, "delete-branch", &delete_branch,
+			 N_("also delete the branch checked out in the worktree")),
 		OPT_END()
 	};
 	struct worktree **worktrees, *wt;
@@ -1440,6 +1446,12 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 	int ret = 0;
 
 	ac = parse_options(ac, av, prefix, options, git_worktree_remove_usage, 0);
+	if (quiet)
+		flags |= DELETE_BRANCH_QUIET;
+	if (force)
+		flags |= DELETE_BRANCH_FORCE_WORKTREES;
+	if (dry_run)
+		flags |= DELETE_BRANCH_DRY_RUN;
 	if (ac != 1)
 		usage_with_options(git_worktree_remove_usage, options);
 
@@ -1461,13 +1473,27 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 		die(_("validation failed, cannot remove working tree: %s"),
 		    errmsg.buf);
 	strbuf_release(&errmsg);
+	if (!force && file_exists(wt->path))
+		check_clean_worktree(wt, av[0]);
+
+	if (delete_branch) {
+		const char *branch;
+
+		if (!wt->head_ref ||
+		    !skip_prefix(wt->head_ref, "refs/heads/", &branch))
+			die(_("'%s' has no branch checked out"), av[0]);
+		ret = delete_branches(1, &branch, FILTER_REFS_BRANCHES, flags,
+				      NULL);
+		goto out;
+	}
+	if (dry_run) {
+		if (!quiet)
+			printf(_("Would remove worktree '%s'.\n"), wt->path);
+		goto out;
+	}
 
-	if (file_exists(wt->path)) {
-		if (!force)
-			check_clean_worktree(wt, av[0]);
-
+	if (file_exists(wt->path))
 		ret |= delete_git_work_tree(wt);
-	}
 	/*
 	 * continue on even if ret is non-zero, there's no going back
 	 * from here.
@@ -1475,6 +1501,7 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 	ret |= delete_git_dir(wt->id);
 	delete_worktrees_dir_if_empty();
 
+out:
 	free_worktrees(worktrees);
 	return ret;
 }
diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
index 85793f9460..e7d667882c 100755
--- a/t/t2403-worktree-move.sh
+++ b/t/t2403-worktree-move.sh
@@ -246,6 +246,98 @@ test_expect_success 'not remove a repo with initialized submodule' '
 	)
 '
 
+test_expect_success 'remove --dry-run keeps the worktree' '
+	git worktree add --detach dry-wt &&
+	test_when_finished "git worktree remove --force dry-wt" &&
+	dry_wt=$(git -C dry-wt rev-parse --show-toplevel) &&
+
+	git worktree remove --dry-run dry-wt >actual &&
+	echo "Would remove worktree ${SQ}$dry_wt${SQ}." >expect &&
+	test_cmp expect actual &&
+	test_path_is_dir .git/worktrees/dry-wt &&
+
+	echo work >dry-wt/untracked &&
+	test_must_fail git worktree remove --dry-run dry-wt 2>err &&
+	echo "fatal: ${SQ}dry-wt${SQ} contains modified or untracked files, use --force to delete it" >expect &&
+	test_cmp expect err &&
+	test_path_is_file dry-wt/untracked
+'
+
+test_expect_success 'remove --delete-branch undoes add -b' '
+	git worktree add -b pair pair-wt &&
+	pair_wt=$(git -C pair-wt rev-parse --show-toplevel) &&
+	pair=$(git rev-parse --short pair) &&
+
+	git worktree remove --dry-run --delete-branch pair-wt >actual &&
+	cat >expect <<-EOF &&
+	Would remove worktree ${SQ}$pair_wt${SQ}.
+	Would delete branch pair (was $pair).
+	EOF
+	test_cmp expect actual &&
+	test_path_is_dir pair-wt &&
+
+	git worktree remove --delete-branch pair-wt >actual &&
+	cat >expect <<-EOF &&
+	Removed worktree ${SQ}$pair_wt${SQ}.
+	Deleted branch pair (was $pair).
+	EOF
+	test_cmp expect actual &&
+	test_path_is_missing pair-wt &&
+	test_must_fail git show-ref --verify refs/heads/pair
+'
+
+test_expect_success 'remove --delete-branch keeps an unmerged branch and its worktree' '
+	git worktree add -b unmerged unmerged-wt &&
+	test_when_finished "git worktree remove --force unmerged-wt && git branch -D unmerged" &&
+	test_commit -C unmerged-wt --no-tag unmerged &&
+
+	test_must_fail git worktree remove --force --delete-branch unmerged-wt 2>err &&
+	echo "error: the branch ${SQ}unmerged${SQ} is not fully merged" >expect &&
+	test_cmp expect err &&
+	test_path_is_dir unmerged-wt &&
+	git show-ref --verify refs/heads/unmerged
+'
+
+test_expect_success 'remove --delete-branch needs --force for an unclean worktree' '
+	git worktree add -b unclean unclean-wt &&
+	echo work >unclean-wt/untracked &&
+	git worktree lock unclean-wt &&
+
+	test_must_fail git worktree remove --force --delete-branch unclean-wt &&
+	git worktree unlock unclean-wt &&
+	test_must_fail git worktree remove --delete-branch unclean-wt 2>err &&
+	echo "fatal: ${SQ}unclean-wt${SQ} contains modified or untracked files, use --force to delete it" >expect &&
+	test_cmp expect err &&
+	git show-ref --verify refs/heads/unclean &&
+
+	git worktree remove --quiet --force --delete-branch unclean-wt >actual &&
+	test_must_be_empty actual &&
+	test_path_is_missing unclean-wt &&
+	test_must_fail git show-ref --verify refs/heads/unclean
+'
+
+test_expect_success 'remove --delete-branch keeps a branch that is checked out twice' '
+	git worktree add -b twice twice-wt &&
+	git worktree add --force twice-wt2 twice &&
+	test_when_finished "git worktree remove --delete-branch twice-wt" &&
+	test_when_finished "git worktree remove twice-wt2" &&
+
+	test_must_fail git worktree remove --delete-branch twice-wt 2>err &&
+	test_grep "cannot delete branch ${SQ}twice${SQ} used by worktree" err &&
+	test_path_is_dir twice-wt &&
+	test_path_is_dir twice-wt2 &&
+	git show-ref --verify refs/heads/twice
+'
+
+test_expect_success 'remove --delete-branch refuses a worktree without a branch' '
+	git worktree add --detach detached-wt &&
+	test_when_finished "git worktree remove detached-wt" &&
+	test_must_fail git worktree remove --delete-branch detached-wt 2>err &&
+	echo "fatal: ${SQ}detached-wt${SQ} has no branch checked out" >expect &&
+	test_cmp expect err &&
+	test_path_is_dir detached-wt
+'
+
 test_expect_success 'move worktree with absolute path to relative path' '
 	test_config worktree.useRelativePaths false &&
 	git worktree add ./absolute &&
-- 
gitgitgadget

