Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235336;
	b=nCKDufSl8ShYdkJy60aEn1rlALZPN1fqZWMlAuqxijT4TtlPirfyHvXlr+4XebZpLWa+
	 lY5/Tw2XDqvm1bxaa79I8I7jtPhv3YSx8V8vnCQMYpFo2nBLse7eEaPs+WLh0aT1L/xjN
	 S75UBfuBILLGx819bri0o11NZDwzQjYpRXoC/5IW8m/CMwB52eeLim91kYDMcIpLB7iqY
	 ZfZyK+1x8pueWzNBvA/wEptJUDs2p5zH8Tf2tbhDi3ojtGZSovMbVH1dwiIu8omNN2zs8
	 icnKm827Wt55fqvrZCggsQXBpkXP8S3y8Q/xLpZcnPmsTpOZstSTtLw7pfyhBCzNEfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=/7z0lmL9KKFFZEXCTll4h9upQXUTn12WOBj4fyjP1Hg=;
	b=zOKFFocobyzeJjvt7vCflUUP7ZpUSgwq4Yps+rAzAOlZVS1KynfBqi/iWV7vwFs1Ixjk
	 j0okGzeDHS4eIJS6MEvAFGfrdWgsKUIF2x+N78O0EYlwKlua4a+23OhFBuPvMYZux7/J+
	 qvpY1S2i01LWYUo0Lb3kKWD/3W0Hn8+A0M9cJNK+WAmu1FwVk+7lLHflMoMOf0wRKiYaQ
	 X+oAM1hPyeaiFefwMpAdijLw0j+Ww6ly2mEpm/XJPM9JzNHroXFEOxnSdmTppOWHZYVds
	 sR4jXA6ZIh+58I5kFWqONuWhj0n6AEDiq5d2tfPNfgZa8soWy/WWZGnsTJ/mAbhW00g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeYYiEvS;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1FF606A689
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1FF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeYYiEvS
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b877050391so1927798a91.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235334; x=1798840134; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/7z0lmL9KKFFZEXCTll4h9upQXUTn12WOBj4fyjP1Hg=;
        b=AeYYiEvS2/wG2Qi3Jeg6icAeh11kq248hi92AztV+L1lKT0NPXMQqg5OVsIlbuQ/m/
         w/Recsz8QmTPuP1CQ9AYJDBsVu7rsfKnuSIalpKS/hNcYd0/YOe+R0gmzRK9yp1rO1i7
         ur6Orvd+cGlKhzjJGOY6kV8EXLJMFOh5+n4CNjHLLP/qDgvl9tjo5Bcf0o99pPMCD5YT
         h8d3YQ0YtRVTMeY2mk72w5EbGwUFdy0OVEf3iTcBa7yny9DzND4sIJ1U0cHojN0nZ/rC
         ydPP9kU3B1uilGNWz/38XBqBUbmOzVZcRhXW9AhHXuI/QpYwYxMxRZwcGnUHBOwN8/tY
         wsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235334; x=1798840134;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7z0lmL9KKFFZEXCTll4h9upQXUTn12WOBj4fyjP1Hg=;
        b=t56UgVQutL1rqeDIp9AnwGpvpTR2WiJ79PtyqqMFTZolyDq1Wdl/Itl/Jynqlp71KK
         I2Vk6S1/YFz++F+OWftGhY3FC5lbOdlHNblI17w5QoqlW5MCse+zGxbxNJa0QH2k0blR
         WJIO5eEilHNEglhtRizVB4O2heIuev6mdFkxnZdTIezl8+FP6AqO1BsZhDO1+Lxlqshf
         6/TG2NLTf7F32Nhy8spsLdeFaptgBibSkmj6aUJjBVbhuuoDlh83VPCaTK87Q7H81OxL
         X2ViIgyDK8cdn0ISi70bzA3dh7RYf+DZOK96C1bymKoTlU35CnbdciNk+3Oja1AhSRx2
         HFYg==
X-Gm-Message-State: AB4q+uEheFZDzUYnHtvKfBpS/6emqiN2WCi6cPbQ9OtMwJtPmfYtOFn0
	M0EsMbhsuRiDq3FivI1MEs/HoyhI9SkBYNsv9gwItDJFBHvIIU6hSfEW3Ql1Dw==
X-Gm-Gg: AZFdTZeT5AamTFTDI6pabXRsXLSvbgmr0yrPo6oDNotb5KAfVz9LIsi+qaRDah7txyl
	76Mhbv3nPNyOfxv82fefjSp8rVBPNjLj/QIx/JWLeMOq2ZxH7/WXY2hykYwyFsmwLUf0QZRMZaJ
	/wAQOqHBkhorhU0GSeAmJ3BEk9dQWNFSZ6Iv3cbC6F7zRSEgk+2/mIO8WFZjunaytbpq+dc8rq9
	8pnBlyGFuDsD2qX2VjZAgId8jOEqS4l9siGeGjbUc96Gp2GRBoZg75pqaJ77XZ/9vXK/LDqJpwP
	OibNZO8USqJMIIGIV/kvKQdRkif6vglRF7nsiY4GFIgo7nkM/0/Uj1UxHreD3R2rrBudyEewWBu
	mYE+ESgyy6j8najWeVN9DRZomfuRuhok0M9xODXvrS7d0a7QUItZUl1+GXEUX4cgXBohAJ0zYbc
	cBL3c52N/V6axgdE2EP3H26aFlSybFIOGoIA6clAwGa/1rI7gdhOUwi9PTBpkQEqj3XkGtIDlOR
	VczDOZiWTmPv9i/JUHHMNFVgPJWF20ooKxSRdSBqTt33ZinfNELTL2TnwcO2NpWuroqmWDn0H+A
	11NfUwFQ1lPVDvtLUTm5lcG4+u3I5xO6uZQu+eJ0llcCO7FDWI7G6i3Y+SPU5yaq0pZgA88tQdl
	LiTX1ElhW7xVtN1fhlSjrwvVTLaHRAfU=
