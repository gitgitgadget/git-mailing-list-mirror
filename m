Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108985;
	b=FWT56oyUX85AS9KhQDN9tBD2w76tFHxtTdJFQL5U0QvuGAl15qVkdXlvlNnmyUlSKyaa
	 66JGvwQMUHcmEjK++XyrPrvajsThp6YOPnAj60+iJBEglFJxeU6vhb5mFqS2ZMOmduLZk
	 BydWHkcrFYJ0ywV2wbGtvgDiK2sXmUKFqfSXL7Ofcz9fhW2v9yOPreg13ejea2/piGT85
	 5cdIPFZiT2Osix/NBc0DXrIBPVXfeV9kkEqnGa30tnOeNVGgRnG7x989n5ZUOLVuAu4rB
	 NbzbPNgNMWwSpKr838ioNPYH7e/WbvOfLZKHDiWoFnXHDTfRIEdrmf83FkhCPhssW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=CzNgTF1Ye6LSqpSBJlJGdtSKgm5j5n6bfX8DJyG3PqI=;
	b=Ta+vjxGk3gnWXqaySrr/6NloUFHULqJSAWlM5/xOyTfUqIHUiLZlOiwnUQlY6pTN8qQ3
	 Gm5Kd/lZr9dLyGI9bb8IiGa/ONpLaFEY7h28Rghp7v26Zr4dtsqsaPTCkaEf1KlJGfqoW
	 sNLh7UB+skDmsvSaEzr2xQ1oj7finFxxv7zm2IpXBRMsVyNQSSA7RR78nKrLTqwmWAhTt
	 F2KCk7KFOLAoSOgWjWVBOe+3ldeRJhPGZrOxE+x3929EIjdJscFtNEsIZMWZXgmGznNNd
	 q/QPESfryzUq0N28pGbk83UQqYUTdSlAvNA53z8JhpP12WQu0O3cjvMqq22skmQp1jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqPbuPSr;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE59606A69B
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE59606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqPbuPSr
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso1293353a91.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108984; x=1798713784; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CzNgTF1Ye6LSqpSBJlJGdtSKgm5j5n6bfX8DJyG3PqI=;
        b=MqPbuPSrynOpQX9Ovu3j1pQpM7beO1OxOOPExW+kPrZL6hDkuj9dlQO7aJnrhxZkaz
         noUGZDnOnWXbwwOI488eI68XJ0aciXbwn5T9XMCqQ3IaiVWBpwI/b/DN6+7wxRq9HOQN
         Yu7OSkF5OBrGG3KNFfjxqgVXaHvj+4O2o3WKT16+xRGojpBObRfuvDFsaHyfXsdPYnIQ
         PneTsZtHEovYspmQhh91qs7mqfi9eXW8lEQfh+1QEpTCtESSvwW8lw512Ext/PH6ZD7d
         QOaWZXHnwo/cPD1Lj1+fA4TPqkpHmTS49wAzgSwTTxAqypyDKShenhNZok7YJyIVUxs4
         c9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108984; x=1798713784;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzNgTF1Ye6LSqpSBJlJGdtSKgm5j5n6bfX8DJyG3PqI=;
        b=2YyL40Ao5GiXlLKNZlGJZfPF857OYI5nDnud5PFfESTzZRnkP+45dzVlA94q2dFXBi
         FxL6V/w8xFfnYUed+eAQBkSI8Am9uYP2GKX44UJPjuvOwm7s7O2aytJnRxPi6RwqYA9V
         0xTcPGFz15jZHVZ6rjuld3H6HOg9oHA0eRsqtN7+BNiad5sZ/03CmVC/rj9nTSxh1WjB
         9db3GWoLjG840lfK4TbQZY4GCv7dhwz2lBElBFUyruf/8+k9gmcQSZDCI6Xxv5S6RTwK
         ZPadI2yiYMYle2VTHtBc7SNUv3zZz0OkqkQaD3yqpBEvaIbco0x3iN51yFwjTCrfsX5x
         fcWA==
X-Gm-Message-State: AB4q+uH/LlHCINxKPudI4WyAjA31fF90cJqs2Fyy69M5TJBl6MbN+2nx
	tMCKMCD99UBuvqCN09Vwr2CEgk9HsKuYBCmAGhmkOSbxqpuJQfk4EUTXze/2h2af
