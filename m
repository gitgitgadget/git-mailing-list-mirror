Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820223;
	b=hEI8OTR0hWLOewSf61IMnstHkGnDQ6fk6OqHcuxiXfanak6u8uhlODR1PadBv4KZMFHn
	 HxWZHFHIkZNk7k/JuX5el3FYz9ihDfhk0RsBV13JvJ8/zBN5b2Qru0BunS4A4LRR/HpUi
	 Z4xLnePMbnlCusNX1I+jOPx0RUVmwQUgJeIjOxOjCY0kP05g93NHfSoCfVEBJZn5GvT4V
	 tgQ1TXW2h/1rAh/73cPudjnQXZdknToizpdVpmyW618WNEfvoikwWTqC1JmA54oeH6+1Q
	 d4XZPOs+xvL7a1dXN+MlU0/BF/tFlSOQTZnTDWY0gSkDp3IIvnIzHxvOY+Id0NusTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=oclPto2oVuP9qCZ2ljHL1qfz11iq9ZkUZHGbJhTaIZk=;
	b=NfmMSWeKjGUAuDZq60/uBEe0l+UQYPFCjXhDvgtuFuSJuIJnFuWRPVF5OKYoAG0xyp/b
	 2EltIF23KwLFW4wfA2s440uxeRZ2wfP7lYD6nSldDUebuaMl62ATPl1LOqLnDSK7HBN11
	 s1f5mbLglOEwJj/IGEKsnKwqOBuci6pnt0V9pgJvcFHxK4dCNhmEeJj5hXFPXR/ZDopOh
	 d0uhjMuWUZkLVSZn74lhoyhguS8GKldG6AAF+adKS/48pG88Nn+75a35r+eyFu6d7RHpq
	 FVQ4sRL9Dje5grnT/Aevb/IUgYqPHDqK260NMs7abTPD3vno0jiJStfJhdOxJJdQzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ns0FqrQh;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54996606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 16:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ns0FqrQh
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92483006dbdso93459536d6.3
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 08:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820222; x=1799425022; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oclPto2oVuP9qCZ2ljHL1qfz11iq9ZkUZHGbJhTaIZk=;
        b=ns0FqrQhAOL36HU+AH2jX7KmRVQNNjCnq8555Lan7FhGUO773N23MUQCOKDMp2S8TG
         vk2fFlDxbr3DueZFKF/0k/jyMktIqP+QfIy4qPgP8cHN5kSbkyRzugLZ+QYTiu/y4aSF
         3lu1N6f4qj8PQAcv3Ya3Csb2Q69oGmqUfYljZe19KRUjtiZgJjo5xoDIel51lHOeuTJY
         ftKvHWFYc7atva8Xe1EYD1HcYlIMahJNb6GWlbQDO8ZoCzoFxNqZgjaoYv+T9RH6ppv2
         Xm5R3a+rtr2ykD7oMMZG2xhoFQ+S+u9DBpyCrVQBTj/2euUMjRCK/Z6uUFdcE5Ecbddl
         DTJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820222; x=1799425022;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oclPto2oVuP9qCZ2ljHL1qfz11iq9ZkUZHGbJhTaIZk=;
        b=YWLxnmpd5o5UAFEAuBL63gEVfav1m+2KE4ndD8EQKBZnvm4EYbILybcS47b/lLGoNq
         ZfGO72LFwqElrbU5G4KJ8YqIqTzanM9ANRXQ5R/bjGZIN9v5Gafi7Xw0BepIx/ScTD8m
         eyxCR6skI8E5qR/DnK5KTQyiuFtQeZCN+APBk4UjJynfAogxyhttjP4sE/yzGEJUEapg
         pbmsjJJ5we/y8PyQ3umnwiRRMH4QJCMVJD/JTpyP9jvv1bpIaD8/uPtprxoOFvSqb2yW
         S9d+ARySabzJXIL/fpmFmW55PM++fZHW+m61oWcpQ9lyisne+a1LMCMuCoUBjsQTZDJ6
         LjKA==
