Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521678;
	b=u/2LQeh/NVEcVYj7CCe3z0ApBjk7AfLHvUbFgaMCk7nFD9oPbNZLhOCM9yn9B/BUqBj+
	 YmxuRhTStJ+e0Ug7fAOPjMhUYCLU1U5xRptPpShgBdDseMck+fM3wm1pO0zWFZl66HvnU
	 AsI16cSns82ArNF/g8Dxymirvii1vx77zsg5xWFU6GmbYWJxSP7e0nUgmr7I0OHCSbl6u
	 G/OdKB7+1zV0OZrTSrseKgmcdkE68rrSRUW43NcjqUQGEI+jq1fDxOglD6oT2XXRYdH5k
	 Ni1Hv920mcOEV1nsA8m9FlY2/zw79ZjyiZaNAPXJGosrva7vChf4aWfmOIfAyleA5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ntcI6xCbrbaj6VRmxTUZAi7XUjhzvyIABph9MrF9OMQ=;
	b=XOa9UR1WtdJhv4R/Vhn0U/+K0iZsIXkzNTNQLmmrWupvyUQgwQOZFNkle1uWF37rmCkn
	 mfXJT2htYBhrtJCuSCvJ/HkVqWOehMqBuQi8OfENJ1DIWt3dsFI7bJsCTUMBNMqyEYLI/
	 xRoegNJdA7INiCxM7f5FfsfcyPNFMORlHwfRBFNMoSpHHE00CrrKFM8WzoQZq8Hs8ophh
	 dkQhzMxh62kkFHGTjXuyiMO74cGzbPHYvgTK4ZwAjQV/V1V4RAD9o6JXGqh7LBG7t8gn5
	 XZcskZRjc92S5aPLlJgCCLXVnHyHboIKeGtWROar5JxV3M9LiIJcbqBStCUy5boHLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcWx+I9z;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460CD606A32C
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcWx+I9z
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f1fso823232eaf.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521677; x=1798126477; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ntcI6xCbrbaj6VRmxTUZAi7XUjhzvyIABph9MrF9OMQ=;
        b=GcWx+I9z6QSEWkJX2RRHg66rDBljCxnuxQpYAjB+VIu8wkjCxm7VO3PdMT3hH84+gr
         ZfisnXLivMqT/0cxVNyCPf6me/+D4J3U7AsrAJ7iftAIc9kSR9RS89DuHrq0mHycIRvY
         mXhiN+1nguVenqpziRijpVMcwNovmGjY4gVsYmS/z8torVIfVa7bnnMIohbifcDjDMJF
         /RdS5Seekz66Jlm8zsBQ974xUDDHbgDqC9PimaVeYTph0xARIhcYOWO/QNVnDwx0/0a7
         1cm3b4PMrBBhcL8aVW2Zy2ZlXvC8mHbE9c7+Kvc9p/4XcQD9Bkacv+5M5Nvr4aIpy7jJ
         WGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521677; x=1798126477;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntcI6xCbrbaj6VRmxTUZAi7XUjhzvyIABph9MrF9OMQ=;
        b=sqOLcLpW3gGRfDfhu3LROwBWWGYnoaS0IeKj+wXOfRKe9VG3tGH3p7xWLW74yXPPMz
         aVUe3+ZMS3WmzAKo0x3Ckl8qZaDvBIMDOSv7DZXCa9lrkMemMPrd6g9LeSIadgt2IuIx
         Z6mat0Zi7tv8Lxo9NFCglG5cZ/SAFyH/xw41g3SwICWY0YSzphzctA41nyf/yjCUVT0l
         2iLbKMcXq/mTxg4FuAPs5BD3vYok3qyTUrE25r9gX0ymEqQ4wt3fdGe9XnzjS2yw2wo2
         SGdTTjUuKx/M8TwJXBs7G0s3wfJ/2bdTmREeoTFpKnWPJaTiYyP2FvifDYycl82fnU2a
         HJwQ==
X-Gm-Message-State: AB4q+uEIS+8xDD6OxsNDcWX4cg2VaMv45BOXAu/zKjCLGrJCpvcsTrB0
	ZKl61lQAus4dNHNZVcfLDDs1feAcnkglavO3sNEa9zfX/4qa9UWNp4UpdDF3sy2p
X-Gm-Gg: AZFdTZcKKEz+faKAcKNCZ5G1XulQ4cxVqGGjCqErBMYG+RTkM2TWwTQqMl57784JYCa
	vvomoJluwgh9m0OZWbc0ebgwLpAZHkOI2METDlE50pX+sxLHH6d3staQUZ+Wd2XJSElBZwAqQWi
	Jwbo+0ARMjQbFPyKEe9sC9/ck0y1dzhGG+1pNtAZACqZVns1D9gWbc3GtJZ4QFZB0xNP+Bq17qT
	nHxl622FAsuaADV0uwkoWyEI+wUtqeNymg4MEPNDE8ET7F5eXI1ayMTaNsKJ25cx2+1dEAKPebd
	KvP5zO0iYXLwdD6EJg9hnZR/jpW3Y21Qv2FjQ0Te1AjMEtIdreOS+ZsgmsOUIZLTXQfi+/ckJm3
	3GVG628DD/LOOg4vU6Xt36QaKJOoxpQZi0zY18AO8FKMvUPcO2L/+aLs1FSPROpVoKeztfOj1rq
	3SFqf9l+kp6mK+2lRqpPBnkLLMyaeZ3wikz80+WzicdT9X7F71ghdlSHgguSp9eOcq5Ubm+YnnB
	8gUL6H//zMoVTGq5U6yg8PHzsPHWzo5A+tjfFiUEjPv7nQ0dT4cT7shWiLz3Usm8Me49zjG7/YL
	aNAUAquoo03/BYLCY53A/o95XJRD6ubowVAGfH8vEjVNlCjMjqp0fkI=
X-Received: by 2002:a05:6820:2915:b0:71b:7fa1:c95e with SMTP id 006d021491bc7-725da1d3426mr1412250eaf.70.1797521677115;
        Thu, 17 Dec 2026 07:34:37 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961dff55sm9116451a34.21.2026.12.17.07.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:36 -0800 (PST)
Message-Id: <08dd4a70de6d5cc27bc492b2887cd310cb57b2ff.1797521669.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:28 +0000
Subject: [PATCH v4 4/5] worktree repair: reduce .git file reads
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
index 7fd228199b..66850aeb19 100644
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
@@ -877,7 +870,7 @@ void repair_worktree_at_path(struct repository *repo,
 	}
 
 	dotgit_contents = contents.buf;
-	infer_backlink(repo, dotgit.buf, &inferred_backlink);
+	infer_backlink(repo, dotgit_contents, &inferred_backlink);
 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
 
 	if (is_absolute_path(dotgit_contents)) {
-- 
gitgitgadget

