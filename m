Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551265;
	b=u+ZXZOxwCyBxfXP74mTQirHWYxkRnRrucx9O1BUVDKvxzjYmC/MoyJNMLcQQnZMzi+1n
	 rWvC/uZMMoSyxSezdhAJzPLE3NNAYM/qjyA6QwHN4SDYfISWMJE7vbQ+y+Dz3b/kTcnEe
	 0gGU7H0MDiPZp3XLsRy9zk0Isv4WdTy0l8O9CJZExHDaltu1kojYf4P5MYFlm15ayTkby
	 nCxjJFjMTYaR1NXUQXQw+pMHw4DeKAPipxpYoJZabnqIcH2qY2xZpMiKj9xlTibfK4Tvv
	 SNZhFyrOuPY3wCgoZN5rTB66QO/eTr1JY4iD8QOXno6mg8nnrPaQlxQxM1k712OBKcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=OYlIJ9RyI7S59bi0px9HYT89Vt1prnVoC2GQNDSBxzw=;
	b=o0nnB+CJWFTEjUhCdN91LBfUI/pLbeZ2b5uk+Rm4EX9fo05lX4BByqW9GlwwY5GJOGyq
	 exhikb8Pm89MN5Z6boO1SjNG1hqGiRuVZr9AnQZxTN4TNwMWe4CbbRzi9oJ+BnN2M80yv
	 NnGp/HOqN28CZgkUnUYZpYs325MjDX38uZIGAQ0KSMtQ9VJiH+FHyjUihNTD1UFywWxHh
	 UuHE+II72X09q7waEEyzzPoVlYxmM0uIJetFUdN0bEOrPWdw4o19gc5A7rbz4eCNOB7SQ
	 IF1uHVOy+Q5RkGi/EBzsrH7ertUQrLet5cFRKkJSy52/pgWijvXdFMl6xS3Cd+3sHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J66vefiQ;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB853606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 23:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB853606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J66vefiQ
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560211b9935so13526681cf.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551264; x=1798156064; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYlIJ9RyI7S59bi0px9HYT89Vt1prnVoC2GQNDSBxzw=;
        b=J66vefiQtNv6y4HJFS7GxZDmPos2tJB5zNPuc8EprNtCAsxIpXr3Pxq/ycCXqzQS1t
         SVq8CkJ+Iw9ZZ8bFiqrzhZUFEMqhH7yB6lnAXBTnO/rdHjeyGH8ofgvDT0m1xze9XQ2v
         u5Rp4bv8LQ11nO1RL07OXAAVXVoFejfmNKNVMVytSkuXN0Kob4U2MLsSOpqb9IoqK0cT
         x4tXJ8IHHEhCD9y/PrIw1E5IEJ/sC0dZZNpAFTSNiz+vXHv8nnRCgm6dhHBQtHrPkl3L
         ebbFg0PZWYvyIN7Fu+E57if906Pjy/CJbt6fR+T6CQ4MzbnkQtOpbz3MWfs2sW7YvTwR
         U0Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551264; x=1798156064;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYlIJ9RyI7S59bi0px9HYT89Vt1prnVoC2GQNDSBxzw=;
        b=PsSSBX/SqwK8uPX/3H0t8WimWcPOAyPBewZPSrGT9dSVzkRq/a/t3b93BGbzMw0PDl
         gQhnIISngzkWNQwLXZkoK6vdN9+MXcOxVkNUgESO7w87+SVWIpy+IxmVImEz5QoLzfr1
         yFunZhJX8ZxwWXaWW9lt3dC18esZcSjxmO3XBJ2vtPYMTiTjzuCVdQOt1XOiQcUm2IX3
         b9NrqlFh73r3XWH8v7qvDdfRy8uZcGisUgw59kboH/XZzEsk/OnK6DfLV8QV4mEs3gka
         jfA/ZLXcYje/qHfkCxtWZbgHv8/5E46RuSMRYtCybRnSCyg8e7F1++EZXsVzJUfWcch5
         7D2Q==
X-Gm-Message-State: AB4q+uHMZ6RI9Ho78rak0rlY33SbIU7cPKUDzj9FL8a+ZozikQPVQ7hJ
	D8SDmKaCBduIUMcLvCV2Upl+AdQh+Xp+JoJrZQZyx8ZXB1awypUqO+pzyedsYg==
