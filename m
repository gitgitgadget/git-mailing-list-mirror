Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430759;
	b=ezuAcXCEwG1KnY8wPXyswMXcLjRqqGUMt0iyzvc/xh7dU/4tbKEQ0GE2Ts5+eQYncrAA
	 r5RobI1jmHUCigAkzsvoXZbsTXoa2djfeza1RKRMZC+/UOUBJsgQCRTaO6Oha5ibfXQAV
	 MIQT/rQddKgm6o3Xd/9wj+FOMCbtuDV3derJ2U0xXZOSbUMuTEKrDtfLjgUQfG1yxDvwD
	 fRfkcxdvfRgUiPzayls3KDYbnQH2uaHs/8LqcjTQx2772BLUCvDOLGLHdmYQsMtH3o0OV
	 LX7tlQe80c6Y4+NAzE9hcv8gHTRezsJpQROTvGqX0WSxwCLvJVuqUQAZ3M8oMGMWXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=sycSxYfMcOZxOMTm2FfjeNt4UyFPzC1QG+Z+P08D9e0=;
	b=xndtMI1fPiRbyOinv6fuZYKraFme3Hj4h5KoZyJ62MBrT/CedOIL0FXW7O59uCdO2igr
	 AxwYI3DZuj0mABoZDF87U+alui9TEm6FCfoRBiBsdu8ehUQFNTgHfdB3xQziNiU+8k3Bi
	 Hj6ulZd12k4r4NN4bl5M4ctoWY6BIuAtCXQIjAaKdFbd1roI0ZVnvMlHA7+0FupF9Xbl3
	 3yw789jiZ99cY/IpC2g7KfE730fbCi5I8FVOkn+qPfQBifuTWTxPF+NHp1D9DO5dCj+Fs
	 h+s6LtJPpEbklL8ZFWHHx932dgHxeuxYNC51D0ih5CGbwLIF5j/QomALRO36diWAG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7EhGHEF;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41EE606A698
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41EE606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7EhGHEF
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a86637fso25160675ad.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430758; x=1799035558; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sycSxYfMcOZxOMTm2FfjeNt4UyFPzC1QG+Z+P08D9e0=;
        b=q7EhGHEFCSnFvV5zHKeBP/2SPWYwF1vbjKETP1ZHxOBQpM45/ceHjHMIE47wytC9gW
         CZQxDc3W7V3bzRSRoapISYNSugcU+LfjjI18N9p88aFocgzXHJ58XG0TRxf7uqxWd7DR
         yw1rPz5IjAyv7MwHK0P/mLMRn/J4i2KMqx26Oq8e1dlGh8+XCWZtGtvj2pFDvFnTNetb
         6bLMccxuYmAnQnRvQ4KoLxgu8B8Euqcknc2a79ijF4yZdYxb5ZjHyzeR67nvxYFSqUHL
         ko+i/dL++2pBMIehPfmK86yOf+Bv6OalzkUaWo1yER0A2CgrtQ4BxmkerShsUcgzPnEs
         Pvww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430758; x=1799035558;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sycSxYfMcOZxOMTm2FfjeNt4UyFPzC1QG+Z+P08D9e0=;
        b=UzHOOwXzjbctp2VCDyHh3uytMnC4SBqKywC4ni8V9uxVch453KT4+oLeqCuEAekbV2
         DSMeE1yDIVC4wn3/pjdLqAansSU0a/DlAhF53qRQn71c8xTqfeDxEqRhA+5jh+/fMoO5
         JYxhvZ9rtQR7IPX7/5xpKqQERw1QW5n66+t2Z9E0QPsYN5gWjt7M62EFfljQZRn/ECae
         tcXjoot6zhmalepgd6toMdrnOAGxiWsC/v1GIKVeZDrcIZuXd8VesLBujSxYQcALYBld
         RMidDp7Ara/fiXlFmcx6Jn4kcV+aOMnffwiBpcmZZLf3YfnrCO738zt2YKgV68H+e3PY
         ifsQ==
X-Gm-Message-State: AB4q+uGu4EAMhTEcBHuOfvjo22bzweRhC9qjGrrU8DjtwZFiuh7SEZyh
	7XO9Dxsax2ZwpPS/aSFrVU1kEQtelmld+bmoxRZmYYewF7onZn+sp2hMj+qWqV3F
X-Gm-Gg: AZFdTZfbYzC6nnt5S2bsF/4wIxheuRe9/7Q/bFRCJ95hd4CyWr2mdjoEHswvK9CoT3c
	Yj9zHXQanKN4wWeApWCGvuqH2c4W6EtNS13tEL1QFp6WujCJEHdpTDt05Vd9L3Di5uWf31Y0xLc
	QCXYH5PMW7CtzabIWCrPhLHo35/l/RscCctkC/fmbydHjw9T5OjcRh0QCp5bza0JImVZ1smEEht
	r6kIuKK4AKzSGDz1PIS/fYF2A5sYsDmRwI7KBczgXb5+B9b427CFA2E4DhCqohW3Becqg+P0Ypk
	dQFx5oV79QFAt1UHa3Lc4vsK5mkxLiNh1q9BZKlEqWmG3SiMjHN30CJfoJk4ikMrKcxcm/V1VQN
	y79fD2RSP9uS5zZ/rdwyT+kxT6SsbnowD59i3KUdYoEvzpzHmtV9DJ7kGfPFiyji2nEYaaLTtxX
	McunIi7//t572Cbd4YZKzIyI2GrDi6X+WaUrJJx/dGpgqY/VtviffWU5lreo+EwmcBGmqxl4WnM
	DFsip7hIQ/iYlPJ5X86t24TvHUggSjKreSPgsPrUo3FBfjh++Ny2Io5OBcgDJ00n0wrCuZ5+QRL
	ThJbxONSXX4W7ZS3VC2ucbBTd44uTPuSNPb1LRiOSuJobO1wBgQY
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f7e33c77efmr59588875ad.32.1798430758128;
        Sun, 27 Dec 2026 20:05:58 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm132113405ad.51.2026.12.27.20.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:57 -0800 (PST)
