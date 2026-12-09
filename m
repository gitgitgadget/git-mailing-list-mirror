Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837351;
	b=gyYJBHnocbOYJlmvOfgwODTZA9/nWJcSPwSEcUyNQyQ3PTVfjuztV6GT1/XCdWSh6QdF
	 uz8JGFMPlQh1NpHsQmlKnTblMIs6XpvHjBLDBnJi+VzV6/LEEx/Gssfe7XKCE3/YpiKW4
	 noJDFGb7zee4IsuCojaXcVPmyxCFHVLiCi5Tm4vgDgU8lR6Y5ReVuZHBMgswq2f/Q2tvb
	 07Ju9t8ICNZPaPfD76XY+SEsha1yWCiEfoVBOEC/ilIIS7Edn3tD6oOqllcT4vFa0Xc1H
	 1fdMtPryvjg3mLyWrHq9qRx98SlQwSn6v+9a0A+okv7xdHF/s//rtisCigTNY/i++FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=tSI2UO/gkRCgj/ZQtNb/XzehA+fC8/Lp8N8nvS5yHBg=;
	b=032Cx4OW+3v8lC+TsTJyJyaqfK2rtsBuX/M/VLI5b6m6Bxk97av6wESifYXT8TLt3XmY
	 sykrAFU8o+jhHbVOudBnen5idJ87HbioEY+eyosiYL/gqwVz44aJE7QxpkLVwxNBWA1P6
	 RpVW6GOvZvv+4EzeCLSqebaA5aNEvJAu7dVOYt7ebhsDmSD8I2vhWrZs4mLTTv/P+5d+c
	 CO0Wduw1PVVoMv+W0Vh/F66K0Qh5DvimsoEivDpIPgFLNB2yShcxIZsJ8edFQsHEJDfeg
	 kLkJu+coMPw6/h0lNF/LFT/165+UiYdM63x7VrkertSSfgxkCI/rZR+EPnZjo5Vskuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeXBGDkH;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEEF606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeXBGDkH
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-85a5455bd3cso630965a34.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837350; x=1797442150; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tSI2UO/gkRCgj/ZQtNb/XzehA+fC8/Lp8N8nvS5yHBg=;
        b=ZeXBGDkHLih1/rlsUbJcm5XjwzOXwBxQvgqje8CGqnJoFDjwOYOFewP5AE2Dynysmd
         oiqeFqydVlN+pDS8KWm9xwbBQGhdBwXhWe59zjH2FfoWqaCrVfgh3pUjHactQ2/hTdDu
         PFICt+LDLJ/KAaCDyGHCvuXxQUFhaNF68sAoBa7OnmJReTs2r3khbp9s8Es/vFNGagOM
         1P43CboWKyrVDMKpcVpqAiolEVVX3uzbqJKL/ATj99IpFdNAIjQ9nfj8gTKPNviyBfIb
         xNCbf7fJDvQ3PLgU2yStHHxb61gtZ/T4i4yZ/0IkN1ZokcJsMYTSnO82FPZx5rGIUhFL
         cGaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837350; x=1797442150;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSI2UO/gkRCgj/ZQtNb/XzehA+fC8/Lp8N8nvS5yHBg=;
        b=p4882OTFO6kqxmkVIDpqcjhxi8sBlXO5pXqNdVDGElGpXx7+gi9CIG9/Kcm5zzG9Gh
         uTKsa1uAlePEPrKXwmx9IsemmxIQ71wyz7slmUIhYbbUrnaUF+rPdasQCNsXVmEcvAXm
         tjtQ6CBMK+ib3xCvGSOmFt8Iahoc1r22bvt66RIDtf2d/jaH820O1y8bXDEpA44xRlG7
         2AB9JQL/5v6tAo1XmAnUBR8m6++jXWxgvJFjAHFwhaVJAH7NhQ4se9TD+0UP45dD7fGC
         Dj/kVQWhY08jED4IKY+/xRKinL+9ueMrkxJ/ilJlYRZvgaCeZF+DFreF/aPqjbuz9FkP
         JWXQ==
