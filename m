Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108996;
	b=TIzseSKFIHPrUtAYkf9m25+V/oszvfsG+p8b0Me5H4GFV/I1I0nEKDsbtGgpgpayj91n
	 5z0732qljRvfzDcWGstZjj0pJCTYAn372sG6H9OLwLcsBZ/5Kfrq6thqxijoDllDGCGeN
	 6Lvxr/fO/DE5BUFdBUF8HYU6Pvu35v4qXBEV9Glvp6rWL2s1494OcOQiBCtkFglN4Ulaq
	 ZmPaBEizu1mIiEDgcWy81Iwyj9M1yTGKiVZgtAI2977AneLmJstrnffnhHcHX5uuxR+wm
	 9j9JesCdDfUAaeac2V977t9OSz/3myP/l0wNXDufMYNicUy9HSvbs9ihMs+FlBtYOUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=klqHlvXoXofmmZ5aQJNj6RB32rzRPvW1t0leadVazJ8=;
	b=46COoJbr8KnJAujD4rOcwXLojavwWNMRwKHieIV4NaT90wTyxyJ9eEUs5JEuUEjwbxKj
	 J8v0hlrGufEsPgWNzIuAMX/Fk21OQgLS0ap/XrfG4w4g2+VH870lYKyUiPwgBGyrtYaNH
	 n/n58+SdTn09J51T0udxjglH/uIqHP49PTUovcffL5GPEK1CSuTMY8U9Hja1wQGviOF9Y
	 JacdBNNPW0viQF/OOx8j1R/3BVMcsEpjyQOmvjr666GFKj/7se8BIKwsbTB6v0jlgNYEs
	 DuqpAjDsgyu5tcdRE0jZLdDD1DY/aADnpGdo/giOhDdXHVUNsFWy4PzDVZ1aNnvkOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9kvRMbA;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42003606A324
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42003606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9kvRMbA
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f715bcb8fcso17730725ad.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108996; x=1798713796; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=klqHlvXoXofmmZ5aQJNj6RB32rzRPvW1t0leadVazJ8=;
        b=k9kvRMbAtG8zAeNizrCd7IMe5RqWFeOWzigBR1p3ePug5Gxh7nHX+QAMhjSkRenP/4
         DHZtrURAbzQLA99c3yOF20uVqyzUxipj9mDhy+tbHU9WJg/fDl3wtl+YeiZUjunkzGYQ
         WNijm+eliRuHqkqHtZTtS9GBCJYmJpQtmH3E67wbTXMVzuDaDCGWsWv3uad7ywPxnKf4
         cPIcsPs5eK2XW8Xi2gg7D3sMsQxaTg6DmRX3VU0LegqYk3maHHp2avwMGrogZ30K0hB9
         7HKmIbYOxbfvt2n+x3Qg+2O0WVFwghJpjfZzPjThNH8nguB7MqkleCR6r4jJ/dzhC1N3
         ueEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108996; x=1798713796;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=klqHlvXoXofmmZ5aQJNj6RB32rzRPvW1t0leadVazJ8=;
        b=y4GjxAqcsbKjwjnfDVY7V1vdsS3KM3ZKkREWC6u7LQmLMYbGo8wkd+4WvYuH5D1HUV
         O2+/sVj44d+CUv5NBwUAUn5xnQ4hmMWBMqM0KBmlmkcaH4LOpjK1+tt4Mhp0OvzFrI1y
         iHaQjGOAeZB9buevPCaFpLnfJGpKAIXfZ5wiACZzCHgiTXjqkTloE8zsnut17iNrVw4J
         eihmR+vw4jAxxZs7LWMkKSUtPN5MamN9a5epu9ptLaeg1k814YkZglK11UjgjZwLgfib
         m6x545PTXEuxm2RbcnQEQvtr/vopGUQERy9J3ys0Z0Ru+sEkwOnCCg4yB5gM0/1Tm81m
         8wlw==
