Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542425;
	b=1BUSdoQLlUSyRWOFKIkP/gCeeDF3wWSa5yrEGh+8ZvDZqfWwR+2Ghx+HYybhHUdPPMhM
	 GHfBO4ToZ/axkpAr89GsxPy3UFjSSvTDdZNqa50G8M04DWorI6mICyPY+DhfZz4FM4YpH
	 VD8xGL7rEOrT7W4xkT0cAauE2TEJSpSjzqEafLvskt3a0A5yVxcxDyS94kt0V1+g2Kt0N
	 FpX1mjdlak1IunCEBR6GvsI/s7TC6irRfr4wuq4unkfUhBXjEgncs9zMfxx0lXldomaZt
	 DdJC8/eZkz+kT5yPuW9+ULzNk6TqBNcngXYG5Wlri/6wC4K850qxCGrEHvzrV3zeM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5SzGq3R+pLVUJUcRw+DpyCBZC/uwj8d84oS/hcPFA18=;
	b=n8o6WtuRLpz3IlneBsfsNDQIAnznLqbqBl4fxudOTVqIv/r+c5smArujvbcYox3Mvc6v
	 eVr9dagmPRMuLi21nm2JXulVoA9HHW6sPkvUiLdz8g25AsBmsUdm2KHu6eD4xAVJ+LBPZ
	 HqTr+2AYB0CfLxkDsLfiAqJApNtAXYK7UUPfSGig0V02ielbGeAi+X4c6x7SGyWUeeA2c
	 dJO1Pt66WDVb061g09HCZyzgAC/rvPgZJ7ddY17CPRGUx0HwIMLpLjj+pmqeqmuBQ7Rr9
	 tm2NCnU87VOt7akwIW3vmCCO5tfgYEZodXCvz4BAsIXuytUvYGqipASrGwCIzEbrKCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfzYR5hN;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18DD606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 07:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfzYR5hN
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so5831589eec.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 23:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542424; x=1797147224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SzGq3R+pLVUJUcRw+DpyCBZC/uwj8d84oS/hcPFA18=;
        b=KfzYR5hNaxlYOZvLMulu/uxveeWd6sQUD/xJKVxRcnk0eW7kxObnYEM6kxfuYSmgiz
         Y6VQLNlnUFwmMRIhaNWCUaTJ7mEGPpMcg+3n9YmDTPoVEwl7BS9Ie0SB+cOM+83uRaeG
         hwQMYzP6481UC+sPogvKdFXYBPZpTP4KJFJ4F68OGBjCGlcIiDig5zpFlt2B49CsLOx1
         KiVEs/Y1dyxq/QKYEXiJtgB4TGYBiCYoBsNjTsK+MHqCUuR1QzU+uEV4YupmMHrl7+p5
         44TZTcdmIJoTMKEifYLvWpaexcIqdOVs3niy9FAlPa+sGHpS5YQ+P/EDPZYH90GiAy8O
         NbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542424; x=1797147224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5SzGq3R+pLVUJUcRw+DpyCBZC/uwj8d84oS/hcPFA18=;
        b=j8r6Twevk83unoQ+OeRe78Zzp3C9la9wHaomcbTYY8hOLyxCdELP1SwXLzAf7waC9h
         PZEnhIQGNtV1JgVGkYxfT62OkPPsjtXLngnoxq6YmbEier0vlSdiCiPlVyvMFHILhXp/
         S9wUj4T56CIY+l5z3HGEhIX/gn8MLYDqFZ3RbG6UcAmkJtmx2wWt4C1zFczTGz5T6mhz
         Rzamitd9VgGZkbFtKnfB6j78NGcuI905nDqmwK30orINpzvttC2WYytzG+4KEkb9zhCJ
         vHg/v/NiHNN/NK8Jdtvb+waNVQzCwzh3MH60KoH39G9Ta3tdRvFKumev+sz46xsRhFAN
         edSQ==
