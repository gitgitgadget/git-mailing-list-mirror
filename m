Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918735;
	b=qfYgZKDljFbV0VojK9pG/QCKoXiRz3l8ih8HYxFHfpGLhlf/9sH/ELufBre7RWJkL4f0
	 WedQHA3/gFiK1nB24ufvV/rg7/WevyDsDfzxY4GOFmy/UueEI8OwZhVbA5I0WPFBPyrvC
	 if0cmond1d6BuQAZXHCgu1PF4MTSRBrqQ975qrFn5HJiMMZUgStfLsrtUjzhbLS+wEL3N
	 ZPis2egaMPfi8tGQHuigEFFEpw6rSFntPJA/ahOhgdlj2NehYwPtEsRaUIPkVkNjFsLv4
	 iNrESF4zBx2NLMPGluNlAOhwT/7aNCKHj4NMZhJdaVbTDzHNnctG2nt1LkIkFhQjpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=I+QH9cdOg/9TW+HjlpMUZ3s/QuhWYua+NuJURiuj7m8=;
	b=qHwRFi3NRmBRiuOluN+6p3xrDUyPg8xFoGe/xVaVCN7JxPi8mmOqwTQdmN6rhT9tAef3
	 ZJtbH+pQgYYMjr1L9jTWM/r/mnXUXL2snS/vUgn6yJT9uiqTk9lFDkhwoU5ak1q2AvCZI
	 1PkbjYL3mUgMdLG8gl5e20AUVkmkd7fS08Rqcu+yqUbkuzIrvgPB9h+8UvC3vQ9u0YFAX
	 oljgjN1R0bLxoPWs3UaBj5vTZaqSeUARH6cLbbbqbV6c9kUVbIRG0vQTlpx6LhVVOHjA4
	 Fpu7zr24ATFzhuLEHgC0isNWr6cl28gbS/INvHt0UJlX2Z9ODGUA1fcbMpo8bLh14Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDI8MOo2;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA97606A32D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDI8MOo2
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b945cc4a6so1563821eaf.2
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918734; x=1797523534; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I+QH9cdOg/9TW+HjlpMUZ3s/QuhWYua+NuJURiuj7m8=;
        b=BDI8MOo2u77Ya+79XAYMrvOwzv15pXrgDznXEw0GI4do8W6lO2Le0c/vtvy9GX6exJ
         zCgRJ0YIIUWvBDI6SsxBAU5qMyxrCRzu2T22ZqJ6M5FCZ3TSgLyhXEZAzRoZyHKZZPlE
         fFwqm8oZpAStSwlxzMJzez3MheEAsUBHcQIaDaXaWH6zCGmi+2m/34OsOsviN+SHFOX3
         uOlOGr6vfFgdGm7vqjV2Wwrc+98Ue/EQm9JVdRpJa91OFVzSqFlXeGRhj0mwGAR+qVfG
         uKwAivrRrxAhUDA5ucbHF87u3PxAeBKIM7B5n1oBJRnfbPikYBwoXiGMTc7CB8x6mTPP
         2YFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918734; x=1797523534;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+QH9cdOg/9TW+HjlpMUZ3s/QuhWYua+NuJURiuj7m8=;
        b=RBHl27hEex5P/nzyWcYw3wMWt+54tjm50X/AZPe4QTUeON8+5wc4jwIATUYWlP03Bf
         hD3xqYhWySWoH0UHetCww52yIWZ0WvMC6qtidZASOqaOdURGhN9VBbwS4tFS30hbWJDl
         Tb4hhqdELEV12yTKT1oxq3h0zPWbfblYJ7zhetcp9xgWkt1osRjx5+4Zz3ccmet7uEGx
         GeGLivxpBZ8HtGvafRH5oLHJplFYhEyiZrv7riCv+2QdPBLpCLysAiZzogtebZoNHIlU
         3djdGQ08A0xibYqZMK8gn0oJycmhMrBqujIbDI6X48JYUxAEMKPyiRccCnre+k8rrf1P
         NI+A==
X-Gm-Message-State: APuU4Z8QI/vqLw+DoY3SDh1SDpMqt+Cc61a/td0NtNdz8bflE1bCSUX4
	UTV0FrJ+LImra8enSn2BUQWpTPm1TEmBFBtGQY3Ja1ujUN5XOxe4OhuKOhpW9g==
