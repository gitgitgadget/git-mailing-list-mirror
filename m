Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108989;
	b=CF2o5DdeWGntQXtl586Xc+FDYyNG+ttufvHlUL9UXhW11BJX6PHREKzn5Zq25xEhxQx1
	 o48MXOccNCPdPJUvMqTbgjh/FSNsejn2OtpPpdfUGvkh6veFIbB39idjcVvSJXBaV0fVk
	 2YQZaKX1YTub8zhx2VoqP4LxHZj9i0BTzLSVD26O/BWMDCxFYVTQWseCqSVuWIl0mQ2eU
	 N14UL0VYT0yhVooXIPrmVthQJUsceqzjoxyTFj0OGQY8wxlI/V9ZUldEoq97s0DM5aCZ3
	 IduZKmBQ7mKze2UosnzdkjY9LFouNnyyDiuhMEIdq+KJjD/9nBi6epf1IRM/UdBD0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xCKD/wi3WZtXa0WJd1QWgrmKOsUdh86fTYJUIqeCDI0=;
	b=VFInK81LShdZZVCwsNZbYf+6T29LDMxxkJ8b4MAe3wS+A6aQlE+Z36j0Kx5gUaRLdeYe
	 BOiItOkAk4/Oa6AswNfG3edgB5fim8p8iUHugS7uOalbNhqbFjcovCaQpWfM1qz93cGu2
	 J/qMXR/SzyZVl35lhh2tETv43B+fjVD7o4sx/sdiPuMjYOixsbur7bG/VXPRL3lBQGWh4
	 /G8RbjbFHRsTUIMSM9OUFswEEh7ykGFuPdh67YiZrjzDIebL5b8ly2VWjmrf633Wzqx7j
	 193MlFo/csEQoQW2N7woyqe77nkuLLxa37QmQ0j2ycLUAJmgwIs3yBvCuan3q02Pbwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzOHgie6;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2388606A698
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2388606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzOHgie6
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f262056765so1405472b3a.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108988; x=1798713788; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xCKD/wi3WZtXa0WJd1QWgrmKOsUdh86fTYJUIqeCDI0=;
        b=ZzOHgie6ELm1qjDPuAk8gMYiqWOJ69nOQBZpatamqE4HpJ1bdqub0gL4JNaq/w9PyC
         0QVdgEcBGcKavwLjglWOVigbeCp+WDJT68SwYo60ZQOpBoRpy6oQcbeMtndZ8hECa50F
         ibpo22TDFSn4e5x4RLTfdLQ89voM94ANvTLC+5wwbzfZZQumB6RY1cxh1sGwJWCH0vyY
         b6vE0xPKl1En0ZsIso2SxF50ZOgxVW0AMC+7i4RjgOY+ldsKIXiT4TZ0z6oW9+wuKJ0o
         Cyg1sbgp8nvO1GkRF5AhYp7pa0NO9Mzq08fUZPQb+QuLstX69HrBGV0ndDEOjzpSxBKV
         ejkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108988; x=1798713788;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCKD/wi3WZtXa0WJd1QWgrmKOsUdh86fTYJUIqeCDI0=;
        b=KE6drgMBZOTYPtDL9ecVqzl6mEslsS3CuBnwh/08NyiLqd2epILB71uG8lBwnDQl4B
         PfKJsi+5gWs8iFR4X3uNWSmeEZq5C41RVAnHbBFpx17JZmcyKNfcs/iRM69ixbhTgEgg
         7og/VP2NtvQ8rqei4vELA9a0k0/6TYul9FPd66d4L5Jg2ZVVrLYXl6JexjWzWBobzQBn
         2FpoL54VR24xFKl6pAE6iF3EYOot2dA0JaVUGj/zD/ciRRAKnT3lJkFbbesPLcNEuIPS
         oXXDXZx3L7oJ/kfCHnoGP3Q8xMnNTXLDjjuK4KbI8OEFeCaWD1SA/AyhQnC1JrKg7Rxb
         ouHA==
X-Gm-Message-State: AB4q+uEHgwscUDPIxBW497UPHThloLnjanbhsmG2eFMbgqqYMfT8cl5u
	DINaWSlCvo76ejom12MDbPY+Q+M+4/rcps+7RpDUFdLRiV6NbAZBnQ8rV0G+80W3
