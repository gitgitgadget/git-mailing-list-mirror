Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654801;
	b=PZEcfbTs0auQHjDGZ5pJzqSiCd6KCbKY6pqWQT1Z7j1tRqDqxnPKsGXODAvRPx4loXnr
	 OpYgpB9nJ5eA7/EUuHyZODHlqaCkKWoeYWmltp/xx0hiQS4qJNcf25Y8WxZZWYXHhLi4V
	 A8vDc5kglxub/21PKucJk86SPnxXOTvSUBVAB2lklieaEOyN+Xz6+bHymIE+0NsU1w7ks
	 gOEq5o0bVgHPk/fdph+mIM3igRD1UViurWahSJplDoMBmcCsdgiIkxTQopNqY6cnQdqz8
	 M9C0PsU0Nx7PeoPtOlXLn3zIZZ8DPW7EF19UpJDsATdrGhTJ/U1vlcD7iOkzrtCwStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=qLgtxD8Os4MebnzePrupOk5sursjdA+BBXh2EusF6lI=;
	b=I8Ee8MBSo3idsmj78LxcAVyiequ4kZGnWu1J9Um2wtGyyn5p5PiA5Jd5hdICSgxLhuNw
	 hcrhAcUXYvQJwgSTYYOcJKO8q44Lrw9Ao9DHWqYr1g2mNuizn/8ohwPGKDRMycX16RtFK
	 DSmpbbr6kAMPxF9S99VqqLKFkLcMcFYSGLi+CcX+yCBZPKe6OU1tDx+gsc0im0hQgCvgq
	 nlDmITCbt5mH68aDFCvMp0Fq+tHbIoV6I2aArBOlxaFYQ+18Mb5exV43qf/RXQMj7B6m0
	 +4ES3TbbeEETBVbGTjYjZS0Ao3ShMeh7ddmud5udlM5sorjhQLI5u0IjpFsnW2G7xtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXCrRCeG;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFD2606A686
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 18:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFD2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXCrRCeG
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f79ad9e321so47308225ad.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 10:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654801; x=1799259601; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qLgtxD8Os4MebnzePrupOk5sursjdA+BBXh2EusF6lI=;
        b=hXCrRCeGj8v/uBuQDTZ7Mx+vD8YCkAMr/JgpLSiYC2G40FKDFd/zRN2vSEIbCFb0d5
         gwFLOCKXnRIkl/k6q4+dmK6JqsdGkP3UPV4eC4UQ2gA4ALh1yt0q2vfDI2O64y987c3j
         Mn+ez782h3E5IvXdDaRpt0ES0yD4FjrVtpHQ1GFLsSEV7SwVLzt4eRBVM62wPzNDGaLJ
         Q2CJaXufD8x/xUqhPeqcgPzllFQuTFy9vIJXANkMHnJRwlvu+MTnZBkM8vb5hnyi/v0f
         XjnmUr0ycIm83hDaQ8bFN18laZiLl4yIdhRz6UgjtVigdrcEIyJupEfSwPmlKKDXwDed
         YmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654801; x=1799259601;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLgtxD8Os4MebnzePrupOk5sursjdA+BBXh2EusF6lI=;
        b=jCGwAiolmHf5tEZB/VuoGQSuKrdm4h8xi0gO/pXe6Kcg/LAnLOU3O3ARoYdrcuDhil
         4oOR1+YpxdwhBG9r3CsqPe1zHuOJZNAZ0MRYGufnyT8SJaLW2JtPY8tgpuo+0GdeZKk1
         sOjrXTgHXvMKCfMBrSTesKrPQdnAyN25m056gqOs8DgevgTiRJtrhQFSoTpaAG6Cq2xM
         88kETpBVIWmbJEP6CBacBPOWXGRc+IbMDOaeZ8pvhudwYCjLkFpOacj7Zq/55B2i5ltH
         NzIreL7YeUG7BeWfZrEAp95Fwn2McO26dR/2vbuSg4GeAFAOhtH0tqGo8yJFVidMlWwN
         Ws9A==
X-Gm-Message-State: AB4q+uEWsLxAm2tM/7iYLqBefhwi/xUdhFCaIgf130vKCj1wyVMkpSU2
	DRRSWannwBNVfndFGD+f7ZsbC64mTQRUOP0ds5wGlKYoPFnyPN4LQlqlzaitFohl
