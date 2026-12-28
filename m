Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430762;
	b=0zhf2vi0SMudgP2qGw0cNKwSj01hRmUKL9W6swRlgz8EXQuGhgbqRuiTgfNtSh9VmyjZ
	 xLaIa04jsTEoKl4Fypv/O9CN3jaUWcMYSfIm9xonCzgekNbbj5DSS+AZwTkz+P0fZXPr8
	 TnHtMBYqgsdmyku+MzuapAUW1T2mpF/t9puTuiEUX8d/Rlb8Qss7pUPVkZ+o1uKt/RngC
	 MytOmmsnmddk7c1zcdAs+51sxraLpQwPdtOYf4La87LaDas4BpbLIa7l2cGBOiaM1I8tT
	 X6m5H2dAWwDqzPzhdVl3EO/wEIjeroV6jZndIS/00d2yjydX2Mli5fAPP23btV19Gvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=pb/RdfqzoRXtegNxjlZ22FcdmTUzoil06yYdCMyk8VY=;
	b=OT9YohxOiFlS2p7fUJBuQMqNtD9Q+cnomeIQbYmdbizM2VJZMUNGJeP4hf+2UZM6lTT6
	 heAUl2ojF3xqV8gDOxjdif0bouViVCGt6rk0nXX3BTCiwVx2hncOVGjXkzCkkYSGZjWHa
	 QjhzeiffEF93xUtmk8QN5IXWy+gq/VfYNrN/9fuWJM6ACyOglc/rKmkF9yW/SDoUgUpOa
	 o3f7Rcimj/K1MfnAbI7Z4H3/GrY/1UhCFHvfBpNYK8XQS95L94pu0xVlrwEzghB6jWdsu
	 MPQUDZ2A2ejcRFbRSaI+Iup+Mr69gU+u/FO/S/sMEmtkLx3AxKzfDNd1kJtV5urpVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xp/e1em4";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F378606A691
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F378606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp/e1em4
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso2999345a91.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430762; x=1799035562; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pb/RdfqzoRXtegNxjlZ22FcdmTUzoil06yYdCMyk8VY=;
        b=Xp/e1em4cLc/ZthanMNnat8goIxqOB+Z9JK0noGU9KfBPjcd/TZYMC1UJdybILfWRy
         lRO7JJ3GUz9tIbZ4F9iir9EJCfbfLBmy/y++/cN7oizRHxzopq6iBpRIrL7wa4UkH+Ml
         oay9GVVVMKn3PFaojDlU70Vj9ALjkF6GRJLjJZUHKA1Xh5uvs3M9q2FFBRAH0SDfjY42
         K4s0fiBZxNboeXrHjnpDX+y+86+NRkWzkygUm0fWxIDgBGf874VEeJ9CtD6O1sT72Gp6
         9AlKyfh6KkkgxOF27qAKZX2cehhZofWMxgDP6iqm01Ca8XwzkOfl64OanvmvhUReQkPW
         tsLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430762; x=1799035562;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pb/RdfqzoRXtegNxjlZ22FcdmTUzoil06yYdCMyk8VY=;
        b=PBJZOIP9YLRoUas0V68FBJwWsDZ4I76bSyE321WOuaR+qDSTud7OKWSCWJFABDpgUZ
         UOlSdmOCZdhhJk/FQFVggrt00l7kUN5qTIsPQsxXO2Oa4plivMRFM4MZpNuKID1J9atx
         UuA3layYhOZiv5N9xbqrKG0739rz3x2OcCV/4I4RHiViRh9fzPSGVFLUiLWGzQvDDadV
         5jir0xDdRwkVTpLpUnIm1Xf32xajoUp1cByjiwQ8A+XgMQ2XcCGoI2G3M4NETa4ja6GT
         J5kCPbbVE+XYBBE68+9QrAZiSszkN+0/ZuUAG7jjlE9vTzKuLpzJJDDOqJn3mv2OnJ/V
         IRJw==
