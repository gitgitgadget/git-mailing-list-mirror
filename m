Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521681;
	b=W903/smxkF80rqN0mLl6n+R2HyzC7Pi9tLnkrMIl1NPSfWdnJbIF7QSaHHjBkrbyJTV1
	 MO122nHCFiEInHUrRi1sTFBSzbGqqRZstSFbsLQ70+qNM3CtyOTF89zI2TDvdQFMJZx+B
	 aopaIrbvIaeGpzOeSnMrJJB8VZb/mFkoBvMFyCQv41Zi7px2LnqXrRvVhFdBaOGQoX0RQ
	 VgD9A6ttjcaXV0PccRrXyAL1ex2q704jNnMmdVdfp3RabCnLjT2ayS5BlxKYWmOngcT7v
	 fqAg1SBSp7Z+FTJI1hS8ikfY7gFHa8i9bJ6S3TUuhrNOwFeVnKlSZyDyFZe+BUrbaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=UOIBkQJzwSe31fNVngd0KA0E/FuTLdgQf2k+xu/mx9E=;
	b=no3TOwIikot0x63X8EBMmA/XTNb5KI8vNPAzUuNxylqA4rI6Q/Yy5QwsC5EXpnB6HWHX
	 uFCQwY9SGwQo65UbjzXIfHvd0S4/Ja2FekF4rB9qwRyHG+jbRCPbjkN75uDDVfQMuDfbS
	 kVHdlU11KdTEE5bLyGNcgH4INEFeUvIBcWHf+DywRIsFS0kOjzBRYRrHq5mjr+pmb3f0R
	 AQKNMySuq/K3QxKEpb36JvtwFicx2MSafX7BGET9jvQjnMiadEBVhP7Le6fzPxuQy6E3R
	 ttFxSanYmvbmm9Q5uNeQmqOm+ZVwUWV3m43DVXxKndaX3/4CEWGV+Fc+PGj058IlWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMrRR6tw;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F4A606A337
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F4A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMrRR6tw
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad099391dso481803eaf.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521678; x=1798126478; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOIBkQJzwSe31fNVngd0KA0E/FuTLdgQf2k+xu/mx9E=;
        b=iMrRR6twoKYjl8EvMZ7E9k2UGTaY5z3+/ugHmB19hvajB55Fs2VfiIM4ZoSjTYbCEv
         rKx3NDj8G60pZrqFfeFLcifuViAhQr3xmoRsS13oeoF+rvhpsQYTQ3ZxFjb3n7+Pu9wU
         NImTmwXh+90h3iE80LHw6Dg3tPsrEPIKVG7eDJX5YkOS6h6l6hquhr2t57GmwWFZapjd
         X/jIYFlsWhEK1VJjimsqHsTOFVZ9nksDZvjB0DiEhok8DF4ZyUOwwUvhc0wezXbxuMaT
         LnMUOIAdppK0Rj0Qapfqze0czPm9n0r45T2nwqfpV7zVTHL9v3W67CiOpIB4lDkpvPIC
         /kZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521678; x=1798126478;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOIBkQJzwSe31fNVngd0KA0E/FuTLdgQf2k+xu/mx9E=;
        b=Em2V8JwQcMGUyLdnFm8km+00o1BN6PmP11bys9O6e8n/CJWque2A6ImoS3GVb5P1s6
         dmayPMqTogGiZEnH/ATEQa5y5p0uiDhnHlMJh299ViDHkJCoGNs3w/XY+9BOdevR5m0K
         EM4xjC8+0ezZQwzCSNZ00tmQJ0HiXra3dfY95lsciID7reMQmJTlwGhFhDOElF+x4ZtT
         nQMu0CUBgtM5TCyWcxjo7p2JMJDq+0XPIedrshw8EEiz2juhVJdmhBfEDiWdZ5tVt+jF
         ozL3Hc6l/rNRv3OVpf4mhyog/nibI6kofKTTIlKh6B+Gvf/z+QrvMEF0b3zlPdpRRkq/
         ZOrQ==
X-Gm-Message-State: AB4q+uEYCVA/d0K0Gl6iM5VaNcIgcB5ifzeHDkdH0yBwXQ1zSx+AVfof
	AP9aaboqYu3D2A30DLXhBARnAUv8rrJshQRarvDz5QYJBANSegzfEZPz
