Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165937;
	b=XbULHOnO+xMVvnw1jBZCOizClJvIbm0/D2KlKWEGO16rohluAuQwk6dFFaplAHeDumQH
	 RkfMMtw6gs4802oJmwJPqUMN3ScaVmd9Iw2+bTNUNEyxxj7QUzuhbTiJSZPjDwZ9jimy8
	 rEojhm5KAAGw7Teuti6HFwiDKUF5Ufcjd06gH2Tv8B0S4nukKRU0wQnsLdxVnbB03qU1B
	 Kb/ElJxZdah5bid6xtgRBAA12u4EkjtJYWWQPg9cmZ/3LfV+ejdcY5Qeu0YMJ7UXXmSmV
	 Kj+dsFDFmBX7d5KcYumsLjWO9IVm7+Eg2JX9TnxPWgRquPy1PralSf20I8tQpg4j09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=gF4YchZrh1V5IBfFb0xerffyn7lfXL0YMt3s6XK2Omg=;
	b=wVwVCXQ8YSjB697fpWsVQD1vRcygTweDLMSfd9jLXI7tXrWXwPd8WD/7aQ7jva9qJN+t
	 Oghc8S0TnyEOSo/AJAWYBt3+0tv5YlptcM2jQd+ewaEZ7RUpjIi9u4/IKPEY98jR2VDBK
	 Um+OdfxULFzxGc49R/eSJFgGKASElFqkBoGQyoJE90/sKsT3LQl8DfB3zbjAexU36WYuM
	 GMZ32dmGFQNFjky8tFRrPI19b0VUJr1+leiYP9p1pE0QZ8fWFISoCmLyu1Ng15wmYh9Ei
	 QaVODadr2TUT5V/ZWOmwHU30AKHsmzYi5E5mD+4HyessqhmTVNfoQ3FCbxlHQYYpYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/Q6Vfp9";
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC18606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/Q6Vfp9
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c03f0e077so1034451eaf.0
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165935; x=1797770735; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gF4YchZrh1V5IBfFb0xerffyn7lfXL0YMt3s6XK2Omg=;
        b=L/Q6Vfp91MVY3h9PTWDGBxFdgCFP4VT0yNCTD8bdzDT2xvx35lIK/E8S95ePNuSuGi
         JN6jP6SalqlH4m0I/s8jXBggDPQKaAN9RHUPft+wuC/6N8U6pYWnLZOQdCdf38FNPsPS
         gPObQVQomk8OxrTL1WGbZ/YpsgA7kcwJHL5Rz4j7sKGGZauKFPjqeu+xGyp+sABe4Dok
         hocRcY1TSO+HVQXpwcb4iqdHo4f7lLgq8lM+siv0Qel5PIsRZMimAXHaaNxUZR8DfDzQ
         ntLs1uXzXErIVsqsnayYgb9X9PW20Y4DXbn1pbSIxdrpSH7FgGSKHbDoeETku4YtV2Zs
         fpRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165935; x=1797770735;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF4YchZrh1V5IBfFb0xerffyn7lfXL0YMt3s6XK2Omg=;
        b=FwPIoNe8COdiA1gzr7Fh+hMKwlvf8P9f0izIUjCaoJ3sH5WHhtSNEB9JqZi4IZKXEb
         DOsfUpzOWbXeY6rozHU+rzGK0wUVhKAM6n5JHucLfmJPfYcu4YnPdx263N4WdyHSbVBj
         ghD2y0242lwdKgYi23rjEnygBfM3+wC+Jg35PDGmkdHqWS9QM/HGndAX7A+ipMJcsxCe
         3qqZ0Ip/8vN2OhJFKYDP/vBT2wO5Ryp7OrZjUg+kQzvIt/NifGGm5lOWSMS3Ay0f/jnQ
         zH/3PddHLfjpc9/46VaAX2qK4w5layRXTlWXdoG75EJl3m5M0+rwmAgbdxP/JMXD0584
         Xveg==
X-Gm-Message-State: APuU4Z81fY1/7WSF2B1/BSyxDwr3dmQXFkIKhbhij8BP1HRMC+fm0WO6
	MGOUtG0BU93bnQcG+JOnlQ/92RCyDLswrTf2Z9nR8RCQq/OKKvzQwsk3bT1D7c+j
X-Gm-Gg: AZFdTZcO80k6PGsSFJMM3eMEUz9aGNmin3jkRu03Rp/aYHr2bicApNXmn9G9YOmi/3+
	bduOb57X9H5sHV0k2KMYI0Kqh4w6xagU+jWJ3jyPyUZg37deLumLt6sXOdyAsa1TQ+0MyuCCk1j
	HUc4qvpysUr6oXJXM86s5QQn5t7CyWgq2WMPHNBWCyhiQVk/92XGwE8DGDCyfAXOFOKF8Ba181L
	9H7XfqH6KKzNskjxrtOe5bUxTmTxnerWGs8c7FXX7mrBK2MLfY1oANVaukeF0GiVdr0ieOz/+go
	N5Y1yURaAjn8LHmbkxsxnMHKJn4B41iVbwMbrBonF/K52vdWRU/7iYfBRD5WCF+qqlRwJ5+Dskb
	YMZBH3vicAwK2H34sjbCPFPMbwoDPjqTGC83vtlJL3eGdWmmzamIgjTUbg0J4EmAlSmZZCBd8eA
	EmhPisSHrwQmDcMJWM8ZSg/A/tMS/4X+Y1Y/HO+EC6jMEryh2SSQiwAVSdXKx4Ult+0dAK+doo6
	9DBXgiH8TdUq0V9+FmD4zQXmtTRHMgF+oIJka3eH5EHzeH3SZ72nxOgVOVjwqcfC/iSvBtagcdU
	xyE+dxUI5hz61+3RaTrOPkpGDyCQEJ7w