X-Gm-Gg: AZFdTZdnLhDS61fucwri/V0I7wbr1QEV4Wa8Mqk0bg23Wr1OB77Qti9NjBKUJhUkuyQ
	e5p6VjVo9QXQTzakbuDXDhZnBxH0g6BWfTrD86RT6PqEN5pICbt6zhkapk/TDugyJpNpOurBbcL
	fUlpLovEjaqdVPrUWMTIK5MxDPpO+rmk//OKaHSfDcSUt92P7TUtib/Cmiwlr7w1++X1Q8BMQ9g
	wxTGTYAaBzWImUs71e6ozGU94xjsIdRVLBVcfbW/3b/gaBA2ZIXWwQoEPYXcQ5gUTKaiYAFEHRj
	/7HV2cfFnxI2VcCvFKfBbAsiZ84aL3MOjo+YtJsoHxdgNQMblkPLoa4ZaSbctn2aI0toxPVBflh
	HcJY7jIIBqixZ4MrYzE4KzokdyPbOMrbfTPfZguIn4hL8x1YBr9/gfBcoTj73A64gjB2f0m2joa
	TTnNG9mnmcuxDcGEg2EUYRuAs6EP4qHfhtP5TKFW1j2J96XvUaR8zx3mfmLDA4p4Y2nSoE+tAYW
	pfIU/0XgzRGqPtyHuKs9Etmq/dcTq0MEKuPuw0Sm6X/TKsI99LGegvlCwhVK8EBtlSwCvar0oNZ
	CWOEqoRitjVtV6FBA8J4XJ2hCno/MsHfwrjs8N+RLsmXHbwmDzB2vynR7wB3eggPM/+nmxJqJpk
	4M99ZVqPqLJDq2fp6iybd/g==
X-Received: by 2002:a05:622a:164e:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-56050ac09a5mr51683251cf.50.1797551263829;
        Thu, 17 Dec 2026 15:47:43 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-122.compute-1.amazonaws.com. [3.41.210.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm57003481cf.1.2026.12.17.15.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:47:42 -0800 (PST)
Message-Id: <pull.2360.git.1797551262279.gitgitgadget@gmail.com>
From: "Brett Wilson via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 23:47:42 +0000
Subject: [PATCH] diff-lib: fix sparse-index dir/file conflicts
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
Cc: Brett Wilson <brettw@openai.com>,
    Brett Wilson <brettw@openai.com>

From: Brett Wilson <brettw@openai.com>

When a tree contains a file where the sparse index has a directory,
unpack_trees() can pass both entries to oneway_diff(). Treating the
pair as a modification trips the assertion in show_modified() that
both entries agree on whether they are sparse directories.

Process the file as a deletion and the sparse directory as an
addition. This lets each path go through its own pathspec check and
uses the existing logic to show additions for the individual files.

An alternative would be to change compare_entry() to avoid pairing these
entries in the first place. But other callbacks like twoway_merge()
explicitly handle these pairs to resolve dir/file conflicts during
checkout.

Signed-off-by: Brett Wilson <brettw@openai.com>
---
    diff-lib: fix sparse-index dir/file conflicts

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2360%2Fopenai%2Fbw%2Fdiff-sparse-directory-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2360/openai/bw/diff-sparse-directory-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2360

 diff-lib.c                               | 16 ++++++++++++++++
 t/t1092-sparse-checkout-compatibility.sh |  5 +++++
 2 files changed, 21 insertions(+)

diff --git a/diff-lib.c b/diff-lib.c
index b644154397..647c701658 100644
--- a/diff-lib.c
+++ b/diff-lib.c
@@ -535,6 +535,22 @@ static int oneway_diff(const struct cache_entry * const *src,
 	if (!idx && !tree)
 		BUG("oneway_diff with neither idx nor tree");
 
+	/*
+	 * Unpack-trees can pair a file in the tree with a sparse directory
+	 * in the index. Diff the two paths separately so each gets its own
+	 * pathspec check and the directory is shown as individual additions.
+	 *
+	 * Note that in the reverse case (dir in tree), unpack_trees() already
+	 * handles the conflict via df_conflict_entry.
+	 */
+	if (idx && tree && S_ISSPARSEDIR(idx->ce_mode) &&
+	    !S_ISSPARSEDIR(tree->ce_mode)) {
+		const struct cache_entry *deleted[] = { NULL, tree };
+		if (oneway_diff(deleted, o))
+			return -1;
+		tree = NULL;
+	}
+
 	if (revs->diffopt.prefix &&
 	    strncmp((idx ? idx : tree)->name, revs->diffopt.prefix,
 		    revs->diffopt.prefix_length))
diff --git a/t/t1092-sparse-checkout-compatibility.sh b/t/t1092-sparse-checkout-compatibility.sh
index 5d81ec54c2..b5f83ebd33 100755
--- a/t/t1092-sparse-checkout-compatibility.sh
+++ b/t/t1092-sparse-checkout-compatibility.sh
@@ -638,6 +638,11 @@ test_expect_success 'diff with renames and conflicts' '
 test_expect_success 'diff with directory/file conflicts' '
 	init_repos &&
 
+	# Compare a file in the tree with a sparse directory in the index.
+	test_all_match git diff df-conflict-1 &&
+	test_all_match git diff --cached df-conflict-2 &&
+	test_all_match git diff df-conflict-1 -- ":(exclude)folder1/" &&
+
 	for branch in rename-out-to-out \
 		      rename-out-to-in \
 		      rename-in-to-out \

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
gitgitgadget
