Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918737;
	b=s3hFZGCG5jv5AoyPUX1SKOm1z3Oep6/t0A3x5WCClfQ69FtO9XZweXIgVMzxsxV0xaNs
	 7XVHcSSi5tQ6kLj291DIN7jgmDaZzulMh8eixCfO86xJ4x3YF+kDxveWTrN4/W9U2XGyG
	 mJdiLpxL/GbQtD46j+qiZ159IbksL1f/i5SIl12iv6XxEb8nFwljAEl6b8ptRUETNtODV
	 COMiCw1qNGX4fLyO56w4oKvYgcc/7uHmw+XM5T/XJD5ESlvf13LGZTBmet2tnt3x7+3Hg
	 uO4oC5NTrAZg8fNUEZbrtW73/j2BBIgXHIaHcqYzmbgXDvd4wcxclWyKApzk0Uv7wdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=6nksh0wquT9lIxnhmNeB9h+djsaOwE97MoyaR+Lx3BY=;
	b=gAC5f26fQ8ji3v9FJ0L4E0kZGMc2IkuMIUwNnwxw3X5vHQo6CI8cxUJ5DgVnZSRMyxi1
	 1xxVzOl2/chWpYsuL5JCqB1k2I75dZryxQ5LTYXWVRaR69uAMtISfM5OGkgJMiHubkeax
	 jYMQhV594tPDl7vksKlU9voUlpgYGjQHzAbCW/LKyKUOPvkpIs5eXTeaxnPe8PG65oSTz
	 a07TzBEYbZ6RWrEC8E0FZ9yjgBOxCLDHusWNIsj32xxrjhNHoDGCP0oI29zQywDHaFZ3v
	 61YssfN604pTH13elAoOPP7yYy3F6kYFJiDd/+AdEeMD4uhH3ynQrmOoY/oY2ELePGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5h1nhSF;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AED606A33A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AED606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5h1nhSF
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-864199c81d2so25380a34.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918736; x=1797523536; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6nksh0wquT9lIxnhmNeB9h+djsaOwE97MoyaR+Lx3BY=;
        b=Z5h1nhSFacmyZtAof6KWlW4FGayft4BIhTl/hVMP9o/v4JdUYdOnwJDleNGV8MHuuk
         e+d7i4NHAGvFL6mqRessv2hYZ+wQm/YVzJoxl0JzYMiyBTWUvfnQDxBLxRsr8zZObiZu
         qhy53A1Kvu625MiWIbDipj5ooCQHyEjwlX9K4PDmePoZWPQqST4n9mcUPHg0EiHUXyeF
         W4dJ8JCScToJQXcGxSeCuBCsfUNC0pI72L0dK1cBAxwbj5WKyPYT1a4LnGHPObcfr/9V
         YHqnyVIQH6jCn8cOUiD1GpHwtB/x0ffB2p/opsxw9/G4mP2v9NnfNteydwJDYKjAmEjC
         kIsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918736; x=1797523536;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nksh0wquT9lIxnhmNeB9h+djsaOwE97MoyaR+Lx3BY=;
        b=n+ThhJ9wdNxg9POCO3/gxpnom8UC/GuURaePqh4lHLldEKAhfVwKHwjfwYIrIjaBJd
         7uDjmcWwLhfVARUFfzvgrFKLrJD1eheo1NCZxIuWAdZ1V6TvPfidDzFurht89FZro6qo
         SKasmP1v6gkr2lHHgcwxlwK8gkiK7T0JF4EPdXNYlo+DD5uSR7NOayYEMqv/KUAE9oTS
         x6gZkMrJnf59GeoufAcs2tQyZEw4BCpWI4XND0UpWIXiCOkQDjQgjSP8/AyOj4g5r3sN
         e9ctULFR8AD38eR8T05CTteUSoEUvXnHn/81pddqjrMpnttttxTOnZVMu/QCWmKcIcH+
         g3VA==
X-Gm-Message-State: APuU4Z/VdmlRU2gssJ5YZ/1R6iauh4Sb9mAbu4Q0tyTgGMj20HG4sFa9
	hZN7kGYZYnXd+iY9GY3g+INrq/W1Qwfn+BQCu450p1KVLHxGjaWNs5D4Untgvg==
X-Gm-Gg: AZFdTZcgTegcDJPlEsUsqDuTz+wevOPeVHk5FOuL2HuKfKVhnsW2AVnl+KTKUunzUjV
	XaOoiFPp90XRVbcaCgzECrBVSxf5al2UeNMZhrn5M01o/d4+J0nMbXIcHrkpcMtzVkqxHwTpMHo
	45IUhODUVBS/xBoAWPuze5PAykmTPDzWFfEtRXYIEQ0YOPBiDCYcwMHEyieOSUlJ1eeqob8wN1a
	/48q6QfX35Rdu9OYXYos4RAie1k5vKu5MuLfYiBoE+KZtqtFlg27Ue5QkDeMjx7aEbbYDqmo9lu
	YAyjmX0e5QM5cPMY5mI3UygQkPLMqtACBb92PzX7WObrSF62hMmrr9ITB6SLftMmE+2f6gCnIfE
	DH0TJ252z60kx/C6jpKUXDkySVFNCk/+9q8UVgRGgAa3khdu0dxWn7E0EYyFjlUXQljAHKAdknj
	txucIP8Jj4oxIbM9MDjDlPh2Oaf6MCBaO2HzuPTyOxtqMLZVbD9HP4+l6VOxKL5XEGkBnRpMPav
	21vDcNREDdegqlhwSn/N5qChpsvq/5/7SWRbSX6fqLT13TOs2rCk2alS3o+brhpd/PjPWNipEph
	jMh2RASobYJOLQl47nl/WcnEzfnw2Mw6
X-Received: by 2002:a05:6830:924:b0:863:fb93:e5ff with SMTP id 46e09a7af769-8643c3ef774mr6409040a34.12.1796918735620;
        Thu, 10 Dec 2026 08:05:35 -0800 (PST)
Received: from [127.0.0.1] ([64.236.201.54])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm5211049a34.24.2026.12.10.08.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:35 -0800 (PST)
Message-Id: <2b8420a9b0ae2a69c7211f34adc73508402a999e.1796918733.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 16:05:31 +0000
Subject: [PATCH v4 1/3] tree-walk: preserve large entry path lengths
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
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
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
Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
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