X-Gm-Gg: AZFdTZcX3pJAVax7GzapkA4K3kr9gqTCcG+7WZwaTfq6HmkOP1MpSFKs7gMcQPS9Jyo
	5v16bcvr9xD99zMmNsXzu8lnkGA28WP+iqmm1eP3DRELBcI1J8CvRgg0+FHW7V+Fegp+j+2fdJZ
	YGxLjwaAyRIiX6ELyXWQpTrNXeQ5e3EBq/R7RUu/zcYnLbHm7CTPU0zgYCi2/AwAja3P8c/FizM
	xiuDUBC5qz2hBivKvcXbWPHX6knRCDDB0q/vlsS7CyUx69t3PQm1rOgHurFg2L03T00lHrxOZ6Y
	ICxcYFUAPLdx2sjuoCtmNVkOqpPGyGX6+/KVXxroLVDVOPY9p42sK04b4GCqdt2T+g2xw1KUxhH
	DfZTLAb1JGd8hA5izrYQ9DoHR9avVt/2t0heBaP46As8+odV64LMw45WSe++H6HzaFmwNJfAaB6
	wgu5kAtQjZUn/PuzWVUtfCTxR5PaTOVCtShOIqdm2WDInOYiJorjZOcQy7MKNBC+yrPz2Ikbr4e
	P5Dxm4EsqLvMQBJfGxZRs2MFM9TyrWmseXjVhLGxJRAkw==
X-Received: by 2002:a05:6820:1993:b0:71c:b9ea:632a with SMTP id 006d021491bc7-725d5fbb104mr1225723eaf.71.1797521678352;
        Thu, 17 Dec 2026 07:34:38 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm8043788eaf.12.2026.12.17.07.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:37 -0800 (PST)
Message-Id: <39b747bd8163e43e56f3a45352d976ea195e8c6a.1797521669.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:29 +0000
Subject: [PATCH v4 5/5] worktree repair: avoid breaking unrelated .git file
 and gitdir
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

Currently, `repair_gitfile()` does not verify whether the worktree ID
recorded in the .git file matches the worktree being repaired, which
can result in an unrelated .git file being corrupted. For instance,
if two worktree directories are swapped without using 'git worktree
move', running 'git worktree repair' in the main worktree accidentally
swaps the links between their .git files and gitdirs.

`repair_worktree_at_path()` proceeds even if it fails to infer the
gitdir path. This can result in the corruption of an unrelated
gitdir. For instance, if we copied a linked worktree to a new location
X, running 'git worktree repair X' in a working tree which does not
belong to the original repository can accidentally overwrite the
gitdir in the original repository (the scope of impact should be
limited to the repository where the command was executed).

Resolve these issues by validating the worktree ID and stopping the
repair when the ID does not match or the gitdir path cannot be
inferred.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 t/t2406-worktree-repair.sh | 57 ++++++++++++++++++++---
 worktree.c                 | 95 +++++++++++++++++++++++++-------------
 2 files changed, 114 insertions(+), 38 deletions(-)

diff --git a/t/t2406-worktree-repair.sh b/t/t2406-worktree-repair.sh
index d4e53d492b..fa26565d0a 100755
--- a/t/t2406-worktree-repair.sh
+++ b/t/t2406-worktree-repair.sh
@@ -56,15 +56,12 @@ test_expect_success 'repair missing .git file' '
 '
 
 test_expect_success 'repair bogus .git file' '
-	test_corrupt_gitfile "echo \"gitdir: /nowhere\" >corrupt/.git" \
+	test_corrupt_gitfile "echo \"contents not started with gitdir:\" >corrupt/.git" \
 		".git file broken"
 '
 
-test_expect_success 'repair incorrect .git file' '
-	test_when_finished "rm -rf other && git worktree prune" &&
-	test_create_repo other &&
-	other=$(git -C other rev-parse --absolute-git-dir) &&
-	test_corrupt_gitfile "echo \"gitdir: $other\" >corrupt/.git" \
+test_expect_success 'repair unlinked .git file' '
+	test_corrupt_gitfile "echo \"gitdir: /nowhere/worktrees/corrupt\" >corrupt/.git" \
 		".git file incorrect"
 '
 
@@ -89,6 +86,42 @@ test_expect_success 'repair .git file from bare.git' '
 	test_cmp expect actual
 '
 
