Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521677;
	b=x+kuwoVvppS78F91OqR7MVlwZ+WCamfe9PyjEeo5RMOkxwIubsGj8JG3ResTHAsLDQD0
	 VDXA9UUv49+vIXAYiYDFFkf+rekgIjQwSyGUByOflIWPuwSbXWKv5W2oDzqanWM9mXNgA
	 EmJAHZuUUmDEEvuswmCNm3g7hIdqgtPx2rKWbCh72Jds/z9pqmgsAL6gCVAQ6B1VlHgFT
	 hupy7x2z2AwHaVIwRMR7g8d4h95yzTGvh+w8h37852Y1r5deUgpLDbDbqe+FabS6Ll5eu
	 rlni+55EjKJH0347u+DKGCIfDgqHUiDXRSrVFrJG1IGcPs8ugJ4lbQFmpf3m694cX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=IC7BxirGrNCDsld0I5pJWrMkzHHXTylr7c3M02sMRAI=;
	b=TmWExyLudz5mEjdMYndxVwi0N/2tEbgBr80ySFTHGglsIXr/tr02FhoJOtEIobonyCR7
	 z5mTpd/gJBqNtTCOI2AvRN9OtVh0e6uxIE+abY1qSHgpyFlfCxfyvSWTrYeNty0H3Weeg
	 m+i4b+peRj0ZrwzY7AIlCMi7VI4rRAyauatf8L+/9WgFGKl5dYniwrVWQx5XH2pjOZlQM
	 Rufc2e4/0cWPZ3AwwEbE/I1F8a/0CuEhO5bm/zjyuO+nIM7lxH0kJNZkszdF522cJnzdX
	 KLTrtaQ5qq17zkSjCU+1t3OdA8UfhiSl+q0hYOOZduUBkLKqn7ykvhAKBaU0207+GVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw0bgQGJ;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49025606A32D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49025606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw0bgQGJ
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70059e4dab6so465568eaf.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521676; x=1798126476; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IC7BxirGrNCDsld0I5pJWrMkzHHXTylr7c3M02sMRAI=;
        b=bw0bgQGJCwwh2ajuP077kwY13Ed7XcJn0DHWUCuvkSFk4JA3AlThfihDoV/PULTpsd
         LneJ8r1E6P2tt6p7c9r94TOj6PV3ydUwHzv2OSoDz/QpZ5gAXlitjaJUSIBunP6YQkJj
         4cYvxcN6IPs9W4TfQOxmiJxQ2mru7IRFO6TR3NYBApjaIBbgOuc/oOqNkJI1CQeDQPHr
         3LWn9wB966IqjZtXJtQgqn4esly0qtKFoNEbg9sqUR1b8FF3TDyQ0f8ykv6/kj2diASG
         rEoFsHZCjUzAvIOx911jlhGQlThB4z5n9jxWkHLXF3JThCAoMhfJUadUz60i/4nDFTBT
         AsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521676; x=1798126476;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IC7BxirGrNCDsld0I5pJWrMkzHHXTylr7c3M02sMRAI=;
        b=1HWErvkNagjZ89qJeQRF84hVOHijRBk0ScDfoKhMgvgtJ8hbP9wSg/MTc0FGQLNOIT
         szdpcpLC2b58dKPNvkenQfO7Dx1s/2In/izVSwaL8YMGo9DsxAWE9q9YMh1qxdIG+IJH
         +AfKYVE8jS02jZ4RTOp9b4pr+AtJHiPTvJRVGuxLz8JOjA103gnjV+EKXjZ4GRzPSO9D
         PdPc4qlQckXeM+L31Ot42dWGL8vsn/NAzqnVC+o/YrNBWJqG3viJirOWwfY/TPm6WQ7E
         hgPViNQ36Qo2tTb1w9A2Bv2y1c+QciOlm9StBC3ONrIWUe2ei1/QMeYpoAbRr3SxMBGr
         p/Pg==
X-Gm-Message-State: AB4q+uFlAvwUFxwptvyHwEB3WHZNf6OE34/iFtI4smH3X1F14xxHBVQD
	cGFHvjaC2xB/KSKXcPGq3bX6oOxvW2VA7mI2/ibfNmgOXPzpd8hh0jCQWB8/7ZBe
X-Gm-Gg: AZFdTZeGl3EotXViwE2M6VNI0NruyE88WC/CCDPY9ujR9NONrQhrJ8e9YZQmrgorrNO
	Ug0DEi/ya96aDkzX0Jh4mqJN4YC9pMtdycmqdpy3+7+3g15uxY1Pu7QO6wJIkZRk1PaqK5bPHXR
	XV0rRejO0MGGYFOtbfRsBndg4JiPdDJ302e020KT6fwCb3gkfmHSslsnj5k3jVutRlcB8K38DCQ
	ljxE1pW7QEsqxiVWPTkyYx7pYWeAi9BWqL88kJP0X8u3JetXkuhtBXeiN71WljvmoAKlHVc2XY+
	nEz9+ZbR7XuwkeHNPQlL79umaMdttHAULL/tRxb+Y/e7EpFJIFkEqQ+nrpzlWWMaaPOxhnpq6DR
	ZEO1j7eJ4CQqhRsGMBG7/eVDx3VmoUBCxOZ0Oof2CWFt2igZPiLMBJ+E3DHKxmp00SQWHvaqIxo
	GCXbMcifM8H1QoykBMFYczMi4GRNAmG4tcFlmADEAzwhsvLJObBd9g7DFThobZlmm6udDHbk/9t
	jkd5CPBTTGnrTV9+502Obm3OfBSt8KYDJzJ5PFZtgj+qriEcEPs+JineWF2bYl3t6xa/t2NthTB
	FWDv+JjdZG08bRRhxaz8h7vpBwkBKFgH3DANG/J5afZvHjhlzjw8Fk2glNiouyNEREckf3bsK1o
	=
X-Received: by 2002:a05:6820:1521:b0:723:9bec:389c with SMTP id 006d021491bc7-725d530ff66mr1326057eaf.36.1797521676089;
        Thu, 17 Dec 2026 07:34:36 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm8235225eaf.1.2026.12.17.07.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:35 -0800 (PST)
Message-Id: <273103386c5e50b06324afc2b3b9b42707203cef.1797521669.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:27 +0000
Subject: [PATCH v4 3/5] worktree repair: use read_gitfile_raw() in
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
index 3dd9155592..7fd228199b 100644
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