X-Gm-Gg: AZFdTZfa6kZOflNrp6GnY7RHBmYEQuodMIYGCyNXGb0yOgRVlRg6/JNUZYmLRCEXJKF
	O0DQQwXg/R/CnjKy5Y4mYy5SBfMBXE3BfoZp9kOYprQjW4FjzJ4x4YjZUx3pz1pc/F5xzFubm26
	zDkdJyAIzU7eO5QytOeqnjWx1BEjbj+SRvFIJng8ff58nngOS95Li6xlwh13nrKAWQxHOgKdkx2
	ZK5s0IlquOroukZC4d/liNG1vcyzYmq65ZyUoU60ty5Z7im3os+9dUBgMdABkf63o/mbXt7lZei
	IAysDHl0YnZbF/V1C0V7SLU1Jaj3CWGkJjI/CUUvKwcw9ZfeFwY60mDT7TNIiYvtCaQPDRAU83y
	b+WC3TqJaubJrNI/2hnheocjy2jiGzPGyDL+nCwlbgGalULRJ2D4Yb1ullOhfu3yKKzTh/wh8Pe
	LoYN5rW9Nbi4YeVlGsoB4et7ifZ6zO0xFJ1omHZhPLEuILak/Wcgdr401oqRMLNw6j3HcPADpAV
	KySLIuQGB3JxrYcIH094Ncnj3urQeNvjKdOaQPIXJT9MAXl0tYTMhXuOryEokfOYA5OG0/qMujX
	LC08j1vpIV5/LliNUT9ecCyCdsD3rwptCl2qhmGYdbzDNWbCDBMlkA==
X-Received: by 2002:a05:6820:169e:b0:717:866:abde with SMTP id 006d021491bc7-71c29ba8977mr5444345eaf.50.1796918734197;
        Thu, 10 Dec 2026 08:05:34 -0800 (PST)
Received: from [127.0.0.1] ([64.236.201.54])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ab45d84sm5549870eaf.1.2026.12.10.08.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:33 -0800 (PST)
Message-Id: <pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 16:05:30 +0000
Subject: [PATCH v4 0/3] tree-walk: preserve large entry path lengths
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

Tree entry path lengths are decoded into narrower integer types before the
tree buffer has finished parsing them. Keep the decoded length as size_t so
oversized paths are not truncated before tree walkers can reject them.

Changes since v1:

 * Explain that 53d5cfc3b8 (tree-walk: use size_t for the size of tree
   buffers, 2026-10-30) stopped truncating the tree size, exposing the
   wrapped path length and causing t1600.13-15 to fail with --long.
 * Parse the fsck.largePathname limit as size_t with git_parse_size_t().
 * Preserve the entry length as size_t in builtin/grep.c.
 * Document that names longer than 4096 bytes are not portable.

Alessio Attilio (3):
  tree-walk: preserve large entry path lengths
  tree-diff: keep saved base length as size_t in emit_path()
  grep: keep tree name length as size_t

 Documentation/gitdatamodel.adoc |  7 +++++-
 builtin/grep.c                  | 18 +++++++-------
 fsck.c                          |  4 ++--
 tree-diff.c                     |  4 ++--
 tree-walk.c                     | 42 ++++++++++++++++++---------------
 tree-walk.h                     |  4 ++--
 tree.c                          |  2 +-
 7 files changed, 45 insertions(+), 36 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2514%2Faattilio%2Ftopic%2Ftree-walk-pathlen-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2514/aattilio/topic/tree-walk-pathlen-v4
Pull-Request: https://github.com/git/git/pull/2514

Range-diff vs v3:

 1:  30dd22bf09 ! 1:  2b8420a9b0 tree-walk: preserve large entry path lengths
     @@ Commit message
          check.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
     +    Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
      
       ## Documentation/gitdatamodel.adoc ##
      @@ Documentation/gitdatamodel.adoc: tree::
 2:  7de5c116c8 ! 2:  7e8240ba4a tree-diff: keep saved base length as size_t in emit_path()
     @@ Commit message
          strbuf's length type.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
     +    Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
      
       ## tree-diff.c ##
      @@ tree-diff.c: static void emit_path(struct combine_diff_path ***tail,
 -:  ---------- > 3:  163aca9f0c grep: keep tree name length as size_t

-- 
gitgitgadget
