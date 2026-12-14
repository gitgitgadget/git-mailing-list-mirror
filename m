Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275002;
	b=0egx/2NJAx8L1hMoxCXCmCTMhEB5h9bSQ4ep1Bg7zZiKyNFOd8SvNF3juPyqlotfN3Cl
	 /w2B2iEMkWNbBg3whAf+NdSwP4vAzsHyucTDlmIj2e6qO20cWrTbXWujhruJLW1ImleQ/
	 V+YdNOGU4/KF0H32eN80rPj9w1rZ4tLAIM2iUPhuw8OXzlfDvAfz5Skq20WqUyf1FRpWZ
	 wj2eH9xG7qBNdYHDA1ZS0R1duuayUG21McXTJ5MNWBwDr4QdCVai6j0qzmZYidLihzvkJ
	 kSMCkuj23cXVF9E5+ASTS+wViVQj8ssww4SkHtPrl783FijMsP0MK0GviXUNZCEv8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=I9pV7R/aXFZsd1ds9RDi7z90axRKa7I5A8d5W4g5ZsI=;
	b=XbGXM/G7IvJFgm9c7AB6K8YNKzilVxq67HQlp4xsxddRAs/SD0HKD0T5Hjr63buv8CGN
	 ZtB6SfJe6HBtEodYl9WS1zwQDwYrx3HecL9XPyW4h+FTLeKqy+oTaHUntytgkRydv2ntq
	 9wlwM3PCB9vHLVimU5xKHnKo531sAA8Li6hG5zZCfYzcwsA3PKEfaz462Bol4+16dJaAH
	 63oLa4rZSuseoTXa4NupJoX3gjmmtas83lMzpzw2mScu7QFNqwHMR7A0ploFDJ9y0Bxg/
	 JVri3VOaVLoqvfWlnd4Fcd85T2lkIBPRoC/3Q5hdznQWKop8wJT0yPo9KRhwtxjU/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tevGtmlH;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D716A606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 19:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D716A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tevGtmlH
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c93485068so116848885a.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 11:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275001; x=1797879801; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I9pV7R/aXFZsd1ds9RDi7z90axRKa7I5A8d5W4g5ZsI=;
        b=tevGtmlHQ/cXnQ+huMa0Ljj1l+R7gAqwcQweU2tqXRHE3nN9V6ySkads46Zc/xapCL
         Alt6w6UGVx02SQpwRvEnuamu42qS7n3mKnYIw3V09LuehqQYecnJh/iZ5r9ABW69Ducs
         Emju4hYUex+aM1n1iiwFe02acetoTbkdz3LjOnPORyUAx9Bv2+69vIm97UZ45WJdQapX
         J1dmmS0+HVQG/iZPw45RId3acaEi3RjlDHNKmpALbTFu/OXVVEQpcdYmW1PY8ueIyjUn
         Olsuy1ahCIvDZSloroKAl2hh2LnF2dtRxOMXgmVEEm0b5dIzUL9F7SxY1IwhvqMmMfV6
         LKnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275001; x=1797879801;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I9pV7R/aXFZsd1ds9RDi7z90axRKa7I5A8d5W4g5ZsI=;
        b=rxz3fNEgIvTubi6OONg3eXVSdGiI3SiXI9vpdMDGytNFQrDGxIUcXHj9kBdb13Ni8F
         gIe7NZn8VG2orWh6y6qb1gCi4G3Jb8nATruQ0gLWhvKe4PJBnmLguX/dVYwxHonxNUPa
         573f8koVuRntXqVi+wxCXaXoxGMlYOQSWvYhOnc38adPNEjAXD+lCAN3KN5QRC7CRhzk
         S49BNTYc5HBjdmJRvJ4z0w2MVxrXjDbXLpNM9dphn6f+7LybZsZCgyOq5VeCWlDeUqjl
         iPFC28P4aIo1haoio58CobM359VzYDjBZs6pAPFMCL4S4qJ4W/n3MQ9CYX6Y5lVCpEbZ
         S36w==
X-Gm-Message-State: APuU4Z/vx5jKohCkHGGj+w/lFLA0yKfhc1YXtV3Haq5bQySvG2fLaVAn
	Z1SfZPjfkRSRK5iDiB5VxHHc47Wt1hyZmd/ZOcfHFlDsJHOt1VFMXe/m5bi+7g==
