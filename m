Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827848;
	b=DWaazkS3ebpLHbEbyZRSJHcCZT2xdrUCpmJ1VckKt5fxOm/0J7Usr/1ZRVN7MmvS7cP2
	 3OZLh9M2rekCbsjt/Hrm7ZMcL+wi3RXy85+QCzAWBlbjbjUjFBdqMTZ7xnEA+EucrTqt7
	 eah34h6HJjp26l+2mILYmI18oMXBTkdj6N7SeMUV9qXUhIEeiKMzODV7JI9qu8JkQZmHe
	 /XYpx6Nc8vC3TKO8/BJYb5sUsSrBB5nOexjsdKJP9N2+Pxj74Kt1jUpQga7DxRhiXtIbJ
	 Jgv5ogJIeQtZQQB2/85msoc1WUNqDJ8hDxTfk0PgCpyFH6xN2AOCU1m0xotecNB7fTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=kc/3UH42aX8/q3jghG6AeNs3H7AJyrxnenqk4T8VX+I=;
	b=pmsTZlpEh2uKM/AuzwS/7/CAml6p9Yd/LiRTgyGKb12GPdBBiYGlhCR9+qsj6pisiHMv
	 HJdtndZVshpunLxTVL6Fb5xRC9R+E7mN8ZW1zrxSr7UO/XFdgavUk3Xin/U0df0vq1O2M
	 pFkNyvdnJ75OyNa+XSmogp7tCiJqUwk2JH24JTLQ/h7PgO6FARgnUHCEb6pbgvOz6W7mV
	 DYObRzdO7MjWeF6ETFPtepEQFJ/6FKzl0Yfjz8KHmOqZbnO6dlM4JVaSxO85wAnNKiQu9
	 6Q/nLIn9gpPoeE48gpecbNPmz3J/XsD3UGrUXfUMs2Uf7XPyLO0FYhtYZ0Sp16Mj7zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OIW7/cJw";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA94606A681
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA94606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIW7/cJw
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ac798b8bbso548168eaf.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827847; x=1797432647; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kc/3UH42aX8/q3jghG6AeNs3H7AJyrxnenqk4T8VX+I=;
        b=OIW7/cJwlMoODynJ2+zcHsMmH8hfcdksEcptSdkINtX4GfH27usYHvfYf5hiGaccLj
         F9MFuKeGDUQ43vZ/32Y1uxAOLgLXElNms8F6wxYDtSLL0mJMJlevYoRUW5CDnegTa4iv
         ESYgLDeMAtn8HuxpG/8uFQxjo/Camm1x+lk/Du0Vsy/QPI1Bn2HenRJmzpA+0VsJPn3Q
         TCsUJ3xDiJWCqHI/vKpze6ZsmaV+4Y8T8GOsLkaCCTZks90hX84ThjEAKNH2jNLA0O9+
         mEipkY67+IxCYpQVKy4YepPUSm4w+5OWOnjuYS51ZVK3f8g/Vf427g+oWcKVUGU0Pt5n
         rUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827847; x=1797432647;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc/3UH42aX8/q3jghG6AeNs3H7AJyrxnenqk4T8VX+I=;
        b=oL2s0bvqchbsB++Lu5iEPPQOlFtltODZ+aq6qu05wlDaGAglttyw7sZ28IxonrSD5R
         qrL346f7DwrA1zCorPf08/LA+/EH0caraXRve4A44lS9NN5A157hZAitQ45cr5JNVd12
         K/xAI0sh78UwKN4wn+StsqZwvkDFQZt/SSZgric8oZIK7i+hmLOdTbsTpSqm2pzSCgIW
         rK76B3/w2DRbhtQ5kIvo+BPZqtTfkrpPHzJINV+NI+xNA4RUI7F9eu74zJUPxsKXYVbo
         +zxNXKTRZt7xkPAO5vlg11rL34Use812//G3+iRzZHxJk0ZI8uYXWL4F9AViL40eRfDi
         r7mA==
