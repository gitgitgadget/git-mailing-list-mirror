Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837353;
	b=Zu0pqZERvTrhYgyQagwUW+zZ87G05gXAhSGaBwKJ1n1zCBCByaCpOgdlFfgypM6Gt1jm
	 qBgiXxFUbDeuvB5Hs1yE4wDWxBYAJOfAKMPdE5GQ1S5WCuwpnOeglgi4PuptTr+tg+KLi
	 4CVmUrp5XsUpuWPBwPr3/U3o41t3AuNh1s5tJHmfFqv27i32Nc5ZmbkXp0gw8og6eaPvy
	 jcoGHxTA/ZRrzxHnpZu32QgAiy7mLLCMu7hXTcUmfmaBo+G/q3sfNyzO7nuopICDC/Q44
	 IlCmYZeFnBGqLfa5nNai2OorjYdevoHX4GG0x62TBTgyq1sOyu0TeaH3t57QlE0SuWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xcI2mpGYoRqOd0r6pWMQuzqmj8a958xwDSqFZrMMFtM=;
	b=k9jT3bLzkw8Y1Eroa+kx35Ct1XUqJi2z/+0dniwDvEm3qiqFLJnTCo6ZV2hcoGFSeerB
	 6leltJPOnKWXjW7AYrP7gVKVsnvBAtMYsgSTpmT2FWWJoRAvahctI5Qzv3RZ51gT/f96E
	 X/LIyWYsd4ZhYqSa4nofsf7haVinrfuNJPyAGel4eVGtvyNnBJ9aMvxJURxzdxLI+y8lx
	 vehVaX+OE2STZV/gYC4OPFQuJgQgotnMjwhm+GaJU29OWQ9tALgMtJhSe7U88nXJMx8hH
	 CYXKDjI9E8E+AxQf1MAK3iKLA3uxYYsBQ3XcrjUdBzo6ybyr6/gOFkdatxZPakdjdJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn9RVbA9;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9332606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9332606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn9RVbA9
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-717080a2d50so1236181eaf.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837351; x=1797442151; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xcI2mpGYoRqOd0r6pWMQuzqmj8a958xwDSqFZrMMFtM=;
        b=Nn9RVbA9zOeaAzDuor5uJLexAhXbKq7+oPgERwaSHOUuZXUJYlmXiN2NwUIFpNUO6Q
         IIgq++rsKxvJC/YDRtk2mC874D/RetB+2zdBCUqhxQ7qrM9qU9NXLu5bPtLFEWeQbXox
         AWFx+pBuDUZEoP41DlK+u1r1nj3H6Qb43t04CZ7VXUtk8MgDDeB6+k6aiurbe3iTbXg7
         a21ruVJ+4Nn65xX1jLd7OfYey7zAI5jsPt/a7xuJusz61V4nRZwNK0hpC/CWFd8UD4lD
         M4wzUGa4nyb59qjsMviGnibL4oolQMSZGk51XvpWQrgxAQ14W+SWlbrLlLKrqPwF8MbX
         zTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837351; x=1797442151;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcI2mpGYoRqOd0r6pWMQuzqmj8a958xwDSqFZrMMFtM=;
        b=PC75RVo0ZXUqJQEAaT4QlQHpei7q5eNYJ8sK8K5CU7Xv8cSeH/8JnWvP/le8rf23jY
         ryADn6ip8XPKzT7rbZZs0o1INXD5ya5O2zVfrLJwjoDzTrNyVrjHI+3MDCwo+8Vf8LEL
         vUUC9gCQo0YZBUbKJpFuGOnd8L9uDoWFy50zB7QSx1KkiIW7awaG+VK0vBWb93HutFh3
         BAnCtdwgx5fubZhhCxWEwD/LG/C6ptYEh4/PpWl2Uti8wPlpMXn8gReiVmF/xxLFR5hT
         NKy8ehaNEko7/JMqixfAL43a4CeQCf+gEgmjpaffx/6l9uMuGcVkljcWw0GiNn2Us320
         DC6Q==
X-Gm-Message-State: APuU4Z/Sczys9sHpzEoLuYsPF9UcZFeT1RLWPRQ2WUp/7UrNhBTx+7R8
	f+D+FNkXl1Dau2UU2dzWCCpXaWalbMsPHZg4X83IdwsuhKimsY6/i6jSCfqz+w==
