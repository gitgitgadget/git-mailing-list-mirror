Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837361;
	b=0XfyWUv+fn0/x91z5OxNr0MsbblGgIi+m+r5F4KUE61zruNHOUtxYc0TOiIlGXtJsn6C
	 jr8ZH4MXNzYYMOcok8bpd0dp7O9wsu06Zpp1Yw9LlyWVafRuAxwRBixWN/sGBzpGr+6g8
	 j7xWbhTk0nPpcpN/YycwkeA6L/V4VhnRxOwLm+1E+OBqu9RvqRx1gyJ0U01TsP7GvmxDh
	 iMwy2uK6sFKy9hIdfLM8rl6YeRwRrV27+E/8n+MKvEQyajbZ//zp1HZOZ0KIHuXNxIrwg
	 lrCYqwfh91ZjlE83JGqHkbYc/82GrgG/ydvuEI/SqkNIFqEKVgSR9TUh2k2f/oJk7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=iFPYmux1inkMZqWXapv5ZI40uTjy1zEaJsdTKGoG0hI=;
	b=zxQuwV/EmmzG9Nxzf1PPSUhxhpLwSP0VwVdNXqRk+SktnNjvNG/Zx5ktvrS/TAcyzlX7
	 teGIEHZyn+qKyF/0R5yaRwK7SxRZ+aMzU8a82aCkAOVdY5mkIyk9ayfYYOWR/DkInOPzT
	 h/7vQv4jrgGKbeP+YAWD1gkExOw7pvGAdCTQ4KFOPR5J67+ImS+JoyHH2CKv85PEQj5RX
	 MXiOtyCLKDwHtFMIQVsapiN3idppE93/LW3OVJJU0CMyk8h5CzYtWuyhf3tAsBgesXMyN
	 vb6sCcXx9ZobQXCyRp071TRLAMN5fqpkLIkoAalq297m/+da2Z4tJw4CEx6XnFKGGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsLoZ+65;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A1F60A260F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A1F60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsLoZ+65
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-49429181ce9so702175fac.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837359; x=1797442159; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFPYmux1inkMZqWXapv5ZI40uTjy1zEaJsdTKGoG0hI=;
        b=zsLoZ+655fsHgfYBJHc5FraECwI2J4loik/hrhSrHovFxeWa32YP0OUG3juId86Yh6
         +jQxk2C3broDWYsHkMe6OXBugjB32haufTTRu7tvNmDSLFoQmxzPh9td3uLSAJb/tkz7
         SXN157Ao2LRBtREBKk3Nxu8z8aLplBJ+byyN27j4Hk3zTWlBnBKAwQqPP89inCojgfjm
         o/WMbx4HSWHt2M+s221XGIN7p/wjGp8mM5ydwuzxWo4JBmIpH1Y7Des9YOV3q2ZzQqBK
         kwBHS0uqdWEd8vaI4ACi0mTfGXbsfKAATcLqxmxAFvpyi2vdoE0cXWg3mtLaLC/PE/gd
         7mGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837359; x=1797442159;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFPYmux1inkMZqWXapv5ZI40uTjy1zEaJsdTKGoG0hI=;
        b=uzwj4K+fuDt2Uwcp1fkeNMJC0fxItQZDxwvNvLI0eSGmrAcf18302Zy38M/DVGahv5
         hmeoMNliwOXXzu2KwGuCZAt+i54ZI+v+wgoEobtmXIaGueWOP8p9O02RKCFE/zcqC+z8
         U6QESLI+XBOBoC+xRNqe+arrjIBNeAR2Iqte+j/ACxHdsARvW4yAwnKzblHbgWs5AVOn
         UhIRatwgpv3G1KQiaFPbQgJWYJPq9XVrIGCzfk7b4pjBTb5pRD8srhT/I8H8QNMXePEk
         jY7jbMYdUQHLdnoTlUGLyRRbxnwfg6VNA/o6aKpbHpkZOPRgyjCFM47CeDdB9YMrARef
         JGqQ==
X-Gm-Message-State: APuU4Z/69/a3HHxSJLXHqXqSPoqhkDP5TlPOoFZ2Z67X4Gv47NYtXYg3
	ZNg3pS/9i4CfmDJzZNnXtt7j4w+DfF2Nsv5b5nBqpsk95t9lVmqKPuN20xquXw==
