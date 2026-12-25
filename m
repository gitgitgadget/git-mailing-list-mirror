Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235331;
	b=Tfz8veRRhLpYDrqO5GmhX0dkn6vhaNJ6tTY5BAXPZ/1ThoDNVzfVc5RDK0F1FYGJBwd8
	 CMz4c4VrqgOJDiXaSPUKsh2JYMdxsHEkjhp97qunxN1YkchKyJ++UVE84vwr0niBTGAof
	 nbEhK0tZ62/vAgggsCexfyl8FKHDVd7XKhHClVl8Qkh+cpKmqiX5GtfI9YZDK3Hg+qqh9
	 iwV9uGhFYbVIKFWQZioF1BlvJmn8rcq40/gXiUCm0P5mo/LBPOqH+TUX7PS+RzBMHBpPf
	 XP6siXjUHTMaQoW9Dy2zksyN8d1mlrfMwbSGiwvYAW4Jgs69qKJadSxIUIeujyQlFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=v6dGHh7OhHJa9ry8V7xoL2Z2EYCd6Qjizj3VE16mKjA=;
	b=iUq6TqLEQcezofU2ACayCJeiRE2YWznragVGDRVysSHjKhQBSxo+T5V531t3ilAJARfZ
	 7MToj9Gbb4aRZqy7uEBP0xQP/02qQTLr3odp869k1iJKcQg/kU5WxOwNnJ2bEVHpU0F9V
	 zGYHbKnkGsXkdk+gENpgMv5LJqBjyaRvezhvBYVJ5xdaEkcPcJgkBlANlEl/d7k0Bn3og
	 cVqitMUhZhp4hknUKnh8d2bkQfBrdfao3gpNTtMjBB1+VPzdL1BFZoTWbFI2tNwuwOJBK
	 VPGBwPdBATsTwsXRl8+TvphRZY0vk3VxXbBQHaQ05E+/mfm/i0ogWsD1WRwtPHwW0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmD2JAAS;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3338606A682
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3338606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmD2JAAS
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1911928b3a.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235330; x=1798840130; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v6dGHh7OhHJa9ry8V7xoL2Z2EYCd6Qjizj3VE16mKjA=;
        b=kmD2JAAS8JHXXqTggefa8NFV/RH41odvg221CSUa8CxsxrD61cQl6XAnNCneE7qtn7
         9a+KM3sfabTsz5RQ4cbF9jpFR9rpZucC2GD++p0kH7XW6iQvBZEtEt65SJrhzl7/MX6G
         OnJJoXo8i7Qn78TnUy9DXslhVqpi1QKu5fGD++UQGpwZPNkIVUtQI6EcQL9+fM0MB6nn
         NQOawE8AR6MIKL6UY0zQB17tuJRbAHvz6RDDdUxV/b1tqlr5WzVORldW78W/UZXP2TAH
         t5s7UziCPoMoRnGEsZdVKw1n6RMsFP2x3AVlS4qVN0XXfYPX071s3+HGdVunTln0w2Dl
         bRxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235330; x=1798840130;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6dGHh7OhHJa9ry8V7xoL2Z2EYCd6Qjizj3VE16mKjA=;
        b=HGsjcgkiHWtbKyFtgzgXEUzfRAGHpQ+j1PuhaAOo5DQ1m/gL+SBfZ0jPGMabMwcZa/
         nBT5OPkLe2/p+pJpGBp17BpP5i8E5pooAzMVEOvXp4q1AQD00365ksHlOWGBc7WlvIca
         P83tGq6upJ4PKun3/JXcFz4kN9fJMJfMZeMZJBW1Qank4kuENGTbvHSTa/ubc679flqg
         6+MvCX9QiMyMxBhF8Lbi1YSP+e0abvCKpLqNfLwln2r323EDewE/0ke3sVeXwQyOl7Iu
         FmZmjZxjcAyrGNxsCqEsHdXdiprDZEaIY0nQKzKem9wfQEEXolFEJQAsjp+sKKpca/EO
         5Dsg==