X-Gm-Gg: AZFdTZeeTEeWxzyJ9Lj3Agf9fWNXED22Fovm6d1PFft3l2eAWgpR4wGZtlXS4Nfoa1S
	rrs944bgT7zWTc0s3IgSNd8DukUfCHN/Sie6WUsn0ANzWr7k3P/ya3zu+Zn8F6ik/q2z9Cv/gi8
	9+3aMr0FG88V9ixdVLp58wnoMMoCSDa/BjjBRJb9iMDlaE3Ge89p4iF6/cB4XGYaMG1vkpNDvsF
	jXawP5+Zql3DbRpSrhgPB4bttNbualS3Mf2ovbEJSqJEWqZivAXTTUiQeX1KC8zTMM7oE0mse/u
	rYNArftTO3Lu6zgafjfJUKnjC+O4PIm0nPtIwtVz+aDJaYzcBPE+vQWvauTw2E/tIAEZiT5rvF6
	91EMsNoXYM/Hom1w7YKrz1no34KEB7Xar7S24D+GlqVI16wSnH5z2JAyuW7AgekbVbpaaZ1ngWB
	6QFhx1hKdYtDf2yahm4oT2mqcLwqnBk9syHqozHO4xLPRDoiVDd68xONO03nN5bCxgGzymDm8Yu
	WcFtb8TfY5G8ErEraO7KLlyzTtnJzVT2nCvCy6O+LZxivWxknwYqgmKU8+gtcT/vmJLR20Dxifx
	z8yE+zchmQCCaDpzZpgj3Fy1ncFotl45ZlXIc3PP7OzcqEw1tSvAO4g=
X-Received: by 2002:a17:90b:562f:b0:3bb:7f33:58e3 with SMTP id 98e67ed59e1d1-3bbbb48237bmr6780479a91.40.1798108983811;
        Thu, 24 Dec 2026 02:43:03 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm13006535b3a.39.2026.12.24.02.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:03 -0800 (PST)
Message-Id: <8328821072696d7862ec8005aa60d11ac5f2639a.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:49 +0000
Subject: [PATCH v13 03/13] branch: let delete_branches() name where a branch
 landed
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

A later commit lets "git branch" delete branches whose commits are not
in their upstream but whose changes are, such as after a squash merge.
Their tips are not reachable from the upstream, so the merge check in
delete_branches() would refuse to delete them, and the output should
say where their changes went.

Let delete_branches() take a map from branch names to the upstream
commit where each branch landed. A branch in the map skips the merge
check and is reported as

    Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).

No caller passes a map yet, so there is no change in behavior.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 branch.c         | 56 ++++++++++++++++++++++++++++++++----------------
 branch.h         |  7 +++++-
 builtin/branch.c |  2 +-
 3 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/branch.c b/branch.c
