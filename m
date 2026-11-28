Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884829;
	b=wtVpSy4P1NBDhySUPOLnEZisRjOV346I/zwIsWWB/+e27gHrYOzbym+4sDWQXpzinAHM
	 sPTBtDHC0OvotIlsnauLgrBaqXUn1CZI88X13QDtvT7crnXSnc+/6IfeeyGgmbGY8ELNT
	 vMx+BQfsgbMq9CHjFzSNdwhl/63FJAZjkqVx5yFtu/ZSYG25IkflHEDG6sWus185rS3wG
	 5IlFT2Ev1j5rKN8NvTyUyI0VGU/o7MMpw1rJWJ5aCVcbVhyen203kjm2K07Vb1+3ZUuJe
	 smEGmabxPYeN6qznGS3XZRVMohEW0IMEiQhqvqKB6h2qhUizk4hyPKkcnsMnZrb9KLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ECN27Zle4dY/PadAtIHXa/VfdWt+tjNay4JhwEjzaTA=;
	b=sbVh495cxAQCQnfgpzwBR+hW09GCSLNkrAwWVSG+7b4y+JNS/sV5FtX5/0SIDApUD7Gs
	 7wb/83HXZoUlSykQSBd2pImjj2WEZsyA+LVZ2t9QW+rkAXM8Q3KYHnVb9JGdETXgbQ/qz
	 2Z1UM7+SuJPEHEk2wB/TsO8isafaK1xlmF6E6Kkfclw3NbjPhiELDNrqnue/Qi/Zq63e3
	 v7SbEgBG8lEM/WHW3VhWRYG4eJNhTDgwziOiPY+4egUPfIWzURny5+2AqVzsYo39p8LKK
	 ftsxsgsUmbNBPHaPSWIemNzjasS5YDzU8b5gSKbhWT1MKjH3NcoimxuWAATHt9+xBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2upAP9z;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445B606A32A
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 16:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C445B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2upAP9z
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso78117437b3.2
        for <git@vger.kernel.org>; Sat, 28 Nov 2026 08:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795884828; x=1796489628; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ECN27Zle4dY/PadAtIHXa/VfdWt+tjNay4JhwEjzaTA=;
        b=g2upAP9ztxwVqha10aABH2fdUax8Ka9fZZGNW9hZXuen0OzeKxH33f1RGem1Zq7WBS
         HsNUxjiqFULoK5zd+lihGek9o0cnbrgf0B/NIBZJ0zwErxLAp+t4uL0sMZ/qnSsq6hom
         UC3ZUQ/YxbuWLO4LAvwpVrANveqZ7oUvGhgiuu0n8UBVu3fFBYvHzWDRyeN5r0olWDXd
         1jc7xLMaEzh1IJtPlzPZhSR0Aq9qYbYcFqgpZaKtt4e3vdQ7VogrxR7kkBFzWYvt7+p/
         ZKTctsPD8QPQ9E4zMfI3AJa3YpS6+5tv1OY2RSQJfHHoXsZvuRXxnwIV8UhPm08GXQ/l
         IMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884828; x=1796489628;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECN27Zle4dY/PadAtIHXa/VfdWt+tjNay4JhwEjzaTA=;
        b=wIcBGDrf3cCLpUiwH94mvjVa7Ru1X81qB1ZTxZSMpT29aTge2Fe5Hxc3+3yLsl+DWM
         Ps49VFKxCUiFMLO1UYFx0ypJDX4yUm3j67lPl80kTYZ3wPL9t4Gf2RO6jhftg164scWw
         3JgkbX1Ai/hLO0Oy2iOlFDfRReM/vYDSfWm6L5sV20oqoXsJU11BQwvRrTlbj92t7kCw
         wtq1OdwDEYA9GziZLR9QQM/5VChK9Uwt0YLEvhKKEbxOIRi109do59PnanPO9Y1OleQz
         TR770t30lMXK7iGQOJJZ2SbY1X5kMB/opamc9vb21wlV89iBKo1uoJUXAoiuoM0PCISc
         jFNQ==
