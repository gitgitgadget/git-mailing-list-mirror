Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654801;
	b=JEtosN0oeXn7otqqy6bSjR6D+8TBmdnzSSfY2sAKa4t0nCfnYNDjACLb/I8LHbgQI0Jw
	 1dHqvyXcgwrEIOPTX2VqQnztNWbZFZNIYDAnwzgwphsLNfmQ4D3pKdAX8+To33TMeZfWI
	 mEdodlIlyhFdS5mN4oUrrTjtgmBkbNZwoz+C7traimQbuXw0wOM41n0C4IiRBaPGCnd+5
	 U3cVhLXSbUfPC8alSMEESAQzheaaGDozCeYxMKEkJ2uJhOWUZWJ/F32ACz5oEx6YRN+kN
	 srlz/lW0CfkJxXClVLW+nyxdOKtPRGBwsRjr44ibqjGqQh/JnrM6BE4fjfYfsAc6IwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=8G3ISUBuvHX9PbASHyMbKxwd/oUMCOlMqkaDo79wmTY=;
	b=G+SSt7eQKSTyA0Hnck65qRDlb3Xur7gfoDafx0m+XEoiaR9RX+FXNeQK6ppBS/SUenG0
	 SgzDGwnSdESLxhjnYGZhvEA1uURLB5i7XGiwWj8dezEVJwWqjuozDG/yiKCY3VkAVG+yJ
	 PZQNdT0feqpHkh27UZgi8ywMEd+sm83pvbzUU8BUJyFjfJE3dxioiVEyp+B85ins2mFOM
	 comhwWvyjSJ1n+9JJ0X8B1xn2RjW8Sog4WdyNVD6yzeodSkrj9xJVYC+aX2WUfBK0Ns0d
	 MHMEU9A/y4pMiPAKnK3byqeAD5oeoQ+A5yfH36JJNen2hWHJFRbBSDOSp8IJsJn/dzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHvsEmBw;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D10606A685
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 18:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D10606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHvsEmBw
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22973cad1so3713321b3a.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 10:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654799; x=1799259599; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8G3ISUBuvHX9PbASHyMbKxwd/oUMCOlMqkaDo79wmTY=;
        b=nHvsEmBwV2MPn/JPXw2MCqDR5G1sUuP9zCqY4aywOgr/yUEW5j3JA9KYNavbXO7Ju5
         FbR4IpgXKyhgOJnwfXBGYPhTfum6zn35L6mWb0xfTY/J0dklj66XhRkengXF8k0SyBz3
         7OhFtzLWp7MRqB/ph9Fw3rG8lXQl9RLyluhag50kGqfHEaz/F8BiDKkcKZU3DQJApvrg
         PWopfNlKwr+AcZ7JyhKK1QSHlaXHXzvOhD1tcGoJ8Wq2jS6DPQmdVRUYP9BB6RxX5L96
         PsQX6rPxbrdsgL851jd9yc/EWDkGhRnnanoQ0Mw5NOgMCLMsHhg9qdjoaxBcWr4ygg25
         FY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654799; x=1799259599;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8G3ISUBuvHX9PbASHyMbKxwd/oUMCOlMqkaDo79wmTY=;
        b=zG89OZFkZsv7tskiGBiw/CV3sAFZsNoer2voat6Lo3A0f/qevduNczoGK+PDTjzat1
         NHAGK2o2nfwUpqu57zER6kkA29tS7RocX3At2jZXlMEk5rwGnmKtsuoCoDSm2Un07a7s
         JNznXokgrZynHZj7g1aPgblhEQ9DXlg+ktpEEh2mV98jhZ5C3iVlPLB7JbaSGdFRkxxo
         AuPR6T+mAON7ZlQFFhtTcykA2ip7Wz0+U28hpJgqpkhyqbsUTwgI/O6RcdP6ayA5mLXP
         cKy8/8qYTPpEVNwRb6SkFPSkv2cKY64+n1RkLU/lGE/SLWLUWFPnjMwuKj0AbIMzjJ16
         g4Yg==
