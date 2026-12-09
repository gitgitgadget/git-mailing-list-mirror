Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840639;
	b=xsH/TW3+Q+ewbmqDLX1qpCGjdlRMZBQsxQh3ebJlwBmcJozw23eR3yN3QcqnfQSeouNB
	 1MBLWQRVgsc41n9oexmOXK9caENsR9UkTw1d8dLvse1s0vTVPu1h3Gst8Rn5/OQSlS9di
	 AnbKe7kABW8hi0mPJ16Xg9ZX4jSfPAoMhB8lpjKhLKz20uOsXuMfVbETOI0WGIG2Mi17r
	 gV5+Hm7quCBboF2r3DwDzPcfv6fij+nlwaJfzYXFu53x/m6sBMCFVpvSZk4bpZC/LrqSm
	 2q5sSrYxM9VXxinfz3WCEOnMfXJcox8XY3G3smTfkUKh0CEpbhKASZ1AVbtRfofRnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/Fi9NK7FpFJOswg/EZzY8cc+Wj1qF5WH6ZHl5xBjpQ=;
	b=gZ3fb6IpX1Vkb8kZR0pWIaQ21ift0ydZ93K7y0rjfrd0E/fvakm8+ys9BuP+A0Lq0NcN
	 2CM9v75dzWAqTOyttckKred2hSeaMnjGVFAbJCytmasvysn+2RfvXJwpXUjFxQyiG4vRv
	 6UYEyNIDfPkQ/LBb+EQRyRFnaMUNXVtrHYDuDYGLd77kKJGspcSEZzk6nOIV3TzXzQFlq
	 odF0Iw2EM6mC/wRrs2KH1t1M5DGpXac8v4f6Wqo9tmQBQBP1gieho8YWZDB/3GvIjqwD3
	 qwUpUGECL9IZlsRrs/Fk4ApqTVEctkJpZFKGqoGi9xjyZppITgTKhsjG7qV3C+LESzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFxepmDk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25D5606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFxepmDk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so2880156eec.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840638; x=1797445438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/Fi9NK7FpFJOswg/EZzY8cc+Wj1qF5WH6ZHl5xBjpQ=;
        b=XFxepmDk0ZXjH1IwQ8L4wK2/LGQCaL4ZeGUcR8Jteo/2dU+mjJSSRSzunN9yttrPFu
         2xkW3U3gGGCWepf8ij2hXTzAVn7hqU4GOw0h9ImCP1INGDkechNORSEUIl55B82VbA5g
         GOm0Y7nbKeR22ZwhZ3xfZZV1M1zwFek6nHhX/b2dl8D1ijXkiYHTVd8JRB30EGMvoT0C
         VtzV+HejCNjKR1AC4QoDTRWWIXIa4gb40sarrZdTSVFMoAqvbl0+PxJEOlog9EbROySS
         323RjM2jB+nXhucqb2xAvgzg1pFOQwdLKEMIg9fAPUVzu6s5qPoSJWMmj7WLRrjX0BiD
         Vv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840638; x=1797445438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/Fi9NK7FpFJOswg/EZzY8cc+Wj1qF5WH6ZHl5xBjpQ=;
        b=tdqsPtMh98jLFQXlv876KD62HMbQWEEQQuP/70r6ARS6i2ho++kFb00ad0UmzJyV8T
         0jMZYw703ENbjJj3Jkx9noauizGJZZrrgWWLgO1/ju+ajb7VhSrDYHpREuTcMwy5F0J0
         aIZJUE4q2ygYJNEhiRV/O7D3O5tiF3FfQ+QjaWiRdQn9Vcxm1WsCn5XIR+b+rttXTqwN
         XtbRiUEECYPyfnHvirhGCuoPHoASt2BNQsOT91J6YK/W/quRvxPHjqZjQrH9geTKj4wk
         MMMOfvzeSHMJNbmI8qW1gLg1FUsv9+0aGTOayPNPP6boBIFelpI92HquUHONekgt7WmU
         Itcw==
X-Gm-Message-State: AB4q+uGleIImOeiY9Fw2DTTgX7bhH6Bi8mAYdXOlfQzHWYhDG6Ent2kP
	l4eQVBADIaPNdO2OyH7fwr3abXRaKW9AxHm2SFplyLRyqKys8IR8eB2uSjeKwxoPTPQ=
