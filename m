Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245617;
	b=4EB40g9girKskg6Jw2YGM3hWFsV1v+i1EZqJA7ag1/MCfrX7xR9qfitKiGhRhsr+zfiK
	 TZ5fOuYBDREZFWg5r1HtSbcqQcMg26Q4PUOqnnnzJHJQidMGWkzqg3kFibMIOsJbE1eTS
	 bHlZO7PEPhrDOivtI4OVBznVo5eQjk5JPqorbua0pSAwKn/pFcwUdvHZ3K7n4wYGc/hIZ
	 bU9CD6cRzK+0DVt094EtPXK1VDRv5yaAGDZxKW6btkTgJ4Jfkvtup50MLRAr0JwISUlHi
	 nOEJIUdfRC3RrWbsk3Oa/MpYa5vWPVzG9GbD5RQl2qT6VJroGzZBJLGkA6AfrJQ84sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
	b=wi0DIDI3/9NfZsfaZZ2/AqxZBBeZfdBtVwOaQggFbh5RymAnms6nXvae1ldXZku9BnTd
	 B14Ps1J1qXpm9PlUEJGMPSvQdSQBojBSNxjKwj2Pms4J+vbzkaYw6OIvxMEMf7ZI7XgQ0
	 K+kk6Fdy680mP33QxF1Upo9vAP/FxuakL2ZGzOW7LybiIbssYTMilCZeJTQWsySp9OSKv
	 u0T6GeBKP0NvJqTQVWGJ5jGYotVkBK02+PAiLKf0LDcfzN1clRBnWPoljrWoOuVgebFg3
	 W4rpXOgnTSbeNgyYRto68C4hV7DA5NnmQAm6S1r49r6doOa4mGv1ZpgRMlV+4iohsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj9w5RZj;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F62606A32D
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 21:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F62606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj9w5RZj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1321849eec.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 13:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245616; x=1796850416; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
        b=Nj9w5RZjwT9aqzH7J5uW3auSgzCNmHQ089sT7fwYJomBPwPZuOUvMJkKmKJJXAdd8o
         ZoiwQqexXk8wjfNRmM0WnQlrDtetOsvAd39benjbDTSnF67+g8WdIHCzwUCoDrZio0KW
         B3mnmKieBNZyf59TmEul8qWNac0Qfwjkx3IMRNL2RVPwI95V796AwKQCj5n3y/9mXO6M
         jrweb4th3fZXKJnb5x51aFUFpcNHCXKf6QqOulILknxWnpOR35K+nlYk+YAf1EN39FfB
         TtKVhoDKfJz5R/nYfd05Ny9HU6tHNKfbB6of2Igib8CTS0MbrHL3hy6tBuJr2meDYjp5
         JYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245616; x=1796850416;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
        b=PsiN0ShBepZ1B549GaIG1xsQKrOgAfbdra2d5MLxv2DIwj14lVlt6qnYBnqx5QMYqk
         eoFdwJfg07BZ0vEPWDtun7J8rE8yUMODbOlRC8XCpgvlVZSmGa9hwErjtPbnjVLTwpV9
         p1kDeoJLl5TnOXdcpyOq+ODl6sDzccRi0dETJAiTEXc1Ak2dutO2u7wTve/XFXKZntE/
         W8UCIfqfkslKKS+e205M94Auys8zYU2HIiQd3SqUeewKXvCIhpBL5WfhgHJQyvr3MQiQ
         xfJjdXvPkkoEvN4aTdLQjmfNGzogcZO9HlEgnkGQtqka4z2o7VVTlHVU+jVi27PbriUH
         EGXQ==
X-Gm-Message-State: APuU4Z8kHFyi5TNweL+e1nsbxEgPN8W9GsSu27kGZenpq/UZ6wdOTdz1
	eEkv9J5rvXsmUGLy3mitEyk6uPUoa/2ODRGjIJfrgMLvKEIcnoyFXOysYn5d0gk7
X-Gm-Gg: AZFdTZcoXKlxTL+G7y5MIcT+Gj5XK3sb+Evyk15oY84FDM8Yen9ET4zi9DTAlSKhQ9O
	spRyw/XUaEwlVCP2AbB7PqqqgceV+o8Ul+SCz3Nrp57TPw6IKuEetYr7iRBqQSxH27guC6umRoC
	l7hV1Sp11vaLYSMkOYGAr14tfkpxDdNHA3ogyIU1MDm6fViYrHGvQ5sq3WO3/KqVItmQxIyh8kp
	o1bZF66zN03RNqa5BKfu38GVcrfcskdgSWwuOF/sfNOLfvy/XC5rg04cEjkbAtmlhycjtr1pWJ5
	CoT8FwTX3pESOHR+paHk5juM8i1cCnDHB3F4cM3xitMF+hTAAdO8qTDHWTBfHZcDYHX7JzYbG4R
	saCe2CJQmkMHvU/hik7O8ViaDchWHYwJSFZ3NV+ReNkFxarM4yx/kM50aXDHAvX4WFvwuU6lGYh
	/HK5HifrcQMCRlyxKpV3BkH3OmaxSA8mCo/irU78OHsTEZc8pZJmFsUYnjWHSPxoMzZEGJISq1Z
	X3ZnzhwHAeb/1UMU7mibo+zbuqXLrwm9deUIvOyH5rqgXIe5a5Z26PxA7/m+kQqXATxpP9jQ5zl
	bY414Bb2im8J2ysGaALPiHuTk11CAGj6
