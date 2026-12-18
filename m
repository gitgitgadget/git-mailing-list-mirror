Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582482;
	b=LJwq9lf5KCMXfedpgRfWfLcdc5v877olrfGFGbCK8GG7lQ5cMNhMmQjSOvqg+8tRTCU/
	 hP/+XbIFH8yZ4Esv/VkK/f9NVC50e8e0qvJzVH2LCKXkEzF0tSF50b9BCbSN3WO9X/5Cp
	 d3OfSdWTSkUIIAm0Sh9DR7jFOnYscnozdOhTKxF9DIr3y2rb6mVeSv4MZtz3VpDQu+YRI
	 HVvAyxxjIoJG7yo+oMXp8hQ7W1h+CV77hsZRbEGgaaAHJNC54lKAv7LJMy2iShSm4m4+G
	 /TdkOKT0seZsF2f9gzWyiC/hCtX/1331kjN635vlw9JLF1RhmwpyzkPmqFhYbkC1l3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=7+ey97H/dcDhcI6GpuT+xwA0grNHycN7JnwArqovVxw=;
	b=niUOIvMGT75XS7AwOGK1Z1HWnaTxiEpJxYjQy4qv2SzVN75ClvnjZeakOQsWZpHJfUcl
	 wtzoSbioIImvMpRFQcvbXgrYp+spSAeJkfQVshjPLb767FMQY8/QIfucRPoiUqYeRN57m
	 qJNdBkFfU+EoNROm9Vss1LwFHVpJxYht9eTgnB0oAomp2FI6g60tbchDMGBqb+ZtO2wFL
	 3iJqJOHiksy44Y2NYzVkUtxaC0ButQyz4nopegro0IgTKogcwbxvdxqwyDaXB34wcHXBr
	 2MbbE4L6KOVsXGBXkoURwS96k5HbjU4Pyx0V1BMAVFxxy+P7/dPMRD24xeCvp+JRpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwP7hC55;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3117A606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3117A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwP7hC55
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94cae523e11so167277885a.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582481; x=1798187281; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7+ey97H/dcDhcI6GpuT+xwA0grNHycN7JnwArqovVxw=;
        b=zwP7hC55QElrwhO3VO2WVjJJ5SvEWL1RHh1yiqC17IJvIi8jubIOakYtL9JOwQlKjQ
         f7cgLI3iY3gnjjKu0btQGjKUvAaZhPyc0BSVX7sai+nupBacCApMGblsU9sEGw9qFGrK
         pQKNVd6z877GS7rpYLTB1xcjfIVAZvVqy/yQaeTZIEgjDlxvstk4cKeT+4CF6Llx1AYA
         +UJ0SeXPIHSMe7qEBbNP9rmiZ07+uC8Pih2hakUpOB7JcJFctM89BUbdxLdRxH9BVYzj
         zw5kDCY/7KXRB4/hQu/oSVzNL1ggs96yJze5HSy41y2TttLFn8UlzNVKVlDRbo/HHI1g
         ykeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582481; x=1798187281;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+ey97H/dcDhcI6GpuT+xwA0grNHycN7JnwArqovVxw=;
        b=X/e75Znj4xygkygZhYafDjPylGTRcLRoL8MH1BkSlUDq/SLpN2q1PH1iES75Oi/t0T
         D/7fkvAgTNWPRmVKhZdVtQAKcbIDz0CaUOf6uSXsTts3TrVWD22R0FfU68s4AjuTfYuO
         5nt7G2bYKO/dt4UvTyZQdvxp7tFvN0V1r6I/EhkpEtrouTjoJAhQQrhQYEJJsPLdOaCh
         7SXL8oF+pYSNnMoOkGoqCEwpcTexCmqO2ZfuXskjEUu3RVKtTyo6iPu/nP430r+8q6g8
         A/yW/Mbjpa56MFf/uXiu+cFNMZFurHhJpv8lsLr/klUGj1G/4azlYkwh38tBQ+PAn4W+
         sojg==
X-Gm-Message-State: AB4q+uErOjwFYSLMt8/JNZ3u4vLh3q4HBRVmDrv9F7jWPGQs0lyF1R6S
	xaS9JsfZL83t+NNJFAqun8A8ogZGQd3H5CLK68U8c1an+tq1rx2vwR+yDIOgyoIq
