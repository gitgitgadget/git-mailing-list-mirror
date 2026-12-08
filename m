Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750094;
	b=G1PHrnx/2DqW8Ap9mBxirzkjYQBbOQZ3Ky9BWG/N+80d/mygElkelD49WWJSH8nhZ9yN
	 abzKBPdZFh/sxfEGTip5PUOcPhF47rTbuGIyyBPYOXpjnNmKQ0MPxvnYvsjnCqp4lxjLX
	 cSCUTzktkdZ4Rp+Pbiphf0JSaP2q1+waOM+f90YV2lcDD1EJph88qGgwogzaotK4iEKJw
	 agI81Dt5UtgMpLI+/UVAROT4dFpaYo90fI9Zs9ospID6KXlk/OZOLlUkTrzy8Pqp0m5nA
	 pS4ElwN5wZQVqYnqT3D6YjqibZH55W6Tdkzd9TYfjETDKF1p1P/HnokhT+HtTujuyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=RFgWzgi/IjGzcH6cgMLEy5/36ZBHX49/I5zBKKDKOo0=;
	b=oYibH/6sir7Tkcig2vQXmkXqlA9ST8LnjNTlyFKrZTouRm8OjHXHmKW0BiJM+2H202DM
	 EW9niTkzDUCZkemoSxnSXtDpim8ntdzzc097EdxE8L8QTjdRDuSBnz+Pf5sQQyG9RDVnM
	 7PZNeoTOsWeclwRdzSQMsUaCEEifeFTg5kfm78TItQ+JoVzoRtuHlIqbGWslc7acDE3fm
	 oCFOzH9YjFuvWM+hIBj/qLWTnYGn5qj+2Pcba/CvzLe1lK9fgRl8wJc++oY0smyZKMl51
	 OQa5s2rF+GxvTdyM/JOihrULD632o4GWR0EOUZ2qOq1jBnPaOA+zkHqG+9AfaaCh1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHEg2zAr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7D8606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 17:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHEg2zAr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so5360869eec.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 09:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750093; x=1797354893; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RFgWzgi/IjGzcH6cgMLEy5/36ZBHX49/I5zBKKDKOo0=;
        b=JHEg2zAr1stnYJbnnHLhc8nEOhGTapeOW6b6aMWwh5MXF1OAPzdYHbYUrOUPKtwx9H
         kJttM9hBknCVPX4UDBlfvAcaVGFystrlHZl8eWL1gGxBCS8bqk9Ppbjzf/Lsg2MfvnWQ
         WBL2E2WGLd+9Ddnbna7/9ust1bDNpTJUgLZoJp39QJVLgG7bE6MO3tdrtzb6BMJjfDGe
         8apyddEjrw6JZH5zhP8mi1uWnfqdwnG/L/Ie/CdqIkx4hb0o92fvCHzHSWr1BMwXKWkM
         1wOMcKVwobtQKleuqJkOfBq40B/cVvDSol10xJ5UuSrcEipZUXDliSFzNRzkmS2W5q+B
         Xvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750093; x=1797354893;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFgWzgi/IjGzcH6cgMLEy5/36ZBHX49/I5zBKKDKOo0=;
        b=hnpIdgtSugzEuKxqfgM2OLnnWo9ZryzapXgRl05JFPmW85CbaS/ywzSDVzbKpRGPfr
         a+EOOWV246OxSyYMF/hHF8kpWxc4rq+I7o8B8ZzvU9CsR7yiEJ4wyPHvLkljRVK/Fv0z
         DfHfzMOXvuAOK/5M/xR2hu/BRmCJsEwRxE6ko843oBPLicMbjHM26DKbDOg/NVtC6L7G
         UqQQbN5gTtYVi8ArBNsJqB5wt9uQKR3Sk6nlcSfuFe53sgmr3/tKzkkmlenMASDvQyD2
         XXUW3Jb6XaN9AF1ihkKU4NyB0H/hJdQSZP0wqEpJ7q1U42A9KwUtzZVz+HlI4csr133C
         HAWQ==
X-Gm-Message-State: AB4q+uHgFCMHjSlsi0TeB2byYmhAdTxHDbHPLo3zqpSTKrb4wuXssnrI
	YMk5I9jQqeXZQP4dezJ1bweVHrp8Hl0BemDxRFSptFQOm8Jcm2/4I3MgFt6UoQ==
