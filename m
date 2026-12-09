Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827849;
	b=TvKLMgw7/dCQRHdiLK/Lr5LCkuqblh18xbnabp2E+rW1s349bXjJ1z54uBLjWZrvEEIW
	 j/MYu2hg+eu9Eth8Wo7qLvTqq3RIGwYFnGxVy0rTbt37rdknABKe1+lC/t7yeajCk6HJB
	 jcsRUG3smJUuEn1N/fJdO0CmQbIX0FIrDhCiEhxfAXEM1b1eXc7lKQQvURvOczdXkd468
	 x6oZ4cyPQUJnZ+KIurkQkclylpSvIr54m8nIMzHprLCAI5mNU8YlZZX9TDdh74WSMTdj0
	 M3s9xFMjnQrKL+5JTqAJLG6XmoMx+6YWaCnyf7Ae1E/LwIs0mQV7HsTCXdqCJYpNlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=rbFY1frTzWr7a1j0NtMKxnmxWcGHUM/mf3GXOBg0Ga0=;
	b=lXNwsUnCVwu9jS9jC09Xl19ykw+JvI4O5OyZ1+2qBwFaN81zXR/Fivjw2aJ8YiXi5RQW
	 FcA0oMsRAmXC6lSr+PksTyj4JAGIR7mHRc42SJLugYMIufZjzblHeII7piEI3vWdGZwSz
	 VHCTeyxgIKYvup/J/DMv2yEoqYOpif+ZgepVW4rBzsRpCLIg8SDKmEArzfhCWZUZRSPU6
	 HrfMUpWq1nEP4i3GaGPnewaztsnO5N1VdVSCZTjs5laFr49juUPlX0LlmWwbX2nTmITA2
	 0R/97ZDheet0lV3GbIJ7+qC6olUnflyL4KWSCkYJsAYNnXdORGh2fRatgDHVScWehpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga8eKYzn;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6900B606A338
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6900B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga8eKYzn
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b76e3c8cso425532a34.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827848; x=1797432648; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rbFY1frTzWr7a1j0NtMKxnmxWcGHUM/mf3GXOBg0Ga0=;
        b=ga8eKYznN7VubKWR5TADxLqJnM0o16eDt7e+ggBlytthAzFdxwDS9VZkTgpNAXAGJd
         J8UsVMbZxaKPQSgfQrp3qupVX9WEL8CrQt+0Dj6G7T6/kpWBH4Opy+BlSQz8uh1UE053
         SBbymnC36qTPPL1hxCOCUB8N6L1XBsDtOSFUoGKCc1H9h6Ah1sGLFMaEdA77wtx7df93
         pgGQxcYy7BQ/sKjsXAQN73Qa9uizPYKGNI5/p2i8eWDYk9uvCJmacYlS8LDcOCx1IFqW
         gRf8a8UoiFaxqnJh60ArHkTsWgUX3pvN8Yqc2klfDcGq2n95NWpnsFUiYS/7ATL03O0S
         5Hxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827848; x=1797432648;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbFY1frTzWr7a1j0NtMKxnmxWcGHUM/mf3GXOBg0Ga0=;
        b=V0e54qpo8I8zLHBm1zNBjDl0cILO0vVCAQ+zd6PFL/xprDuqGeUdX2oOITQ1SX7RPG
         tZrhfCpI1rKcddzp5G/V4dRZJd56upxsRKLKnFHYKQEG8Wle46VhY/5R9byfi9W6dlU8
         84oIRVA2dVO3yqKQKmpwYC6qXyke+aJmXFU1DCighcvIPJlGhtTjmEMhhygKLViqy3ZG
         1MpeRVZmxibXEzp9RrzdIYVY7XdvtLoQ1t0PmH/Pncn8crrMBjJslwjM3t5oCER915Ee
         V8rhq/LCbRr6qr1VPtcOnzQS2+0pkkNU688yCk5DidNY80bOzgDGRSpr5C+q1G0VSHah
         eumA==
X-Gm-Message-State: APuU4Z9x6oL2IYsv8kjaVtatZQrCkkRl8nIPgAXgS+BFk3RHDNW9MRSH
	ym72Bj/zmz/VaIXR+RZZ0lGAilRshpIObjAX8eD9WMzrg5AlriGzwf/Ar/YYmmCO