X-Gm-Message-State: AB4q+uEk/7F0MNDRRqpvmH1FItZIdT0UGCIv9tZW5icrtUxoYrSgGS/f
	aG/WEOBhQtpENdJRBdCdqAXHTcXvKMPGAybjWeGL7n27BcIi1XtfqBjzu5ChCrJUUj0=
X-Gm-Gg: AZFdTZejgFD9ILQxy703K7Y+PmBGRJFnzMI74QfBRHi1Edhwh1pPsAaLyfH2uuD+2w0
	Hoj0iIyI8UayE6aknxH7KT/2kerUisWRVQjS5q28mnHScb0a++y16wQHBqjsXyZFDJ2lkQJ0q2V
	EA+fl5QCM8Qu63JLdxEkll0ld1PJYtjvIA0nQvN8dXsrDxptCHbaC7JLQHmcyK+EyKzFSPZdo6b
	gYPpZZ0GG1iZlfsThgE7F3m6EJMYxUZDveIj1cT1jjjVhHltKymrweqF1DLcNcGzzfF4TadoTiu
	ahnFs9RnS5h9KBSL03eC4jKieJDR/eL9F17V8JwAJIT9qdf55NsWrWzJPWuxTYz6HWnuxeWwBXX
	3p9FBDWQq3vg4jORQjsiTWouvEIKqI2mMYk6PLVEdr5ixXcNIx+cn+6PNo/wzf5qDu68lsB2sWb
	t9oq8HGAuzkJmcAog7c4NVDnBMIwxXEv4L5ItSjJvNrQkM5Nd0Xk/z7VWxps4/Q24OlnC740ANW
	a+EKSk+yOP/KQtdym4AkCzq1929r7lNjwd1H6l5chbs7sYKrKmQGDjCdpGVo8NH+07hc5W93IUR
	R4paWocRAXJdKgJelphLlF24qahqMb8GP/NOGVJiql5Ybdu7ah9DeW9nVqaN7Iji5Z+fVnlhJFL
	vE0aYeai2sBpEdtbpXSfNzikh7LClYXx/xdKIAmPV6w==
X-Received: by 2002:a05:7301:10c7:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-387521691dcmr9713671eec.10.1796542423810;
        Sat, 05 Dec 2026 23:33:43 -0800 (PST)