X-Gm-Message-State: AB4q+uHKwoYes05ev0B+2wWlF5sbh2PblmiNMN+DlvLFi8jGX9uUAkGv
	p6aLxReo1dp8QWNI1pM3V22eId9dIUlR2gW3qGqjYVp8EIzz82SM/XP/goZ/Tg==
X-Gm-Gg: AZFdTZfypvMPzVyI7THkI/tyGbJ/TZl/cKiJERtNEvmJZ79ZZFtdJx/vuyYpz5mchh8
	Kwi1tQ+9ICysHcBwp+jDbwV5bJrznWBuErAzJ/qk+y07CLueND1MXyL1pKxMc8Fr5GXBeX9toCO
	KbAWE+gNMAlauxy1IwQdYEUjfJyS8pPQuIK6IKTJ6d3UCO/MED7Ewclna/srjND9+lO0WpquiY1
	QDVajF4027NAe0YFS1IS85s/00JIaGSH7t14w9dZNUCgr/yE2JIgmKBl/Il6YmfPif05D8SHy7u
	aiMM5Z3AE1C/XBy0IgSqaURvYyF/MPTbhFi7J6NK0+SQ6rojj7XR6vkZM20KTOAr/ZQj03Ivc11
	Ki2kf0Q/4jsB2RxEjorh4eVxn+/f+6otqmD2N6Jbb0EZXEkA4j+ZwmSeP7VCKYn61tu6fa+pL9k
	la8wIBLMpC7+33a8LnZ0jr3v1Rc4rOLcfgeQf5d2edmeNFs6dtAElZFmjotkFqpWynGzIO29RDj
	ns1JBdRJrbAhuI2NW8HpNkpeYWYMNJd7uFRbma1OdTX8B6h99g/CMI4/5vuE3wxaareUhpo8Wna
	LdI8LRtl1bQa7OUDRP5ie1pAYg8b9lYPtWyek/yfCeAZAxinXosXJw==
X-Received: by 2002:a17:90b:4a0d:b0:3bc:a3ae:c1ff with SMTP id 98e67ed59e1d1-3bca3aec447mr6442536a91.24.1798654799354;
        Wed, 30 Dec 2026 10:19:59 -0800 (PST)
