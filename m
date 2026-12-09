Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827842;
	b=Q9EQZuF2N3rgtFiriDZH2ydhAoe37g//J6e51rRL4eVubMzd7CHxj6QWOF2Brl4P8M9F
	 N3Q6alpPOA66O8/hjKAuRlBllMFunS/EnTfn+pLTcA3f3/4K1l0Ly1fODHpy24Gwuxwyk
	 1Cmp5fZxjtezA5+oqTByoC86bP+E4ybQBXe50SCaoVk2M40CyQ7UPF6E+dRAxlwWsj2nj
	 IZga3SzUjDufNxirgroeTgvdMZLwBw3b6DA1jQQeBCiIvCHLN5tC46n8BMb8Xm8aGDfrQ
	 C3YO3SsQWqtnWtPXfEXmv+x52ak9P+mfuF4r1kl8Zltau2IyxU/oh0xT1rfoGkS3U9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=L/l7XMd/b9Z+uLG7x0YIrIykRbJGbeJ9WHFwUPSi6do=;
	b=h3bmpkiemjg1CxdyDZLcZXgL2KeRldaAy+q2LNCpFfi517DIuOMwWuti1j8aw+8vQsBb
	 lncgKE8E58NeNQm3c4wDYquxzQlfnFEb3tmA0TuPJ5WV0BTEi4hpN46CokP3qh2E464HO
	 QeVcNXjXlVNwrsP61h2j6uXajDLYrwa/MpFs/zDaZx/awcLcKudkdbztYrdtnhAw2YHhv
	 8wSqwnV7BGBJp/Gn77zIM0h7lw1HOjby11K75JEjUIaKuMhTwaGU9e2/GQ0KE3Q/JTn0a
	 Z52NR8y8YvrL4JP97Ebe63WmyzMpyw/FewnUaDk6lb5WPGtSuefnwnfdJcpTu/hVreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjEmINJA;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B7606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3B7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjEmINJA
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86156cf8a7eso1445823a34.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827841; x=1797432641; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L/l7XMd/b9Z+uLG7x0YIrIykRbJGbeJ9WHFwUPSi6do=;
        b=DjEmINJAjKkf8BzO38XR2dPBI8JDNovsmBr6hlLzdKQ6dfUs06CoQDDocpBRZO9kgr
         fw99i4yRr0Z30Sj1OELVMQfVS4TKY41AmkK4hX4V1UpDnQnMxqvFJ5d528KUvSLEwZOD
         2ZcPPwek0tW9QgS3Y2RbwCfCWOBEIuKUOsQPnPmld7hgXMNS8IHR/grdtvzL60pvWZb1
         UMNekwCmY/53AEEAzH/Xrl1dzOOVBBA+0L+qp/1CybKUgcpL9H7pIfs/It5mcvWIoQ/7
         Syq/RUdAH2bVgQEM+8JWFvmifOyXVRM/J8riCWOQYA5cGsIUdoMPYEiRpJndSt0eCrNq
         LUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827841; x=1797432641;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/l7XMd/b9Z+uLG7x0YIrIykRbJGbeJ9WHFwUPSi6do=;
        b=u3jwW1F0g9rGxCKKURXE2Z6RRem28+10V7F5ucVVTGr6FBP8Dl32Yc4TCU/XPd3tqd
         AW2ZdPsDQY+bOCEbdwQCfrDX6pLDiCMQeSxb1faHkzDJoc/vrNHly2hbl+SnT4Mq4X+g
         8i6YmCZluRcn27Se7XmvehZPM3DPbjiIoVBGQ8X4VDsNQmTj107wDgfbL4L+45DyFJTC
         2zKmHiwdQbR3eE7GBLbsTbqUA1T7ZCnSCcBcy2UXoGtE4DfokbfkCQo/GFtboFcI6zQB
         JcsyFQjoDidqStSka/FYNxeKWdFa5nXxUS/EWtIwD6sED+RxWFMfwa7u/+EoXvA2vVWh
         mGMg==
X-Gm-Message-State: APuU4Z+XcApUZirtLWTaxRZghI//9rfN9aY2Z+5kvyOPXxTkAy+EWgeR
	nM1C2bFoJFqMo0Yl1K5nT/UCepFvg5n7D0xO7bN8ZB/UtBQ82BKAqBnrxhJzUA==