X-Gm-Gg: AZFdTZexeNFM0oExzYUsAI9VkpMnc2XLzKZg8tk7Sz4E+8ow0QRzLaeyQfnss6Ex7rd
	gMTZ7mPwGQxwxXnBViUPeW8jlgBWySWJ024e9W6K16933Gs1VYLz8qOFlNvOfwYgzyFt/a0HgHy
	c16hIn/pGpm6qnGTmwv2QFYtwd+pKkyzC5Xv+xe/1cNUgpoMww9H6kcGvee9wmy1Yp2Z5a7J9Mm
	sM+cMBmdl/efxS233bH57YR/5zOjJRS8wnugXuTm5lZmX4nhZmMYsGjnWOOSTNvNpxbTw67kgNt
	1XUQxp8mz5jjSTCiqelig1A6LtdbsMPN47VUbEBjtGSb/r4MmUMzXbTt0wrFug5sS6qvVCt8QZo
	Al+sma08lZjIURBsVAsS/evbdOvLa4YOs9h9hqOFAjINw0VFpRmN3k+4PiMTQB1KJJ71wcX2Esl
	LcMA6Mt2ETfd70aiPdQYKXluIZA9WF9g7YDlj7H5czCIUBQvvFCUx9B2zqTm9Ht19qG6pBDW32v
	d9joCel+abm/dslbF3mXF7f6RAwdQwL+C7c6a41wVl2sI1p0AphS7fiFhu/Nfhglvdzuegh6GX+
	ug9Cr4j9PifV1KCqILaVxqtbLUu2a/1CFqSO2kQ6Gz58f0Ck3waSlQ==
X-Received: by 2002:a05:6830:4388:b0:81e:b1d2:95f with SMTP id 46e09a7af769-8643c44f163mr1699815a34.28.1796827848025;
        Wed, 09 Dec 2026 06:50:48 -0800 (PST)
Received: from [127.0.0.1] ([20.40.212.244])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55e495sm2702616a34.2.2026.12.09.06.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:47 -0800 (PST)
Message-Id: <15d73372a8dd45a748aaae0dd679f4bc4c19350a.1796827838.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:50:38 +0000
Subject: [PATCH v5 4/4] submodule init: copy submodule.<name>.gitdir to
 config.worktree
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

When extensions.worktreeConfig is enabled, an existing
`submodule.<name>.gitdir` setting in the repository config may have
been written by 'git submodule init' in another worktree. Reusing
that setting would cause the current worktree to use the submodule
gitdir of the other worktree.

Make 'git submodule init' copy an existing setting to the worktree
config only if it belongs to the current worktree; otherwise, generate
a new setting.

Warn when an existing setting does not match the current worktree and
is not copied to the worktree config.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 Documentation/config/submodule.adoc        |   6 +-
 builtin/submodule--helper.c                | 113 ++++++++++++++++++---
 t/t7425-submodule-gitdir-path-extension.sh | 102 ++++++++++++++++++-
 3 files changed, 205 insertions(+), 16 deletions(-)

diff --git a/Documentation/config/submodule.adoc b/Documentation/config/submodule.adoc
index 352f2d0a63..a292e3cf0b 100644
--- a/Documentation/config/submodule.adoc
+++ b/Documentation/config/submodule.adoc
@@ -70,8 +70,10 @@ submodule.<name>.gitdir::
 	has no effect. When enabled, this config becomes the single source of
 	truth for submodule gitdir paths and Git will error if it is missing.
 	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
-	this setting in the current worktree's config (`config.worktree`). See
-	linkgit:git-config[1] for details.
+	this setting in the current worktree's config (`config.worktree`). If
+	this setting already exists in the repository config, copy the value
+	only if it belongs to the current worktree. See linkgit:git-config[1]
+	for details.
 
 submodule.active::
 	A repeated field which contains a pathspec used to match against a
diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index c64846e56b..e6078951bf 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -481,10 +481,44 @@ struct init_cb {
 };
 #define INIT_CB_INIT { 0 }
 
+static bool submodule_git_dir_matches_current_worktree(const char *gitdir)
+{
+	struct strbuf tmp = STRBUF_INIT;
+	struct strbuf submodule = STRBUF_INIT;
+	char *super;
+	bool matches;
+
+	if (is_absolute_path(gitdir))
+		strbuf_addstr(&submodule, gitdir);
+	else if (!repo_worktree_path_append(the_repository, &submodule,
+					    "%s", gitdir))
+		return false;
+
+	if (!strbuf_realpath_forgiving(&submodule, submodule.buf, 0)) {
+		strbuf_release(&submodule);
+		return false;
+	}
+
+	super = real_pathdup(repo_get_git_dir(the_repository), 1);
+	matches = starts_with(relative_path(submodule.buf, super, &tmp),
+			      "modules/");
+
+	strbuf_release(&submodule);
+	strbuf_release(&tmp);
+	free(super);
+	return matches;
+}
+
+static const char submodule_mismatch_warning[] = N_(
+"config '%s' exists but was not copied to the worktree config because "
+"it does not point to a gitdir for the current worktree"
+);
+
 static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
