Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430761;
	b=XPau8yBGz1F4gqJiot3aSO+qJbYWwkDGQe38nNS7nioYwSa0od1GDshq5Z6a2lyaVBdY
	 ouaD/TD4TkUM+VJFbonHA6JarpYBqUiNQkSUCcyJU/ZgpWGivTvsrqKFg5KgHCsTj6vIq
	 ayy9H9TPNFs8rGnrrwfTYzNGnMeLZGzxy1QMUSEEhON5R4yKH6f0PyMq91NsgPkcSXGMX
	 O1vcXoFRwp//OJv24+udJOm6Ul4uxb6s44dvbHxxKs/NA5B3tv1DIOa/a/B9BvnHdp3l4
	 c3w7CGAcT/DQmSyCg8l98+7gkYv/l3Qfuj3Djapb7ncD0YdLRqpQi4MEuvCQf4t7Oqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=8Sq6AUnQQHIaRQrlKz042oEdjUIK35Hs0y9+VciECZY=;
	b=toMbmsVhjAzkM0UyldkgSWkJt6ZyUMAj5VnFr5GA7wokdNdNzTyNzxC0t1mgK8OMTMwy
	 0tIJo8Eu4aeMdgtU4FPKO15yFjNo/zzQWAhn2bqCGX9sg2BE8Mblmw42xtpmorVx1tjcd
	 uR59RuPPGMyENwQXXUxFI61rC6vtUvnuv6h5EMr2ZfeUNFhH5OVOnZpBrhk312Sk9gBxu
	 2Zt3SqY03h39gJ926rIJeo52lkprfhadkn2/OuVWPpYugW4dVI4v2rQCqVUe/DOAnm79e
	 hnCGvPuQ0tGFtwrcAM++02GumZ6f+5eLQe5mdbA6uVIzJAEd8QrpdOWipjx7ZTCERLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdXRWqK;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE1606A685
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCE1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdXRWqK
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2263996a91.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430760; x=1799035560; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Sq6AUnQQHIaRQrlKz042oEdjUIK35Hs0y9+VciECZY=;
        b=eMdXRWqKdpNEAU0xSMXQ6qsEHjErEUUX/52DHDN023prU0aURGN3l8+pAPIv+ovFmO
         u5xqUyvQjFS7PEip7lGveXRTk9XYe88bXuZH95NPDQ+sc5kSK6OPmAtdFAnz1f0wzO1e
         TxL8CNU48LxHDA7+xfuLusS1uKZbLjgfwL6C1nde736rQz+0TnzJ7LVjA+Ig1eWaLz52
         VmD2BxoeMLhEOUnVpsomjBjxi/wgSYfECZCmqRUZ9IkiFGx5dJ6ghA5IgWv7rr4AuBxR
         hRC7MTOGpwQZvKI1ZFPNFT+AblD/nlnwp2buGldQJSbGlrA1qlpde2gBCiPc8QotSWqn
         1Jvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430760; x=1799035560;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Sq6AUnQQHIaRQrlKz042oEdjUIK35Hs0y9+VciECZY=;
        b=Kdnj/5Dj1mayojVkZy+smpblXWO19WGikK7XZNMNol4osOF5V0+64TpD8ajEHt/gG8
         uHjksBlJdjN3NbQ+k23ZhijMS0LI8iALhMlHqqLlVI793KycEfrAJJ0E8r+Zwy8XzmMo
         GEbnofSN/pI8JUnGXLqCzUuHcPZZUyav6ktKEbGYm3wBQHjzC6Y1IsmigWusZkBQF+CI
         DUFCC9NmXB8OPiHUPHk71m7vkao6NNv6t18+xzos1cioRtJSFvFhDur3dDbzgwEpJ4ny
         d2ghgWK9uBN0p0HkbDP0O1AHnevL6YVZ5EY/EHrMVG62wR+cBBZsfNNJWIKGbnx+Uibs
         /63A==