X-Received: by 2002:a17:90b:4d81:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3bbadc3ea1cmr9879798a91.44.1798235334336;
        Fri, 25 Dec 2026 13:48:54 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-168.us-west-2.compute.amazonaws.com. [3.42.157.168])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4761c4dbesm395336a12.5.2026.12.25.13.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:48:52 -0800 (PST)
Message-Id: <c6188e932ffe2e1d2cc5c9be8cbaaf531a477377.1798235326.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 21:48:45 +0000
Subject: [PATCH v7 3/4] status: preserve customized submodule remotes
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

Users may point a populated submodule remote at a fork.  Since
git submodule sync would overwrite custom or multi-URL remotes,
suppress the advice when the remote it would update matches neither
the old nor the declared URL, or when it has multiple URLs.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 wt-status.c | 86 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/wt-status.c b/wt-status.c
index 16a07641a0..16f7f7eaca 100644
--- a/wt-status.c
+++ b/wt-status.c
@@ -3,6 +3,7 @@
 
 #include "git-compat-util.h"
 #include "advice.h"
+#include "abspath.h"
 #include "config.h"
 #include "wt-status.h"
 #include "object.h"
@@ -24,6 +25,7 @@
 #include "remote.h"
 #include "refs.h"
 #include "submodule.h"
+#include "url.h"
 #include "submodule-config.h"
 #include "column.h"
 #include "read-cache.h"
@@ -2694,6 +2696,85 @@ static void wt_porcelain_v2_print(struct wt_status *s)
 	}
 }
 
+static int submodule_has_custom_remote_url(struct repository *repo,
+					  const char *path,
+					  const char *declared_url,
+					  const char *cached_url)
+{
+	struct repository subrepo = { 0 };
+	const struct string_list *remote_urls = NULL;
+	const char *remote;
+	const char *remote_url;
+	char *key, *up_path, *config_remote_url, *gitmodules_remote_url;
+	char *declared_super_url;
+	char *worktree_path;
+	int error_code, populated, ret = 0;
+
+	worktree_path = repo_worktree_path(repo, "%s", path);
+	if (!worktree_path)
+		return 0;
+	populated = is_submodule_populated_gently(worktree_path, &error_code);
+	free(worktree_path);
+	if (!populated)
+		return 0;
+
+	if (repo_submodule_init(&subrepo, repo, path,
+				null_oid(repo->hash_algo)) < 0) {
+		repo_clear(&subrepo);
+		return 0;
+	}
+
+	declared_super_url = resolve_submodule_url(repo, declared_url, NULL, 1);
+	remote = repo_remote_from_url(&subrepo, declared_super_url);
+	if (!remote)
+		remote = repo_default_remote(&subrepo);
+	free(declared_super_url);
+
+	key = xstrfmt("remote.%s.url", remote);
+	if (!repo_config_get_value_multi(&subrepo, key, &remote_urls) &&
+	    remote_urls->nr == 1 &&
+	    (remote_url = remote_urls->items[0].string)) {
+		up_path = get_submodule_up_path(path);
+		/*
+		 * sync_submodule() stores a relative URL in the superproject's
+		 * config without the submodule path prefix, but adds that prefix
+		 * when storing the URL in the submodule's remote configuration.
+		 */
+		if (url_is_local_not_ssh(cached_url) &&
+		    !is_absolute_path(cached_url)) {
+			struct strbuf sb = STRBUF_INIT;
+
+			strbuf_addstr(&sb, up_path);
+			strbuf_addstr(&sb, cached_url);
+			config_remote_url = strbuf_detach(&sb, NULL);
+		} else {
+			config_remote_url = xstrdup(cached_url);
+		}
+		gitmodules_remote_url = resolve_submodule_url(repo, declared_url,
+							      up_path, 1);
+		/*
+		 * The submodule's remote URL may be a local fork. If it matches
+		 * neither the old cached URL nor the new .gitmodules URL, leave it
+		 * alone; syncing would overwrite that customization.
+		 */
+		ret = strcmp(remote_url, config_remote_url) != 0 &&
+			strcmp(remote_url, gitmodules_remote_url) != 0;
+		free(gitmodules_remote_url);
+		free(config_remote_url);
+		free(up_path);
+	} else {
+		/*
+		 * Multiple URLs are a local customization; sync would replace
+		 * them all with a single URL.
+		 */
+		ret = remote_urls && remote_urls->nr > 1;
+	}
+	free(key);
+	repo_clear(&subrepo);
+
+	return ret;
+}
+
 static void wt_status_check_submodule_urls(struct wt_status *s)
 {
 	int i;
@@ -2732,7 +2813,10 @@ static void wt_status_check_submodule_urls(struct wt_status *s)
 		free(key);
 
 		gitmodules_url = resolve_submodule_url(s->repo, sub->url, NULL, 1);
-		if (strcmp(config_url, gitmodules_url))
+		if (strcmp(config_url, gitmodules_url) &&
+		    !submodule_has_custom_remote_url(s->repo, ce->name,
+						     sub->url,
+						     config_url))
 			warning(_("submodule '%s' has a different URL in .git/config "
 				  "than in .gitmodules\n"
 				  "  run 'git submodule sync' to update it"), ce->name);
-- 
gitgitgadget