-					     const char *submodule_name)
+					     const char *submodule_name,
+					     struct worktree *wt)
 {
-	const char *value;
+	char *value = NULL;
 	char *key;
 
 	if (validate_submodule_git_dir(gitdir_path->buf, submodule_name))
@@ -492,18 +526,65 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
 
 	key = xstrfmt("submodule.%s.gitdir", submodule_name);
 
-	/* Nothing to do if the config already exists. */
-	if (!repo_config_get_string_tmp(the_repository, key, &value)) {
-		free(key);
-		return 0;
+	if (wt->repo->repository_format_worktree_config) {
+		struct config_set cs = { 0 };
+		const char *filename = worktree_git_path(wt, "config.worktree");
+		char *tmp;
+
+		git_configset_init(&cs);
+		git_configset_add_file(&cs, filename);
+
+		/*
+		 * Nothing to do if the config already exists in the config set
+		 * for the current worktree.
+		 */
+		if (!git_configset_get(&cs, key)) {
+			git_configset_clear(&cs);
+			free(key);
+			return 0;
+		}
+
+		git_configset_clear(&cs);
+
+		/*
+		 * If the worktree config does not have this key, check the
+		 * effective value from lower-priority config scopes and copy
+		 * it to the worktree config if it belongs to the current
+		 * worktree.
+		 */
+		if (!repo_config_get_string(wt->repo, key, &tmp)) {
+			bool matches =
+			  submodule_git_dir_matches_current_worktree(tmp);
+
+			if (!matches ||
+			    validate_submodule_git_dir(tmp, submodule_name)) {
+				if (!matches)
+					warning(_(submodule_mismatch_warning),
+						key);
+				free(tmp);
+			} else {
+				value = tmp;
+			}
+		}
+	} else {
+		const char *value_;
+
+		/* Nothing to do if the config already exists. */
+		if (!repo_config_get_string_tmp(wt->repo, key, &value_)) {
+			free(key);
+			return 0;
+		}
 	}
 
-	if (repo_config_set_worktree_gently(the_repository, key, gitdir_path->buf)) {
+	if (repo_config_set_worktree_gently(wt->repo, key,
+					    value ? value : gitdir_path->buf)) {
 		free(key);
+		free(value);
 		return -1;
 	}
 
 	free(key);
+	free(value);
 	return 0;
 }
 
@@ -528,7 +609,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr(&gitdir_path, submodule_name);
 	if (!validate_and_set_submodule_gitdir(&gitdir_path,
-					       submodule_name))
+					       submodule_name,
+					       wt))
 		goto cleanup;
 
 	/* Case 2.1: Try URI-safe (RFC3986) encoding first, this fixes nested gitdirs */
@@ -536,7 +618,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_rfc3986_unreserved);
 	if (!validate_and_set_submodule_gitdir(&gitdir_path,
-					       submodule_name))
+					       submodule_name,
+					       wt))
 		goto cleanup;
 
 	/* Case 2.2: Try extended uppercase URI (RFC3986) encoding, to fix case-folding */
@@ -544,7 +627,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_casefolding_rfc3986_unreserved);
 	if (!validate_and_set_submodule_gitdir(&gitdir_path,
-					       submodule_name))
+					       submodule_name,
+					       wt))
 		goto cleanup;
 
 	/* Case 2.3: Try some derived gitdir names, see if one sticks */
@@ -554,7 +638,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 		strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_rfc3986_unreserved);
 		strbuf_addch(&gitdir_path, c);
 		if (!validate_and_set_submodule_gitdir(&gitdir_path,
-						       submodule_name))
+						       submodule_name,
+						       wt))
 			goto cleanup;
 
 		strbuf_reset(&gitdir_path);
@@ -562,7 +647,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 		strbuf_addstr_urlencode(&gitdir_path, submodule_name, is_casefolding_rfc3986_unreserved);
 		strbuf_addch(&gitdir_path, c);
 		if (!validate_and_set_submodule_gitdir(&gitdir_path,
-						       submodule_name))
+						       submodule_name,
+						       wt))
 			goto cleanup;
 	}
 
@@ -579,7 +665,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 	strbuf_addstr(&gitdir_path, modules_dir);
 	strbuf_addstr(&gitdir_path, hex_name_hash);
 	if (!validate_and_set_submodule_gitdir(&gitdir_path,
-					       submodule_name))
+					       submodule_name,
+					       wt))
 		goto cleanup;
 
 	/* Case 3: nothing worked, error out */
diff --git a/t/t7425-submodule-gitdir-path-extension.sh b/t/t7425-submodule-gitdir-path-extension.sh
index 590febcafd..854ddb9edd 100755
--- a/t/t7425-submodule-gitdir-path-extension.sh
+++ b/t/t7425-submodule-gitdir-path-extension.sh
@@ -338,7 +338,49 @@ test_expect_success '`git clone --recurse-submodules` respects init.defaultSubmo
 	)
 '
 