X-Gm-Gg: AZFdTZcjPBV1emnepj0zwYOI73snLRw8y8XAvMeo7mTmNjT3kg7dWuJ/BPgshUnBGxa
	G7bWI3iPWp0CoudIWE0nrkQhdLGwPAaJAes5wGKQ3oh8tue0Ht5y/5ZScw+1IfHXWSNZtVCi8fb
	DAEHc3J04gGvXF7vHXvC9m6uHrqwmkvA5t4KZ/SxLyKC89GufXoSL+8ca+0O2djbIkr2yIZzkq/
	YMF14ZZKhacVIRTbct8QAmR9nRDeydKR49l886/YSz9X9Oq9LR3C//b8BcMwihyvZCYfMvKsd9i
	GEzIECN/CdALYdttDRHy/yHsO8HQrcQtv6eEN1v/wu1RYPjWWrWSOzF8n6sqYwFimB4TRiYh82q
	wUCTd2lcx6h9XjQPtuATG+BJylW6zUzv93BrXSBxr2PrV0dGJeyA8Ic//K+WvnBhrTUIgL1SLbN
	0njWdqwWU2SpFhgFC3KbsNV0RLoZC6aoddcfkLrOM3SL0xj8SBIYm1mneLVoH7+o3jCL0Vzl3wW
	aWaoYRfn8zQfcKHzWClm4Kj68WQiqdAmHtAJvcRlqMZOYATQ94cVcyZf6H8tfwbzM15VSIqG8c2
	7My+Q44okIXgdUKVZik4m2vwvco6Ip5nOILUlvOPYwcAbgwLLAFtM0wK9w7J3ONGs1pcHnV45E4
	lDVhkAazo0DNJbg==
X-Received: by 2002:a05:7301:514a:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389bc3a77f2mr3599272eec.34.1796840637837;
        Wed, 09 Dec 2026 10:23:57 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.23.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:23:57 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 2/5] revision: report errors from reading refs for --all and friends
Date: Wed,  9 Dec 2026 10:23:38 -0800
Message-Id: <20261209182341.50308-3-amanganapathy@gmail.com>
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

handle_refs() goes through the refs for --all, --branches, --tags,
--remotes and --bisect, but ignores the iterator's return value. The
pattern options like --glob and --branches=<pattern> ignore it too.
So when the refs can't be read, for example because a reftable table is
corrupt, the command carries on as if the repository had no refs.
"git rev-list --all" prints nothing and exits 0.

Return the iterator's result from handle_refs() and report an error in
handle_revision_pseudo_opt() when reading refs fails.

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 revision.c                 | 54 +++++++++++++++++++++++---------------
 t/t0610-reftable-basics.sh | 19 ++++++++++++++
 2 files changed, 52 insertions(+), 21 deletions(-)

diff --git a/revision.c b/revision.c
index 4c35a8d4c9..c8bf2ea64a 100644
--- a/revision.c
+++ b/revision.c
@@ -1652,19 +1652,19 @@ static void init_all_refs_cb(struct all_refs_cb *cb, struct rev_info *revs,
 	cb->wt = NULL;
 }
 
-static void handle_refs(struct ref_store *refs,
-			struct rev_info *revs, unsigned flags,
-			int (*for_each)(struct ref_store *, refs_for_each_cb, void *))
+static int handle_refs(struct ref_store *refs,
+		       struct rev_info *revs, unsigned flags,
+		       int (*for_each)(struct ref_store *, refs_for_each_cb, void *))
 {
 	struct all_refs_cb cb;
 
 	if (!refs) {
 		/* this could happen with uninitialized submodules */
-		return;
+		return 0;
 	}
 
 	init_all_refs_cb(&cb, revs, flags);
-	for_each(refs, handle_one_ref, &cb);
+	return for_each(refs, handle_one_ref, &cb);
 }
 
 static void handle_one_reflog_commit(struct object_id *oid, void *cb_data)
