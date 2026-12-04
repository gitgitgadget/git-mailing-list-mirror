Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389094;
	b=mzntrdPB2y/rEBTb/H5+XK6YKFk+NUt/z8oUac8fvl2UB9XnbXycvWOrq5fb3ipoTHIl
	 8keWEh2KifCY0RfRyyrLCCxn1nVEmR+Ilu/JyLDjcCFUZhlzpV7MEDaZvjIENpXRgeqcU
	 KK7Mma9OLf7AMSlIs3E0ja9qD2kAJQBOBzH4boKKtpIrQgSRMSluM3+QqJB981GjhOpDv
	 BjODicWGgancVawnp8WF017RM0Lrh4WusrB2tGD3KrntegPTG568NJ6dwk1nUYMgiRtbp
	 bZjUQR+wig9//7x82RQIue9yvnZAyDYyVkGlcWxSfiiDf1WX2briRzgWIWqyNLhze2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
	b=iXoQc5RNSCEKyMJOZPNDz7CJP9dADDMhT/julKQcyyQhPU4htaIqx5B+ATHQm56ooJCM
	 fzgiBFiSY8B05YhxlmuiZmHg8Q5xhC7gsW5Na2uw2GZQL2oXq4UR/sehOB+f6mlXSguYt
	 u7grx8S9EnRUSl9/d6PhwZ2hWmJD9SDUKOAsZYYzfOu6ULo3eCIYZK7NYphXsoro1ZlDZ
	 XcVR20Zf3H5ET8ME/SZ+RKdxdmq5v1mEsTMmqSqM266nOP2ctEmr923Btw3xulnM+BndR
	 ArGbLhfs9wRzIiDKtNuUOtoWUp9Bkh2wAgKX6jgvZg9QeaugWRQgiV7YEbOtfIyw0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6uRRPtA;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F00A606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 12:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F00A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6uRRPtA
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0634667aaso11780305ad.0
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 04:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389093; x=1796993893; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
        b=k6uRRPtAMecBeSuuL7Xfr1qDJQNH7BAKXU5n7FU0QgVc+RlQF9qm4afwRg7F3r4/6W
         spRVMNRHgBGGJ9+231j2V9tI9kD3sCstlOFwtQX41kiXtxNY79iHNE1jNhIg8pTSASjl
         sLb88LhAhsWCo2A7iciv8xAdGskOTRPmePTQeJilfS+ZxsCg602Yg6B7RJDKI7DslATB
         jhDzD8VvO5LD5drF406xGcBL6Z47dkuSkKAJfazqPT13d+dtp+fSmVFjt5w1KUKwucT+
         66MTBvHpd6cCpyYibLj5+0048h+I7Cig2tYf4mGMBUhK+9FeoVME5gPE50JoaP/Q/TQn
         9reA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389093; x=1796993893;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
        b=CLHCkQvRmb4Ej3tePr04BgjM9W+WmDlHN28FoDFeH/elTT51A58GwBHTzZCLhpZrOR
         2iuPAopi73i+akaGL43KXgGVS/fgoy6F5jk1GmelncPmIokb5Fa/gofKzDIOIGpGsKx0
         q6KkDdWU0WyP/2RcwB96brwv00KSYOs8gKxNbSHENG81dJ5UDjJwuHHGlRuS6ouavuWA
         vUW9Vq8TQ7xiBM29YM1jM3V3ymPWHGTfsKjYk3Arx5sKYxmvadxrHN0VHYktUddXQKYh
         /WFZs2PHJ4CMYmNKO8/AwVkNVxH5qVt0e1q4H57Lq9OXDoajPL7n4zYRzFsoFEBHGfJD
         4NgA==
X-Gm-Message-State: AB4q+uGkN5yDH4pc1jaq73Q49hco9jQsFAZxVm2lOy2WUImlxLlqbGd8
	AmDHJRFACLd4CtK3bSBYEn3YDN5VprYSLeeLd+zEBe5tnpNL3Ixf+BaSq8fmyQ==
