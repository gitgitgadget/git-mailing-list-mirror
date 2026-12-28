Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430758;
	b=D8I80gx93GCO3MTWe6gYppGshGMsle+bzZ2eoD7YtYWrfIKntU3V9tiylJ+GOjg5MzvA
	 2Lg6H/srpdMt1dCx9hxoz6hNbCFxRzTp5j84A8B7xkWUmaALclwTgLtu8M7yxZb7YZqb3
	 K/jIfHIUn/FdgvvtJj+bKogs3ejzLMXTgbpApPtL0+StAMITc6fpbp4bJxS4R8a1HEDuW
	 hc7kXViUKHt3qXfNfb6cc83sovTKp4JN+ubAohDRLQVz4XNKR1gWas67NiPIYZMlPR11p
	 7VwO1SlPw+zu3DMG1zzTwQ76mRs2YKI5+5kCDS7crUUKLUT3FLG9dxAHsbgE1MVQewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=GAvVb5rjxbWJYHXe9J5/jd4uxi671dWNJkN10X+ddg4=;
	b=q8UpxN3/pRHR71kx58FvjtExbTWxS95K5wQgh+ztRqX5Z76swHv5cO1Zvv1lVgaUFJpR
	 +40/hUNZOsEQ7d/fn+oUvCrXbZBse49/9HRcWXIIj0M9w73ldZ4wVFsB2zirVp3Uq+Rt0
	 259dQIxvFWTMIElEYSkrnjG4VgOOJ5HLnsEzTuvfgfxHnCB7dcoNM2hBdzhHulF7X/djW
	 POt50aOHhvqspPe90GgGpyAi/TlUxtFQHln+PC4k7vJMv26cL0MsC3Kjs9ADZzC4s7xX0
	 Ud1rVQ7TQ62S6BlOips75Tv4pzyGNb80R7YfsBdYIVpzK5Lj5IJOzke5jQnVnRpYsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLjiypil;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89DA606A692
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89DA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLjiypil
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2699153b3a.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430757; x=1799035557; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAvVb5rjxbWJYHXe9J5/jd4uxi671dWNJkN10X+ddg4=;
        b=hLjiypilXFIgogJIqLAsY9gMXmOVxnm8pC5fCFLiNG/siUszjNPsYjKIc7L395rAW4
         ZoR2AU6wxeKv7/mNbfNrc+48vR88CJofewQBFrpv8MhQqSBIRzpe4YRvbvJrW/PvSpyd
         fwNmlwBJoGiqr0fR/AlAZFBMSkEw6ZgTZCUisny6ff8zG01rRBOpbuoeACK/QYyzVUff
         7mX2Nq3uzaz5RD/dwNiNke/cXfs/46KL2+G4cubKtNCJ3udTwyOXVwjEioQLA8qgEhw1
         lB3ehaNKJQg7tWTPkYQ9KwqebG474YCQR6krkuGcfnBuHa3qMygJWLkjR6dVonJgV3v0
         uY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430757; x=1799035557;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAvVb5rjxbWJYHXe9J5/jd4uxi671dWNJkN10X+ddg4=;
        b=h9oLpggfkK3rfvaBleHHKAeGO99+LLtxj90ZParOWIAQtrbeUiUKt/3AM0BOhjntoT
         PsqosgXdLDqy0VZ1ZTCGnijbR/2xXrV3IqvI+cOIqkgB+urBdsr+5MPeY3Z9T8i8lGWX
         Yu92INKPbJGCNqPx+RN1DnlImpkp1+atY83/GBLwBloPx07NHPoaMgDtKWZLG7oWQCw1
         KH1P1cgX66+yTZ0x4Xnd+psXNIEupQuQKvI5hadlHQRMRZJTD51snfMkiZU1kn65KrGv
         YsZNqgmIeSQ238KJOLS48UioPVgo4JlahUAwmd4Ih2ScePGz0Et8ef4RCO+ONYDPjZh4
         j5/A==
X-Gm-Message-State: AB4q+uGjAiP6z4xXt37ghzJztdr2sb/4w05XVdaqBIGZ1vVJr9d9pBhi
	/fn2fPv0QDUf06t2u6vbKppMaj3A7C2l4w8ppnCkd40VCrZLS4+kyBbipCbjSjIO