X-Gm-Gg: AZFdTZdiI4JFGZ+AHFv6h8C6OAx9v3/DkvNv/FkqcVlIiuxYbtIfuN/z+RKTLsv8V2u
	LdrXF+BfIc+RUtx+yeYsv3Zn7DEv/BjRgEUgkzTdrG6O2E1xLf6A9pYY52xuEpc4vh8VB1pxez1
	+rcwJqnLkaY/UOGktacKNq4jExWl+EYL8bKb1Yih7nfkIqQ2Cxi7A+5N5pgMihM8Jqs1lJVa02o
	4/byuJ3YtwgtRGBcv1pOAK0Q/y8EFK3WvW6vxemz/MBtTwnXZEtsBE7xkC9jYF8FM7BXjBUGV6+
	cQk9JqjgdZpDkQ7lgbtCdUpWFc9WdsQkzowhBdOzSeNm4BJGtz6fHJbQI1SlIUXHIyy1UsykSO/
	kLD+5fI92aHEl7UojooUVRk93GItqhYY7qc6mEvQYXk0UBITPuxzIeeQDkn3r3UeUC2XB6vr0uB
	Ud5HenLkXFGW9EgpFtXWcqpMF9gLqUtZE5M7b+UOzhWW5BdF8IgTzwd8ffPnh9swg9RwxrL8+qA
	WkirHdARyg645VugvoN5r5pSRw6qI1UGwlqC5+5FY5dY4+bSd2f/VjekwHwMvGMjYjmPu38UHwl
	n6dOA9pcSUHqf9cU02ndfBuoW5f1v+Qw+g==
X-Received: by 2002:a05:7300:f80a:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389bc5926e4mr110440eec.38.1796750092802;
        Tue, 08 Dec 2026 09:14:52 -0800 (PST)