-test_expect_success 'git submodule init make gitdir relative' '
+test_expect_success 'git submodule init inherits related repository config for main' '
+	test_when_finished "rm -rf repo-clone-init-main" &&
+	git clone upstream repo-clone-init-main &&
+	(
+		cd repo-clone-init-main &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git submodule init &&
+		git config submodule.sub1.gitdir >actual &&
+		echo ".git/modules/sub1" >expect &&
+		test_cmp expect actual &&
+		git config submodule.sub2.gitdir >actual &&
+		echo ".git/modules/sub2" >expect &&
+		test_cmp expect actual &&
+
+		# Modify values so that they can be distinguished from the default
+		git config submodule.sub1.gitdir .git/modules/sub1_custom &&
+		git config submodule.sub2.gitdir .git/modules/sub2_custom &&
+
+		git config extensions.worktreeConfig true &&
+		git submodule init 2>err &&
+		test_must_be_empty err &&
+		git config --worktree submodule.sub1.gitdir >actual &&
+		echo ".git/modules/sub1_custom" >expect &&
+		test_cmp expect actual &&
+		git config --worktree submodule.sub2.gitdir >actual &&
+		echo ".git/modules/sub2_custom" >expect &&
+		test_cmp expect actual &&
+
+		git worktree add wt &&
+		cd wt &&
+		git submodule init 2>err &&
+		test_grep "does not point to a gitdir for the current worktree" err &&
+		git config --worktree submodule.sub1.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub1" >expect &&
+		test_cmp expect actual &&
+		git config --worktree submodule.sub2.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub2" >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'git submodule init inherits related repository config for worktree' '
 	test_when_finished "rm -rf repo-clone-init-wt" &&
 	git clone upstream repo-clone-init-wt &&
 	(
@@ -353,6 +395,64 @@ test_expect_success 'git submodule init make gitdir relative' '
 		test_cmp expect actual &&
 		git config submodule.sub2.gitdir >actual &&
 		echo "../.git/worktrees/wt/modules/sub2" >expect &&
+		test_cmp expect actual &&
+
+		# Modify values so that they can be distinguished from the default
+		git config submodule.sub1.gitdir ../.git/worktrees/wt/modules/sub1_custom &&
+		# Use an absolute path to simulate a value written by older Git
+		git config submodule.sub2.gitdir "$(cd .. && pwd -P)/.git/worktrees/wt/modules/sub2_custom" &&
+
+		git config extensions.worktreeConfig true &&
+		git submodule init 2>err &&
+		test_must_be_empty err &&
+		git config --worktree submodule.sub1.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub1_custom" >expect &&
+		test_cmp expect actual &&
+		git config --worktree submodule.sub2.gitdir >actual &&
+		echo "$(cd .. && pwd -P)/.git/worktrees/wt/modules/sub2_custom" >expect &&
+		test_cmp expect actual &&
+
+		cd .. &&
+		git submodule init 2>err &&
+		test_grep "does not point to a gitdir for the current worktree" err &&
+		git config --worktree submodule.sub1.gitdir >actual &&
+		echo ".git/modules/sub1" >expect &&
+		test_cmp expect actual &&
+		git config --worktree submodule.sub2.gitdir >actual &&
+		echo ".git/modules/sub2" >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success SYMLINKS 'git submodule init inherits related repository config by resolving symlinks' '
+	test_when_finished "rm -rf repo-clone-init-symlink" &&
+	git clone upstream repo-clone-init-symlink &&
+	(
+		cd repo-clone-init-symlink &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git submodule init &&
+		git config submodule.sub1.gitdir >actual &&
+		echo ".git/modules/sub1" >expect &&
+		test_cmp expect actual &&
+		git config submodule.sub2.gitdir >actual &&
+		echo ".git/modules/sub2" >expect &&
+		test_cmp expect actual &&
+
+		ln -s ../repo-clone-init-symlink link &&
+		git config submodule.sub2.gitdir "$(pwd -P)/link/.git/modules/sub2" &&
+		git config extensions.worktreeConfig true &&
+
+		GIT_DIR=link/.git git submodule init sub1 2>err &&
+		test_must_be_empty err &&
+		git config --worktree submodule.sub1.gitdir >actual &&
+		git config --local submodule.sub1.gitdir >expect &&
+		test_cmp expect actual &&
+
+		git submodule init sub2 2>err &&
+		test_must_be_empty err &&
+		git config --worktree submodule.sub2.gitdir >actual &&
+		git config --local submodule.sub2.gitdir >expect &&
 		test_cmp expect actual
 	)
 '
-- 
gitgitgadget
