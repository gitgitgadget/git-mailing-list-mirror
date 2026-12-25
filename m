Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209391;
	b=HE/9TJEJOo2a021q/3C+dsVEBSo7cVgv4vN8LJ/bkzyAKU5dmYkNwIepUlYzOKNaNaMo
	 R6UxQsH7hALOKfdvsM7zfQSGFRbFK30Rh7h/A6+quroVJNLg2M184R5KhxVkvwHg6Da8F
	 yRGopCfPSaVQozM6YZOtM1+IqI7gKpJwxtElbZSpKrPTfG73LJKD8BevLhsN57pt2OQ20
	 1HWSnpzR29ktycbq7OdueDJbOwNAKFjmvMTEGkzyx8fsGo5u5GMq/jZrzialpFCOkS5YY
	 +Buqdr7ToDMQ3f0fN6+k0weiif7vger+EhtD1QYzsvVHVnc1DFsQiAbnFBHLiZ2pZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5SrB/sXJ+KgOIceOwDnM1uRMeb5N/R7zQr4MmI8jvXk=;
	b=GaXb810ouT2XqnjJ34sPxKCM7oJJilmWU5XLOzl+g1UUS9QXMQUC/UBYUVfXU1MzYY13
	 VFRmxVVRfD0iCNN1sYyYEliBmtg0nm+MpHEKMWoQK/hu3kYuipDH/c4qmoI1+d0eL8rtn
	 tSMhh0wtG46UnnmiAVY3QXgilXcNbN7PEAg4pMnujylu3drUt+N1FWrDO6tNeQ4pA2G/z
	 cASsRpsFkLqHuuYlGfKSkm9plGF0ihUWGVpt73Hekt2vKZmpnj2jheMTBNaXq6WGB9gxd
	 YAmnzZVLJB11Z6ow2vdK0bccxrWcmHBG9CkSHjsEHMEXZYcjD4+S9r2UrR3HisUNIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUwEEapL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6050D606A31F
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6050D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUwEEapL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso1091649eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209390; x=1798814190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SrB/sXJ+KgOIceOwDnM1uRMeb5N/R7zQr4MmI8jvXk=;
        b=sUwEEapLoGYdGmdXt2BtnK5xTqLvIZczciC/ztpzzt2IaC1qDhCqgVIYMOXR1Ej6aW
         6lTTwVm3SJRBFXPQvOcCCVYK8D3R2+saL8IpOaGCfAwahH3ryVvlKNEz+x4tBTdlgc5L
         eZG7w88PMHU3a7i5xnMc6c23MAx8XVlgvFI+EC0nlp4OVbAd+WvYowJqFQn2OAUnQg78
         yYmh1pl2H4ZBIDS1Vgt+seRekVKHeYKk7TLygkTZ3dLdpUCaPk9FTlk7QNTkruRVJlii
         6VkQvim6MxG6kGMV5D7C6YBJAf+0FWWxEYr1zlqDnkE/Yihel6asZSMQptWzLR8JOacI
         tkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209390; x=1798814190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5SrB/sXJ+KgOIceOwDnM1uRMeb5N/R7zQr4MmI8jvXk=;
        b=tULAkrBPD0W7G911GTSEfb9sD66jGbpiTM09sMmNKKzPOSFiEtDtgq82lAkpyxEGo9
         BUK7IKdoGCnwS6w6nKRmT/sekTsh3yxLG8Lf+zLUDihZ7c7+/7wycXQI5mFr7n6S6VFL
         dwj/dBEB/sUhQux8lQaBklab4Q62Gl2ASDRHrbtam/BmPXsQTl1lTrLVXv4c9S1svpav
         2lioTTGE7Ve/vlFbti1uQE9g55RnHkGbjf/YyhCbBffCZAS3noMpy5o9yBUacV5OlgDL
         ivW876u+D2pkUT8o5dMe0onSf2770WRiu9YRlxFHiR3K/Ws8S79EkmV7Xy9kGJp3ri6p
         SFpQ==