X-Gm-Message-State: AB4q+uG+bdhbonXw97j2e3474rwqLGDPYHW0IxLHITE830obIePBqTQu
	AkZulmEuTC8e7pHtGfRLIBtUmoN1NRmZqXoyJOVh8dISuGFsPS3BHCmbON8Cmkj1
X-Gm-Gg: AZFdTZdvRyXU5JUSSzqh+HFN2uIIQ7rT+YD698Q1XUycu0dHDSh+oMbRRqPE0pYQj9q
	aqdP4P1Ur9tN5mx0NfgiGbtEbeEBK/Guy2jEJoAEK9C3aNXOSNKIAG1UrHBx9GVfBPHE8BRIemW
	th7bOuOmhimTpIPiTY7juUawPQSgABdKMqxeJUj2y16fvQTLSbkkcYNGVoVt5wknmFvZpQrLdyA
	d22iHat0BEDUfGTTBXMG1UThk3GgX488jOxYaoZOVVm8Oiium6053MKg1OZphbIay6OVf9aw2mR
	WCYF1mUy4CY4tBfXE1gSr44xQZijnl1GFEQeaae9WzTFX3q1Gp0/QHhiBGRUUUY1jXmvt+sACKW
	Hvlubxb921xwlUpe9IceYOMcM+RET5Y0fuq2xbqVPzy7OUHGQeuulFeY03xsoCMVVtoVUsFmWP2
	pKAlZwrgGLKw++hZlbcAgHXKxdWoqTMBY0+OcNJqNMA9cNIBLOVtfSHbcsZWEbqWzg9DJxtLjCS
	avPg35kINJ1p87KdYvtZQKTNcZCMTsqgXbJkf+y32nY89xHt2YcqrWH3T6Ur5eDNicprKB1Yrnl
	DyiThFEBCvGlmb/B1AvvrQCDZUikdYffpAUZLSobUjyt1n9DCFBi4Ys=
X-Received: by 2002:a17:902:fc46:b0:2f7:66ef:ed6b with SMTP id d9443c01a7336-2f7722e754amr69982485ad.9.1798108995657;
        Thu, 24 Dec 2026 02:43:15 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm106459165ad.70.2026.12.24.02.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:14 -0800 (PST)
Message-Id: <892ba88f26482f3900b3a0c8007d2a80d04f32bc.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:59 +0000
Subject: [PATCH v13 13/13] worktree remove: let --delete-merged take --force
 twice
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

"git worktree remove --delete-merged" keeps a locked worktree however
often --force is given. Removing one worktree by path does accept
--force twice for that, so someone whose locked worktrees have all
landed has to remove each of them by path.

Let --force given twice remove a locked worktree with --delete-merged
and --delete-integrated too:

    $ git worktree remove --force --delete-merged origin
    Skipping 'topic' (worktree '/src/proj-topic' is locked)
    $ git worktree remove --force --force --delete-merged origin
    Removed worktree '/src/proj-topic'.
    Deleted branch topic (was 1a2b3c4).

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-worktree.adoc |  8 ++++----
 branch.c                        |  3 ++-
 branch.h                        |  4 +++-
 builtin/worktree.c              |  2 ++
 t/t3200-branch.sh               | 31 +++++++++++++++++++++++++++++++
 5 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 2c88a54f33..49de9671d1 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -219,10 +219,10 @@ To remove a locked worktree, specify `--force` twice.
 +
 A worktree with modified or untracked files and a worktree with submodules
 are kept, and so is their branch, unless `--force` is given. A locked
-worktree is kept. So are the main worktree, the worktree the command runs
-in and a worktree in the middle of a rebase or bisect. The reason is
-printed for each of them. Files that are ignored by Git, such as build
-output, are deleted with the worktree.
+worktree is kept unless `--force` is given twice. The main worktree, the
+worktree the command runs in and a worktree in the middle of a rebase or
+bisect are always kept. The reason is printed for each of them. Files that
+are ignored by Git, such as build output, are deleted with the worktree.
 
 `-d`::
 `--detach`::