X-Received: by 2002:a05:6820:178f:b0:6f8:a519:d930 with SMTP id 006d021491bc7-71c6238713emr3693568eaf.34.1797165935167;
        Sun, 13 Dec 2026 04:45:35 -0800 (PST)
Received: from [127.0.0.1] ([40.124.79.129])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff50423ce4sm2634811fac.0.2026.12.13.04.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:33 -0800 (PST)
Message-Id: <db6d886820a26fb817624773e92f5ee25adb5664.1797165922.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
From: "WENJIEQIU via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 13 Dec 2026 12:45:22 +0000
Subject: [PATCH 3/3] tree-walk: backport large tree-entry path length fixes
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
Cc: Jeq <wenjieq2013@gmail.com>,
    WENJIEQIU <wenjieq2013@gmail.com>

From: WENJIEQIU <wenjieq2013@gmail.com>

Keep tree-entry and base path lengths as size_t throughout tree
walking, diff and grep. Parse fsck.maxTreeEntryLen as size_t so
fsck and the index traversal use the full decoded length.

This is a temporary backport for the XFile branch while its master
base still fails the long-path tests t1600.13 through t1600.15.
Combine the three changes from Alessio Attilio's git/git PR #2514
without changing their code. Omit this backport when the base
includes the upstream fix.

Upstream: https://github.com/git/git/pull/2514
Original commits:
  2b8420a9b0ae2a69c7211f34adc73508402a999e
  7e8240ba4a0149b570533854e685ab96b80adacf
  163aca9f0c914b9539bd43f2fef298744a4a82d9

Co-authored-by: Alessio Attilio <attilio.alessio@protonmail.com>
Signed-off-by: WENJIEQIU <wenjieq2013@gmail.com>
---
 Documentation/gitdatamodel.adoc |  7 +++++-
 builtin/grep.c                  | 18 +++++++-------
 fsck.c                          |  4 ++--
 tree-diff.c                     |  4 ++--
 tree-walk.c                     | 42 ++++++++++++++++++---------------
 tree-walk.h                     |  4 ++--
 tree.c                          |  2 +-
 7 files changed, 45 insertions(+), 36 deletions(-)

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
index 22f0a1b0d0..765438f444 100644
--- a/builtin/grep.c
+++ b/builtin/grep.c
@@ -326,7 +326,7 @@ static int grep_cmd_config(const char *var, const char *value,
 }
 
 static void grep_source_name(struct grep_opt *opt, const char *filename,
-			     int tree_name_len, struct strbuf *out)
+			     size_t tree_name_len, struct strbuf *out)
 {
 	strbuf_reset(out);
 
@@ -358,7 +358,7 @@ static void grep_source_name(struct grep_opt *opt, const char *filename,
 }
 
 static int grep_oid(struct grep_opt *opt, const struct object_id *oid,
-		     const char *filename, int tree_name_len,
+		     const char *filename, size_t tree_name_len,
 		     const char *path)
 {
 	struct strbuf pathbuf = STRBUF_INIT;
@@ -439,7 +439,7 @@ static void run_pager(struct grep_opt *opt, const char *prefix)
 static int grep_cache(struct grep_opt *opt,
 		      const struct pathspec *pathspec, int cached);
 static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
-		     struct tree_desc *tree, struct strbuf *base, int tn_len,
+		     struct tree_desc *tree, struct strbuf *base, size_t tn_len,
 		     int check_attr);
 
 static int grep_submodule(struct grep_opt *opt,
@@ -611,14 +611,14 @@ static int grep_cache(struct grep_opt *opt,
 }
 
 static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
-		     struct tree_desc *tree, struct strbuf *base, int tn_len,
+		     struct tree_desc *tree, struct strbuf *base, size_t tn_len,
 		     int check_attr)
 {
 	struct repository *repo = opt->repo;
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
@@ -684,11 +684,11 @@ static void collect_blob_oids_for_tree(struct repository *repo,
 				       const struct pathspec *pathspec,
 				       struct tree_desc *tree,
 				       struct strbuf *base,
-				       int tn_len,
+				       size_t tn_len,
 				       struct oidset *blob_oids)
 {
 	struct name_entry entry;
-	int old_baselen = base->len;
+	size_t old_baselen = base->len;
 	struct strbuf name = STRBUF_INIT;
 	enum interesting match = entry_not_interesting;
 
@@ -751,7 +751,7 @@ static void collect_blob_oids_for_treeish(struct grep_opt *opt,
 	void *data;
 	size_t size;
 	struct strbuf base = STRBUF_INIT;
-	int len;
+	size_t len;
 
 	data = odb_read_object_peeled(opt->repo->objects, tree_ish_oid,
 				      OBJ_TREE, &size, NULL);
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
index 2f5c956d02..2ffd1d1275 100644
--- a/tree-diff.c
+++ b/tree-diff.c
@@ -208,8 +208,8 @@ static void emit_path(struct combine_diff_path ***tail,
 	unsigned short mode;
 	const char *path;
 	const struct object_id *oid;
-	int pathlen;
-	int old_baselen = base->len;
+	size_t pathlen;
+	size_t old_baselen = base->len;
 	int i, isdir, recurse = 0, emitthis = 1;
 
 	/* at least something has to be valid */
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