X-Gm-Gg: AZFdTZdBP4CiBGkA2d4AN6D/vi7XP/+YDUVKSlEMoNPJadfckV5rLQ9JDVEB7jPHtWP
	BVATHiycrndGSeJ5snmNrjeG33nuusG4abq9hvCYeSqKV5a+vA5k/YsUcY8i/7p9k3R87vouCRa
	VL9CYz63pxTFJLh+PaRThikPlNF0wAJHDysgKsT9w8ibWkF/rqanJFoO/LjkkLOT6zvWDulTncJ
	qfJXfXIyl13RIZ5yFkSpdWscpD3DWi33AudLONIyhNKnfszJ7IDfDclBAhsQqrVQisMcMnY0/C0
	oFOvuFftmKFZTJkC/l3xDP2Xyh9JcL5tqJftgsssbZ1n/QFPs6qpF8eZAHTK6Sk9Pr+R6NXP5yV
	C7Ki4xYtKsAjvf1MXRqCaHRNwR7bBGramuaHvS/9fZBXXsISSzlfOtIfNMrvhDH2rCxRsIEmpPD
	FKfLc4PjAgfMT/q3yTacSWhTDIulOmeugjGBPE215vD4RkW6a4BvDa5b48EtDnEKsX5DCEW+JXu
	tD+GPBLO2XVdCBCRr7XTueV23cqXxWtB6qObgjW+PmSO8RSbjf5Vl8O+eoQWYNE09EHTFRRsRqX
	SYSFjq9aPFWl05GIEeGczKvSAm06N+CT
X-Received: by 2002:a05:6820:a64b:20b0:70b:af3d:2b6d with SMTP id 006d021491bc7-71c29658b10mr1746933eaf.3.1796837351503;
        Wed, 09 Dec 2026 09:29:11 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98262csm2767552a34.20.2026.12.09.09.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:10 -0800 (PST)
Message-Id: <339a1d1f2c9fc991753c77293dfe308586876bd7.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:28:58 +0000
Subject: [PATCH v12 3/8] branch: let --dry-run preview -d and -D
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

"git branch --dry-run" only works together with --delete-merged and is
rejected with every other option. Someone who wants to see what

    git branch -d topic

would do before running it has no way to ask.

Accept --dry-run with -d and -D as well. It reports the branches that
would be deleted and leaves every ref in place:

    $ git branch -d --dry-run topic
    Would delete branch topic (was 1a2b3c4).

A branch that cannot be deleted, for example because it is checked out
or not fully merged, gives the same error as without --dry-run.

The other operations, such as creating, renaming or copying a branch,
have no preview. --dry-run with one of them stops with a message that
names the operation:

    $ git branch --dry-run -m foo bar
    fatal: --dry-run is not supported for branch renaming

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-branch.adoc | 13 +++++----
 builtin/branch.c              | 17 ++++++++---
 t/t3200-branch.sh             | 54 +++++++++++++++++++++++++++++++++--
 3 files changed, 72 insertions(+), 12 deletions(-)

diff --git a/Documentation/git-branch.adoc b/Documentation/git-branch.adoc
index a803c24858..8efc4faed9 100644
--- a/Documentation/git-branch.adoc
+++ b/Documentation/git-branch.adoc
@@ -23,7 +23,7 @@ git branch (--set-upstream-to=<upstream>|-u <upstream>) [<branch-name>]
 git branch --unset-upstream [<branch-name>]
 git branch (-m|-M) [<old-branch>] <new-branch>
 git branch (-c|-C) [<old-branch>] <new-branch>
-git branch (-d|-D) [-r] <branch-name>...
+git branch (-d|-D) [-r] [--dry-run] <branch-name>...
 git branch --edit-description [<branch-name>]
 git branch [--dry-run] (--delete-merged <pattern>)... [<branch-pattern>...]
 
@@ -236,10 +236,13 @@ silently skipped. Delete it with `git branch -D` if you want to
 remove it anyway.
 
 `--dry-run`::
-	With `--delete-merged`, print which branches would be
-	deleted and exit without touching any ref.  Useful for
-	sanity-checking a wide pattern like `'origin/*'` before
-	committing to the deletion.
+	With `-d`, `-D` or `--delete-merged`, print which branches
+	would be deleted and exit without touching any ref.  A branch
+	that cannot be deleted is reported as an error, the same as
+	without `--dry-run`.  Useful for sanity-checking a wide pattern
+	like `'origin/*'` before committing to the deletion.  Other
+	operations, such as creating or renaming a branch, do not
+	support it.
 
 `-v`::
 `-vv`::
