Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209398;
	b=d/Ug1tG8K64yJDcx9es2Mrd9xKGcULPbLBcPhisOHmJdH+QMF79Rdz06FLD6YijqZtlr
	 xFzgLoT62z/7UYrmGPhWtLM0uY/PszDT/htGOj/dATXy4VQEOzs4d/+2/hrsZqf1YeB/y
	 UmFzOLAm0oUx0IGMrVvd+Jz+FIsHrraXQf2SzvTaBp5wOspOHgGF35497r5tenfJDRNaj
	 LF6onvytrjkN/hhwivu6RnqImTvFr/1ykCr6DGLqGF6uYqYCSrk0vK1VAQDfLApNMsAcy
	 SR/3GCr/P23MnsTO2+GvZDjRrkMYeKJXoGKrMdd467VYrlaGKq0gftoPdmE8U/3u8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vdFR8ysjZPIdK8UrDs3GsOND4E9zpFntOinnO/nB7lA=;
	b=0XvI3yeJA6iavXyPOXVczoiyOdkSguarpZSQdFOmSTcqG8zk70XCCb427AtQDh5wReGe
	 M+xI30aVkYaivC69iNhpvRm6SMyIFnKKIEq68Ri6CE9skt6Ka3Ins4MMrfFx4jo1d20mb
	 r2/6aeFTDmkG8w562DFKXUSg2nNvXWV10aZdD0EAt+Jy4/iJJyOaGhXiiz8IoY28AzBRR
	 FF7t2VUsyWVHOkg9CjchuPfWigFtsvNaS+hLqTfA77q+7eC4tzT34mHHEDs3r33Iac3/u
	 aaRfjTw7DgrWAzOl1mBPKI0nqlEAWjbHUYDqzqtfwKmg3FTYHHJkHl63HJEleYSGC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9dJwKfG;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC62606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9dJwKfG
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2316967eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209397; x=1798814197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdFR8ysjZPIdK8UrDs3GsOND4E9zpFntOinnO/nB7lA=;
        b=l9dJwKfGI20jK3Axk5/rPQfGlupqEADhKRIQiKSKOF4nwB+YtpY2ywcPeFfRr9qo2o
         tPf62lL/ydZhEx/YLUQ7vlC6AfaMh8ynqt06px1PKD8k8H9AjDQ4kLh1xy22mxUi9NO6
         hZ6ZAwi+grtFE/lqJcIL4CEnOXQSC1MroFzMMzy3+2rBvHwIAF3nrnk3sCpmevkC5Pn9
         k3Lz8ObRK7PKfXKkKeHWFYtP2LqEernnsHhOarRspAeAday44oBkbN4zbuoHGUbFNT+e
         Vl5zcPdkGszkKom83w1wBgqi4+d5sR6WKGyyj3DtmBAaDw0j75uYmxvZDDr++6poYVxw
         rCtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209397; x=1798814197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdFR8ysjZPIdK8UrDs3GsOND4E9zpFntOinnO/nB7lA=;
        b=z66cGoSfV+VLNY0ixSaybiueUW52DjL2QDW/gl1Bv6ijYqZ8okYQzeDp/aKi1ygldn
         k1nxu4O4JrtODIKAcqMiKa/NlykRIIWu8Mu+4mpushpEZLnZzTjy4PdJfw1q0MxShg40
         um9Y/7Hp5ZwWRFv27O2cTbIaK2puv7Y7J0VzQkhLfXFCBxp+fa/OjAJbSdxBBBvI/PrO
         NKOCa0vIt6tlYi4diNfNiHUFM4luSstKxYNhypsWscw8BDlEISs79OhT+pkZyvW0a7YP
         /owRzLaV+dFcrRWvmA8imE6gDn6QKHXWOHnU7/7shZIL2QsQfWt2DrfI2n3YsIULyrW8
         Gy1Q==
X-Gm-Message-State: AB4q+uFn0BAjnydaeaIosGbERViVG1EBE0D3DfLHYWncShgjuqyF64AH
	hAAg/nLyFF3SFiEpRvqGSR70hrmlA5+aLt2RhJrj4RBw6MXnUQTap3IC8kf2nw==
X-Gm-Gg: AZFdTZe9dIbPKcAow2Gml0T40MyIli87we7l1cMpKMvFQ6cJTpMSsMJ2OIjXGf/LELs
	7SeQJiALvJwWxMCb6agJVGvVr3B5avlSPNp+mKJVthKk4zkWPEtYh0DsGuq0CiFqqk86Dxkxgql
	IAniiMBqsKsPfGnSRQ40+7lRP1+y7x/lhSi+JOQYXZY1solp028IuNd+GyjaVbKTZrWbqPwJ0n/
	EgZxFcM5If1guvIydhAfuj9fduZgqB0//zwqNrcYC4Tvo0NNC0V3Prv+RoKP4VB5IK7GBI5/AH3
	LP1PRQJWTYKHobbJg1kY/5Tc5G8MiGsCqiJ9V7CC+htG8otzT4rIO05ur/whwJ/EIKbZ4ixwRwM
	4l/4DvqJcedu9MTIycBUR67qIS+DHo5B25DVhbOCKEXhvNEx/hgcxF57U8wbC1tZNSTSr43V62W
	OYxTWkbBNsSWzzADCtoCQdsGULAh9jPtryfETaTb0gjDgMbe+riYRCCKJDXUFZqircHoxdRIXMl
	C0clTc540MbvXe9mhjNRsIlCcP6LOO9WmR2xnLIMKYZ5jMcYOBfqx9SK2Rdn2KMtWNAg2Ojepjx
	Ezi6BRwyWC7Cq7Yq1afNjtXfljjRr1IGh6AvNy0lJpszie68Dzv/fHT7q/Nfg+hvIOS7hzNTKEs
	DaXiBmmmrr5/hXDf7wlzgu7OUVg9g03fJcqC7tymW
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr18487543eec.12.1798209396994;
        Fri, 25 Dec 2026 06:36:36 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm33965577eec.0.2026.12.25.06.36.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:36:36 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v4 4/4] history: do not rewrite a detached HEAD while bisecting
