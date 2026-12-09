Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810587;
	b=rraVkXsZSYJI7f+De/Jb/kMM4IuzE3DtjuOozLDdTP6Y0YLT7sHQQ5//LTWiHVjbUvMY
	 kpbBcUoQm5nUQSLildkQJsz3QT9aSd2wFU4s2BGg0YI6HpQ+IrrcJJf1KeCRTXj6tkAOx
	 lrx5g0TnZeoCkLzXZ00sS3SptADu0U60i/XefP2ZZ4+8Ne3bLDVk75MFcpHpS7cOOPGZa
	 tseEX9z/y1y5Pr4YYujo+t6gyaSwPbYmYdH8FG/Gm6TAx5lJsmHLTlLmOVkDIla3pXmPi
	 I8yBfhClLfCS7nwfQ+i9UaBpH8xQlVQdhDkSNgtoFeZ3dub3lLhD4M/OvbSjiAUyDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
	b=5bMwio4qeJcLqHhWOHWkRJRktxUbRhyhbOK/Ov2v65vdTdi8apXOH88gYoXcDfqVaZbX
	 0OFDWNnSmU95AiBmnM/XtD1Ak4jWNCnuNpV/0Hnof7UU3viI/zl5Vsz7AZvgMAgXo6MD7
	 K9c5xntSuA7BtcvKA+8sKfmvzfUDHcQmx66DWpQnloONWV4gOQa8l2PUvsL23zo0Ga7bl
	 LBxR15JE5v7YEj3RbVaUwIiiWDqDvJB/Psiikq4eXXJA6BIGaLyvgAuNOEES1lLBja6wp
	 RvdqP/zvkBZkNJ3U/TZOXAlOG+EPMMNC3dE4uLM19/yCbuL5hb+aDXIaIhHMUyDb9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZxuPPa9;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA06606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 10:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZxuPPa9
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b45386310so382791eaf.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 02:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810586; x=1797415386; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
        b=kZxuPPa9ImUvpmdvKRLbqmrs1zy1TXKyabQ31RklU6GZ9MCI6/c3VluKV9PsLLcTe6
         M5qog1awDJl5pgJaJnkxpWZJvJ4jglXoQUaPncK+QsIBAENveSO2L/3d6wEG4p3cVTRM
         qGuQCs07IT7ndUhmXzXnLexCF47pmM8XjbqCI3TL7PfMtN6FpC0W+DKmDLPdt89Q1Zbf
         8gIk/2HFlJMWm8Jo0d9g8XZ75D6Q9M6ssBbA40A7Pwx9dZMmBmw3OJifSitAgUXeSni5
         RYqCA5FHiMPTPDRuJIrPT6500IBGbBWI187Nw+FkBZZ+wjR/QQaXYHF3ZWsmkn7QkcvJ
         aZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810586; x=1797415386;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoJRpdUPU15nUL91Ch0duOSF5AZ4r5C7ZH4Hit/UXEY=;
        b=O7GIQdPELjwinmzjTG1Pn5kl8Rt83ImKV/KlBqY9fPXOnR1j72z77+9oB+fuG1S09y
         q8sWeePNNH3Y4V2gNbGjf9Ce0xs2/KbstGFBMWq0mNAeF4swGLudRfAM77qQjt6bxWmf
         Fie5ZYF+2VQQsyuel4xZzMn87UXSM53HctCJ9ecizhu3q6DuANMCMesfZbjPi9l1WZTp
         tCGJqBM8jsWWDe0mlsOh3dtGBfmvKo2Z86q8CJ+YzQwpRUCTF4U0nMvXJ6z4wGSDP0RL
         S9yZoaHXD21pmsPM4wevFo2Y8pn/8VRWg5Bpcf0rIFCH50rI8QKP2O+iXv2GPpoh84Gg
         w3Fw==
X-Gm-Message-State: APuU4Z+9u340RwWsmfYcHwLgH4R5sCF6Adpt/dAh77OiC+SPTR5rZ1yF
	cGKfg+fPEIxW16YG6X+P2OaChvCCborIpkmDCjMkj/KWQtKWoqlq8/c1LEjNrA==
X-Gm-Gg: AZFdTZf3dQPolKShoHkszidgkGSqr8EYh0q1ySdfc1lPz0bTLj+SKaCAJMU4425Qywe
	8rgTIUh4vPfBABQFRg9YeVxEcMSD6iCrUs2wDqOGKN095iPmx7xmFN/tlnhLpba4GG1qirnMwdq
	eLrzv206ZibuFj+AsiQsmE10dCYcezOrW+0oKJeLlTKhCLq/OQecpuvSB+1mZT7jZ0T/BwHCUij
	x2QqsvTG8W3iKeR+P2ure5fyKOnD/4elGZEfT0DH1pDDSGvILRhx1FvvOy6J5901SbekuH4DQ8V
	O2BbkCqmJAA23y6T1mFu/k5anBDfzi0ZK6YhFKhXEmd3dILa5bjfJraEnBVbHhuCN2s1f3fwi/P
	DfW9WcABjptSqXztVt5/8crioRug3dhSnD0tZCWKVEf4IIjze2pfYRJqHidjq2TyRfHupj4f74p
	um1jWBIbSe0x2hDVgpSdomtwkLp3B6TfGPF5uBiJCpVOOEIMAzWdn/buvz+Fu4WxC8t+hUeDw2x
	A0UD22FRZn/rsbRg3dWPMxE0MRieDwuXNoOotBWxozjNxVtze0K1j86hlXX2sSMcvePznQPSbIE
	E4XK9MDZFjT24Z9uJ9rHqEN6mpLtiX39/Lk=
X-Received: by 2002:a05:6820:c5ca:20b0:71b:ea67:e110 with SMTP id 006d021491bc7-71c29c513a8mr1211369eaf.79.1796810586137;
        Wed, 09 Dec 2026 02:03:06 -0800 (PST)
Received: from [127.0.0.1] ([135.232.216.86])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4b41f1c74sm1708060fac.0.2026.12.09.02.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:03:04 -0800 (PST)
Message-Id: <30dd22bf09903742522aca1a807c85ebfd837c06.1796810581.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
References: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 10:03:00 +0000
Subject: [PATCH 1/2] tree-walk: preserve large entry path lengths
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