X-Gm-Message-State: AB4q+uGR/bNBHbiPbXsa6x7QatodD6j2SjI7klaKqp9G5rjwzfOLPhmQ
	mH7LbdDeR45fVWqbDLejX2e29kqt9uTPi+vZegQiNNne+l6k2DusK1QwM6ce7pRV
X-Gm-Gg: AZFdTZfsmHayKo/ozdSW7aFmuDBVnToVxrBZ93vISce3AjNbWhCxCzUbUzUxyzHFYta
	NbFADKZrBK6P7jgX/JE+60bgSWmsTTY7LIHXjGq6k1lU2P5yDUKY6FuxP+dLR2ih4m7VBVinUUr
	oNPdDqsv0poyOqZ5wu3XZUmlhi5SxIqKkFIS5DECNr8OvgCRxk5I+0N/BHboyc/z57XK9QcxQTM
	sZ3Ceb1lQZbkHWZ/AJHUDpOM807L9JgbdDi/DwQ/oAuUtpxWVsKswToUcR+KTFrFZxLB7B9u0U/
	VH++ocdrJoJF8CnE6ZiDsmnOZtBp5+WUXdBfKTi7bW5w5EP26vIciSltzy+SR7n5qlYQt193BEC
	zm/DTQ1qe4PROZODBuSbhKjWgRkW9eeIvb46b7dokRyaZyA7UgGAn7Sxx2QWUFIIaXSBj0bVIYp
	a7LIt8/KIRyvF3yO592KqgG4dRRw60tmDMJ3tAgdZ7CFo8pe7lZ1ZmGPmOhvMNN0bCgJDcw2pJg
	Ex2nZ73dDVkBF6t+WPPpyIPfp6GrWY6nkTMe0hI1Y+9hdnYP/Kk962ZzltKBF2hEIN+P7UWdXL/
	ssNUuChVExly6TzklwQT3yOsuC7/wx0Hy+Yfk0rsQj1IW2w6aeuSlbpOJiukjvLb68i5XK0FM2k
	=
X-Received: by 2002:a17:90a:ec8f:b0:3b9:b6cc:7f88 with SMTP id 98e67ed59e1d1-3bbbb6b7824mr15034486a91.53.1798430760130;
        Sun, 27 Dec 2026 20:06:00 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm22478673a91.2.2026.12.27.20.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:59 -0800 (PST)
Message-Id: <acab475f4a30480ecdc84968df0360773699448b.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:51 +0000
Subject: [PATCH v5 5/7] worktree repair: reduce .git file reads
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

Pass the loaded contents of the .git file to infer_backlink().

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 worktree.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/worktree.c b/worktree.c
index eb1d24802f..97433d217d 100644
--- a/worktree.c
+++ b/worktree.c
@@ -806,27 +806,20 @@ static int is_main_worktree_path(struct repository *repo, const char *path)
  * Returns -1 on failure and strbuf.len on success.
  */
 static ssize_t infer_backlink(struct repository *repo,
-			      const char *gitfile,
+			      const char *dotgit_contents,
 			      struct strbuf *inferred)
 {
-	struct strbuf contents = STRBUF_INIT;
 	const char *id;
-	int err;
 
-	err = read_gitfile_raw(&contents, gitfile);
-	if (err)
-		goto error;
-	id = get_worktree_id(contents.buf);
+	id = get_worktree_id(dotgit_contents);
 	if (!*id)
 		goto error;
 	repo_common_path_replace(repo, inferred, "worktrees/%s", id);
 	if (!is_directory(inferred->buf))
 		goto error;
 
-	strbuf_release(&contents);
 	return inferred->len;
 error:
-	strbuf_release(&contents);
 	strbuf_reset(inferred); /* clear invalid path */
 	return -1;
 }
@@ -929,7 +922,7 @@ void repair_worktree_at_path(struct repository *repo,
 	}
 
 	dotgit_contents = contents.buf;
-	infer_backlink(repo, dotgit.buf, &inferred_backlink);
+	infer_backlink(repo, dotgit_contents, &inferred_backlink);
 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
 
 	if (is_absolute_path(dotgit_contents)) {
-- 
gitgitgadget

