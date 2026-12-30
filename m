Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629559;
	b=mW/nBBKGIZw6q6HSjpAKYl+MC3A9FZmk51IAWFzrWVXF63N8+q60kJQg0WWldYl7cmcn
	 mUecILgRViLgp8Zpm2Qt0E2MjMT16xzBOC/k6Bw9ebaTWT39NcWdHqnu7VLya6UEsid70
	 PpQb2IsFoYex1jnHGZUXe/ttCu5AWm/36pWoy1LW5asKWew5DAjUGDuGf1sapl7kCG+JR
	 LI0zPzwaTkUudlY14dtKo93nxMGSA0Iwu0SFdqlbcS/5kDTKoH5CnP62ZAOLAEn254gDt
	 DhgAVjrRXV1csqN9IeexEZZeXCr+Jg6E+u68d84eFfzi5QI/IBK6Mwr/QYS9rfvccYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=XDRM9G8OgM79qcoEdSW14npp5/ST1tZDkFOflz/KbFM=;
	b=RFFGZbVrE11G9qywXKiiu5SUcAVUt1tAyqRtpDon2c+x+VJ/9e7kxD+Tvo3AqTv+mQzo
	 IhcV67FJ+CdO1xWd8CnVbDSzPNz7YB/GBJqSPWGrwxwkOjAih3MnMseTWXFSGqJ+YEaOC
	 Wcla5OqVqja9YcsiHH9rPhpRg9ydhs31BfkOM4LcrILv3vi71Osxhf+zjXT8qoGvui8wA
	 W2rLYsYmt8z31WMohsmIL9Wf2RCRM1MtiU4dSmzOfxANUBk93Y8u4vN/YrEJVUze8Wmdv
	 jWOuCl4lPl303lcWodFpUsttkhtZxeXNmPsQVg8BC4F+NOiSDQwEUEJ0R2fViFuBwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSTUzCpx;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72838606A688
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72838606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSTUzCpx
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7470ce351so66187375ad.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 03:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629558; x=1799234358; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XDRM9G8OgM79qcoEdSW14npp5/ST1tZDkFOflz/KbFM=;
        b=kSTUzCpxEKMRG8i7T6pDB22bKRpJ/8X5YizQWYZ6q1Cs3CPY5a5ZX/B9dLIP8kSoba
         4MydmmjYPLReO8rBvvYv3hrLJA9T4s21a/2E42yrGziEMoNuAttbCPGw5k0Pd3nVq8XS
         yDw3AwTCpnnQJiPB6R4pD4+kZiGsE//Rma2UpaRc7XLKrlELslb3k/GFtsyyn13JHKeB
         4d+FgWHHQKA3EvasMAH1af3C72Aua1HkSi5TiMfL+fhLih8RTYNcmYxHgRo4KQjFEmwy
         leDeSdftpJh3EisvBSVj36tN4KhgvLM+kDDEnxito/3ZY47NQNPmfnsLKYK2WVF7Twoc
         yZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629558; x=1799234358;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XDRM9G8OgM79qcoEdSW14npp5/ST1tZDkFOflz/KbFM=;
        b=SzZFoBcM1jpHaLkFdiQArCTbevVxPXA8aGb4vF1uijn1JZCLeddkOVfI0q0GhRZt0w
         5GkmKHOcczUTVB36pDrHgLNgH24BcWNExPJ9WOiHCqqq/AiVx589lWam4qohvHVwVxJ7
         o2vr8Uu5vtwBj8Y8/F7lyXUs1NWquyV4Iz5MGrJSUJCLmuVBPon0pGZJq6HHFKDDQ6EP
         M3ZskkVbmKn4HkIbLe34GJDb0JySkNYfwaarpkPB6WuXG0uSYvXvpbUTH9wPIXrHchi2
         3f8J/SzhjUJ4etrznSJUr9/LwzcBdJ3KHOloAVEuZyz4rBELfmV6fggW26B148EWynf4
         WB/Q==
X-Gm-Message-State: AB4q+uHiA7Q9C3Se5CSxLFiUAJRhKApqbNCXGIL9OvvN8rJzx23JlBIj
	LWayf0TyPNpgcibHHDqDYxDfAujqzlDrFigfuCrUSB4Bk9wSSif18n5T56WYfQ==
