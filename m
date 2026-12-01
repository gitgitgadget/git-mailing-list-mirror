Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159342;
	b=5hLb03LC3NnJC3UlgpuwDKAjzPI+459ejCH+tD/RsjzvsnBNKHFOV55cKFOqqFgb4wax
	 BOE4yRJpLVCGmdTrlS5hE1MoXsOXHaf3tJoHN7uq4S9KAS/5hfQieIdD2g3SXVbeoPu/x
	 nDfX2sEleQajXsN48HNvJ5I52/naFktgCrpACBLq9RUTn0f4Fz6E8ktFfDws0oUhUENp7
	 A5huN1iBBmK7OvjxBsPKEq4lIhc01CUq5Ddeg6MTdALqiaArhnEtx0No07usxnRhH9Xe6
	 tLvN9VJ2vRlasKqSIV6pqag73O22wNpRgQOsOAKTSgHTrA6IMC0EsuFMft39DTrbhgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
	b=KpN1PbtJ/vr/PVLejAO3YEy13Tm14Wo1Pp5SdbrpH5sSarG2s8rV+6Qef9o5QK/+LVcu
	 9OpDd553yfs0Kef66bgY9QI0MwaLB33JtlybpoWJizNwLs2YGYgmEuH9vaclvt4D0cPxp
	 /eAwt3Ow6h130pBRpjThe0aVsMBzYDrddhY0fu9vgsZwn5rOwDnFvoGQyCs1dwDL/aFmN
	 23AfrRghxstSQWnw4uHWlgs2sEsACe7eOENAj6rioGuIFQYxXTGBTkSELUfhlpNHrcZS9
	 x5kfpmg12fYiUlVIXEjVW0I8u1b2LlHeK21kDTjyxMvyzcGxj2uufxEA/RrNJghTkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mPPNYrV/";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EAB606A32A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 21:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EAB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPPNYrV/
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2626350a91.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 13:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159341; x=1796764141; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
        b=mPPNYrV/a+qenzLNlXVLvRrrs08ksHF68la+6OyF/daEPPBVbxEQiR5sWmvje+zITJ
         njf4zk2+99/QZh6k9jbiA0WWYKeQXvKKsM8cTPuDGt/W7malROkDGzJKFRHp3/PYQrPy
         2PSVtKE8WXbeQyezAgVBE5RoCxIhQgdS9OU68pzIdF0RRCGTXvta7ROG2e94hjUAOmbP
         RHzDnyly/tDpoaK/8ikMmS5aSNyYoNM5s+4lDcbq7Z6pkHiPoRdGvIGNbCphamcRdhFX
         PsoR87WXCIKOJ8R8wkReWc9kCEQPU3I4uLFDzZmkNURcnKz5ZOlFJMdIwm6gO4+ltXNg
         NyjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159341; x=1796764141;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uFL1olJpjv0zjpYnWmwbo9VL1E7MuRiW7+am3/Qy6R4=;
        b=Vs1wOodJyltkBYvl8vnOFid1nscNQECslg05p/jXrObHZWXyYDwltUNKTzH7rhc5dx
         BIq/47Iv7SfMwCd3/dKjDxR9M9qlrjZXFIXI77d+x8QjGAEUWJIpRW5Ip/0M9Zfn0O98
         UcOUz/KHLulVnBlpO+6WEjtIFtFetUf30lSHwDZmhadPr4y8QWz5h3HoZjwVSNPuoOZe
         ctVW4i08ff+9+BBm2be7jS7+Uh5mzFQdJgzyauZniVcRjpRqwu42qTHtb6ngpX1wOV6M
         MYUVL4Vrjsg8ecchbXmH/DJadjFDdsG78cxCVrPOccXIuZ8sF2PiMWsuC4bPv1TIuUzO
         wcyw==
X-Gm-Message-State: APuU4Z9hBs57jufUvrqL3oYPdfinGf8GqG1eOShOd+tr1v3RsFFBjIlf
	S5uQWyN3TsceunvCdhPKTaYdsWDM3zsx0zezL3+KqGchkADJbduQdVBouwznvQ==
X-Gm-Gg: AZFdTZdqCsRaArC7NN8Jgodxwjkf3VdnshfMCNAVkK7+24/zhhbwVBD2qtT4Gf6phgO
	dNaYcIhuxorYqj09F7F6y1enMegT5PsCBTf0NcKzYKPyKKfXYrjBJbnZvCBqJU3NUqztgpMc+sr
	ajV2djGJer/FMRBtppyHA3T5STkj0ZqTv0oUL6pLr7026uYl7SEPwEn7/IkjThcMTsZkbxo6X7j
	seoxrEzY2uswxbtLwBQEmGS6Vqbj2q+a9NmWf/3B9jmuYhhnkTzJgJeBfj3l9dCkPwSFCK+Ia34
	DKHOsP0kjD2x1IjpbbKvZRNixK2fH/RCpj+Kl00+zuxmGygjX9pDXgSk03/X/AHjDSrF3MSMhq6
	kzS9L1NqR4kf6IFjwdJHzn1zL95Uzb+Suie0yO2kXGSKLSg9sLDwH+q/eqDJhmuGAj6PwKGEw87
	HqGeCEZ2FTQlzLl43ytMasaAQxSDODDyqaJtFUl352dwrSZMxqTe6mjjLmEEfVu7q3phjsXfwIr
	xzxSmnbHAwjqxyIQrZ5dvucsr4BfoGm0e7QClOJ5uoJvQgaAh5pXBEcJqC35TK6Ss4qt1MH2XGK
	CzwDSNY8r8aAJ1uciRFYHrUk9GUym66ua7ig/N3GqXZBir+jexfw2h3NfBA7CIPGtDAAKv57ZMN
	8oRhoGw==
X-Received: by 2002:a17:90b:2e49:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b41c90811fmr37148040a91.25.1796159341204;
        Tue, 01 Dec 2026 13:09:01 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-20.us-west-2.compute.amazonaws.com. [3.42.157.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm62581181a91.16.2026.12.01.13.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:09:00 -0800 (PST)
Message-Id: <35d9d09ebea6fa065b8266dcd87bf71f44594458.1796159338.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v5.git.git.1796159338.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v5.git.git.1796159338.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 01 Dec 2026 21:08:55 +0000
Subject: [PATCH v5 1/4] submodule: share repository-aware URL resolution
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