X-Gm-Gg: AZFdTZdelbN+3einIjUYeZVoXJP6FvQRYRqPsO+tCR4sAu/lML19I2BM+JoHLnkc0TQ
	ociR5UydvZXQMQ2JhslTHUKAUQRGu3VHHEODl2icgz7PtBWn2z7gHyEv414Eev+JZx276xnRSIq
	OjDcu9vNWFYMwiphpLndOVYw0OU6X8f47jPUGkUH7e4KgQYRcdayC2/AAMMrrX9UuvwOrOzrKjd
	lqDOiDV5sHK7OCm4qWrZ6e6xZv+6GS1dnM7/bF/Y+6jD5oYH/odhLgGEYOq6RlIqisc5uDutPkR
	/2OOVdH4vhzGzGuMMcaDbolvvg9LZcUKLTG076oSSFzwWY4TskYC4dwqxTtZn3vWXlbD3b1shnc
	uNvF80pTCGSLobY+hfPQlP354bXt+ze1DJn/UYljeW+NWWKSlpOx2KOAzc2ZqJe2GAg3BouGxWE
	oS2rVo7CZhbA3ZQ7BfetAuqK45ETl+daoCO5iePpAJLJwuoKOvBPZMqchldpocD1agy7NsJLrPM
	87p9wcXVuRslYrhSW00mp+UXOi48V0ghVjIrTtMiPRxyFVM7gudAkkP6zusdyFroKX0nk/ijzo4
	reZ5CtI1Dwg8E15jYeWhkyxehzxTUksw
X-Received: by 2002:a05:6870:248c:b0:4bc:cac9:2aaf with SMTP id 586e51a60fabf-4f5150458e6mr2489726fac.19.1796837359214;
        Wed, 09 Dec 2026 09:29:19 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm2414063fac.11.2026.12.09.09.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
Message-Id: <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:29:03 +0000
Subject: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees of
 merged branches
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
every topic that has landed, each with its own checkout and build
output taking up disk space. "git branch --delete-merged" skips the
branches checked out there, so cleaning up takes a pipeline through
"git for-each-ref" and "git worktree remove" first.

Add --remove-worktrees. With --delete-merged, --delete-integrated, -d
or -D, it removes the linked worktree that has a branch checked out
and then deletes the branch:

    $ git branch --remove-worktrees --delete-merged origin
    Removed worktree '/src/proj-topic'.
    Deleted branch topic (was 1a2b3c4).

A worktree is removed the way "git worktree remove" does it, so one
with modified or untracked files, a locked one and one with submodules
are kept along with their branch. Ignored files such as build output
go with the worktree, which is why this needs an option. The main
worktree, the one the command runs in and one in the middle of a
rebase or bisect are always kept.

With -d, the worktree is only removed once the branch is known to be
fully merged, so a branch that "git branch -d" refuses keeps its
worktree too.

With --dry-run the worktrees are listed without asking whether
"git worktree remove" would refuse them.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-branch.adoc |  23 +++++--
 builtin/branch.c              |  91 ++++++++++++++++++++++----
 t/t3200-branch.sh             | 120 ++++++++++++++++++++++++++++++++++
 3 files changed, 218 insertions(+), 16 deletions(-)

diff --git a/Documentation/git-branch.adoc b/Documentation/git-branch.adoc
index 20945a35ee..4a22e5629d 100644
--- a/Documentation/git-branch.adoc
+++ b/Documentation/git-branch.adoc
@@ -23,10 +23,10 @@ git branch (--set-upstream-to=<upstream>|-u <upstream>) [<branch-name>]
 git branch --unset-upstream [<branch-name>]
 git branch (-m|-M) [<old-branch>] <new-branch>
 git branch (-c|-C) [<old-branch>] <new-branch>
-git branch (-d|-D) [-r] [--dry-run] <branch-name>...
+git branch (-d|-D) [-r] [--dry-run] [--remove-worktrees] <branch-name>...
 git branch --edit-description [<branch-name>]