X-Gm-Gg: AZFdTZfrvCXsL7NONJHCk7KfsmEoElQLdJsmW57VPwCksZUY6IxyFPgluB+3eOEVhkP
	l2S8l5ls7yCbplowmEjXjygmd+aunAVni6pEH0wUYGFQJIwyptRuMSsVmYeAyQHbUBjzjeDPnqG
	xeiEzQN/isRrhtIFn7DdXFlkqkdIbwTAmi5Jwa86i1249k/eEebwFKEwhtEWKe/9kUc1jE/kySH
	zkwCbgU3qb3s04QXhqUeDKqKcPDv+JFOhtIr6pJGUFTW3HdpTDhpyh1f977qjgMyADmth9mpHqW
	pFtLeSEwYGXzrAofxUJ8F2R8BtQRDo9sCTwbo17N9hH0bT87IMBBBbSDw0iC8hPt7r/33RtbLFc
	5TVSm2cfQ6+Gmj+LlJ5rUfaaNzmlZ6Rg1fk3w97VXdgcPffgXi437gjrp5q/Plv7CAUpOUZGA8h
	bV0wdlHMDBlUx+KzIPZlBvtYpgV3hTeLNyOjyi7SghLDPJK6A8rPZ86faGVmFyHKR+AYjRNoT7h
	MPUlM78OqexQ5m4uZBsMBxoICv7oRtHNYPtYDWO+kzJMenFIVZqL2X8kGNIvvoc5IxuPMJgqlV6
	VO00te2sAe+CXVKbgbxZ8SpU6MkupUZAjCT/jHZ3f0xUEbW7Y54CKg==
X-Received: by 2002:a17:903:1a4e:b0:2f5:9f8e:73a2 with SMTP id d9443c01a7336-2f7722ffbe4mr207720655ad.9.1798629557495;
        Wed, 30 Dec 2026 03:19:17 -0800 (PST)
