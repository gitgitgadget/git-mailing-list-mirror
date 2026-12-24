Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108990;
	b=gXo476K2HzvwfXEz51T+ERuR4PrNBAxhIp9vxCD7UBLysE21d02fl/rn/ea44/6TfyW0
	 jgpJ6d8glTxOoIfLpNTvx5DSMYU4256YuI97m09f7UjzVHxQaYFAx/3HgGtn0OhuGKXri
	 hEbOOLibiAzyoW1D0VdnclayfH16wMmHqW8y0QoeLVr5czjpf+foAnoLNzIYEfObX6r1E
	 sTtcVjGaIDZy2tQJFPl86H+b3rV5FJf5v49RbhGwnsvix7c+fUDnaa3bVkpPAi0SqsJzR
	 ruhsxi6v5xOza3R0uPgsAurF6LwhMma+EuAQl7XB7KGlsgmARr6xXEZ2rcKijbXJ1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=0+m3EapoM0Wkxk1NuDX8UYsGyLkBHe2oNwOh/Bv3GBs=;
	b=a+kGRkwN/GlLPTGUVHup8Wmtd+zmuijQZE9UnNju6h2WeTj5vPd3oZ2fA1qY4WFga7zQ
	 /qguJnbeQGLTzjQEngPcSkSJw2WSYf93cpTdk7+yAtkUDZcAq9zJ0LXzgZc7fIWqCqEIt
	 DPf7cl9ftW4znNwYlQrlt2pJoV8WBo5PpeMC54NdQjD8eiArgSYGBGu4jNxa3sS/lxMG6
	 tw3AIF6AEJoL3RXo7lBuZn4mUrklafQtDT6SZZ5JduNM62rjdZi68kfjBSTcjZKBYTfu9
	 jymCJc4mTizn9Kn/kWdQyV4oJWSwJFesfg4Mx6zFBjxA4vWYdA3gR06poj7S39InBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7eDgZbT;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0959606A339
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0959606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7eDgZbT
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1692311a91.1
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108989; x=1798713789; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0+m3EapoM0Wkxk1NuDX8UYsGyLkBHe2oNwOh/Bv3GBs=;
        b=H7eDgZbTiBPfZoY0UyhLWVC162fBmHPQmy7uJy1kEzSB1Sm6QlXrnAfg+/n9pAcTg3
         6/VGQtL66pSUSQEunbQK14qJFQh+V+QRAydzp+hOgGLVHFzJMGwET2nac5sggVRvp2Lp
         8AeVYta/gjXhso/OaESWaDSSmbc4Mt8n4ICUiiinR4AebtIMtaXwDQhNuPsCSmLvoxtV
         +Fs5ClQLuQg4rtJguD0iCaUwqNJwKLivbxQ6wjp77wmpIB5ZYBuC4fe8UBYsI/17XXaf
         oa6yX7Ey+kLoNMLgwxNHXwVoGfqMEYmzygW7eIpZP3MVs1Qz009imuCUtvsgizyQi5bl
         3zSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108989; x=1798713789;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+m3EapoM0Wkxk1NuDX8UYsGyLkBHe2oNwOh/Bv3GBs=;
        b=jNa501Kw2tC1Ca7mBJJxnpLkK2I4zQFABMs6fbAJd/Fq64BljV3GpOfkpCg5bpvTbU
         mFqXYmH+pGn5r8gKvf6oYc/91bpZOufTtFHWQvHDj7sKCdy3AnJDYWDOMTRQwpj0sHrH
         KuRr4L54aZEoNEt7xBN0731WJQ8MnERBUAd+6i6VoBllkvewyO03eLxqWZ8d1ZaQA79Q
         VZnBA+2dZAGeI1rq9dDHBeEQ0gjB+emry1Ul9ds9iixqyBGUp62rRoMI9N2BVcC8+gBl
         ixoq2VN/n7NIxL4Z/JzwbbVBZQs/AhnZ9m/2KzBKt4IAnJ2ahuYHj3YVi18Zs0YReLb1
         37LQ==
X-Gm-Message-State: AB4q+uG8EnOpi7quI3IgJSYlK2mu7EQ5TqOjd4K/vkZvkr0FBVG3Yxb+
	i1QCrjKa6rNDdaGeqf6gjym1RdMzAVNqjbN4BZ2Ai8cdeL29whajGIhrR7Ymiw==