X-Gm-Gg: AZFdTZc9RHTLbtl/WxyvSh/3VsgjqABjVELqUCrPKye8YaWP/fx8iAtTbVj753YbMKr
	r/Byygm3jKR8SvtmyasCPqS2JRSAalpIvBDr50ACSmw/5XPy7ppAIlitzRmai62Hj+drTh1FGWx
	/EsrqMG1X85MbkY25fPZiYD3mcZL2yJFCOixl71Xe8WiZpvc5Fwgzj/hnrzx28X7M6VYUOMMtug
	gm9Rga1eUeHNSYkAJlGusv/H0dAv5vREOMy7AXEZmqU+5fd210v4iWHAqn35JHjr6XA2+AJB40r
	O+XiL0lwuy1P5IvmH6B/3g4eZaJferoE4tYH+U+uTBzqvKX4FyMkAzpJXE99T+CY5Wdzve9krIL
	G3Tn8sStb40XnCOOtfVZsEbjCuxbCUhGLOWQSWuU8bULlWsvDA+w7mDGSbCpF2z5299XrcW5WzF
	n/0cHgHheUbC3M/9M/BZbVWpTK6h20iROu8hCHBJ+Ru1NhHjI8Jb/q9Y3dTS0quLd4EEQU+/VLm
	XUETHkJmno9WJjZpY/6/KGgXDLLcQGNlTL4QTXRB6mNyqvsJvzecne19ufHaFATqEG5Sx8DHgPk
	ERXb77J30XzxEHrHe6wHU0iEwdYgdDomt6v4q+TW1FS72RSpCIh/+g==
X-Received: by 2002:a17:903:19e5:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f772160291mr242090775ad.52.1798654800356;
        Wed, 30 Dec 2026 10:20:00 -0800 (PST)
Received: from [127.0.0.1] ([20.120.164.96])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm132438225ad.27.2026.12.30.10.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:19:59 -0800 (PST)
Message-Id: <f91075433f7cb352312b52210ec2a523ee3f4545.1798654795.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
	<pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 18:19:54 +0000
Subject: [PATCH v2 3/4] tree-walk: use literal pathspec ancestor hashmap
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
so commands like ls-tree, diff-tree, log, and grep spend O(ps->nr)
time per tree entry when given many literal pathspecs.

Populate an ancestor directory struct hashmap backed by a mem_pool
during pathspec_build_literal_index(), walking each unique path's
directory prefixes deepest-to-shallowest and stopping at the first
ancestor already present.  Because the ancestor table is built
upfront, the literal index stays immutable after parse_pathspec() and
requires no locking for threaded callers such as git grep --threads.

In tree-walk.c, do_match_literal() probes base prefixes for exact
directory matches, rejects bases that are not ancestors with
all_entries_not_interesting, and probes base + entry via
pathspec_literal_find_pair() and pathspec_literal_has_ancestor()
without copying into base.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 pathspec.c                        | 58 +++++++++++++++++++++++++
 pathspec.h                        |  7 ++++
 t/t6138-pathspec-literal-index.sh | 53 +++++++++++++++++++++++
 tree-walk.c                       | 70 +++++++++++++++++++++++++++++++
 4 files changed, 188 insertions(+)

diff --git a/pathspec.c b/pathspec.c
index 21f9b3eff5..64b3b00b4c 100644
--- a/pathspec.c
+++ b/pathspec.c
@@ -7,6 +7,7 @@
 #include "environment.h"
 #include "gettext.h"
 #include "hashmap.h"
+#include "mem-pool.h"
 #include "pathspec.h"
 #include "attr.h"
 #include "read-cache.h"
