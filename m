Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479209;
	b=u6UVR/gqDOmrBGsJxtKMmJJOU5tDUbSNcRLiXjsVC/dRqunJT/IZpkPYLqHOsXJCYBRM
	 jPa1pb/S9WIBtpgOO4kyyTydRCqeARnKFZ03YrN4DBkFSYRjzYpGkM434O0f5iZShP+UY
	 Uj39+LoFjASVUo8N8PlEbtUYkZarNzBQTUoBQTrL4wh/R/v2y0j39X31OiPSPggVDyiOF
	 uT3yS48GCyn9V4NMTMHyNI20TCtwb0oZsAHq9xSDPYcUFPqtD1/B/wRkPRsb4yIAcnEQt
	 W1Rw0ipo+mSlpF8YjJ3dhrEd4CjntcxeyL9c2K/5d88AjddLU9wfg6ahC2xhCtgBinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=mSVm1TqYQjItEredJRnuSYBldHkrUI0oUPWRSZzQ1k8=;
	b=3r7qW968FE31PrNJvHY/+DGyq6LTrxUAfTdWQ0tZC7GapMgaqgBKX9sDqFwX61nm4RIR
	 LwitThipZpXpN/5KkSPITvBOEW4pzFUAYBdoA+dVrtIdD9Ci27f6FDrAvCb1NBVgzZl+U
	 makRjclRuovUerz1/X9yJqRG94e+wQAYZhapn7VxsrPdOy2RP9SvMpDWD2QQoBxu2oYo5
	 jVlCcW/hdfd6xDRsEiNpWxICUN3AY8HRA/YiasAtS+tloFK8rB7qta1Vy4f9k9ueIX//x
	 L27wKdHubCHGxGt182RQaririGG8lcLLlULn+8VzcUIORt8ulVWwgMYrCkg23RvIzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWGtQ+Qi;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B86606A68F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B86606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWGtQ+Qi
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c9138f7edso706376985a.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479208; x=1799084008; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mSVm1TqYQjItEredJRnuSYBldHkrUI0oUPWRSZzQ1k8=;
        b=pWGtQ+QibjbOARdaAt3A3Z9Ibtp0KAERyXtpZv8XBQFiC1mAtEnHLvFKVIl1ri64ga
         2JVhv0D6LZg0JIiJXE9ocGKrw7O8Nz1PkaacjJZceTBbZR53xWzChbgQOl8xCT8QQYOR
         l+zcFCmjMX6qXDoG+7FqyRuQHOOQZbopknDIcjpzzPLsCd/uatRpPvvewc3r4GIUobXq
         RHXapPl8O8Drq6+Y9zTJDR6JlTPxmjjpHZGq8CRlAXk/nugczL+JWGCp6mhhP2cxNm7J
         g77jeRhzNnIZ5pQctcTWwOX0bSdpICAWbQdIH+8Q0am3maM0xfZcx50cP5aQc1i6w2M5
         VoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479208; x=1799084008;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSVm1TqYQjItEredJRnuSYBldHkrUI0oUPWRSZzQ1k8=;
        b=EnUuiJlyCXuhjnzz0kQETytz8XwX+2kbNa8OFT8gsjS9x/VcIa3IFzJmpgtmQb/XII
         jkcnOClA/JbhOnEnu9jIjCN+LOI6/FqMm+k6R+S2kBWyRjuW14nImWCVwM+or+3iRXG8
         Ip69u67GERnlZbc6BdYeUhKl6OBdglOSJIY7/CZkAat08nyasfcqJ4gGl9OgOL59cSuY
         4pXDKIpTeZwdTUz/MUCOA15dYNNX7+HldLCgBvTbT5WK48VFsw2uNE1J/exvL0axM4KP
         6/J2iK1n/CZCGxDUj2geqKtOjoNYroOeCjtgMrhH3HyJuHb59s3i0Pgz7XGB8N+ePsw+
         MkYA==
X-Gm-Message-State: AB4q+uGiuyG4v1sLBD1MX43grKOR/O3DlrlwhIxNe80s1geJS9HEbwHB
	si2eRYr7mg3NGaOi0+UFrC0Ky3+bNrsnEw0/gStw0Xk0h0TRlMeLXS8MqRweN/oQ
X-Gm-Gg: AZFdTZdJ8wpMtTGsNiIgffcwWZYmwGo6epRzvswAe4lu71+FVUPcpze8+d6FtSO3Ug3
	U3PdWkEUMb3cGbuQhgn0HhF5irelRBGV2rkYFJPvQAucDCIgRntWQjd48fsKKdq8oS3RHRGpU0m
	+eMUYeY0YXXZpVsWW+8cWbCivlQnWTE5BIzxw82VVqDWeIlog9x3y8GlWR/AxfEH9gBFFTM46a3
	DI42hUoZqj8lnx8gJtygdx3MSUb2roUG23/qQRrYnz2MyzWQPv//vWRihJlvNwz1ldq4ZdGybF0
	1zOMEoofGvACkO5EKNcBXgmkW3y30K4lv8sDlpH9h+pCT4CjAqsZc5/Z6BDoiTh4Cqk7Y/PDylF
	cgRc6DVudqZ7apDtd+LGQj8QOWZ7cqi1/LzZ/o6BOkq/sXLdRj2I3iWGy8K6r7CrSuK0k77dz3U
	h+a70cQAxgJUx67N0CEAmuiNKDyctDpnKBYmPJGW858jb0IqVgsnoqebp+c9gihNj7wQiRvR1BV
	0X4+YqG+Ulrm+zlMfn4nCntNXw2bLpdTV09+WwNU9QxFPSkdMeF4ytE6uT0Dy0aSN0cpgPYzBHr
	pjBWD4R4kGy7XEfXZOZw3eXzymswWyYsgWg+Dm14ClpnlaSSdM3hcw==
X-Received: by 2002:a05:6214:848b:20b0:925:c0b3:48e5 with SMTP id 6a1803df08f44-925c0b34e9emr238550626d6.11.1798479207995;
        Mon, 28 Dec 2026 09:33:27 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92685826534sm28463966d6.36.2026.12.28.09.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:27 -0800 (PST)
Message-Id: <3b4b41ce341041d0ed8615a00651cb98c8403ac4.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:18 +0000
Subject: [PATCH v3 2/7] status: count push divergence outside the upstream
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
    Phillip Wood <phillip.wood123@gmail.com>,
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
index c4a7fe563f..ac4bb7fede 100644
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

