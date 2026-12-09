Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840640;
	b=rkC7xS0aQM2E3nl2/QfXBgOBByDz1Jv3nPCr6a6xLyuSa/gRNmFoKyIzLWB3WUlVazRu
	 4xyHWjmPsfcBwFgtgY21FrN46/1dXtia4iglEOViZVv7pWpfobmesHUaE6LqjMigT4jYT
	 D+8OQEx9LZhn0bsd5mEGjJwOwjOqLlfGvNHtjCr+ni7XqGCYIs8SGLFicBlppnBaEFyfP
	 RurUJp1KRAaIQ4o3AKu4Uht7ktG0JfyKL5QGxHBjizSOO3gxIn6FPcZpF2f/mUHfxqx4P
	 ih+jk1WQo9sl+gFoogLQADS0WRUaqIQuSnvfdwdFExPpHy72Tx1nAp+VjCenfqolX3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OA9wTpuzB+2rTAHV77sdhIwN1bYXNuNsBx47/z9z/ms=;
	b=WQDVYOmZabW47+RV6juXxa04Vzc+fbBwE6micEHFN20GOjWHFX915ObYnLQU37IXNORe
	 /ZC9BnZCVYV2lrgYpNGSYah/rvGqQZ8ahgvgdoR0H38zwToQl98NndTMhI2K7oXWcN+Wr
	 jpELAkL74yHwDbMHOHFouAcCAb1tIDqzpYbu4P4CzrukQbDVjZIcuDSxrdUXfHKhW2zkx
	 T6OLA8R/KnGlg+397r7Z4HFni23ey5BvAqb6Jn3IFDvx43JUYgFrjP2pW6uQnxhPXQbMo
	 RV4ASpM8bcd7VD5TpCC6Tu7ufJ/n6TpL4rnFAKmDWZpTLtgG4beydTc71EawDV9c1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pRnE/EFm";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C275606A329
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C275606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRnE/EFm
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso159134eec.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840640; x=1797445440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA9wTpuzB+2rTAHV77sdhIwN1bYXNuNsBx47/z9z/ms=;
        b=pRnE/EFmHhTVtKcEPK5oWiXLE/q9zm59IwKHZuN2of/NB/aXQru2vhmAAJeTtXkwoo
         UbNvcw5z2EjySu4Ql/RPo1GIK3CFw0f46tTFwpnBO44oDfkZFFMYiomtRFuJr4JY0Hku
         JLk9rG+RmS4xxjNOWgqCkSawBUM06eOAWvQJFk3KuQzVKzqHXOr5aRunkDDZ/bXth4LO
         CfyC6xqxv1+HKaSRtIhIsL7YxjIYnTSCoSqzIOQxLDzsZ2JX/jWkTQvXcnTvZBKOV2SO
         f/4govnh36alDl0NLwu+B1mnmA8k/HJCojWlrtpl2Iac32AQst8t4sqkEGuwOdD4S4K7
         5BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840640; x=1797445440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OA9wTpuzB+2rTAHV77sdhIwN1bYXNuNsBx47/z9z/ms=;
        b=CzwJmgWlGOfzJx4ys2yFwrmt0v3+CHeg0g4ryn/FnxcXGKrdvHGXbianoeSPebGanV
         eIQmoU9pnxTD6hDZ0i6+lx8vWIQcvet2t5wbJxcoi07VibSR2KLU4mpYGfl+S0+lCYjW
         BMQ9uqz7UR305gSA9MxMzo9cCv/ttEpByZPLzH8ppl9D8VNleN54enAi+gy8hvV5y5/C
         aVbeyU9pBz9F/MK/HquEcm7exs0XkJRNzY3HrLJ9sm3bALCYfpsMv1Dp+8xeTTjKZoJ9
         px1nrV3WZsH4UnyGCfiVlvnKEqtyly6yv2jlyQizgncfXpZWbNBKPSikDE3WnBqWhu+S
         H2QQ==
X-Gm-Message-State: AB4q+uGL9/cNbZb31YwTw3DaVvkEzBOzESTSyyAGcz8IE7xHQTVVMsKx
	LcxahFBAzmBD8Er7GcLTqweuCoX1GPFybV6Da0pQrwTyQpWuSKqkpL05Ir6BdYUNFLA=
X-Gm-Gg: AZFdTZf3WZ8lmvsohDHZBFyq3glIoqBkj8x2r2no8OqbBiZH+Ywy8F5QCVbK25Yejl1
	rT06tWpNmSjlOoKYCM10OfRpfEvw7g1Ox05sSI93+5mGv7MDl4trCPF0E4oN38vy8Vsq4oGlWr5
	MxP+MZ9Vz4kkfrrFGDd/nYP5qLq55SmtF5xru4eGdpl1fMW48hTdlMmAbPIw6uwFIBNUxBNJFFl
	s23Rgw8oPP2Sr0EU+uwlheP97he4Yrk7TE/BQK2eLRlb1uus/Q+Sl+WYjk0j2M1ckDvsktydvCx
	CiYFPskp8ZrrbNTLL1FU6wUdXeQpNr7qWuxWJah1R72njzzuxDWB6auXM7LDcgaLW0gg0istiFm
	nZ9qJGkr3WOkvIW+v8lCsgin5fQrmN2Shas8Koh1r5yVCFV183GzoRttLUg6CLcvp98ZNysa86F
	IpTEehV03NVmr1H5AgEtv9SA9MdeJPqxt3GsIFrjq9QJiMdFEyWSrOMWlGdB8/4fgJRit3/uGbu
	dxuV1y84torQvT2Uey7FNthD0SGzzQxBeMCxE5PFn0AxrZ8IQ6u2DsGr1P5AN5pca8R/dMlZjdL
	oCgHsqPejSyxck6HvW2ZIAFAVRmFYpflLKdoJ/VB11TKgt95OiG3N6wmbtmrSxrXAMzCp5i+JXX
	U6rY62snBqSjFeg==
