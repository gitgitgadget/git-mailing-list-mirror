Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235333;
	b=AWc03EuXhGi38g8MpDx68JJAFyt1vcoriojxwDSxDcl2LkiSUpBlHJhVAVGK+uyd/zsq
	 m3+gvDaKCUPcDhEv0Zj+AdbElXyePFO0S2+FmPgxNOBfl/5w5dKgAMCDlJSfMMyyvQnSp
	 KugeG0jJnurSQT938NrMvONeMXLHJUsqO47LumtUBsFsc1RMvD8M1ar0OoTiAlkb0UobU
	 WbH1dYm8xGL4uUgb2lq0WE+8AWxEfAbTiEk8t8f4cUq1qzClRCKMJMFWyb1YmRtsvQTSD
	 eGVsac+YbBuv3RimmfZHmNiAFXGSOEJTlFlz5T++2p4A2GgnApdpm+Tkk2hs5vUocvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=BtSRLYVNiVUL5KTaP6/nQ/gJreTLHJxSS4XlyY8iq5E=;
	b=ZYLmQOaC4gGOZG7+wFnubxPrW4a/KpM6TcevkBI5tVSSq09EeE3/YMITm2Dl99h3PkyT
	 mpGoHu7Uarvh+TkjVopvnGHzi824zvGSAZoZ8k42zUn0HjzcN+VqAhCGFuHh1v/HoCITs
	 bfwgFxRgFICORZT8TE84XelHl6YX9cuLoJd9anLCIwzIduRXV+xs4NNTx9uCBJxwRzJkw
	 0BPxWRu7eyRn+QsJpWNrW8LF25ezdDLzaG/0Y1A6RLBbRxZxw7QZNvy8HRvSoEqzBc2/o
	 E7HVns6QvmVqBugYeE3LahKp8rC4erRLsoDUsK4N++4NDP2DsI6qlcjwzzMG6QPn4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLZ3lN06;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F455606A338
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F455606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLZ3lN06
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f715bcb8fcso22996745ad.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235331; x=1798840131; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BtSRLYVNiVUL5KTaP6/nQ/gJreTLHJxSS4XlyY8iq5E=;
        b=QLZ3lN06VIiruBaIsEaaI9bnCeCsMHPH4/jBLGQ5tWMfvyY9oSuQJatflBrwq00AOQ
         x+9MbX4bBWF9453+vSwUVy9/ohl7sRMvchaPVhwU093WdYNjQy5XCBdbCdFHoe+wcX34
         adVyoILL1+MqS0SP+usFz5oONymo/YWiecl95B0Jzb5DEm44T3B0CDDNt9YmKWy2Ewpm
         FK1WhXj9SicoepPwOpt7/7NTHCA4iJHtCtfXngXxw2e7nNCgqRikDyrNtyg/POQTTpLv
         tagMzpVjZydrWYE3TeG0jcd/xp2KwCTTKGJgefoU6DuO4C8Dps5osNLY60VIUdhYYnOA
         ez0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235331; x=1798840131;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BtSRLYVNiVUL5KTaP6/nQ/gJreTLHJxSS4XlyY8iq5E=;
        b=sJYlIchqvOWlFN1sxPXjq7W8/yBJiitA/N71YGKWrpfu4Ds//mn+VDntobxxF15Ey8
         VTo/sVB+aheHg/DKiA5uDH0um3xY7mHIvY3b+Gjgz7JJPz2OBw/IvIdDPKUbbHJrA9LV
         UFSWl2Xxn2kEBfbuk/W63oW46Hz4CfJMAxxQlc7Dg99Xq6OKTsKldpxxgwgjTMylXsSm
         Eld/ax3OwSDGPSVn4qm5bejXI7D69b+bazUa2vH2lznR4rkgfay4x9mgvuWFdGrOMED0
         g/mk/w7+enT744fYsLK2NpVQ5FRd8jA5IUiQiuTK6W2RziOY4up/uimLWuTqtq5kgO1h
         7nIA==
X-Gm-Message-State: AB4q+uGjzdkZMpCqPvqGZAwkQB2Hl2IvRDQHh9JaFd18kpyxK4MwcqJQ
	A9P22IM21oS4GGPyBwflPcD2sIe9SVbvgs7P0XNT6d69HUxUisRAva427NYX8w==
X-Gm-Gg: AZFdTZfFYdQI12T/xqHzqIj0ahyRh1EARZ1IzO+Dajg8yAeYWwa8CHxDa9bcDtWIHmX
	zJ1tOWqAt/edcgcKjrePJXe7BWDzyxAAVvZhgrQTxkWo+NeJ1ndvnUFgCzofUZo9wcwXszZgqs3
	Td7Bgm2x08i4rQkEOmSTeByrqyCHRIeOD9BIiI/uKFgiAp6lNqyVncTN33pyBq/XcUurayn4gKr
	GFOyKl3bRb8qGW+BCBHCr2SF65X4NkIHz79gREFoIdH0n4yKqEvF3Ur9T0WRBO8gNHKrUrb3eqo
	fYJHYHlS2Omr+EQ8c7n7AvMAAWrseWo1UovyUKgW2WBL1IMWrrIFv7AkjhKAsWWR31580WwmbRp
	l1t8bVZbdhXervN6czAnGNUe2BxmV7kjJpRxegGPuus8RRL2f0xS7EiORNgbI5x1AgsrTYX/9UD
	WCgWEDlgqYjcRJ+AVgRBYm7NMYIocl8mjoQ0zrF642LNqnfCVdi8Mf1ZnL6B0C/x+W+HxtkmBKO
	j8Yo0Z/UmbCeYUqtwZF2i7eRE+MBbY3dw0+s/5kRAOKatON9mCpNc4XuCbinZnKC4abXbbNySKO
	gnqmA0ieTYimmSlAd402GKdDmhisdl0j5GBS39zHZi+HnQM9T31Fd8zLdd4Zx2vZ0D3ZKh1rhMn
	xWFOV9AS1XwgWVSCKH615a/AkwveCZTpXhsoApMYm/ix9lLokZ+DE
