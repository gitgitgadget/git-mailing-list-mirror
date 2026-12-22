Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980318;
	b=QCAcwwaL1srJnyLdj6OIgboLFpGkzy+o4mTbfhSwC6zST8jZBKSnkVvlEtL9D/06bsAw
	 rLvGs1auSVgFRohDpKkKehdac1JqCPkGvcL5XKTLpl7fNNwh3a2SbCSp6rf92YTbQvCS9
	 gokhg1ICObN5jUbQRFAQb1JmyiOvoRXgzzpdGNUVjwgmyCkl3stMGo2a4ThCrin79THNr
	 jJ1H/pSYb+C87FfhyK6DClkZjtfQtOFWdgUv+axbQjArXyyx6vGcS4zJ+Cnw/a67agxtT
	 DsUnl92f77s/4L+WgxPzlqKrIP/m7Zr6BCnM8qJqAAlDTZYxN/O77Dl20OPMRRP5sxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=qcdeDQqKWhLh3yI0kXSslYzjM4loHTunlX8rxlmXyug=;
	b=NrC4KCJ/apzqOOOXaBpbve0Djsv3NOu+Q6MuQ2mJoOydpRxl3fRtxdrYv9iw8q6hwHkh
	 VXiM+X+GzGsRk5iVgiiRXY72aLabLj2jsWGe4SSdLXW6IwetXGpH5h+NvA+DkG9Als2n5
	 7jH6t++YEEqaU+QaiKZSG3wlGepwgQP6gMYsmFePRUS7+LIRG21s3T0EozRmUH2OXE1+8
	 vBAiTTQe34HO8dEQSVIGmGWu9EwRU247PAMnvrvFRiTiPCH1kdwpIdwOxDel3dP6/ETLu
	 R+wlRbzvgs0weKhNBx9Bh/Vs354lizeLZmkfzsjcaMvTS9w6bS8P1wmLogJ9dEs9MMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JGz2ebN/";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02794606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02794606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGz2ebN/
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954596b8e8cso130465985a.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980317; x=1798585117; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qcdeDQqKWhLh3yI0kXSslYzjM4loHTunlX8rxlmXyug=;
        b=JGz2ebN/MX7SqIpfk7xi3wns9Pwtx3obtdPDFJ5qrQcqDt80GYojEeZ/MjIMVj0mlW
         wq49LEArUloj/YMTvEwpw52A9Q3/VEGtlfMt8tGKaYxedF07nI2WVq2TidtZV4nKShtJ
         BQ4kYGJnlfJAl3BFh/GQj3ycyoXOuRJ1w680GVL1p2JPB/xO+wG2MVUCtT0jwZvFbMkQ
         DglgaNAqp86wb9FuXAYA8aN77/G53/qwHBFMNlTzliH1o6v0KlNVfRGAjAriPAu+KFK1
         ccnL/BKlTDzFgychpLEXKV7wM+qvAuPmHGtIUPiLESEoUX35joJhde2jnM2E/bePKrZ5
         amYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980317; x=1798585117;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcdeDQqKWhLh3yI0kXSslYzjM4loHTunlX8rxlmXyug=;
        b=ZeH495FBEDj4ETVWLVI9SYZ0qZHcs/2cSFbhFL/SdWYUMvfl1qikO/hqO/rq1ukHtm
         XXy6KXXSE1JyN/9eMWPj63LmXRerI6YE3Iv9UqH9t6ziYFJnB94lzXLzY6Hv27zpRm8n
         MZicW3VpRaaa7YeDYCYOi3vpwUqKfEVtFOmH7oJxUo1VJ19s52XJSzvc2AkV3X/O2M4I
         3Ay0O0mg/VxbdW79/MyZq/G6OUs86b+rK/Uj+L71LI4pHGgeFCLMvCBYydUSyfuJ2Lnp
         isrfK8SnGowTO8R+UEhEsR7UFVb1HGrLOnNoJ+RcMi7MkBC9bg3HXp4pJ2LonBklDE4b
         AbPA==
X-Gm-Message-State: AB4q+uEZ/EebFawgBnqgnEsbgYqsth+PRmOkUhh77enqSNVtTc8O7A7U
	/A9eHvNRXEPq6fBRBQz71VqXlo4XACDBz8NSCPxmFA9ixyQqDueNE5Peqi9U4g==
