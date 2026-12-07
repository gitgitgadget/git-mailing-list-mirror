Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672432;
	b=Bv1GEfY4am2eqmiejAeri2ksFFR9LH566KPZcgz4JxYp1Spe05I3f4GhX8w6LTzKcdlU
	 V/8xHgLJc7KdZZLZoeckODn7YyPy/v+QFTyqpdqoU32tTzVbj02hdNIczTmCBUqVpGZjE
	 gotnwfo72kXcw22z0xg80p07wUxy0qyrq4JRYDiJL30H4y7WypeXTPa+KaR5PsMyg7pa6
	 cADsi0XpwewjBp+iYGcda/VZS/EeNbX/bYiM707pphnDVhwK3Y00FaVSltedhQxBfouR/
	 Fo7k6r3VWXhmDhZtfGUd05wQ5TDDC0VQj3flRsVAiLJz6bB4V1IbZJMbLnfcJ/3ibhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=BwcyKm5VwNrRyvUZxwbYFHFAnKsBfP0kSOrlbsQaiBA=;
	b=XrDzLR0BhVU1t0TgmzU3KasN62yM9vhA9J5Nx0FxS8ZmYAL7owt9j0svsv5u0SixFOAY
	 pjI+DiCN2MVh1a3S7i1HC9lHFim722oMolxUHoerZn8xY1wFld73BZ2S+VS5rtzrhLEFc
	 1nOUonrWfBT93oOzFDT7YvSH/94FCz4AktStrDY5fi7ZPk6s+A7UuPK8dr0j87AYMETIb
	 elr8SLlnKgb61ULMKe6m7NXEJtaCcrybSWTL9am/vTicMZh5r2kqBXkD3mBGkwVh1gmer
	 +o9jBYFYYS6cnqkVi4aTyfRoq1dDgTNQjQeDvAK+DMQMrhC9geax41I32jeHjcD4exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fq601AGS;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7BC606A31C
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fq601AGS
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c03f0e077so857795eaf.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672431; x=1797277231; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BwcyKm5VwNrRyvUZxwbYFHFAnKsBfP0kSOrlbsQaiBA=;
        b=Fq601AGS9JjGG6wmfyyVLESg4Mt/inU/WoByRgGbuPEbjefAzYAXROZiWJl/hotVwp
         lvc7w5UZ3Z4jDgsmJwoHcAvJ0g2MruE0ACGmI0VXacTd9wkM1bFm+oHTWrnlr+uY7ilR
         CfvgejdQmy+UAWNir09fL1AuZeb8iaY0M08vD/PcMYGsU08TJjw1m7GEjgqZ6nBlc5oU
         agrDH5p1EABfiuksOd+/4sPDud2kRlYlmxSTzqppm39nFTRXWKW1MhkViQ73AmSDJ/Z8
         c8Cfe8l4P5B8ZMstoiIO5mQJL3CGH3ZdLXZdT6jYYDZmbTrbGn6Q085MSi+lQdWi+0EM
         TT5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672431; x=1797277231;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwcyKm5VwNrRyvUZxwbYFHFAnKsBfP0kSOrlbsQaiBA=;
        b=TWs//1BN2DnZ+T78wu+TiL8cUVU9VeUEpB8wlM6aYybt+K2i1GeueyB3e1DHm+czi5
         KrvZNd78UF++cOSiZDlHiihaHMnGE7z/bZ43GHSOP8JbWoMDlNy862ZU3lwChSIlDbny
         eEc6PW8uXJdl0eE/UX/bsli68q1rSzokbymldsrZIQ86fnJTeKtwvm3yyhAbSS1XtaEn
         zec9D8C07OnaitAItogiuC7vMAa47ZtxoT5XOVDMYLwzocw6VM8F7ci2GVQOqQPhWLXm
         l1l6suZYZhRHQDM/ERH5IvJrFdCMa8f4ndfophSsWtHNUuDu5A7dOvFfosfFdtE8eQyh
         EkwQ==
X-Gm-Message-State: APuU4Z8M/wDTh+6+eGmSMOzdrDnEQ32dlq6Jyk9oqM7sMu2lRLRqmjzR
	v5oPQ3+J2txMGPxOQUdib8XERRHGZrHFeVCavvPNM/95drLhtI2F4SaIOmfYZw==
