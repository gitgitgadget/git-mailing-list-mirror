Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430757;
	b=Lv3dWy8m6H86kDQuCi9+3u+1nPoDuRUMctT6iLc6R0ZeePRuGkxOuxewUzVRYO2M7d7m
	 BnK8pDh8Nc3pHW0x24yniVksYQaKdAfwrNRSY5bWsa48j5NMuadNzIMPbqWf8nQmtN0xJ
	 6K2mfWhIRuN6eJXfsfzzQOVnrmZrRs060SFU6Xrhz2o4N7fxK+/IzUKzoiBMBHn/3H7Aa
	 ANgZXCW1+mxNSEX2Jw+ZB6mxJZILl9W3TOdpcnFHzaBjpni2lbRlsl5TmiYVHRJpJv5hv
	 kaLcVIr3dXqIeagUig93nmgWm+b9oaBpQRn0CKLsx1gqC5vY4MPXj88dsI4c09sLoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PdAEbi4YRT3FqsKKaObVnjsFeUrR7vWLfrq5wu0Brdc=;
	b=S+Rb0NY8bFAFiP3HxkfbS9P5psJOjM6uuZdTKP4nPXpr17eISJu/xA7q2Zj0eb2kz4Of
	 Px6qhJT4kRpMhPtlY214I3JKkTe90KxquVS1u5fRToV9tWWg8pasZ4GJSra5RmmYtQSsi
	 fnphNCts7iJDA4wEYyaIsBd53Z4eTlGK9DmLgaQ/DqyszEyizvzUbkhwEly6g/rs1kMjJ
	 ah5WBI6xjVQ3iPY9a+VuCyKAMr9LMs19cec5pg7+NBLUQPYiwxkAvAHIabfUcszjVvEjh
	 TS/W/pCnDZ5OqCS2W1/JjHqVoe0jlxCVxrBka5awzhnr9j3dFp1XMjCu/WoTJ7hlz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaWnIC1c;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8812606A684
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8812606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaWnIC1c
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so2767472a12.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430756; x=1799035556; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PdAEbi4YRT3FqsKKaObVnjsFeUrR7vWLfrq5wu0Brdc=;
        b=IaWnIC1cD49yy4DEDDi1LLTV60zVGlykGmAeB7NqhW5aX14PwjRuNGTKoRvwHNfCn4
         0OnJap/RXkkigNhjXtKD4XLTzKc/h+p3BS0tnkqBVbSY/z6bSk4Is8ojpkDMXH2Nn4wi
         TnUwrpB2hbpNmj+0t225IvmQabFe17inQ24oKojooNy1bAml3S8WxBDOA3uLFZPpHapw
         Or6NTYAHe37A7LNgOvdvYgbZ6lWCe+yL8b20TkOAusdlq/S2HrK6AwzAqlLWYWNlqXpS
         yNUrS+NenJIkda2t/kfDJZafEwwTxz9P45u5IjDBajYIrJP3CXLP202lL8tXXQ0C1qG/
         LbVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430756; x=1799035556;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdAEbi4YRT3FqsKKaObVnjsFeUrR7vWLfrq5wu0Brdc=;
        b=MT+N8cCPO1L3+KkWkJY93Nz1iJ3q5/vhZlWeYqzK/UdU3fjffWotr5D5gq4uoSWXAm
         lio4NcJOe1m3bS1DnLzXlsgilh0WdhWEITGi9bF3gTSlehuIgBNfpQv4fIAipUHHusYX
         bdbEoPPhPC9/vGwyrS20UbyRLfy+Tswdd3GLvPnzxdHKTMgwAW67LMU5dHBx+Zzsp+BF
         YDaPTFnn2c+1OGd4Qpd6EfNsVJEyJx1ReTs6dPlQCWSoc1SmJcab+8u1GOZBQZCcLG69
         FlPRy8xUzb/GZmSJYR29kb1V+zDUHCCvQ0qpeTBb4V9vuvXeWdXtx44JN8PCbo7vJsmK
         nCYQ==
X-Gm-Message-State: AB4q+uE4OnuHbTYGz4fbxTOg5svlaKSCAy9v40ccE8gr3arXX3CTbLuL
	ZH7g2AEuqj4+afv3BXhav71XJcjDTvo4+sWIr3U4F43yxIwzJFF1pJ/dlQYUacEs
X-Gm-Gg: AZFdTZd3jryEZDkRvwaB62eR6/2Fo47/XgmzP0JTaKVKPnTKRRe78Jlf3GYibzhy/lc
	QylINcuad9FV7WliRrBqmseWKR5Maa9JgYik/YV5u+XGRNKFMQM5iO1do9DJx9TE3GsukJZXXGl
	xqBboPHBnGCRu7SEXBZIpLjBxB5T/T8YdkBWHFvd2j5Q3RCt9KMMC3H749m0wKyIx7zP5vYVFYl
	KTLfiDIgiFU7cWNt2D50fmJAAk1BpPNX37IP1ZMZIAX464go4/EPAOP//h1KCdKiNMfODZ2VkCf
	sGT63Np2TwpKC27962A5SyNDoH9NvOU0PymH4gOevg/cvNPFZq+m7LqvXKUL3jHM6vlXWTXxXdH
	AZmb8pPxdI/Y6ijTEd+mE0ZiM7r+Oj9pkt3NiyrXFRjEOyQifm+JW4xeuAbGrNPNU2ix1wpPuj3
	qlC+y3Tfj0zgdpkhuQGOWEj6DQ/3VEBA6x2hH7i93MzrSDMMRZTTCU1NN8x5OhzIGoEacagtjT8
	FmDyXuw8uutT5vHC8b7s2z5g+Cb/RWyRYpDacv9TAJ79lKZLnMYQODxRRLw8FaUIHCV9pmb+uR2
	tuUHdApKWpc+7ki7C3mxAuB53fyV1EjaMCwBS470sUZQLaavKw2U