@@ -606,7 +607,9 @@ struct pathspec_literal_entry {
 
 struct pathspec_literal_index {
 	struct hashmap exact;
+	struct hashmap ancestors;
 	struct pathspec_literal_entry *exact_entries;
+	struct mem_pool ancestor_pool;
 	const struct pathspec_literal_match *empty;
 	int *next;
 };
@@ -655,6 +658,23 @@ literal_map_find(const struct hashmap *map, unsigned int hash,
 	return container_of_or_null(e, struct pathspec_literal_entry, ent);
 }
 
+static int literal_ancestor_insert(struct pathspec_literal_index *idx,
+				   const char *key, size_t key_len)
+{
+	unsigned int hash = memhash(key, key_len);
+	struct pathspec_literal_entry *e;
+
+	if (literal_map_find(&idx->ancestors, hash, key, key_len, NULL, 0))
+		return 0;
+
+	e = mem_pool_calloc(&idx->ancestor_pool, 1, sizeof(*e));
+	hashmap_entry_init(&e->ent, hash);
+	e->key = key;
+	e->key_len = key_len;
+	hashmap_add(&idx->ancestors, &e->ent);
+	return 1;
+}
+
 static void free_literal_pathspec_index(struct pathspec *pathspec)
 {
 	struct pathspec_literal_index *idx = pathspec->literal_index;
@@ -662,7 +682,9 @@ static void free_literal_pathspec_index(struct pathspec *pathspec)
 	if (!idx)
 		return;
 	hashmap_clear(&idx->exact);
+	hashmap_clear(&idx->ancestors);
 	free(idx->exact_entries);
+	mem_pool_discard(&idx->ancestor_pool, 0);
 	free(idx->next);
 	FREE_AND_NULL(pathspec->literal_index);
 }
@@ -683,6 +705,25 @@ pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
 	return e ? &e->match : NULL;
 }
 
+const struct pathspec_literal_match *
+pathspec_literal_find_pair(const struct pathspec *ps, unsigned int hash,
+			   const char *a, size_t alen,
+			   const char *b, size_t blen)
+{
+	struct pathspec_literal_entry *e =
+		literal_map_find(&ps->literal_index->exact, hash,
+				 a, alen, b, blen);
+	return e ? &e->match : NULL;
+}
+
+int pathspec_literal_has_ancestor(const struct pathspec *ps, unsigned int hash,
+				  const char *a, size_t alen,
+				  const char *b, size_t blen)
+{
+	return !!literal_map_find(&ps->literal_index->ancestors, hash,
+				  a, alen, b, blen);
+}
+
 int pathspec_literal_next(const struct pathspec *ps, int item_idx)
 {
 	return ps->literal_index->next[item_idx];
@@ -718,7 +759,13 @@ void pathspec_build_literal_index(struct pathspec *pathspec)
 
 	idx = xcalloc(1, sizeof(*idx));
 	hashmap_init(&idx->exact, literal_entry_cmp, NULL, pathspec->nr);
+	{
+		struct hashmap empty_ancestors =
+			HASHMAP_INIT(literal_entry_cmp, NULL);
+		idx->ancestors = empty_ancestors;
+	}
 	ALLOC_ARRAY(idx->exact_entries, pathspec->nr);
+	mem_pool_init(&idx->ancestor_pool, 0);
 	ALLOC_ARRAY(idx->next, pathspec->nr);
 
 	/*
@@ -762,6 +809,17 @@ void pathspec_build_literal_index(struct pathspec *pathspec)
 		hashmap_add(&idx->exact, &e->ent);
 		if (!key_len)
 			idx->empty = &e->match;
+
+		/*
+		 * Insert directory ancestors deepest-to-shallowest; once an
+		 * ancestor is already present, all of its parents are too.
+		 */
+		for (size_t pos = key_len; pos > 1; pos--) {
+			if (item->match[pos - 1] != '/')
+				continue;
+			if (!literal_ancestor_insert(idx, item->match, pos - 1))
+				break;
+		}
 	}
 
 	pathspec->literal_index = idx;
diff --git a/pathspec.h b/pathspec.h
index ae8cefcca0..dc8b122601 100644
--- a/pathspec.h
+++ b/pathspec.h
@@ -69,6 +69,13 @@ pathspec_literal_empty(const struct pathspec *ps);
 const struct pathspec_literal_match *
 pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
 		      const char *key, size_t len);
+const struct pathspec_literal_match *
+pathspec_literal_find_pair(const struct pathspec *ps, unsigned int hash,
+			   const char *a, size_t alen,
+			   const char *b, size_t blen);
+int pathspec_literal_has_ancestor(const struct pathspec *ps, unsigned int hash,
+				  const char *a, size_t alen,
+				  const char *b, size_t blen);
 int pathspec_literal_next(const struct pathspec *ps, int item_idx);
 
 #define GUARD_PATHSPEC(ps, mask) \