+test_expect_success 'skip unrelated .git file' '
+	test_when_finished "rm -rf corrupt other && git worktree prune" &&
+	git worktree add --detach corrupt &&
+	rm -rf corrupt &&
+	git worktree add --detach other &&
+	mv other corrupt &&
+	cat corrupt/.git >expect &&
+	test_must_fail git worktree repair 2>err &&
+	test_cmp expect corrupt/.git &&
+	test_grep "unrelated .git file" err
+'
+
+test_expect_success 'repair moved worktree whose .git file has extra separators' '
+	test_when_finished "rm -rf side sidemoved && git worktree prune" &&
+	git worktree add --detach side &&
+	mv side sidemoved &&
+	cat sidemoved/.git >expect &&
+	sed s,/,//,g sidemoved/.git | sed s,$,//, >sidemoved/.newgit &&
+	mv sidemoved/.newgit sidemoved/.git &&
+	git worktree repair sidemoved 2>err &&
+	test_cmp expect sidemoved/.git &&
+	test_grep "gitdir incorrect" err
+'
+
+test_expect_success WINDOWS 'repair moved worktree whose .git file uses backslash' '
+	test_when_finished "rm -rf side sidemoved && git worktree prune" &&
+	git worktree add --detach side &&
+	mv side sidemoved &&
+	cat sidemoved/.git >expect &&
+	sed s,\/,\\\\,g sidemoved/.git >sidemoved/.newgit &&
+	mv sidemoved/.newgit sidemoved/.git &&
+	git worktree repair sidemoved 2>err &&
+	test_cmp expect sidemoved/.git &&
+	test_grep "gitdir incorrect" err
+'
+
 test_expect_success 'invalid worktree path' '
 	test_must_fail git worktree repair /notvalid >out 2>err &&
 	test_must_be_empty out &&
@@ -113,6 +146,18 @@ test_expect_success 'repo not found; .git not referencing repo' '
 	test_grep ".git file does not reference a repository" err
 '
 
+test_expect_success 'repo not found; .git not for worktree' '
+	test_when_finished "rm -rf side other-repo && git worktree prune" &&
+	test_create_repo other-repo &&
+	git worktree add --detach side &&
+	cat .git/worktrees/side/gitdir >expect &&
+	cp -R side other-repo/side &&
+	test_must_fail git -C other-repo worktree repair side >out 2>err &&
+	test_cmp expect .git/worktrees/side/gitdir &&
+	test_must_be_empty out &&
+	test_grep ".git file is not for a linked worktree" err
+'
+
 test_expect_success 'repo not found; .git file broken' '
 	test_when_finished "rm -rf orig moved && git worktree prune" &&
 	git worktree add --detach orig &&
diff --git a/worktree.c b/worktree.c
index 66850aeb19..0044f1724a 100644
--- a/worktree.c
+++ b/worktree.c
@@ -637,12 +637,45 @@ int other_head_refs(struct repository *repo,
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
@@ -658,6 +691,7 @@ static void repair_gitfile(struct worktree *wt,
 	struct strbuf repo = STRBUF_INIT;
 	struct strbuf backlink = STRBUF_INIT;
 	struct strbuf contents = STRBUF_INIT;
+	struct strbuf worktree_id = STRBUF_INIT;
 	const char *dotgit_contents = NULL;
 	const char *repair = NULL;
 	char *path = NULL;
@@ -692,8 +726,11 @@ static void repair_gitfile(struct worktree *wt,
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
@@ -712,6 +749,7 @@ done:
 	strbuf_release(&gitdir);
 	strbuf_release(&backlink);
 	strbuf_release(&contents);
+	strbuf_release(&worktree_id);
 }
 
 static void repair_noop(int iserr UNUSED,
@@ -797,11 +835,9 @@ static int is_main_worktree_path(struct repository *repo, const char *path)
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
@@ -809,18 +845,20 @@ static ssize_t infer_backlink(struct repository *repo,
 			      const char *dotgit_contents,
 			      struct strbuf *inferred)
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
 
@@ -882,30 +920,23 @@ void repair_worktree_at_path(struct repository *repo,
 		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
 	}
 
-	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
+	if (!inferred_backlink.len) {
 		fn(1, dotgit.buf,
+		   is_git_directory(backlink.buf) ?
+		   _("unable to locate repository; .git file is not for a linked worktree") :
 		   _("unable to locate repository; .git file does not reference a repository"),
 		   cb_data);
 		goto done;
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
+	if (fspathcmp(backlink.buf, inferred_backlink.buf))
 		strbuf_swap(&backlink, &inferred_backlink);
 
 	strbuf_addf(&gitdir, "%s/gitdir", backlink.buf);
-- 
gitgitgadget
