Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108994;
	b=Dnu+eFwIWVp9YXP6iEsp8qrFvcumx51ZzemdLC6gRNOfoW/Nbr7IaPwa8TXs+f+7gZT1
	 R31hSrQkKeBwha78ryv8r8qxA6vww9eoXyq2tvLaCswYdgVLTndXyjnbs8uSg5Q9Py6eD
	 51hG73EuN8Z5Bs5VNuFYkLzgAHhZhbHVP2GhS4S9mv7fGduVMlBBzTfsikzt8lp63vUOt
	 FLthsioJpOpHG7vA6mVvbbsboJlcyQTPm/Fq17G3rGBdyEeUyMMN0ZydWZmQGnsJCSCo+
	 W52czclHKoPTjMLOo6XwY8teoKT+1BRkWsO6SiMSBYOdfByoVI5RiegO8Ys34cypZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Nr1frQc1H8TooiOaQPzfYMN/R5R6YtIqOB0oKOoyjdo=;
	b=bDWz3hOp9mq4Wm1ny4k9Ba9iI0vFv5WsgOxLFkSlb/iMVBWPeOKeiKGgXjlnEryf98XO
	 UEQWU4w3if12/PGg5Sl+g02v2oeVuMocmj1cT98KM+k78VDTZXdHnTp5xFSI9Dxj2lU9Q
	 6OSgH1fQ0zUTauLP2wAez0HF9Cg5niV09bbjMaVH7irB0V4I6obyiQ1eTkECVmsfs3Qgk
	 oc3dHlsOK+UzB5vC5yJXOvukqzJH/iug1fxV1UHTv4ZyJD717x0y5+nG/pacujROoK/z2
	 AKbWSriUwV0NGG0JDKZP2AbztX/SnDKKZrwc4pRhPU9dMOddIDfAKvXoHSNIlgRhjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paweAzKj;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739CB606A682
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paweAzKj
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1886890b3a.3
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108993; x=1798713793; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nr1frQc1H8TooiOaQPzfYMN/R5R6YtIqOB0oKOoyjdo=;
        b=paweAzKjn479us1qcaSY4lsvulsyiDJVFiA59WUMPj9l/vDR8Aan5wsRLf5W0TzIDS
         5sMoPvmgWzka6pL8dXmkyHBjhbmy/Uc4VJlXL0HUhQA/e0EVyGvks0RDGgNW1Kj9eM2d
         /Eb6Ry09G2uhIUcjAYJD9d/wmV9S1offx7Hoe14dn3ECLjOKYRRDJK5EIeqjXUTdzy+r
         fc4qVOl0DfpXpiU/ZX3yoXu2o1+kwZMYcE5Sb1/bKEpdVtgpgRv9ECBgFI3GP1yW5l87
         6RWJJxgPE+YMT+EJEaoQyuJ3MVQ35+fApeY82AN6zKj1iG02ht3VTSyAkpTYCjvItnHq
         VkyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108993; x=1798713793;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nr1frQc1H8TooiOaQPzfYMN/R5R6YtIqOB0oKOoyjdo=;
        b=k2fjX3cNbtNA8nX09ZbYdYAWAAtRwvpaJjDmfyb/25ajzaoqKGIgnRrY1UqR0e13EB
         PTLz00r5AJ2OzYGmcUo7fHk3ADUnK+fvfxwF6lh4pVIs70H2KLgI2Lx28U6HPsPFHEAz
         dcBsvJ7m5YzvboUdnqfGXvzibqVJtShAG+NEz2KBH/vycO32rOuZPqq+hMICnN80wz/N
         02PbOZ8QhjvZqmgXmQ9jC03TAXVwJc6k/9I+3rxncXlOCTog221dQ/Sfx/xDPzVdV5t8
         2zgZGdHsR18TGqcoEHJSeB/8bLWtpYo2xfF66AgAQfN8gvhn2eLrf6AHpA6rIAdPKnb7
         D67A==
X-Gm-Message-State: AB4q+uHsTlmEcHU4G+OM3VJcfv3pA0Q+cH3dd2dzUMyGlTxIc+Qonr9s
	pxcYFZ74E5L2lRmX+0EGQISVYNpz6Y3yXmzjKiAh6RV6FtciNf2TIPrlYM5zDUmw