X-Gm-Message-State: AB4q+uFHE/0LqXexF9KJsKE2pgcph5WUzz+QlkhnL1oaP8N0/mhC95Xo
	MH0bOyLW3LSjAxqNjOm2KM+iNaIUFM9Oalpgn9pK++Z2xwdpACnu8RgANVAknBlA
X-Gm-Gg: AZFdTZf3KLLcEtGA1PFkJ3y0qBaWqH041WfTrgEld5Tq3sAdadeaGRXH7Hd70o93eb6
	aE79+GZt6N4z5Q1BP1LOxDxW3ZKwt4gQFK+55+l7L8IpUvxhXteu2AU+rJOorDyGxXiEZ4zWQLF
	Wn+EkTlB4oxfSyHHXwScrTYFxU3uBlpFqe9n3rJhdlZy9s2vfh1zDaLQpLn7bSz+BBh6dDd4nPj
	dd5z4bYuyMuHBHvpLPAZKvGfgIGD7AixwHjWp/31uLCsD5auGHbBo7U70jO4zYHwMZMk3UYent4
	CrQF8lyJyH88NQANNJTflzvJAw1DhWIalz+y3/L+PZqbDihfhFuRl+bnFl7PDAZWUe27E9fORO8
	GTy5eUx6f/nbeln8HsEM1DvqcEJn1/8iXpm7wHArrPP1GhQ+2TOkPo/w2FOHn08aVjpkAmrfglF
	cc45DG/GuHlokTk2A6yDhaV4hW9XB1C8K4zM6mGbYbWEncO9CccpuOXi5bhfHUeECHM6sHUUYYI
	rc6j1xS1VuaJ5x22eWf9abHAC7IYn4qafeG5yWGmNFPTKKBbK/TDqtp904LqVFB0fXfiF+MH9MX
	UUys+8jWxE8lGP80iPqYnp5edInu4IfImATWpvsDRmNI6tMSbN3K
X-Received: by 2002:a17:90b:56cc:b0:3bc:1b14:2abc with SMTP id 98e67ed59e1d1-3bc1b142d0bmr8924726a91.25.1798430761482;
        Sun, 27 Dec 2026 20:06:01 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm27912445a91.11.2026.12.27.20.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:06:00 -0800 (PST)
Message-Id: <858d4d789b67651502c9785c8162fb1556f48c84.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:52 +0000
Subject: [PATCH v5 6/7] worktree repair: avoid corrupting unrelated .git file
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
Cc: Eric Sunshine <sunshine@sunshineco.com>,
    Caleb White <cdwhite3@pm.me>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

`repair_gitfile()` does not verify whether the worktree ID recorded in
the .git file matches the worktree being repaired, which can result in
an unrelated .git file being corrupted. For instance, if a worktree
directory named 'X' is removed without using 'git worktree remove X',
then an independent repository is created at the same path using 'git
init --separate-git-dir=gitdir X', running 'git worktree repair'
(without specifying a worktree path) can incorrectly update the .git
file of that repository.

Resolve this by validating the worktree ID and skipping the repair
when the ID does not match.

On the other hand, when the user explicitly specifies a worktree path,
such as with 'git worktree repair X', we can assume that the intent is
to repair that worktree. In this case, `repair_worktree_at_path()` can
infer the link from the worktree path if the ID does not match or the
.git file does not exist.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 Documentation/git-worktree.adoc |  12 +++
 t/t2406-worktree-repair.sh      | 102 ++++++++++++++++---
 worktree.c                      | 175 ++++++++++++++++++++++++--------
 3 files changed, 233 insertions(+), 56 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 2c9b37de9f..fbe791774e 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -173,6 +173,18 @@ If both the main worktree and linked worktrees have been moved or copied manuall
 then running `repair` in the main worktree and specifying the new _<path>_
 of each linked worktree will reestablish all connections in both
 directions.