Received: from [127.0.0.1] ([20.120.164.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm55437033a91.14.2026.12.30.10.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:19:58 -0800 (PST)
Message-Id: <ebdc924d92839843d9487cb22cd191aa68a3f56a.1798654795.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
	<pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 18:19:53 +0000
Subject: [PATCH v2 2/4] pathspec: index literal pathspecs with hashmap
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

Matching a path against ps->items in do_match_pathspec() /
ce_path_match() walks every item linearly, so commands taking many
literal paths spend O(cache_nr * ps->nr) time.  This hits real-world
callers that pass hundreds or thousands of literal paths via
--pathspec-from-file or --literal-pathspecs, such as IDE Git
integrations (e.g. VS Code staging/restoring chunked path lists or
staging changed files with GIT_LITERAL_PATHSPECS=1 and
--pathspec-from-file) and staging tools like lint-staged.

Build a struct hashmap index over unique literal keys (with a single
trailing '/' stripped) when there are at least 16 pathspecs, no
wildcards, magic within FROMTOP/LITERAL/GLOB, and no item ending in
'//' (which init_pathspec_item() leaves unnormalized when :(top) or
:(prefix:N) skips prefix_path_gently()).

Each entry records the head of a descending duplicate chain (for
updating seen[]) plus representative item indices with and without a
trailing '/' so do_match_pathspec_literal() delegates all matching
semantics to match_pathspec_item() in O(1) even with duplicate
pathspecs.  Keep struct pathspec_literal_index opaque in pathspec.h
and rebuild it in copy_pathspec().

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 dir.c                             | 124 ++++++++++++++++++++
 pathspec.c                        | 183 ++++++++++++++++++++++++++++++
 pathspec.h                        |  16 +++
 t/meson.build                     |   1 +
 t/t6138-pathspec-literal-index.sh | 159 ++++++++++++++++++++++++++
 5 files changed, 483 insertions(+)
 create mode 100755 t/t6138-pathspec-literal-index.sh

diff --git a/dir.c b/dir.c
index d9572e4886..c52be4a506 100644
--- a/dir.c
+++ b/dir.c
@@ -16,6 +16,7 @@
 #include "dir.h"
 #include "environment.h"
 #include "gettext.h"
+#include "hashmap.h"
 #include "name-hash.h"
 #include "object-file.h"
 #include "path.h"
@@ -496,6 +497,122 @@ static int match_pathspec_item(struct index_state *istate,
 	return 0;
 }
 
+static int match_literal_entry(struct index_state *istate,
+			       const struct pathspec *ps,
+			       const struct pathspec_literal_match *m,
+			       const char *name, int namelen,
+			       int prefix, char *seen,
+			       unsigned flags, int retval)
+{
+	if (!m)
+		return retval;
+
+	if (!seen) {
+		int idxs[2] = { m->no_slash_idx, m->with_slash_idx };
+
+		for (int k = 0; k < 2; k++) {
+			int how;
+
+			if (idxs[k] < 0)
+				continue;
+			how = match_pathspec_item(istate, &ps->items[idxs[k]],
+						  prefix, name, namelen, flags);
+			if (retval < how)
+				retval = how;
+			if (retval == MATCHED_EXACTLY)
+				return retval;
+		}
+		return retval;
+	}
+
+	for (int i = m->item_idx; i >= 0; i = pathspec_literal_next(ps, i)) {
+		int how;
+
+		if (seen[i] == MATCHED_EXACTLY)
+			continue;
+		how = match_pathspec_item(istate, &ps->items[i],
+					  prefix, name, namelen, flags);
+		if (how) {
+			if (retval < how)
+				retval = how;
+			if (seen[i] < how)
+				seen[i] = how;
+		}
+	}
+	return retval;
+}
+
+static int do_match_pathspec_literal(struct index_state *istate,
+				     const struct pathspec *ps,
+				     const char *full_name, int full_namelen,
+				     int prefix, char *seen,
+				     unsigned flags)
+{
+	const char *name = full_name + prefix;
+	int namelen = full_namelen - prefix;
+	int retval = 0;
+	unsigned int hash = 0;
+	int hashed = 0, probed_len = -1;
+
+	if (!prefix) {
+		retval = match_literal_entry(istate, ps,
+					     pathspec_literal_empty(ps),
+					     name, namelen, prefix, seen,
+					     flags, retval);
+		if (!seen && retval == MATCHED_EXACTLY)
+			return retval;
+	} else {
+		int plen = full_name[prefix - 1] == '/' ? prefix - 1 : prefix;
+		const struct pathspec_literal_match *m;
+
+		if (plen) {
+			hash = memhash(full_name, plen);
+			hashed = plen;
+			m = pathspec_literal_find(ps, hash, full_name, plen);
+		} else {
+			m = pathspec_literal_empty(ps);
+		}
+		probed_len = plen;
+		retval = match_literal_entry(istate, ps, m,
+					     name, namelen, prefix, seen,
+					     flags, retval);
+		if (!seen && retval == MATCHED_EXACTLY)
+			return retval;
+	}
+
+	for (int pos = prefix; pos < full_namelen; pos++) {
+		if (full_name[pos] == '/' && pos > 0 && pos != probed_len) {
+			const struct pathspec_literal_match *m;
+
+			hash = hashed ? memhash_cont(hash, full_name + hashed,
+						     pos - hashed)
+				      : memhash(full_name, pos);
+			hashed = pos;
+			m = pathspec_literal_find(ps, hash, full_name, pos);
+			retval = match_literal_entry(istate, ps, m,
+						     name, namelen, prefix,
+						     seen, flags, retval);
+			if (!seen && retval == MATCHED_EXACTLY)
+				return retval;
+		}
+	}
+
+	if (full_namelen > 0 && full_name[full_namelen - 1] != '/' &&
+	    full_namelen > prefix) {
+		const struct pathspec_literal_match *m;
+
+		hash = hashed ? memhash_cont(hash, full_name + hashed,
+					     full_namelen - hashed)
+			      : memhash(full_name, full_namelen);
+		m = pathspec_literal_find(ps, hash, full_name, full_namelen);
+		retval = match_literal_entry(istate, ps, m,
+					     name, namelen, prefix, seen,
+					     flags, retval);
+	}
+
+	return retval;
+}
+
 /*
  * do_match_pathspec() is meant to ONLY be called by
  * match_pathspec_with_flags(); calling it directly risks pathspecs
@@ -544,6 +661,13 @@ static int do_match_pathspec(struct index_state *istate,
 			return 0;
 	}
 
+	if (ps->literal_index &&
+	    !(flags & (DO_MATCH_EXCLUDE | DO_MATCH_LEADING_PATHSPEC)) &&
+	    (!prefix || (namelen >= prefix &&
+			 !memcmp(name, ps->items[0].match, prefix))))
+		return do_match_pathspec_literal(istate, ps, name, namelen,
+						 prefix, seen, flags);
+
 	name += prefix;
 	namelen -= prefix;
 
diff --git a/pathspec.c b/pathspec.c
index 41c53ff26e..21f9b3eff5 100644
--- a/pathspec.c
+++ b/pathspec.c
@@ -6,6 +6,7 @@
 #include "dir.h"
 #include "environment.h"
 #include "gettext.h"
+#include "hashmap.h"
 #include "pathspec.h"
 #include "attr.h"
 #include "read-cache.h"
@@ -592,6 +593,180 @@ static void NORETURN unsupported_magic(const char *pattern,
 	    pattern, sb.buf);
 }
 
+#define PATHSPEC_LITERAL_INDEX_MIN 16
+#define PATHSPEC_LITERAL_INDEX_MAGIC \
+	(PATHSPEC_FROMTOP | PATHSPEC_LITERAL | PATHSPEC_GLOB)
+
+struct pathspec_literal_entry {
+	struct hashmap_entry ent;
+	const char *key;
+	size_t key_len;
+	struct pathspec_literal_match match;
+};
+
+struct pathspec_literal_index {
+	struct hashmap exact;
+	struct pathspec_literal_entry *exact_entries;
+	const struct pathspec_literal_match *empty;
+	int *next;
+};
+
+struct literal_lookup_key {
+	const char *a;
+	size_t alen;
+	const char *b;
+	size_t blen;
+};
+
+static int literal_entry_cmp(const void *cmp_data UNUSED,
+			     const struct hashmap_entry *eptr,
+			     const struct hashmap_entry *entry_or_key,
+			     const void *keydata)
+{
+	const struct pathspec_literal_entry *e =
+		container_of(eptr, const struct pathspec_literal_entry, ent);
+
+	if (keydata) {
+		const struct literal_lookup_key *k = keydata;
+		if (e->key_len != k->alen + k->blen)
+			return 1;
+		return (k->alen && memcmp(e->key, k->a, k->alen)) ||
+		       (k->blen && memcmp(e->key + k->alen, k->b, k->blen));
+	} else {
+		const struct pathspec_literal_entry *e2 =
+			container_of(entry_or_key,
+				     const struct pathspec_literal_entry, ent);
+		return e->key_len != e2->key_len ||
+		       (e->key_len && memcmp(e->key, e2->key, e->key_len));
+	}
+}
+
+static struct pathspec_literal_entry *
+literal_map_find(const struct hashmap *map, unsigned int hash,
+		 const char *a, size_t alen,
+		 const char *b, size_t blen)
+{
+	struct literal_lookup_key lookup = {
+		.a = a, .alen = alen,
+		.b = b, .blen = blen,
+	};
+	struct hashmap_entry *e = hashmap_get_from_hash(map, hash, &lookup);
+
+	return container_of_or_null(e, struct pathspec_literal_entry, ent);
+}
+
+static void free_literal_pathspec_index(struct pathspec *pathspec)
+{
+	struct pathspec_literal_index *idx = pathspec->literal_index;
+
+	if (!idx)
+		return;
+	hashmap_clear(&idx->exact);
+	free(idx->exact_entries);
+	free(idx->next);
+	FREE_AND_NULL(pathspec->literal_index);
+}
+
+const struct pathspec_literal_match *
+pathspec_literal_empty(const struct pathspec *ps)
+{
+	return ps->literal_index->empty;
+}
+
+const struct pathspec_literal_match *
+pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
+		      const char *key, size_t len)
+{
+	struct pathspec_literal_entry *e =
+		literal_map_find(&ps->literal_index->exact, hash,
+				 key, len, NULL, 0);
+	return e ? &e->match : NULL;
+}
+
+int pathspec_literal_next(const struct pathspec *ps, int item_idx)
+{
+	return ps->literal_index->next[item_idx];
+}
+
+void pathspec_build_literal_index(struct pathspec *pathspec)
+{
+	struct pathspec_literal_index *idx;
+	int i, exact_nr = 0;
+
+	if (pathspec->literal_index)
+		return;
+
+	if (pathspec->nr < PATHSPEC_LITERAL_INDEX_MIN ||
+	    pathspec->has_wildcard ||
+	    (pathspec->magic & ~PATHSPEC_LITERAL_INDEX_MAGIC))
+		return;
+
+	/*
+	 * init_pathspec_item() skips prefix_path_gently() for :(top) and
+	 * :(prefix:N), so patterns like ":(top)dir//" keep a trailing "//".
+	 * Stripping a single '/' would leave a trailing '/' in the key, so
+	 * fall back to the linear matcher to preserve existing behavior.
+	 */
+	for (i = 0; i < pathspec->nr; i++) {
+		const struct pathspec_item *item = &pathspec->items[i];
+
+		if (item->len >= 2 &&
+		    item->match[item->len - 1] == '/' &&
+		    item->match[item->len - 2] == '/')
+			return;
+	}
+
+	idx = xcalloc(1, sizeof(*idx));
+	hashmap_init(&idx->exact, literal_entry_cmp, NULL, pathspec->nr);
+	ALLOC_ARRAY(idx->exact_entries, pathspec->nr);
+	ALLOC_ARRAY(idx->next, pathspec->nr);
+
+	/*
+	 * Insert in ascending order and prepend duplicates so duplicate key
+	 * chains visit items in descending index order, matching
+	 * do_match_pathspec()'s linear loop.
+	 */
+	for (i = 0; i < pathspec->nr; i++) {
+		const struct pathspec_item *item = &pathspec->items[i];
+		size_t key_len = item->len;
+		int has_slash = 0;
+		unsigned int hash;
+		struct pathspec_literal_entry *e;
+
+		if (key_len > 0 && item->match[key_len - 1] == '/') {
+			key_len--;
+			has_slash = 1;
+		}
+
+		hash = memhash(item->match, key_len);
+		e = literal_map_find(&idx->exact, hash,
+				     item->match, key_len, NULL, 0);
+		if (e) {
+			idx->next[i] = e->match.item_idx;
+			e->match.item_idx = i;
+			if (has_slash)
+				e->match.with_slash_idx = i;
+			else
+				e->match.no_slash_idx = i;
+			continue;
+		}
+
+		e = &idx->exact_entries[exact_nr++];
+		hashmap_entry_init(&e->ent, hash);
+		e->key = item->match;
+		e->key_len = key_len;
+		e->match.item_idx = i;
+		e->match.no_slash_idx = has_slash ? -1 : i;
+		e->match.with_slash_idx = has_slash ? i : -1;
+		idx->next[i] = -1;
+		hashmap_add(&idx->exact, &e->ent);
+		if (!key_len)
+			idx->empty = &e->match;
+	}
+
+	pathspec->literal_index = idx;
+}
+
 void parse_pathspec(struct pathspec *pathspec,
 		    unsigned magic_mask, unsigned flags,
 		    const char *prefix, const char **argv)
@@ -682,6 +857,8 @@ void parse_pathspec(struct pathspec *pathspec,
 			BUG("PATHSPEC_MAXDEPTH_VALID and PATHSPEC_KEEP_ORDER are incompatible");
 		QSORT(pathspec->items, pathspec->nr, pathspec_item_cmp);
 	}
+
+	pathspec_build_literal_index(pathspec);
 }
 
 void parse_pathspec_file(struct pathspec *pathspec, unsigned magic_mask,
@@ -725,6 +902,7 @@ void copy_pathspec(struct pathspec *dst, const struct pathspec *src)
 	int i, j;
 
 	*dst = *src;
+	dst->literal_index = NULL;
 	DUP_ARRAY(dst->items, src->items, dst->nr);
 
 	for (i = 0; i < dst->nr; i++) {
@@ -742,12 +920,17 @@ void copy_pathspec(struct pathspec *dst, const struct pathspec *src)
 
 		d->attr_check = attr_check_dup(s->attr_check);
 	}
+
+	if (src->literal_index)
+		pathspec_build_literal_index(dst);
 }
 
 void clear_pathspec(struct pathspec *pathspec)
 {
 	int i, j;
 
+	free_literal_pathspec_index(pathspec);
+
 	for (i = 0; i < pathspec->nr; i++) {
 		free((void *)pathspec->items[i].match);
 		free((void *)pathspec->items[i].original);
diff --git a/pathspec.h b/pathspec.h
index fc1b9465ad..ae8cefcca0 100644
--- a/pathspec.h
+++ b/pathspec.h
@@ -2,6 +2,13 @@
 #define PATHSPEC_H
 
 struct index_state;
+struct pathspec_literal_index;
+
+struct pathspec_literal_match {
+	int item_idx;
+	int no_slash_idx;
+	int with_slash_idx;
+};
 
 /* Pathspec magic */
 #define PATHSPEC_FROMTOP	(1<<0)
@@ -53,8 +60,17 @@ struct pathspec {
 		} *attr_match;
 		struct attr_check *attr_check;
 	} *items;
+	struct pathspec_literal_index *literal_index;
 };
 
