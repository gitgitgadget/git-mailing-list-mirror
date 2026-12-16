Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428050;
	b=wG3dil8arcY3KEzNC0sKrbHIaZmaq2QYQ9cTGWxgBqcE7CqXAfYzxc50U1fmTGmMZCiy
	 sKGxGW9DJ8aC51cdB9eKdsSvjh4w1avE3B2kv2BFZPkcp4tbKuY3sAeuI6XzU4BWn9xkO
	 YF/sBl0etgxZYFyd7BHgf4m/fNix7VQ+Zcxtzi8gvdjhyzYk4vEUrCqarBt3p12L8oVdY
	 DivZy9z70WZdeAUXU9tOu79JKINvhsMprRC58lIZTCU8EUH4T4VaXPntPYV9Fi0UU4sFg
	 Bv6znfTFRd5NeC50Q8ickobWUkyB7ZE0icc76QYDy8sQG+QkIDQM2rzpebNx8GW/vYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=jD/+zyb7JVJwlaU+A3C8lFsLeNUziCHaoLD8ci9pSLU=;
	b=pGYtsWGVVxRtu3TYd6s9LAqOqtB6YRf1diVz4XY5yKHjf2u5ppPrdwZKT2oOJuDAsM3s
	 B9aFS9r4XXQW6mA7o0IJTsTOaKzGVYQud1hQC0L/z3OJFufMSFdCTebfvSLwCesVLfqBm
	 yHPb2U61CY1GVs/FNoPwOft9QCfWMhEasoXQzWhXAdpQstFAa1hzP0ZvvRAAqUlE9lc8e
	 pVTCH3pOWrsFwLf/Hi9vAlOXJq60Sjbv+2QRCXrnCAZimEYZr/DOliDy5Iudl76JIVJ48
	 aRLqGttHndbjGVGzcQfAAirQvx5S/dTZBKxSROI3ncSNEsKHzsDuYEwl4JLssceoJoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGLXdxhn;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546FF606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGLXdxhn
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f2049ea7aso132572185a.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 05:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428049; x=1798032849; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jD/+zyb7JVJwlaU+A3C8lFsLeNUziCHaoLD8ci9pSLU=;
        b=FGLXdxhnOwCU6fzOkmEBXdbUEe3n2xd/SXHMZ7WRxxDFS+XD4K+/8Ltj3a59Y1f9qh
         HzwqFVHUgmZHMm6ZW1DkSr7t/rE7LGgJsMJiKjkMRYcWnwmJ5PaG1JCrtVVMR2h+AYoC
         xEAZGc73C+9w87pcpbBJ5gckA6wGaK9VRNWNN82RCL5cGkzRAnYYfTcERovlXQK2A/R3
         YDHw3lVBNX1QQhzRISpBgxdwV5orykllKSkO63CHmEeMaROnwBVGxQ1PAV82aaCMxD8J
         4+ReMQ3F97NKo44Vseg7X9kBnZWoRwB6Ryi1Xqa0/36wq21Wx/f1ChlBdIZHAAumbOST
         jniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428049; x=1798032849;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jD/+zyb7JVJwlaU+A3C8lFsLeNUziCHaoLD8ci9pSLU=;
        b=qOWOfOxvqJFZ0IUMFUbaiLdZMiZlndDLrHEdqpYY5VlIw/nmXNGeG9VC4o352Ul+kC
         rVG/BcIimiZHyvUmR6h2YImo4UdOutuDkzp2IW9NZ+F1XutTb6jYJCkYW9otx3Xakx3J
         6xaMzagSLSejtguKWH/Du7Tvc7Dsp+1hBfSw6A3CRoXiYpzTkSM8VxcjTYtEoW2Fzd9M
         O0i5T9/qq3El4M9hUrngHTz0HiGoDk7+tnS0x21pFA5/JCI+87A04Fo1FBn9gGwVMDFw
         TZJhHFDcCoq3Vhp83B8qfMBDs+YzXAyXJk1Euajdj+Fxdz8eUXt+m2yl2Mw/2WKse8pZ
         fL8A==
X-Gm-Message-State: AB4q+uF3iQsrmREGIeYpZNiBGol35jGNhblPJRyqnCqQpLvqcMtR9GJi
	fspmci+yYgHHzFAhGySicS9WzP6wK1LZ2sRinuCeXg+5KHiBt40lzesr+Mn3++sj
X-Gm-Gg: AZFdTZdlNZGGGebha+uN4/fu4PUYI1/sCcCFRhsOCHSd0KjAjULvjaQJEv7ZGrblXJY
	+ZtLZRaVlw5xPbKdUKcHVasVis1I+s+Ypko5Ch+U79j9cDnys7VIODzRRKL6yK/CVl4x3OYUfZo
	0bB4BPl/8z74FeVQ/wBhMmGeNy3QIjKSQmQJtj7O95gjFFbeS8m0MEEiayizgWgJNqxLknmbmP9
	f4tYm45VT5MT4xLhvh7mBCvHseFNBX1GQqLBcye/UjagAEhoErvF/77GEimVucSRvlRmrOdtaFU
	jYHpvN0gwseEf185vL+95sgyxcgQ9VnsROqm+qk6SO+OCzH3yPkg4qjLk9j5mcef66C451QymWI
	OHjk6ANQvNfABTvI3YJeB3TvhPdJkHK6EibKIac6MR5bD8Ovw33KN809fm95KfCvotUomyI3FUN
	eHlxdtFuoVd4Fg0eyazKtu2fdsYUs7d25wPyVUVH5yrdg5OUhfpUL7TAfmYxsa7b4+UA8skJDgY
	P6Xsskr2E3mzsnrSDORQQbfSuUeB/R4jrCqeFRZ60dx+oE64KrmNz+ecHe5h+R8p5iGWGKroP0P
	VXKk6epf4D/lrf9FQZnJjEojWSBM/QrRxjhR+csikzT6hEm5UbnktQ==