index b8ac74a0ce..82bcf9a1b4 100644
--- a/branch.c
+++ b/branch.c
@@ -1010,7 +1010,7 @@ static void delete_branch_config(const char *branchname)
 }
 
 int delete_branches(int argc, const char **argv, int kinds,
-		    unsigned int flags)
+		    unsigned int flags, struct strmap *landed_commits)
 {
 	struct commit *head_rev = NULL;
 	struct object_id head_oid, oid;
@@ -1025,6 +1025,20 @@ int delete_branches(int argc, const char **argv, int kinds,
 	struct string_list_item *item;
 	int branch_name_pos;
 	const char *fmt_remotes = "refs/remotes/%s";
+	static const char *const msg_templates[2][3] = {
+		{
+			N_("Would delete branch %s (was %s, landed as %s).\n"),
+			N_("Would delete remote-tracking branch %s (was %s).\n"),
+			N_("Would delete branch %s (was %s).\n"),
+		},
+		{
+			N_("Deleted branch %s (was %s, landed as %s).\n"),
+			N_("Deleted remote-tracking branch %s (was %s).\n"),
+			N_("Deleted branch %s (was %s).\n"),
+		},
+	};
+	bool dry_run = flags & DELETE_BRANCH_DRY_RUN;
+	const char *const *use_msg = msg_templates[!dry_run];
 
 	switch (kinds) {
 	case FILTER_REFS_REMOTES:
@@ -1109,6 +1123,8 @@ int delete_branches(int argc, const char **argv, int kinds,
 		}
 
 		if (!(ref_flags & (REF_ISSYMREF|REF_ISBROKEN)) &&
+		    !(landed_commits &&
+		      strmap_contains(landed_commits, bname.buf)) &&
 		    check_branch_commit(bname.buf, name, &oid, head_rev, kinds,
 					flags)) {
 			if (!(flags & DELETE_BRANCH_SKIP_UNMERGED))
@@ -1125,28 +1141,32 @@ int delete_branches(int argc, const char **argv, int kinds,
 		free(target);
 	}
 
-	if (!(flags & DELETE_BRANCH_DRY_RUN) &&
+	if (!dry_run &&
 	    refs_delete_refs(get_main_ref_store(the_repository), NULL, &refs_to_delete, REF_NO_DEREF))
 		ret = 1;
 
 	for_each_string_list_item(item, &refs_to_delete) {
 		char *describe_ref = item->util;
 		char *name = item->string;
-		if (flags & DELETE_BRANCH_DRY_RUN) {
-			if (!(flags & DELETE_BRANCH_QUIET))
-				printf(remote_branch
-					? _("Would delete remote-tracking branch %s (was %s).\n")
-					: _("Would delete branch %s (was %s).\n"),
-					name + branch_name_pos, describe_ref);
-		} else if (!refs_ref_exists(get_main_ref_store(the_repository), name)) {
-			char *refname = name + branch_name_pos;
-			if (!(flags & DELETE_BRANCH_QUIET))
-				printf(remote_branch
-					? _("Deleted remote-tracking branch %s (was %s).\n")
-					: _("Deleted branch %s (was %s).\n"),
-					name + branch_name_pos, describe_ref);
-
-			delete_branch_config(refname);
+		char *refname = name + branch_name_pos;
+		struct commit *landed = landed_commits ?
+			strmap_get(landed_commits, refname) : NULL;
+
+		if (dry_run ||
+		    !refs_ref_exists(get_main_ref_store(the_repository), name)) {
+			if (flags & DELETE_BRANCH_QUIET)
+				;
+			else if (landed)
+				printf(_(use_msg[0]), refname, describe_ref,
+				       repo_find_unique_abbrev(the_repository,
+							       &landed->object.oid,
+							       DEFAULT_ABBREV));
+			else if (remote_branch)
+				printf(_(use_msg[1]), refname, describe_ref);
+			else
+				printf(_(use_msg[2]), refname, describe_ref);
+			if (!dry_run)
+				delete_branch_config(refname);
 		}
 		free(describe_ref);
 	}
@@ -1342,7 +1362,7 @@ int delete_merged_branches(const struct strvec *upstreams,
 				      FILTER_REFS_BRANCHES,
 				      DELETE_BRANCH_SKIP_UNMERGED |
 				      DELETE_BRANCH_NO_HEAD_FALLBACK |
-				      flags);
+				      flags, NULL);
 
 	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
 		clear_deleted_upstreams(&protected_branch_names,
diff --git a/branch.h b/branch.h
index e9e584e2b9..5ac7efdaaa 100644
--- a/branch.h
+++ b/branch.h
@@ -3,6 +3,7 @@
 
 struct repository;
 struct strbuf;
+struct strmap;
 struct strvec;
 
 enum branch_track {
@@ -180,10 +181,14 @@ enum delete_branch_flags {
  * branches (FILTER_REFS_BRANCHES) or remote-tracking ones
  * (FILTER_REFS_REMOTES). 'flags' is a combination of delete_branch_flags.
  *
+ * 'landed_commits' maps the name of a branch whose changes are already
+ * upstream to the commit they landed as. Such a branch is deleted even if it
+ * is not merged. It can be NULL.
+ *
  * Returns 0 on success, or 1 if any of the branches could not be deleted.
  */
 int delete_branches(int argc, const char **argv, int kinds,
-		    unsigned int flags);
+		    unsigned int flags, struct strmap *landed_commits);
 
 /*
  * Delete the local branches that are merged to their upstream, for the
diff --git a/builtin/branch.c b/builtin/branch.c
index e64d9d7a8a..ff1d92451f 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -689,7 +689,7 @@ int cmd_branch(int argc,
 			die(_("branch name required"));
 		ret = delete_branches(argc, argv, filter.kind,
 				      (delete > 1 ? DELETE_BRANCH_FORCE : 0) |
-				      (quiet ? DELETE_BRANCH_QUIET : 0));
+				      (quiet ? DELETE_BRANCH_QUIET : 0), NULL);
 		goto out;
 	} else if (delete_merged.nr) {
 		ret = delete_merged_branches(&delete_merged, argv,
-- 
gitgitgadget