diff --git a/builtin/branch.c b/builtin/branch.c
index b7c3554b63..82452836d6 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -1060,7 +1060,7 @@ int cmd_branch(int argc,
 			N_("delete merged branches whose upstream matches <pattern> (repeatable)"),
 			PARSE_OPT_NONEG, parse_opt_strvec),
 		OPT_BOOL(0, "dry-run", &dry_run,
-			N_("with --delete-merged, only print which branches would be deleted")),
+			N_("only print which branches would be deleted")),
 		OPT__FORCE(&force, N_("force creation, move/rename, deletion"), PARSE_OPT_NOCOMPLETE),
 		OPT_MERGED(&filter, N_("print only branches that are merged")),
 		OPT_NO_MERGED(&filter, N_("print only branches that are not merged")),
@@ -1123,8 +1123,15 @@ int cmd_branch(int argc,
 	if (noncreate_actions > 1)
 		usage_with_options(builtin_branch_usage, options);
 
-	if (dry_run && !delete_merged.nr)
-		die(_("--dry-run requires --delete-merged"));
+	if (dry_run && !delete && !delete_merged.nr) {
+		if (rename)
+			die(_("--dry-run is not supported for branch renaming"));
+		if (copy)
+			die(_("--dry-run is not supported for branch copying"));
+		if (!noncreate_actions)
+			die(_("--dry-run is not supported for branch creation"));
+		die(_("--dry-run is not supported for this operation"));
+	}
 
 	if (recurse_submodules_explicit) {
 		if (!submodule_propagate_branches)
@@ -1162,7 +1169,9 @@ int cmd_branch(int argc,
 			die(_("branch name required"));
 		ret = delete_branches(argc, argv, filter.kind,
 				      (delete > 1 ? DELETE_BRANCH_FORCE : 0) |
-				      (quiet ? DELETE_BRANCH_QUIET : 0), NULL);
+				      (quiet ? DELETE_BRANCH_QUIET : 0) |
+				      (dry_run ? DELETE_BRANCH_DRY_RUN : 0),
+				      NULL);
 		goto out;
 	} else if (delete_merged.nr) {
 		ret = delete_merged_branches(&delete_merged, argv,
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index 44336eef81..55dda3b265 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2211,9 +2211,57 @@ test_expect_success "branch -d still deletes a deleteMerged=false branch" '
 	)
 '
 
-test_expect_success '--dry-run without --delete-merged is rejected' '
-	test_must_fail git -C forked branch --dry-run 2>err &&
-	test_grep "requires --delete-merged" err
+test_expect_success '--dry-run with -d and -D deletes nothing' '
+	setup_repo_for_delete_merged &&
+	create_merged_branch merged &&
+	(
+		cd repo &&
+		git checkout -b unmerged --track origin/next &&
+		git commit --allow-empty -m "unmerged work" &&
+		merged=$(git rev-parse --short merged) &&
+		unmerged=$(git rev-parse --short unmerged) &&
+		next=$(git rev-parse --short origin/next) &&
+
+		test_must_fail git branch -d --dry-run unmerged 2>err &&
+		test_grep "cannot delete branch .unmerged. used by worktree" err &&
+		git checkout --detach &&
+
+		test_must_fail git branch -d --dry-run unmerged 2>err &&
+		test_grep "not fully merged" err &&
+
+		git branch -D --dry-run unmerged >actual &&
+		echo "Would delete branch unmerged (was $unmerged)." >expect &&
+		test_cmp expect actual &&
+
+		git branch -d --dry-run merged >actual &&
+		echo "Would delete branch merged (was $merged)." >expect &&
+		test_cmp expect actual &&
+
+		git branch -d -r --dry-run origin/next >actual &&
+		echo "Would delete remote-tracking branch origin/next (was $next)." >expect &&
+		test_cmp expect actual &&
+		git rev-parse --verify refs/remotes/origin/next &&
+
+		check_branches <<-\EOF
+		main
+		merged
+		unmerged
+		EOF
+	)
+'
+
+test_expect_success '--dry-run is not supported when not deleting branches' '
+	(
+		cd forked &&
+		test_must_fail git branch --dry-run new-branch 2>err &&
+		test_grep "not supported for branch creation" err &&
+		test_must_fail git branch --dry-run -m new-name 2>err &&
+		test_grep "not supported for branch renaming" err &&
+		test_must_fail git branch --dry-run -c new-copy 2>err &&
+		test_grep "not supported for branch copying" err &&
+		test_must_fail git branch --dry-run 2>err &&
+		test_grep "not supported for this operation" err
+	)
 '
 
 test_done
-- 
gitgitgadget