X-Gm-Gg: AZFdTZfGTAaqLacdjE+DR/HI+b/YGufXtKilLGelBt+078dztJKDjo/7yTWTfuucNML
	pwEhp4j9Mfu08JvwOFxy/Y6pYEwdElpWCFsADPuemndncGfDkDslBNKMFnvsRev5FJ2yhZe76+w
	NeTivPfkvOOu3/hf7mBEg9ZYsnbTkgMV4jsf8IFxF7OEKBtp9FYrduMX2RjbeWLZSa3lpX4bsZ0
	arNekqXmOoK45HaKscT1FDbdKrGECdMNzXxrI5YbBZZ6T3TK0FNQ3B5PKfyPwSibCcFBsEAd2Go
	qjpLXcn5wE9lmhcQw2o0VftkK5B4vcV7yNmrPZgcb9ORYj7PCbQvRMZkTLAyFYvr0VpnFgjrjYT
	mwflC0uUIrMhzmr8m3K1QcQ9ZxRBhKG+1T9cYKpUF1gxbLLJrRbUfF4eqH1L6vJRz59yat/DSgX
	U+VWJrQyukBCKn7eijR4eXQuQFKAAPvG+JYxybAI+dU5MiXPuzu0M8Ty5e8PK/cdn3XuuCVYybN
	Zjpq9iRQ0DBW2VUCu6bKRPvvWJD6VGopPeRd92Yc/CqHK5g7aTsWuqasgQEF2tKANfd2utEn8vL
	PufhgbVRslnsZoR6tSE0CweStaQleaGVP4XJUZHdHN4PppoDm4G5LxE=
X-Received: by 2002:a05:6a00:1a92:b0:8bf:ef6e:1eb5 with SMTP id d2e1a72fcca58-8f274e025e9mr7580660b3a.43.1798108993465;
        Thu, 24 Dec 2026 02:43:13 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm12412863b3a.14.2026.12.24.02.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:12 -0800 (PST)
Message-Id: <10831ac43b538bf0b92ddbb283c730b074928091.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:58 +0000
Subject: [PATCH v13 12/13] worktree remove: let --delete-merged take --force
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

"git worktree remove --delete-merged" keeps every worktree that has
modified or untracked files. Someone whose finished topics each have a
scratch file or two left over has to go through the worktrees that were
skipped and remove them one at a time, with "git worktree remove --force
--delete-branch <path>".

Let --force cover them, as it does when a single worktree is removed.
With it, --delete-merged and --delete-integrated also remove a worktree
with modified or untracked files or with submodules:

    $ git worktree remove --force --delete-merged origin
    Removed worktree '/src/proj-topic'.
    Deleted branch topic (was 1a2b3c4).

Which branches are picked does not change, so no branch with work that
has not landed is deleted. A locked worktree, the main worktree, the one
the command runs in and one in the middle of a rebase or bisect are
still kept.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-worktree.adoc | 15 ++++++++-------
 branch.c                        |  7 ++++---
 branch.h                        |  3 ++-
 builtin/worktree.c              |  4 ++--
 t/t3200-branch.sh               | 26 ++++++++++++++++++++++++++
 5 files changed, 42 insertions(+), 13 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index f5908f1acd..2c88a54f33 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -16,8 +16,8 @@ git worktree lock [--reason <string>] <worktree>
 git worktree move <worktree> <new-path>
 git worktree prune [-n] [-v] [--expire <expire>]
 git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>
-git worktree remove [-n] [-q] (--delete-merged <pattern>)...
-git worktree remove [-n] [-q] (--delete-integrated <pattern>)...
+git worktree remove [-f] [-n] [-q] (--delete-merged <pattern>)...
+git worktree remove [-f] [-n] [-q] (--delete-integrated <pattern>)...
 git worktree repair [<path>...]
 git worktree unlock <worktree>
 
@@ -217,11 +217,12 @@ To remove a locked worktree, specify `--force` twice.
 	branches. Branches without a worktree are left alone. This option
 	can be given more than once.
 +
-A worktree with modified or untracked files, a locked worktree and a
-worktree with submodules are kept, and so is their branch. So are the main
-worktree, the worktree the command runs in and a worktree in the middle of
-a rebase or bisect. The reason is printed for each of them. Files that are
-ignored by Git, such as build output, are deleted with the worktree.
+A worktree with modified or untracked files and a worktree with submodules
+are kept, and so is their branch, unless `--force` is given. A locked
+worktree is kept. So are the main worktree, the worktree the command runs
+in and a worktree in the middle of a rebase or bisect. The reason is
+printed for each of them. Files that are ignored by Git, such as build
+output, are deleted with the worktree.
 
 `-d`::
 `--detach`::