X-Gm-Gg: AZFdTZcDwB1eVOlWe6qWEZsZPaQxHXvnAJz7vAD4dNm1nef4QfEVGnihjF14XkKS2z+
	GXyUCXdtGonjKeaSv9KL8wkAVp9rBKYHPx5FYwE3NJe3J1v2ma869QL1S2nOyG/mTqXv/gVV9NW
	1KUNUH3mQ8yrhX5PSugCb9b9sKWuPwjdPj5ZC6pMeMw0Zz4WDEuTZYudfc41gvRfWUBJCsq+p+f
	q1fSSz5BEpiRUn0g3yYt7/E9f0D0WSUjMsJY5AwTm6g+ZMB2YPYMOy1tfWmiOr8reu5z0zYODVC
	Cgh8Qfz1gUidbPjawPZ8r5XEjd00vQXqbpS/LkhpWIpnJB8HXu0p3QLK6FvD/wsyhYg/3V8y9AK
	Ln9OlfQJv7QUbLbb2h3JYVHLlJobL8jl5sxBbHIHE6O+/owkyMRVtWHE5dJhDVHfZA3ugi/b9bJ
	HgsQm8pru1wnRtuTX7yylIaac7yHLmAQMdgoUWhLYsWZ5JDNagNjc2I31DlVtG31F5fmDovVWda
	DwRnrz4tfU6BJs1BxKp7rLGy43Pb6MKB/G1HVcDwXn8IA5oc+rp52rR6DkKkYMZR7/6uB7c6U/e
	kxvTolEfwCJl3MGVifZ2XcxXJkbr1wtP4lf4pOkcUNIqqiRxp+duqjy1i7sz2zy4HdhOld+nV6k
	=
X-Received: by 2002:a05:620a:1991:b0:94e:c429:1f16 with SMTP id af79cd13be357-9562cca67efmr685127985a.61.1797980316893;
        Tue, 22 Dec 2026 14:58:36 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm839260685a.29.2026.12.22.14.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:35 -0800 (PST)
Message-Id: <d4153b004e5bfdc63990a6d0af7e15bf87641037.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:27 +0000
Subject: [PATCH v2 1/7] status: count push divergence outside the upstream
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After rebasing onto a newer upstream, "git status" counts every commit
the upstream gained since the last push as a difference from the push
branch when status.compareBranches includes "@{push}". That can be many
commits, even when only a few of your own differ.

Keep the full counts, and when they include commits from the upstream,
add how many of them are not in it:

  Your branch and 'origin/topic' have diverged,
  and have 51 and 1 different commits each (1 and 1 not in 'upstream/main').

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.c                 | 81 +++++++++++++++++++++++++++++++++-------
 t/t6040-tracking-info.sh | 32 ++++++++++++++++
 2 files changed, 100 insertions(+), 13 deletions(-)