X-Gm-Message-State: AB4q+uGXSoDrpcdHAEtZZMGLXXr4af2QWiE/9ScoDMmg71RoOgaDqTqR
	OAp6UeRXwTceNSKrjfi3ezg5eb1AslweLopMjmXiXHwCQZr2Lgw9i2PLe+mYqQ==
X-Gm-Gg: AZFdTZdKMz5XJARkArd1UteGjW7AAQnaSDPt3586suZUnQxMovS8Y+K8H3mOUVWln5i
	EcqaV/SOXjcgjLF1x7wjlcXVZLppR0NZeQAqZXsF6EYPlpq0JDQ8TUh+LAnmFSvyawd8hS1mzdA
	7uBbfV+TY4EWt3f/pkc5rhDkHgb3ET86mcfNiebEwQlDnfjF5DC78mAKWzqM8HGZXyRDBcYZCPy
	hUdfqoGAkp4WgrV2c/mG7p4+uKHUXoBX36UusS/69W3j7W/lyYgf91ho3yNpfOjdXV7bT/xNab/
	IttATfbVYtVR7QNKxOKbPYlp7fzjAl2zeMvdnbMXIQM8oioqKXn7Crl7mZcPPEdsW9/8wL1XbWu
	qpoi574loBKcnQ2ty6Y+meSlhFhSqNia6SCGrC5VKrOqJdbkG9b5swaUlGT5aY+vR0Lm6IyoWie
	JpLF2NVnGU42RDqpXw+gWY+zhoFWOAcemU5Nafy0cMj1BnX3Zk/na2z1tczqQ7vDXNq9WQOVWGd
	FbL6SfsdLbZmhRqmAfJHrYZBn4wFVNvNRrc6x3po2GwYEB/TbKqSY0kAbIV2X/9DERvfBtVWpIz
	uDlkdQb+QiNZ28kYZOztCyGVxgleVfa804HA76KU9OEazhUIF6446bNwmFCj420+b8j+FscfOyx
	E79DyUBywW0N0G8xkI6M2LTU/IV4rUzESSx65Es95mh4Czc29qepjvXPu7VO0uw==
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr16789096eec.21.1798209390380;
        Fri, 25 Dec 2026 06:36:30 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm33965577eec.0.2026.12.25.06.36.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:36:30 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v4 2/4] history: suggest --update-refs=head only if it can work
Date: Fri, 25 Dec 2026 20:06:14 +0530
Message-ID: <20261225143616.96847-3-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143616.96847-1-aniketgupta3001@gmail.com>
References: <20261219133346.87129-1-aniketgupta3001@gmail.com>
 <20261225143616.96847-1-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git history squash" refuses to run if a local branch cannot be
rewritten as a descendant of the squashed commit, and suggests
--update-refs=head. That mode only rewrites HEAD, so it fails too if
HEAD does not contain the range, if there is a merge commit on top of
the range, or if HEAD has no commit yet.

Show the hint only if none of these is the case. The documentation of
"squash" gives the same advice, so say there that HEAD has to contain
the range.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 Documentation/git-history.adoc |  7 ++---
 builtin/history.c              | 47 +++++++++++++++++++++++++++++++---
 t/t3455-history-squash.sh      | 32 +++++++++++++++++++++++
 3 files changed, 79 insertions(+), 7 deletions(-)

diff --git a/Documentation/git-history.adoc b/Documentation/git-history.adoc
index 1fcc30150a..c133708561 100644
--- a/Documentation/git-history.adoc
+++ b/Documentation/git-history.adoc
@@ -158,9 +158,10 @@ target first, in which case it keeps its body like a `squash!`.
 +
 A local branch descended from a selected commit but not from the range tip
 cannot be rewritten as a descendant of the result, so with the default
-`--update-refs=branches` the command refuses. Rerun with `--update-refs=head`
-to rewrite only the current branch and leave such branches unchanged. Tags
-and remote-tracking refs are always left unchanged.
+`--update-refs=branches` the command refuses. If `HEAD` contains the range,
+rerun with `--update-refs=head` to rewrite only the current branch and leave
+such branches unchanged. Tags and remote-tracking refs are always left
+unchanged.
 
 OPTIONS
 -------