@@ -2847,8 +2847,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 	 * register it in the list at the top of handle_revision_opt.
 	 */
 	if (!strcmp(arg, "--all")) {
-		handle_refs(refs, revs, *flags, refs_for_each_ref);
-		handle_refs(refs, revs, *flags, refs_head_ref);
+		if (handle_refs(refs, revs, *flags, refs_for_each_ref) < 0 ||
+		    handle_refs(refs, revs, *flags, refs_head_ref) < 0)
+			return error(_("could not read references"));
 		if (!revs->single_worktree) {
 			struct all_refs_cb cb;
 
@@ -2860,25 +2861,32 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 		if (revs->ref_excludes.hidden_refs_configured)
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--branches");
-		handle_refs(refs, revs, *flags, refs_for_each_branch_ref);
+		if (handle_refs(refs, revs, *flags,
+				refs_for_each_branch_ref) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (!strcmp(arg, "--bisect")) {
 		read_bisect_terms(&term_bad, &term_good);
-		handle_refs(refs, revs, *flags, for_each_bad_bisect_ref);
-		handle_refs(refs, revs, *flags ^ (UNINTERESTING | BOTTOM),
-			    for_each_good_bisect_ref);
+		if (handle_refs(refs, revs, *flags,
+				for_each_bad_bisect_ref) < 0 ||
+		    handle_refs(refs, revs, *flags ^ (UNINTERESTING | BOTTOM),
+				for_each_good_bisect_ref) < 0)
+			return error(_("could not read references"));
 		revs->bisect = 1;
 	} else if (!strcmp(arg, "--tags")) {
 		if (revs->ref_excludes.hidden_refs_configured)
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--tags");
-		handle_refs(refs, revs, *flags, refs_for_each_tag_ref);
+		if (handle_refs(refs, revs, *flags, refs_for_each_tag_ref) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (!strcmp(arg, "--remotes")) {
 		if (revs->ref_excludes.hidden_refs_configured)
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--remotes");
-		handle_refs(refs, revs, *flags, refs_for_each_remote_ref);
+		if (handle_refs(refs, revs, *flags,
+				refs_for_each_remote_ref) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if ((argcount = parse_long_opt("glob", argv, &optarg))) {
 		struct refs_for_each_ref_options opts = {
@@ -2886,8 +2894,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 		};
 		struct all_refs_cb cb;
 		init_all_refs_cb(&cb, revs, *flags);
-		refs_for_each_ref_ext(get_main_ref_store(the_repository),
-				      handle_one_ref, &cb, &opts);
+		if (refs_for_each_ref_ext(get_main_ref_store(the_repository),
+					  handle_one_ref, &cb, &opts) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 		return argcount;
 	} else if ((argcount = parse_long_opt("exclude", argv, &optarg))) {
@@ -2907,8 +2916,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--branches");
 		init_all_refs_cb(&cb, revs, *flags);
-		refs_for_each_ref_ext(get_main_ref_store(the_repository),
-				      handle_one_ref, &cb, &opts);
+		if (refs_for_each_ref_ext(get_main_ref_store(the_repository),
+					  handle_one_ref, &cb, &opts) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (skip_prefix(arg, "--tags=", &optarg)) {
 		struct refs_for_each_ref_options opts = {
@@ -2921,8 +2931,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--tags");
 		init_all_refs_cb(&cb, revs, *flags);
-		refs_for_each_ref_ext(get_main_ref_store(the_repository),
-				      handle_one_ref, &cb, &opts);
+		if (refs_for_each_ref_ext(get_main_ref_store(the_repository),
+					  handle_one_ref, &cb, &opts) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (skip_prefix(arg, "--remotes=", &optarg)) {
 		struct refs_for_each_ref_options opts = {
@@ -2935,8 +2946,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
 			return error(_("options '%s' and '%s' cannot be used together"),
 				     "--exclude-hidden", "--remotes");
 		init_all_refs_cb(&cb, revs, *flags);
-		refs_for_each_ref_ext(get_main_ref_store(the_repository),
-				      handle_one_ref, &cb, &opts);
+		if (refs_for_each_ref_ext(get_main_ref_store(the_repository),
+					  handle_one_ref, &cb, &opts) < 0)
+			return error(_("could not read references"));
 		clear_ref_exclusions(&revs->ref_excludes);
 	} else if (!strcmp(arg, "--reflog")) {
 		add_reflogs_to_pending(revs, *flags);
diff --git a/t/t0610-reftable-basics.sh b/t/t0610-reftable-basics.sh
index 01a0310762..5ffd00c078 100755
--- a/t/t0610-reftable-basics.sh
+++ b/t/t0610-reftable-basics.sh
@@ -213,6 +213,25 @@ test_expect_success 'ref transaction: corrupted tables cause failure' '
 	)
 '
 
+test_expect_success 'rev-list: corrupted tables cause failure' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit file1 &&
+		for f in .git/reftable/*.ref
+		do
+			test-tool truncate "$f" 0 || return 1
+		done &&
+		for opt in --all --branches --tags --remotes \
+			--branches=main --glob=refs/heads/*
+		do
+			test_must_fail git rev-list $opt 2>err &&
+			test_grep "could not read references" err || return 1
+		done
+	)
+'
+
 test_expect_success 'ref transaction: corrupted tables.list cause failure' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
-- 
2.39.5 (Apple Git-154)