X-Gm-Message-State: APuU4Z+Bsyx7zR8q4t19FqdnmzUY7glgll6fE01zIo9GdoYDUc3cdNZr
	OKAMkXpnMdPLpKPfkFXwq914ix1B8d4ffcipGRJjcrMac5Mt5peNvP47NImCltO8
X-Gm-Gg: AZFdTZcqb0nP3jB1uU2rfe/gZg01TRE9TWZjzljqMZIh2wq0BaKQYW49OeVOoRm7X5o
	4iY+gHtQfiLPivzCloOQXnOgeIDO5pOsjEV7QUbzax5LqFlGk9evEuERxKdskmzz95yrVBhbiP7
	SI0mB/f7oYmagOTV29FdL5u9JMeJMW+tPoVulrRJ3Jq1AriMtdwJN+Jk1xOtHD/SBD3H1GIoCe6
	MNWuWyxByFXz2viGaZ4GZCfbfc5H2miUEwpeIGF36IzuDS4hsQPLQE1h+lHBlPGX7nL/judZw63
	4jNw0tiXecywIk/9+GGkj3c39zetpzjH6Cmx76hvjqjGIhFCD3Q9elofukwfSMe9vK+b0yuZfbw
	ocn3BxYqs8sDR4E8hpZ5I9Kvew5Kyjl41LOhwAO+ro5CO9oPnKpIeJMOLbUJ19LmMN/JFYFIlkF
	ihKPQQN19QL4QdWd2Qn7aIiFJZmcCKs/Ls77V2G4zUM7ckU9mObJk9q46S1M07/Y9dvJ+HDwCc2
	Mq3rY1UqyhujZyKP1L3TBR6Ss+C/fRmHclZ8fkkMm8bIGJneHQrt0F3kjTvbr22qMGDRc4SsmxG
	l+kaqHfDSUk2INMKGl0W5LA0CRBjZkB/
X-Received: by 2002:a05:6820:a709:10b0:6e2:2dcf:2cd4 with SMTP id 006d021491bc7-71c29b70a81mr1385878eaf.16.1796827846909;
        Wed, 09 Dec 2026 06:50:46 -0800 (PST)
Received: from [127.0.0.1] ([20.40.212.244])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm2075165fac.15.2026.12.09.06.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:45 -0800 (PST)
Message-Id: <54c34e396bccfa9b83a1efb947fb283dc87aacf3.1796827838.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:50:37 +0000
Subject: [PATCH v5 3/4] submodule: store settings in worktree config when
 enabled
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

Submodule URLs can differ between branches. For example, one branch
may use the upstream repository while another uses a fork for the same
submodule. When these branches are checked out in separate worktrees,
storing `submodule.<name>.url` in the shared repository config
prevents each worktree from using its own URL.

Store submodule settings such as `submodule.<name>.active` and
`submodule.<name>.url` in the worktree config when
`extensions.worktreeConfig` is enabled.

Settings shared between worktrees can remain in the repository
config. When such a setting exists there, 'git submodule deinit' sets
`submodule.<name>.active` to false in the worktree config to
unregister the submodule.

Unlike other settings, `submodule.<name>.gitdir` must not be shared
between worktrees. Different commits in the superproject may record
different commits for the same submodule. If the gitdir is shared, the
submodule worktrees end up sharing the same `HEAD` and index, causing
Git commands to behave incorrectly. Therefore, store this setting in
the worktree config and exclude it from the config copied by 'git
worktree add'.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 Documentation/config/extensions.adoc       |   9 ++
 Documentation/config/submodule.adoc        |  19 ++-
 Documentation/gitsubmodules.adoc           |  26 +++-
 builtin/submodule--helper.c                |  43 +++---
 builtin/worktree.c                         |  23 +++
 t/t2405-worktree-submodule.sh              | 157 +++++++++++++++++++++
 t/t7425-submodule-gitdir-path-extension.sh |  49 +++++++
 7 files changed, 300 insertions(+), 26 deletions(-)