diff --git a/branch.c b/branch.c
index 46e98f4efe..c4c71c16b3 100644
--- a/branch.c
+++ b/branch.c
@@ -1604,7 +1604,8 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 	return true;
 }
 
-static bool worktree_blocks_removal(struct worktree *wt, struct strbuf *reason)
+static bool worktree_blocks_removal(struct worktree *wt, unsigned int flags,
+				    struct strbuf *reason)
 {
 	if (worktree_lock_reason(wt)) {
 		strbuf_addf(reason, _("worktree '%s' is locked"), wt->path);
@@ -1612,7 +1613,7 @@ static bool worktree_blocks_removal(struct worktree *wt, struct strbuf *reason)
 	}
 	if (validate_worktree(wt, reason, WT_VALIDATE_WORKTREE_MISSING_OK))
 		return true;
-	if (!file_exists(wt->path))
+	if ((flags & DELETE_BRANCH_FORCE_WORKTREES) || !file_exists(wt->path))
 		return false;
 	if (worktree_has_submodules(wt)) {
 		strbuf_addf(reason, _("worktree '%s' contains submodules"),
@@ -1640,7 +1641,7 @@ static bool kept_by_worktree(struct worktree **worktrees,
 	if (path && worktrees)
 		wt = removable_worktree(worktrees, refname);
 	if (wt) {
-		kept = worktree_blocks_removal(wt, &reason);
+		kept = worktree_blocks_removal(wt, flags, &reason);
 	} else if (path) {
 		strbuf_addf(&reason, _("checked out in '%s'"), path);
 		kept = true;
diff --git a/branch.h b/branch.h
index ae46a19520..91842087ac 100644
--- a/branch.h
+++ b/branch.h
@@ -207,7 +207,8 @@ int delete_branches(int argc, const char **argv, int kinds,
  *
  * With DELETE_BRANCH_REMOVE_WORKTREES, only look at branches that are checked
  * out in a worktree, and remove that worktree together with the branch. A
- * branch is kept if its worktree is unclean, locked or has submodules.
+ * branch is kept if its worktree is locked. It is also kept if its worktree
+ * is unclean or has submodules, unless DELETE_BRANCH_FORCE_WORKTREES is set.
  *
  * Returns 0 on success, or 1 if any of the branches could not be deleted.
  */
diff --git a/builtin/worktree.c b/builtin/worktree.c
index f58c3f5a8a..36bd87a3fa 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -41,8 +41,8 @@
 	N_("git worktree prune [-n] [-v] [--expire <expire>]")
 #define BUILTIN_WORKTREE_REMOVE_USAGE \
 	N_("git worktree remove [-f] [-n] [-q] [--delete-branch] <worktree>"), \
-	N_("git worktree remove [-n] [-q] (--delete-merged <pattern>)..."), \
-	N_("git worktree remove [-n] [-q] (--delete-integrated <pattern>)...")
+	N_("git worktree remove [-f] [-n] [-q] (--delete-merged <pattern>)..."), \
+	N_("git worktree remove [-f] [-n] [-q] (--delete-integrated <pattern>)...")
 #define BUILTIN_WORKTREE_REPAIR_USAGE \
 	N_("git worktree repair [<path>...]")
 #define BUILTIN_WORKTREE_UNLOCK_USAGE \
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index d704be89ca..c2d3ca928f 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2853,6 +2853,32 @@ test_expect_success 'worktree remove --delete-merged keeps the base of a branch
 	)
 '
 
+test_expect_success 'worktree remove --force --delete-merged removes an unclean worktree' '
+	test_when_finished "rm -rf unclean-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch unclean &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../unclean-wt unclean &&
+		echo work >../unclean-wt/untracked &&
+		unclean_wt=$(git -C ../unclean-wt rev-parse --show-toplevel) &&
+		unclean=$(git rev-parse --short unclean) &&
+
+		git worktree remove --force --delete-merged origin/next >actual 2>&1 &&
+
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$unclean_wt${SQ}.
+		Deleted branch unclean (was $unclean).
+		EOF
+		test_cmp expect actual &&
+		test_path_is_missing ../unclean-wt &&
+		check_branches <<-\EOF
+		main
+		EOF
+	)
+'
+
 test_expect_success 'worktree remove --delete-merged does not take a worktree' '
 	test_expect_code 129 git -C forked worktree remove --delete-merged origin wt
 '
-- 
gitgitgadget