Received: from [127.0.0.1] ([52.161.180.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm10909632eec.10.2026.12.08.09.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:14:52 -0800 (PST)
Message-Id: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 17:14:49 +0000
Subject: [PATCH v3 0/2] tree-walk: preserve large entry path lengths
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
    Alessio Attilio <attilio.alessio@protonmail.com>

Tree entry path lengths are decoded into narrower integer types before the
tree buffer has finished parsing them. Keep the decoded length as size_t so
oversized paths are not truncated before tree walkers can reject them.

Changes since v1:

 * Explain that 53d5cfc3b8 (tree-walk: use size_t for the size of tree
   buffers, 2026-10-30) stopped truncating the tree size, exposing the
   wrapped path length and causing t1600.13-15 to fail with --long.
 * Parse the fsck.largePathname limit as size_t with git_parse_size_t().
 * Preserve the entry length as size_t in builtin/grep.c.
 * Document that names longer than 4096 bytes are not portable.

Alessio Attilio (2):
  tree-walk: preserve large entry path lengths
  tree-diff: keep saved base length as size_t in emit_path()

 Documentation/gitdatamodel.adoc |  7 +++++-
 builtin/grep.c                  |  6 ++---
 fsck.c                          |  4 ++--
 tree-diff.c                     |  4 ++--
 tree-walk.c                     | 42 ++++++++++++++++++---------------
 tree-walk.h                     |  4 ++--
 tree.c                          |  2 +-
 7 files changed, 39 insertions(+), 30 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2514%2Faattilio%2Ftopic%2Ftree-walk-pathlen-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2514/aattilio/topic/tree-walk-pathlen-v3
Pull-Request: https://github.com/git/git/pull/2514

Range-diff vs v2:

 1:  f59137c9c8 ! 1:  30dd22bf09 tree-walk: preserve large entry path lengths
     @@ Commit message
          tree-walk: preserve large entry path lengths
      
          Tree entry path lengths were stored in unsigned int and int even
     -    though tree buffers are sized with size_t. This truncated paths larger
     -    than those types can represent.
     +    though tree buffers are sized with size_t.  The path bytes themselves
     +    were not truncated, but the decoded length wrapped (to -2 in the
     +    t1600 test).
      
          This became visible after 53d5cfc3b8 (tree-walk: use size_t for the
          size of tree buffers, 2026-10-30) stopped truncating the tree size:
          walkers could reach the full entry, but its path length had already
     -    wrapped. In particular, index path length checks then saw the wrong
     -    length, causing t1600 tests 13-15 to fail with --long.
     +    wrapped.  In t1600, update_tree_entry() then used the wrapped length
     +    to find the next entry, ended up in the middle of the name, and died
     +    with "malformed mode in tree entry"; traverse_trees() reached
     +    create_ce_entry() first, where traverse_path_len() sign-extends the
     +    wrapped length and dies in st_add() with a size_t overflow.
      
     -    Keep the decoded length as size_t throughout tree-walk, including its
     -    callers, so the walkers can correctly handle or reject large paths.
     -    Document that names longer than 4096 bytes are not portable, while
     -    leaving rejection of such trees to the configurable fsck check.
     +    Keep the decoded length as size_t throughout tree-walk and widen the
     +    remaining int variables that hold entry path lengths or base path
     +    lengths (in find_tree_entry(), do_match() and match_entry(), in
     +    traverse_trees() and its helpers, in read_tree_at(), emit_path() and
     +    grep_tree()), so walkers handle or reject large paths cleanly instead
     +    of reading out of bounds or matching on wrapped lengths.
     +
     +    Turn max_tree_entry_len into a size_t parsed with git_parse_size_t()
     +    so the fsck largePathname comparison works across the full range and
     +    rejects negative values.  Document in gitdatamodel(7) that the tree
     +    format imposes no fixed filename length limit, that the fsck
     +    largePathname check defaults to 4096 bytes, and that OS limits can be
     +    lower, leaving rejection of such trees to the configurable fsck
     +    check.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
     @@ Documentation/gitdatamodel.adoc: tree::
           It lists, for each item in the tree:
       +
      -1. The *filename*, for example `hello.py`
     -+1. The *filename*, for example `hello.py`. Names longer than 4096 bytes
     -+   are not portable across all systems.
     ++1. The *filename*, for example `hello.py`. The tree format itself imposes
     ++   no fixed limit on the filename length, but such names are not portable
     ++   across all systems: the `largePathname` check of linkgit:git-fsck[1]
     ++   warns about names longer than 4096 bytes by default, and operating
     ++   systems impose lower limits (POSIX `NAME_MAX` is 255 bytes on Linux,
     ++   and Windows limits full paths to 260 characters by default).
       2. The *file type*, which must be one of these five types:
         - *regular file*
         - *executable file*
      
       ## builtin/grep.c ##
     +@@ builtin/grep.c: static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
     + 	int hit = 0;
     + 	enum interesting match = entry_not_interesting;
     + 	struct name_entry entry;
     +-	int old_baselen = base->len;
     ++	size_t old_baselen = base->len;
     + 	struct strbuf name = STRBUF_INIT;
     + 	int name_base_len = 0;
     + 	if (repo->submodule_prefix) {
      @@ builtin/grep.c: static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
       	}
       
     @@ builtin/grep.c: static int grep_tree(struct grep_opt *opt, const struct pathspec
       
       		if (match != all_entries_interesting) {
       			strbuf_addstr(&name, base->buf + tn_len);
     +@@ builtin/grep.c: static void collect_blob_oids_for_tree(struct repository *repo,
     + 				       struct oidset *blob_oids)
     + {
     + 	struct name_entry entry;
     +-	int old_baselen = base->len;
     ++	size_t old_baselen = base->len;
     + 	struct strbuf name = STRBUF_INIT;
     + 	enum interesting match = entry_not_interesting;
     + 
      
       ## fsck.c ##
      @@
     @@ fsck.c: void fsck_set_msg_type(struct fsck_options *options,
       		}
       	}
      
     + ## tree-diff.c ##
     +@@ tree-diff.c: static void emit_path(struct combine_diff_path ***tail,
     + 	unsigned short mode;
     + 	const char *path;
     + 	const struct object_id *oid;
     +-	int pathlen;
     ++	size_t pathlen;
     + 	int old_baselen = base->len;
     + 	int i, isdir, recurse = 0, emitthis = 1;
     + 
     +
       ## tree-walk.c ##
      @@
       static int decode_tree_entry(struct tree_desc *desc, const char *buf, size_t size, struct strbuf *err)
     @@ tree-walk.c
       	uint16_t mode;
       	const unsigned hashsz = desc->algo->rawsz;
       
     +@@ tree-walk.c: struct tree_desc_x {
     + 	struct tree_desc_skip *skip;
     + };
     + 
     +-static int check_entry_match(const char *a, int a_len, const char *b, int b_len)
     ++static int check_entry_match(const char *a, size_t a_len, const char *b, size_t b_len)
     + {
     + 	/*
     + 	 * The caller wants to pick *a* from a tree or nothing.
     +@@ tree-walk.c: static int check_entry_match(const char *a, int a_len, const char *b, int b_len)
     + static void extended_entry_extract(struct tree_desc_x *t,
     + 				   struct name_entry *a,
     + 				   const char *first,
     +-				   int first_len)
     ++				   size_t first_len)
     + {
     + 	const char *path;
     +-	int len;
     ++	size_t len;
     + 	struct tree_desc probe;
     + 	struct tree_desc_skip *skip;
     + 
     +@@ tree-walk.c: int traverse_trees(struct index_state *istate,
     + 		int trees_used;
     + 		unsigned long mask, dirmask;
     + 		const char *first = NULL;
     +-		int first_len = 0;
     ++		size_t first_len = 0;
     + 		struct name_entry *e = NULL;
     +-		int len;
     ++		size_t len;
     + 
     + 		for (i = 0; i < n; i++) {
     + 			e = entry + i;
     +@@ tree-walk.c: static int find_tree_entry(struct repository *r, struct tree_desc *t,
     + 			   const char *name, struct object_id *result,
     + 			   unsigned short *mode)
     + {
     +-	int namelen = strlen(name);
     ++	size_t namelen = strlen(name);
     + 	while (t->size) {
     + 		const char *entry;
     + 		struct object_id oid;
     +-		int entrylen, cmp;
     ++		size_t entrylen;
     ++		int cmp;
     + 
     + 		oidcpy(&oid, tree_entry_extract(t, &entry, mode));
     + 		entrylen = tree_entry_len(&t->entry);
     +@@ tree-walk.c: done:
     + }
     + 
     + static int match_entry(const struct pathspec_item *item,
     +-		       const struct name_entry *entry, int pathlen,
     +-		       const char *match, int matchlen,
     ++		       const struct name_entry *entry, size_t pathlen,
     ++		       const char *match, size_t matchlen,
     + 		       enum interesting *never_interesting)
     + {
     + 	int m = -1; /* signals that we haven't called strncmp() */
     +@@ tree-walk.c: static int match_entry(const struct pathspec_item *item,
     + 
     + /* :(icase)-aware string compare */
     + static int basecmp(const struct pathspec_item *item,
     +-		   const char *base, const char *match, int len)
     ++		   const char *base, const char *match, size_t len)
     + {
     + 	if (item->magic & PATHSPEC_ICASE) {
     +-		int ret, n = len > item->prefix ? item->prefix : len;
     ++		int ret;
     ++		size_t prefix = item->prefix;
     ++		size_t n = len > prefix ? prefix : len;
     + 		ret = strncmp(base, match, n);
     + 		if (ret)
     + 			return ret;
     +@@ tree-walk.c: static int basecmp(const struct pathspec_item *item,
     + 
     + static int match_dir_prefix(const struct pathspec_item *item,
     + 			    const char *base,
     +-			    const char *match, int matchlen)
     ++			    const char *match, size_t matchlen)
     + {
     + 	if (basecmp(item, base, match, matchlen))
     + 		return 0;
     +@@ tree-walk.c: static int match_dir_prefix(const struct pathspec_item *item,
     +  * non-zero if base is matched.
     +  */
     + static int match_wildcard_base(const struct pathspec_item *item,
     +-			       const char *base, int baselen,
     +-			       int *matched)
     ++			       const char *base, size_t baselen,
     ++			       size_t *matched)
     + {
     + 	const char *match = item->match;
     + 	/* the wildcard part is not considered in this function */
     +-	int matchlen = item->nowildcard_len;
     ++	size_t matchlen = item->nowildcard_len;
     + 
     + 	if (baselen) {
     +-		int dirlen;
     ++		size_t dirlen;
     + 		/*
     + 		 * Return early if base is longer than the
     + 		 * non-wildcard part but it does not match.
     +@@ tree-walk.c: static enum interesting do_match(struct index_state *istate,
     + 				 int exclude)
     + {
     + 	int i;
     +-	int pathlen, baselen = base->len;
     ++	size_t pathlen;
     ++	size_t baselen = base->len;
     + 	enum interesting never_interesting = ps->has_wildcard ?
     + 		entry_not_interesting : all_entries_not_interesting;
     + 
     +@@ tree-walk.c: static enum interesting do_match(struct index_state *istate,
     + 		const struct pathspec_item *item = ps->items+i;
     + 		const char *match = item->match;
     + 		const char *base_str = base->buf;
     +-		int matchlen = item->len, matched = 0;
     ++		size_t matchlen = item->len, matched = 0;
     + 
     + 		if ((!exclude &&   item->magic & PATHSPEC_EXCLUDE) ||
     + 		    ( exclude && !(item->magic & PATHSPEC_EXCLUDE)))
      
       ## tree-walk.h ##
      @@ tree-walk.h: struct repository;
     @@ tree-walk.h: static inline const struct object_id *tree_entry_extract(struct tre
       {
       	return ne->pathlen;
       }
     +
     + ## tree.c ##
     +@@ tree.c: int read_tree_at(struct repository *r,
     + 	struct tree_desc desc;
     + 	struct name_entry entry;
     + 	struct object_id oid;
     +-	int len, oldlen = base->len;
     ++	size_t len, oldlen = base->len;
     + 	enum interesting retval = entry_not_interesting;
     + 
     + 	if (depth > r->settings.max_allowed_tree_depth)
 -:  ---------- > 2:  7de5c116c8 tree-diff: keep saved base length as size_t in emit_path()

-- 
gitgitgadget
