Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108986;
	b=0+3DzmBPAy4Ir604tiJeXOg6qKwROyL6L72eprrzhEKHdEh5qwdRNT94Zd5cs60jJYan
	 oYJ6G4xr/X1DMRydF2GOL30KRbtiJG+VUpV4TcZyw66NP8Wsfp+yVG9zm6Okc3W7ACiHy
	 /VnPv+laHQhCYCC5kS0gC2LmJRftvDRQ+ZOpVwiyKCKA4bX7D7DG4MvnBkFzFx9rBtrJ9
	 XoiVU7nz3lLCk0/0WtNVcrp2vJwzCIoy7Ei9BdE2mHgrHDMue752ctD8rgYRv/DBAtdqD
	 VaDb6yqrN/DuzFBygNUc8pDSC8zf1MBK6hnxMpYPIn7J/VqWTPgCiICcP11UymuN+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=+W4LZYO30CYMD0da7euLBHCdxalNqm0ujDflYj4vvgY=;
	b=gP0Af2OTn48g8AzLdfiydZuYjd0rSczYgCde2Llj51GUJiMBtd96k49flz0eo+DkqzwB
	 NFLXUlsoYMZmoEotNQiGUoGRxiS6GnmN9mO2nXgCIrQsWNPm1FNwXPKq7NMuBz2ZBMo4u
	 NVPJrigVUpBFg2rfeQet2KE5M7qe4qNR9y3DzAUXUl2VwaXvVkU17ehjdvkvsyrmMlWkr
	 8EWgGTdOMZfXuRU7Bw+eluZ8DfSBpJlOxpMh+gSLqL+HES67FDD/Rrrt0p368stI2PqW1
	 Q5HvJCBi5eOK61xjFNX7gcjk+Dp0+jUTC7grGK+3N9uOXavJRoiGm3W5Oc3G0W87K6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxF7fl9w;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EA7606A68A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EA7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxF7fl9w
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1329682b3a.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108985; x=1798713785; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+W4LZYO30CYMD0da7euLBHCdxalNqm0ujDflYj4vvgY=;
        b=KxF7fl9w3+/VDWJvgJLnxZPC7vIlJ3ngy84IfIBHxQDVTFTZJSjyinE1u9UXkvSkjH
         bwntEuRM9Q7z4BA3w3H0UksSJLiLnx5Ye0ZDCpFGhLvlOChrBspjgNcRlOKDQegoYMzD
         2cleHOiWj/wCBgoDO3IFyrVaJFfAyJ7vUWr21/hC77EuJzmmJfz3not5eyzCB+vL4rAw
         mp1JScxTkdbQ7Wgf6AY56LCxepLJeT0gR9UtH+KSp7T1mRPQa/lat06YtIwvo3tMD7+M
         mK22x5iBYHp4O8cj0HhRpAyF3TwHQHMJeMgMHDFnNDnmm9STtS8ykhUKkcFC6jtgE0EV
         4nCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108985; x=1798713785;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+W4LZYO30CYMD0da7euLBHCdxalNqm0ujDflYj4vvgY=;
        b=Iqy0fYTx7pszZDrY+AycGDLhLFPw0/0DLtqR/3+7EY9MidDo2CAqh+fGqV8L4cy5M2
         E2pScNhMNYzhKS+w96k1bbVyVcdft1ck0UT5vRGkkVy/mHv71dz//twX0RWr91hHpw2t
         s2Td0BHvDgNbSHOKGxJJpAJ+st+Qem6HN3Jk1rt6A9+BZcRxPd57x/Oj3cHijQisdDo7
         51SkF8fN/J6PrrKJDG0/zvDEq7mu9bf05ME5wQYYaWuFU3Ia5ct9dXP2wj7hBx9vrnNy
         OjFxjatIgwdp6wjUo1MIRGgCSSxsPudCXljbkkllHgKMRIdQBfdx7xjChUiGyMbkNvuD
         xKrg==
X-Gm-Message-State: AB4q+uFDXN1IAqrS0hhvPRPh9fn+5eBZxXeRK48YhvLNv02cBAWFrqZJ
	8Fg9nRlPX2WmUdkJs4tqA5iCaCcAIxSBmKJquF1U/Jbob9qlw320gASvUqFKvj1G
X-Gm-Gg: AZFdTZe5toBgbrptI8pC7uvXOGIVr6d4mVtpZgUZPP/7KlcaWas0ls8kgJ8tsX46N4+
	vU+eaOpsaJ0f5qBb1sXFGTh3YjxV4XAqf6KakCfnWpsUG4/DD7Ca/1RUlUt2zRtF+HscTDNbKYq
	tdM2pH/4zFEE2Yi9CIqXOtszf6DiHx+WpMB4ism5h47ZOb5cxzuAMCjCv6fwyEiPXll/h0XAoZB
	c0/5X2yyzTNvZtCuAMlHbciny5fS8bVudGw+Yf5inSE0YasCBIZ86vkiVY/FJoPtoVKvTBK/O9G
	/jDp7p6GGJMoWLHHRXkcSSgqGjbnGLyKXN1hZ3N6PEhaWAMw59RlP844quSEaKfGnVCOWudPuRq
	3nIMnARMRkqPK7WyjdvhXGK89VNHQ534wPA3EwEepXK89JJnzEsIpJWmE4iKLt///mOhv4jTs/O
	/zGz+x9U7aQr2tCtGxV3fbNawRyUiuM0M8GU44mSI/NHnatN4pTG5FhySIzt2GYWzKp02VCvQa5
	R3gXt8gqdZqgsYzE/fAooEEeBVIJbfRzefEVXB7jkfnLqQvpeRWNY0GPfTNbrgPKo6NVhEzYNVx
	tuMncVjMZUcIrGMS2BiMo4/gJORv66nRNypa4QUJ/OdUg9v9cCA70FbL+mzJ5xbQ3g06AfJGuVl
	o
X-Received: by 2002:a05:6a00:4aca:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8f274da6862mr7084465b3a.10.1798108984987;
        Thu, 24 Dec 2026 02:43:04 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm13045885b3a.55.2026.12.24.02.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:04 -0800 (PST)
Message-Id: <7f7453cd055dc67f4a32faeedaac486c979f54d5.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:50 +0000
Subject: [PATCH v13 04/13] branch: let --dry-run preview -d and -D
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
index ff1d92451f..09a8953e66 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -587,7 +587,7 @@ int cmd_branch(int argc,
 			N_("delete merged branches whose upstream matches <pattern> (repeatable)"),
 			PARSE_OPT_NONEG, parse_opt_strvec),
 		OPT_BOOL(0, "dry-run", &dry_run,
-			N_("with --delete-merged, only print which branches would be deleted")),
+			N_("only print which branches would be deleted")),
 		OPT__FORCE(&force, N_("force creation, move/rename, deletion"), PARSE_OPT_NOCOMPLETE),
 		OPT_MERGED(&filter, N_("print only branches that are merged")),
 		OPT_NO_MERGED(&filter, N_("print only branches that are not merged")),
@@ -650,8 +650,15 @@ int cmd_branch(int argc,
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
@@ -689,7 +696,9 @@ int cmd_branch(int argc,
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

