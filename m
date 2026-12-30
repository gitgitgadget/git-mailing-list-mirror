Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629560;
	b=ad/xBzzfmWnzyk5iQk8ibwhexjtCGEPccblBci9/A1ij/XoRBhfAZYRmLBV3xKI5iRws
	 4U0RrF0M/K+WyUYcZ5gVH8GhwbbdS7/daVBI2JkXAi3jwi7Wl9xrk6PzEa4LGHWHR3exE
	 0EJz8ZMszNDc5YWHdLa/6X8/JVh0bRtGrG1lRURQD9Zh3bNaVi6ZPZLBu1uVs5Ua47+Zv
	 4j9w0llvkFuhiYqO1Q0nbd7667rz9Kob8fBrqQcJm2ImEiKPtjUk73b4B/aDDRjawtrLm
	 zV5C9BSZD1hc24wR7Zdjenb0NacCnugHIW+7XYA+NVUJ26kazVnIsnpsQLNILLj56tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dt+dTg5wLoJSoyQPR2ZG7y4vzzTNm07KssqfIsDLb+I=;
	b=gVm5a+7rpliGYL4sh10tox32wSfh+7ICdFHjIIj6hWWG724dNKoU0ZwFFgSIZbJ6IsM+
	 cmbXm/PYAT25r8nBodW8lStIHCanKm30KF3VHgul8Wg6XAqjHvpMLomFlxrXzK+z63bi0
	 mSQj/XHchM8joyCyD2Edo6rWfnsLPDE5J7pVH9VJ2JU79Ui2i1/FPHkeZViC2rI+Cn6uo
	 Ak/jJ0GZhYwRAePQbmTq4lCdDodsgFsKHkv6qlhrtMCvlaa+7WJKIdC/JIfgmov+92oNw
	 WIOP3jbzxOGtXqorIw9plMVlOV4U3U9NII7lI9N+o6luMexyNEZuQnTV50JrYdY4Kgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x5UIra/3";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77923606A684
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 11:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77923606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5UIra/3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso3012839a91.3
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 03:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629559; x=1799234359; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dt+dTg5wLoJSoyQPR2ZG7y4vzzTNm07KssqfIsDLb+I=;
        b=x5UIra/3/cd1+lVUxdEbfKVHHNa0uYQOxLGSQiiODe/5fn2QMz5sZt+Ajeqp/rgSv+
         KWYUkLvrz5zvpvB5GeEHFZ9cZywvoA4YqlmBxbN/kouAbUlgRkGU4KpuYVpQ7yYIRGF+
         7kF1hV+h0fK/7Pn+xILk6elJ3TsHQSM4dhECv2f84/IMS3srEWQglHSwtM2Ba6pvYrFm
         QMiukNxhNCCSe+J/ezTkPfo2oQY1dD0smmuJGi3vFzKMKzq+X1S+NtWF8T0pndQ8mE6x
         yh3B2CJ6vDii9VXVusk1CJRYwZALDj7G3H4w4E1c/qyX3vD+UWTmwa+j1cxQXxNm+FUb
         mSRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629559; x=1799234359;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dt+dTg5wLoJSoyQPR2ZG7y4vzzTNm07KssqfIsDLb+I=;
        b=Dw3H6QFR/2tQTpXleRFXLPseVE2/XYfRnFPQwZ4KdsGxcMDj6jKLlws/wVpEskVBpG
         wAYQHSt2CK2/Vh7g0iOK+cwwPvGGeEfCJpG1AYiX8Eg/ulnQXds9SpuqiIhMoBHkzCnh
         mAC/VKcRawxdM7LOx9BaCc1lNV31S3fQj1Y/RA7PawSH3n6L3+jJFa4J3BzKQhKX3iik
         7P5x3t6GLCksC7Vm1RBWhsYkIE0E1NVs2F6UOkiFxvgmQkAbDdODf61b2eWdlasn8red
         UbylLn/QS1gMJ5oGaacmW6UTXLm5uEs2pCwLesiqCewmyJxmXDTSBGNs/JsSvvM6ElKF
         6I9w==