X-Received: by 2002:a17:90b:2f87:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3bbbb481990mr11067872a91.17.1798430755771;
        Sun, 27 Dec 2026 20:05:55 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm4404097a91.4.2026.12.27.20.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:55 -0800 (PST)
Message-Id: <74ed5cd2b2bd41244d9642f532d6cb82d4319512.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:47 +0000
Subject: [PATCH v5 1/7] worktree repair: avoid leaving duplicate gitdir
 entries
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
Cc: Eric Sunshine <sunshine@sunshineco.com>,
    Caleb White <cdwhite3@pm.me>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

When 'git worktree repair <path>' repairs a gitdir file, it may cause
multiple worktree entries to point to the same .git file. Then,
running 'git worktree prune' could remove the administrative directory
that the .git file should point to.

Remove duplicate gitdir files after repairing a worktree. This also
prevents repair_worktrees() from overwriting the .git file due to
duplicate entries.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 t/t2406-worktree-repair.sh | 18 +++++++++++++
 worktree.c                 | 54 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 72 insertions(+)

diff --git a/t/t2406-worktree-repair.sh b/t/t2406-worktree-repair.sh
index d4e53d492b..9f70e4cd8c 100755
--- a/t/t2406-worktree-repair.sh
+++ b/t/t2406-worktree-repair.sh
@@ -89,6 +89,24 @@ test_expect_success 'repair .git file from bare.git' '
 	test_cmp expect actual
 '
 
+test_expect_success 'repair does not leave duplicate gitdir entry' '
+	test_when_finished "rm -rf wt1 wt2 && git worktree prune" &&
+	git worktree add --detach wt1 &&
+	git worktree add --detach wt2 &&
+	rm -rf wt1 &&
+	mv wt2 wt1 &&
+	git worktree repair wt1 2>err &&
+	test_grep "gitdir incorrect" err &&
+	echo "$(pwd -P)/wt1/.git" >expect &&
+	test_cmp expect .git/worktrees/wt2/gitdir &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/wt2" >expect &&
+	test_cmp expect wt1/.git &&
+	test_path_is_dir .git/worktrees/wt1 &&
+	test_path_is_missing .git/worktrees/wt1/gitdir &&
+	git worktree prune &&
+	test_path_is_dir .git/worktrees/wt2
+'
+
 test_expect_success 'invalid worktree path' '
 	test_must_fail git worktree repair /notvalid >out 2>err &&
 	test_must_be_empty out &&
diff --git a/worktree.c b/worktree.c
index 62b866c1a1..f1cb0bbf90 100644
--- a/worktree.c
+++ b/worktree.c
@@ -826,6 +826,58 @@ error:
 	return -1;
 }
 
+static void remove_duplicate_gitdirs(struct repository *repo,
+				     const char *path_,
+				     const char *backlink_to_keep,
+				     worktree_repair_fn fn, void *cb_data)
+{
+	struct worktree **worktrees = get_worktrees_internal(repo, 1);
+	struct worktree **wt = worktrees + 1; /* +1 skips main worktree */
+	char *path = real_pathdup(path_, 0);
+	struct strbuf wt_path = STRBUF_INIT;
+	struct string_list duplicates = STRING_LIST_INIT_DUP;
+	bool found_keep = false;
+
+	for (; *wt; wt++) {
+		if (!strbuf_realpath(&wt_path, (*wt)->path, 0))
+			continue;
+
+		if (!fspathcmp(path, wt_path.buf)) {
+			char *git_dir;
+			struct strbuf backlink = STRBUF_INIT;
+
+			git_dir = get_worktree_git_dir(*wt);
+			strbuf_realpath_forgiving(&backlink, git_dir, 0);
+			if (!fspathcmp(backlink_to_keep, backlink.buf))
+				found_keep = true;
+			else
+				string_list_append(&duplicates, backlink.buf);
+
+			strbuf_release(&backlink);
+			free(git_dir);
+		}
+	}
+
+	if (found_keep) {
+		struct string_list_item *item;
+		const char *repair = _("duplicate entry");
+		struct strbuf gitdir = STRBUF_INIT;
+
+		for_each_string_list_item(item, &duplicates) {
+			strbuf_reset(&gitdir);
+			strbuf_addf(&gitdir, "%s/gitdir", item->string);
+			fn(0, gitdir.buf, repair, cb_data);
+			unlink_or_warn(gitdir.buf);
+		}
+		strbuf_release(&gitdir);
+	}
+
+	string_list_clear(&duplicates, 0);
+	free_worktrees(worktrees);
+	free(path);
+	strbuf_release(&wt_path);
+}
+
 /*
  * Repair <repo>/worktrees/<id>/gitdir if missing, corrupt, or not pointing at
  * the worktree's path.
@@ -924,6 +976,8 @@ void repair_worktree_at_path(struct repository *repo,
 		fn(0, gitdir.buf, repair, cb_data);
 		write_worktree_linking_files(repo, dotgit.buf,
 					     gitdir.buf, use_relative_paths);
+		remove_duplicate_gitdirs(repo, path, backlink.buf,
+					 fn, cb_data);
 	}
 done:
 	free(dotgit_contents);
-- 
gitgitgadget