diff --git a/Documentation/config/extensions.adoc b/Documentation/config/extensions.adoc
index 4f3a66a454..5dc6475cfe 100644
--- a/Documentation/config/extensions.adoc
+++ b/Documentation/config/extensions.adoc
@@ -169,5 +169,14 @@ these config values on a per-worktree basis, and uses the
 worktree independently. See linkgit:git-sparse-checkout[1] for more
 details.
 +
+Submodule configuration is also affected by this extension.
+The `submodule.<name>.gitdir` variable must be worktree-specific, as
+each worktree must use a separate gitdir for the same submodule.
+Other submodule configuration variables may be shared between worktrees,
+but Git commands that update submodule configuration store these
+variables in the worktree-specific `config.worktree` file when this
+extension is enabled, so that each worktree can have its own submodule
+configuration.
++
 For historical reasons, this extension is respected regardless of the
 `core.repositoryFormatVersion` setting.
diff --git a/Documentation/config/submodule.adoc b/Documentation/config/submodule.adoc
index 4c424017b4..352f2d0a63 100644
--- a/Documentation/config/submodule.adoc
+++ b/Documentation/config/submodule.adoc
@@ -1,11 +1,16 @@
 submodule.<name>.url::
 	The URL for a submodule. This variable is copied from the .gitmodules
-	file to the git config via 'git submodule init'. The user can change
-	the configured URL before obtaining the submodule via 'git submodule
+	file to the git config via 'git submodule init'. 'git submodule add'
+	also sets this variable in the git config. The user can change the
+	configured URL before obtaining the submodule via 'git submodule
 	update'. If neither submodule.<name>.active nor submodule.active are
 	set, the presence of this variable is used as a fallback to indicate
 	whether the submodule is of interest to git commands.
 	See linkgit:git-submodule[1] and linkgit:gitmodules[5] for details.
+	When `extensions.worktreeConfig` is enabled, 'git submodule add',
+	'git submodule init' and 'git submodule sync' store this setting in
+	the current worktree's config (`config.worktree`). See
+	linkgit:git-config[1] for details.
 
 submodule.<name>.update::
 	The method by which a submodule is updated by 'git submodule update',
@@ -16,6 +21,9 @@ submodule.<name>.update::
 	and `pull.rebase` are more specific. It is populated by
 	`git submodule init` from the linkgit:gitmodules[5] file.
 	See description of 'update' command in linkgit:git-submodule[1].