X-Gm-Message-State: APuU4Z8cpcDsH3m+hLWNCj8y3Ah+cDo0Y7dGyqs0LXKaTTBMaoFE+QmP
	pDmUTiN7ZdQ09Q+cuv1blT9dOrThSE8GA+mu/hY3JJpo6BJXBPEgsfPEoCu+ME8O
X-Gm-Gg: AZFdTZfKykAjSW8EvEKYcnWUrU9Xti8Jps2Drh0L/74mLOVn8IfMbLHCGSDtOA2CeSg
	jNR4wj42IUQsjJmI/2lQo+yMQBf06We0ruE0ihpEprWkowFUgNCwrI+PCeNaNWAuUcDpS7aK1Ey
	ByEeAE3DJLMp8Ew0+B0PhDAFvvf/SspkVnVQNePJ23Hl5k0O21Vri2/J/X+DNlZsnZGG/Ji6+cI
	AVKxhz/oHrwUY455koIFI4QSXGKFdFINMl2ht9LNSdN9COH0Q+3/iUpxvPEAYWbqY3Qdmsz1MtY
	ePyRmShYyFA7sduzX3oEadOVMaqgvXBk8jv3sRq5pxGjclkHwu0fZXNVnLdS8D7dSG10ZocHbXV
	gEbrJ2mPkFfxET0fSkmaQ9OsEiJoBAz8MyI/CV84lVBPO+XXxFluL6VhZoviyz4ZGuTSeY2NGfi
	kJu6BUtAaPtY4ezwMqyXNEnol84R11ZF8YTPmKPNGwCEbI3iJRQwgpNPsEsnGLhFAjDiA2U5gE7
	b6GtXWVGb9LRsee5EaTRcKKpNAxm8hRkWqN7oUdb37QAd8Z5Cv8jX9D9G4igQuX3NwLbwBwwNIR
	JwCdKmIxukH6vXNau7i09sHZCqRyfk4iGw==
X-Received: by 2002:a05:690c:6d8b:b0:8b0:7c07:559e with SMTP id 00721157ae682-8b5204b53a4mr133613747b3.36.1795884827721;
        Sat, 28 Nov 2026 08:53:47 -0800 (PST)
Received: from [127.0.0.1] ([134.138.59.129])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028bfa2sm107332677b3.14.2026.11.28.08.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:53:47 -0800 (PST)
Message-Id: <ad4dafd82bb3759ab77805bb2fbc27ffd33c4e52.1795884822.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v4.git.git.1795884822.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v4.git.git.1795884822.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 16:53:41 +0000
Subject: [PATCH v4 2/3] submodule: make URL resolution repository-aware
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Pass the repository explicitly to resolve_submodule_url() instead
of relying on the_repository, and update existing callers. Resolve
relative URLs against the repository worktree when no default
remote URL is configured.

Keep this API change separate from moving the helpers. The
non-relative URL fast path is established in the preparatory
patch and remains independent of repository lookup.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 builtin/submodule--helper.c | 12 ++++++------
 submodule.c                 | 23 +++++++++--------------
 submodule.h                 | 12 +++++++++++-
 3 files changed, 26 insertions(+), 21 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index cc84968bd3..a05372bae8 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -63,7 +63,7 @@ static int get_default_remote_submodule(const char *module_path, char **default_
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_submodule_url(oldurl, NULL, 1);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 1);
 			free(oldurl);
 		}
 	}
@@ -577,7 +577,7 @@ static void init_submodule(const char *path, const char *prefix,
 		    starts_with_dot_slash(url)) {
 			char *oldurl = url;
 
-			url = resolve_submodule_url(oldurl, NULL, 0);
+			url = resolve_submodule_url(the_repository, oldurl, NULL, 0);
 			free(oldurl);
 		}
 