diff --git a/remote.c b/remote.c
index ba377efae8..858b3ba3a5 100644
--- a/remote.c
+++ b/remote.c
@@ -2342,11 +2342,12 @@ int resolve_remote_symref(struct ref *ref, struct ref *list)
  */
 
 static int stat_branch_pair(const char *branch_name, const char *base,
+			     const char *exclude,
 			     int *num_ours, int *num_theirs,
 			     enum ahead_behind_flags abf)
 {
 	struct object_id oid;
-	struct commit *ours, *theirs;
+	struct commit *ours, *theirs, *excluded = NULL;
 	struct rev_info revs;
 	struct strvec argv = STRVEC_INIT;
 
@@ -2363,6 +2364,14 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 	if (!ours)
 		return -1;
 
+	if (exclude) {
+		if (refs_read_ref(get_main_ref_store(the_repository), exclude, &oid))
+			return -1;
+		excluded = lookup_commit_reference(the_repository, &oid);
+		if (!excluded)
+			return -1;
+	}
+
 	*num_theirs = *num_ours = 0;
 
 	/* are we the same? */
@@ -2379,6 +2388,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 	strvec_pushf(&argv, "%s...%s",
 		     oid_to_hex(&ours->object.oid),
 		     oid_to_hex(&theirs->object.oid));
+	if (excluded)
+		strvec_pushf(&argv, "^%s", oid_to_hex(&excluded->object.oid));
 	strvec_push(&argv, "--");
 
 	repo_init_revisions(the_repository, &revs, NULL);
@@ -2400,6 +2411,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 	/* clear object flags smudged by the above traversal */
 	clear_commit_marks(ours, ALL_REV_FLAGS);
 	clear_commit_marks(theirs, ALL_REV_FLAGS);
+	if (excluded)
+		clear_commit_marks(excluded, ALL_REV_FLAGS);
 
 	strvec_clear(&argv);
 	release_revisions(&revs);
@@ -2439,7 +2452,23 @@ int stat_tracking_info(struct branch *branch, int *num_ours, int *num_theirs,
 	if (!base)
 		return -1;
 
-	return stat_branch_pair(branch->refname, base, num_ours, num_theirs, abf);
+	return stat_branch_pair(branch->refname, base, NULL,
+				num_ours, num_theirs, abf);
+}
+
+/*
+ * Count the commits that differ between branch_name and base but are not
+ * in upstream. Return false when they cannot be counted or upstream
+ * accounts for none of the ours and theirs commits.
+ */
+static bool stat_outside_upstream(const char *branch_name, const char *base,
+				  const char *upstream, int ours, int theirs,
+				  int *ours_unmerged, int *theirs_unmerged)
+{
+	if (stat_branch_pair(branch_name, base, upstream, ours_unmerged,
+			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
+		return false;
+	return *ours_unmerged != ours || *theirs_unmerged != theirs;
 }
 
 static char *resolve_compare_branch(struct branch *branch, const char *name)
@@ -2471,6 +2500,8 @@ static void format_branch_comparison(struct strbuf *sb,
 				     const char *branch_name,
 				     const char *push_remote_name,
 				     const char *push_branch_name,
+				     const char *upstream_name,
+				     int ours_unmerged, int theirs_unmerged,
 				     enum ahead_behind_flags abf,
 				     unsigned flags)
 {
@@ -2516,15 +2547,27 @@ static void format_branch_comparison(struct strbuf *sb,
 					_("  (use \"git pull\" to update your local branch)\n"));
 		}
 	} else {
-		strbuf_addf(sb,
-			Q_("Your branch and '%s' have diverged,\n"
-			       "and have %d and %d different commit each, "
-			       "respectively.\n",
-			   "Your branch and '%s' have diverged,\n"
-			       "and have %d and %d different commits each, "
-			       "respectively.\n",
-			   ours + theirs),
-			branch_name, ours, theirs);
+		if (upstream_name)
+			strbuf_addf(sb,
+				Q_("Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commit each "
+				       "(%d and %d not in '%s').\n",
+				   "Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commits each "
+				       "(%d and %d not in '%s').\n",
+				   ours + theirs),
+				branch_name, ours, theirs,
+				ours_unmerged, theirs_unmerged, upstream_name);
+		else
+			strbuf_addf(sb,
+				Q_("Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commit each, "
+				       "respectively.\n",
+				   "Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commits each, "
+				       "respectively.\n",
+				   ours + theirs),
+				branch_name, ours, theirs);
 		if (use_divergence_advice && advice_enabled(ADVICE_STATUS_HINTS)) {
 			if (push_remote_name && push_branch_name)
 				strbuf_addf(sb,
@@ -2568,7 +2611,9 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 	for (i = 0; i < branches.nr; i++) {
 		char *full_ref;
 		char *short_ref;
+		char *upstream_name = NULL;
 		int ours, theirs, cmp;
+		int ours_unmerged = 0, theirs_unmerged = 0;
 		int is_upstream, is_push;
 		unsigned flags = 0;
 		const char *push_remote_name = NULL;
@@ -2593,9 +2638,17 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		if (is_upstream && (!push_ref || !strcmp(upstream_ref, push_ref)))
 			is_push = 1;
 
-		cmp = stat_branch_pair(branch->refname, full_ref,
+		cmp = stat_branch_pair(branch->refname, full_ref, NULL,
 				       &ours, &theirs, abf);
 
+		if (cmp > 0 && ours && theirs && upstream_ref && !is_upstream &&
+		    stat_outside_upstream(branch->refname, full_ref,
+					  upstream_ref, ours, theirs,
+					  &ours_unmerged, &theirs_unmerged))
+			upstream_name = refs_shorten_unambiguous_ref(
+				get_main_ref_store(the_repository),
+				upstream_ref, 0);
+
 		if (cmp < 0) {
 			if (is_upstream) {
 				strbuf_addf(sb,
@@ -2637,11 +2690,13 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		}
 		format_branch_comparison(sb, !cmp, ours, theirs, short_ref,
 					 push_remote_name, push_branch_name,
-					 abf, flags);
+					 upstream_name, ours_unmerged,
+					 theirs_unmerged, abf, flags);
 		reported = 1;
 
 		free(full_ref);
 		free(short_ref);
+		free(upstream_name);
 	}
 
 	string_list_clear(&branches, 0);
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index e95d420972..f8df16a5de 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -746,4 +746,36 @@ test_expect_success 'status.compareBranches suppresses advice when push tracking
 	test_cmp expect actual
 '
 
+test_expect_success 'status.compareBranches counts push divergence outside upstream' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout -b feature18 origin/main &&
+		advance work18 &&
+		git push
+	) &&
+	git checkout main &&
+	advance main18a &&
+	advance main18b &&
+	git checkout - &&
+	(
+		cd test &&
+		echo amended >work18 &&
+		git commit -a --amend --no-edit &&
+		git pull --rebase &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch feature18
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch and ${SQ}origin/feature18${SQ} have diverged,
+	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
 test_done
-- 
gitgitgadget

