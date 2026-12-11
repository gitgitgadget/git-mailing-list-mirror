Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014258;
	b=S6QAIRDL5NEQlSl1gfXUBLCBqa9Y1nPOfi27sC6qygplYRuXNJqXWkRrST16zdITPE1w
	 pTOgBcDALtT0rLYrerFJZ/phB4Rz+EqFnRxpRLheZ8bVrrGHabkFXXvnsC6FroR1zQUcI
	 LgatFZ66vWuve6YzH0cw75MJUl5ldSXRXfQLFwiagTrLECyk9H08/cR4njp46linq5ovb
	 45TubiKiSrGguUzsEF/sC4CkreNR0CGlr99RZT+N50H16EUKdOeiuDustGNPpVAPLCuHl
	 MIIibeV2DeoU+0n6hmcGmNOFbAL54XY7nCZz0vjyB5Hnt7LvdhkQ+0+Npc+zilBIcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=yZHz06HPxLxrTyHH0jxgS+TklzMwYksG8H7cm+Agw4g=;
	b=GhBs6WZkeIvnCEJ3JCH1RruV2eawTPA3dnkwYHK/sDgRsU1eI3ITDx6geB+TsxhrGwNu
	 o7nrc1VWT/LV1rBh2c732tQe5jZAN68jvVnaFh5ow3ReHJ7QaOE49fJzBARUkqKdXOLyJ
	 K6jRV1YbyACKDPFPrvr34k91iRbJLGQa85o2Pb8a3IAU3Ya2B4WZ9HVUVMsIBQ1Gswdw1
	 nLy2/PA4lb1qFfpufO+CmwBFUxBhf1gbIC3UOPgMuyE//KDhrUOgNMzV+roqd2ZINcfvj
	 sl2LJOBqRuGX7IH9HYfqwPAbsI2fQ88+dWzyKi3sn4JWAK4QvDeckxs/cxFBbLb5+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSXOlqCc;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA02606A33E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA02606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSXOlqCc
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e9316550d7so79185b3a.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014258; x=1797619058; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZHz06HPxLxrTyHH0jxgS+TklzMwYksG8H7cm+Agw4g=;
        b=WSXOlqCcmJApGsgqVE6c6B99qgDwcHrbgig6XvFUbWvJtG0p2gsIc++/8Lxja4xxLv
         9YKXEdA9ZND2qXYuRK8wGUPhMAxtEsvk1sWurODRvr1eocWN4exc8s1d4f3JcuA6Hefy
         j3SN33ZfJA/L3yJdMhm8LLxsJnW6x6jUOXMi0k/8qgAY94Tw11HctWvB5UCdmzqzWMgM
         NFYAdpOeE7UJsLqHMcEax0yyc5pU1yayHdcNYrvrv/ICXPMqd6EiENMxGr5VCa18Pprl
         7KW0xPMimx2gCvvMk3h/k8Q78ULF+bB6llTONF//OHWUa2gv6trLXfvxx88q9P9djkFX
         ijyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014258; x=1797619058;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZHz06HPxLxrTyHH0jxgS+TklzMwYksG8H7cm+Agw4g=;
        b=s4MG5MTrhdXNi8GW25FDDi/LyLwDmooqWOvZfbUa38O6OsyDNVTZabYgHF5hhJar6/
         Axwrw23UN/YQBT7G0qVYev5aMDbPyPX4Mkf7MZfKaPOU8bXEMCLGwkaCMvbeQsdKWlwF
         D7W5bpo1iBzjn9jGWvaeK6edmQcyl8VZmOFa2msdGZrW2HnxVwo92OI8S9L+GHH6RDlm
         PFu22Q4WgJ3X5JZQci+sEQGG23B+FOLVCLMrASrn7o2xSKUVzdw53a186rXhtw3CKsBt
         XD9PlCNNptuYl0bT0nkvFGtbdLlshAzBc9s+hIrNZQdejEvrsP0ZPw5XIQuWta6aqkPR
         Yf/w==
X-Gm-Message-State: AB4q+uHGM7SDZJapFlXZ39W2DDswbuXbGYw2M5sODISMKGY/4cXAeMuG
	HWFdZq2RzTymvD+EnyaWuCzVsNIzvhSIszeHvO2DbgSrUllUe648ymWzMbMfEVw+