+void pathspec_build_literal_index(struct pathspec *pathspec);
+const struct pathspec_literal_match *
+pathspec_literal_empty(const struct pathspec *ps);
+const struct pathspec_literal_match *
+pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
+		      const char *key, size_t len);
+int pathspec_literal_next(const struct pathspec *ps, int item_idx);
+
 #define GUARD_PATHSPEC(ps, mask) \
 	do { \
 		if ((ps)->magic & ~(mask))	       \
diff --git a/t/meson.build b/t/meson.build
index 17dc1a044c..519fd2e8fe 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -827,6 +827,7 @@ integration_tests = [
   't6135-pathspec-with-attrs.sh',
   't6136-pathspec-in-bare.sh',
   't6137-pathspec-wildcards-literal.sh',
+  't6138-pathspec-literal-index.sh',
   't6200-fmt-merge-msg.sh',
   't6300-for-each-ref.sh',
   't6301-for-each-ref-errors.sh',
diff --git a/t/t6138-pathspec-literal-index.sh b/t/t6138-pathspec-literal-index.sh
new file mode 100755
index 0000000000..dbd37ac572
--- /dev/null
+++ b/t/t6138-pathspec-literal-index.sh
@@ -0,0 +1,159 @@
+#!/bin/sh
+
+test_description='literal pathspec index correctness'
+
+. ./test-lib.sh
+
+PAD=$(printf "pad/%02d " $(test_seq 1 20))
+deep=$(printf "d/%.0s" $(test_seq 1 68))
+deep_file="${deep}leaf.txt"
+long_file="long_$(printf "x%.0s" $(test_seq 1 100)).txt"
+
+test_expect_success 'setup repository with >= 16 literal pathspecs' '
+	mkdir -p b/sub dir/a foo foo-bar pad &&
+	touch a b/c b/d b/sub/e b/sub/f dir/a/file.txt \
+		foo/bar foo/barbaz foo/baz foo-bar/x "$long_file" &&
+	for i in $PAD
+	do
+		touch "$i" || return 1
+	done &&
+
+	git add . &&
+	blob=$(git hash-object -w --stdin </dev/null) &&
+	git update-index --add --cacheinfo 100644,"$blob","$deep_file" &&
+	git commit -q -m init &&
+	head=$(git rev-parse HEAD) &&
+	git update-index --add --cacheinfo 160000,"$head",submod &&
+	git commit -q -m submod
+'
+
+test_expect_success 'ls-files matches files, directories, trailing slashes, and duplicates' '
+	cat >expect <<-EOF &&
+	b/c
+	b/d
+	b/sub/e
+	b/sub/f
+	foo/bar
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-files -- $PAD b b/ b b/c foo/bar foo/bar/ >actual &&
+	test_cmp expect actual &&
+	git ls-files --error-unmatch -- $PAD b b/ b b/c foo/bar >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files --error-unmatch reports missing entry' '
+	test_must_fail git ls-files --error-unmatch -- $PAD missing 2>err &&
+	test_grep "did not match any file" err
+'
+
+test_expect_success 'ls-files handles trailing double slash via :(top)' '
+	printf "pad/%02d\n" $(test_seq 1 20) >expect &&
+	git ls-files -- $PAD ":(top)b//" >actual &&
+	test_cmp expect actual &&
+	git ls-files -- $PAD ":(top)submod//" >actual &&
+	test_cmp expect actual &&
+	test_must_fail git ls-files --error-unmatch -- $PAD ":(top)submod//"
+'
+
+test_expect_success 'ls-files handles gitlinks, files with trailing slash, and prefix confusion' '
+	cat >expect <<-EOF &&
+	foo-bar/x
+	foo/bar
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	submod
+	EOF
+	git ls-files -- $PAD a/ submod submod/ submod/inner foo/bar foo-bar >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files handles empty pathspec (.) and duplicates' '
+	git ls-files >expect &&
+	git ls-files -- $PAD . a . >actual &&
+	test_cmp expect actual &&
+	git ls-files --error-unmatch -- $PAD . a . >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files handles deep (>64 levels) and long (>64 bytes) paths' '
+	cat >expect <<-EOF &&
+	$deep_file
+	$long_file
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-files -- $PAD "$deep_file" "$long_file" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files handles nonzero prefix and common prefix' '
+	rel_pad=$(printf "../pad/%02d " $(test_seq 1 20)) &&
+	cat >expect <<-EOF &&
+	c
+	sub/e
+	sub/f
+	$(printf "../pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git -C b ls-files -- $rel_pad c sub/ >actual &&
+	test_cmp expect actual &&
+
+	printf "pad/%02d\n" $(test_seq 1 20) >expect &&
+	git ls-files -- $PAD >actual &&
+	test_cmp expect actual &&
+	git ls-files --error-unmatch -- $PAD >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files handles :(glob) without wildcards and :(exclude) fallback' '
+	cat >expect <<-EOF &&
+	b/sub/e
+	b/sub/f
+	foo/bar
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-files -- $PAD ":(glob)foo/bar" ":(glob)b/sub/" >actual &&
+	test_cmp expect actual &&
+
+	cat >expect <<-EOF &&
+	b/c
+	b/sub/e
+	b/sub/f
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-files -- $PAD b ":!b/d" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files handles many duplicate pathspecs' '
+	dups=$(printf "b/c %.0s" $(test_seq 1 40)) &&
+	echo b/c >expect &&
+	git ls-files -- $dups >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'add --pathspec-from-file, diff, status, and rm work with indexed literal pathspecs' '
+	test_when_finished "rm -f paths.nul && git reset -q HEAD -- foo/bar a && git checkout -- foo/bar a" &&
+	echo changed >foo/bar &&
+	echo changed >a &&
+
+	printf "%s\0" $PAD foo/bar >paths.nul &&
+	GIT_LITERAL_PATHSPECS=1 git add --pathspec-from-file=paths.nul --pathspec-file-nul &&
+
+	echo foo/bar >expect &&
+	git diff --cached --name-only >actual &&
+	test_cmp expect actual &&
+
+	git status --porcelain -- $PAD foo/bar >actual &&
+	echo "M  foo/bar" >expect &&
+	test_cmp expect actual &&
+
+	git diff --name-only -- $PAD a >actual &&
+	echo a >expect &&
+	test_cmp expect actual &&
+
+	git rm --cached -r -n -- $PAD b b/ foo/bar >actual &&
+	test_grep "rm .b/c." actual &&
+	test_grep "rm .foo/bar." actual &&
+	test_grep "rm .pad/01." actual
+'
+
+test_done
-- 
gitgitgadget