Received: from [127.0.0.1] ([20.57.180.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm198163815ad.63.2026.12.30.03.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:19:16 -0800 (PST)
Message-Id: <0ed52f429fd1f2faeb7c2f356f002acd5fec92ce.1798629555.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 11:19:13 +0000
Subject: [PATCH 1/3] pathspec: index literal pathspecs in a flat hash table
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

Matching a path against ps->items walks every item linearly, so commands
given many literal pathspecs spend O(ps->nr) time per path.

Build a flat open-addressing hash table over unique literal keys (with a
single trailing '/' stripped) when there are at least 16 pathspecs, no
wildcards, no magic outside FROMTOP/LITERAL/GLOB, and no item ending in
'//' (which cannot be normalized by stripping one slash, e.g. with
:(top)). Entries store the hash, key length, item index, and whether the
key appeared with and/or without a trailing '/'. Duplicate keys are
chained via next[] in descending index order in O(1) per item.

Length bounds and a 64-bit length mask let do_match_pathspec_literal()
skip non-matching path lengths and directory boundaries without probing
the table. It hashes full_name once forward with inline FNV-1a and
returns directly from entry flags when seen is NULL. copy_pathspec()
duplicates the index arrays directly instead of rebuilding.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 dir.c                             | 207 ++++++++++++++++++++++++++++++
 pathspec.c                        | 152 ++++++++++++++++++++++
 pathspec.h                        |  87 +++++++++++++
 t/meson.build                     |   1 +
 t/t6138-pathspec-literal-index.sh | 140 ++++++++++++++++++++
 5 files changed, 587 insertions(+)
 create mode 100755 t/t6138-pathspec-literal-index.sh

diff --git a/dir.c b/dir.c
index d9572e4886..8d500cdcc4 100644
--- a/dir.c
+++ b/dir.c
@@ -496,6 +496,206 @@ static int match_pathspec_item(struct index_state *istate,
 	return 0;
 }
 
+static int match_literal_entry_chain(struct index_state *istate,
+				     const struct pathspec *ps,
+				     int head,
+				     const char *name, int namelen,
+				     int prefix, char *seen,
+				     unsigned flags, int retval)
+{
+	const struct pathspec_literal_index *idx = ps->literal_index;
+	int i;
+
+	for (i = head; i >= 0; i = idx->next[i]) {
+		const struct pathspec_item *item = &ps->items[i];
+		int how;
+
+		if (seen && seen[i] == MATCHED_EXACTLY)
+			continue;
+
+		how = match_pathspec_item(istate, item, prefix, name,
+					  namelen, flags);
+		if (how) {
+			if (retval < how)
+				retval = how;
+			if (seen && seen[i] < how)
+				seen[i] = how;
+			if (!seen && retval == MATCHED_EXACTLY)
+				return retval;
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
+	const struct pathspec_literal_index *idx = ps->literal_index;
+	const char *name = full_name + prefix;
+	int namelen = full_namelen - prefix;
+	int retval = 0;
+	int full_possible, check_mid_prefix, check_slash_prefix;
+	uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
+	int pos;
+
+	full_possible = full_namelen > 0 &&
+			full_name[full_namelen - 1] != '/' &&
+			pathspec_literal_len_possible((uint32_t)full_namelen,
+						      idx->min_key_len,
+						      idx->max_key_len,
+						      idx->key_len_mask);
+
+	if (!seen && idx->has_empty_no_slash && !prefix) {
+		uint32_t h;
+		const struct pathspec_literal_entry *e;
+
+		if (!full_possible)
+			return MATCHED_RECURSIVELY;
+		h = pathspec_literal_hash_finalize(
+			pathspec_hash_buf(PATHSPEC_FNV_OFFSET,
+					  full_name, full_namelen));
+		e = pathspec_literal_find(idx->exact, idx->exact_mask,
+					  ps->items, h,
+					  full_name, (uint32_t)full_namelen);
+		if (e && ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
+			  ((flags & DO_MATCH_DIRECTORY) &&
+			   (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))))
+			return MATCHED_EXACTLY;
+		return MATCHED_RECURSIVELY;
+	}
+
+	check_mid_prefix = prefix > 0 && prefix < full_namelen &&
+			   full_name[prefix - 1] != '/' &&
+			   full_name[prefix] != '/' &&
+			   pathspec_literal_len_possible((uint32_t)prefix,
+							 idx->min_key_len,
+							 idx->max_key_len,
+							 idx->key_len_mask);
+	check_slash_prefix = prefix > 0 &&
+			     full_name[prefix - 1] == '/' &&
+			     (prefix == 1 ? idx->empty_head >= 0 :
+			      pathspec_literal_len_possible((uint32_t)(prefix - 1),
+							    idx->min_key_len,
+							    idx->max_key_len,
+							    idx->key_len_mask));
+
+	if ((uint32_t)full_namelen < idx->min_key_len &&
+	    !check_slash_prefix &&
+	    !(idx->empty_head >= 0 && !prefix))
+		return 0;
+
+	/* Single forward pass computing incremental FNV-1a across boundaries. */
+	for (pos = 0; pos < full_namelen; pos++) {
+		unsigned char c = (unsigned char)full_name[pos];
+		const struct pathspec_literal_entry *e;
+
+		if (pos == prefix - 1 && check_slash_prefix) {
+			if (prefix == 1) {
+				retval = match_literal_entry_chain(
+					istate, ps, idx->empty_head,
+					name, namelen, prefix, seen,
+					flags, retval);
+			} else {
+				uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+				e = pathspec_literal_find(idx->exact,
+							  idx->exact_mask,
+							  ps->items, h,
+							  full_name,
+							  (uint32_t)(prefix - 1));
+				if (e)
+					retval = match_literal_entry_chain(
+						istate, ps, e->item_idx,
+						name, namelen, prefix, seen,
+						flags, retval);
+			}
+			if (!seen && retval == MATCHED_EXACTLY)
+				return retval;
+			if (!seen && retval == MATCHED_RECURSIVELY &&
+			    !full_possible)
+				return retval;
+		} else if (c == '/' && pos >= prefix && pos > 0 &&
+			   pathspec_literal_len_possible((uint32_t)pos,
+							 idx->min_key_len,
+							 idx->max_key_len,
+							 idx->key_len_mask)) {
+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+			e = pathspec_literal_find(idx->exact, idx->exact_mask,
+						  ps->items, h,
+						  full_name, (uint32_t)pos);
+			if (e) {
+				if (!seen) {
+					if (pos == full_namelen - 1)
+						return (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH) ?
+							MATCHED_EXACTLY :
+							MATCHED_RECURSIVELY;
+					retval = MATCHED_RECURSIVELY;
+					if (!full_possible)
+						return retval;
+				} else {
+					retval = match_literal_entry_chain(
+						istate, ps, e->item_idx,
+						name, namelen, prefix, seen,
+						flags, retval);
+				}
+			}
+		}
+
+		raw_hash = pathspec_hash_step(raw_hash, c);
+
+		if (pos == prefix - 1 && check_mid_prefix) {
+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+			e = pathspec_literal_find(idx->exact, idx->exact_mask,
+						  ps->items, h,
+						  full_name, (uint32_t)prefix);
+			if (e) {
+				if (!seen) {
+					if (e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) {
+						retval = MATCHED_RECURSIVELY;
+						if (!full_possible)
+							return retval;
+					}
+				} else {
+					retval = match_literal_entry_chain(
+						istate, ps, e->item_idx,
+						name, namelen, prefix, seen,
+						flags, retval);
+				}
+			}
+		}
+	}
+
+	if (full_possible) {
+		uint32_t h = pathspec_literal_hash_finalize(raw_hash);
+		const struct pathspec_literal_entry *e =
+			pathspec_literal_find(idx->exact, idx->exact_mask,
+					      ps->items, h,
+					      full_name, (uint32_t)full_namelen);
+		if (e) {
+			if (!seen) {
+				if ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
+				    ((flags & DO_MATCH_DIRECTORY) &&
+				     (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH)))
+					return MATCHED_EXACTLY;
+			} else {
+				retval = match_literal_entry_chain(
+					istate, ps, e->item_idx,
+					name, namelen, prefix, seen,
+					flags, retval);
+			}
+		}
+	}
+
+	if (idx->empty_head >= 0 && !prefix)
+		retval = match_literal_entry_chain(istate, ps, idx->empty_head,
+						   name, namelen, prefix,
+						   seen, flags, retval);
+
+	return retval;
+}
+
 /*
  * do_match_pathspec() is meant to ONLY be called by
  * match_pathspec_with_flags(); calling it directly risks pathspecs
@@ -544,6 +744,13 @@ static int do_match_pathspec(struct index_state *istate,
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
index 41c53ff26e..e1c2307d0a 100644
--- a/pathspec.c
+++ b/pathspec.c
@@ -592,6 +592,149 @@ static void NORETURN unsupported_magic(const char *pattern,
 	    pattern, sb.buf);
 }
 
+#define PATHSPEC_LITERAL_INDEX_MIN 16
+#define PATHSPEC_LITERAL_INDEX_MAGIC \
+	(PATHSPEC_FROMTOP | PATHSPEC_LITERAL | PATHSPEC_GLOB)
+
+static void free_literal_pathspec_index(struct pathspec *pathspec)
+{
+	if (!pathspec->literal_index)
+		return;
+	free(pathspec->literal_index->exact);
+	free(pathspec->literal_index->next);
+	FREE_AND_NULL(pathspec->literal_index);
+}
+
+static void record_len_stats(uint32_t len, uint32_t *min_len,
+			     uint32_t *max_len, uint64_t *len_mask)
+{
+	if (len < *min_len)
+		*min_len = len;
+	if (len > *max_len)
+		*max_len = len;
+	if (len < 64)
+		*len_mask |= (uint64_t)1 << len;
+}
+
+static void dup_literal_pathspec_index(struct pathspec *dst,
+				       const struct pathspec *src)
+{
+	const struct pathspec_literal_index *sidx = src->literal_index;
+	struct pathspec_literal_index *didx;
+	size_t exact_cap;
+
+	if (!sidx)
+		return;
+
+	didx = xmalloc(sizeof(*didx));
+	*didx = *sidx;
+	exact_cap = (size_t)sidx->exact_mask + 1;
+	DUP_ARRAY(didx->exact, sidx->exact, exact_cap);
+	DUP_ARRAY(didx->next, sidx->next, dst->nr);
+	dst->literal_index = didx;
+}
+
+void pathspec_build_literal_index(struct pathspec *pathspec)
+{
+	struct pathspec_literal_index *idx;
+	size_t table_size, s;
+	int i;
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
+	 * Trailing "//" (possible with :(top)) cannot be normalized by
+	 * stripping a single '/', so fall back to the linear matcher.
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
+	table_size = 32;
+	while (table_size < (size_t)pathspec->nr * 2) {
+		if (table_size > (size_t)UINT32_MAX / 2)
+			return;
+		table_size <<= 1;
+	}
+
+	idx = xcalloc(1, sizeof(*idx));
+	idx->exact_mask = (uint32_t)(table_size - 1);
+	idx->min_key_len = UINT32_MAX;
+	idx->empty_head = -1;
+	ALLOC_ARRAY(idx->exact, table_size);
+	ALLOC_ARRAY(idx->next, pathspec->nr);
+
+	for (s = 0; s < table_size; s++)
+		idx->exact[s].item_idx = -1;
+
+	/*
+	 * Insert in ascending order and prepend duplicates so duplicate key
+	 * chains and empty_head visit items in descending index order in O(1)
+	 * per item, matching do_match_pathspec()'s linear loop.
+	 */
+	for (i = 0; i < pathspec->nr; i++) {
+		const struct pathspec_item *item = &pathspec->items[i];
+		int key_len = pathspec_literal_key_len(item->match, item->len);
+		uint32_t flag = (key_len < item->len) ?
+				PATHSPEC_LITERAL_EXACT_WITH_SLASH :
+				PATHSPEC_LITERAL_EXACT_NO_SLASH;
+		uint32_t final_hash, slot;
+
+		if (!key_len) {
+			idx->next[i] = idx->empty_head;
+			idx->empty_head = i;
+			if (flag == PATHSPEC_LITERAL_EXACT_WITH_SLASH)
+				idx->has_empty_with_slash = 1;
+			else
+				idx->has_empty_no_slash = 1;
+			continue;
+		}
+
+		final_hash = pathspec_literal_hash_finalize(
+			pathspec_hash_buf(PATHSPEC_FNV_OFFSET,
+					  item->match, key_len));
+		slot = final_hash & idx->exact_mask;
+		for (;; slot = (slot + 1) & idx->exact_mask) {
+			struct pathspec_literal_entry *e = &idx->exact[slot];
+
+			if (e->item_idx < 0) {
+				e->hash = final_hash;
+				e->key_len = (uint32_t)key_len;
+				e->item_idx = i;
+				e->flags = flag;
+				idx->next[i] = -1;
+				record_len_stats((uint32_t)key_len,
+						 &idx->min_key_len,
+						 &idx->max_key_len,
+						 &idx->key_len_mask);
+				break;
+			}
+			if (e->hash == final_hash &&
+			    e->key_len == (uint32_t)key_len &&
+			    !memcmp(pathspec->items[e->item_idx].match,
+				    item->match, key_len)) {
+				idx->next[i] = e->item_idx;
+				e->item_idx = i;
+				e->flags |= flag;
+				break;
+			}
+		}
+	}
+
+	pathspec->literal_index = idx;
+}
+
 void parse_pathspec(struct pathspec *pathspec,
 		    unsigned magic_mask, unsigned flags,
 		    const char *prefix, const char **argv)
@@ -682,6 +825,8 @@ void parse_pathspec(struct pathspec *pathspec,
 			BUG("PATHSPEC_MAXDEPTH_VALID and PATHSPEC_KEEP_ORDER are incompatible");
 		QSORT(pathspec->items, pathspec->nr, pathspec_item_cmp);
 	}
+
+	pathspec_build_literal_index(pathspec);
 }
 
 void parse_pathspec_file(struct pathspec *pathspec, unsigned magic_mask,
@@ -725,6 +870,7 @@ void copy_pathspec(struct pathspec *dst, const struct pathspec *src)
 	int i, j;
 
 	*dst = *src;
+	dst->literal_index = NULL;
 	DUP_ARRAY(dst->items, src->items, dst->nr);
 
 	for (i = 0; i < dst->nr; i++) {
@@ -742,6 +888,11 @@ void copy_pathspec(struct pathspec *dst, const struct pathspec *src)
 
 		d->attr_check = attr_check_dup(s->attr_check);
 	}
+
+	if (src->literal_index)
+		dup_literal_pathspec_index(dst, src);
+	else
+		pathspec_build_literal_index(dst);
 }
 
 void clear_pathspec(struct pathspec *pathspec)