X-Gm-Gg: AZFdTZfdA1gCcxhJmEUdMEIJUulUWiISoxnNjkI3c5gAtIwhzFmUwZQvqpa/MimxJp+
	uW0S1Yb+b6UdxlHBljIdtWgjCEWNRjIWEHstFkpTkw+rdReOSVHD3+dFONhcvlrtYfKPsl9fThJ
	P2145cOx75YaGvhWe9ABLzcV8EaaJyhwMC8S3DLX2PGvwX/LzpiEkwrI3Bs540jHiNRVI5XGAhy
	S8JqMlcrY1cVpElcA5lcI3+fFX/2jxd3bDUMFCeXgRBbqeel4pVNfpbLXfy5qE/L9HZ2BdTb4GG
	yuj3m32nkg/WtcvNirMvAsmcg5nFYG3xDnxq7Vht9e3ClVMVcKqp7I8oR1uKybtICPu97nTX1ut
	A8dBMZUkpTrHAGJIbukT9Ji1DQFXMc1CBQ8V3H/4C4OFMuN0FhbgT3WhhQcaNeTT3AHd4fuWcZG
	9BB5O4vHeYYxPIvrMjjhZH3XxY/tykYHxcSDkSNty2ln9iXn2o2jbsKmLn+UOzD0uwb86jpoBrC
	jPdK/AspSCUJl8FH9VCav4/bOjopReAo0qo+xGO7hjHsUDIH9WcQEfzwe1+/dawvEcnLwSE8yP4
	WRu+/JaRko/vechVeN8cUZNrzVGlSnc=
X-Received: by 2002:a05:6820:c00a:b0:71b:c1a8:c6e4 with SMTP id 006d021491bc7-71bf2038a9fmr7720334eaf.17.1796672430788;
        Mon, 07 Dec 2026 11:40:30 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef100282sm10422222eaf.7.2026.12.07.11.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:30 -0800 (PST)
Message-Id: <381dfab0dd58205de318f46f3d2c15ba6ee7e7ad.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:19 +0000
Subject: [PATCH 4/7] read-cache: add read_index_from_ext() with
 READ_INDEX_READ_ONLY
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
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

read_index_from() converts the loaded index's sparsity using the
current repository's settings and runs post-load hooks that update
untracked-cache, split-index, and fsmonitor state.

When a caller only needs to inspect another worktree's index (such as
"git repack --drop-filtered" checking which blobs are checked out),
converting sparsity can expand a sparse index, write loose trees to
disk, or trigger lazy fetches from a promisor remote.

Add read_index_from_ext() with a READ_INDEX_READ_ONLY flag that loads
the index and merges any split-index base without changing sparsity or
causing disk or worktree side effects. Free istate->fsmonitor_dirty in
release_index() so skipping the fsmonitor hook does not leak the FSMN
bitmap, and keep read_index_from() as a thin wrapper passing 0.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 read-cache-ll.h | 21 +++++++++++++++++++
 read-cache.c    | 55 +++++++++++++++++++++++++++++++++++--------------
 2 files changed, 61 insertions(+), 15 deletions(-)

diff --git a/read-cache-ll.h b/read-cache-ll.h
index 182fe0a08c..12ddb53f09 100644
--- a/read-cache-ll.h
+++ b/read-cache-ll.h
@@ -279,6 +279,27 @@ void prefetch_cache_entries(const struct index_state *istate,
 struct lock_file;
 int do_read_index(struct index_state *istate, const char *path,
 		  int must_exist); /* for testting only! */
+
+/* Flags for `read_index_from_ext()`. */
+enum read_index_flags {
+	/*
+	 * Load the index for read-only inspection without converting its
+	 * sparsity (neither expanding a sparse index nor collapsing a full
+	 * index) and without modifying on-disk or repository state (no
+	 * shared-index freshening, untracked-cache, split-index, or fsmonitor
+	 * tweaks). Any split-index base is still merged. An index loaded with
+	 * this flag must not be written back to disk.
+	 */
+	READ_INDEX_READ_ONLY = (1 << 0),
+};
+
+/*
+ * Load the index from `path` (resolving any split-index base relative to
+ * `gitdir`) into `istate`. Pass 0 for default `read_index_from()` behavior,
+ * or `READ_INDEX_READ_ONLY` for side-effect-free inspection.
+ */
+int read_index_from_ext(struct index_state *istate, const char *path,
+			const char *gitdir, enum read_index_flags flags);
 int read_index_from(struct index_state *, const char *path,
 		    const char *gitdir);
 int is_index_unborn(struct index_state *);
diff --git a/read-cache.c b/read-cache.c
index 595497d14c..fc454c664e 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -25,6 +25,7 @@
 #include "tree.h"
 #include "commit.h"
 #include "environment.h"
+#include "ewah/ewok.h"
 #include "gettext.h"
 #include "mem-pool.h"
 #include "name-hash.h"
@@ -2219,7 +2220,8 @@ static void set_new_index_sparsity(struct index_state *istate)
 }
 
 /* remember to discard_cache() before reading a different cache! */