X-Gm-Gg: AZFdTZfx62eoZ0VZ4JqVzk5Wy3NiGvFtNdKBcuwovkkpxp4/j+gA8MjexNdlFR0qhDp
	pNpQ20xxmr/VKLaAHhTCATlFOTGpPqMBEkUoDIJLZlLRo84svGnH1HouZPjkCvUF9vsrzcDh56c
	F11Sv5v/v3SR3i8gLNlcMyeA9SDuFLoYM84aZsjfkHwqim1uo89Bl6scLgXqxuHqUKEhE3pIF22
	gDcW67pmljIEcUiAPU/iYmvuTubPuM19tjNpveCmwQYrZYarAN1mTxUzo4VrGUyUNGoENy43CTx
	iKiaq3IVCA+cM7UxfvRD9uir93h0oCJ8b1gftNfHnWtrHv2bwudtoGp0jdLYKahYFl5uovgbt5v
	64BpyREZ2rHhBTYZWD0URC8Td5NvW80iSyI+DJeHtyEFCRbVGdI38p/aUN+5fnq8Q/UVsGeRzmn
	zDZjEkxftPCcTRKKibBnDuzwljInrk7GmBZWWzr98/FmeM7CcUzQJ+F7WiQkbXTx5wJy7rbAJF8
	Tm0rMrka9tPy2GWQ2DURTWqjsPS9zP/Q5jeWDXH87lmCzGlc5XP3DswizJ11Db15kLwTGKxmQcz
	NYUZVny351oRmYMmDI3vO8om13uvyGQRWTLFcxScB6wee5mSbNYoIXDC9heEW0hFLWiV+83JTDK
	P
X-Received: by 2002:a17:90b:55c8:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3bbbbbc902amr6857411a91.62.1798108989314;
        Thu, 24 Dec 2026 02:43:09 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm27939901a91.16.2026.12.24.02.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:08 -0800 (PST)
Message-Id: <63d11a5d4976a566bf6a4f3d5efbdf5845ebb9e1.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:54 +0000
Subject: [PATCH v13 08/13] branch: say which worktree keeps --delete-merged
 from deleting a branch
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

Someone who keeps one worktree per topic runs

    git branch --delete-merged origin

after their topics land, and most of the merged branches stay. Each
one is checked out in its worktree, and "git branch" leaves it alone
without saying so. A branch kept because branch.<name>.deleteMerged
is false is reported, so the silence makes it look as if the
checked out ones were not merged at all.

Report a merged branch that is checked out in the same way, naming
the worktree that has it:

    Skipping 'topic' (checked out in '/src/proj-topic')

Branches that are not merged are still skipped without a message, as
they would not be deleted anyway.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 branch.c          | 23 +++++++++++++++++++----
 t/t3200-branch.sh | 21 +++++++++++++++++++++
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/branch.c b/branch.c
index 62b3e6892e..aadeb2c0b6 100644
--- a/branch.c
+++ b/branch.c
@@ -1546,6 +1546,21 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 	return true;
 }
 
+static bool kept_by_worktree(const char *branch_name,
+			     unsigned int flags)
+{
+	char *refname = xstrfmt("refs/heads/%s", branch_name);
+	const char *path = branch_checked_out(refname);
+
+	free(refname);
+	if (!path)
+		return false;
+	if (!(flags & DELETE_BRANCH_QUIET))
+		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
+			branch_name, path);
+	return true;
+}
+
 int delete_merged_branches(const struct strvec *upstreams,
 			   const char **argv, unsigned int flags)
 {
@@ -1578,8 +1593,6 @@ int delete_merged_branches(const struct strvec *upstreams,
 
 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
 			BUG("filter returned non-branch ref '%s'", branch_refname);
-		if (branch_checked_out(branch_refname))
-			continue;
 
 		branch = branch_get(branch_name);
 		upstream_refname = branch_get_upstream(branch, NULL);
@@ -1609,7 +1622,8 @@ int delete_merged_branches(const struct strvec *upstreams,
 			continue;
 		}
 
-		if (!opted_out_of_delete_merged(&key, branch_name, flags))
+		if (!opted_out_of_delete_merged(&key, branch_name, flags) &&
+		    !kept_by_worktree(branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1618,7 +1632,8 @@ int delete_merged_branches(const struct strvec *upstreams,
 		const char *branch_name = searches[i].branch_name;
 
 		if (strmap_contains(&landed_commits, branch_name) &&
-		    !opted_out_of_delete_merged(&key, branch_name, flags))
+		    !opted_out_of_delete_merged(&key, branch_name, flags) &&
+		    !kept_by_worktree(branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index fc1048dc5e..dc53fc2148 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2661,6 +2661,27 @@ test_expect_success '--delete-integrated honours branch.<name>.deleteMerged=fals
 	)
 '
 
+test_expect_success '--delete-merged names the worktree that keeps a merged branch' '
+	test_when_finished "rm -rf merged-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch merged &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../merged-wt merged &&
+		merged_wt=$(git -C ../merged-wt rev-parse --show-toplevel) &&
+
+		git branch --delete-merged origin/next >actual 2>&1 &&
+
+		echo "Skipping ${SQ}merged${SQ} (checked out in ${SQ}$merged_wt${SQ})" >expect &&
+		test_cmp expect actual &&
+		check_branches <<-\EOF
+		main
+		merged
+		EOF
+	)
+'
+
 test_expect_success "branch -d still deletes a deleteMerged=false branch" '
 	setup_repo_for_delete_merged &&
 	create_merged_branch kept &&
-- 
gitgitgadget