X-Gm-Gg: AZFdTZcLU/iDdva7jQyJ8jo+GYIND6spOvcjQAPsCYJKpcNDXMYX480yPClgXtgaL1c
	7EfF0TpPLJ0YDGxpnRZ3C2hf2sUJtZwgWfc4RYmquYQFyfi1t4Uha3591Haju20CK0lYyO3qlBK
	Hs1+j5cTXZVH55GWz+84+88cbP4oDdTSsePekzPstztkx5b1BCTMysaLsYSbedTU4os3+ASEcc/
	yKyogZOw0XVan/A8wPgV43PrMBScfrZ+hvSRyjYi66LdUcwqSkCeOxB/CT2WoGxUVgP8ILL51jy
	/Kqbxy/YrHRbB0m1pcEIH0bWaPIQjVKa+1Gd++caR7DgmgbdbvlwtDZGx0K9z3LNaYtizujzvWj
	NENlASBW0RFVg6dgmYKQ4lcUQsCKrJCnh+qu7PmCfjrbmbB/YENTyK8h9ZGnDfa5VAzgIJbrwmV
	Nn56i8F/0nC9vGoXQZn0q8ychyh9ETduBMGogy6vIOpVD56Bg3lJHdzvtdjtFfM/LwiXYNK9I0P
	mRyQUJXjoW5NzlAScwwNv0xsYD4ZT0vdpcTT4kFn00V56jQFwig82vISFIXFB3NrNtkESWUuPlW
	7TF46jtdRma7j6GYo+W3s6AqCNGetLxQ
X-Received: by 2002:a17:903:1a8e:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f1ba2a6afemr13044975ad.24.1796389093213;
        Fri, 04 Dec 2026 04:58:13 -0800 (PST)
Received: from [127.0.0.1] ([4.149.246.120])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm1877035ad.41.2026.12.04.04.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:58:12 -0800 (PST)
Message-Id: <35d9d09ebea6fa065b8266dcd87bf71f44594458.1796389090.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 12:58:07 +0000
Subject: [PATCH v6 1/4] submodule: share repository-aware URL resolution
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Status must resolve relative submodule URLs against the same remote as
git submodule sync. Move the resolver into common submodule code and
pass the repository explicitly, preserving existing helper behavior.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 builtin/submodule--helper.c | 60 +++++--------------------------------
 submodule.c                 | 45 ++++++++++++++++++++++++++++
 submodule.h                 | 12 ++++++++
 3 files changed, 64 insertions(+), 53 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index 461b682d0d..a05372bae8 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -46,35 +46,6 @@
 typedef void (*each_submodule_fn)(const struct cache_entry *list_item,
 				  void *cb_data);
 
-static char *get_default_remote(void)
-{
-	return xstrdup(repo_default_remote(the_repository));
-}
-
-static char *resolve_relative_url(const char *rel_url, const char *up_path, int quiet)
-{
-	char *remoteurl, *resolved_url;
-	char *remote = get_default_remote();
-	struct strbuf remotesb = STRBUF_INIT;
-
-	strbuf_addf(&remotesb, "remote.%s.url", remote);
-	if (repo_config_get_string(the_repository, remotesb.buf, &remoteurl)) {
-		if (!quiet)
-			warning(_("could not look up configuration '%s'. "
-				  "Assuming this repository is its own "
-				  "authoritative upstream."),
-				remotesb.buf);
-		remoteurl = xgetcwd();
-	}
-	resolved_url = relative_url(remoteurl, rel_url, up_path);
-
-	free(remote);
-	free(remoteurl);
-	strbuf_release(&remotesb);
-
-	return resolved_url;
-}
-
 static int get_default_remote_submodule(const char *module_path, char **default_remote)
 {
 	const struct submodule *sub;
@@ -92,7 +63,7 @@ static int get_default_remote_submodule(const char *module_path, char **default_
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_relative_url(oldurl, NULL, 1);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 1);
 			free(oldurl);
 		}
 	}
@@ -290,23 +261,6 @@ static void module_list_active(struct module_list *list)
 	*list = active_modules;
 }
 
-static char *get_up_path(const char *path)
-{
-	struct strbuf sb = STRBUF_INIT;
-
-	strbuf_addstrings(&sb, "../", count_slashes(path));
-
-	/*
-	 * Check if 'path' ends with slash or not
-	 * for having the same output for dir/sub_dir
-	 * and dir/sub_dir/
-	 */
-	if (!is_dir_sep(path[strlen(path) - 1]))
-		strbuf_addstr(&sb, "../");
-
-	return strbuf_detach(&sb, NULL);
-}
-
 static void for_each_listed_submodule(const struct module_list *list,
 				      each_submodule_fn fn, void *cb_data)
 {
@@ -623,7 +577,7 @@ static void init_submodule(const char *path, const char *prefix,
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_relative_url(oldurl, NULL, 0);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 0);
 			free(oldurl);
 		}
 