Date: Fri, 25 Dec 2026 20:06:16 +0530
Message-ID: <20261225143616.96847-5-aniketgupta3001@gmail.com>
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

HEAD is usually detached during a bisect. "--update-refs=head" rewrites
only that HEAD, and "git bisect reset" then switches back to where the
bisect started, which leaves the rewrite on no branch.

Refuse, as the command already does while a rebase is in progress. A
branch that is checked out during a bisect, other than the one being
bisected, can still be rewritten because the reset leaves it alone.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 Documentation/git-history.adoc |  4 +++-
 builtin/history.c              | 26 +++++++++++++++++++++++++-
 t/t3450-history.sh             | 32 ++++++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+), 2 deletions(-)

diff --git a/Documentation/git-history.adoc b/Documentation/git-history.adoc
index ac7ac09663..f5d7d8cc1d 100644
--- a/Documentation/git-history.adoc
+++ b/Documentation/git-history.adoc
@@ -227,7 +227,9 @@ reporting a commit that is no longer on the branch. With `branches`, the
 command refuses to run if it would rewrite any such branch. With `head`,
 the current branch is the only one it can rewrite, so no other branch is
 checked. In both modes the command also refuses to rewrite `HEAD` while a
-rebase is in progress in the current worktree.
+rebase is in progress in the current worktree. It also refuses to rewrite
+a detached `HEAD` during a bisect there, because `git bisect reset` would
+leave the rewrite on no branch.
 
 EXAMPLES
 --------
diff --git a/builtin/history.c b/builtin/history.c
index 86abc38055..900250bc99 100644
--- a/builtin/history.c
+++ b/builtin/history.c
@@ -277,13 +277,31 @@ static bool rebase_in_progress(struct repository *repo)
 	return ret;
 }
 
+/*
+ * "git bisect reset" would leave a rewrite of the detached HEAD on no
+ * branch.
+ */
+static bool bisecting_detached_head(struct repository *repo)
+{
+	struct worktree *wt = get_current_worktree(repo);
+	struct wt_status_state state = { 0 };
+	bool ret;
+
+	ret = wt->is_detached && wt_status_check_bisect(wt, &state);
+
+	wt_status_state_free_buffers(&state);
+	free_worktree(wt);
+	return ret;
+}
+
 static bool head_mode_would_refuse(struct repository *repo)
 {
 	char *head_target = refs_resolve_refdup(get_main_ref_store(repo),
 						"HEAD", 0, NULL, NULL);
 	bool ret = (head_target && starts_with(head_target, "refs/heads/") &&
 		    branch_used_elsewhere(repo, head_target)) ||
-		   rebase_in_progress(repo);
+		   rebase_in_progress(repo) ||
+		   bisecting_detached_head(repo);
 
 	free(head_target);
 	return ret;
@@ -391,6 +409,12 @@ static int validate_revwalk(struct repository *repo,
 		goto out;
 	}
 
+	if (rewrites_head && bisecting_detached_head(repo)) {
+		ret = error(_("cannot rewrite a detached HEAD while a bisect "
+			      "is in progress"));
+		goto out;
+	}
+
 	ret = 0;
 
 out:
diff --git a/t/t3450-history.sh b/t/t3450-history.sh
index 00976558db..09f0b89095 100755
--- a/t/t3450-history.sh
+++ b/t/t3450-history.sh
@@ -373,4 +373,36 @@ test_expect_success 'squash gives no hint if --update-refs=head would refuse' '
 	)
 '
 
+test_expect_success 'refuses to rewrite a detached HEAD while bisecting' '
+	test_when_finished "rm -rf repo" &&
+	git init repo --initial-branch=main &&
+	(
+		cd repo &&
+		test_commit first &&
+		test_commit second &&
+		test_commit third &&
+		test_commit fourth &&
+		git branch other first &&
+		git bisect start fourth first &&
+
+		git refs list >refs-expect &&
+		for mode in head branches
+		do
+			test_must_fail git history reword --update-refs=$mode \
+				second </dev/null 2>err &&
+			test_grep "^error: cannot rewrite" err &&
+			test_grep ! "^hint:" err &&
+			git refs list >refs-actual &&
+			test_cmp refs-expect refs-actual || return 1
+		done &&
+		test_must_fail git history reword --update-refs=head second 2>err &&
+		test_grep "^error: cannot rewrite a detached HEAD while a bisect" err &&
+
+		# "git bisect reset" does not move a branch that HEAD is on
+		git checkout other &&
+		test_commit on-other &&
+		git history reword --update-refs=head on-other
+	)
+'
+
 test_done
-- 
2.54.0 (Apple Git-157)