X-Received: by 2002:a05:620a:a2d5:10b0:94d:817a:353d with SMTP id af79cd13be357-94d817a359emr260201785a.5.1797428049131;
        Wed, 16 Dec 2026 05:34:09 -0800 (PST)
Received: from [127.0.0.1] ([20.163.237.69])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8a4c1sm180560785a.31.2026.12.16.05.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:08 -0800 (PST)
Message-Id: <pull.2503.v2.git.git.1797428047672.gitgitgadget@gmail.com>
In-Reply-To: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
References: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
From: "Ophir Bleicher via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 16 Dec 2026 13:34:07 +0000
Subject: [PATCH v2] difftool: handle invalid paths without crashing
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
Cc: Ophir Bleicher <ophirble@gmail.com>,
    Ophir Bleicher <ophirble@gmail.com>

From: Ophir Bleicher <ophirble@gmail.com>

An invalid path can cause make_transient_cache_entry() in
builtin/difftool.c to dereference a NULL pointer, resulting in a
segmentation fault:

$ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
$ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
$ commit=$(git commit-tree -m BADCOMMIT "$tree")
$ git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
error: invalid path '.git'
Segmentation fault (core dumped) git difftool ...

Check the cache entry returned by make_transient_cache_entry() in
builtin/difftool.c.

Signed-off-by: Ophir Bleicher <ophirble@gmail.com>
---
    difftool: handle invalid paths without crashing
    
    An invalid path can cause make_transient_cache_entry() in
    builtin/difftool.c to dereference a NULL pointer, resulting in a
    segmentation fault:
    
    $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin) $
    tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) $
    commit=$(git commit-tree -m BADCOMMIT "$tree") $ git difftool --dir-diff
    --no-symlinks --extcmd true "$commit" HEAD error: invalid path '.git'
    Segmentation fault (core dumped) git difftool ...
    
    Check the cache entry returned by make_transient_cache_entry() in
    builtin/difftool.c.
    
    Signed-off-by: Ophir Bleicher ophirble@gmail.com

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2503%2FOphirBleicher%2Fbug-difftool-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2503/OphirBleicher/bug-difftool-v2
Pull-Request: https://github.com/git/git/pull/2503

Range-diff vs v1:

 1:  b4ac17b58f ! 1:  0a29a3cdf3 difftool: handle invalid paths without crashing
     @@ Metadata
       ## Commit message ##
          difftool: handle invalid paths without crashing
      
     -    Check the cache entry returned by make_transient_cache_entry() in
     -    builtin/difftool.c. An invalid path can cause the function to
     -    dereference a NULL pointer, resulting in a segmentation fault:
     +    An invalid path can cause make_transient_cache_entry() in
     +    builtin/difftool.c to dereference a NULL pointer, resulting in a
     +    segmentation fault:
      
          $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
          $ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
     @@ Commit message
          error: invalid path '.git'
          Segmentation fault (core dumped) git difftool ...
      
     -    Add a regression test in t/t7800-difftool.sh for a tree containing
     -    an invalid .git path to ensure git difftool --dir-diff exits
     -    correctly.
     +    Check the cache entry returned by make_transient_cache_entry() in
     +    builtin/difftool.c.
      
          Signed-off-by: Ophir Bleicher <ophirble@gmail.com>
      
     @@ t/t7800-difftool.sh: test_expect_success 'difftool --rotate/skip-to error condit
       '
      +
      +test_expect_success 'difftool handles invalid .git path' '
     -+	blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin) &&
     ++	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
      +	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
      +	commit=$(git commit-tree -m BADCOMMIT "$tree") &&
     -+	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
     ++	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD 2>err &&
     ++	test_grep "invalid path" err
      +'
      +
       test_done


 builtin/difftool.c  | 2 ++
 t/t7800-difftool.sh | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/builtin/difftool.c b/builtin/difftool.c
index bc7b2ea443..8208ade472 100644
--- a/builtin/difftool.c
+++ b/builtin/difftool.c
@@ -336,6 +336,8 @@ static int checkout_path(unsigned mode, struct object_id *oid,
 	int ret;
 
 	ce = make_transient_cache_entry(mode, oid, path, 0, NULL);
+	if (!ce)
+		return -1;
 	ret = checkout_entry(ce, state, NULL, NULL);
 
 	discard_cache_entry(ce);
diff --git a/t/t7800-difftool.sh b/t/t7800-difftool.sh
index 0079aa9da4..156ea46c47 100755
--- a/t/t7800-difftool.sh
+++ b/t/t7800-difftool.sh
@@ -929,4 +929,13 @@ test_expect_success 'difftool --rotate/skip-to error condition' '
 	test_must_fail git difftool --no-prompt --extcmd=cat --rotate-to="3" HEAD^ &&
 	test_must_fail git difftool --no-prompt --extcmd=cat --skip-to="3" HEAD^
 '
+
+test_expect_success 'difftool handles invalid .git path' '
+	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
+	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
+	commit=$(git commit-tree -m BADCOMMIT "$tree") &&
+	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD 2>err &&
+	test_grep "invalid path" err
+'
+
 test_done

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
