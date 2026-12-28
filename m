Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430760;
	b=bHMzz/spcdodtRhPeQeEJVPi8Nqnmj+AKcvdifLQqjIbsFq74lLhGde255HwiNDqHOcN
	 XLx4FvyJ6791T39REajOqj0yuFhsuh34VBOaEpFdMcDW9lxYAxjAIl9ker0k9HV1dnUUE
	 BSBV4DUF1ZDSBWB27+hfQevu50Tb1fm/s7zOGVQxKvKWvIHKNi9RRYcVbWkyjUIoAtQHQ
	 1xRtLni2wFIhnfhUNyg/0EYmSs7kQ5thOp4XD0BPwDHMCPIObkXkp5mKLS3yMyW1kfNaN
	 rS8Jl4emdwyrHU05oClvyFN2Ro3joAGn1jJ6ACmQIL2EYtE7DqHAQCzwfgFGwG1I3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dpYPeYZXNodL7UXak3Z6Qjc9rEElqfcXbZ6XKxgpGGM=;
	b=L1VxYevBM4tjakJmvpRuxLcyvGezz+TmrPxCCHQmAZGa2uBiASc4VvhICet0/tdPx7bj
	 iwKhDbJnW3PsScXwiV2sS0Y7UYbj5BrjIeHWSqNwfmzN1H+nmiSHIkM7rfe6uDYf60Pfo
	 8oD/7KzKdH0oGZsKOxp2TyW+ofRbyTifAtFeZ/o13CWSFpxtwj9zxF5ZO52auLMWPrRCL
	 JqlzDL/r8Ojw3U3IStHoA2AcmD564iX690UF9JRGHEPIAtb9PEgCiBHuwoRtwDFW/42Ge
	 kcbgwposSWbokGujS/NJJLSBcVO4n2+mvZn5eqZv91AkGLKir4qZEmgk+E1Bxgw+jAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhJ2PYU;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A5E606A6A5
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A5E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhJ2PYU
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2210283a12.3
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430759; x=1799035559; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dpYPeYZXNodL7UXak3Z6Qjc9rEElqfcXbZ6XKxgpGGM=;
        b=0rhJ2PYUWItrzDDamDyqm883r6To8HIV5ABo3q1M+/jJqD+xOXygvhHIT+5f+WIl7i
         T/COFAYm4rM/bwzeTBc+7K4wu2xv4PAlJHYPmW+l3fgQQP5s066coSNcm5rlXMk/i/rg
         H5ktN484z7a2Bj1f02mcCv4oiZblRAu3jI3CDy2xndXd4HL4PubsCmETPEM+hyAkf3ib
         O08k7E2doOgFNYHsEf4RqX8Xupnjia0PbenPs1gLCxfHKeYLJZzFGBrgw7n2+oPqk5Yy
         7DHy2IFt86vNpppJJeEHml5LOvBQMzlZG6axXua0dkNh/R1h1Eubu7VFE3kFgN7+omXQ
         6VAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430759; x=1799035559;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpYPeYZXNodL7UXak3Z6Qjc9rEElqfcXbZ6XKxgpGGM=;
        b=UsftJEFmPeyIP1NWavdj4j6Nmnu88Uya4lHNG06f92UtmPzF21xEuSAqwH7i0m8+eL
         1E++4sqcLCSkxoBnYbH1YJ4rb2PM/Sd4ltIEf3LnYUfiAr55VBaTKNguHkndD9Hf21ps
         KQ2KYioCMcyHha7ceSTLsZH5imIsSQ09JTe9Kx+M1WaF/pg3MjrKCriR3M9DqY/9FeQe
         MPN03Ow0AeoFu+pFSHScGPVn1CyyIcSDUswe1QgHV8hyxe52VlvDAPRHh9TO4KkDrQBb
         sPsZ5RSDXesyRJX2zUfWoD5T8PVWIkinwm/QxiPoQdp5DoAfReWsCONBWhK48IQGncjK
         Kr9g==
X-Gm-Message-State: AB4q+uEFcK08Yuk5VBo3E2wT8YlZ1ygheqXWhGCzk9mZscPDnWDSdmaT
	WfQAnOpi9awM95rncQ97c/ueHiIWoVSjiucO0WHTfEeqG3If+lE+uBtTfKmxCvvA