@@ -1453,10 +1407,10 @@ static void sync_submodule(const char *path, const char *prefix,
 	if (sub && sub->url) {
 		if (starts_with_dot_dot_slash(sub->url) ||
 		    starts_with_dot_slash(sub->url)) {
-			char *up_path = get_up_path(path);
+			char *up_path = get_submodule_up_path(path);
 
-			sub_origin_url = resolve_relative_url(sub->url, up_path, 1);
-			super_config_url = resolve_relative_url(sub->url, NULL, 1);
+			sub_origin_url = resolve_submodule_url(the_repository, sub->url, up_path, 1);
+			super_config_url = resolve_submodule_url(the_repository, sub->url, NULL, 1);
 			free(up_path);
 		} else {
 			sub_origin_url = xstrdup(sub->url);
@@ -2334,7 +2288,7 @@ static int prepare_to_clone_next_submodule(const struct cache_entry *ce,
 	if (repo_config_get_string_tmp(the_repository, sb.buf, &url)) {
 		if (sub->url && (starts_with_dot_slash(sub->url) ||
 				 starts_with_dot_dot_slash(sub->url))) {
-			url = resolve_relative_url(sub->url, NULL, 0);
+			url = resolve_submodule_url(the_repository, sub->url, NULL, 0);
 			need_free_url = 1;
 		} else
 			url = sub->url;
@@ -3761,7 +3715,7 @@ static int module_add(int argc, const char **argv, const char *prefix,
 			      "of the working tree"));
 
 		/* dereference source url relative to parent's url */
-		to_free = resolve_relative_url(add_data.repo, NULL, 1);
+		to_free = resolve_submodule_url(the_repository, add_data.repo, NULL, 1);
 		add_data.realrepo = to_free;
 	} else if (is_dir_sep(add_data.repo[0]) || strchr(add_data.repo, ':')) {
 		add_data.realrepo = add_data.repo;
diff --git a/submodule.c b/submodule.c
index a74d1925aa..c8d95538d0 100644
--- a/submodule.c
+++ b/submodule.c
@@ -292,6 +292,51 @@ int is_submodule_active(struct repository *repo, const char *path)
 	return is_tree_submodule_active(repo, null_oid(the_hash_algo), path);
 }
 
+char *resolve_submodule_url(struct repository *repo, const char *url,
+			    const char *up_path, int quiet)
+{
+	char *remoteurl, *resolved_url;
+	const char *remote;
+	struct strbuf remotesb = STRBUF_INIT;
+
+	if (!starts_with_dot_dot_slash(url) && !starts_with_dot_slash(url))
+		return xstrdup(url);
+
+	remote = repo_default_remote(repo);
+	strbuf_addf(&remotesb, "remote.%s.url", remote);
+	if (repo_config_get_string(repo, remotesb.buf, &remoteurl)) {
+		if (!quiet)
+			warning(_("could not look up configuration '%s'. "
+				  "Assuming this repository is its own "
+				  "authoritative upstream."),
+				remotesb.buf);
+		remoteurl = repo->worktree ? xstrdup(repo->worktree) : xgetcwd();
+	}
+	resolved_url = relative_url(remoteurl, url, up_path);
+
+	free(remoteurl);
+	strbuf_release(&remotesb);
+
+	return resolved_url;
+}
+
+char *get_submodule_up_path(const char *path)
+{
+	struct strbuf sb = STRBUF_INIT;
+
+	strbuf_addstrings(&sb, "../", count_slashes(path));
+
+	/*
+	 * Check if 'path' ends with slash or not
+	 * for having the same output for dir/sub_dir
+	 * and dir/sub_dir/
+	 */
+	if (!is_dir_sep(path[strlen(path) - 1]))
+		strbuf_addstr(&sb, "../");
+
+	return strbuf_detach(&sb, NULL);
+}
+
 int is_submodule_populated_gently(const char *path, int *return_error_code)
 {
 	int ret = 0;
diff --git a/submodule.h b/submodule.h
index 1a465a1208..477091cd3c 100644
--- a/submodule.h
+++ b/submodule.h
@@ -62,6 +62,18 @@ int is_tree_submodule_active(struct repository *repo,
 			     const struct object_id *treeish_name,
 			     const char *path);
 int is_submodule_active(struct repository *repo, const char *path);
+/*
+ * Resolve a relative submodule URL against the superproject's default remote.
+ * 'url' must be non-NULL; 'up_path' may be NULL. The caller must free the
+ * returned string.
+ */
+char *resolve_submodule_url(struct repository *repo, const char *url,
+			    const char *up_path, int quiet);
+/*
+ * Return the path prefix from a submodule back to its superproject. 'path'
+ * must be non-NULL and non-empty. The caller must free the returned string.
+ */
+char *get_submodule_up_path(const char *path);
 /*
  * Determine if a submodule has been populated at a given 'path' by checking if
  * the <path>/.git resolves to a valid git repository.
-- 
gitgitgadget