Received: from zibuyu-fedora ([154.16.183.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm26156021eec.6.2026.12.05.23.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:33:43 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: git@vger.kernel.org
Cc: Ruilin Mao <zibuyu423@gmail.com>,
	ben.knoble@gmail.com,
	newren@gmail.com,
	adrian.ratiu@collabora.com
Subject: [PATCH v2] unpack-trees: reject missing submodules early
Date: Sun,  6 Dec 2026 15:33:10 +0800
Message-ID: <20261206073310.579266-1-zibuyu423@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203093210.3341204-1-zibuyu423@gmail.com>
References: <20261203093210.3341204-1-zibuyu423@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A project removes a submodule. A user who then clones the project with
--recurse-submodules does not get that submodule's repository.

Checking out an older commit with --recurse-submodules writes its
.gitmodules file before discovering that the repository is missing.
Checkout fails with HEAD unchanged and a modified working tree.

Check that each active submodule scheduled for checkout is available
before updating the working tree. Use the incoming .gitmodules mapping
when checkout replaces it, and tell the user how to retry.

Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
---
v2: Clarify the commit message and update the author name. Diff unchanged.

 Documentation/git-checkout.adoc |  5 +++
 submodule-config.c              | 49 ++++++++++++++++++++++++++
 submodule-config.h              |  3 ++
 submodule.c                     | 61 +++++++++++++++++++++++++--------
 submodule.h                     |  2 ++
 t/t2013-checkout-submodule.sh   | 30 ++++++++++++++++
 unpack-trees.c                  |  4 +++
 7 files changed, 140 insertions(+), 14 deletions(-)

diff --git a/Documentation/git-checkout.adoc b/Documentation/git-checkout.adoc
index a8b3b8c2e2..56bd69db0a 100644
--- a/Documentation/git-checkout.adoc
+++ b/Documentation/git-checkout.adoc
@@ -308,6 +308,11 @@ include::diff-context-options.adoc[]
 	is used, submodules working trees will not be updated.
 	Just like linkgit:git-submodule[1], this will detach `HEAD` of the
 	submodule.
++
+When switching to a commit that adds an active submodule, checkout needs
+the submodule's repository to be available locally. If it is missing,
+retry with `--no-recurse-submodules`, then run
+`git submodule update --init --recursive` to populate the submodules.
 
 `--overlay`::
 `--no-overlay`::
diff --git a/submodule-config.c b/submodule-config.c
index 37c3be377b..a61899b5b7 100644
--- a/submodule-config.c
+++ b/submodule-config.c
@@ -15,6 +15,7 @@
 #include "odb.h"
 #include "odb/source.h"
 #include "parse-options.h"
+#include "read-cache.h"
 #include "thread-utils.h"
 #include "tree-walk.h"
 #include "url.h"
@@ -878,6 +879,54 @@ const struct submodule *submodule_from_path(struct repository *r,
 	return config_from(r, r->submodule_cache, treeish_name, path, lookup_path);
 }
 
+int verify_submodules_available(struct index_state *istate)
+{
+	struct repository *repo = istate->repo;
+	struct submodule_cache cache = { 0 };
+	const struct object_id *gitmodules_oid = NULL;
+	const struct object_id *worktree = null_oid(repo->hash_algo);
+	int pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
+	int ret = 0;
+
+	if (pos >= 0 && (istate->cache[pos]->ce_flags & CE_UPDATE))
+		gitmodules_oid = &istate->cache[pos]->oid;
+
+	for (unsigned int i = 0; i < istate->cache_nr; i++) {
+		const struct cache_entry *ce = istate->cache[i];
+		const struct submodule *sub;
+
+		if (!(ce->ce_flags & CE_UPDATE) || !S_ISGITLINK(ce->ce_mode))
+			continue;
+		/*
+		 * Read the incoming mapping without replacing the mapping
+		 * that check_updates() still needs to remove old submodules.
+		 */
+		if (gitmodules_oid && !cache.initialized) {
+			struct parse_config_parameter data = {
+				.cache = &cache,
+				.gitmodules_oid = worktree,
+				.overwrite = 1,
+			};
+			submodule_cache_init(&cache);
+			ret = git_config_from_blob_oid(parse_config, GITMODULES_FILE,
+						       repo, gitmodules_oid, &data,
+						       CONFIG_SCOPE_SUBMODULE);
+			if (ret < 0)
+				break;
+		}
+		if (gitmodules_oid)
+			sub = cache_lookup_path(&cache, worktree, ce->name);
+		else
+			sub = submodule_from_path(repo, worktree, ce->name);
+		if (sub && check_submodule_available(repo, sub)) {
+			ret = -1;
+			break;
+		}
+	}
+	submodule_cache_clear(&cache);
+	return ret;
+}
+
 /**
  * Used internally by submodules_of_tree(). Recurses into 'treeish_name'
  * and appends submodule entries to 'out'. The submodule_cache expects
diff --git a/submodule-config.h b/submodule-config.h
index 755570d5d1..5351c7b4f3 100644
--- a/submodule-config.h
+++ b/submodule-config.h
@@ -75,6 +75,9 @@ const struct submodule *submodule_from_path(struct repository *r,
 					    const struct object_id *commit_or_tree,
 					    const char *path);
 
+/* Check active gitlinks before writing any pending worktree updates. */
+int verify_submodules_available(struct index_state *istate);
+
 /**
  * Use these to free the internally cached values.
  */
diff --git a/submodule.c b/submodule.c
index 6fcb606f7e..c1e4758544 100644
--- a/submodule.c
+++ b/submodule.c
@@ -236,17 +236,13 @@ int option_parse_recurse_submodules_worktree_updater(const struct option *opt,
  * ie, the config looks like: "[submodule] active\n".
  * Since that is an invalid pathspec, we should inform the user.
  */
-int is_tree_submodule_active(struct repository *repo,
-			     const struct object_id *treeish_name,
-			     const char *path)
+static int is_submodule_active_config(struct repository *repo,
+				      const struct submodule *module)
 {
 	int ret = 0;
 	char *key = NULL;
 	char *value = NULL;
 	const struct string_list *sl;
-	const struct submodule *module;
-
-	module = submodule_from_path(repo, treeish_name, path);
 
 	/* early return if there isn't a path->module mapping */
 	if (!module)
@@ -271,7 +267,8 @@ int is_tree_submodule_active(struct repository *repo,
 		}
 
 		parse_pathspec(&ps, 0, 0, NULL, args.v);
-		ret = match_pathspec(repo->index, &ps, path, strlen(path), 0, NULL, 1);
+		ret = match_pathspec(repo->index, &ps, module->path, strlen(module->path),
+				     0, NULL, 1);
 
 		strvec_clear(&args);
 		clear_pathspec(&ps);
@@ -287,6 +284,14 @@ int is_tree_submodule_active(struct repository *repo,
 	return ret;
 }
 
+int is_tree_submodule_active(struct repository *repo,
+			     const struct object_id *treeish_name,
+			     const char *path)
+{
+	return is_submodule_active_config(repo,
+					  submodule_from_path(repo, treeish_name, path));
+}
+
 int is_submodule_active(struct repository *repo, const char *path)
 {
 	return is_tree_submodule_active(repo, null_oid(the_hash_algo), path);
@@ -2734,8 +2739,8 @@ int submodule_to_gitdir(struct repository *repo,
 	return ret;
 }
 
-void submodule_name_to_gitdir(struct strbuf *buf, struct repository *r,
-			      const char *submodule_name)
+static int submodule_name_to_gitdir_gently(struct strbuf *buf, struct repository *r,
+					   const char *submodule_name)
 {
 	if (!r->repository_format_submodule_path_cfg) {
 		/*
@@ -2754,11 +2759,7 @@ void submodule_name_to_gitdir(struct strbuf *buf, struct repository *r,
 		FREE_AND_NULL(key);
 
 		if (ret)
-			die(_("the 'submodule.%s.gitdir' config does not exist for module '%s'. "
-			      "Please ensure it is set, for example by running something like: "
-			      "'git config submodule.%s.gitdir .git/modules/%s'. For details "
-			      "see the extensions.submodulePathConfig documentation."),
-			    submodule_name, submodule_name, submodule_name, submodule_name);
+			return -1;
 
 		strbuf_addstr(buf, gitdir);
 	}
@@ -2770,4 +2771,36 @@ void submodule_name_to_gitdir(struct strbuf *buf, struct repository *r,
 		die(_("refusing to create/use '%s' in another submodule's "
 		      " git dir."), buf->buf);
 	}
+	return 0;
+}
+
+void submodule_name_to_gitdir(struct strbuf *buf, struct repository *r,
+			      const char *submodule_name)
+{
+	if (submodule_name_to_gitdir_gently(buf, r, submodule_name))
+		die(_("the 'submodule.%s.gitdir' config does not exist for module '%s'. "
+		      "Please ensure it is set, for example by running something like: "
+		      "'git config submodule.%s.gitdir .git/modules/%s'. For details "
+		      "see the extensions.submodulePathConfig documentation."),
+		    submodule_name, submodule_name, submodule_name, submodule_name);
+}
+
+int check_submodule_available(struct repository *repo, const struct submodule *sub)
+{
+	struct strbuf gitdir = STRBUF_INIT;
+	int err, ret = 0;
+
+	if (!is_submodule_active_config(repo, sub) ||
+	    is_submodule_populated_gently(sub->path, &err))
+		return 0;
+
+	if (submodule_name_to_gitdir_gently(&gitdir, repo, sub->name) ||
+	    !is_git_directory(gitdir.buf)) {
+		ret = error(_("submodule '%s' is not available locally"), sub->path);
+		advise_if_enabled(ADVICE_SUBMODULES_NOT_UPDATED,
+				  _("Retry without recursing into submodules, then run\n"
+				    "'git submodule update --init --recursive'."));
+	}
+	strbuf_release(&gitdir);
+	return ret;
 }
diff --git a/submodule.h b/submodule.h
index b10e16e6c0..ae04a8b1db 100644
--- a/submodule.h
+++ b/submodule.h
@@ -12,6 +12,7 @@ struct remote;
 struct repository;
 struct string_list;
 struct strbuf;
+struct submodule;
 
 enum submodule_recurse_mode {
 	RECURSE_SUBMODULES_ONLY = -5,
@@ -69,6 +70,7 @@ int is_submodule_active(struct repository *repo, const char *path);
  * Otherwise the return error code is the same as of resolve_gitdir_gently.
  */
 int is_submodule_populated_gently(const char *path, int *return_error_code);
+int check_submodule_available(struct repository *repo, const struct submodule *sub);
 void die_in_unpopulated_submodule(struct index_state *istate,
 				  const char *prefix);
 void die_path_inside_submodule(struct index_state *istate,
diff --git a/t/t2013-checkout-submodule.sh b/t/t2013-checkout-submodule.sh
index b2bdd1fcb4..4fdf2a6306 100755
--- a/t/t2013-checkout-submodule.sh
+++ b/t/t2013-checkout-submodule.sh
@@ -63,6 +63,36 @@ test_expect_success '"checkout <submodule>" honors submodule.*.ignore from .git/
 	test_must_be_empty actual
 '
 
+for path_config in false true
+do
+	test_expect_success "recursive checkout of a missing submodule (submodulePathConfig=$path_config)" '
+		prolog &&
+		git clone -c extensions.submodulePathConfig=$path_config \
+			--recurse-submodules -b remove_sub1 submodule_update_repo fresh-$path_config &&
+		(
+			cd fresh-$path_config &&
+			test_must_fail git checkout --recurse-submodules origin/add_sub1 2>../err &&
+			test_cmp_rev HEAD origin/remove_sub1 &&
+			git status --porcelain >../status &&
+			test_must_be_empty ../status &&
+			test_path_is_missing sub1 &&
+			test_grep "sub1.*not available locally" ../err &&
+			test_grep "git submodule update --init --recursive" ../err &&
+			git checkout --no-recurse-submodules origin/add_sub1 &&
+			git submodule update --init --recursive &&
+			test_submodule_content sub1 HEAD
+		)
+	'
+done
+
+test_expect_success 'recursive checkout skips missing submodules outside the active pathspec' '
+	prolog &&
+	git clone --recurse-submodules=other -b remove_sub1 submodule_update_repo selective &&
+	git -C selective checkout --recurse-submodules origin/add_sub1 &&
+	test_dir_is_empty selective/sub1 &&
+	test_dir_is_empty selective/uninitialized_sub
+'
+
 KNOWN_FAILURE_DIRECTORY_SUBMODULE_CONFLICTS=1
 test_submodule_switch_recursing_with_args "checkout"
 
diff --git a/unpack-trees.c b/unpack-trees.c
index 1802809ad3..e42a8983ad 100644
--- a/unpack-trees.c
+++ b/unpack-trees.c
@@ -2075,6 +2075,10 @@ int unpack_trees(unsigned len, struct tree_desc *t, struct unpack_trees_options
 		}
 	}
 
+	if (o->update && should_update_submodules() &&
+	    verify_submodules_available(&o->internal.result))
+		goto return_failed;
+
 	ret = check_updates(o, &o->internal.result) ? (-2) : 0;
 	if (o->dst_index) {
 		move_index_extensions(&o->internal.result, o->src_index);