X-Gm-Gg: AZFdTZdJ50vOlwP1lD0GQo/Skv5o4hiwk/kWFLDjjw6mszaYJ3zFb27ToTLCnQ2ENxy
	OkQY0ZI2HFNfKzgYSXEx7FGWtEEnI6TxVnn5yksntdSmuNdep4JLXAw2lL9u9NbG8TYJ2r9uwwh
	JYfmywNzjM1ummH+FC0kGhY7BbilBVj2gGLedxrYnus0xg92W4yoL3h4rVXxadxizJwJPlxmssq
	kyG2KAifQUMLhkgi0B11kHHpWaaDyAcJ+XYG+1E16ZTwjvKqckvPhpAYdAQAldDGWE9DZO3mIoY
	UXjEHN/jfD7dss+3jXckKy4rVHFtc9pLNx0OXSt0AtgijmcgygC9ZAECVM36pWF51/A/8Q2kzks
	MduJGlwjvvXxJ32zphRfeil9YdDJw4fzTgEPtk/l/2yK3J600kS0BQZP1xPmPl6U3cyEFi6EJuw
	Pp8GeJo/z1OVsveuVanWY3ky02O4RlS06lKFJtzYomAHvVyPYNLeOphSoAm/22F2U6vRFsv0WGg
	D39V6HVQ2uPm974HO+2k+J/PXLh1OCtRElg1umqGL82tvhPpRQ5NlzWJbetrV0zA7gyr1QmSmFD
	tJlA88fL8cs3JYzHv3hWPi7f34s569ioYjpSq4UJZRh0S2KBru/9v5k=
X-Received: by 2002:a05:6a00:4205:b0:8e1:7f90:1c13 with SMTP id d2e1a72fcca58-8f274e20d6fmr6395498b3a.49.1798108988275;
        Thu, 24 Dec 2026 02:43:08 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm12872348b3a.51.2026.12.24.02.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:07 -0800 (PST)
Message-Id: <38e2c0d4c1d68341fb9bf7304e0f2f4fd98c90f0.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:53 +0000
Subject: [PATCH v13 07/13] branch: list the branches --delete-merged deletes
 in name order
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

"git branch --delete-merged" reports the branches it deletes in no
particular order, and the order shifts whenever the set of branches
changes. Two runs that skip different branches are hard to compare
line by line, and the list does not follow the order "git branch"
shows them in.

Report them sorted by name, the way "git branch" lists them.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 branch.c          | 12 ++++++++----
 t/t3200-branch.sh | 29 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/branch.c b/branch.c
index abd66be0ab..62b3e6892e 100644
--- a/branch.c
+++ b/branch.c
@@ -1559,8 +1559,6 @@ int delete_merged_branches(const struct strvec *upstreams,
 	size_t searches_nr = 0, searches_alloc = 0;
 	struct strvec branches_to_delete = STRVEC_INIT;
 	struct strbuf key = STRBUF_INIT;
-	struct hashmap_iter iter;
-	struct strmap_entry *entry;
 	int ret = 0;
 
 	for (size_t i = 0; i < upstreams->nr; i++)
@@ -1627,8 +1625,14 @@ int delete_merged_branches(const struct strvec *upstreams,
 	protect_stacked_branch_bases(refs, &deletable_branch_names,
 				     &protected_branch_names);
 
-	strset_for_each_entry(&deletable_branch_names, &iter, entry)
-		strvec_push(&branches_to_delete, entry->key);
+	for (int i = 0; i < candidates.nr; i++) {
+		const char *branch_name;
+
+		if (skip_prefix(candidates.items[i]->refname, "refs/heads/",
+				&branch_name) &&
+		    strset_contains(&deletable_branch_names, branch_name))
+			strvec_push(&branches_to_delete, branch_name);
+	}
 
 	if (branches_to_delete.nr)
 		ret = delete_branches(branches_to_delete.nr, branches_to_delete.v,
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index b47d52878e..fc1048dc5e 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2050,6 +2050,35 @@ test_expect_success '--delete-merged deletes only selected merged branches' '
 	)
 '
 
+test_expect_success '--delete-merged lists branches in name order' '
+	setup_repo_for_delete_merged &&
+	create_merged_branch alpha &&
+	create_merged_branch bravo &&
+	create_merged_branch charlie &&
+	create_merged_branch delta &&
+	create_merged_branch echo &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		alpha=$(git rev-parse --short alpha) &&
+		bravo=$(git rev-parse --short bravo) &&
+		charlie=$(git rev-parse --short charlie) &&
+		delta=$(git rev-parse --short delta) &&
+		echo=$(git rev-parse --short echo) &&
+
+		git branch --dry-run --delete-merged origin/next >actual 2>&1 &&
+
+		cat >expect <<-EOF &&
+		Would delete branch alpha (was $alpha).
+		Would delete branch bravo (was $bravo).
+		Would delete branch charlie (was $charlie).
+		Would delete branch delta (was $delta).
+		Would delete branch echo (was $echo).
+		EOF
+		test_cmp expect actual
+	)
+'
+
 push_topic () {
 	branch=$1 &&
 	shift &&
-- 
gitgitgadget

