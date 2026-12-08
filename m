Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750095;
	b=HW+0kIkz5JjKIW/d3fTNmvlgzCyfY2Y3j8rAdfZfSVWD/6OH2e9sonpr6cdXprPGrm/Q
	 2e/S08M7MvxwGwWQt3WQabVa67TIsFL/kkudRw1Ij5kcuaDL5CmoWK7hHSr1iJldc+gf1
	 Rkmi586zksI3qTwTxeY+eFyGyaP6f/P6FSJF7wA0MJACewpSYc6M7Xx4Mgcr6MPAArBOB
	 8Ob/x7tNFUOX7KfvIzootg4cguXLoVms2qwLSgDay+22dEkYyy9o1EK2TN70DuIkviabH
	 j0V0jms8OZMfsMLRLiaua+iTRBViRoDs7b2j+xdcadTBgZPWMES9qT/SMa3sWGpza7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
	b=L4ECjYQ89D++s9vETy1ODqKPhcMO0UKtOKcuNiILlMGBqair9lLprxUbjVKTkkXz/6jI
	 Eji/HWNNt96I2i4diefoG9uIg8Pv/s1v8jOw6j+tpV0YSxKS2f3i9Z+KVwu/8CEAGlVGo
	 USXPaTbDY4SnBOuvxjo+BJ6Ev4RhQo7ouo+p3dVgZeRNwdVT5KXbyDUnGxTZqGLnhw7z0
	 o5mIM0XQGIxzKw3a2KjtHPNBGuJf+COnvwjPlrHPNOmow4g8Hst6XzGjdTxAXQqubFSHv
	 Ec/ggeyeyy3SFYVwb/YyeXOqgtHEijKSBNrc1Wy3CF27Df9SMvUnp/3uSA/cz70COxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhVtgkHJ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356EA606A334
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 17:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhVtgkHJ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so15276c88.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 09:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750094; x=1797354894; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
        b=hhVtgkHJGyNKEZIQ5/VTBu/PeQdax0FrErNVE8OW0Au38RXxbY14OznS0/RXQi1f66
         Lh2bM35r4rp3O3M8X4wKZfhTU4KMHe/Q2H/zH4afXlc/nRCb3+8d2lyzYjGJgsPtDm6E
         xGBuGtKqZCYexxmmlwQTmZY14fzjPp9NnlFDuw5OuFBR7H7CPKNGc71QG8mJfmFA/R1j
         f4oeHpHzQpm1e+QJTTZE7sm2hyTe/UgA5a6ILlttflSBkIR0HnsNLkYVowif/pyCSJmw
         bFDc4ilLUmKAUcigLhmpSwRX3YRpgIn2tpwiZIGAxBWr0X75ST8iqgl3/IhwxojiuIZa
         lHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750094; x=1797354894;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
        b=dQ5V0fwk+o/9rpNaKg6NkA8Y+vK6eGZMbrUyDCOUvIcHEk2estMewoBHFCkQkvT8Jl
         eW0BW0SbnsMFwuQefc7uIjCJ7yBYPQy9i/EV9MjNS6V1ZQRz/QsGZmk/ZwgZ0vElSBnP
         9gEIaAb5Vl9HMnfwEAfntsyXJ5h2jauQB61U8MKlafIJ4omxhDeN7AbCzXE8OvrHUcFM
         RDx6dsz+dQO924D0+T8DwcVg+W3mMZp31+FXHPWmlzRXX9XtDv3UKc09CPJV3yJq0sxj
         CdDiBG5jLBfMq/RQeHeVvQJJNNQqkQ7ToDaIz+KAhOVtsMVtg2iR5F1RLAzBjYpoPL/V
         C1BQ==
X-Gm-Message-State: APuU4Z8Di4asn3Agatgp3POP6jTJAyilZSp0z2mDZjnPe0mvm/QqmWzu
	wLZMqyLzPctNElfr9FMBMDjtcpPKVdE4U4nUVxjsN63eEu1kz061pkXmTAIEBQ==