X-Received: by 2002:a05:7300:2326:b0:386:9e9c:867 with SMTP id 5a478bee46e88-389ccb145a7mr423080eec.10.1796840639442;
        Wed, 09 Dec 2026 10:23:59 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.23.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:23:58 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 3/5] revision: report errors from add_reflogs_to_pending()
Date: Wed,  9 Dec 2026 10:23:39 -0800
Message-Id: <20261209182341.50308-4-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209182341.50308-1-amanganapathy@gmail.com>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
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

From: Aman Ganapathy <amanganapathy@gmail.com>

add_reflogs_to_pending() adds every commit in every reflog as a starting
point for the walk. It's used for --reflog, and by "git repack" and
"git prune" to keep commits that only a reflog points at. It ignores
the result of refs_for_each_reflog(), both for the main repository and
in add_other_reflogs_to_pending() for other worktrees. So if the
reflogs can't be listed, those commits are silently left out.

Return the first error instead, and report it for --reflog. The caller
in reachable.c is handled in a later commit.

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 revision.c                 | 27 ++++++++++++++++++---------
 revision.h                 |  2 +-
 t/t0610-reftable-basics.sh | 15 +++++++++++++++
 3 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/revision.c b/revision.c
index c8bf2ea64a..372d15a97f 100644
--- a/revision.c
+++ b/revision.c
@@ -1713,9 +1713,10 @@ static int handle_one_reflog(const char *refname_in_wt, void *cb_data)
 	return 0;
 }
 
-static void add_other_reflogs_to_pending(struct all_refs_cb *cb)
+static int add_other_reflogs_to_pending(struct all_refs_cb *cb)
 {
 	struct worktree **worktrees, **p;
+	int ret = 0;
 
 	worktrees = get_worktrees(the_repository);
 	for (p = worktrees; *p; p++) {
@@ -1725,25 +1726,32 @@ static void add_other_reflogs_to_pending(struct all_refs_cb *cb)
 			continue;
 
 		cb->wt = wt;
-		refs_for_each_reflog(get_worktree_ref_store(wt),
-				     handle_one_reflog,
-				     cb);
+		ret = refs_for_each_reflog(get_worktree_ref_store(wt),
+					   handle_one_reflog,
+					   cb);
+		if (ret)
+			break;
 	}
 	free_worktrees(worktrees);
+	return ret;
 }
 
-void add_reflogs_to_pending(struct rev_info *revs, unsigned flags)
+int add_reflogs_to_pending(struct rev_info *revs, unsigned flags)
 {
 	struct all_refs_cb cb;
+	int ret;
 
 	cb.all_revs = revs;
 	cb.all_flags = flags;
 	cb.wt = NULL;
-	refs_for_each_reflog(get_main_ref_store(the_repository),
-			     handle_one_reflog, &cb);
+	ret = refs_for_each_reflog(get_main_ref_store(the_repository),
+				   handle_one_reflog, &cb);
+	if (ret)
+		return ret;
 
 	if (!revs->single_worktree)
-		add_other_reflogs_to_pending(&cb);
+		ret = add_other_reflogs_to_pending(&cb);
+	return ret;
 }
 
 static void add_cache_tree(struct cache_tree *it, struct rev_info *revs,
@@ -2951,7 +2959,8 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (!strcmp(arg, "--reflog")) {
-		add_reflogs_to_pending(revs, *flags);
+		if (add_reflogs_to_pending(revs, *flags) < 0)
+			return error(_("could not read reflogs"));
 	} else if (!strcmp(arg, "--indexed-objects")) {
 		add_index_objects_to_pending(revs, *flags);
 	} else if (!strcmp(arg, "--alternate-refs")) {
diff --git a/revision.h b/revision.h
index e5dabd18ce..47745e87b8 100644
--- a/revision.h
+++ b/revision.h
@@ -550,7 +550,7 @@ void add_pending_oid(struct rev_info *revs,
 		     unsigned int flags);
 
 void add_head_to_pending(struct rev_info *);
-void add_reflogs_to_pending(struct rev_info *, unsigned int flags);
+int add_reflogs_to_pending(struct rev_info *, unsigned int flags);
 void add_index_objects_to_pending(struct rev_info *, unsigned int flags);
 
 enum commit_action {
diff --git a/t/t0610-reftable-basics.sh b/t/t0610-reftable-basics.sh
index 5ffd00c078..8081b31282 100755
--- a/t/t0610-reftable-basics.sh
+++ b/t/t0610-reftable-basics.sh
@@ -232,6 +232,21 @@ test_expect_success 'rev-list: corrupted tables cause failure' '
 	)
 '
 
+test_expect_success 'rev-list --reflog: corrupted tables cause failure' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit file1 &&
+		for f in .git/reftable/*.ref
+		do
+			test-tool truncate "$f" 0 || return 1
+		done &&
+		test_must_fail git rev-list --reflog 2>err &&
+		test_grep "could not read reflogs" err
+	)
+'
+
 test_expect_success 'ref transaction: corrupted tables.list cause failure' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
-- 
2.39.5 (Apple Git-154)