X-Gm-Message-State: AB4q+uGLMjil7deO3dUaX15w9Z4JEfsuahuZVlLBaMA47VuBEmKtlxrG
	0/SdLlQYomF1xkY/bi9Z4nSfOCqflyvj1/Lo9t84pYHAbVsTdsKrDL8+knzZDQ==
X-Gm-Gg: AZFdTZdd1cIZvztS8TFruzf/n6UHnnCTG1iBTOt0Ul12f2tKTWkrMo5BI94fgklc1iV
	g5mAbRRVOlvrWi0vt+1nRXHCwWrWPFkcIXJudWUo3leMgAlAa81pYITfFsW6yVCYsj6KWDQdfRk
	EaMVHiIrcmQDC9o55LxUDuFIaVEtAyWPM+c9qex9V/uh2ZpcnXq9PUIfpG0tP0uOezgv1JPv5gy
	FJo126fHGW0efCAiUuqpLKa1Yf5sMoF711I/LZ6CMUvvI+s/0dVVJXP3AZS8X9Jl94/a5jMl/dj
	wDTUMehVCl6EE5fXEU4S5evWxqqi+z1RHmmia1Zjq87jTaYDN0pfpMcHCzEzYZM5wOFkv0VJ6uw
	pQ75rjwMZiWk6dz6ZWz2Zxqpjo2t9140rQ3WmnyzocW8QszoFVL1k4wbcS0wwUYHoN3bhKe0Cdr
	969qvIMq2nqErJpG4uDo9VsPNi4d5M84j0VgXA4n3t7ezvwEEk22h+b40HUkbbtA2Kv79/m76he
	XwpaXFEm0pOXnSQAxZU7sMAxWaqPmX/w/rccdCi+R75yg8eupsD5o55alVkKKkuYCkAZ5Yzk1hL
	8IvsV+16kn9D0bUoF556AF7RLuNTajKTo8a7DMsWu8cd+e2P4Zx7/Q==
X-Received: by 2002:a05:6214:4a88:b0:926:56de:3f5f with SMTP id 6a1803df08f44-92656de405emr476208056d6.29.1798820222299;
        Fri, 01 Jan 2027 08:17:02 -0800 (PST)
Received: from [127.0.0.1] ([48.217.182.51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm330649626d6.42.2027.01.01.08.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:17:01 -0800 (PST)
Message-Id: <pull.2406.git.1798820221444.gitgitgadget@gmail.com>
From: "Ivan Baluta via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 01 Jan 2027 16:17:01 +0000
Subject: [PATCH] doc: git-pull: remove reference to pull.squash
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
Cc: Ivan Baluta <ivanbaluta.dev@gmail.com>,
    Ivan Baluta <ivanbaluta.dev@gmail.com>

From: Ivan Baluta <ivanbaluta.dev@gmail.com>

The documentation lists 'pull.squash' alongside 'pull.rebase' and
'pull.ff', but 'git pull' does not read 'pull.squash'. With
'pull.squash=true', a pull can still fast-forward the current branch,
whereas 'git pull --squash' leaves HEAD unchanged.

Remove 'pull.squash' from the list of configuration variables.

Signed-off-by: Ivan Baluta <ivanbaluta.dev@gmail.com>
---
    doc: git-pull: remove reference to pull.squash

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2406%2Fivanbaluta%2Fdoc-pull-squash-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2406/ivanbaluta/doc-pull-squash-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2406

 Documentation/git-pull.adoc | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/Documentation/git-pull.adoc b/Documentation/git-pull.adoc
index 88f4fd3926..c40e38cf33 100644
--- a/Documentation/git-pull.adoc
+++ b/Documentation/git-pull.adoc
@@ -33,8 +33,7 @@ There are 4 main options for integrating the remote branch:
 3. `git pull --no-rebase` runs `git merge`.
 4. `git pull --squash` runs `git merge --squash`
 
-You can also set the configuration options `pull.rebase`, `pull.squash`,
-or `pull.ff` with your preferred behaviour.
+You can configure the default behavior with `pull.rebase` and `pull.ff`.
 
 If there's a merge conflict during the merge or rebase that you don't
 want to handle, you can safely abort it with `git merge --abort` or

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