++
+The behavior of `repair` differs depending on whether worktree paths are
+specified.
++
+When no paths are specified, `repair` repairs administrative files for worktrees
+known to the repository. If an existing, valid `.git` file identifies a
+different worktree, it is left untouched to avoid accidentally modifying an
+unrelated worktree at the same path.
++
+When paths are specified, `repair` attempts to repair the links for those paths.
+In this case, it can use the specified path to identify the worktree to repair,
+even if an existing `.git` file does not identify the expected worktree.
 
 `unlock`::
 
diff --git a/t/t2406-worktree-repair.sh b/t/t2406-worktree-repair.sh
index 9f70e4cd8c..7f65bca636 100755
--- a/t/t2406-worktree-repair.sh
+++ b/t/t2406-worktree-repair.sh
@@ -34,7 +34,7 @@ test_expect_success "don't clobber .git repo" '
 	test_create_repo repo &&
 	test_must_fail git worktree repair >out 2>err &&
 	test_must_be_empty out &&
-	test_grep ".git is not a file" err
+	test_grep "\.git is not a file" err
 '
 
 test_corrupt_gitfile () {
@@ -45,19 +45,46 @@ test_corrupt_gitfile () {
 	git worktree add --detach corrupt &&
 	git -C corrupt rev-parse --absolute-git-dir >expect &&
 	eval "$butcher" &&
-	git -C "$repairdir" worktree repair 2>err &&
+	git -C "$repairdir" worktree repair "$(pwd -P)/corrupt" 2>err &&
 	test_grep "$problem" err &&
 	git -C corrupt rev-parse --absolute-git-dir >actual &&
 	test_cmp expect actual
 }
 
 test_expect_success 'repair missing .git file' '
-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken"
+	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken"
+'
+
+test_expect_success 'repair missing .git file without specifying path' '
+	test_when_finished "rm -rf corrupt && git worktree prune" &&
+	git worktree add --detach corrupt &&
+	git -C corrupt rev-parse --absolute-git-dir >expect &&
+	rm -f corrupt/.git &&
+	git worktree repair 2>err &&
+	test_grep "\.git file broken" err &&
+	git -C corrupt rev-parse --absolute-git-dir >actual &&
+	test_cmp expect actual
 '
 
 test_expect_success 'repair bogus .git file' '
+	test_corrupt_gitfile "echo \"bogus\" >corrupt/.git" \
+		"\.git file broken"
+'
+
+test_expect_success 'repair bogus .git file without specifying path' '
+	test_when_finished "rm -rf corrupt && git worktree prune" &&
+	git worktree add --detach corrupt &&
+	git -C corrupt rev-parse --absolute-git-dir >expect &&
+	echo "bogus" >corrupt/.git &&
+	git worktree repair 2>err &&
+	test_grep "\.git file broken" err &&
+	git -C corrupt rev-parse --absolute-git-dir >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'repair out of reference .git file' '
 	test_corrupt_gitfile "echo \"gitdir: /nowhere\" >corrupt/.git" \
-		".git file broken"
+		"\.git file incorrect"
 '
 
 test_expect_success 'repair incorrect .git file' '
@@ -65,17 +92,17 @@ test_expect_success 'repair incorrect .git file' '
 	test_create_repo other &&
 	other=$(git -C other rev-parse --absolute-git-dir) &&
 	test_corrupt_gitfile "echo \"gitdir: $other\" >corrupt/.git" \
-		".git file incorrect"
+		"\.git file incorrect"
 '
 
 test_expect_success 'repair .git file from main/.git' '
-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken" .git
+	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken" .git
 '
 
 test_expect_success 'repair .git file from linked worktree' '
 	test_when_finished "rm -rf other && git worktree prune" &&
 	git worktree add --detach other &&
-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken" other
+	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken" other
 '
 
 test_expect_success 'repair .git file from bare.git' '
@@ -107,6 +134,56 @@ test_expect_success 'repair does not leave duplicate gitdir entry' '
 	test_path_is_dir .git/worktrees/wt2
 '
 
+test_expect_success 'skip updating unrelated .git file if user intent is not clear' '
+	test_when_finished "rm -rf corrupt gitdir && git worktree prune" &&
+	git worktree add --detach corrupt &&
+	rm -rf corrupt &&
+	git init --separate-git-dir=gitdir corrupt &&
+	cat corrupt/.git >expect &&
+	test_must_fail git worktree repair 2>err &&
+	test_cmp expect corrupt/.git &&
+	test_grep "unrelated \.git file" err
+'
+
+test_expect_success 'skip updating unrelated .git file and keep subsequent repair possible' '
+	test_when_finished "rm -rf wt1 wt2 && git worktree prune && git branch -D wt1 wt2" &&
+	git worktree add wt1 &&
+	touch wt1/1 &&
+	git -C wt1 add 1 &&
+	git -C wt1 commit -m commit-wt1 &&
+	git worktree add wt2 &&
+	touch wt2/2 &&
+	git -C wt2 add 2 &&
+	git -C wt2 commit -m commit-wt2 &&
+
+	rm -rf wt2 &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/wt1" >expect &&
+	test_cmp expect wt1/.git &&
+	mv wt1 wt2 &&
+	test_must_fail git worktree repair &&
+	test_cmp expect wt2/.git &&
+	git worktree repair wt2 &&
+	test_cmp expect wt2/.git &&
+	echo "$(pwd -P)/wt2/.git" >expect &&
+	test_cmp .git/worktrees/wt1/gitdir expect &&
+
+	rm -rf wt2 &&
+	git worktree prune &&
+	git worktree add wt1 &&
+	git worktree add wt2 &&
+
+	rm -rf wt1 &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/wt2" >expect &&
+	test_cmp expect wt2/.git &&
+	mv wt2 wt1 &&
+	test_must_fail git worktree repair &&
+	test_cmp expect wt1/.git &&
+	git worktree repair wt1 &&
+	test_cmp expect wt1/.git &&
+	echo "$(pwd -P)/wt1/.git" >expect &&
+	test_cmp .git/worktrees/wt2/gitdir expect
+'
+
 test_expect_success 'invalid worktree path' '
 	test_must_fail git worktree repair /notvalid >out 2>err &&
 	test_must_be_empty out &&
@@ -118,7 +195,7 @@ test_expect_success 'repo not found; .git not file' '
 	test_create_repo not-a-worktree &&
 	test_must_fail git worktree repair not-a-worktree >out 2>err &&
 	test_must_be_empty out &&
-	test_grep ".git is not a file" err
+	test_grep "\.git is not a file" err
 '
 
 test_expect_success 'repo not found; .git not referencing repo' '
@@ -127,8 +204,9 @@ test_expect_success 'repo not found; .git not referencing repo' '
 	sed s,\.git/worktrees/side$,not-a-repo, side/.git >side/.newgit &&
 	mv side/.newgit side/.git &&
 	mkdir not-a-repo &&
+	rm -rf .git/worktrees/side &&
 	test_must_fail git worktree repair side 2>err &&
-	test_grep ".git file does not reference a repository" err
+	test_grep "\.git file does not reference a repository" err
 '
 
 test_expect_success 'repo not found; .git file broken' '
@@ -138,7 +216,7 @@ test_expect_success 'repo not found; .git file broken' '
 	mv orig moved &&
 	test_must_fail git worktree repair moved >out 2>err &&
 	test_must_be_empty out &&
-	test_grep ".git file broken" err
+	test_grep "unable to locate repository; \.git file broken" err
 '
 
 test_expect_success 'repair broken gitdir' '
@@ -282,7 +360,7 @@ test_expect_success 'repair absolute to relative from main worktree' '
 	echo "gitdir: ../main/.git/worktrees/side" >expect-gitfile &&
 	git -C main config worktree.useRelativePaths true &&
 	git -C main worktree repair 2>main/err &&
-	test_grep ".git file absolute/relative path mismatch" main/err &&
+	test_grep "\.git file absolute/relative path mismatch" main/err &&
 	test_cmp expect-gitdir main/.git/worktrees/side/gitdir &&
 	test_cmp expect-gitfile side/.git
 '
@@ -297,7 +375,7 @@ test_expect_success 'repair relative to absolute from main worktree' '
 	echo "gitdir: $(pwd)/main/.git/worktrees/side" >expect-gitfile &&
 	git -C main config worktree.useRelativePaths false &&
 	git -C main worktree repair 2>main/err &&
-	test_grep ".git file absolute/relative path mismatch" main/err &&
+	test_grep "\.git file absolute/relative path mismatch" main/err &&
 	test_cmp expect-gitdir main/.git/worktrees/side/gitdir &&
 	test_cmp expect-gitfile side/.git
 '
diff --git a/worktree.c b/worktree.c
index 97433d217d..cf4a25882d 100644
--- a/worktree.c
+++ b/worktree.c
@@ -637,17 +637,52 @@ int other_head_refs(struct repository *repo,
 	return ret;
 }
 
-static const char *get_worktree_id(const char *dotgit_contents)
+static int get_worktree_id(struct strbuf *worktree_id,
+			   const char *dotgit_contents)
 {
-	const char *slash = find_last_dir_sep(dotgit_contents);
-	if (!slash)
-		return "";
-	return slash + 1;
+	const char *id_end;
+	const char *id;
+	const char *prefix_end;
+	const char *prefix = "worktrees";
+	int prefixlen = strlen(prefix);
+
+	id_end = dotgit_contents + strlen(dotgit_contents);
+
+	/* skip trailing separators */
+	while (dotgit_contents < id_end && is_dir_sep(*(id_end - 1)))
+		id_end--;
+	if (id_end == dotgit_contents)
+		return 1;
+
+	id = id_end;
+
+	/* find the last separator */
+	while (dotgit_contents < id && !is_dir_sep(*(id - 1)))
+		id--;
+	if (id == dotgit_contents || id == id_end)
+		return 1;
+
+	prefix_end = id - 1;
+
+	/* skip repeated separators */
+	while (dotgit_contents < prefix_end && is_dir_sep(*(prefix_end - 1)))
+		prefix_end--;
+
+	/* check for "/worktrees" */
+	if (prefix_end - dotgit_contents < prefixlen + 1 ||
+	    strncmp(prefix_end - prefixlen, prefix, prefixlen) ||
+	    !is_dir_sep(*(prefix_end - prefixlen - 1)))
+		return 1;
+
+	strbuf_add(worktree_id, id, id_end - id);
+	return 0;
 }
 
 /*
- * Repair worktree's /path/to/worktree/.git file if missing, corrupt, or not
- * pointing at <repo>/worktrees/<id>.
+ * Repair worktree's /path/to/worktree/.git file if missing or corrupt.
+ * If the .git file is valid but does not identify this worktree, leave
+ * it untouched to avoid accidentally modifying an unrelated worktree
+ * that happens to occupy this path.
  */
 static void repair_gitfile(struct worktree *wt,
 			   worktree_repair_fn fn, void *cb_data,
@@ -658,6 +693,7 @@ static void repair_gitfile(struct worktree *wt,
 	struct strbuf repo = STRBUF_INIT;
 	struct strbuf backlink = STRBUF_INIT;
 	struct strbuf contents = STRBUF_INIT;
+	struct strbuf worktree_id = STRBUF_INIT;
 	const char *dotgit_contents = NULL;
 	const char *repair = NULL;
 	char *path = NULL;
@@ -692,8 +728,11 @@ static void repair_gitfile(struct worktree *wt,
 	if (err == READ_GITFILE_ERR_NOT_A_FILE ||
 		err == READ_GITFILE_ERR_IS_A_DIR)
 		fn(1, wt->path, _(".git is not a file"), cb_data);
-	else if (err || !is_git_directory(backlink.buf))
+	else if (err)
 		repair = _(".git file broken");
+	else if (get_worktree_id(&worktree_id, dotgit_contents) ||
+		 strcmp(worktree_id.buf, wt->id))
+		fn(1, wt->path, _("unrelated .git file"), cb_data);
 	else if (fspathcmp(backlink.buf, repo.buf))
 		repair = _(".git file incorrect");
 	else if (use_relative_paths == is_absolute_path(dotgit_contents))
@@ -712,6 +751,7 @@ done:
 	strbuf_release(&gitdir);
 	strbuf_release(&backlink);
 	strbuf_release(&contents);
+	strbuf_release(&worktree_id);
 }
 
 static void repair_noop(int iserr UNUSED,
@@ -797,30 +837,30 @@ static int is_main_worktree_path(struct repository *repo, const char *path)
 }
 
 /*
- * If both the main worktree and linked worktree have been moved, then the
- * gitfile /path/to/worktree/.git won't point into the repository, thus we
- * won't know which <repo>/worktrees/<id>/gitdir to repair. However, we may
- * be able to infer the gitdir by manually reading /path/to/worktree/.git,
- * extracting the <id>, and checking if <repo>/worktrees/<id> exists.
+ * Try to infer the backlink by extracting the worktree ID from
+ * the .git file and checking whether the corresponding worktree's
+ * Git directory exists in this repository.
  *
  * Returns -1 on failure and strbuf.len on success.
  */
-static ssize_t infer_backlink(struct repository *repo,
-			      const char *dotgit_contents,
-			      struct strbuf *inferred)
+static ssize_t infer_backlink_by_id(struct repository *repo,
+				    const char *dotgit_contents,
+				    struct strbuf *inferred)
 {
-	const char *id;
+	struct strbuf worktree_id = STRBUF_INIT;
 
-	id = get_worktree_id(dotgit_contents);
-	if (!*id)
+	if (get_worktree_id(&worktree_id, dotgit_contents))
 		goto error;
-	repo_common_path_replace(repo, inferred, "worktrees/%s", id);
-	if (!is_directory(inferred->buf))
+	repo_common_path_replace(repo, inferred,
+				 "worktrees/%s", worktree_id.buf);
+	if (!is_git_directory(inferred->buf))
 		goto error;
 
+	strbuf_release(&worktree_id);
 	return inferred->len;
 error:
 	strbuf_reset(inferred); /* clear invalid path */
+	strbuf_release(&worktree_id);
 	return -1;
 }
 
@@ -877,8 +917,48 @@ static void remove_duplicate_gitdirs(struct repository *repo,
 }
 
 /*
- * Repair <repo>/worktrees/<id>/gitdir if missing, corrupt, or not pointing at
- * the worktree's path.
+ * Try to infer the backlink by worktree path
+ *
+ * Returns -1 on failure and strbuf.len on success.
+ */
+static ssize_t infer_backlink_by_path(struct repository *repo,
+				      const char *path,
+				      struct strbuf *inferred)
+{
+	struct worktree **worktrees, *wt;
+	char *gitdir;
+
+	worktrees = get_worktrees(repo);
+	wt = find_worktree_by_path(worktrees, path);
+	if (!wt) {
+		free_worktrees(worktrees);
+		return -1;
+	}
+
+	gitdir = get_worktree_git_dir(wt);
+	strbuf_addstr(inferred, gitdir);
+	free(gitdir);
+	free_worktrees(worktrees);
+	return inferred->len;
+}
+
+static ssize_t infer_backlink(struct repository *repo,
+			      const char *dotgit_contents,
+			      const char *path,
+			      struct strbuf *inferred)
+{
+	ssize_t ret;
+
+	ret = infer_backlink_by_id(repo, dotgit_contents, inferred);
+	if (ret != -1)
+		return ret;
+
+	return infer_backlink_by_path(repo, path, inferred);
+}
+
+/*
+ * Repair worktree's .git file and <repo>/worktrees/<id>/gitdir
+ * if either does not correctly identify the other.
  */
 void repair_worktree_at_path(struct repository *repo,
 			     const char *path,
@@ -893,6 +973,7 @@ void repair_worktree_at_path(struct repository *repo,
 	struct strbuf contents = STRBUF_INIT;
 	const char *dotgit_contents = NULL;
 	const char *repair = NULL;
+	const char *repair_path;
 	int err;
 
 	if (!fn)
@@ -915,6 +996,12 @@ void repair_worktree_at_path(struct repository *repo,
 		   cb_data);
 		goto done;
 	} else if (err) {
+		if (infer_backlink_by_path(repo, path, &backlink) > 0) {
+			strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
+			repair = _(".git file broken");
+			repair_path = dotgit.buf;
+			goto inferred;
+		}
 		fn(1, dotgit.buf,
 		   _("unable to locate repository; .git file broken"),
 		   cb_data);
@@ -922,7 +1009,7 @@ void repair_worktree_at_path(struct repository *repo,
 	}
 
 	dotgit_contents = contents.buf;
-	infer_backlink(repo, dotgit_contents, &inferred_backlink);
+	infer_backlink(repo, dotgit_contents, path, &inferred_backlink);
 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
 
 	if (is_absolute_path(dotgit_contents)) {
@@ -942,41 +1029,41 @@ void repair_worktree_at_path(struct repository *repo,
 	}
 
 	/*
-	 * If we got this far, either the worktree's .git file pointed at a
-	 * valid repository (i.e. is_git_directory() returned true) or
-	 * the .git file did not point at a repository but we were able to
-	 * infer a suitable new value for the .git file by locating a
-	 * .git/worktrees/<id> in *this* repository corresponding to the <id>
-	 * recorded in the worktree's .git file.
-	 *
-	 * Even if the worktree's .git file pointed at a valid repository,
-	 * it doesn't always mean that the backlink is correct. For example,
-	 * the user might have *copied* the main and linked worktrees to a
-	 * new location as a unit rather than *moving* them (the copied
-	 * worktree's .git file actually points at the .git/worktrees/<id>
-	 * in the *original* repository, not in the "copy" repository).
-	 * Therefore, we prioritize inferred_backlink over backlink.
+	 * Even if the worktree's .git file points to a valid repository,
+	 * the backlink may still be wrong. For example, when the main
+	 * and linked worktrees are copied together, the copied worktree's
+	 * .git file still points to the original repository. Therefore,
+	 * prefer inferred_backlink over backlink.
 	 */
-	if (inferred_backlink.len && fspathcmp(backlink.buf, inferred_backlink.buf))
+	if (inferred_backlink.len &&
+	    fspathcmp(backlink.buf, inferred_backlink.buf)) {
+		repair = _(".git file incorrect");
+		repair_path = dotgit.buf;
 		strbuf_swap(&backlink, &inferred_backlink);
+	}
 
+inferred:
 	strbuf_addf(&gitdir, "%s/gitdir", backlink.buf);
-	if (strbuf_read_file(&olddotgit, gitdir.buf, 0) < 0)
+	if (strbuf_read_file(&olddotgit, gitdir.buf, 0) < 0) {
 		repair = _("gitdir unreadable");
-	else if (use_relative_paths == is_absolute_path(olddotgit.buf))
+		repair_path = gitdir.buf;
+	} else if (use_relative_paths == is_absolute_path(olddotgit.buf)) {
 		repair = _("gitdir absolute/relative path mismatch");
-	else {
+		repair_path = gitdir.buf;
+	} else {
 		strbuf_rtrim(&olddotgit);
 		if (!is_absolute_path(olddotgit.buf)) {
 			strbuf_insertf(&olddotgit, 0, "%s/", backlink.buf);
 			strbuf_realpath_forgiving(&olddotgit, olddotgit.buf, 0);
 		}
-		if (fspathcmp(olddotgit.buf, dotgit.buf))
+		if (fspathcmp(olddotgit.buf, dotgit.buf)) {
 			repair = _("gitdir incorrect");
+			repair_path = gitdir.buf;
+		}
 	}
 
 	if (repair) {
-		fn(0, gitdir.buf, repair, cb_data);
+		fn(0, repair_path, repair, cb_data);
 		write_worktree_linking_files(repo, dotgit.buf,
 					     gitdir.buf, use_relative_paths);
 		remove_duplicate_gitdirs(repo, path, backlink.buf,
-- 
gitgitgadget