X-Gm-Message-State: AB4q+uF5MMmQ193M27uXGmnCYF80n0/prmfiOM3yZlv6O3Gem9MR4QwF
	oxs//8S4MU9kR9dYmIV8EdautYYZS0kYUKRPlbshGuRdi3BPYMkdwbJC/hpgfw==
X-Gm-Gg: AZFdTZdRESN6y9sXyrV6HUB15s08a5Y1HuZbJ5OH1LFdYCgGj1EawERy5bxzQAgKr+a
	4MWBA8/7N6RmBl0w8ga6JtZCQ79ULC2pmf6Xs1DeMmskVl+iZefbf3l0Byj3HgiU7tlXc6P63+p
	SKRZ/ytjB3ewKgNwCOy8QOOuMV6qFkkWPaXga4K0cBpSEq2GqLZhmmOsnH8iPc/utHfm9DWegj9
	3CDMNJTypVVgBCKM2EXpsRnb48stTx1XETlnqX/GmFSTfD+sAMhuT3nZTqlqrssihzdM5DC1ixa
	ZMXzIGtflYPie7Pl1rH8/3zjdNWGiMNtD8/LnttGekP0YRbVA01aAK3vdGB8JpvHUFxODkM/8nT
	IIjF2kRO/Toczx2vDfdo3II9aI24CHri0LXiNrhgIiFcqZgt0IX1GJ1pKZCKEdW1yXkknYHMVg+
	Us2VQb3AnrK3opTadVx3KFCK4iZVBGyDKaXcwTuCnoUQVAqzN025fvcSiAbO1U5cxg7ez0970tS
	0xx64k3b07cxeYh/47MwyVcO7dYs0p920bwdjp3ZYh0qUmIW3gj5W877nvAgDrXS7yZIvSKJtZP
	fAS+Z68uiIyAhGLXnpFwQPp5g9PHaJ4qwBlUDHhEr2bOGAZIKtEVY++0Rucp3otbHz5RjqqAWt8
	=
X-Received: by 2002:a17:90a:e70f:b0:3bb:6ba7:7c77 with SMTP id 98e67ed59e1d1-3bbbaed31d9mr20601817a91.6.1798629558603;
        Wed, 30 Dec 2026 03:19:18 -0800 (PST)