X-Gm-Gg: AZFdTZfRW9qKqR3RakFLLM9np1VFjUfp/Uf7Zo7cdk/6YCwzAxzjDRlMd24ECf78OF5
	7dwd0X+JQ8PiCB+nEIsg27eNUlC6tGmhGCKVsuH5YZUxJ+58PA362UOaiGT1BG/BAkrxi1WbcWt
	hOvivlbgDwkQ+IQI/GVBqOCGdh356pU9aDg3jUTdIv75XQrmkXJZ+YB/YR2WoSxI2eZdx882dof
	DeftaiM3bFj0YK5L/wi1P0IsD7pZ+pJNb4ymFnIcBfmmcQkojSgVp4KcW3lyt6gVjfXQVhsLlMs
	m2VHSe3J3+L5qgbGfuqmlCeB+Iq1QlMp+6S34XKkF2QbpuVmjDxB3iF15ilws2YFSExPnLLXsLe
	LUenUArvbmvX0YnN11p8HCv8zt8d8Ys/LnU/7igNRyHzzurZvI4K7sd4X9BQh8HXCXlGsWqeQOt
	JujoJxwp9XfA8/FE0WpyO18ucKpPiUgFBj0X58xySrRGiKQWqUwTJNlXcHQBQxEniWZ5K1s7eu3
	EntguTDfxScgbJaISKjmnf5GCTgRjIVFK85IuJixPCBOsRk0npIPgzDQcTpqVfxqC+9kmReR5j3
	EnxFURIwBbZyMcsONVD4uGjzsmy2LnJPsw==
X-Received: by 2002:a05:6830:650f:b0:847:b333:229f with SMTP id 46e09a7af769-8642a2b75d5mr4007638a34.19.1796827841298;
        Wed, 09 Dec 2026 06:50:41 -0800 (PST)
Received: from [127.0.0.1] ([20.40.212.244])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm2459858a34.19.2026.12.09.06.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:40 -0800 (PST)
Message-Id: <7521955f4ba4e2d9434ed89192d5f74f74d2a121.1796827838.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:50:35 +0000
Subject: [PATCH v5 1/4] submodule: make submodule.<name>.gitdir relative for
 worktrees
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
Cc: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

Currently, repo_git_path_append() can produce an absolute path when
running in a linked worktree or when GIT_DIR is set to an absolute
path. As a result, `submodule.<name>.gitdir` can be stored as an
absolute path.

Always store `submodule.<name>.gitdir` as a relative path to ensure
that it continues to work when the worktree is moved along with the
main worktree. The worktree must also use relative paths for this
benefit, which requires `worktree.useRelativePaths` to be set to true.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 builtin/submodule--helper.c                | 70 ++++++++++++++--------
 t/t7425-submodule-gitdir-path-extension.sh | 19 ++++++
 2 files changed, 63 insertions(+), 26 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..800950e2a5 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -38,6 +38,7 @@
 #include "strbuf.h"
 #include "url.h"
 #include "thread-utils.h"
+#include "worktree.h"
 
 #define OPT_QUIET (1 << 0)
 #define OPT_CACHED (1 << 1)
@@ -508,50 +509,62 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
 
 static void create_default_gitdir_config(const char *submodule_name)
 {
+	struct worktree *wt = get_current_worktree(the_repository);
+	const char *raw_modules_dir;
+	struct strbuf tmp = STRBUF_INIT;
+	char *modules_dir;
 	struct strbuf gitdir_path = STRBUF_INIT;
 	struct git_hash_ctx ctx;
 	char hex_name_hash[GIT_MAX_HEXSZ + 1], header[128];
 	unsigned char raw_name_hash[GIT_MAX_RAWSZ];
 	int header_len;
 
+	raw_modules_dir = worktree_git_path(wt, "modules/");
+	modules_dir = xstrdup(is_absolute_path(raw_modules_dir) ?
+			      relative_path(raw_modules_dir, wt->path, &tmp) :
+			      raw_modules_dir);
+	strbuf_release(&tmp);
+
 	/* Case 1: try the plain module name */
-	repo_git_path_append(the_repository, &gitdir_path, "modules/%s", submodule_name);
-	if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name)) {
-		strbuf_release(&gitdir_path);
-		return;
-	}
+	strbuf_addstr(&gitdir_path, modules_dir);
+	strbuf_addstr(&gitdir_path, submodule_name);
+	if (!validate_and_set_submodule_gitdir(&gitdir_path,
+					       submodule_name))
+		goto cleanup;
 
 	/* Case 2.1: Try URI-safe (RFC3986) encoding first, this fixes nested gitdirs */
 	strbuf_reset(&gitdir_path);