X-Gm-Gg: AZFdTZca+zJBISzXWfo8lknHYJhAQ4uT6D9I16F7qRWmNtOW18vQef+lqvXhQxRDkPy
	x+MWTqEy0s1ifP+cT5cKpzLPoEjnffDKieAJLhKwMMki2V17WIqUfh4cUGYMhgx0sDMr2R8/8Sw
	7dz5fpUCkY1bVOSTt2vhxhQBV+XrBJ/HW9WHcfjIYdcNv2r8rTVgPhcR4QMNSsXTIvyORD4oIp4
	T/pvogGU3YX9ditR8i7KSaFJ2oIMRqUGBZk6KnhPgfocgEEUI551iDLwPMU29VUrNAD8OTMb3O2
	CosIapEUcukraon0UrT/raueEgSWsOkgBFm/4EPMQ3pEyGPHgGDGHPCeOtfIR452QBsqcofXnVJ
	Z90/6jDrANth4rJxm+RO151bOBzT9gm/vh3LHJRkf0vvH3uFxwI19U/pbBHZiQFFs3CEd8ic2Ne
	cQovSWHrcIqQVvEyLZsT6a7LML8aSXIL33WlQg0Qoq/jZIXTS6rae/jMI2TE4E4TtoDgK1uYcFs
	cwzB4LUUBzj2I7Gh4MsLmxH5lg9jqWSDdbOj3EpVjyThUZeMv4yeat9jgu7OnQ6rUKAmnSJ4rEs
	SWqemjrgFDkED3RkmXmkNfOdmhEZJtVv9sxCwCioNC69ffunB7tW
X-Received: by 2002:a05:620a:2258:20b0:943:faab:aabe with SMTP id af79cd13be357-94f12c9f254mr645689585a.62.1797582480987;
        Fri, 18 Dec 2026 00:28:00 -0800 (PST)
Received: from [127.0.0.1] ([48.217.61.24])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm604163685a.24.2026.12.18.00.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:28:00 -0800 (PST)
Message-Id: <pull.2515.v2.git.git.1797582480052.gitgitgadget@gmail.com>
In-Reply-To: <pull.2515.git.git.1796377873326.gitgitgadget@gmail.com>
References: <pull.2515.git.git.1796377873326.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 08:28:00 +0000
Subject: [PATCH v2] history: squash a branch whose base has moved on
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git history squash origin/main..HEAD" fails with "the revision range
is empty" once a fetch has brought new commits into origin/main, even
though "git rev-list origin/main..HEAD" still lists the commits on the
branch. The squash only goes through when the range is spelled as
"$(git merge-base origin/main HEAD)..HEAD".

The range is walked with --ancestry-path so that
"git history squash <merge>^.." folds the merge and what was built on
it into one merge commit, without selecting the commits of the branch
that was merged. That keeps only the descendants of <base>, and a
branch that forked from an ancestor of <base> has none.

Keep the descendants of the merge base of <base> and <tip>, which is
where the branch forked. "origin/main..HEAD" then squashes the same
commits as the merge-base spelling. When <base> is an ancestor of
<tip> it is the merge base, so such a range is squashed as before.

Reported-by: D. Ben Knoble <ben.knoble@gmail.com>
Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
    history: squash a branch whose base has moved on
    
    Fix git history squash origin/main..HEAD failing with "the revision
    range is empty" after a fetch has moved origin/main past the commit the
    branch forked from.
    
    Reported in
    https://lore.kernel.org/git/CALnO6CCOyVX_Setv4fy3sUnccQn889dHhUa=NyoOLyXbe768XA@mail.gmail.com/
    
    Changes in v2:
    
     * Added a test for a range whose oldest commit merges a branch that
       forked earlier.
     * Simplified the doc paragraph. It no longer describes <base> as the
       commit below the oldest one, and origin/main..HEAD is one of the
       examples.
     * Reworded the commit message to say why the range is walked with
       --ancestry-path and which commits the fix keeps.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2515%2FHaraldNordgren%2Fhistory-squash-diverged-base-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2515/HaraldNordgren/history-squash-diverged-base-v2
Pull-Request: https://github.com/git/git/pull/2515