diff --git a/t/t6138-pathspec-literal-index.sh b/t/t6138-pathspec-literal-index.sh
index dbd37ac572..de7f1dedb4 100755
--- a/t/t6138-pathspec-literal-index.sh
+++ b/t/t6138-pathspec-literal-index.sh
@@ -156,4 +156,57 @@ test_expect_success 'add --pathspec-from-file, diff, status, and rm work with in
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
+test_expect_success 'log and threaded grep handle indexed literal pathspecs' '
+	git log --format=%s -- $PAD submod >actual &&
+	test_write_lines submod init >expect &&
+	test_cmp expect actual &&
+
+	git log --format=%s -- $PAD "$deep_file" >actual &&
+	test_write_lines init >expect &&
+	test_cmp expect actual &&
+
+	orig_head=$(git rev-parse HEAD) &&
+	test_when_finished "git reset -q --hard $orig_head" &&
+	echo needle >foo/bar &&
+	git commit -q -m needle foo/bar &&
+	echo "HEAD:foo/bar:needle" >expect &&
+	git grep --threads=4 needle HEAD -- $PAD foo/bar >actual &&
+	test_cmp expect actual
+'
+
 test_done
diff --git a/tree-walk.c b/tree-walk.c
index 39856a8270..480d2fdf64 100644
--- a/tree-walk.c
+++ b/tree-walk.c
@@ -4,6 +4,7 @@
 #include "tree-walk.h"
 #include "dir.h"
 #include "gettext.h"
+#include "hashmap.h"
 #include "hex.h"
 #include "object-file.h"
 #include "odb.h"
@@ -1015,6 +1016,72 @@ static int match_wildcard_base(const struct pathspec_item *item,
 	return entry_interesting;
 }
 
+static enum interesting do_match_literal(const struct name_entry *entry,
+					 size_t pathlen,
+					 const struct strbuf *base,
+					 const struct pathspec *ps)
+{
+	const struct pathspec_literal_match *empty = pathspec_literal_empty(ps);
+	const char *base_str = base->buf;
+	size_t baselen = base->len;
+	unsigned int hash = 0;
+	size_t hashed = 0;
+	int is_dir = S_ISDIR(entry->mode);
+	int is_gitlink = S_ISGITLINK(entry->mode);
+
+	if (empty) {
+		if (empty->no_slash_idx >= 0)
+			return all_entries_interesting;
+		if (empty->with_slash_idx >= 0) {
+			if (baselen > 0 && base_str[0] == '/')
+				return all_entries_interesting;
+			if (!baselen && pathlen > 0 && entry->path[0] == '/')
+				return entry_interesting;
+		}
+	}
+
+	for (size_t pos = 0; pos < baselen; pos++) {
+		if (base_str[pos] == '/' && pos > 0) {
+			hash = hashed ? memhash_cont(hash, base_str + hashed,
+						     pos - hashed)
+				      : memhash(base_str, pos);
+			hashed = pos;
+			if (pathspec_literal_find(ps, hash, base_str, pos))
+				return all_entries_interesting;
+		}
+	}
+
+	if (baselen > 0) {
+		if (baselen == 1 ||
+		    !pathspec_literal_has_ancestor(ps, hash, base_str,
+						   baselen - 1, NULL, 0))
+			return all_entries_not_interesting;
+		hash = memhash_cont(hash, base_str + hashed, baselen - hashed);
+	}
+
+	if (baselen + pathlen > 0) {
+		unsigned int full_hash = baselen ?
+			memhash_cont(hash, entry->path, pathlen) :
+			memhash(entry->path, pathlen);
+		const struct pathspec_literal_match *m =
+			pathspec_literal_find_pair(ps, full_hash,
+						   base_str, baselen,
+						   entry->path, pathlen);
+
+		if (m && (m->no_slash_idx >= 0 ||
+			  ((is_dir || is_gitlink) && m->with_slash_idx >= 0)))
+			return entry_interesting;
+
+		if (is_dir &&
+		    pathspec_literal_has_ancestor(ps, full_hash,
+						  base_str, baselen,
+						  entry->path, pathlen))
+			return entry_interesting;
+	}
+
+	return entry_not_interesting;
+}
+
 /*
  * Is a tree entry interesting given the pathspec we have?
  *
@@ -1055,6 +1122,9 @@ static enum interesting do_match(struct index_state *istate,
 
 	pathlen = tree_entry_len(entry);
 
+	if (ps->literal_index && !exclude)
+		return do_match_literal(entry, pathlen, base, ps);
+
 	for (i = ps->nr - 1; i >= 0; i--) {
 		const struct pathspec_item *item = ps->items+i;
 		const char *match = item->match;
-- 
gitgitgadget

