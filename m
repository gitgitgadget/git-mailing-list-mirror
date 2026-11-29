Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930876;
	b=NBsnsfwWKRFmR5wWgwbZXhRJiY8n81Sea67hHETPX/lsgOdL8t1JlDxAJ99kdivAPS8f
	 ihfvWGep36vHnlLdP2GMHCzU4ljUENvwfOVUOES1bZwQwCdY6Pg8jSFZhsfF2A/gqkbDP
	 x3y34FoSBU3WSkcaHjkFwlEem++HZiJU1/NnfsS81t+19UCNo78M8KMOrIKqjNxVxPmmV
	 Vk29Bfi/yyS+wu6CvAPDL2LYHMd9/J2TiW0AbTHX3A2hLs3jK8+e239sXx7Fe3uCimNgV
	 U7vNCcjE1BjHweMUebOjN3a8cCjZ2Oh+PcDkTEHNaQhWGI1EQ4ykTj7LQ7ODxBfGg/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=H3EVpU6g7aEkG6TcaQZ5iVZ3wQsAg7kKS1tLA1PXyT4=;
	b=ZGX7jmK1efCHk8XL61Rm1fFHD5Y0zAFY4LUbhT0mSY/WxdgjQlBF/N8rna+vEbcGtY/A
	 FlfwQ0bGcZnzXSdISlnAb0+m4TM7Wru4J4+seDj7NBcLBSnAnhQ/TuhGeqIhLNaAcmUm3
	 XTHC7Ec4y4Czn3JaHwPftfBrDVNJKq9LLPO9CEXex3RsN1uHEyiRD8kjzD9hA5ybJpvs3
	 vFOHssem21mcx8yFtRQ+1/GJyI/btbMsVj3QvI9FdcusyT+YizP+M5W6B/5uzNRSTnIr0
	 rFRKMePbl/onQn5ViS2Fo1aekzpydQ/ci39kE73T7XHLOZnUVhMkpRae5ovq3fU7oaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix4VbKqf;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F393606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 05:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F393606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix4VbKqf
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213922de73so70174196d6.1
        for <git@vger.kernel.org>; Sat, 28 Nov 2026 21:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930875; x=1796535675; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H3EVpU6g7aEkG6TcaQZ5iVZ3wQsAg7kKS1tLA1PXyT4=;
        b=ix4VbKqfoAArDbP+RLKlke3aqs+Q42FIrCw5Rn3sn9A1+PO3W2yZBGgzMVi5l92uzz
         jFqkhbh8P/swB8GLPqQndB4HVPYRJpmy48K6j2PJs9ytqNASD+S58cHCAS5ZT4hMjLuv
         erR7FIXmtkwtB1SKzBHEeT3Op2sO+2S/gF1vgajCvfqYmfZ/GQFR0tAfAJ0ngOri5/qC
         BaVT2vIeOhEu0J8VYHgTUbFKBMrEo+d4oxv3kyn4/4VJ61AyWlvv+OadjnehmxeQ9HfC
         mOJ02Atie4iiCUeb4vU3crOK4myNAR4br2dwgYNGmWsuvDSJEHFJ0iI/UhyFdSZVavkK
         4R/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930875; x=1796535675;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H3EVpU6g7aEkG6TcaQZ5iVZ3wQsAg7kKS1tLA1PXyT4=;
        b=t2sraafx+A588FO3OGfVhxuEQK9az5bXdpmFkrgx7g8lkLsI458HeiX/LqrkbIpJS6
         +n2pbEa3uMNzvmZ5UWtbmh5vLiu4oBGgHZRHVkMxQ3J4jZzywpsvOBN1uwEuSkcOWahh
         KpGHjYRgFbhEkUGhbLfxRdlD4druv+leZyJhGwT/yyrbF3a2/uMgmggmLLGRGSyJvzhg
         3XF8SZV4n9zbX5MMAg3/y4fI6o7jXFB+q9+/JHHECBCnxLTY37YcVtia81xsf3fQRbo3
         UYzG9Ab8wuwMgpwW6m7YZwWLIQImB7y4wgsF5dWYjPiWiQV4VfwKEZhBASoQ78u4mkH4
         Hqcg==
X-Gm-Message-State: APuU4Z8VufQG2/WGEJA78WN7G0sRcPJv4JDSicMThN2cFmNXkTybogtu
	PbSu0W0PwRuSNnaLIZG01vWFT1fMOPP3yYi0XjrhX6xtLbh6Ul+/y+cSFMVIBA==