Received: from [127.0.0.1] ([20.57.180.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm52090076a91.15.2026.12.30.03.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:19:18 -0800 (PST)
Message-Id: <331b6124618a185fb6537b84afc7d5bd0e8c5ef9.1798629555.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 11:19:14 +0000
Subject: [PATCH 2/3] tree-walk: use a lazy ancestor index for literal
 pathspecs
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
Cc: Silvio Ney <sneycampos@gmail.com>,
    Silvio Ney <sneycampos@gmail.com>

From: Silvio Ney <sneycampos@gmail.com>

tree_entry_interesting() still walks every item in ps->items linearly,
so commands like ls-tree, diff-tree, and log spend O(ps->nr) time per
tree entry when given many literal pathspecs.

Build the ancestor directory hash table lazily inside
pathspec_ensure_literal_ancestors() so index-only callers pay nothing
for it. Guard initialization with a mutex and atomic acquire/release
state (0 unbuilt, 1 ready, -1 fallback to the linear loop) for thread
safety, e.g. under git grep --threads. Under non-GCC/non-Clang
compilers with threads enabled, read the state under the same mutex.

Walk each path's directory prefixes deepest-to-shallowest so insertion
stops at the first ancestor already present, with a forward fallback for
paths deeper than 64 levels. In tree-walk.c, do_match_literal() probes
base prefixes for exact directory matches, rejects bases that are not
ancestors with all_entries_not_interesting, and probes base + entry via
pathspec_literal_find_pair() without copying into base.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 pathspec.c                        | 223 +++++++++++++++++++++++++++++-
 pathspec.h                        |  36 +++++
 t/t6138-pathspec-literal-index.sh |  45 ++++++
 tree-walk.c                       | 107 ++++++++++++++
 4 files changed, 410 insertions(+), 1 deletion(-)

diff --git a/pathspec.c b/pathspec.c
index e1c2307d0a..23931029c0 100644
--- a/pathspec.c
+++ b/pathspec.c
@@ -600,7 +600,9 @@ static void free_literal_pathspec_index(struct pathspec *pathspec)
 {
 	if (!pathspec->literal_index)
 		return;
+	pthread_mutex_destroy(&pathspec->literal_index->ancestors_mutex);
 	free(pathspec->literal_index->exact);
+	free(pathspec->literal_index->ancestors);
 	free(pathspec->literal_index->next);
 	FREE_AND_NULL(pathspec->literal_index);
 }
@@ -616,10 +618,214 @@ static void record_len_stats(uint32_t len, uint32_t *min_len,
 		*len_mask |= (uint64_t)1 << len;
 }
 
+static void ancestor_table_grow(struct pathspec_literal_index *idx)
+{
+	size_t old_cap = idx->ancestors ? (size_t)idx->ancestor_mask + 1 : 0;
+	size_t new_cap = old_cap ? old_cap * 2 : 64;
+	struct pathspec_literal_entry *new_table;
+	uint32_t new_mask = (uint32_t)(new_cap - 1);
+	size_t s;
+
+	ALLOC_ARRAY(new_table, new_cap);
+	for (s = 0; s < new_cap; s++)
+		new_table[s].item_idx = -1;
+
+	for (s = 0; s < old_cap; s++) {
+		const struct pathspec_literal_entry *old = &idx->ancestors[s];
+		uint32_t slot;
+
+		if (old->item_idx < 0)
+			continue;
+		slot = old->hash & new_mask;
+		while (new_table[slot].item_idx >= 0)
+			slot = (slot + 1) & new_mask;
+		new_table[slot] = *old;
+	}
+
+	free(idx->ancestors);
+	idx->ancestors = new_table;
+	idx->ancestor_mask = new_mask;
+}
+
+static int ancestor_table_insert(struct pathspec_literal_index *idx,
+				 const struct pathspec_item *items,
+				 size_t *ancestor_nr,
+				 uint32_t hash, const char *key,
+				 uint32_t key_len, int32_t item_idx)
+{
+	uint32_t slot;
+
+	if (!idx->ancestors ||
+	    (*ancestor_nr + 1) * 2 > (size_t)idx->ancestor_mask + 1) {
+		if (idx->ancestors &&
+		    (size_t)idx->ancestor_mask + 1 > (size_t)UINT32_MAX / 2)
+			return -1;
+		ancestor_table_grow(idx);
+	}
+
+	slot = hash & idx->ancestor_mask;
+	for (;; slot = (slot + 1) & idx->ancestor_mask) {
+		struct pathspec_literal_entry *e = &idx->ancestors[slot];
+
+		if (e->item_idx < 0) {
+			e->hash = hash;
+			e->key_len = key_len;
+			e->item_idx = item_idx;
+			e->flags = 0;
+			(*ancestor_nr)++;
+			record_len_stats(key_len, &idx->min_ancestor_len,
+					 &idx->max_ancestor_len,
+					 &idx->ancestor_len_mask);
+			return 1;
+		}
+		if (e->hash == hash && e->key_len == key_len &&
+		    !memcmp(items[e->item_idx].match, key, key_len))
+			return 0;
+	}
+}
+
+static inline int literal_ancestors_load(struct pathspec_literal_index *idx)
+{
+#if !HAVE_THREADS
+	return idx->ancestors_built;
+#elif defined(__GNUC__) || defined(__clang__)
+	return __atomic_load_n(&idx->ancestors_built, __ATOMIC_ACQUIRE);
+#else
+	int val;
+
+	pthread_mutex_lock(&idx->ancestors_mutex);
+	val = idx->ancestors_built;
+	pthread_mutex_unlock(&idx->ancestors_mutex);
+	return val;
+#endif
+}
+
+static inline void literal_ancestors_store(struct pathspec_literal_index *idx, int val)
+{
+#if !HAVE_THREADS
+	idx->ancestors_built = val;
+#elif defined(__GNUC__) || defined(__clang__)
+	__atomic_store_n(&idx->ancestors_built, val, __ATOMIC_RELEASE);
+#else
+	idx->ancestors_built = val; /* caller holds idx->ancestors_mutex */
+#endif
+}
+
+int pathspec_ensure_literal_ancestors(const struct pathspec *pathspec)
+{
+	struct pathspec_literal_index *idx = pathspec->literal_index;
+	size_t ancestor_nr = 0;
+	int i, state;
+
+	if (!idx)
+		return 0;
+	state = literal_ancestors_load(idx);
+	if (state)
+		return state > 0;
+
+	pthread_mutex_lock(&idx->ancestors_mutex);
+	if (idx->ancestors_built) {
+		state = idx->ancestors_built;
+		goto unlock;
+	}
+
+	for (i = 0; i < pathspec->nr; i++) {
+		const struct pathspec_item *item = &pathspec->items[i];
+		int key_len = pathspec_literal_key_len(item->match, item->len);
+		uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
+		int slash_pos[64];
+		uint32_t slash_hash[64];
+		int n_slashes = 0, pos, s;
+		int overflow = 0;
+
+		for (pos = 0; pos < key_len; pos++) {
+			unsigned char c = (unsigned char)item->match[pos];
+
+			if (c == '/' && pos > 0) {
+				if (n_slashes < 64) {
+					slash_pos[n_slashes] = pos;
+					slash_hash[n_slashes] =
+						pathspec_literal_hash_finalize(raw_hash);
+					n_slashes++;
+				} else {
+					overflow = 1;
+				}
+			}
+			raw_hash = pathspec_hash_step(raw_hash, c);
+		}
+
+		/*
+		 * Pre-size to exact table capacity on first directory seen to
+		 * avoid repeated small rehashes on large pathspec sets.
+		 */
+		if (n_slashes && !idx->ancestors) {
+			size_t init_cap = (size_t)idx->exact_mask + 1;
+			struct pathspec_literal_entry *table;
+			size_t k;
+
+			ALLOC_ARRAY(table, init_cap);
+			for (k = 0; k < init_cap; k++)
+				table[k].item_idx = -1;
+			idx->ancestors = table;
+			idx->ancestor_mask = idx->exact_mask;
+		}
+
+		if (overflow) {
+			raw_hash = PATHSPEC_FNV_OFFSET;
+			for (pos = 0; pos < key_len; pos++) {
+				unsigned char c = (unsigned char)item->match[pos];
+
+				if (c == '/' && pos > 0) {
+					uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+					if (ancestor_table_insert(idx, pathspec->items,
+								  &ancestor_nr, h,
+								  item->match,
+								  (uint32_t)pos, i) < 0)
+						goto fail;
+				}
+				raw_hash = pathspec_hash_step(raw_hash, c);
+			}
+			continue;
+		}
+
+		/*
+		 * Walk deepest-to-shallowest: if a directory is already in the
+		 * table, all of its parents are guaranteed to be there too.
+		 */
+		for (s = n_slashes - 1; s >= 0; s--) {
+			int ins = ancestor_table_insert(idx, pathspec->items,
+							&ancestor_nr,
+							slash_hash[s],
+							item->match,
+							(uint32_t)slash_pos[s], i);
+			if (ins < 0)
+				goto fail;
+			if (ins == 0)
+				break;
+		}
+	}
+
+	state = 1;
+	literal_ancestors_store(idx, state);
+	goto unlock;
+
+fail:
+	FREE_AND_NULL(idx->ancestors);
+	idx->ancestor_mask = 0;
+	idx->min_ancestor_len = UINT32_MAX;
+	idx->max_ancestor_len = 0;
+	idx->ancestor_len_mask = 0;
+	state = -1;
+	literal_ancestors_store(idx, state);
+unlock:
+	pthread_mutex_unlock(&idx->ancestors_mutex);
+	return state > 0;
+}
+
 static void dup_literal_pathspec_index(struct pathspec *dst,
 				       const struct pathspec *src)
 {
-	const struct pathspec_literal_index *sidx = src->literal_index;
+	struct pathspec_literal_index *sidx = src->literal_index;
 	struct pathspec_literal_index *didx;
 	size_t exact_cap;
 
@@ -628,8 +834,21 @@ static void dup_literal_pathspec_index(struct pathspec *dst,
 
 	didx = xmalloc(sizeof(*didx));
 	*didx = *sidx;
+	pthread_mutex_init(&didx->ancestors_mutex, NULL);
 	exact_cap = (size_t)sidx->exact_mask + 1;
 	DUP_ARRAY(didx->exact, sidx->exact, exact_cap);
+	if (literal_ancestors_load(sidx) > 0 && sidx->ancestors) {
+		size_t ancestor_cap = (size_t)sidx->ancestor_mask + 1;
+		DUP_ARRAY(didx->ancestors, sidx->ancestors, ancestor_cap);
+		didx->ancestors_built = 1;
+	} else {
+		didx->ancestors = NULL;
+		didx->ancestor_mask = 0;
+		didx->min_ancestor_len = UINT32_MAX;
+		didx->max_ancestor_len = 0;
+		didx->ancestor_len_mask = 0;
+		didx->ancestors_built = 0;
+	}
 	DUP_ARRAY(didx->next, sidx->next, dst->nr);
 	dst->literal_index = didx;
 }
@@ -669,8 +888,10 @@ void pathspec_build_literal_index(struct pathspec *pathspec)
 	}
 
 	idx = xcalloc(1, sizeof(*idx));
+	pthread_mutex_init(&idx->ancestors_mutex, NULL);
 	idx->exact_mask = (uint32_t)(table_size - 1);
 	idx->min_key_len = UINT32_MAX;
+	idx->min_ancestor_len = UINT32_MAX;
 	idx->empty_head = -1;
 	ALLOC_ARRAY(idx->exact, table_size);
 	ALLOC_ARRAY(idx->next, pathspec->nr);
diff --git a/pathspec.h b/pathspec.h
index 695cad9c94..a0fa5b2226 100644
--- a/pathspec.h
+++ b/pathspec.h
@@ -1,6 +1,8 @@
 #ifndef PATHSPEC_H
 #define PATHSPEC_H
 
+#include "thread-utils.h"
+
 struct index_state;
 
 /* Pathspec magic */
@@ -37,12 +39,19 @@ struct pathspec_literal_entry {
 
 struct pathspec_literal_index {
 	uint32_t exact_mask;
+	uint32_t ancestor_mask;
 	uint32_t min_key_len;
 	uint32_t max_key_len;
 	uint64_t key_len_mask;
+	uint32_t min_ancestor_len;
+	uint32_t max_ancestor_len;
+	uint64_t ancestor_len_mask;
 	struct pathspec_literal_entry *exact;
+	struct pathspec_literal_entry *ancestors;
 	int *next;
 	int32_t empty_head;
+	int ancestors_built;
+	pthread_mutex_t ancestors_mutex;
 	unsigned int has_empty_no_slash:1;
 	unsigned int has_empty_with_slash:1;
 };
@@ -140,7 +149,34 @@ pathspec_literal_find(const struct pathspec_literal_entry *table,
 	}
 }
 
+static inline const struct pathspec_literal_entry *
+pathspec_literal_find_pair(const struct pathspec_literal_entry *table,
+			   uint32_t mask,
+			   const struct pathspec_item *items,
+			   uint32_t hash,
+			   const char *a, size_t alen,
+			   const char *b, size_t blen)
+{
+	size_t total = alen + blen;
+	uint32_t slot = hash & mask;
+
+	for (;; slot = (slot + 1) & mask) {
+		const struct pathspec_literal_entry *e = &table[slot];
+		const char *m;
+
+		if (e->item_idx < 0)
+			return NULL;
+		if (e->hash != hash || e->key_len != total)
+			continue;
+		m = items[e->item_idx].match;
+		if ((!alen || !memcmp(m, a, alen)) &&
+		    (!blen || !memcmp(m + alen, b, blen)))
+			return e;
+	}
+}
+
 void pathspec_build_literal_index(struct pathspec *pathspec);
+int pathspec_ensure_literal_ancestors(const struct pathspec *pathspec);
 
 #define GUARD_PATHSPEC(ps, mask) \
 	do { \
diff --git a/t/t6138-pathspec-literal-index.sh b/t/t6138-pathspec-literal-index.sh
index 835d8c60c8..ac5d12baba 100755
--- a/t/t6138-pathspec-literal-index.sh
+++ b/t/t6138-pathspec-literal-index.sh
@@ -137,4 +137,49 @@ test_expect_success 'rm --cached -r -n works with indexed literal pathspecs' '
 	test_grep "rm .pad/01." actual
 '
 
+test_expect_success 'tree-walk matches files, gitlinks, deep paths, and excludes' '
+	cat >expect <<-EOF &&
+	foo-bar/x
+	foo/bar
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	submod
+	EOF
+	git ls-tree -r --name-only HEAD -- $PAD a/ submod submod/ submod/inner foo/bar foo-bar >actual &&
+	test_cmp expect actual &&
+
+	cat >expect <<-EOF &&
+	$deep_file
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-tree -r --name-only HEAD -- $PAD "$deep_file" >actual &&
+	test_cmp expect actual &&
+
+	git ls-tree -r --name-only HEAD >expect &&
+	git ls-tree -r --name-only HEAD -- $PAD . >actual &&
+	test_cmp expect actual &&
+
+	echo submod >expect &&
+	git diff-tree -r --name-only HEAD~1 HEAD -- $PAD submod >actual &&
+	test_cmp expect actual &&
+
+	cat >expect <<-EOF &&
+	b/c
+	b/sub/e
+	b/sub/f
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git diff-tree --root -r --name-only --no-commit-id HEAD~1 -- $PAD b ":!b/d" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'log handles indexed literal pathspecs for gitlinks and deep paths' '
+	git log --format=%s -- $PAD submod >actual &&
+	test_write_lines submod init >expect &&
+	test_cmp expect actual &&
+
+	git log --format=%s -- $PAD "$deep_file" >actual &&
+	test_write_lines init >expect &&
+	test_cmp expect actual
+'
+
 test_done
diff --git a/tree-walk.c b/tree-walk.c
index 39856a8270..46a66f127a 100644
--- a/tree-walk.c
+++ b/tree-walk.c
@@ -1015,6 +1015,109 @@ static int match_wildcard_base(const struct pathspec_item *item,
 	return entry_interesting;
 }
 
+static enum interesting do_match_literal(const struct name_entry *entry,
+					 size_t pathlen,
+					 const struct strbuf *base,
+					 const struct pathspec *ps)
+{
+	const struct pathspec_literal_index *idx = ps->literal_index;
+	const char *base_str = base->buf;
+	size_t baselen = base->len;
+	uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
+	uint32_t base_raw_hash = PATHSPEC_FNV_OFFSET;
+	size_t full_len, pos;
+	int is_dir = S_ISDIR(entry->mode);
+	int is_gitlink = S_ISGITLINK(entry->mode);
+
+	if (idx->has_empty_no_slash)
+		return all_entries_interesting;
+
+	if (idx->has_empty_with_slash) {
+		if (baselen > 0 && base_str[0] == '/')
+			return all_entries_interesting;
+		if (!baselen && pathlen > 0 && entry->path[0] == '/')
+			return entry_interesting;
+	}
+
+	/* Hash base once, checking each directory boundary for exact match. */
+	for (pos = 0; pos < baselen; pos++) {
+		unsigned char c = (unsigned char)base_str[pos];
+
+		if (c == '/' && pos > 0 &&
+		    pathspec_literal_len_possible((uint32_t)pos,
+						  idx->min_key_len,
+						  idx->max_key_len,
+						  idx->key_len_mask)) {
+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+			if (pathspec_literal_find(idx->exact, idx->exact_mask,
+						  ps->items, h,
+						  base_str, (uint32_t)pos))
+				return all_entries_interesting;
+		}
+		if (pos == baselen - 1)
+			base_raw_hash = raw_hash;
+		raw_hash = pathspec_hash_step(raw_hash, c);
+	}
+
+	/*
+	 * If base itself is not an ancestor of any pathspec (and matched no
+	 * exact directory prefix above), nothing in this directory can match.
+	 */
+	if (baselen > 0) {
+		uint32_t base_key_len = (uint32_t)(baselen - 1);
+		uint32_t base_hash;
+
+		if (!idx->ancestors ||
+		    !pathspec_literal_len_possible(base_key_len,
+						   idx->min_ancestor_len,
+						   idx->max_ancestor_len,
+						   idx->ancestor_len_mask))
+			return all_entries_not_interesting;
+		base_hash = pathspec_literal_hash_finalize(base_raw_hash);
+		if (!pathspec_literal_find(idx->ancestors, idx->ancestor_mask,
+					   ps->items, base_hash,
+					   base_str, base_key_len))
+			return all_entries_not_interesting;
+	}
+
+	full_len = baselen + pathlen;
+	if (full_len > 0 && full_len <= UINT32_MAX) {
+		uint32_t full_hash = pathspec_literal_hash_finalize(
+			pathspec_hash_buf(raw_hash, entry->path, pathlen));
+		uint32_t key_len = (uint32_t)full_len;
+
+		if (pathspec_literal_len_possible(key_len,
+						  idx->min_key_len,
+						  idx->max_key_len,
+						  idx->key_len_mask)) {
+			const struct pathspec_literal_entry *e =
+				pathspec_literal_find_pair(idx->exact,
+							   idx->exact_mask,
+							   ps->items, full_hash,
+							   base_str, baselen,
+							   entry->path, pathlen);
+			if (e && ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
+				  ((is_dir || is_gitlink) &&
+				   (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))))
+				return entry_interesting;
+		}
+
+		if (is_dir && idx->ancestors &&
+		    pathspec_literal_len_possible(key_len,
+						  idx->min_ancestor_len,
+						  idx->max_ancestor_len,
+						  idx->ancestor_len_mask) &&
+		    pathspec_literal_find_pair(idx->ancestors,
+					       idx->ancestor_mask,
+					       ps->items, full_hash,
+					       base_str, baselen,
+					       entry->path, pathlen))
+			return entry_interesting;
+	}
+
+	return entry_not_interesting;
+}
+
 /*
  * Is a tree entry interesting given the pathspec we have?
  *
@@ -1055,6 +1158,10 @@ static enum interesting do_match(struct index_state *istate,
 
 	pathlen = tree_entry_len(entry);
 
+	if (ps->literal_index && !exclude &&
+	    pathspec_ensure_literal_ancestors(ps))
+		return do_match_literal(entry, pathlen, base, ps);
+
 	for (i = ps->nr - 1; i >= 0; i--) {
 		const struct pathspec_item *item = ps->items+i;
 		const char *match = item->match;
-- 
gitgitgadget