X-Gm-Gg: AZFdTZdapQ6VFPprqqvJrfGYtBTPuz+K1ivJUPG7kwY+ElUsx5g8SPih+bD2BjBJqdL
	1UoZKM/fYyBKZZ2zoOxfyocKoVOcX/8wAxbymeV54n8YxV+vV6wCW7ab5MHfb4BMe4LuKQRKf1J
	lhvQXHHZkDkDaqQ6rJmbIfx0ufLEUIL8QjTDM0GkmiYjqvEXGV3GDDhblZ8t07BFmmxp74uzAQG
	iWPAjRJelI1B++K4gIWpZ9VXtAFwIejmiTMY61rJMhTf9Lm3etg6p7VQy3vwhdwEIqyu8d+xtaB
	SlHYzm1qan4xslsDRW4Wa8zFyHUNb2AMtxxycLPqkvD5MWBHTgD+yMriGiZgKXnFPdD7kCewXQ7
	mcl6nUBd/9TCdav3QH+f25sF2mxqwwXNyUGAFYW69UDH01L5i//Kpt80kQuqZkTW1wq1eYLjhZo
	LBZFCOPXQPlu4i9IImJOadLRf7ZGcVcgT0pEJwxKTxQsXAdkj+kO+SqEubzs4GMjwkOYkC+lA4A
	U5e5XD3Ca1TIe69kZooMd1eC8J8pvDLGmgpibKbTXBlWepFYDzgCkgXio0ytXyz7Mts4khor/iv
	L/T3EiH182xt8g/2EpbnsWDRiWXbu63c9VuDd6qKvMV0Iuk2zgN8
X-Received: by 2002:a05:6a20:3d05:b0:424:6c15:542f with SMTP id adf61e73a8af0-430e04d599amr15210830637.91.1798430759126;
        Sun, 27 Dec 2026 20:05:59 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm18809489a12.1.2026.12.27.20.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:58 -0800 (PST)
Message-Id: <8bf9fddd3b0ed1a1a19520c27ca1a8cb3ed7df90.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:50 +0000
Subject: [PATCH v5 4/7] worktree repair: use read_gitfile_raw() in
 infer_backlink()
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

Use read_gitfile_raw() in infer_backlink() to parse .git files
consistently with repair_gitfile(). Unlike strbuf_trim(),
read_gitfile_raw() does not silently discard trailing whitespace. Such
whitespace is treated as part of the path and may cause the path to be
treated as not referencing a repository.

Extract get_worktree_id() for use in a subsequent commit.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 worktree.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/worktree.c b/worktree.c
index 8f8d485fc3..eb1d24802f 100644
--- a/worktree.c
+++ b/worktree.c
@@ -637,6 +637,14 @@ int other_head_refs(struct repository *repo,
 	return ret;
 }
 
+static const char *get_worktree_id(const char *dotgit_contents)
+{
+	const char *slash = find_last_dir_sep(dotgit_contents);
+	if (!slash)
+		return "";
+	return slash + 1;
+}
+
 /*
  * Repair worktree's /path/to/worktree/.git file if missing, corrupt, or not
  * pointing at <repo>/worktrees/<id>.
@@ -801,27 +809,24 @@ static ssize_t infer_backlink(struct repository *repo,
 			      const char *gitfile,
 			      struct strbuf *inferred)
 {
-	struct strbuf actual = STRBUF_INIT;
+	struct strbuf contents = STRBUF_INIT;
 	const char *id;
+	int err;
 
-	if (strbuf_read_file(&actual, gitfile, 0) < 0)
+	err = read_gitfile_raw(&contents, gitfile);
+	if (err)
 		goto error;
-	if (!starts_with(actual.buf, "gitdir:"))
-		goto error;
-	if (!(id = find_last_dir_sep(actual.buf)))
-		goto error;
-	strbuf_trim(&actual);
-	id++; /* advance past '/' to point at <id> */
+	id = get_worktree_id(contents.buf);
 	if (!*id)
 		goto error;
 	repo_common_path_replace(repo, inferred, "worktrees/%s", id);
 	if (!is_directory(inferred->buf))
 		goto error;
 
-	strbuf_release(&actual);
+	strbuf_release(&contents);
 	return inferred->len;
 error:
-	strbuf_release(&actual);
+	strbuf_release(&contents);
 	strbuf_reset(inferred); /* clear invalid path */
 	return -1;
 }
-- 
gitgitgadget