@@ -1409,8 +1409,8 @@ static void sync_submodule(const char *path, const char *prefix,
 		    starts_with_dot_slash(sub->url)) {
 			char *up_path = get_submodule_up_path(path);
 
-			sub_origin_url = resolve_submodule_url(sub->url, up_path, 1);
-			super_config_url = resolve_submodule_url(sub->url, NULL, 1);
+			sub_origin_url = resolve_submodule_url(the_repository, sub->url, up_path, 1);
+			super_config_url = resolve_submodule_url(the_repository, sub->url, NULL, 1);
 			free(up_path);
 		} else {
 			sub_origin_url = xstrdup(sub->url);
@@ -2288,7 +2288,7 @@ static int prepare_to_clone_next_submodule(const struct cache_entry *ce,
 	if (repo_config_get_string_tmp(the_repository, sb.buf, &url)) {
 		if (sub->url && (starts_with_dot_slash(sub->url) ||
 				 starts_with_dot_dot_slash(sub->url))) {
-			url = resolve_submodule_url(sub->url, NULL, 0);
+			url = resolve_submodule_url(the_repository, sub->url, NULL, 0);
 			need_free_url = 1;
 		} else
 			url = sub->url;
@@ -3715,7 +3715,7 @@ static int module_add(int argc, const char **argv, const char *prefix,
 			      "of the working tree"));
 
 		/* dereference source url relative to parent's url */
-		to_free = resolve_submodule_url(add_data.repo, NULL, 1);
+		to_free = resolve_submodule_url(the_repository, add_data.repo, NULL, 1);
 		add_data.realrepo = to_free;
 	} else if (is_dir_sep(add_data.repo[0]) || strchr(add_data.repo, ':')) {
 		add_data.realrepo = add_data.repo;
diff --git a/submodule.c b/submodule.c
index 9b7bb5c2f3..c8d95538d0 100644
--- a/submodule.c
+++ b/submodule.c
@@ -292,33 +292,28 @@ int is_submodule_active(struct repository *repo, const char *path)
 	return is_tree_submodule_active(repo, null_oid(the_hash_algo), path);
 }
 
-static char *get_default_remote(void)
-{
-	return xstrdup(repo_default_remote(the_repository));
-}
-
-char *resolve_submodule_url(const char *rel_url, const char *up_path, int quiet)
+char *resolve_submodule_url(struct repository *repo, const char *url,
+			    const char *up_path, int quiet)
 {
 	char *remoteurl, *resolved_url;
-	char *remote;
+	const char *remote;
 	struct strbuf remotesb = STRBUF_INIT;
 
-	if (!starts_with_dot_dot_slash(rel_url) && !starts_with_dot_slash(rel_url))
-		return xstrdup(rel_url);
+	if (!starts_with_dot_dot_slash(url) && !starts_with_dot_slash(url))
+		return xstrdup(url);
 
-	remote = get_default_remote();
+	remote = repo_default_remote(repo);
 	strbuf_addf(&remotesb, "remote.%s.url", remote);
-	if (repo_config_get_string(the_repository, remotesb.buf, &remoteurl)) {
+	if (repo_config_get_string(repo, remotesb.buf, &remoteurl)) {
 		if (!quiet)
 			warning(_("could not look up configuration '%s'. "
 				  "Assuming this repository is its own "
 				  "authoritative upstream."),
 				remotesb.buf);
-		remoteurl = xgetcwd();
+		remoteurl = repo->worktree ? xstrdup(repo->worktree) : xgetcwd();
 	}
-	resolved_url = relative_url(remoteurl, rel_url, up_path);
+	resolved_url = relative_url(remoteurl, url, up_path);
 
-	free(remote);
 	free(remoteurl);
 	strbuf_release(&remotesb);
 
diff --git a/submodule.h b/submodule.h
index 82972781b4..477091cd3c 100644
--- a/submodule.h
+++ b/submodule.h
@@ -62,7 +62,17 @@ int is_tree_submodule_active(struct repository *repo,
 			     const struct object_id *treeish_name,
 			     const char *path);
 int is_submodule_active(struct repository *repo, const char *path);
-char *resolve_submodule_url(const char *url, const char *up_path, int quiet);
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
 char *get_submodule_up_path(const char *path);
 /*
  * Determine if a submodule has been populated at a given 'path' by checking if
-- 
gitgitgadget