X-Received: by 2002:a05:693c:8083:b0:377:678:2309 with SMTP id 5a478bee46e88-3856ef47a98mr44436163eec.15.1796245616173;
        Wed, 02 Dec 2026 13:06:56 -0800 (PST)
Received: from [127.0.0.1] ([20.171.22.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm129087842eec.14.2026.12.02.13.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:06:55 -0800 (PST)
Message-Id: <594eefeceb153141b84585b7a0aa318631fa6dba.1796245612.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 02 Dec 2026 21:06:50 +0000
Subject: [PATCH v4 2/4] submodule init: resolve symlinks in
 submodule.<name>.gitdir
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

When GIT_DIR is specified with a path containing symbolic links,
'git submodule init' generates a non-canonical path for
`submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
resolve the symlinks.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 builtin/submodule--helper.c                | 15 +++++++--------
 t/t7425-submodule-gitdir-path-extension.sh | 14 ++++++++++++--
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index c20540497b..9faa532854 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -509,20 +509,18 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
 static void create_default_gitdir_config(const char *submodule_name)
 {
 	struct worktree *wt = get_current_worktree(the_repository);
-	const char *raw_modules_dir;
+	struct strbuf raw_modules_dir = STRBUF_INIT;
 	struct strbuf tmp = STRBUF_INIT;
-	char *modules_dir;
+	const char *modules_dir;
 	struct strbuf gitdir_path = STRBUF_INIT;
 	struct git_hash_ctx ctx;
 	char hex_name_hash[GIT_MAX_HEXSZ + 1], header[128];
 	unsigned char raw_name_hash[GIT_MAX_RAWSZ];
 	int header_len;
 
-	raw_modules_dir = worktree_git_path(wt, "modules/");
-	modules_dir = xstrdup(is_absolute_path(raw_modules_dir) ?
-			      relative_path(raw_modules_dir, wt->path, &tmp) :
-			      raw_modules_dir);
-	strbuf_release(&tmp);
+	strbuf_realpath_forgiving(&raw_modules_dir, worktree_git_path(wt, "modules"), 1);
+	strbuf_addch(&raw_modules_dir, '/');
+	modules_dir = relative_path(raw_modules_dir.buf, wt->path, &tmp);
 
 	/* Case 1: try the plain module name */
 	strbuf_addstr(&gitdir_path, modules_dir);
@@ -590,7 +588,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 
 cleanup:
 	strbuf_release(&gitdir_path);
-	free(modules_dir);
+	strbuf_release(&tmp);
+	strbuf_release(&raw_modules_dir);
 	free_worktree(wt);
 }
 
diff --git a/t/t7425-submodule-gitdir-path-extension.sh b/t/t7425-submodule-gitdir-path-extension.sh
index 02123b8468..65a61edb09 100755
--- a/t/t7425-submodule-gitdir-path-extension.sh
+++ b/t/t7425-submodule-gitdir-path-extension.sh
@@ -57,7 +57,7 @@ test_expect_success 'manual add and verify legacy submodule gitdir config' '
 '
 
 test_expect_success 'gitdir config path is relative for both absolute and relative urls' '
-	test_when_finished "rm -rf relative-cfg-path-test" &&
+	test_when_finished "rm -rf relative-cfg-path-test relative-cfg-path-test-link" &&
 	git init -b main relative-cfg-path-test &&
 	(
 		cd relative-cfg-path-test &&
@@ -74,7 +74,17 @@ test_expect_success 'gitdir config path is relative for both absolute and relati
 		git submodule add ../new-sub sub-rel &&
 		git config submodule.sub-rel.gitdir >actual &&
 		echo ".git/modules/sub-rel" >expect &&
-		test_cmp expect actual
+		test_cmp expect actual &&
+
+		# Test with GIT_DIR containing symlink
+		if test_have_prereq SYMLINKS
+		then
+			ln -s relative-cfg-path-test ../relative-cfg-path-test-link &&
+			GIT_DIR=../relative-cfg-path-test-link/.git git submodule add ../new-sub sub-sym &&
+			git config submodule.sub-sym.gitdir >actual &&
+			echo ".git/modules/sub-sym" >expect &&
+			test_cmp expect actual
+		fi
 	)
 '
 
-- 
gitgitgadget