X-Gm-Gg: AZFdTZcy4/MGStHQMs6HIzHbCbNPAE5bSIV9FV4PwLg/kbLNimvmAF3BEf2ywiuuhaN
	lrqVtDdIPtIZdNfBSUBQqBNk2ZllX4gFA3uszkngTDaRS40GLrnK50wlUALfEk9EmVVSsV5agiD
	MaBeerREQgrhCzfb02pQE/LCu1vrriKV4TCEtYNGJk+WcI4COJjhQ4TyI1ioOHI3qma2bppyINF
	bgNL03gQ2ok+gqXAbzEn8hd9CbGCCw1lncXQk7Zwn//KLBBrsa9CIeI9ZIwUkf6tTbLoqPssXoc
	Mbdh81ZwUBFSu1n49C3o4d3MG5j4nGHVTel75VYobblGOo+VK16cXGS4jZt4pg72MKOlaQpp+26
	qKQ04R+CP6MumdFjFeWP2AC34bBIe4JoxkRjTLwvLCiGwYrVzuddH9ecmJk5xuMISgKnF7JNa4k
	r88fySi6F3I2lrid4hqgAxWqObVSyuhfioyU10ktD5Qs3YQbYmZOHCZlf6fmty7ITAyp3tZAXgS
	EVTFcUz+O6agYsGil0auNmTnvImbFbsgZNOjNTOlFWpiPYubNs4JEcNcrvW5vcImQgszxsywabj
	7w//TaE+6sN2Sm5Lxw/fmvFcgmWnHZT4UGw=
X-Received: by 2002:a05:620a:2801:b0:93e:920c:c00e with SMTP id af79cd13be357-94b0030b0ebmr1425537685a.21.1797275000677;
        Mon, 14 Dec 2026 11:03:20 -0800 (PST)
Received: from [127.0.0.1] ([172.200.175.247])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2720a3basm458498985a.9.2026.12.14.11.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:03:20 -0800 (PST)
Message-Id: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
From: "unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 19:03:19 +0000
Subject: [PATCH] credential-cache: do not return expired credentials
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
Cc: M Hickford <mirth.hickford@gmail.com>,
    Junio C Hamano <>,
    unlinkedbyte <ygm03@protonmail.com>,
    unlinkedbyte <ygm03@protonmail.com>

From: unlinkedbyte <ygm03@protonmail.com>

git-credential-cache keeps credentials in memory for a limited window
and relies on the daemon to forget them once that window passes. Each
entry's expiration time is computed from the wall clock, but poll()
(which acts as the expiry timer) measures its timeout against the
monotonic clock. On Linux, that clock does not advance while the
machine is suspended, so a suspend/resume cycle pauses the expiry
countdown, and a credential that should have been dropped while
the machine slept survives.

After resume, a new connection wakes poll() before its timeout runs
out, the daemon serves that client before calling check_expirations()
again, and lookup_credential() only checks whether an entry matches,
not whether it has expired. A cached credential can, therefore, stay
available well past the timeout the user configured.

Make lookup_credential() skip expired entries, using the same
comparison as check_expirations(), so that lookups check every entry
against the current wall-clock time and do not return one that is no
longer valid.

Signed-off-by: unlinkedbyte <ygm03@protonmail.com>
---
    credential-cache: do not return expired credentials
    
    gitster@pobox.com

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2522%2Funlinkedbyte%2Fcredential-cache-expiry-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2522/unlinkedbyte/credential-cache-expiry-v1
Pull-Request: https://github.com/git/git/pull/2522

 builtin/credential-cache--daemon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
index 65cc619bec..4e37260cfb 100644
--- a/builtin/credential-cache--daemon.c
+++ b/builtin/credential-cache--daemon.c
@@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
 
 static struct credential_cache_entry *lookup_credential(const struct credential *c)
 {
+	timestamp_t now = time(NULL);
 	int i;
 	for (i = 0; i < entries_nr; i++) {
 		struct credential *e = &entries[i].item;
+		if (entries[i].expiration <= now)
+			continue;
 		if (credential_match(c, e, 0))
 			return &entries[i];
 	}

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