X-Gm-Gg: AZFdTZektlwYNDNS15BLZu46g0XyDkTciQgKC8U3mCKsLyZ4IVGXt4xJuiszoLghgc6
	RnwG1uDqrGpWnWDo6W75krSi/TnUy1iWCnVcUXNa1WnnQ2V6G3M5TuwHl+xSs+pzYNItKi08Xed
	a3bDAbWf/ocqrhtVRk7m902CsHldesknWSg88fq6CxQY6PuodnW/1HhDElxJvnfKjkoXG2jRrT9
	qiSiXKPWxE/4zWi07Lqyjb3Rp9BTTKprwUeY5k9w8PTtERRKRkEJL/RrtvbaE/XE4R1slBIrmOw
	mCZh8yQO+w4VrYOqr/KQ5GPwjRqZJ5THy2jJXAujD6NfMu+CPlLLl0ErGwm+mEXedIXc7miUtQd
	lhzp/OMrBYM2kgcpBj1i3f3yRoPZ17xMGqCqV61E632oVShOTWvlkuBklh5Y52M2dBieg1CKVmV
	JctOiSv2iEy9LrcgjBLXZjKKp2SPwhCQMNZaeBTX/pq6zcJZD5WcQhXsUd0i+Lk3GHFPNbqJ5a4
	0JyDM3hLVeJToIuYajipgGUOn5lStEbc5VNjzV7sMFC+s3u3UjT+tRdX30Bn816iXzzHTNy8qK8
	USA4Ee5tDlzX/KZGu6cAwQJiRl00GThV
X-Received: by 2002:a05:7022:d45:b0:1b5:8967:b255 with SMTP id a92af1059eb24-1b5d711252fmr12916775c88.28.1796750094034;
        Tue, 08 Dec 2026 09:14:54 -0800 (PST)