-	repo_git_path_append(the_repository, &gitdir_path, "modules/");
+	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_rfc3986_unreserved);
-	if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name)) {
-		strbuf_release(&gitdir_path);
-		return;
-	}
+	if (!validate_and_set_submodule_gitdir(&gitdir_path,
+					       submodule_name))
+		goto cleanup;
 
 	/* Case 2.2: Try extended uppercase URI (RFC3986) encoding, to fix case-folding */
 	strbuf_reset(&gitdir_path);
-	repo_git_path_append(the_repository, &gitdir_path, "modules/");
+	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_casefolding_rfc3986_unreserved);
-	if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name))
-		return;
+	if (!validate_and_set_submodule_gitdir(&gitdir_path,
+					       submodule_name))
+		goto cleanup;
 
 	/* Case 2.3: Try some derived gitdir names, see if one sticks */
 	for (char c = '0'; c <= '9'; c++) {
 		strbuf_reset(&gitdir_path);
-		repo_git_path_append(the_repository, &gitdir_path, "modules/");
+		strbuf_addstr(&gitdir_path, modules_dir);
 		strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_rfc3986_unreserved);
 		strbuf_addch(&gitdir_path, c);
-		if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name))
-			return;
+		if (!validate_and_set_submodule_gitdir(&gitdir_path,
+						       submodule_name))
+			goto cleanup;
 
 		strbuf_reset(&gitdir_path);
-		repo_git_path_append(the_repository, &gitdir_path, "modules/");
+		strbuf_addstr(&gitdir_path, modules_dir);
 		strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_casefolding_rfc3986_unreserved);
 		strbuf_addch(&gitdir_path, c);
-		if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name))
-			return;
+		if (!validate_and_set_submodule_gitdir(&gitdir_path,
+						       submodule_name))
+			goto cleanup;
 	}
 
 	/* Case 2.4: If all the above failed, try a hash of the name as a last resort */
@@ -564,17 +577,22 @@ static void create_default_gitdir_config(const char *submodule_name)
 	git_hash_final(raw_name_hash, &ctx);
 	hash_to_hex_algop_r(hex_name_hash, raw_name_hash, the_hash_algo);
 	strbuf_reset(&gitdir_path);
-	repo_git_path_append(the_repository, &gitdir_path, "modules/%s", hex_name_hash);
-	if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name)) {
-		strbuf_release(&gitdir_path);
-		return;
-	}
+	strbuf_addstr(&gitdir_path, modules_dir);
+	strbuf_addstr(&gitdir_path, hex_name_hash);
+	if (!validate_and_set_submodule_gitdir(&gitdir_path,
+					       submodule_name))
+		goto cleanup;
 
 	/* Case 3: nothing worked, error out */
 	die(_("failed to set a valid default config for 'submodule.%s.gitdir'. "
 	      "Please ensure it is set, for example by running something like: "
-	      "'git config submodule.%s.gitdir .git/modules/%s'"),
-	    submodule_name, submodule_name, submodule_name);
+	      "'git config submodule.%s.gitdir %s%s'"),
+	    submodule_name, submodule_name, modules_dir, submodule_name);
+
+cleanup:
+	strbuf_release(&gitdir_path);
+	free(modules_dir);
+	free_worktree(wt);
 }
 
 static void init_submodule(const char *path, const char *prefix,
diff --git a/t/t7425-submodule-gitdir-path-extension.sh b/t/t7425-submodule-gitdir-path-extension.sh
index ea86ecf7ee..02123b8468 100755
--- a/t/t7425-submodule-gitdir-path-extension.sh
+++ b/t/t7425-submodule-gitdir-path-extension.sh
@@ -279,6 +279,25 @@ test_expect_success '`git clone --recurse-submodules` respects init.defaultSubmo
 	)
 '
 
+test_expect_success 'git submodule init make gitdir relative' '
+	test_when_finished "rm -rf repo-clone-init-wt" &&
+	git clone upstream repo-clone-init-wt &&
+	(
+		cd repo-clone-init-wt &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git worktree add wt &&
+		cd wt &&
+		git submodule init &&
+		git config submodule.sub1.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub1" >expect &&
+		test_cmp expect actual &&
+		git config submodule.sub2.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub2" >expect &&
+		test_cmp expect actual
+	)
+'
+
 test_expect_success 'submodule--helper migrates legacy modules' '
 	(
 		cd upstream &&
-- 
gitgitgadget