X-Gm-Gg: AZFdTZeWp4I8fJ9LS55pjtArFUZd3+mzpKFWrPz1lIKs6Y7b9rVkQVKcgnnhOgp9cqd
	AtQILGauZwAmb9qmSIVFf/13CchlQ5Q4PyIJSL+dyZvAsZ2J8NySWlBBJCM1NmCg9vq1+TnNThM
	pMAhlDCff/bUvAwM70dnHGHzPdlHx0NlAOkIRknBFDXQHxq7ZNYDxPktCAWAH+oKiwywsFlSd0L
	0rgGYVn/kifxxZImZbY2r6QxgB9bfde1CDO9lUWeXSiSj14SU+uXGDXyynWqAsvo+Q3pqoRgorg
	H8VbJclyLV1hYmawE1HtM8C39SSTCqQLmKZ5UWSpMSx+9YpbtfaoPlFbXH+pYITsn/MSB0i6aSX
	/nScPad2yCYlMYmuOcNizSJA5t2TQnj8sNcxf2ovRJLNf4o01f2br8Ou4iu0giatR49BeD71n97
	XY3bvrt7seZfHS0iGPri8kYwRJJWSdGTo6zAKyTiUDFVA+M6KP4M9rpeSzbqpnYG1Ae4HKfi9fs
	D3CRfb8mvZokzFLs4fK5monklvu7r9rcRWLeG5wYx3iV5twV7RIbzEe5tNEKnDWhIedQR7kd796
	h1lToaYIhnmDEBJjyma7sogs/ko8QBnHOHqKoNUFTiQoCsndGUNIe6nWWtacqKq/kMXE8m1SEHU
	26uIV
X-Received: by 2002:a05:622a:4184:b0:535:266e:f121 with SMTP id d75a77b69052e-55d768a324cmr543315951cf.1.1795930875320;
        Sat, 28 Nov 2026 21:41:15 -0800 (PST)
Received: from [127.0.0.1] (ec2-100-62-139-158.compute-1.amazonaws.com. [100.62.139.158])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm251856451cf.2.2026.11.28.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:41:14 -0800 (PST)
Message-Id: <pull.2339.v2.git.1795930874388.gitgitgadget@gmail.com>
In-Reply-To: <pull.2339.git.1795907202117.gitgitgadget@gmail.com>
References: <pull.2339.git.1795907202117.gitgitgadget@gmail.com>
From: "Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 29 Nov 2026 05:41:14 +0000
Subject: [PATCH v2] worktree add: skip HEAD reads for destination checks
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
    Patrick Steinhardt <ps@pks.im>,
    Maik Riechert <letmaik@outlook.com>,
    Maik Riechert <letmaik@outlook.com>

From: Maik Riechert <letmaik@outlook.com>

add_worktree() calls get_worktrees() to check whether the destination
matches a registered worktree. This also resolves HEAD for the
enumerated worktrees, although check_candidate_path() only needs their
paths, IDs and lock state.

Use get_worktrees_without_reading_head() for the destination check to
avoid these unnecessary lookups.

Measured with 'git worktree add --detach --no-checkout' on a repository
with 200 existing linked worktrees (median of seven runs per version,
warm caches):

              before     after
files         11.13 ms    6.77 ms
reftable      18.86 ms    7.60 ms

Signed-off-by: Maik Riechert <letmaik@outlook.com>
---
    worktree add: skip HEAD reads for destination checks
    
    Changes since v1:
    
    Reworded the benchmark introduction as suggested by Junio. No code
    changes.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2339%2Fletmaik%2Fworktree-add-path-checks-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2339/letmaik/worktree-add-path-checks-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2339

Range-diff vs v1:

 1:  17946461ad ! 1:  054d208b66 worktree add: skip HEAD reads for destination checks
     @@ Commit message
          Use get_worktrees_without_reading_head() for the destination check to
          avoid these unnecessary lookups.
      
     -    Detached git worktree add --no-checkout with 200 existing linked
     -    worktrees. Median of seven runs per version, with warm caches:
     +    Measured with 'git worktree add --detach --no-checkout' on a repository
     +    with 200 existing linked worktrees (median of seven runs per version,
     +    warm caches):
      
                        before     after
          files         11.13 ms    6.77 ms


 builtin/worktree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/builtin/worktree.c b/builtin/worktree.c
index 77ecd0f71f..82a93b0adf 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -473,7 +473,7 @@ static int add_worktree(const char *path, const char *refname,
 	struct ref_store *wt_refs;
 	struct repo_config_values *cfg = repo_config_values(the_repository);
 
-	worktrees = get_worktrees(the_repository);
+	worktrees = get_worktrees_without_reading_head(the_repository);
 	check_candidate_path(path, opts->force, worktrees, "add");
 	free_worktrees(worktrees);
 	worktrees = NULL;

base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
-- 
gitgitgadget