X-Gm-Gg: AZFdTZd3fMnxd3ECtkm1hkFcgOfAI3Xni4NrnWZgSZ2tETTX0Vmx7MnuAyrGGq12ics
	aCNGzcaoCZSNES6fSRNTTBu0sz1bzzdJmV4Q2LEfas5XO/epsnkNmxQ8aNsEDyXODAsNyN8B+4P
	aVmRrQ/dtSf/1q4Fq1HWtnA4qJgAEXlj0TLFnnChtp5ntnsGzDdKo2Ge+Lm94EFs6m24cZZ5yeL
	YYVMiasUnmb/xEdQ+anRWStcIZef2e24ggJ8lFb/HZ1N9LsLR9NIJp31KX3zltoz6h/E4Z04Irk
	AJ2QLu+gmUovAJPuzf8Y398/MNc2hyDF51rdi6Rloo0cUe1JbTHUq9nOB1OvoJz0YIB0e9DViwG
	e7F3BzLSd7se0fmhfoI6BaXzi5JhKmjLKKcN+8VZjbHjXFE7F3Jm2HLl03/gQCaKXZV9cDePPf/
	swm6BIyflAaXHmWF4SH2pgkxYkZbx1w6irUz6rmiqywWWUdOn0TYT9KfuGgbz04awLgWpnKi0j5
	GdyM8oshdcfRntrmGgOBB15+aro+GMfxX9XPy/HdgqUNiQs1RKzpdl8gEtEB9C4s1gzOwdFG5uI
	dwxud2dKWGXmwJnfyhXTorq10ANYsaJdJMR3FqqB4+FblX4fVCWYWvSlA5aK9zxPvIpwhR8ZCdZ
	1leH57eb/RlnGgw/0squxyR8Kuigo
X-Received: by 2002:a05:6a00:3013:b0:8e3:ce80:8f38 with SMTP id d2e1a72fcca58-8e7c554ab36mr3813585b3a.39.1797014257504;
        Fri, 11 Dec 2026 10:37:37 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2347sm2375402b3a.15.2026.12.11.10.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:36 -0800 (PST)
Message-Id: <33ab354ad054a5d0e6654ed049a22a75caa17036.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:28 +0000
Subject: [PATCH v2 4/7] read-cache: add read_index_from_ext() with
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
 read-cache.c    | 54 ++++++++++++++++++++++++++++++++++---------------
 2 files changed, 59 insertions(+), 16 deletions(-)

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
index 595497d14c..e8e1aa8cfc 100644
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
@@ -1969,9 +1970,12 @@ static void tweak_split_index(struct index_state *istate)
 	}
 }
 
-static void post_read_index_from(struct index_state *istate)
+static void post_read_index_from(struct index_state *istate,
+				 enum read_index_flags flags)
 {
 	check_ce_order(istate);
+	if (flags & READ_INDEX_READ_ONLY)
+		return;
 	tweak_untracked_cache(istate);
 	tweak_split_index(istate);
 	tweak_fsmonitor(istate);
@@ -2219,7 +2223,8 @@ static void set_new_index_sparsity(struct index_state *istate)
 }
 
 /* remember to discard_cache() before reading a different cache! */
-int do_read_index(struct index_state *istate, const char *path, int must_exist)
+static int do_read_index_1(struct index_state *istate, const char *path,
+			   int must_exist, enum read_index_flags flags)
 {
 	int fd;
 	struct stat st;
@@ -2240,7 +2245,8 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
 	fd = open(path, O_RDONLY);
 	if (fd < 0) {
 		if (!must_exist && errno == ENOENT) {
-			set_new_index_sparsity(istate);
+			if (!(flags & READ_INDEX_READ_ONLY))
+				set_new_index_sparsity(istate);
 			istate->initialized = 1;
 			return 0;
 		}
@@ -2345,11 +2351,13 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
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
 
@@ -2358,6 +2366,11 @@ unmap:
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
@@ -2370,8 +2383,8 @@ static void freshen_shared_index(const char *shared_index, int warn)
 		warning(_("could not freshen shared index '%s'"), shared_index);
 }
 
-int read_index_from(struct index_state *istate, const char *path,
-		    const char *gitdir)
+int read_index_from_ext(struct index_state *istate, const char *path,
+			const char *gitdir, enum read_index_flags flags)
 {
 	struct split_index *split_index;
 	int ret;
@@ -2385,14 +2398,14 @@ int read_index_from(struct index_state *istate, const char *path,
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
+		post_read_index_from(istate, flags);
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
@@ -2429,14 +2442,21 @@ int read_index_from(struct index_state *istate, const char *path,
 		    base_oid_hex, base_path,
 		    oid_to_hex(&split_index->base->oid));
 
-	freshen_shared_index(base_path, 0);
+	if (!(flags & READ_INDEX_READ_ONLY))
+		freshen_shared_index(base_path, 0);
 	merge_base_index(istate);
-	post_read_index_from(istate);
+	post_read_index_from(istate, flags);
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
@@ -2463,6 +2483,8 @@ void release_index(struct index_state *istate)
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