diff --git a/builtin/history.c b/builtin/history.c
index 43ba76f5a1..cae5690d96 100644
--- a/builtin/history.c
+++ b/builtin/history.c
@@ -1369,6 +1369,44 @@ static int setup_squash_revisions(struct repository *repo,
  * parent after the oldest commit must either be selected or also be a parent
  * of the oldest commit.
  */
+/*
+ * Whether "--update-refs=head" could rewrite 'commit': HEAD has to contain
+ * it, without any merge commit on top of it.
+ */
+static bool head_mode_can_rewrite(struct repository *repo,
+				  struct commit *commit)
+{
+	struct commit *head = lookup_commit_reference_by_name("HEAD");
+	struct commit_list *list = NULL;
+	struct strvec args = STRVEC_INIT;
+	struct rev_info revs;
+	bool ret;
+
+	if (!head)
+		return false;
+
+	commit_list_insert(commit, &list);
+	ret = repo_is_descendant_of(repo, head, list) > 0;
+	commit_list_free(list);
+	if (!ret)
+		return false;
+
+	strvec_pushl(&args, "ignored", "--min-parents=2", NULL);
+	strvec_pushf(&args, "--ancestry-path=%s",
+		     oid_to_hex(&commit->object.oid));
+	strvec_pushf(&args, "^%s", oid_to_hex(&commit->object.oid));
+	strvec_push(&args, "HEAD");
+
+	repo_init_revisions(repo, &revs, NULL);
+	setup_revisions_from_strvec(&args, &revs, NULL);
+	ret = !prepare_revision_walk(&revs) && !get_revision(&revs);
+
+	reset_revision_walk();
+	release_revisions(&revs);
+	strvec_clear(&args);
+	return ret;
+}
+
 static int resolve_squash_range(struct repository *repo,
 				bool update_branches,
 				bool edit_message,
@@ -1506,10 +1544,11 @@ static int resolve_squash_range(struct repository *repo,
 		 */
 		ret = error(_("the following branches cannot be rewritten as "
 			      "descendants of the squashed commit:%s"), branches.buf);
-		advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
-				  _("Use --update-refs=head to rewrite only "
-				    "the current branch and leave such branches "
-				    "untouched."));
+		if (head_mode_can_rewrite(repo, tip))
+			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
+					  _("Use --update-refs=head to rewrite "
+					    "only the current branch and leave "
+					    "such branches untouched."));
 		strbuf_release(&err);
 		strbuf_release(&branches);
 		ref_sorting_release(sorting);
diff --git a/t/t3455-history-squash.sh b/t/t3455-history-squash.sh
index 237afdfa26..a95ddee31a 100755
--- a/t/t3455-history-squash.sh
+++ b/t/t3455-history-squash.sh
@@ -698,6 +698,38 @@ test_expect_success 'advice.historyUpdateRefs silences the hint' '
 	git branch -D mid
 '
 
+test_expect_success 'no hint if --update-refs=head cannot rewrite the range' '
+	test_when_finished "rm -rf hint" &&
+	git init hint --initial-branch=main &&
+	(
+		cd hint &&
+		test_commit base &&
+		test_commit one &&
+		test_commit two &&
+		git branch mid HEAD~1 &&
+
+		# HEAD does not contain the range
+		git checkout -b aside base &&
+		test_commit aside &&
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^error: the following branches cannot be rewritten" err &&
+		test_grep ! "^hint:" err &&
+
+		# a merge commit sits on top of the range
+		git checkout -b merged two &&
+		git merge --no-ff -m merge aside &&
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^error: the following branches cannot be rewritten" err &&
+		test_grep ! "^hint:" err &&
+
+		# there is no HEAD commit
+		git checkout --orphan unborn &&
+		test_must_fail git history squash --no-edit base..two 2>err &&
+		test_grep "^error: the following branches cannot be rewritten" err &&
+		test_grep ! "^hint:" err
+	)
+'
+
 test_expect_success 'leaves tags and remote-tracking refs unchanged' '
 	git reset --hard three &&
 	git tag -f mark HEAD~1 &&
-- 
2.54.0 (Apple Git-157)