X-Gm-Message-State: AB4q+uG68/vx0nVaNc/4zXknSf/sdi0aD6qR9fHQK0Ln5Rvp25ujiMvW
	wqlIPpI1KPXi9CVY6RNf/d4nB+o+5nq46KSssB6sRT4wH+J+AFbKgN7QJg+mzg==
X-Gm-Gg: AZFdTZe6M7Ld1IK59Vi07qscBqSE/vPAAhMjSAk5sFG1Py2Fp55SBL5kJXxM/DAT9Ke
	dLtCiAnefApMb4b228dCGS08hBtDa6MT7syuMgFFVvJDGTWoYrtNzQ4hzrlRi4JV4pJg0/cJ+Nq
	nC8kk6FM0bBQ6umP5kDnlT5/wOlfU9KaOpV6SMExqwEIEB4LXNSTLC+0wl5gM8+g6BggwHK5NGq
	7qNjs52FSvv+3MkIPu0uHVG/4m1XYTFbcSRcmBRXZdeH0ufNt+CUIOzuMmHixZuxQen3tq0gNPI
	i5Yt93zOQuZE5Sfto6K+YN2knDPYXUYTiRsxcspE3ywBfXl+nNPQ5kKXf2I4S6BybJvOTB6k/tu
	n2muUQnWnwgmA3VmL0RZk+VeHTk7bV8IZgeYq3BlFREUw/uwrCoazAxJ+1fHikzQeNn52zsOdM/
	vR6WxYgdAgV9DZjNeymtxq07NYq4UJirPvNTkKFz/SuJMKUNOXwhpyJ10610fJkm9GveNCz8QhU
	gcAUHUH/Y7hdGINUwYUmA0TV3somfs8KQKcQK4hwnrwSeSIfQ0Y/QS7uFLPUNPMKqFgd2Ms+NbT
	W9+vDpIkxhE9hTWQn5FbKsoTRfOnfK522bCkwBNjTCuYwuEjxA7fwgCkmSvj9T272j3kpVxQ1X8
	A0GOix2ONsb3dXO1/FyiAFAQXLGJRbA==
X-Received: by 2002:a05:6a00:a477:b0:8f2:3604:41c7 with SMTP id d2e1a72fcca58-8f26fc3715dmr6342053b3a.28.1798235329989;
        Fri, 25 Dec 2026 13:48:49 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-168.us-west-2.compute.amazonaws.com. [3.42.157.168])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm15268056b3a.41.2026.12.25.13.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:48:49 -0800 (PST)
Message-Id: <8e386a3106fa7130cee173eb64573ad531100220.1798235326.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 21:48:43 +0000
Subject: [PATCH v7 1/4] submodule: share repository-aware URL resolution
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
index e06a724ad9..f804fa7863 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -47,35 +47,6 @@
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
@@ -93,7 +64,7 @@ static int get_default_remote_submodule(const char *module_path, char **default_
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_relative_url(oldurl, NULL, 1);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 1);
 			free(oldurl);
 		}
 	}
@@ -291,23 +262,6 @@ static void module_list_active(struct module_list *list)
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
@@ -624,7 +578,7 @@ static void init_submodule(const char *path, const char *prefix,
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_relative_url(oldurl, NULL, 0);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 0);
 			free(oldurl);
 		}
 
@@ -1454,10 +1408,10 @@ static void sync_submodule(const char *path, const char *prefix,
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
@@ -2335,7 +2289,7 @@ static int prepare_to_clone_next_submodule(const struct cache_entry *ce,
 	if (repo_config_get_string_tmp(the_repository, sb.buf, &url)) {
 		if (sub->url && (starts_with_dot_slash(sub->url) ||
 				 starts_with_dot_dot_slash(sub->url))) {
-			url = resolve_relative_url(sub->url, NULL, 0);
+			url = resolve_submodule_url(the_repository, sub->url, NULL, 0);
 			need_free_url = 1;
 		} else
 			url = sub->url;
@@ -3767,7 +3721,7 @@ static int module_add(int argc, const char **argv, const char *prefix,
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