@@ -760,6 +911,7 @@ void clear_pathspec(struct pathspec *pathspec)
 			attr_check_free(pathspec->items[i].attr_check);
 	}
 
+	free_literal_pathspec_index(pathspec);
 	FREE_AND_NULL(pathspec->items);
 	pathspec->nr = 0;
 }
diff --git a/pathspec.h b/pathspec.h
index fc1b9465ad..695cad9c94 100644
--- a/pathspec.h
+++ b/pathspec.h
@@ -22,6 +22,70 @@ struct index_state;
 
 #define PATHSPEC_ONESTAR 1	/* the pathspec pattern satisfies GFNM_ONESTAR */
 
+#define PATHSPEC_LITERAL_EXACT_NO_SLASH   1u
+#define PATHSPEC_LITERAL_EXACT_WITH_SLASH 2u
+
+#define PATHSPEC_FNV_OFFSET 0x811c9dc5u
+#define PATHSPEC_FNV_PRIME  0x01000193u
+
+struct pathspec_literal_entry {
+	uint32_t hash;
+	uint32_t key_len;
+	int32_t item_idx;
+	uint32_t flags;
+};
+
+struct pathspec_literal_index {
+	uint32_t exact_mask;
+	uint32_t min_key_len;
+	uint32_t max_key_len;
+	uint64_t key_len_mask;
+	struct pathspec_literal_entry *exact;
+	int *next;
+	int32_t empty_head;
+	unsigned int has_empty_no_slash:1;
+	unsigned int has_empty_with_slash:1;
+};
+
+static inline int pathspec_literal_key_len(const char *match, int len)
+{
+	if (len > 0 && match[len - 1] == '/')
+		return len - 1;
+	return len;
+}
+
+static inline uint32_t pathspec_hash_step(uint32_t hash, unsigned char c)
+{
+	return (hash ^ c) * PATHSPEC_FNV_PRIME;
+}
+
+static inline uint32_t pathspec_hash_buf(uint32_t hash, const char *buf,
+					 size_t len)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		hash = pathspec_hash_step(hash, (unsigned char)buf[i]);
+	return hash;
+}
+
+static inline uint32_t pathspec_literal_hash_finalize(uint32_t hash)
+{
+	return hash ^ (hash >> 16);
+}
+
+static inline int pathspec_literal_len_possible(uint32_t len,
+						uint32_t min_len,
+						uint32_t max_len,
+						uint64_t len_mask)
+{
+	if (len < min_len || len > max_len)
+		return 0;
+	if (len < 64 && !((len_mask >> len) & 1))
+		return 0;
+	return 1;
+}
+
 /**
  * See glossary-content.txt for the syntax of pathspec.
  * In memory, a pathspec set is represented by "struct pathspec" and is
@@ -53,8 +117,31 @@ struct pathspec {
 		} *attr_match;
 		struct attr_check *attr_check;
 	} *items;
+	struct pathspec_literal_index *literal_index;
 };
 
+static inline const struct pathspec_literal_entry *
+pathspec_literal_find(const struct pathspec_literal_entry *table,
+		      uint32_t mask,
+		      const struct pathspec_item *items,
+		      uint32_t hash,
+		      const char *key, uint32_t key_len)
+{
+	uint32_t slot = hash & mask;
+
+	for (;; slot = (slot + 1) & mask) {
+		const struct pathspec_literal_entry *e = &table[slot];
+
+		if (e->item_idx < 0)
+			return NULL;
+		if (e->hash == hash && e->key_len == key_len &&
+		    !memcmp(items[e->item_idx].match, key, key_len))
+			return e;
+	}
+}
+
+void pathspec_build_literal_index(struct pathspec *pathspec);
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
index 0000000000..835d8c60c8
--- /dev/null
+++ b/t/t6138-pathspec-literal-index.sh
@@ -0,0 +1,140 @@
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
+test_expect_success 'rm --cached -r -n works with indexed literal pathspecs' '
+	git rm --cached -r -n -- $PAD b b/ foo/bar >actual &&
+	test_grep "rm .b/c." actual &&
+	test_grep "rm .foo/bar." actual &&
+	test_grep "rm .pad/01." actual
+'
+
+test_done
-- 
gitgitgadget