-int do_read_index(struct index_state *istate, const char *path, int must_exist)
+static int do_read_index_1(struct index_state *istate, const char *path,
+			   int must_exist, enum read_index_flags flags)
 {
 	int fd;
 	struct stat st;
@@ -2240,7 +2242,8 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
 	fd = open(path, O_RDONLY);
 	if (fd < 0) {
 		if (!must_exist && errno == ENOENT) {
-			set_new_index_sparsity(istate);
+			if (!(flags & READ_INDEX_READ_ONLY))
+				set_new_index_sparsity(istate);
 			istate->initialized = 1;
 			return 0;
 		}
@@ -2345,11 +2348,13 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
 	 * to be full. Otherwise, correct the sparsity based on repository
 	 * settings and other properties of the index (if necessary).
 	 */
-	prepare_repo_settings(istate->repo);
-	if (istate->repo->settings.command_requires_full_index)
-		ensure_full_index(istate);
-	else
-		ensure_correct_sparsity(istate);
+	if (!(flags & READ_INDEX_READ_ONLY)) {
+		prepare_repo_settings(istate->repo);
+		if (istate->repo->settings.command_requires_full_index)
+			ensure_full_index(istate);
+		else
+			ensure_correct_sparsity(istate);
+	}
 
 	return istate->cache_nr;
 
@@ -2358,6 +2363,11 @@ unmap:
 	die(_("index file corrupt"));
 }
 
+int do_read_index(struct index_state *istate, const char *path, int must_exist)
+{
+	return do_read_index_1(istate, path, must_exist, 0);
+}
+
 /*
  * Signal that the shared index is used by updating its mtime.
  *
@@ -2370,8 +2380,8 @@ static void freshen_shared_index(const char *shared_index, int warn)
 		warning(_("could not freshen shared index '%s'"), shared_index);
 }
 
-int read_index_from(struct index_state *istate, const char *path,
-		    const char *gitdir)
+int read_index_from_ext(struct index_state *istate, const char *path,
+			const char *gitdir, enum read_index_flags flags)
 {
 	struct split_index *split_index;
 	int ret;
@@ -2385,14 +2395,17 @@ int read_index_from(struct index_state *istate, const char *path,
 	trace2_region_enter_printf("index", "do_read_index", istate->repo,
 				   "%s", path);
 	trace_performance_enter();
-	ret = do_read_index(istate, path, 0);
+	ret = do_read_index_1(istate, path, 0, flags);
 	trace_performance_leave("read cache %s", path);
 	trace2_region_leave_printf("index", "do_read_index", istate->repo,
 				   "%s", path);
 
 	split_index = istate->split_index;
 	if (!split_index || is_null_oid(&split_index->base_oid)) {
-		post_read_index_from(istate);
+		if (flags & READ_INDEX_READ_ONLY)
+			check_ce_order(istate);
+		else
+			post_read_index_from(istate);
 		return ret;
 	}
 
@@ -2409,7 +2422,7 @@ int read_index_from(struct index_state *istate, const char *path,
 		trace2_region_enter_printf("index", "shared/do_read_index",
 					the_repository, "%s", base_path);
 
-		ret = do_read_index(split_index->base, base_path, 0);
+		ret = do_read_index_1(split_index->base, base_path, 0, flags);
 		trace2_region_leave_printf("index", "shared/do_read_index",
 					the_repository, "%s", base_path);
 	} else {
@@ -2419,7 +2432,7 @@ int read_index_from(struct index_state *istate, const char *path,
 		free(path_copy);
 		trace2_region_enter_printf("index", "shared/do_read_index",
 					   the_repository, "%s", base_path2);
-		ret = do_read_index(split_index->base, base_path2, 1);
+		ret = do_read_index_1(split_index->base, base_path2, 1, flags);
 		trace2_region_leave_printf("index", "shared/do_read_index",
 					   the_repository, "%s", base_path2);
 		free(base_path2);
@@ -2429,14 +2442,24 @@ int read_index_from(struct index_state *istate, const char *path,
 		    base_oid_hex, base_path,
 		    oid_to_hex(&split_index->base->oid));
 
-	freshen_shared_index(base_path, 0);
+	if (!(flags & READ_INDEX_READ_ONLY))
+		freshen_shared_index(base_path, 0);
 	merge_base_index(istate);
-	post_read_index_from(istate);
+	if (flags & READ_INDEX_READ_ONLY)
+		check_ce_order(istate);
+	else
+		post_read_index_from(istate);
 	trace_performance_leave("read cache %s", base_path);
 	free(base_path);
 	return ret;
 }
 
+int read_index_from(struct index_state *istate, const char *path,
+		    const char *gitdir)
+{
+	return read_index_from_ext(istate, path, gitdir, 0);
+}
+
 int is_index_unborn(struct index_state *istate)
 {
 	return (!istate->cache_nr && !istate->timestamp.sec);
@@ -2463,6 +2486,8 @@ void release_index(struct index_state *istate)
 	free_name_hash(istate);
 	cache_tree_free(&(istate->cache_tree));
 	free(istate->fsmonitor_last_update);
+	ewah_free(istate->fsmonitor_dirty);
+	istate->fsmonitor_dirty = NULL;
 	free(istate->cache);
 	discard_split_index(istate);
 	free_untracked_cache(istate->untracked);
-- 
gitgitgadget