X-Gm-Message-State: APuU4Z8Vu042SbjcxitFOAqoVmt+Tr7hyahCPcTwmqFVkiG+fQLcPwCJ
	PDW0l0eMt/lyoH2QeMwIzoddU2M1ceNKp4VKl+WSzWzoXOQHbSsQVobrwju5wg==
X-Gm-Gg: AZFdTZfeRo66Vn20Xw0V0wmgaG52SB80VlmkrRK2703KnuuqkEGNizrKci1bJK0/zKx
	qzgRkupcpc1cWKrABsuFDYcWX7YtAmEgE2mPH5+9Gk9Zvgu9eLVvRwC4Ys4IVfO5lB4mhJEqudA
	BPtpbHRp4sKSnGdS+PHaLDygKj+qFi7S/YAkvJkFdD+IdH1pLiouFuZF36PHWSK3bnhGfSJ2db3
	0+FXOIp6bDhw5MM6nNhX5FMOE0cAIb/j9X8/QYoN23rrDyGhIJSqrI55M7TDIi95m1BEwKyQLBV
	KAVEMg7N6DSFibQ+49c89zrwbio9/GIp/CpY+M0ryTmODyOh2Qb4Z+s7Kou2uXiMA8tr8NBJocV
	FM5XhgeZfqdPNvExCbLYQ6yqz2L86QUDXqYWdhCe3p09G0oq4UmM0+1xcSFIulMrXLogLpSvTNe
	z6zj3ZzXznINqrqu1vPFHg6kPHeNV324wPiYPKH6aAz2ogTNQOKlaZbFv/4Z29jkjU2I8lydncU
	wNc1WBs8nE4BDgMyLSHiLyc3Nj1imVkZUwlp+PruR+JtKSu5ApfhRYuJdwajpZjwAosekdbQ16l
	Hs19o+NCV3nihtLsr1ko/idNqN7fo0r6
X-Received: by 2002:a05:6830:44a4:b0:862:c3f1:633e with SMTP id 46e09a7af769-8643c0f5977mr2646922a34.1.1796837350315;
        Wed, 09 Dec 2026 09:29:10 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2806980a34.22.2026.12.09.09.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:09 -0800 (PST)
Message-Id: <15f47875023679137bf35031466706a5df72cea7.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:28:57 +0000
Subject: [PATCH v12 2/8] branch: let delete_branches() name where a branch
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
 builtin/branch.c | 58 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/builtin/branch.c b/builtin/branch.c
index 7ccb36364a..b7c3554b63 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -236,7 +236,7 @@ static void delete_branch_config(const char *branchname)
 }
 
 static int delete_branches(int argc, const char **argv, int kinds,
-			   unsigned int flags)
+			   unsigned int flags, struct strmap *landed_commits)
 {
 	struct commit *head_rev = NULL;
 	struct object_id oid;
@@ -251,6 +251,20 @@ static int delete_branches(int argc, const char **argv, int kinds,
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
@@ -334,6 +348,8 @@ static int delete_branches(int argc, const char **argv, int kinds,
 		}
 
 		if (!(ref_flags & (REF_ISSYMREF|REF_ISBROKEN)) &&
+		    !(landed_commits &&
+		      strmap_contains(landed_commits, bname.buf)) &&
 		    check_branch_commit(bname.buf, name, &oid, head_rev, kinds,
 					flags)) {
 			if (!(flags & DELETE_BRANCH_SKIP_UNMERGED))
@@ -350,28 +366,32 @@ static int delete_branches(int argc, const char **argv, int kinds,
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
@@ -902,7 +922,7 @@ static int delete_merged_branches(const struct strvec *upstreams,
 				      FILTER_REFS_BRANCHES,
 				      DELETE_BRANCH_SKIP_UNMERGED |
 				      DELETE_BRANCH_NO_HEAD_FALLBACK |
-				      flags);
+				      flags, NULL);
 
 	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
 		clear_deleted_upstreams(&protected_branch_names,
@@ -1142,7 +1162,7 @@ int cmd_branch(int argc,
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