+	When `extensions.worktreeConfig` is enabled, 'git submodule init'
+	stores this setting in the current worktree's config
+	(`config.worktree`). See linkgit:git-config[1] for details.
 
 submodule.<name>.branch::
 	The remote branch name for a submodule, used by `git submodule
@@ -52,13 +60,18 @@ submodule.<name>.active::
 	commands.  This config option takes precedence over the
 	submodule.active config option. See linkgit:gitsubmodules[7] for
 	details.
+	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
+	this setting in the current worktree's config (`config.worktree`). See
+	linkgit:git-config[1] for details.
 
 submodule.<name>.gitdir::
 	This sets the gitdir path for submodule <name>. This configuration is
 	respected when `extensions.submodulePathConfig` is enabled, otherwise it
 	has no effect. When enabled, this config becomes the single source of
 	truth for submodule gitdir paths and Git will error if it is missing.
-	See linkgit:git-config[1] for details.
+	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
+	this setting in the current worktree's config (`config.worktree`). See
+	linkgit:git-config[1] for details.
 
 submodule.active::
 	A repeated field which contains a pathspec used to match against a
diff --git a/Documentation/gitsubmodules.adoc b/Documentation/gitsubmodules.adoc
index 8e8165637b..a18d565bc6 100644
--- a/Documentation/gitsubmodules.adoc
+++ b/Documentation/gitsubmodules.adoc
@@ -102,8 +102,9 @@ check if the submodule has any changes not published to any remote. The
 remotes are configured in the submodule as usual in the `$GIT_DIR/config`
 file.
 
- * The configuration file `$GIT_DIR/config` in the superproject.
-   Git only recurses into active submodules
+ * The configuration files `$GIT_DIR/config` and, when the
+   `extensions.worktreeConfig` extension is enabled, `$GIT_DIR/config.worktree`
+   in the superproject. Git only recurses into active submodules
    (see <<ACTIVE_SUBMODULES,"ACTIVE SUBMODULES">> section below).
 +
 If the submodule is not yet initialized, then the configuration
@@ -123,6 +124,21 @@ If the submodule has never been initialized, this is the only place
 where submodule configuration is found. It serves as the last fallback
 to specify where to obtain the submodule from.
 
+MULTIPLE WORKTREES
+------------------
+
+When using multiple worktrees, it is recommended to enable the
+`extensions.worktreeConfig` extension. Without this extension,
+submodule configuration is shared between worktrees, which can
+cause unexpected interactions. For example, if different branches
+use different URLs for a submodule, a URL configured in one
+worktree may be used by another worktree, preventing it from
+fetching the required commits.
+
+Enabling this extension allows Git commands to store submodule
+configuration in each worktree's `config.worktree` file, keeping
+the configuration independent between worktrees.
+
 [[FORMS]]
 FORMS
 -----
@@ -150,8 +166,10 @@ The directory which is supposed to be the working directory is empty instead.
 +
 A submodule can be deinitialized by running `git submodule deinit`.
 Besides emptying the working directory, this command only modifies
-the superproject's `$GIT_DIR/config` file, so the superproject's history
-is not affected. This can be undone using `git submodule init`.
+the superproject's configuration file (`$GIT_DIR/config` or
+`$GIT_DIR/config.worktree`, depending on whether the
+`extensions.worktreeConfig` extension is enabled), so the superproject's
+history is not affected. This can be undone using `git submodule init`.
 
  * Deleted submodule: A submodule can be deleted by running
 `git rm <submodule-path> && git commit`. This can be undone
diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index 2bfcee1d9f..c64846e56b 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -498,7 +498,7 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
 		return 0;
 	}
 
-	if (repo_config_set_gently(the_repository, key, gitdir_path->buf)) {
+	if (repo_config_set_worktree_gently(the_repository, key, gitdir_path->buf)) {
 		free(key);
 		return -1;
 	}
@@ -612,15 +612,10 @@ static void init_submodule(const char *path, const char *prefix,
 		die(_("No url found for submodule path '%s' in .gitmodules"),
 			displaypath);
 
-	/*
-	 * NEEDSWORK: In a multi-working-tree world, this needs to be
-	 * set in the per-worktree config.
-	 *
-	 * Set active flag for the submodule being initialized
-	 */
+	/* Set active flag for the submodule being initialized */
 	if (!is_submodule_active(the_repository, path)) {
 		strbuf_addf(&sb, "submodule.%s.active", sub->name);
-		repo_config_set_gently(the_repository, sb.buf, "true");
+		repo_config_set_worktree_gently(the_repository, sb.buf, "true");
 		strbuf_reset(&sb);
 	}
 
@@ -646,7 +641,7 @@ static void init_submodule(const char *path, const char *prefix,
 			free(oldurl);
 		}
 
-		if (repo_config_set_gently(the_repository, sb.buf, url))
+		if (repo_config_set_worktree_gently(the_repository, sb.buf, url))
 			die(_("Failed to register url for submodule path '%s'"),
 			    displaypath);
 		if (!(flags & OPT_QUIET))
@@ -668,7 +663,7 @@ static void init_submodule(const char *path, const char *prefix,
 			upd = submodule_update_type_to_string(sub->update_strategy.type);
 		}
 
-		if (repo_config_set_gently(the_repository, sb.buf, upd))
+		if (repo_config_set_worktree_gently(the_repository, sb.buf, upd))
 			die(_("Failed to register update mode for submodule path '%s'"), displaypath);
 	}
 
@@ -1494,7 +1489,7 @@ static void sync_submodule(const char *path, const char *prefix,
 
 	strbuf_reset(&sb);
 	strbuf_addf(&sb, "submodule.%s.url", sub->name);
-	if (repo_config_set_gently(the_repository, sb.buf, super_config_url))
+	if (repo_config_set_worktree_gently(the_repository, sb.buf, super_config_url))
 		die(_("failed to register url for submodule path '%s'"),
 		      displaypath);
 
@@ -1673,17 +1668,31 @@ static void deinit_submodule(const char *path, const char *prefix,
 
 	/* remove the .git/config entries (unless the user already did it) */
 	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
+		char *file = the_repository->repository_format_worktree_config ?
+		  repo_git_path(the_repository, "config.worktree") :
+		  repo_git_path(the_repository, "config");
 		char *sub_key = xstrfmt("submodule.%s", sub->name);
 
 		/*
 		 * remove the whole section so we have a clean state when
 		 * the user later decides to init this submodule again
 		 */
-		repo_config_rename_section_in_file(the_repository, NULL, sub_key, NULL);
+		repo_config_rename_section_in_file(the_repository, file, sub_key, NULL);
 		if (!(flags & OPT_QUIET))
 			printf(_("Submodule '%s' (%s) unregistered for path '%s'\n"),
 				 sub->name, sub->url, displaypath);
+		free(file);
 		free(sub_key);
+
+		if (the_repository->repository_format_worktree_config) {
+			char *key = xstrfmt("submodule.%s.active", sub->name);
+
+			repo_config_clear(the_repository);
+			if (is_submodule_active(the_repository, path))
+				repo_config_set_worktree_gently(the_repository,
+								key, "false");
+			free(key);
+		}
 	}
 
 cleanup:
@@ -3588,7 +3597,7 @@ static void configure_added_submodule(struct add_data *add_data)
 	int matched = 0;
 
 	key = xstrfmt("submodule.%s.url", add_data->sm_name);
-	repo_config_set_gently(the_repository, key, add_data->realrepo);
+	repo_config_set_worktree_gently(the_repository, key, add_data->realrepo);
 	free(key);
 
 	add_submod.git_cmd = 1;
@@ -3618,10 +3627,6 @@ static void configure_added_submodule(struct add_data *add_data)
 	if (run_command(&add_gitmodules))
 		die(_("Failed to register submodule '%s'"), add_data->sm_path);
 
-	/*
-	 * NEEDSWORK: In a multi-working-tree world this needs to be
-	 * set in the per-worktree config.
-	 */
 	/*
 	 * NEEDSWORK: In the longer run, we need to get rid of this
 	 * pattern of querying "submodule.active" before calling
@@ -3635,7 +3640,7 @@ static void configure_added_submodule(struct add_data *add_data)
 		 * current configured pathspec, set the submodule's active flag
 		 */
 		key = xstrfmt("submodule.%s.active", add_data->sm_name);
-		repo_config_set_gently(the_repository, key, "true");
+		repo_config_set_worktree_gently(the_repository, key, "true");
 		free(key);
 	} else {
 		for (size_t i = 0; i < values->nr; i++) {
@@ -3647,7 +3652,7 @@ static void configure_added_submodule(struct add_data *add_data)
 		}
 		if (!matched) { /* no pattern matched -> force-enable */
 			key = xstrfmt("submodule.%s.active", add_data->sm_name);
-			repo_config_set_gently(the_repository, key, "true");
+			repo_config_set_worktree_gently(the_repository, key, "true");
 			free(key);
 		}
 	}
diff --git a/builtin/worktree.c b/builtin/worktree.c
index 203456bd23..85962428f1 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -363,6 +363,9 @@ static void copy_filtered_worktree_config(const char *worktree_git_dir)
 	if (file_exists(from_file)) {
 		struct config_set cs = { { 0 } };
 		int bare;
+		struct string_list keys = STRING_LIST_INIT_DUP;
+		struct string_list_item *item;
+		unsigned int i;
 
 		if (safe_create_leading_directories(the_repository, to_file) ||
 			copy_file(the_repository, to_file, from_file, 0666)) {
@@ -386,6 +389,26 @@ static void copy_filtered_worktree_config(const char *worktree_git_dir)
 			error(_("failed to unset '%s' in '%s'"),
 				"core.worktree", to_file);
 
+		/* unset "submodule.*.gitdir" */
+		for (i = 0; i < cs.list.nr; i++) {
+			const char *var = cs.list.items[i].e->key;
+			const char *subsection, *key;
+			size_t subsection_len;
+
+			if (!parse_config_key(var, "submodule",
+					      &subsection, &subsection_len, &key) &&
+			    subsection && !strcmp(key, "gitdir"))
+				string_list_insert(&keys, var);
+		}
+		for_each_string_list_item(item, &keys) {
+			if (repo_config_set_multivar_in_file_gently(
+				the_repository, to_file, item->string,
+				NULL, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE))
+				error(_("failed to unset '%s' in '%s'"),
+				      item->string, to_file);
+		}
+		string_list_clear(&keys, 0);
+
 		git_configset_clear(&cs);
 	}
 
diff --git a/t/t2405-worktree-submodule.sh b/t/t2405-worktree-submodule.sh
index f5c94d490b..9bd8fda77c 100755
--- a/t/t2405-worktree-submodule.sh
+++ b/t/t2405-worktree-submodule.sh
@@ -91,4 +91,161 @@ test_expect_success 'unsetting core.worktree does not prevent running commands d
 	git -C main/.git/worktrees/checkout-recurse/modules/sub log
 '
 
+test_expect_success 'submodule config in worktree config' '
+	test_when_finished "rm -rf wt-config" &&
+	git clone "$base_path/origin/main" wt-config &&
+	(
+		cd wt-config &&
+		git config extensions.worktreeConfig true &&
+		git worktree add wt &&
+		cat .git/config >.git/expect-config &&
+
+		git submodule update --init &&
+		test_cmp .git/expect-config .git/config &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub.url >actual &&
+		test_cmp expect actual &&
+
+		git submodule deinit sub &&
+		test_cmp .git/expect-config .git/config &&
+		test_must_be_empty .git/config.worktree &&
+
+		git submodule add ../sub sub2 &&
+		test_cmp .git/expect-config .git/config &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub2.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub2.url >actual &&
+		test_cmp expect actual &&
+
+		git config --file=.gitmodules submodule.sub2.url new_url &&
+		git submodule sync &&
+		test_cmp .git/expect-config .git/config &&
+		echo "new_url" >expect &&
+		git config --worktree submodule.sub2.url >actual &&
+		test_cmp expect actual &&
+
+		cd wt &&
+
+		git submodule update --init &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub.url >actual &&
+		test_cmp expect actual &&
+
+		git submodule deinit sub &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		test_must_be_empty ../.git/worktrees/wt/config.worktree &&
+
+		git submodule add ../sub sub2 &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub2.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub2.url >actual &&
+		test_cmp expect actual &&
+
+		git config --file=.gitmodules submodule.sub2.url new_url &&
+		git submodule sync &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		echo "new_url" >expect &&
+		git config --worktree submodule.sub2.url >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'deinit overwrites active config' '
+	test_when_finished "rm -rf repo-wt-config" &&
+	git clone "$base_path/origin/main" repo-wt-config &&
+	(
+		cd repo-wt-config &&
+		git submodule update --init &&
+		git config extensions.worktreeConfig true &&
+		git worktree add wt &&
+		cat .git/config >.git/expect-config &&
+
+		git submodule deinit sub &&
+		test_cmp .git/expect-config .git/config &&
+		echo "false" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+
+		cd wt &&
+
+		git submodule deinit sub &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		echo "false" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'deinit overwrites active config (name != path)' '
+	test_when_finished "rm -rf repo-wt-config" &&
+	git clone "$base_path/origin/main" repo-wt-config &&
+	(
+		cd repo-wt-config &&
+		git submodule update --init &&
+		git mv sub sub_ &&
+		git commit -m "move submodule" &&
+		git config extensions.worktreeConfig true &&
+		git worktree add wt &&
+		cat .git/config >.git/expect-config &&
+
+		git submodule deinit sub_ &&
+		test_cmp .git/expect-config .git/config &&
+		echo "false" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+
+		cd wt &&
+
+		git submodule deinit sub_ &&
+		test_cmp ../.git/expect-config ../.git/config &&
+		echo "false" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'do not copy gitdir in config.worktree' '
+	test_when_finished "rm -rf copy-wt-config" &&
+	git clone "$base_path/origin/main" copy-wt-config &&
+	(
+		cd copy-wt-config &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git config extensions.worktreeConfig true &&
+
+		git submodule update --init &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub.url >actual &&
+		test_cmp expect actual &&
+		echo ".git/modules/sub" >expect &&
+		git config --worktree submodule.sub.gitdir >actual &&
+		test_cmp expect actual &&
+
+		git worktree add wt &&
+		cd wt &&
+		echo "true" >expect &&
+		git config --worktree submodule.sub.active >actual &&
+		test_cmp expect actual &&
+		echo "$base_path/origin/sub" >expect &&
+		git config --worktree submodule.sub.url >actual &&
+		test_cmp expect actual &&
+		test_must_fail git config --worktree submodule.sub.gitdir
+	)
+'
+
 test_done
diff --git a/t/t7425-submodule-gitdir-path-extension.sh b/t/t7425-submodule-gitdir-path-extension.sh
index 65a61edb09..590febcafd 100755
--- a/t/t7425-submodule-gitdir-path-extension.sh
+++ b/t/t7425-submodule-gitdir-path-extension.sh
@@ -88,6 +88,55 @@ test_expect_success 'gitdir config path is relative for both absolute and relati
 	)
 '
 
+test_expect_success 'gitdir for the main worktree is stored in worktree config' '
+	test_when_finished "rm -rf relative-cfg-path-test-main" &&
+	git init -b main relative-cfg-path-test-main &&
+	(
+		cd relative-cfg-path-test-main &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git config extensions.worktreeConfig true &&
+
+		# Test with absolute URL
+		git submodule add "$TRASH_DIRECTORY/new-sub" sub-abs &&
+		git config --worktree submodule.sub-abs.gitdir >actual &&
+		echo ".git/modules/sub-abs" >expect &&
+		test_cmp expect actual &&
+
+		# Test with relative URL
+		git submodule add ../new-sub sub-rel &&
+		git config --worktree submodule.sub-rel.gitdir >actual &&
+		echo ".git/modules/sub-rel" >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'gitdir for a linked worktree is stored in worktree config' '
+	test_when_finished "rm -rf relative-cfg-path-test-wt" &&
+	git init -b main relative-cfg-path-test-wt &&
+	(
+		cd relative-cfg-path-test-wt &&
+		git config core.repositoryformatversion 1 &&
+		git config extensions.submodulePathConfig true &&
+		git config extensions.worktreeConfig true &&
+
+		git worktree add wt &&
+		cd wt &&
+
+		# Test with absolute URL
+		git submodule add "$TRASH_DIRECTORY/new-sub" sub-abs &&
+		git config --worktree submodule.sub-abs.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub-abs" >expect &&
+		test_cmp expect actual &&
+
+		# Test with relative URL
+		git submodule add ../../new-sub sub-rel &&
+		git config --worktree submodule.sub-rel.gitdir >actual &&
+		echo "../.git/worktrees/wt/modules/sub-rel" >expect &&
+		test_cmp expect actual
+	)
+'
+
 test_expect_success 'clone from repo with both legacy and new-style submodules' '
 	git clone --recurse-submodules main cloned-non-extension &&
 	(
-- 
gitgitgadget