X-Gm-Gg: AZFdTZctd2rt6GWc0UL6pFzu8thzvQTKEmhbv6cLREJFGEvrlMJNMhu+K6m/E8isXUP
	WenidSmDyeCemYpxwo5d34ICe0JEWjzIFFEyWoM5/OrVOUXwPckhCOIG9aCmS5XfDmzE0Ze/OO1
	rNb3tgTA5Ke/5XIzIUutalmFcyHzV+9j2zEbs0wDQVLXJHL7jl2eTul7B9mNORlCj947BuuSUU3
	z1BdRW2JYclI4M+S5OClTgJ4aBiAdSuC4UOYUUCo6xfxF1E3aSVIAosKwh7C7sNQM2T/ttKkOAE
	6AmGiSL8MVTHyLvo16nq2wnvah33LK6AIdPgithg5fFPNBuWX8m3DuSPEsTOXE/bzCJW7ViNU+f
	q3rc4Bqep32ibNTEhIPYP1L4X7EHkZ8vo3G3YcpGeRHI9J+wDL9aubEyIuHCW37hbm3QUiA3WXu
	TKFcKQbrsnrEwQMThuj+7uF5jqszSI0gAbJncO1gkRDvBEsC6sMJ/JBj1x2f4OZw22XL45oacM7
	2YefldohNK0O3SYhFZsEJWGJqdam0+ETuBuk7HNd0E0l2OuXGzIMD9bCZBHQHkk46fFXgRJH4qX
	4fIstcn1KR9GLKV07fBHUb87azPIB6V3+81U9ezySZARRvkJdNQtuUkDhC8/qpuuaEcrIpaN0A=
	=
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10131443a91.23.1798430756999;
        Sun, 27 Dec 2026 20:05:56 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm5312688a91.6.2026.12.27.20.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:56 -0800 (PST)
Message-Id: <d5f40396d04a4b3a2b60adedc3496072ae921b63.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:48 +0000
Subject: [PATCH v5 2/7] worktree repair: align .git file handling with
 repair_gitfile()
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

Use read_gitfile_raw() instead of read_gitfile_gently() in
repair_worktree_at_path(), moving path resolution and repository
validation to the caller. This makes .git file handling consistent
with repair_gitfile() and avoids using the non-reentrant
read_gitfile_gently().

A subsequent commit will update infer_backlink() to use
read_gitfile_raw() as well.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 worktree.c | 40 ++++++++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/worktree.c b/worktree.c
index f1cb0bbf90..4470dc5f99 100644
--- a/worktree.c
+++ b/worktree.c
@@ -892,7 +892,7 @@ void repair_worktree_at_path(struct repository *repo,
 	struct strbuf inferred_backlink = STRBUF_INIT;
 	struct strbuf gitdir = STRBUF_INIT;
 	struct strbuf olddotgit = STRBUF_INIT;
-	char *dotgit_contents = NULL;
+	struct strbuf contents = STRBUF_INIT;
 	const char *repair = NULL;
 	int err;
 
@@ -910,14 +910,26 @@ void repair_worktree_at_path(struct repository *repo,
 
 	infer_backlink(repo, dotgit.buf, &inferred_backlink);
 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
-	dotgit_contents = xstrdup_or_null(read_gitfile_gently(dotgit.buf, &err));
-	if (dotgit_contents) {
-		strbuf_addstr(&backlink, dotgit_contents);
-	} else if (err == READ_GITFILE_ERR_NOT_A_FILE ||
-			err == READ_GITFILE_ERR_IS_A_DIR) {
-		fn(1, dotgit.buf, _("unable to locate repository; .git is not a file"), cb_data);
+	err = read_gitfile_raw(&contents, dotgit.buf);
+	if (!err) {
+		const char *dotgit_contents = contents.buf;
+		if (is_absolute_path(dotgit_contents)) {
+			strbuf_addstr(&backlink, dotgit_contents);
+		} else {
+			strbuf_addbuf(&backlink, &dotgit);
+			strbuf_strip_suffix(&backlink, ".git");
+			strbuf_addstr(&backlink, dotgit_contents);
+			strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
+		}
+	}
+	if (err == READ_GITFILE_ERR_NOT_A_FILE ||
+	    err == READ_GITFILE_ERR_IS_A_DIR) {
+		fn(1, dotgit.buf,
+		   _("unable to locate repository; .git is not a file"),
+		   cb_data);
 		goto done;
-	} else if (err == READ_GITFILE_ERR_NOT_A_REPO) {
+	} else if (!err && !is_git_directory(backlink.buf)) {
+		strbuf_release(&backlink);
 		if (inferred_backlink.len) {
 			/*
 			 * Worktree's .git file does not point at a repository
@@ -928,11 +940,15 @@ void repair_worktree_at_path(struct repository *repo,
 			 */
 			strbuf_swap(&backlink, &inferred_backlink);
 		} else {
-			fn(1, dotgit.buf, _("unable to locate repository; .git file does not reference a repository"), cb_data);
+			fn(1, dotgit.buf,
+			   _("unable to locate repository; .git file does not reference a repository"),
+			   cb_data);
 			goto done;
 		}
-	} else {
-		fn(1, dotgit.buf, _("unable to locate repository; .git file broken"), cb_data);
+	} else if (err) {
+		fn(1, dotgit.buf,
+		   _("unable to locate repository; .git file broken"),
+		   cb_data);
 		goto done;
 	}
 
@@ -980,12 +996,12 @@ void repair_worktree_at_path(struct repository *repo,
 					 fn, cb_data);
 	}
 done:
-	free(dotgit_contents);
 	strbuf_release(&olddotgit);
 	strbuf_release(&backlink);
 	strbuf_release(&inferred_backlink);
 	strbuf_release(&gitdir);
 	strbuf_release(&dotgit);
+	strbuf_release(&contents);
 }
 
 int should_prune_worktree(struct repository *repo,
-- 
gitgitgadget