diff --git a/branch.c b/branch.c
index c4c71c16b3..36ddb230a9 100644
--- a/branch.c
+++ b/branch.c
@@ -1607,7 +1607,8 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 static bool worktree_blocks_removal(struct worktree *wt, unsigned int flags,
 				    struct strbuf *reason)
 {
-	if (worktree_lock_reason(wt)) {
+	if (!(flags & DELETE_BRANCH_FORCE_LOCKED_WORKTREES) &&
+	    worktree_lock_reason(wt)) {
 		strbuf_addf(reason, _("worktree '%s' is locked"), wt->path);
 		return true;
 	}
diff --git a/branch.h b/branch.h
index 91842087ac..d2d2262603 100644
--- a/branch.h
+++ b/branch.h
@@ -177,6 +177,7 @@ enum delete_branch_flags {
 	DELETE_BRANCH_INTEGRATED = (1 << 5),
 	DELETE_BRANCH_REMOVE_WORKTREES = (1 << 6),
 	DELETE_BRANCH_FORCE_WORKTREES = (1 << 7),
+	DELETE_BRANCH_FORCE_LOCKED_WORKTREES = (1 << 8),
 };
 
 /*
@@ -207,7 +208,8 @@ int delete_branches(int argc, const char **argv, int kinds,
  *
  * With DELETE_BRANCH_REMOVE_WORKTREES, only look at branches that are checked
  * out in a worktree, and remove that worktree together with the branch. A
- * branch is kept if its worktree is locked. It is also kept if its worktree
+ * branch is kept if its worktree is locked, unless
+ * DELETE_BRANCH_FORCE_LOCKED_WORKTREES is set. It is also kept if its worktree
  * is unclean or has submodules, unless DELETE_BRANCH_FORCE_WORKTREES is set.
  *
  * Returns 0 on success, or 1 if any of the branches could not be deleted.
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 36bd87a3fa..8b4cd9fb78 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -1400,6 +1400,8 @@ static int remove_worktree(int ac, const char **av, const char *prefix,
 		flags |= DELETE_BRANCH_QUIET;
 	if (force)
 		flags |= DELETE_BRANCH_FORCE_WORKTREES;
+	if (force > 1)
+		flags |= DELETE_BRANCH_FORCE_LOCKED_WORKTREES;
 	if (dry_run)
 		flags |= DELETE_BRANCH_DRY_RUN;
 
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index c2d3ca928f..8c3afc8e49 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2879,6 +2879,37 @@ test_expect_success 'worktree remove --force --delete-merged removes an unclean
 	)
 '
 
+test_expect_success 'worktree remove --delete-merged removes a locked worktree with --force twice' '
+	test_when_finished "rm -rf locked-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch locked &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add --lock ../locked-wt locked &&
+		locked_wt=$(git -C ../locked-wt rev-parse --show-toplevel) &&
+		locked=$(git rev-parse --short locked) &&
+
+		git worktree remove --force --delete-merged origin/next >actual 2>&1 &&
+
+		echo "Skipping ${SQ}locked${SQ} (worktree ${SQ}$locked_wt${SQ} is locked)" >expect &&
+		test_cmp expect actual &&
+		test_path_is_dir ../locked-wt &&
+
+		git worktree remove --force --force --delete-merged origin/next >actual 2>&1 &&
+
+		cat >expect <<-EOF &&
+		Removed worktree ${SQ}$locked_wt${SQ}.
+		Deleted branch locked (was $locked).
+		EOF
+		test_cmp expect actual &&
+		test_path_is_missing ../locked-wt &&
+		check_branches <<-\EOF
+		main
+		EOF
+	)
+'
+
 test_expect_success 'worktree remove --delete-merged does not take a worktree' '
 	test_expect_code 129 git -C forked worktree remove --delete-merged origin wt
 '
-- 
gitgitgadget
