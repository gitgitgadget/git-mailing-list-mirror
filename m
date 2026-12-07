Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650976;
	b=CKghrCL8emGw8YgxpupJrRB/xqy4o0yHBcYChvjHJxUrD/tXUZVrmJWbHujkq0m6dQYJ
	 lgyJyaRFi/cUzdkejH97uKBdxqmuE6JWxCBIJ5I6Ffxo688RC0ov799t2iNTbF9RkXCdd
	 W6TSYBcrKDPaxoZUKIGIMdwWX7pIAHMJR3hcf5Fk8vAlepKbESfqSaf/62PlGcnVcyn2a
	 7IVmvJBSbtbeuN7ej0Ktb1oWJehcghi27nb9ZjGkw+LGA3A9hfcSL1PbFQwEGuD6XAuc6
	 cEWLSf8TQG4bu2m6Ff+QnY4vP3K/W5FgGLWcg+z8QcpCC8JueOn//Jj8ZAKvdspZkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=PX+6iKx3vNwSg66H3EFpi+hXS9BCw0s8GCupfWPeLM4=;
	b=cK1I9z8j3iMOSiHv4TQH0vcjcVAZsAmjs1Xjdg1w2uihoPAqyYzl4dF5NUgK5CikU2pr
	 8Xol6QHFnomasHz6hK9LnRfLblXSW+BysR72c69th2JXay8xgpd8JH+0DT+69Zv1Rx/3Y
	 OF6SfPMa+pbWN3YEKP2Gu8HJFDWRylfPLvZf7UTA7NEyItpknsDpy2T4mvgwcFDQnwt4T
	 tP7G+GfFD1ZpQPgtOSSswsIkPjQVMNJLxUtjL1B/uXyN2kvUwZNrbVyDirJnmDF01MyDf
	 34BB8xfVsxVA+l1bR/BOhiWfesWmOHwYPopQjtgwbWDVUAqoNJt36L7+prF3xaUhI3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAOQbRs3;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5C3606A696
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5C3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAOQbRs3
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ae5389c00so2038651eaf.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 05:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650972; x=1797255772; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PX+6iKx3vNwSg66H3EFpi+hXS9BCw0s8GCupfWPeLM4=;
        b=LAOQbRs30FoZmdZv4C9OZuoN+dnsJExUMMO33Sl2jwiRgvOvKmtYSr73513/vTInbP
         1UhmWmtIfMC5BT7BT7GtX8PHnjK/BLyyVxhrDKWHk9uHABx7L53LmEf7C/EKkHQjSGJ1
         kIBnqRCq7kMpOHD1sd23gK9UGWRn3EF/dtqXgrkEuZwnI9V5OloJD5f8mZZFsuPaAJvl
         wId0JExjBNkRDR9K9GGVEDJkmtJphDUlsBSc9k6Q67JMi/SWYCHgKGNgHhBIb9M7kKMT
         7TE//ekzYRnd0CIeb7+XIcKsTJ3CNE510F1ggRXKF4TveqGy0Trph+GaStkWzYbTcYwh
         TxDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650972; x=1797255772;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PX+6iKx3vNwSg66H3EFpi+hXS9BCw0s8GCupfWPeLM4=;
        b=g+aoYQgl+TBp5LPBbCzEUGJeP2tTfIV7x9X/w7SQ3kcjGfTdn5P1R/2CUkzxKY5SpX
         8nUM6/XTzRbbp+SVjh5j9x5zdt2kLvpfp3nbArY2CgS14Frt4x60sWMIIyV5hJCj6FDD
         o1bqQICuXvcoWnBTQ57uHR6v9LIRDg7aUc8ehchgT/z7QoX6d1bwQL+/I26j/CB6Z0UT
         0AAQJKKm/oYT/nAtFqLw9by1dPcRIpiPBmBtXFJ1fbERkDpGyXSi+3LuI3aMz/M53saM
         iFdeszItXXDtFfwirs0CDaX7qev6zb3sNo6aqsQhvdVCd6YHKZBTBGx3B+InmTzqPotR
         mziA==
X-Gm-Message-State: APuU4Z9sjVnm21LLege9uf65ANKQylJkC6Gd48v1NXNc1m3fxBh89qbx
	qMT1HD57DI2mIR4H+3ypxXCsCkrPXgy0gcQsMPM1+f4csURN5TA+jOQJ+c+Ezg==
X-Gm-Gg: AZFdTZeZfUYt88KwnUqOlWpGiPS9Cwo9ZEuQzO7wVu7l2eZwl2reeiNKSKPWjD01JvZ
	LrQ0X1DZftgmk1gqfbdx8nJWrRpoBFeM4Vh93lYByoRtFoTsL2oacz3UzRNNpi2pUWwieq6B1rM
	k41AsWdOD8rrMacPxzRCuHk0qd7X8qs86tEwr9nJodpJJ+20wbmFb/uwxMzFZ0stUmJGyI5SkN7
	Bt3K9DSH36mAsvhCcsYNvODxy33izj+UcEgQ8l6wugB0/G6s0cWmNBSX0mA/CCcMHwZF5OBQJib
	cvSJsMHUwV6VJ/7s4uLJY7Siy80NRHnGbvgzkFNFSncEv0oJwpderv3SGLjD0EBZoMpyR86QCcX
	O2xn7hE7aDG/JZqXnkOjSw/C1V0jK3DX4HMBYcq+/8BB4ZvEUoTTH3wfODMcBHzciPAyb9dG62q
	KUzxbTx5lp699Lcs6XFgN3sioRlxITncI1Si/pqiR3QPM1YF98SUJ6pUN72ROA1qCeW1Oba4B9/
	t3DiY7dcThkjw0bYtVFFsixV76qe8wrhoIxJzH1zsyUzMo+4HI8d74ESrAJlzLBunT3c0i9o7A/
	mG3ziwAUTWqVF/qALBXlZxMTnehRaa8=
X-Received: by 2002:a05:6820:5044:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71bf21ad7cdmr6487458eaf.63.1796650972358;
        Mon, 07 Dec 2026 05:42:52 -0800 (PST)
Received: from [127.0.0.1] ([40.124.152.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9562073eaf.1.2026.12.07.05.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:42:51 -0800 (PST)
Message-Id: <pull.2351.git.1796650971270.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 13:42:51 +0000
Subject: [PATCH] GIT-VERSION-GEN: document that we're in the v2.98 cycle now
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

I just noticed that some VFS for Git validation failed because
v2.98.0-rc0 did not set `DEF_VER` to `v2.98.0-rc0` but kept it at
`v2.56.GIT`. There is but a single revision where it should be set to
`-rc0`, of course, yet the "major" version number should still be
incremented (by 32, in this instance), to reflect the current version
cycle.

Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
    GIT-VERSION-GEN: document that we're in the v2.98 cycle now

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2351%2Fdscho%2Fbump-version-number-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2351/dscho/bump-version-number-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2351

 GIT-VERSION-GEN | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/GIT-VERSION-GEN b/GIT-VERSION-GEN
index 5ade9ce07a..c45c37b87c 100755
--- a/GIT-VERSION-GEN
+++ b/GIT-VERSION-GEN
@@ -1,6 +1,6 @@
 #!/bin/sh
 
-DEF_VER=v2.56.GIT
+DEF_VER=v2.98.GIT
 
 LF='
 '

base-commit: d33fd98df5ded28b9e01411e3a272517291825da
-- 
gitgitgadget