X-Received: by 2002:a17:90b:2807:b0:3bb:730b:45b5 with SMTP id 98e67ed59e1d1-3bbbb48dd7cmr9930958a91.33.1798235330956;
        Fri, 25 Dec 2026 13:48:50 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-168.us-west-2.compute.amazonaws.com. [3.42.157.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm7079967a91.15.2026.12.25.13.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:48:50 -0800 (PST)
Message-Id: <735d5ebddb5e99ea4ab8f013bb62eb99451cb416.1798235326.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 21:48:44 +0000
Subject: [PATCH v7 2/4] status: warn about submodule URL mismatches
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

When a user changes a URL in .gitmodules, the URL configured in the
superproject's .git/config can remain stale while git status looks
clean.  Compare active submodule declarations against the configured
URLs when printing status, resolving relative URLs the same way as
git submodule sync.

Emit the warning on standard error for long, short, and porcelain
status formats, but only when invoked from git status.  Respect
pathspecs and suppress the warning when --ignore-submodules or
--ignore-submodules=all is given.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 builtin/commit.c |  1 +
 wt-status.c      | 52 ++++++++++++++++++++++++++++++++++++++++++++++++
 wt-status.h      |  1 +
 3 files changed, 54 insertions(+)

diff --git a/builtin/commit.c b/builtin/commit.c
index 36e47e18ed..577b097aa0 100644
--- a/builtin/commit.c
+++ b/builtin/commit.c
@@ -1636,6 +1636,7 @@ struct repository *repo UNUSED)
 
 	s.ignore_submodule_arg = ignore_submodule_arg;
 	s.status_format = status_format;
+	s.check_submodule_urls = 1;
 	s.verbose = verbose;
 	if (no_renames != -1)
 		s.detect_rename = !no_renames;
diff --git a/wt-status.c b/wt-status.c
index 238bb48643..16a07641a0 100644
--- a/wt-status.c
+++ b/wt-status.c
@@ -3,6 +3,7 @@
 
 #include "git-compat-util.h"
 #include "advice.h"
+#include "config.h"
 #include "wt-status.h"
 #include "object.h"
 #include "dir.h"
@@ -23,6 +24,7 @@
 #include "remote.h"
 #include "refs.h"
 #include "submodule.h"
+#include "submodule-config.h"
 #include "column.h"
 #include "read-cache.h"
 #include "setup.h"
@@ -2692,8 +2694,58 @@ static void wt_porcelain_v2_print(struct wt_status *s)
 	}
 }
 
+static void wt_status_check_submodule_urls(struct wt_status *s)
+{
+	int i;
+
+	if (s->ignore_submodule_arg &&
+	    !strcmp(s->ignore_submodule_arg, "all"))
+		return;
+
+	if (is_gitmodules_unmerged(s->repo->index))
+		return;
+
+	/*
+	 * Sparse-index directories containing gitlinks are not collapsed, so
+	 * every gitlink remains visible in this cache iteration.
+	 */
+	for (i = 0; i < s->repo->index->cache_nr; i++) {
+		struct cache_entry *ce = s->repo->index->cache[i];
+		const struct submodule *sub;
+		const char *config_url;
+		char *key, *gitmodules_url;
+
+		if (ce_stage(ce) || !S_ISGITLINK(ce->ce_mode) ||
+		    !ce_path_match(s->repo->index, ce, &s->pathspec, NULL))
+			continue;
+
+		sub = submodule_from_path(s->repo, null_oid(s->repo->hash_algo),
+					  ce->name);
+		if (!sub || !sub->url || !is_submodule_active(s->repo, ce->name))
+			continue;
+
+		key = xstrfmt("submodule.%s.url", sub->name);
+		if (repo_config_get_value(s->repo, key, &config_url) || !config_url) {
+			free(key);
+			continue;
+		}
+		free(key);
+
+		gitmodules_url = resolve_submodule_url(s->repo, sub->url, NULL, 1);
+		if (strcmp(config_url, gitmodules_url))
+			warning(_("submodule '%s' has a different URL in .git/config "
+				  "than in .gitmodules\n"
+				  "  run 'git submodule sync' to update it"), ce->name);
+
+		free(gitmodules_url);
+	}
+}
+
 void wt_status_print(struct wt_status *s)
 {
+	if (s->check_submodule_urls)
+		wt_status_check_submodule_urls(s);
+
 	trace2_data_intmax("status", s->repo, "count/changed", s->change.nr);
 	trace2_data_intmax("status", s->repo, "count/untracked",
 			   s->untracked.nr);
diff --git a/wt-status.h b/wt-status.h
index e9fe32e98c..45eeb8b558 100644
--- a/wt-status.h
+++ b/wt-status.h
@@ -123,6 +123,7 @@ struct wt_status {
 	unsigned colopts;
 	int null_termination;
 	int commit_template;
+	int check_submodule_urls;
 	int show_branch;
 	int show_stash;
 	int hints;
-- 
gitgitgadget