-git branch [--dry-run] (--delete-merged <pattern>)... [<branch-pattern>...]
-git branch [--dry-run] (--delete-integrated <pattern>)... [<branch-pattern>...]
+git branch [--dry-run] [--remove-worktrees] (--delete-merged <pattern>)... [<branch-pattern>...]
+git branch [--dry-run] [--remove-worktrees] (--delete-integrated <pattern>)... [<branch-pattern>...]
 
 DESCRIPTION
 -----------
@@ -219,7 +219,7 @@ A branch is not deleted when:
 +
 --
 * its configured upstream ref no longer exists,
-* it is checked out in any worktree,
+* it is checked out in a worktree that `--remove-worktrees` does not remove,
 * pushing it to the remote configured by
   `branch.<name>.remote` would update its upstream, so it cannot be
   distinguished from a branch that just looks fully merged right
@@ -260,6 +260,21 @@ remove it anyway.
 	committing to the deletion.  Other operations, such as creating
 	or renaming a branch, do not support it.
 
+`--remove-worktrees`::
+	With `-d`, `-D`, `--delete-merged` or `--delete-integrated`,
+	remove the linked worktree that has a branch checked out, then
+	delete the branch. The worktree is removed the same way as
+	with `git worktree remove`, so a worktree with modified or
+	untracked files, a locked worktree and a worktree with
+	submodules are kept, and so is their branch. Files that are
+	ignored by Git, such as build output, are deleted with the
+	worktree. The main worktree, the worktree the command runs in
+	and a worktree in the middle of a rebase or bisect are never
+	removed.
++
+With `--dry-run`, the worktrees that would be removed are listed
+without checking whether `git worktree remove` would refuse them.
+
 `-v`::
 `-vv`::
 `--verbose`::
diff --git a/builtin/branch.c b/builtin/branch.c
index 6c220b1d29..ebc53eebb1 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -34,6 +34,7 @@
 #include "diffcore.h"
 #include "hex.h"
 #include "revision.h"
+#include "run-command.h"
 #include "tree-walk.h"
 #include "xdiff-interface.h"
 
@@ -211,6 +212,7 @@ enum delete_branch_flags {
 	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
 	DELETE_BRANCH_DRY_RUN = (1 << 4),
 	DELETE_BRANCH_INTEGRATED = (1 << 5),
+	DELETE_BRANCH_REMOVE_WORKTREES = (1 << 6),
 };
 
 static int check_branch_commit(const char *branchname, const char *refname,
@@ -245,6 +247,37 @@ static void delete_branch_config(const char *branchname)
 	strbuf_release(&buf);
 }
 