Message-Id: <f53871989719e725c49b2201feaf69747dc8d043.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:49 +0000
Subject: [PATCH v5 3/7] worktree repair: centralize inferred backlink
 selection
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

Reorder the processing steps to centralize the logic for preferring
the inferred_backlink.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 worktree.c | 69 +++++++++++++++++++++++-------------------------------
 1 file changed, 29 insertions(+), 40 deletions(-)

diff --git a/worktree.c b/worktree.c
index 4470dc5f99..8f8d485fc3 100644
--- a/worktree.c
+++ b/worktree.c
@@ -893,6 +893,7 @@ void repair_worktree_at_path(struct repository *repo,
 	struct strbuf gitdir = STRBUF_INIT;
 	struct strbuf olddotgit = STRBUF_INIT;
 	struct strbuf contents = STRBUF_INIT;
+	const char *dotgit_contents = NULL;
 	const char *repair = NULL;
 	int err;
 
@@ -908,43 +909,13 @@ void repair_worktree_at_path(struct repository *repo,
 		goto done;
 	}
 
-	infer_backlink(repo, dotgit.buf, &inferred_backlink);
-	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
 	err = read_gitfile_raw(&contents, dotgit.buf);
-	if (!err) {
-		const char *dotgit_contents = contents.buf;
-		if (is_absolute_path(dotgit_contents)) {
-			strbuf_addstr(&backlink, dotgit_contents);
-		} else {
-			strbuf_addbuf(&backlink, &dotgit);
-			strbuf_strip_suffix(&backlink, ".git");
-			strbuf_addstr(&backlink, dotgit_contents);
-			strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
-		}
-	}
 	if (err == READ_GITFILE_ERR_NOT_A_FILE ||
 	    err == READ_GITFILE_ERR_IS_A_DIR) {
 		fn(1, dotgit.buf,
 		   _("unable to locate repository; .git is not a file"),
 		   cb_data);
 		goto done;
-	} else if (!err && !is_git_directory(backlink.buf)) {
-		strbuf_release(&backlink);
-		if (inferred_backlink.len) {
-			/*
-			 * Worktree's .git file does not point at a repository
-			 * but we found a .git/worktrees/<id> in this
-			 * repository with the same <id> as recorded in the
-			 * worktree's .git file so make the worktree point at
-			 * the discovered .git/worktrees/<id>.
-			 */
-			strbuf_swap(&backlink, &inferred_backlink);
-		} else {
-			fn(1, dotgit.buf,
-			   _("unable to locate repository; .git file does not reference a repository"),
-			   cb_data);
-			goto done;
-		}
 	} else if (err) {
 		fn(1, dotgit.buf,
 		   _("unable to locate repository; .git file broken"),
@@ -952,23 +923,41 @@ void repair_worktree_at_path(struct repository *repo,
 		goto done;
 	}
 
+	dotgit_contents = contents.buf;
+	infer_backlink(repo, dotgit.buf, &inferred_backlink);
+	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
+
+	if (is_absolute_path(dotgit_contents)) {
+		strbuf_addstr(&backlink, dotgit_contents);
+	} else {
+		strbuf_addbuf(&backlink, &dotgit);
+		strbuf_strip_suffix(&backlink, ".git");
+		strbuf_addstr(&backlink, dotgit_contents);
+		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
+	}
+
+	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
+		fn(1, dotgit.buf,
+		   _("unable to locate repository; .git file does not reference a repository"),
+		   cb_data);
+		goto done;
+	}
+
 	/*
 	 * If we got this far, either the worktree's .git file pointed at a
-	 * valid repository (i.e. read_gitfile_gently() returned success) or
+	 * valid repository (i.e. is_git_directory() returned true) or
 	 * the .git file did not point at a repository but we were able to
 	 * infer a suitable new value for the .git file by locating a
 	 * .git/worktrees/<id> in *this* repository corresponding to the <id>
 	 * recorded in the worktree's .git file.
 	 *
-	 * However, if, at this point, inferred_backlink is non-NULL (i.e. we
-	 * found a suitable .git/worktrees/<id> in *this* repository) *and* the
-	 * worktree's .git file points at a valid repository *and* those two
-	 * paths differ, then that indicates that the user probably *copied*
-	 * the main and linked worktrees to a new location as a unit rather
-	 * than *moving* them. Thus, the copied worktree's .git file actually
-	 * points at the .git/worktrees/<id> in the *original* repository, not
-	 * in the "copy" repository. In this case, point the "copy" worktree's
-	 * .git file at the "copy" repository.
+	 * Even if the worktree's .git file pointed at a valid repository,
+	 * it doesn't always mean that the backlink is correct. For example,
+	 * the user might have *copied* the main and linked worktrees to a
+	 * new location as a unit rather than *moving* them (the copied
+	 * worktree's .git file actually points at the .git/worktrees/<id>
+	 * in the *original* repository, not in the "copy" repository).
+	 * Therefore, we prioritize inferred_backlink over backlink.
 	 */
 	if (inferred_backlink.len && fspathcmp(backlink.buf, inferred_backlink.buf))
 		strbuf_swap(&backlink, &inferred_backlink);
-- 
gitgitgadget

