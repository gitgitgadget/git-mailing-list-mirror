Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521676;
	b=FH6NhlLW7C7yDjEKiW64c+No3OZmVpxd87ahM/hKVKitlWSjY9gy8VG3Z+uIsm24wX8Z
	 QYJyA6ftfcejdpNSIpJMK+KZmzME3EScY+xUzzSgoepC0e7a7OFpTZIn7Y82HzjrkdVQr
	 4aTfdzxou0i8kUv8kaiAC4ASpNeB5N0aEzsfXUTw3lhQMMRFFgArvlmDfJwMoBAYd5kTz
	 Qbn3oTSpbtn1+0g5JYw2usKo9VV5Cv23AB3jnIuT58amH3nQQEPvWIBqHAaYPkyaLQ/DF
	 LYdy2bu+DXkpf1G6TkadEIv1QDNJ2g/yDBEIYobVz8DAiAWGZB0QDsUGYATyVHwY0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=C2ojCJmNUwcAwigcSvXImGrcVhCYaIAmdT+1xf8fAY4=;
	b=LAD6Qn5nkeV6+VM7VFBC2TVxdVxC4YonPt1MY11J5NbtobU0HtH8xBsla2hxCBLsEs0d
	 CyYFz4pI/uixa1dqb1gu1ptBGjQ0rvy+BPzW994rkpMST+4o1vnheSKRSAktuTI9im6iN
	 noyatbZ2giONKuu+ocnQI8mLB80uhI7V9BOT6pSpICtkAkJ6okqqIU9tzPxpyfp9j3bhU
	 yqAO7IwemT1Xx8oPK94RhGctffggvQ81jNTuiuYXoXjFMY62+dO43FTY0Zmo3QHLrMOwA
	 rUC8QhB4ivLJ7kZwT8XP3eiXoOO3yWsTdG+QaNNu6Fpq/z2vWxvijAjB6B+RWXhH4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6wwRj8b;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D173606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D173606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6wwRj8b
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4e4a4d77e5bso832075b6e.0
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521675; x=1798126475; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2ojCJmNUwcAwigcSvXImGrcVhCYaIAmdT+1xf8fAY4=;
        b=N6wwRj8bldkVMoKkq6IM8Ofp/lvuot/8zTTvJqHKxtiNvcY9r33FKyUnalhtd674Pa
         fVWHGSBm4HYFPFyYPMZ6nz3lOXPmsiFSC/CPH4sehonmBJU0xuTdX8MYPF6pYlKAGld2
         5fl7JIDjOCuRpK4jKZIK0OUK/7xqyXOJxdRDLMTNggVn0ZqnzQd2zByiucPrLZrENc8Z
         nJPZJneyatyB0Yw5eeJ2JiJWSPlrkej3sztPabDQb6QCaq6hFFdcDtD8tGIH+tK+ffW9
         UeS3+htJwH/1FZt58xUvm3cIhLUVSdIh7t8Zn/VFlWA5m/Qi1ig5LUAy0kE2nWsvISYN
         PGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521675; x=1798126475;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2ojCJmNUwcAwigcSvXImGrcVhCYaIAmdT+1xf8fAY4=;
        b=Qcq0HNGCYKIqnDDBqQKp4XFEgHJBB4TCRkfc9QKQWI4x41pppMgr5Bx0Co23/Q4jBW
         ob0lBRnSSbpVkQtDmhZL8n4HGMezKs4id8vQv0ns1c99FhMOw3Uezi1e0du534O6r68h
         DPdZ9tWMif17Nu6z+VLnArTBbbn4cT2LSaFQduqt+8SrtZusBucimpEbiqUlR8kWeFkc
         0NXWx/aXhpYBX0Z2R0cCdHYp5RYp+0KE4W7thsNeWi33twpOwhdDqUIN1e5J4v0yrP1p
         0z1D60CxHaxos669kz3qDqViiBVLdv+MprMNMdFqO1Qebpfvd2efHtJm4tRyg/3NuhVW
         8MBA==
X-Gm-Message-State: AB4q+uGWv+6uXIQrbxrVl6izce5EKRneErgP3kGL5Y7zHOR1FGeDaiBb
	vkmpn8yF1E16baaMvUXl3FnYfaJEFbcRicYyOcwiMfrCi9pFuP7lJOYrJBp/hF9m
X-Gm-Gg: AZFdTZdpNwBZ3tegCEIlQnwBTIFyhX+SuHwm3brLdGHOQqpK/1nWPqTJo3Ah/LYAQNx
	BNeJCh/4fU20jM2bMjQPNaUzZeBHNZkyR+RlC5VyPd2AEsvHxjpooBrB79Bhl3k/CYoer4dwu/l
	rT5CDVUNz1qPy7fZNRqFCEHE4jpkHVNA1OLhKCPYQRsGGxWu+4oJuTP1bfb1t8dmdG5QQ+SYYTP
	JdRGN7irwsa7qrH5GiqbeUNf3MEZJBZdXwOcq77s3hXgW3SvCc5GvHcV0ruP8UcIv4vOcNOOzXh
	pFJhBr/jVcpvxmhKrltadd1prS8gB2BtgIDp4tEB3xpqGZ1WpbkJn1kgcMkWAxxGbLyKZR3oBF0
	DxABp8ceQRg8FlOG0J5StRPggbP7k4Y/l10e348ONBrJ/Xgb82ToHDpIVuH3Xx58tlAo93u9Gcp
	SfOtGJ8OeVKj5d1aBudxhSA8U4B3y3OkLGrpc6BYOnnfP4Sx1BMQ0eY48WwO927VnWIzrGfk1uZ
	NG7OHC4ffsQjI56f2Mld15bLdwA2syE4UhvrFQUqqY3wWJouAuNba+C/VKJoXENh5fKGzkzgNZC
	VqEtw9yDwDwXkDT9ymVLf0/icL2IfE8dAt0KLWaFgrJcpsxOmyQFsQ==
X-Received: by 2002:a05:6808:c101:b0:521:561a:8e8c with SMTP id 5614622812f47-5825393270amr1976876b6e.33.1797521674969;
        Thu, 17 Dec 2026 07:34:34 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50dbecbdbd7sm648763fac.7.2026.12.17.07.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:34 -0800 (PST)
Message-Id: <5c2bcc2cfb8238ebc90f3ac296ef97d2419ee1d2.1797521669.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:26 +0000
Subject: [PATCH v4 2/5] worktree repair: centralize inferred backlink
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
index 939e623625..3dd9155592 100644
--- a/worktree.c
+++ b/worktree.c
@@ -841,6 +841,7 @@ void repair_worktree_at_path(struct repository *repo,
 	struct strbuf gitdir = STRBUF_INIT;
 	struct strbuf olddotgit = STRBUF_INIT;
 	struct strbuf contents = STRBUF_INIT;
+	const char *dotgit_contents = NULL;
 	const char *repair = NULL;
 	int err;
 
@@ -856,43 +857,13 @@ void repair_worktree_at_path(struct repository *repo,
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
@@ -900,23 +871,41 @@ void repair_worktree_at_path(struct repository *repo,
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