+static struct worktree *removable_worktree(struct worktree **worktrees,
+					   const char *refname)
+{
+	for (; *worktrees; worktrees++) {
+		struct worktree *wt = *worktrees;
+
+		if (!is_main_worktree(wt) && !wt->is_current &&
+		    wt->head_ref && !strcmp(wt->head_ref, refname))
+			return wt;
+	}
+	return NULL;
+}
+
+static int remove_worktree(const struct worktree *wt, unsigned int flags)
+{
+	struct child_process cp = CHILD_PROCESS_INIT;
+	bool dry_run = flags & DELETE_BRANCH_DRY_RUN;
+
+	if (!dry_run) {
+		cp.git_cmd = 1;
+		strvec_pushl(&cp.args, "worktree", "remove", wt->path, NULL);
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
 static int delete_branches(int argc, const char **argv, int kinds,
 			   unsigned int flags, struct strmap *landed_commits)
 {
@@ -259,6 +292,7 @@ static int delete_branches(int argc, const char **argv, int kinds,
 	enum interpret_branch_kind allowed_interpret;
 	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
 	struct string_list_item *item;
+	struct worktree **worktrees = NULL;
 	int branch_name_pos;
 	const char *fmt_remotes = "refs/remotes/%s";
 	static const char *const msg_templates[2][3] = {
@@ -298,9 +332,13 @@ static int delete_branches(int argc, const char **argv, int kinds,
 	    !(flags & DELETE_BRANCH_NO_HEAD_FALLBACK))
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
@@ -317,11 +355,15 @@ static int delete_branches(int argc, const char **argv, int kinds,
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
 
@@ -367,6 +409,11 @@ static int delete_branches(int argc, const char **argv, int kinds,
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
@@ -406,6 +453,8 @@ static int delete_branches(int argc, const char **argv, int kinds,
 		free(describe_ref);
 	}
 	string_list_clear(&refs_to_delete, 0);
+	if (worktrees)
+		free_worktrees(worktrees);
 
 	free(name);
 	strbuf_release(&bname);
@@ -1110,14 +1159,16 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 	return true;
 }
 
-static bool kept_by_worktree(const char *branch_name,
-			     unsigned int flags)
+static bool kept_by_worktree(struct worktree **worktrees,
+			     const char *branch_name, unsigned int flags)
 {
 	char *refname = xstrfmt("refs/heads/%s", branch_name);
 	const char *path = branch_checked_out(refname);
+	bool removable = path && worktrees &&
+			 removable_worktree(worktrees, refname);
 
 	free(refname);
-	if (!path)
+	if (!path || removable)
 		return false;
 	if (!(flags & DELETE_BRANCH_QUIET))
 		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
@@ -1138,8 +1189,12 @@ static int delete_merged_branches(const struct strvec *upstreams,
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
@@ -1187,7 +1242,7 @@ static int delete_merged_branches(const struct strvec *upstreams,
 		}
 
 		if (!opted_out_of_delete_merged(&key, branch_name, flags) &&
-		    !kept_by_worktree(branch_name, flags))
+		    !kept_by_worktree(worktrees, branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1197,7 +1252,7 @@ static int delete_merged_branches(const struct strvec *upstreams,
 
 		if (strmap_contains(&landed_commits, branch_name) &&
 		    !opted_out_of_delete_merged(&key, branch_name, flags) &&
-		    !kept_by_worktree(branch_name, flags))
+		    !kept_by_worktree(worktrees, branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1235,6 +1290,8 @@ static int delete_merged_branches(const struct strvec *upstreams,
 	strmap_clear(&landed_commits, 0);
 	strset_clear(&protected_branch_names);
 	strset_clear(&deletable_branch_names);
+	if (worktrees)
+		free_worktrees(worktrees);
 	ref_array_clear(&candidates);
 	ref_filter_clear(&filter);
 	return ret;
@@ -1307,6 +1364,7 @@ int cmd_branch(int argc,
 	struct strvec delete_merged = STRVEC_INIT;
 	struct strvec delete_integrated = STRVEC_INIT;
 	int dry_run = 0;
+	int remove_worktrees = 0;
 	const char *new_upstream = NULL;
 	int noncreate_actions = 0;
 	/* possible options */
@@ -1368,6 +1426,8 @@ int cmd_branch(int argc,
 			PARSE_OPT_NONEG, parse_opt_strvec),
 		OPT_BOOL(0, "dry-run", &dry_run,
 			N_("only print which branches would be deleted")),
+		OPT_BOOL(0, "remove-worktrees", &remove_worktrees,
+			N_("remove the worktrees that have the deleted branches checked out")),
 		OPT__FORCE(&force, N_("force creation, move/rename, deletion"), PARSE_OPT_NOCOMPLETE),
 		OPT_MERGED(&filter, N_("print only branches that are merged")),
 		OPT_NO_MERGED(&filter, N_("print only branches that are not merged")),
@@ -1444,6 +1504,10 @@ int cmd_branch(int argc,
 		die(_("--dry-run is not supported for this operation"));
 	}
 
+	if (remove_worktrees && !delete && !delete_merged.nr &&
+	    !delete_integrated.nr)
+		die(_("--remove-worktrees can only be used when deleting branches"));
+
 	if (recurse_submodules_explicit) {
 		if (!submodule_propagate_branches)
 			die(_("branch with --recurse-submodules can only be used if submodule.propagateBranches is enabled"));
@@ -1481,18 +1545,21 @@ int cmd_branch(int argc,
 		ret = delete_branches(argc, argv, filter.kind,
 				      (delete > 1 ? DELETE_BRANCH_FORCE : 0) |
 				      (quiet ? DELETE_BRANCH_QUIET : 0) |
-				      (dry_run ? DELETE_BRANCH_DRY_RUN : 0),
+				      (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
+				      (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0),
 				      NULL);
 		goto out;
 	} else if (delete_merged.nr) {
 		ret = delete_merged_branches(&delete_merged, argv,
 					     (quiet ? DELETE_BRANCH_QUIET : 0) |
-					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0));
+					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
+					     (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0));
 		goto out;
 	} else if (delete_integrated.nr) {
 		ret = delete_merged_branches(&delete_integrated, argv,
 					     (quiet ? DELETE_BRANCH_QUIET : 0) |
 					     (dry_run ? DELETE_BRANCH_DRY_RUN : 0) |
+					     (remove_worktrees ? DELETE_BRANCH_REMOVE_WORKTREES : 0) |
 					     DELETE_BRANCH_INTEGRATED);
 		goto out;
 	} else if (show_current) {
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index dc53fc2148..eca0c0cd5d 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2682,6 +2682,126 @@ test_expect_success '--delete-merged names the worktree that keeps a merged bran
 	)
 '
 
+test_expect_success '--delete-merged --remove-worktrees removes clean worktrees' '
+	test_when_finished "rm -rf clean-wt dirty-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch clean &&
+	create_merged_branch dirty &&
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
+		dirty=$(git rev-parse --short dirty) &&
+
+		git branch --dry-run --remove-worktrees \
+			--delete-merged origin/next >actual 2>err &&
+
+		cat >expect <<-EOF &&
+		Would remove worktree ${SQ}$clean_wt${SQ}.
+		Would remove worktree ${SQ}$dirty_wt${SQ}.
+		Would delete branch clean (was $clean).
+		Would delete branch dirty (was $dirty).
+		EOF
+		test_cmp expect actual &&
+		echo "Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})" >expect &&
+		test_cmp expect err &&
+		test_path_is_dir ../clean-wt &&
+
+		test_must_fail git branch --remove-worktrees \
+			--delete-merged origin/next >actual 2>err &&
+
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$clean_wt${SQ}.
+		Deleted branch clean (was $clean).
+		EOF
+		test_cmp expect actual &&
+		cat >expect <<-EOF &&
+		Skipping ${SQ}current${SQ} (checked out in ${SQ}$repo${SQ})
+		fatal: ${SQ}$dirty_wt${SQ} contains modified or untracked files, use --force to delete it
+		EOF
+		test_cmp expect err &&
+		test_path_is_missing ../clean-wt &&
+		test_path_is_file ../dirty-wt/untracked &&
+		check_branches <<-\EOF
+		current
+		dirty
+		main
+		EOF
+	)
+'
+
+test_expect_success '--remove-worktrees keeps a worktree in the middle of a rebase' '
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
+		git branch --remove-worktrees --delete-merged origin/next >actual 2>&1 &&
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
+test_expect_success 'branch -d --remove-worktrees keeps the worktree of an unmerged branch' '
+	test_when_finished "rm -rf merged-wt unmerged-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch merged &&
+	(
+		cd repo &&
+		git checkout -b unmerged --track origin/next &&
+		git commit --allow-empty -m "unmerged work" &&
+		git checkout --detach origin/next &&
+		git worktree add ../merged-wt merged &&
+		git worktree add ../unmerged-wt unmerged &&
+		merged_wt=$(git -C ../merged-wt rev-parse --show-toplevel) &&
+		merged=$(git rev-parse --short merged) &&
+
+		test_must_fail git branch -d --remove-worktrees \
+			merged unmerged >actual 2>err &&
+
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$merged_wt${SQ}.
+		Deleted branch merged (was $merged).
+		EOF
+		test_cmp expect actual &&
+		cat >expect <<-EOF &&
+		error: the branch ${SQ}unmerged${SQ} is not fully merged
+		hint: If you are sure you want to delete it, run ${SQ}git branch -D unmerged${SQ}
+		hint: Disable this message with "git config set --global advice.forceDeleteBranch false"
+		EOF
+		test_cmp expect err &&
+		test_path_is_missing ../merged-wt &&
+		test_path_is_dir ../unmerged-wt &&
+		check_branches <<-\EOF
+		main
+		unmerged
+		EOF
+	)
+'
+
+test_expect_success '--remove-worktrees requires deleting branches' '
+	test_must_fail git -C forked branch --remove-worktrees 2>err &&
+	echo "fatal: --remove-worktrees can only be used when deleting branches" >expect &&
+	test_cmp expect err
+'
+
 test_expect_success "branch -d still deletes a deleteMerged=false branch" '
 	setup_repo_for_delete_merged &&
 	create_merged_branch kept &&
-- 
gitgitgadget