Received: from [127.0.0.1] ([52.161.180.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm53762834c88.0.2026.12.08.09.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:14:53 -0800 (PST)
Message-Id: <30dd22bf09903742522aca1a807c85ebfd837c06.1796750091.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 17:14:50 +0000
Subject: [PATCH v3 1/2] tree-walk: preserve large entry path lengths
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Tree entry path lengths were stored in unsigned int and int even
though tree buffers are sized with size_t.  The path bytes themselves
were not truncated, but the decoded length wrapped (to -2 in the
t1600 test).

This became visible after 53d5cfc3b8 (tree-walk: use size_t for the
size of tree buffers, 2026-10-30) stopped truncating the tree size:
walkers could reach the full entry, but its path length had already
wrapped.  In t1600, update_tree_entry() then used the wrapped length
to find the next entry, ended up in the middle of the name, and died
with "malformed mode in tree entry"; traverse_trees() reached
create_ce_entry() first, where traverse_path_len() sign-extends the
wrapped length and dies in st_add() with a size_t overflow.

Keep the decoded length as size_t throughout tree-walk and widen the
remaining int variables that hold entry path lengths or base path
lengths (in find_tree_entry(), do_match() and match_entry(), in
traverse_trees() and its helpers, in read_tree_at(), emit_path() and
grep_tree()), so walkers handle or reject large paths cleanly instead
of reading out of bounds or matching on wrapped lengths.

Turn max_tree_entry_len into a size_t parsed with git_parse_size_t()
so the fsck largePathname comparison works across the full range and
rejects negative values.  Document in gitdatamodel(7) that the tree
format imposes no fixed filename length limit, that the fsck
largePathname check defaults to 4096 bytes, and that OS limits can be
lower, leaving rejection of such trees to the configurable fsck
check.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/gitdatamodel.adoc |  7 +++++-
 builtin/grep.c                  |  6 ++---
 fsck.c                          |  4 ++--
 tree-diff.c                     |  2 +-
 tree-walk.c                     | 42 ++++++++++++++++++---------------
 tree-walk.h                     |  4 ++--
 tree.c                          |  2 +-
 7 files changed, 38 insertions(+), 29 deletions(-)

diff --git a/Documentation/gitdatamodel.adoc b/Documentation/gitdatamodel.adoc
index 056b866f25..713a284d98 100644
--- a/Documentation/gitdatamodel.adoc
+++ b/Documentation/gitdatamodel.adoc
@@ -85,7 +85,12 @@ tree::
     It can contain files or other trees (which are subdirectories).
     It lists, for each item in the tree:
 +
-1. The *filename*, for example `hello.py`
+1. The *filename*, for example `hello.py`. The tree format itself imposes
+   no fixed limit on the filename length, but such names are not portable
+   across all systems: the `largePathname` check of linkgit:git-fsck[1]
+   warns about names longer than 4096 bytes by default, and operating
+   systems impose lower limits (POSIX `NAME_MAX` is 255 bytes on Linux,
+   and Windows limits full paths to 260 characters by default).
 2. The *file type*, which must be one of these five types:
   - *regular file*
   - *executable file*
diff --git a/builtin/grep.c b/builtin/grep.c
index 22f0a1b0d0..f9f762745f 100644
--- a/builtin/grep.c
+++ b/builtin/grep.c
@@ -618,7 +618,7 @@ static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
 	int hit = 0;
 	enum interesting match = entry_not_interesting;
 	struct name_entry entry;
-	int old_baselen = base->len;
+	size_t old_baselen = base->len;
 	struct strbuf name = STRBUF_INIT;
 	int name_base_len = 0;
 	if (repo->submodule_prefix) {
@@ -627,7 +627,7 @@ static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
 	}
 
 	while (tree_entry(tree, &entry)) {
-		int te_len = tree_entry_len(&entry);
+		size_t te_len = tree_entry_len(&entry);
 
 		if (match != all_entries_interesting) {
 			strbuf_addstr(&name, base->buf + tn_len);
@@ -688,7 +688,7 @@ static void collect_blob_oids_for_tree(struct repository *repo,
 				       struct oidset *blob_oids)
 {
 	struct name_entry entry;
-	int old_baselen = base->len;
+	size_t old_baselen = base->len;
 	struct strbuf name = STRBUF_INIT;
 	enum interesting match = entry_not_interesting;
 
diff --git a/fsck.c b/fsck.c
index 94c8651c7d..8f68112b6d 100644
--- a/fsck.c
+++ b/fsck.c
@@ -23,7 +23,7 @@
 #include "config.h"
 #include "help.h"
 
-static ssize_t max_tree_entry_len = 4096;
+static size_t max_tree_entry_len = 4096;
 
 #define STR(x) #x
 #define MSG_ID(id, msg_type) { STR(id), NULL, NULL, FSCK_##msg_type },
@@ -167,7 +167,7 @@ void fsck_set_msg_type(struct fsck_options *options,
 			msg_type_str = to_free =
 				xmemdupz(msg_type_str, colon - msg_type_str);
 			colon++;
-			if (!git_parse_ssize_t(colon, &max_tree_entry_len))
+			if (!git_parse_size_t(colon, &max_tree_entry_len))
 				die("unable to parse max tree entry len: %s", colon);
 		}
 	}
diff --git a/tree-diff.c b/tree-diff.c
index 2f5c956d02..38ac465666 100644
--- a/tree-diff.c
+++ b/tree-diff.c
@@ -208,7 +208,7 @@ static void emit_path(struct combine_diff_path ***tail,
 	unsigned short mode;
 	const char *path;
 	const struct object_id *oid;
-	int pathlen;
+	size_t pathlen;
 	int old_baselen = base->len;
 	int i, isdir, recurse = 0, emitthis = 1;
 
diff --git a/tree-walk.c b/tree-walk.c
index aaac1fd48d..39856a8270 100644
--- a/tree-walk.c
+++ b/tree-walk.c
@@ -17,7 +17,7 @@
 static int decode_tree_entry(struct tree_desc *desc, const char *buf, size_t size, struct strbuf *err)
 {
 	const char *path;
-	unsigned int len;
+	size_t len;
 	uint16_t mode;
 	const unsigned hashsz = desc->algo->rawsz;
 
@@ -261,7 +261,7 @@ struct tree_desc_x {
 	struct tree_desc_skip *skip;
 };
 
-static int check_entry_match(const char *a, int a_len, const char *b, int b_len)
+static int check_entry_match(const char *a, size_t a_len, const char *b, size_t b_len)
 {
 	/*
 	 * The caller wants to pick *a* from a tree or nothing.
@@ -328,10 +328,10 @@ static int check_entry_match(const char *a, int a_len, const char *b, int b_len)
 static void extended_entry_extract(struct tree_desc_x *t,
 				   struct name_entry *a,
 				   const char *first,
-				   int first_len)
+				   size_t first_len)
 {
 	const char *path;
-	int len;
+	size_t len;
 	struct tree_desc probe;
 	struct tree_desc_skip *skip;
 
@@ -474,9 +474,9 @@ int traverse_trees(struct index_state *istate,
 		int trees_used;
 		unsigned long mask, dirmask;
 		const char *first = NULL;
-		int first_len = 0;
+		size_t first_len = 0;
 		struct name_entry *e = NULL;
-		int len;
+		size_t len;
 
 		for (i = 0; i < n; i++) {
 			e = entry + i;
@@ -569,11 +569,12 @@ static int find_tree_entry(struct repository *r, struct tree_desc *t,
 			   const char *name, struct object_id *result,
 			   unsigned short *mode)
 {
-	int namelen = strlen(name);
+	size_t namelen = strlen(name);
 	while (t->size) {
 		const char *entry;
 		struct object_id oid;
-		int entrylen, cmp;
+		size_t entrylen;
+		int cmp;
 
 		oidcpy(&oid, tree_entry_extract(t, &entry, mode));
 		entrylen = tree_entry_len(&t->entry);
@@ -838,8 +839,8 @@ done:
 }
 
 static int match_entry(const struct pathspec_item *item,
-		       const struct name_entry *entry, int pathlen,
-		       const char *match, int matchlen,
+		       const struct name_entry *entry, size_t pathlen,
+		       const char *match, size_t matchlen,
 		       enum interesting *never_interesting)
 {
 	int m = -1; /* signals that we haven't called strncmp() */
@@ -930,10 +931,12 @@ static int match_entry(const struct pathspec_item *item,
 
 /* :(icase)-aware string compare */
 static int basecmp(const struct pathspec_item *item,
-		   const char *base, const char *match, int len)
+		   const char *base, const char *match, size_t len)
 {
 	if (item->magic & PATHSPEC_ICASE) {
-		int ret, n = len > item->prefix ? item->prefix : len;
+		int ret;
+		size_t prefix = item->prefix;
+		size_t n = len > prefix ? prefix : len;
 		ret = strncmp(base, match, n);
 		if (ret)
 			return ret;
@@ -946,7 +949,7 @@ static int basecmp(const struct pathspec_item *item,
 
 static int match_dir_prefix(const struct pathspec_item *item,
 			    const char *base,
-			    const char *match, int matchlen)
+			    const char *match, size_t matchlen)
 {
 	if (basecmp(item, base, match, matchlen))
 		return 0;
@@ -970,15 +973,15 @@ static int match_dir_prefix(const struct pathspec_item *item,
  * non-zero if base is matched.
  */
 static int match_wildcard_base(const struct pathspec_item *item,
-			       const char *base, int baselen,
-			       int *matched)
+			       const char *base, size_t baselen,
+			       size_t *matched)
 {
 	const char *match = item->match;
 	/* the wildcard part is not considered in this function */
-	int matchlen = item->nowildcard_len;
+	size_t matchlen = item->nowildcard_len;
 
 	if (baselen) {
-		int dirlen;
+		size_t dirlen;
 		/*
 		 * Return early if base is longer than the
 		 * non-wildcard part but it does not match.
@@ -1025,7 +1028,8 @@ static enum interesting do_match(struct index_state *istate,
 				 int exclude)
 {
 	int i;
-	int pathlen, baselen = base->len;
+	size_t pathlen;
+	size_t baselen = base->len;
 	enum interesting never_interesting = ps->has_wildcard ?
 		entry_not_interesting : all_entries_not_interesting;
 
@@ -1055,7 +1059,7 @@ static enum interesting do_match(struct index_state *istate,
 		const struct pathspec_item *item = ps->items+i;
 		const char *match = item->match;
 		const char *base_str = base->buf;
-		int matchlen = item->len, matched = 0;
+		size_t matchlen = item->len, matched = 0;
 
 		if ((!exclude &&   item->magic & PATHSPEC_EXCLUDE) ||
 		    ( exclude && !(item->magic & PATHSPEC_EXCLUDE)))
diff --git a/tree-walk.h b/tree-walk.h
index 5ccd4a9361..7c154e7ace 100644
--- a/tree-walk.h
+++ b/tree-walk.h
@@ -16,7 +16,7 @@ struct repository;
 struct name_entry {
 	struct object_id oid;
 	const char *path;
-	int pathlen;
+	size_t pathlen;
 	unsigned int mode;
 };
 
@@ -61,7 +61,7 @@ static inline const struct object_id *tree_entry_extract(struct tree_desc *desc,
  * memory structure of a tree entry to avoid the overhead of using a
  * generic strlen().
  */
-static inline int tree_entry_len(const struct name_entry *ne)
+static inline size_t tree_entry_len(const struct name_entry *ne)
 {
 	return ne->pathlen;
 }
diff --git a/tree.c b/tree.c
index d37b9bc7b1..be123ecf64 100644
--- a/tree.c
+++ b/tree.c
@@ -20,7 +20,7 @@ int read_tree_at(struct repository *r,
 	struct tree_desc desc;
 	struct name_entry entry;
 	struct object_id oid;
-	int len, oldlen = base->len;
+	size_t len, oldlen = base->len;
 	enum interesting retval = entry_not_interesting;
 
 	if (depth > r->settings.max_allowed_tree_depth)
-- 
gitgitgadget