Range-diff vs v1:

 1:  6bb52b8171 ! 1:  ba627af8cb history: squash a branch whose base has moved on
     @@ Commit message
          branch. The squash only goes through when the range is spelled as
          "$(git merge-base origin/main HEAD)..HEAD".
      
     -    The range is walked with --ancestry-path, which keeps only the
     -    descendants of <base> so that a side branch that forked before <base>
     -    and was merged later is left out. Commits on a branch that forked from
     -    an ancestor of <base> are not its descendants, so none of them are
     -    kept.
     +    The range is walked with --ancestry-path so that
     +    "git history squash <merge>^.." folds the merge and what was built on
     +    it into one merge commit, without selecting the commits of the branch
     +    that was merged. That keeps only the descendants of <base>, and a
     +    branch that forked from an ancestor of <base> has none.
      
     -    Treat <base> as the commit where <tip> forked from it, so that both
     -    spellings squash the same commits. A <base> that is an ancestor of
     -    <tip> is its own fork point and such a range is squashed as before.
     +    Keep the descendants of the merge base of <base> and <tip>, which is
     +    where the branch forked. "origin/main..HEAD" then squashes the same
     +    commits as the merge-base spelling. When <base> is an ancestor of
     +    <tip> it is the merge base, so such a range is squashed as before.
      
          Reported-by: D. Ben Knoble <ben.knoble@gmail.com>
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## Documentation/git-history.adoc ##
     -@@ Documentation/git-history.adoc: The range is given in the usual `<base>..<tip>` form, where _<base>_ is
     - the commit just below the oldest commit to squash. For example, `git
     - history squash HEAD~3..HEAD` folds the three most recent commits into
     - one, and `git history squash HEAD~5..HEAD~2` squashes an interior range
     +@@ Documentation/git-history.adoc: one of the commits becoming empty.
     + 	collapses into a single commit. Commits above the range are replayed
     + 	on top of the result.
     + +
     +-The range is given in the usual `<base>..<tip>` form, where _<base>_ is
     +-the commit just below the oldest commit to squash. For example, `git
     +-history squash HEAD~3..HEAD` folds the three most recent commits into
     +-one, and `git history squash HEAD~5..HEAD~2` squashes an interior range
      -while leaving the two newest commits in place. Several revisions may be
     -+while leaving the two newest commits in place. _<base>_ may also be a
     -+branch that has gained commits since _<tip>_ forked from it, so `git
     -+history squash origin/main..HEAD` folds the commits made since the fork
     -+even after a fetch has updated `origin/main`. Several revisions may be
     - given, for example `HEAD~3..HEAD ^topic` to additionally exclude what is
     - already on `topic`. Rev-list options may also be given, but any that would
     - change how the range is walked are overridden with a warning.
     +-given, for example `HEAD~3..HEAD ^topic` to additionally exclude what is
     +-already on `topic`. Rev-list options may also be given, but any that would
     +-change how the range is walked are overridden with a warning.
     ++_<revision-range>_ selects the commits to squash and has to exclude at
     ++least one commit, as in `<base>..<tip>`. For example, `git history squash
     ++HEAD~3..HEAD` folds the three most recent commits into one, `git history
     ++squash HEAD~5..HEAD~2` squashes an interior range while leaving the two
     ++newest commits in place, and `git history squash origin/main..HEAD` folds
     ++the commits of the current branch that are not in `origin/main`. Several
     ++revisions may be given, for example `HEAD~3..HEAD ^topic` to additionally
     ++exclude what is already on `topic`. Rev-list options may also be given,
     ++but any that would change how the range is walked are overridden with a
     ++warning.
     + +
     + An editor opens pre-filled with the messages of all the folded commits so you
     + can combine them. With `--no-edit`, the oldest commit's message is preserved
      
       ## builtin/history.c ##
      @@ builtin/history.c: static int build_squash_message(struct repository *repo,
     @@ t/t3455-history-squash.sh: test_expect_success 'squashes when the base is the ro
       test_expect_success 'squashing a mix of fixups' '
       	git reset --hard three &&
       	echo fix >file &&
     +@@ t/t3455-history-squash.sh: test_expect_success 'folds a range whose base is a merge commit' '
     + 	test "$tip_tree" = "$(git rev-parse HEAD^{tree})"
     + '
     + 
     ++test_expect_success 'folds a range whose oldest commit merges an earlier fork' '
     ++	git reset --hard start &&
     ++	main=$(git symbolic-ref --short HEAD) &&
     ++	git checkout -b oldmerge-side &&
     ++	test_commit --no-tag oldmerge-side side x &&
     ++	side=$(git rev-parse HEAD) &&
     ++	git checkout "$main" &&
     ++	test_commit --no-tag oldmerge-main file b &&
     ++	base=$(git rev-parse HEAD) &&
     ++	git merge --no-ff -m "merge oldmerge-side" oldmerge-side &&
     ++	git branch -D oldmerge-side &&
     ++	test_commit --no-tag oldmerge-tail file c &&
     ++	tip_tree=$(git rev-parse HEAD^{tree}) &&
     ++
     ++	git history squash --no-edit "$base.." &&
     ++
     ++	test_cmp_rev "$base" HEAD^1 &&
     ++	test_cmp_rev "$side" HEAD^2 &&
     ++	test "$tip_tree" = "$(git rev-parse HEAD^{tree})"
     ++'
     ++
     + test_expect_success 'folds a range with two interior merges' '
     + 	git reset --hard start &&
     + 	main=$(git symbolic-ref --short HEAD) &&


 Documentation/git-history.adoc | 18 ++++++------
 builtin/history.c              | 50 +++++++++++++++++++++++++++++++---
 t/t3455-history-squash.sh      | 47 ++++++++++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 12 deletions(-)

diff --git a/Documentation/git-history.adoc b/Documentation/git-history.adoc
index 1fcc30150a..9ce4af919f 100644
--- a/Documentation/git-history.adoc
+++ b/Documentation/git-history.adoc
@@ -124,14 +124,16 @@ one of the commits becoming empty.
 	collapses into a single commit. Commits above the range are replayed
 	on top of the result.
 +
-The range is given in the usual `<base>..<tip>` form, where _<base>_ is
-the commit just below the oldest commit to squash. For example, `git
-history squash HEAD~3..HEAD` folds the three most recent commits into
-one, and `git history squash HEAD~5..HEAD~2` squashes an interior range
-while leaving the two newest commits in place. Several revisions may be
-given, for example `HEAD~3..HEAD ^topic` to additionally exclude what is
-already on `topic`. Rev-list options may also be given, but any that would
-change how the range is walked are overridden with a warning.
+_<revision-range>_ selects the commits to squash and has to exclude at
+least one commit, as in `<base>..<tip>`. For example, `git history squash
+HEAD~3..HEAD` folds the three most recent commits into one, `git history
+squash HEAD~5..HEAD~2` squashes an interior range while leaving the two
+newest commits in place, and `git history squash origin/main..HEAD` folds
+the commits of the current branch that are not in `origin/main`. Several
+revisions may be given, for example `HEAD~3..HEAD ^topic` to additionally
+exclude what is already on `topic`. Rev-list options may also be given,
+but any that would change how the range is walked are overridden with a
+warning.
 +
 An editor opens pre-filled with the messages of all the folded commits so you
 can combine them. With `--no-edit`, the oldest commit's message is preserved
diff --git a/builtin/history.c b/builtin/history.c
index 43ba76f5a1..c848526368 100644
--- a/builtin/history.c
+++ b/builtin/history.c
@@ -1318,10 +1318,42 @@ static int build_squash_message(struct repository *repo,
 				const struct strbuf *todo_buf,
 				struct strbuf *out);
 
+/*
+ * The walk keeps only the descendants of its bottom commits, and <base> has
+ * none in the range when the tip forked from one of its ancestors. Also walk
+ * from the merge bases of <base> and each tip so that such a range is not
+ * empty.
+ */
+static int add_merge_base_bottoms(struct repository *repo,
+				  struct rev_info *revs,
+				  struct commit *base)
+{
+	for (size_t i = 0; i < revs->cmdline.nr; i++) {
+		struct rev_cmdline_entry *arg = &revs->cmdline.rev[i];
+		struct commit_list *merge_bases = NULL;
+		struct commit *tip;
+
+		if (arg->flags & UNINTERESTING)
+			continue;
+		tip = lookup_commit_reference_gently(repo, &arg->item->oid, 1);
+		if (!tip)
+			continue;
+		if (repo_get_merge_bases(repo, base, tip, &merge_bases) < 0)
+			return -1;
+		for (struct commit_list *p = merge_bases; p; p = p->next)
+			commit_list_insert(p->item,
+					   &revs->ancestry_path_bottoms);
+		commit_list_free(merge_bases);
+	}
+	return 0;
+}
+
 static int setup_squash_revisions(struct repository *repo,
 				  int argc, const char **argv,
 				  struct rev_info *revs)
 {
+	bool has_base = false;
+
 	repo_init_revisions(repo, revs, NULL);
 	revs->reverse = 1;
 	revs->topo_order = 1;
@@ -1357,11 +1389,21 @@ static int setup_squash_revisions(struct repository *repo,
 	 * something, as in "<base>..<tip>". A revision range with no such
 	 * bottom commit cannot be squashed.
 	 */
-	for (size_t i = 0; i < revs->cmdline.nr; i++)
-		if (revs->cmdline.rev[i].flags & BOTTOM)
-			return 0;
+	for (size_t i = 0; i < revs->cmdline.nr; i++) {
+		struct rev_cmdline_entry *arg = &revs->cmdline.rev[i];
+		struct commit *base;
 
-	return error(_("not a '<base>..<tip>' revision range"));
+		if (!(arg->flags & BOTTOM))
+			continue;
+		has_base = true;
+		base = lookup_commit_reference_gently(repo, &arg->item->oid, 1);
+		if (base && add_merge_base_bottoms(repo, revs, base) < 0)
+			return -1;
+	}
+	if (!has_base)
+		return error(_("not a '<base>..<tip>' revision range"));
+
+	return 0;
 }
 
 /*
diff --git a/t/t3455-history-squash.sh b/t/t3455-history-squash.sh
index 237afdfa26..c52fe92854 100755
--- a/t/t3455-history-squash.sh
+++ b/t/t3455-history-squash.sh
@@ -264,6 +264,32 @@ test_expect_success 'squashes when the base is the root commit' '
 	test "$tip_tree" = "$(git rev-parse HEAD^{tree})"
 '
 
+test_expect_success 'squashes onto the fork point when the base has moved on' '
+	test_when_finished "rm -rf upstream downstream" &&
+	git init upstream &&
+	(
+		cd upstream &&
+		test_commit base
+	) &&
+	git clone --single-branch upstream downstream &&
+	(
+		cd upstream &&
+		test_commit upstream-moved
+	) &&
+	(
+		cd downstream &&
+		test_commit one &&
+		test_commit two &&
+		git fetch &&
+		git history squash --no-edit origin..HEAD &&
+		check_log_subjects HEAD <<-\EOF &&
+		one
+		base
+		EOF
+		test_cmp_rev two^{tree} HEAD^{tree}
+	)
+'
+
 test_expect_success 'squashing a mix of fixups' '
 	git reset --hard three &&
 	echo fix >file &&
@@ -814,6 +840,27 @@ test_expect_success 'folds a range whose base is a merge commit' '
 	test "$tip_tree" = "$(git rev-parse HEAD^{tree})"
 '
 
+test_expect_success 'folds a range whose oldest commit merges an earlier fork' '
+	git reset --hard start &&
+	main=$(git symbolic-ref --short HEAD) &&
+	git checkout -b oldmerge-side &&
+	test_commit --no-tag oldmerge-side side x &&
+	side=$(git rev-parse HEAD) &&
+	git checkout "$main" &&
+	test_commit --no-tag oldmerge-main file b &&
+	base=$(git rev-parse HEAD) &&
+	git merge --no-ff -m "merge oldmerge-side" oldmerge-side &&
+	git branch -D oldmerge-side &&
+	test_commit --no-tag oldmerge-tail file c &&
+	tip_tree=$(git rev-parse HEAD^{tree}) &&
+
+	git history squash --no-edit "$base.." &&
+
+	test_cmp_rev "$base" HEAD^1 &&
+	test_cmp_rev "$side" HEAD^2 &&
+	test "$tip_tree" = "$(git rev-parse HEAD^{tree})"
+'
+
 test_expect_success 'folds a range with two interior merges' '
 	git reset --hard start &&
 	main=$(git symbolic-ref --short HEAD) &&

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
