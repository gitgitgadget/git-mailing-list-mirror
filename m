Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654799;
	b=bTmkV8xughyeXB29ruxQbAAH2e+TAphrpfkQDP9u2WN48S8rJg2mmlqLV1/9tLP4HiZY
	 d9rCtR+LbNUy4EJbsKD4ktDtrbNN4a0KlWm6kOZUIRX361vYOSUyb9GOlDPTX2fIqCfl4
	 5a8Tqpw/p0Xmi//VDyVE6nGuod+DYnhokfmW4chs5Vq4iMUeyE6ubajXLYSuc+UUQqcDj
	 nQ18Ek1cwzcqQDT6/tRY4aWr8rfQbvhYlifZ5hz91k3qvsRKezC7tVPqwXiD8UbMvpB68
	 SjkUejeS0HXSTwahP9C82YYN7412miwRyoXUM0SvPMVHSC1fxeHODQsNJOybII/qIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PrFI25RtvRUXvE233dVf0CE/wRbgAxph6k1FH8xt+ys=;
	b=U+a0WpRWIY3flq9wD+nWs3gjE/3OrMTOqOwCY8KWXfz8suR7ruU/9zza4I8KrAg8TG+n
	 MxewNiOcGQnLG636MI5wOQW5dDesSfohPF+o5u9KSVtkrkD6Y/hPaD6RtUv4V5KWs7cRu
	 9tGs75qzTEOWEwz6/hLUGr/S0av4BZmdbGvHZuEGgFSEogcRxco9WmFvHQ0vJOnxfgIwG
	 J6rmaJCLWYNXfvEcm8jgm69rf4EPL4sURB+xLgTFFthAHg2l7roex7AWi9Q4RJ4dhFqZi
	 aHWbaNqY2eOixagX9h0u7sqqNrBi9JtybPkGgn8dBSdJaMSfofc/uxxFlxscpU8T6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wa2GDLEJ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217E2606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 18:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wa2GDLEJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so3023909a91.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 10:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654797; x=1799259597; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PrFI25RtvRUXvE233dVf0CE/wRbgAxph6k1FH8xt+ys=;
        b=wa2GDLEJzgRgqd7xIKs0EXViAwbupKxOhqHXFIbd55y+ffUoUDr5t6ArYvFOdDQo+w
         B9L45JvBuT0XIQRpCKeHUEGaDBTIsfFOa48aJQRYISEtUcYMrXxsscACZ8MSbQBechdj
         cZ/4hd9/T4I15C2ttWH8kXPGLRFWy81G7ZtOVreYylyp9zOwtfFvBPplLxamSc+Hg3gj
         d1wjZaHUuqMRLGa5XVql4eT1dmp9Nkk1UD+tVAMXIMrwVHFFs2JRaKRvZ+TE2naVPTyo
         BtbShtFUdmpOVUDjSxv4TzoBUbN5JrttCxWwltfQjz2OeXkuoaBW/xrtIbbEdybVv4Mx
         KPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654797; x=1799259597;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrFI25RtvRUXvE233dVf0CE/wRbgAxph6k1FH8xt+ys=;
        b=OXqa9jGTWT67m+eGmX4FYRoZglYRb6fYXmGmqmAvN25f52L/XDRVUO76zJ2TPgwvyA
         8njEXBCb3NBZD51DaAxhOduc/mohPK8wmJhbKaFJGFADTc0mB6PEYURA/OMTqYAkFgEf
         8CeA3kRjrb2PU1LS0UCuoAoq7GYifH7dJkBayk++yVD3S763hnLex2ZdzVUT6WDDIMrE
         pkgTLLgCxkn1xAX6V+3E35doz/47sdcVzh7H1uH4rNwmIXSaZYr8a2JP84iz3euxHPWi
         pxdLM/kQDJrpUepu601c751ySVjD2JU/ZevM3P3rCByVAzYv7NNlAXAWGsNsJl97tRUW
         6kag==
X-Gm-Message-State: AB4q+uEcNbaCRcCdhWKLB/RLThon6JPzwGBo7Y+ly77hwhb9PiEyjX6n
	A1Zbv/2P+IKlmmrnD4cFXBbaZEa5vbAyMe8qpuuvF3dte0ZCfljYaUpur00H2g==
X-Gm-Gg: AZFdTZc2RruFmong4I4s68g9NIs+WKMutXJZnPJDEiIBcooi+EenimjaC/MkS5gqJuT
	qHKDPD1WuK9LbIPFCIusqAEXVYTUsiqnFdWI+i41eku2u7aU8Wg4IhGmObIHEL2alB1bYp6NGbw
	naEmLEIq+q4F3sy0bRADnLfRYLDmodtSvCorqY5TI4Qi7mxikHnRzaL8V5zB6KJ6Hbx6NBzcKKo
	2mMem55C6k3TQR6+Zwb6qhq73T7BohP2bOIfSeLAA3IuvR7CSiErj1XkhaCPExk8uu2WICXP3v+
	/CUHYjvsYk5HoQ7i1GecfyAV0qwmJVgEmo8LQlJeHUOPN7Wdm6WEDzHorE3lfFm3NYdlG1+M8CL
	JXZDBCMfi7NbI82QkdTTJA3UlBlDPnePCE2x0Gid1LxmqtI0toBuyX/NV0NggWKsPime7nHGTLs
	xc4qXg1EClJr6T+cJW1pNBMF62YuP1gQMtW3BclsBOCrfvAspo2B/LlqSsycfAhW6u5jpqeyZmT
	A1dq8m4n5BK/p14JSEmBRE0vZiH/j5lbPPCxMSLw0Q64CVBBneJrShnzYYvEoGQ5/9oaA/8OjzP
	NKAVFMf3YwOyZ4I2vU5/jyvDGZmnP5ErH2OOnHEcfKcAl/SrH6Iifg==
X-Received: by 2002:a17:90b:3c83:b0:3b1:8300:f48e with SMTP id 98e67ed59e1d1-3bbbb8dbd86mr21163378a91.49.1798654796809;
        Wed, 30 Dec 2026 10:19:56 -0800 (PST)
Received: from [127.0.0.1] ([20.120.164.96])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm24914246b3a.6.2026.12.30.10.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:19:56 -0800 (PST)
Message-Id: <pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 18:19:51 +0000
Subject: [PATCH v2 0/4] pathspec: index literal pathspecs for dir, tree-walk, ls-tree, and ls-files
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
Cc: Silvio Ney <sneycampos@gmail.com>

When given many literal pathspecs, matching paths against ps->items scales
linearly with ps->nr in dir.c (do_match_pathspec() / ce_path_match()),
tree-walk.c (tree_entry_interesting()), and ls-tree's show_recursive().

This affects not only ls-files/ls-tree/diff-tree/log, but also commands
invoked with --pathspec-from-file or --literal-pathspecs such as add, diff,
status, restore, reset, rm, and stash. Real-world callers that pass hundreds
to thousands of literal paths at once include IDE Git integrations (e.g. VS
Code's git extension chunking up to 30KB of paths per --literal-pathspecs
call, and its agent host staging changed paths via GIT_LITERAL_PATHSPECS=1
git add -A --pathspec-from-file=...) and staging/linting tools (e.g.
lint-staged piping modified files to git add --pathspec-from-file=- and git
diff --).

This series indexes literal pathspecs (>= 16 items, no wildcards, magic
within FROMTOP/LITERAL/GLOB, no trailing "//" which init_pathspec_item()
leaves unnormalized under :(top) and :(prefix:N)) using Git's existing
hashmap, memhash, and mem_pool infrastructure, and wires dir.c, tree-walk.c,
ls-tree, and ls-files -m/-d to reuse it.

Benchmarks on torvalds/linux (98,464 tracked files; median of 3 runs, macOS
arm64, NO_RUST=1), plus a 10k-file depth-8 / 200-commit repo for the last
two rows:


Workload Wall (ms) CPU user+sys (ms)
====================================

VS Code add (500 files) 500 -> 320 690 -> 330 (-52%) VS Code add (2k files)
1410 -> 600 2150 -> 600 (-72%) VS Code stage+unstage (2k) 1930 -> 610 3420
-> 680 (-80%) lint-staged diff+add (2k) 2190 -> 800 3640 -> 820 (-77%)
status --porcelain (2k) 1250 -> 60 2000 -> 70 (-96%) ls-tree -r (2k files)
330 -> 10 330 -> <10 (-97%) log (200c, 10k deep files) 138 -> 16 -- ls-tree
(10k deep files) 237 -> 16 --

CPU time drops even more than wall time because preload_index() runs
ce_path_match() across parallel threads; removing the O(cache_nr * ps->nr)
scan cuts multi-core CPU usage by 52-96% (relevant on shared CI runners and
background IDE refreshes) while adding 0.4-7.1 MiB peak RSS on a 41-64 MiB
process.

Legend (linux.git paths evenly sampled across the tree, with 500 files
modified in the working tree):

 * VS Code add: GIT_LITERAL_PATHSPECS=1 git add -A --pathspec-from-file=...
   --pathspec-file-nul into a temp index.
 * VS Code stage+unstage: git --literal-pathspecs add -A + restore --staged,
   chunked at 30KB per invocation (matching VS Code's git.ts).
 * lint-staged diff+add: git diff --output=... -- <files> followed by git
   add --pathspec-from-file=- --pathspec-file-nul.
 * status --porcelain: git --literal-pathspecs status --porcelain -uno.

Verified with DEVELOPER=1, NO_PTHREADS=1, SANITIZE=address,undefined,
t/unit-tests (hashmap), t6138-pathspec-literal-index.sh (15 tests), and
t3004, t3100, t3101, t3103, t3600, t3700, t3903, t4010, t6130-t6137, t7508,
t7810.

Changes since v1:

 * Replaced the custom open-addressing table, inline FNV-1a hasher, 64-bit
   length bitmasks, and manual mutex/atomics with Git's existing hashmap,
   memhash_cont(), and mem_pool (~43% less non-test code).
 * Built the ancestor map eagerly during pathspec_build_literal_index() so
   the index is immutable and thread-safe without locking.
 * Simplified dir.c to delegate matching semantics to match_pathspec_item()
   via representative no-slash/with-slash indices.
 * Added real-world motivation, clearer trailing-"//" explanation
   referencing init_pathspec_item(), and reformatted real-repo benchmarks
   (torvalds/linux) with CPU time and a legend.

Silvio Ney (4):
  hashmap: add memhash_cont()
  pathspec: index literal pathspecs with hashmap
  tree-walk: use literal pathspec ancestor hashmap
  ls-tree, ls-files: reuse literal pathspec index

 builtin/ls-files.c                |   8 +-
 builtin/ls-tree.c                 |  19 +++
 dir.c                             | 124 ++++++++++++++
 hashmap.c                         |  11 +-
 hashmap.h                         |   3 +-
 pathspec.c                        | 241 ++++++++++++++++++++++++++++
 pathspec.h                        |  23 +++
 t/meson.build                     |   1 +
 t/t6138-pathspec-literal-index.sh | 258 ++++++++++++++++++++++++++++++
 t/unit-tests/u-hashmap.c          |  12 ++
 tree-walk.c                       |  70 ++++++++
 11 files changed, 762 insertions(+), 8 deletions(-)
 create mode 100755 t/t6138-pathspec-literal-index.sh


base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2403%2Fsneycampos%2Fliteral-pathspec-builtins-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2403/sneycampos/literal-pathspec-builtins-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2403

Range-diff vs v1:

 -:  ---------- > 1:  da85779643 hashmap: add memhash_cont()
 1:  0ed52f429f ! 2:  ebdc924d92 pathspec: index literal pathspecs in a flat hash table
     @@ Metadata
      Author: Silvio Ney <sneycampos@gmail.com>
      
       ## Commit message ##
     -    pathspec: index literal pathspecs in a flat hash table
     +    pathspec: index literal pathspecs with hashmap
      
     -    Matching a path against ps->items walks every item linearly, so commands
     -    given many literal pathspecs spend O(ps->nr) time per path.
     +    Matching a path against ps->items in do_match_pathspec() /
     +    ce_path_match() walks every item linearly, so commands taking many
     +    literal paths spend O(cache_nr * ps->nr) time.  This hits real-world
     +    callers that pass hundreds or thousands of literal paths via
     +    --pathspec-from-file or --literal-pathspecs, such as IDE Git
     +    integrations (e.g. VS Code staging/restoring chunked path lists or
     +    staging changed files with GIT_LITERAL_PATHSPECS=1 and
     +    --pathspec-from-file) and staging tools like lint-staged.
      
     -    Build a flat open-addressing hash table over unique literal keys (with a
     -    single trailing '/' stripped) when there are at least 16 pathspecs, no
     -    wildcards, no magic outside FROMTOP/LITERAL/GLOB, and no item ending in
     -    '//' (which cannot be normalized by stripping one slash, e.g. with
     -    :(top)). Entries store the hash, key length, item index, and whether the
     -    key appeared with and/or without a trailing '/'. Duplicate keys are
     -    chained via next[] in descending index order in O(1) per item.
     +    Build a struct hashmap index over unique literal keys (with a single
     +    trailing '/' stripped) when there are at least 16 pathspecs, no
     +    wildcards, magic within FROMTOP/LITERAL/GLOB, and no item ending in
     +    '//' (which init_pathspec_item() leaves unnormalized when :(top) or
     +    :(prefix:N) skips prefix_path_gently()).
      
     -    Length bounds and a 64-bit length mask let do_match_pathspec_literal()
     -    skip non-matching path lengths and directory boundaries without probing
     -    the table. It hashes full_name once forward with inline FNV-1a and
     -    returns directly from entry flags when seen is NULL. copy_pathspec()
     -    duplicates the index arrays directly instead of rebuilding.
     +    Each entry records the head of a descending duplicate chain (for
     +    updating seen[]) plus representative item indices with and without a
     +    trailing '/' so do_match_pathspec_literal() delegates all matching
     +    semantics to match_pathspec_item() in O(1) even with duplicate
     +    pathspecs.  Keep struct pathspec_literal_index opaque in pathspec.h
     +    and rebuild it in copy_pathspec().
      
          Signed-off-by: Silvio Ney <sneycampos@gmail.com>
      
       ## dir.c ##
     +@@
     + #include "dir.h"
     + #include "environment.h"
     + #include "gettext.h"
     ++#include "hashmap.h"
     + #include "name-hash.h"
     + #include "object-file.h"
     + #include "path.h"
      @@ dir.c: static int match_pathspec_item(struct index_state *istate,
       	return 0;
       }
       
     -+static int match_literal_entry_chain(struct index_state *istate,
     -+				     const struct pathspec *ps,
     -+				     int head,
     -+				     const char *name, int namelen,
     -+				     int prefix, char *seen,
     -+				     unsigned flags, int retval)
     ++static int match_literal_entry(struct index_state *istate,
     ++			       const struct pathspec *ps,
     ++			       const struct pathspec_literal_match *m,
     ++			       const char *name, int namelen,
     ++			       int prefix, char *seen,
     ++			       unsigned flags, int retval)
      +{
     -+	const struct pathspec_literal_index *idx = ps->literal_index;
     -+	int i;
     ++	if (!m)
     ++		return retval;
     ++
     ++	if (!seen) {
     ++		int idxs[2] = { m->no_slash_idx, m->with_slash_idx };
     ++
     ++		for (int k = 0; k < 2; k++) {
     ++			int how;
     ++
     ++			if (idxs[k] < 0)
     ++				continue;
     ++			how = match_pathspec_item(istate, &ps->items[idxs[k]],
     ++						  prefix, name, namelen, flags);
     ++			if (retval < how)
     ++				retval = how;
     ++			if (retval == MATCHED_EXACTLY)
     ++				return retval;
     ++		}
     ++		return retval;
     ++	}
      +
     -+	for (i = head; i >= 0; i = idx->next[i]) {
     -+		const struct pathspec_item *item = &ps->items[i];
     ++	for (int i = m->item_idx; i >= 0; i = pathspec_literal_next(ps, i)) {
      +		int how;
      +
     -+		if (seen && seen[i] == MATCHED_EXACTLY)
     ++		if (seen[i] == MATCHED_EXACTLY)
      +			continue;
     -+
     -+		how = match_pathspec_item(istate, item, prefix, name,
     -+					  namelen, flags);
     ++		how = match_pathspec_item(istate, &ps->items[i],
     ++					  prefix, name, namelen, flags);
      +		if (how) {
      +			if (retval < how)
      +				retval = how;
     -+			if (seen && seen[i] < how)
     ++			if (seen[i] < how)
      +				seen[i] = how;
     -+			if (!seen && retval == MATCHED_EXACTLY)
     -+				return retval;
      +		}
      +	}
      +	return retval;
     @@ dir.c: static int match_pathspec_item(struct index_state *istate,
      +				     int prefix, char *seen,
      +				     unsigned flags)
      +{
     -+	const struct pathspec_literal_index *idx = ps->literal_index;
      +	const char *name = full_name + prefix;
      +	int namelen = full_namelen - prefix;
      +	int retval = 0;
     -+	int full_possible, check_mid_prefix, check_slash_prefix;
     -+	uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
     -+	int pos;
     -+
     -+	full_possible = full_namelen > 0 &&
     -+			full_name[full_namelen - 1] != '/' &&
     -+			pathspec_literal_len_possible((uint32_t)full_namelen,
     -+						      idx->min_key_len,
     -+						      idx->max_key_len,
     -+						      idx->key_len_mask);
     -+
     -+	if (!seen && idx->has_empty_no_slash && !prefix) {
     -+		uint32_t h;
     -+		const struct pathspec_literal_entry *e;
     -+
     -+		if (!full_possible)
     -+			return MATCHED_RECURSIVELY;
     -+		h = pathspec_literal_hash_finalize(
     -+			pathspec_hash_buf(PATHSPEC_FNV_OFFSET,
     -+					  full_name, full_namelen));
     -+		e = pathspec_literal_find(idx->exact, idx->exact_mask,
     -+					  ps->items, h,
     -+					  full_name, (uint32_t)full_namelen);
     -+		if (e && ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
     -+			  ((flags & DO_MATCH_DIRECTORY) &&
     -+			   (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))))
     -+			return MATCHED_EXACTLY;
     -+		return MATCHED_RECURSIVELY;
     ++	unsigned int hash = 0;
     ++	int hashed = 0, probed_len = -1;
     ++
     ++	if (!prefix) {
     ++		retval = match_literal_entry(istate, ps,
     ++					     pathspec_literal_empty(ps),
     ++					     name, namelen, prefix, seen,
     ++					     flags, retval);
     ++		if (!seen && retval == MATCHED_EXACTLY)
     ++			return retval;
     ++	} else {
     ++		int plen = full_name[prefix - 1] == '/' ? prefix - 1 : prefix;
     ++		const struct pathspec_literal_match *m;
     ++
     ++		if (plen) {
     ++			hash = memhash(full_name, plen);
     ++			hashed = plen;
     ++			m = pathspec_literal_find(ps, hash, full_name, plen);
     ++		} else {
     ++			m = pathspec_literal_empty(ps);
     ++		}
     ++		probed_len = plen;
     ++		retval = match_literal_entry(istate, ps, m,
     ++					     name, namelen, prefix, seen,
     ++					     flags, retval);
     ++		if (!seen && retval == MATCHED_EXACTLY)
     ++			return retval;
      +	}
      +
     -+	check_mid_prefix = prefix > 0 && prefix < full_namelen &&
     -+			   full_name[prefix - 1] != '/' &&
     -+			   full_name[prefix] != '/' &&
     -+			   pathspec_literal_len_possible((uint32_t)prefix,
     -+							 idx->min_key_len,
     -+							 idx->max_key_len,
     -+							 idx->key_len_mask);
     -+	check_slash_prefix = prefix > 0 &&
     -+			     full_name[prefix - 1] == '/' &&
     -+			     (prefix == 1 ? idx->empty_head >= 0 :
     -+			      pathspec_literal_len_possible((uint32_t)(prefix - 1),
     -+							    idx->min_key_len,
     -+							    idx->max_key_len,
     -+							    idx->key_len_mask));
     -+
     -+	if ((uint32_t)full_namelen < idx->min_key_len &&
     -+	    !check_slash_prefix &&
     -+	    !(idx->empty_head >= 0 && !prefix))
     -+		return 0;
     -+
     -+	/* Single forward pass computing incremental FNV-1a across boundaries. */
     -+	for (pos = 0; pos < full_namelen; pos++) {
     -+		unsigned char c = (unsigned char)full_name[pos];
     -+		const struct pathspec_literal_entry *e;
     -+
     -+		if (pos == prefix - 1 && check_slash_prefix) {
     -+			if (prefix == 1) {
     -+				retval = match_literal_entry_chain(
     -+					istate, ps, idx->empty_head,
     -+					name, namelen, prefix, seen,
     -+					flags, retval);
     -+			} else {
     -+				uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+				e = pathspec_literal_find(idx->exact,
     -+							  idx->exact_mask,
     -+							  ps->items, h,
     -+							  full_name,
     -+							  (uint32_t)(prefix - 1));
     -+				if (e)
     -+					retval = match_literal_entry_chain(
     -+						istate, ps, e->item_idx,
     -+						name, namelen, prefix, seen,
     -+						flags, retval);
     -+			}
     ++	for (int pos = prefix; pos < full_namelen; pos++) {
     ++		if (full_name[pos] == '/' && pos > 0 && pos != probed_len) {
     ++			const struct pathspec_literal_match *m;
     ++
     ++			hash = hashed ? memhash_cont(hash, full_name + hashed,
     ++						     pos - hashed)
     ++				      : memhash(full_name, pos);
     ++			hashed = pos;
     ++			m = pathspec_literal_find(ps, hash, full_name, pos);
     ++			retval = match_literal_entry(istate, ps, m,
     ++						     name, namelen, prefix,
     ++						     seen, flags, retval);
      +			if (!seen && retval == MATCHED_EXACTLY)
      +				return retval;
     -+			if (!seen && retval == MATCHED_RECURSIVELY &&
     -+			    !full_possible)
     -+				return retval;
     -+		} else if (c == '/' && pos >= prefix && pos > 0 &&
     -+			   pathspec_literal_len_possible((uint32_t)pos,
     -+							 idx->min_key_len,
     -+							 idx->max_key_len,
     -+							 idx->key_len_mask)) {
     -+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+			e = pathspec_literal_find(idx->exact, idx->exact_mask,
     -+						  ps->items, h,
     -+						  full_name, (uint32_t)pos);
     -+			if (e) {
     -+				if (!seen) {
     -+					if (pos == full_namelen - 1)
     -+						return (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH) ?
     -+							MATCHED_EXACTLY :
     -+							MATCHED_RECURSIVELY;
     -+					retval = MATCHED_RECURSIVELY;
     -+					if (!full_possible)
     -+						return retval;
     -+				} else {
     -+					retval = match_literal_entry_chain(
     -+						istate, ps, e->item_idx,
     -+						name, namelen, prefix, seen,
     -+						flags, retval);
     -+				}
     -+			}
     -+		}
     -+
     -+		raw_hash = pathspec_hash_step(raw_hash, c);
     -+
     -+		if (pos == prefix - 1 && check_mid_prefix) {
     -+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+			e = pathspec_literal_find(idx->exact, idx->exact_mask,
     -+						  ps->items, h,
     -+						  full_name, (uint32_t)prefix);
     -+			if (e) {
     -+				if (!seen) {
     -+					if (e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) {
     -+						retval = MATCHED_RECURSIVELY;
     -+						if (!full_possible)
     -+							return retval;
     -+					}
     -+				} else {
     -+					retval = match_literal_entry_chain(
     -+						istate, ps, e->item_idx,
     -+						name, namelen, prefix, seen,
     -+						flags, retval);
     -+				}
     -+			}
      +		}
      +	}
      +
     -+	if (full_possible) {
     -+		uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+		const struct pathspec_literal_entry *e =
     -+			pathspec_literal_find(idx->exact, idx->exact_mask,
     -+					      ps->items, h,
     -+					      full_name, (uint32_t)full_namelen);
     -+		if (e) {
     -+			if (!seen) {
     -+				if ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
     -+				    ((flags & DO_MATCH_DIRECTORY) &&
     -+				     (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH)))
     -+					return MATCHED_EXACTLY;
     -+			} else {
     -+				retval = match_literal_entry_chain(
     -+					istate, ps, e->item_idx,
     -+					name, namelen, prefix, seen,
     -+					flags, retval);
     -+			}
     -+		}
     ++	if (full_namelen > 0 && full_name[full_namelen - 1] != '/' &&
     ++	    full_namelen > prefix) {
     ++		const struct pathspec_literal_match *m;
     ++
     ++		hash = hashed ? memhash_cont(hash, full_name + hashed,
     ++					     full_namelen - hashed)
     ++			      : memhash(full_name, full_namelen);
     ++		m = pathspec_literal_find(ps, hash, full_name, full_namelen);
     ++		retval = match_literal_entry(istate, ps, m,
     ++					     name, namelen, prefix, seen,
     ++					     flags, retval);
      +	}
      +
     -+	if (idx->empty_head >= 0 && !prefix)
     -+		retval = match_literal_entry_chain(istate, ps, idx->empty_head,
     -+						   name, namelen, prefix,
     -+						   seen, flags, retval);
     -+
      +	return retval;
      +}
      +
     @@ dir.c: static int do_match_pathspec(struct index_state *istate,
       
      
       ## pathspec.c ##
     +@@
     + #include "dir.h"
     + #include "environment.h"
     + #include "gettext.h"
     ++#include "hashmap.h"
     + #include "pathspec.h"
     + #include "attr.h"
     + #include "read-cache.h"
      @@ pathspec.c: static void NORETURN unsupported_magic(const char *pattern,
       	    pattern, sb.buf);
       }
     @@ pathspec.c: static void NORETURN unsupported_magic(const char *pattern,
      +#define PATHSPEC_LITERAL_INDEX_MAGIC \
      +	(PATHSPEC_FROMTOP | PATHSPEC_LITERAL | PATHSPEC_GLOB)
      +
     ++struct pathspec_literal_entry {
     ++	struct hashmap_entry ent;
     ++	const char *key;
     ++	size_t key_len;
     ++	struct pathspec_literal_match match;
     ++};
     ++
     ++struct pathspec_literal_index {
     ++	struct hashmap exact;
     ++	struct pathspec_literal_entry *exact_entries;
     ++	const struct pathspec_literal_match *empty;
     ++	int *next;
     ++};
     ++
     ++struct literal_lookup_key {
     ++	const char *a;
     ++	size_t alen;
     ++	const char *b;
     ++	size_t blen;
     ++};
     ++
     ++static int literal_entry_cmp(const void *cmp_data UNUSED,
     ++			     const struct hashmap_entry *eptr,
     ++			     const struct hashmap_entry *entry_or_key,
     ++			     const void *keydata)
     ++{
     ++	const struct pathspec_literal_entry *e =
     ++		container_of(eptr, const struct pathspec_literal_entry, ent);
     ++
     ++	if (keydata) {
     ++		const struct literal_lookup_key *k = keydata;
     ++		if (e->key_len != k->alen + k->blen)
     ++			return 1;
     ++		return (k->alen && memcmp(e->key, k->a, k->alen)) ||
     ++		       (k->blen && memcmp(e->key + k->alen, k->b, k->blen));
     ++	} else {
     ++		const struct pathspec_literal_entry *e2 =
     ++			container_of(entry_or_key,
     ++				     const struct pathspec_literal_entry, ent);
     ++		return e->key_len != e2->key_len ||
     ++		       (e->key_len && memcmp(e->key, e2->key, e->key_len));
     ++	}
     ++}
     ++
     ++static struct pathspec_literal_entry *
     ++literal_map_find(const struct hashmap *map, unsigned int hash,
     ++		 const char *a, size_t alen,
     ++		 const char *b, size_t blen)
     ++{
     ++	struct literal_lookup_key lookup = {
     ++		.a = a, .alen = alen,
     ++		.b = b, .blen = blen,
     ++	};
     ++	struct hashmap_entry *e = hashmap_get_from_hash(map, hash, &lookup);
     ++
     ++	return container_of_or_null(e, struct pathspec_literal_entry, ent);
     ++}
     ++
      +static void free_literal_pathspec_index(struct pathspec *pathspec)
      +{
     -+	if (!pathspec->literal_index)
     ++	struct pathspec_literal_index *idx = pathspec->literal_index;
     ++
     ++	if (!idx)
      +		return;
     -+	free(pathspec->literal_index->exact);
     -+	free(pathspec->literal_index->next);
     ++	hashmap_clear(&idx->exact);
     ++	free(idx->exact_entries);
     ++	free(idx->next);
      +	FREE_AND_NULL(pathspec->literal_index);
      +}
      +
     -+static void record_len_stats(uint32_t len, uint32_t *min_len,
     -+			     uint32_t *max_len, uint64_t *len_mask)
     ++const struct pathspec_literal_match *
     ++pathspec_literal_empty(const struct pathspec *ps)
      +{
     -+	if (len < *min_len)
     -+		*min_len = len;
     -+	if (len > *max_len)
     -+		*max_len = len;
     -+	if (len < 64)
     -+		*len_mask |= (uint64_t)1 << len;
     ++	return ps->literal_index->empty;
      +}
      +
     -+static void dup_literal_pathspec_index(struct pathspec *dst,
     -+				       const struct pathspec *src)
     ++const struct pathspec_literal_match *
     ++pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
     ++		      const char *key, size_t len)
      +{
     -+	const struct pathspec_literal_index *sidx = src->literal_index;
     -+	struct pathspec_literal_index *didx;
     -+	size_t exact_cap;
     -+
     -+	if (!sidx)
     -+		return;
     ++	struct pathspec_literal_entry *e =
     ++		literal_map_find(&ps->literal_index->exact, hash,
     ++				 key, len, NULL, 0);
     ++	return e ? &e->match : NULL;
     ++}
      +
     -+	didx = xmalloc(sizeof(*didx));
     -+	*didx = *sidx;
     -+	exact_cap = (size_t)sidx->exact_mask + 1;
     -+	DUP_ARRAY(didx->exact, sidx->exact, exact_cap);
     -+	DUP_ARRAY(didx->next, sidx->next, dst->nr);
     -+	dst->literal_index = didx;
     ++int pathspec_literal_next(const struct pathspec *ps, int item_idx)
     ++{
     ++	return ps->literal_index->next[item_idx];
      +}
      +
      +void pathspec_build_literal_index(struct pathspec *pathspec)
      +{
      +	struct pathspec_literal_index *idx;
     -+	size_t table_size, s;
     -+	int i;
     ++	int i, exact_nr = 0;
      +
      +	if (pathspec->literal_index)
      +		return;
     @@ pathspec.c: static void NORETURN unsupported_magic(const char *pattern,
      +		return;
      +
      +	/*
     -+	 * Trailing "//" (possible with :(top)) cannot be normalized by
     -+	 * stripping a single '/', so fall back to the linear matcher.
     ++	 * init_pathspec_item() skips prefix_path_gently() for :(top) and
     ++	 * :(prefix:N), so patterns like ":(top)dir//" keep a trailing "//".
     ++	 * Stripping a single '/' would leave a trailing '/' in the key, so
     ++	 * fall back to the linear matcher to preserve existing behavior.
      +	 */
      +	for (i = 0; i < pathspec->nr; i++) {
      +		const struct pathspec_item *item = &pathspec->items[i];
     @@ pathspec.c: static void NORETURN unsupported_magic(const char *pattern,
      +			return;
      +	}
      +
     -+	table_size = 32;
     -+	while (table_size < (size_t)pathspec->nr * 2) {
     -+		if (table_size > (size_t)UINT32_MAX / 2)
     -+			return;
     -+		table_size <<= 1;
     -+	}
     -+
      +	idx = xcalloc(1, sizeof(*idx));
     -+	idx->exact_mask = (uint32_t)(table_size - 1);
     -+	idx->min_key_len = UINT32_MAX;
     -+	idx->empty_head = -1;
     -+	ALLOC_ARRAY(idx->exact, table_size);
     ++	hashmap_init(&idx->exact, literal_entry_cmp, NULL, pathspec->nr);
     ++	ALLOC_ARRAY(idx->exact_entries, pathspec->nr);
      +	ALLOC_ARRAY(idx->next, pathspec->nr);
      +
     -+	for (s = 0; s < table_size; s++)
     -+		idx->exact[s].item_idx = -1;
     -+
      +	/*
      +	 * Insert in ascending order and prepend duplicates so duplicate key
     -+	 * chains and empty_head visit items in descending index order in O(1)
     -+	 * per item, matching do_match_pathspec()'s linear loop.
     ++	 * chains visit items in descending index order, matching
     ++	 * do_match_pathspec()'s linear loop.
      +	 */
      +	for (i = 0; i < pathspec->nr; i++) {
      +		const struct pathspec_item *item = &pathspec->items[i];
     -+		int key_len = pathspec_literal_key_len(item->match, item->len);
     -+		uint32_t flag = (key_len < item->len) ?
     -+				PATHSPEC_LITERAL_EXACT_WITH_SLASH :
     -+				PATHSPEC_LITERAL_EXACT_NO_SLASH;
     -+		uint32_t final_hash, slot;
     -+
     -+		if (!key_len) {
     -+			idx->next[i] = idx->empty_head;
     -+			idx->empty_head = i;
     -+			if (flag == PATHSPEC_LITERAL_EXACT_WITH_SLASH)
     -+				idx->has_empty_with_slash = 1;
     ++		size_t key_len = item->len;
     ++		int has_slash = 0;
     ++		unsigned int hash;
     ++		struct pathspec_literal_entry *e;
     ++
     ++		if (key_len > 0 && item->match[key_len - 1] == '/') {
     ++			key_len--;
     ++			has_slash = 1;
     ++		}
     ++
     ++		hash = memhash(item->match, key_len);
     ++		e = literal_map_find(&idx->exact, hash,
     ++				     item->match, key_len, NULL, 0);
     ++		if (e) {
     ++			idx->next[i] = e->match.item_idx;
     ++			e->match.item_idx = i;
     ++			if (has_slash)
     ++				e->match.with_slash_idx = i;
      +			else
     -+				idx->has_empty_no_slash = 1;
     ++				e->match.no_slash_idx = i;
      +			continue;
      +		}
      +
     -+		final_hash = pathspec_literal_hash_finalize(
     -+			pathspec_hash_buf(PATHSPEC_FNV_OFFSET,
     -+					  item->match, key_len));
     -+		slot = final_hash & idx->exact_mask;
     -+		for (;; slot = (slot + 1) & idx->exact_mask) {
     -+			struct pathspec_literal_entry *e = &idx->exact[slot];
     -+
     -+			if (e->item_idx < 0) {
     -+				e->hash = final_hash;
     -+				e->key_len = (uint32_t)key_len;
     -+				e->item_idx = i;
     -+				e->flags = flag;
     -+				idx->next[i] = -1;
     -+				record_len_stats((uint32_t)key_len,
     -+						 &idx->min_key_len,
     -+						 &idx->max_key_len,
     -+						 &idx->key_len_mask);
     -+				break;
     -+			}
     -+			if (e->hash == final_hash &&
     -+			    e->key_len == (uint32_t)key_len &&
     -+			    !memcmp(pathspec->items[e->item_idx].match,
     -+				    item->match, key_len)) {
     -+				idx->next[i] = e->item_idx;
     -+				e->item_idx = i;
     -+				e->flags |= flag;
     -+				break;
     -+			}
     -+		}
     ++		e = &idx->exact_entries[exact_nr++];
     ++		hashmap_entry_init(&e->ent, hash);
     ++		e->key = item->match;
     ++		e->key_len = key_len;
     ++		e->match.item_idx = i;
     ++		e->match.no_slash_idx = has_slash ? -1 : i;
     ++		e->match.with_slash_idx = has_slash ? i : -1;
     ++		idx->next[i] = -1;
     ++		hashmap_add(&idx->exact, &e->ent);
     ++		if (!key_len)
     ++			idx->empty = &e->match;
      +	}
      +
      +	pathspec->literal_index = idx;
     @@ pathspec.c: void copy_pathspec(struct pathspec *dst, const struct pathspec *src)
       	}
      +
      +	if (src->literal_index)
     -+		dup_literal_pathspec_index(dst, src);
     -+	else
      +		pathspec_build_literal_index(dst);
       }
       
       void clear_pathspec(struct pathspec *pathspec)
     -@@ pathspec.c: void clear_pathspec(struct pathspec *pathspec)
     - 			attr_check_free(pathspec->items[i].attr_check);
     - 	}
     + {
     + 	int i, j;
       
      +	free_literal_pathspec_index(pathspec);
     - 	FREE_AND_NULL(pathspec->items);
     - 	pathspec->nr = 0;
     - }
     ++
     + 	for (i = 0; i < pathspec->nr; i++) {
     + 		free((void *)pathspec->items[i].match);
     + 		free((void *)pathspec->items[i].original);
      
       ## pathspec.h ##
     -@@ pathspec.h: struct index_state;
     - 
     - #define PATHSPEC_ONESTAR 1	/* the pathspec pattern satisfies GFNM_ONESTAR */
     +@@
     + #define PATHSPEC_H
       
     -+#define PATHSPEC_LITERAL_EXACT_NO_SLASH   1u
     -+#define PATHSPEC_LITERAL_EXACT_WITH_SLASH 2u
     -+
     -+#define PATHSPEC_FNV_OFFSET 0x811c9dc5u
     -+#define PATHSPEC_FNV_PRIME  0x01000193u
     -+
     -+struct pathspec_literal_entry {
     -+	uint32_t hash;
     -+	uint32_t key_len;
     -+	int32_t item_idx;
     -+	uint32_t flags;
     -+};
     + struct index_state;
     ++struct pathspec_literal_index;
      +
     -+struct pathspec_literal_index {
     -+	uint32_t exact_mask;
     -+	uint32_t min_key_len;
     -+	uint32_t max_key_len;
     -+	uint64_t key_len_mask;
     -+	struct pathspec_literal_entry *exact;
     -+	int *next;
     -+	int32_t empty_head;
     -+	unsigned int has_empty_no_slash:1;
     -+	unsigned int has_empty_with_slash:1;
     ++struct pathspec_literal_match {
     ++	int item_idx;
     ++	int no_slash_idx;
     ++	int with_slash_idx;
      +};
     -+
     -+static inline int pathspec_literal_key_len(const char *match, int len)
     -+{
     -+	if (len > 0 && match[len - 1] == '/')
     -+		return len - 1;
     -+	return len;
     -+}
     -+
     -+static inline uint32_t pathspec_hash_step(uint32_t hash, unsigned char c)
     -+{
     -+	return (hash ^ c) * PATHSPEC_FNV_PRIME;
     -+}
     -+
     -+static inline uint32_t pathspec_hash_buf(uint32_t hash, const char *buf,
     -+					 size_t len)
     -+{
     -+	size_t i;
     -+
     -+	for (i = 0; i < len; i++)
     -+		hash = pathspec_hash_step(hash, (unsigned char)buf[i]);
     -+	return hash;
     -+}
     -+
     -+static inline uint32_t pathspec_literal_hash_finalize(uint32_t hash)
     -+{
     -+	return hash ^ (hash >> 16);
     -+}
     -+
     -+static inline int pathspec_literal_len_possible(uint32_t len,
     -+						uint32_t min_len,
     -+						uint32_t max_len,
     -+						uint64_t len_mask)
     -+{
     -+	if (len < min_len || len > max_len)
     -+		return 0;
     -+	if (len < 64 && !((len_mask >> len) & 1))
     -+		return 0;
     -+	return 1;
     -+}
     -+
     - /**
     -  * See glossary-content.txt for the syntax of pathspec.
     -  * In memory, a pathspec set is represented by "struct pathspec" and is
     + 
     + /* Pathspec magic */
     + #define PATHSPEC_FROMTOP	(1<<0)
      @@ pathspec.h: struct pathspec {
       		} *attr_match;
       		struct attr_check *attr_check;
     @@ pathspec.h: struct pathspec {
      +	struct pathspec_literal_index *literal_index;
       };
       
     -+static inline const struct pathspec_literal_entry *
     -+pathspec_literal_find(const struct pathspec_literal_entry *table,
     -+		      uint32_t mask,
     -+		      const struct pathspec_item *items,
     -+		      uint32_t hash,
     -+		      const char *key, uint32_t key_len)
     -+{
     -+	uint32_t slot = hash & mask;
     -+
     -+	for (;; slot = (slot + 1) & mask) {
     -+		const struct pathspec_literal_entry *e = &table[slot];
     -+
     -+		if (e->item_idx < 0)
     -+			return NULL;
     -+		if (e->hash == hash && e->key_len == key_len &&
     -+		    !memcmp(items[e->item_idx].match, key, key_len))
     -+			return e;
     -+	}
     -+}
     -+
      +void pathspec_build_literal_index(struct pathspec *pathspec);
     ++const struct pathspec_literal_match *
     ++pathspec_literal_empty(const struct pathspec *ps);
     ++const struct pathspec_literal_match *
     ++pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
     ++		      const char *key, size_t len);
     ++int pathspec_literal_next(const struct pathspec *ps, int item_idx);
      +
       #define GUARD_PATHSPEC(ps, mask) \
       	do { \
     @@ t/t6138-pathspec-literal-index.sh (new)
      +	test_cmp expect actual
      +'
      +
     -+test_expect_success 'rm --cached -r -n works with indexed literal pathspecs' '
     ++test_expect_success 'add --pathspec-from-file, diff, status, and rm work with indexed literal pathspecs' '
     ++	test_when_finished "rm -f paths.nul && git reset -q HEAD -- foo/bar a && git checkout -- foo/bar a" &&
     ++	echo changed >foo/bar &&
     ++	echo changed >a &&
     ++
     ++	printf "%s\0" $PAD foo/bar >paths.nul &&
     ++	GIT_LITERAL_PATHSPECS=1 git add --pathspec-from-file=paths.nul --pathspec-file-nul &&
     ++
     ++	echo foo/bar >expect &&
     ++	git diff --cached --name-only >actual &&
     ++	test_cmp expect actual &&
     ++
     ++	git status --porcelain -- $PAD foo/bar >actual &&
     ++	echo "M  foo/bar" >expect &&
     ++	test_cmp expect actual &&
     ++
     ++	git diff --name-only -- $PAD a >actual &&
     ++	echo a >expect &&
     ++	test_cmp expect actual &&
     ++
      +	git rm --cached -r -n -- $PAD b b/ foo/bar >actual &&
      +	test_grep "rm .b/c." actual &&
      +	test_grep "rm .foo/bar." actual &&
 2:  331b612461 ! 3:  f91075433f tree-walk: use a lazy ancestor index for literal pathspecs
     @@ Metadata
      Author: Silvio Ney <sneycampos@gmail.com>
      
       ## Commit message ##
     -    tree-walk: use a lazy ancestor index for literal pathspecs
     +    tree-walk: use literal pathspec ancestor hashmap
      
          tree_entry_interesting() still walks every item in ps->items linearly,
     -    so commands like ls-tree, diff-tree, and log spend O(ps->nr) time per
     -    tree entry when given many literal pathspecs.
     +    so commands like ls-tree, diff-tree, log, and grep spend O(ps->nr)
     +    time per tree entry when given many literal pathspecs.
      
     -    Build the ancestor directory hash table lazily inside
     -    pathspec_ensure_literal_ancestors() so index-only callers pay nothing
     -    for it. Guard initialization with a mutex and atomic acquire/release
     -    state (0 unbuilt, 1 ready, -1 fallback to the linear loop) for thread
     -    safety, e.g. under git grep --threads. Under non-GCC/non-Clang
     -    compilers with threads enabled, read the state under the same mutex.
     +    Populate an ancestor directory struct hashmap backed by a mem_pool
     +    during pathspec_build_literal_index(), walking each unique path's
     +    directory prefixes deepest-to-shallowest and stopping at the first
     +    ancestor already present.  Because the ancestor table is built
     +    upfront, the literal index stays immutable after parse_pathspec() and
     +    requires no locking for threaded callers such as git grep --threads.
      
     -    Walk each path's directory prefixes deepest-to-shallowest so insertion
     -    stops at the first ancestor already present, with a forward fallback for
     -    paths deeper than 64 levels. In tree-walk.c, do_match_literal() probes
     -    base prefixes for exact directory matches, rejects bases that are not
     -    ancestors with all_entries_not_interesting, and probes base + entry via
     -    pathspec_literal_find_pair() without copying into base.
     +    In tree-walk.c, do_match_literal() probes base prefixes for exact
     +    directory matches, rejects bases that are not ancestors with
     +    all_entries_not_interesting, and probes base + entry via
     +    pathspec_literal_find_pair() and pathspec_literal_has_ancestor()
     +    without copying into base.
      
          Signed-off-by: Silvio Ney <sneycampos@gmail.com>
      
       ## pathspec.c ##
     -@@ pathspec.c: static void free_literal_pathspec_index(struct pathspec *pathspec)
     - {
     - 	if (!pathspec->literal_index)
     - 		return;
     -+	pthread_mutex_destroy(&pathspec->literal_index->ancestors_mutex);
     - 	free(pathspec->literal_index->exact);
     -+	free(pathspec->literal_index->ancestors);
     - 	free(pathspec->literal_index->next);
     - 	FREE_AND_NULL(pathspec->literal_index);
     - }
     -@@ pathspec.c: static void record_len_stats(uint32_t len, uint32_t *min_len,
     - 		*len_mask |= (uint64_t)1 << len;
     +@@
     + #include "environment.h"
     + #include "gettext.h"
     + #include "hashmap.h"
     ++#include "mem-pool.h"
     + #include "pathspec.h"
     + #include "attr.h"
     + #include "read-cache.h"
     +@@ pathspec.c: struct pathspec_literal_entry {
     + 
     + struct pathspec_literal_index {
     + 	struct hashmap exact;
     ++	struct hashmap ancestors;
     + 	struct pathspec_literal_entry *exact_entries;
     ++	struct mem_pool ancestor_pool;
     + 	const struct pathspec_literal_match *empty;
     + 	int *next;
     + };
     +@@ pathspec.c: literal_map_find(const struct hashmap *map, unsigned int hash,
     + 	return container_of_or_null(e, struct pathspec_literal_entry, ent);
       }
       
     -+static void ancestor_table_grow(struct pathspec_literal_index *idx)
     -+{
     -+	size_t old_cap = idx->ancestors ? (size_t)idx->ancestor_mask + 1 : 0;
     -+	size_t new_cap = old_cap ? old_cap * 2 : 64;
     -+	struct pathspec_literal_entry *new_table;
     -+	uint32_t new_mask = (uint32_t)(new_cap - 1);
     -+	size_t s;
     -+
     -+	ALLOC_ARRAY(new_table, new_cap);
     -+	for (s = 0; s < new_cap; s++)
     -+		new_table[s].item_idx = -1;
     -+
     -+	for (s = 0; s < old_cap; s++) {
     -+		const struct pathspec_literal_entry *old = &idx->ancestors[s];
     -+		uint32_t slot;
     -+
     -+		if (old->item_idx < 0)
     -+			continue;
     -+		slot = old->hash & new_mask;
     -+		while (new_table[slot].item_idx >= 0)
     -+			slot = (slot + 1) & new_mask;
     -+		new_table[slot] = *old;
     -+	}
     -+
     -+	free(idx->ancestors);
     -+	idx->ancestors = new_table;
     -+	idx->ancestor_mask = new_mask;
     -+}
     -+
     -+static int ancestor_table_insert(struct pathspec_literal_index *idx,
     -+				 const struct pathspec_item *items,
     -+				 size_t *ancestor_nr,
     -+				 uint32_t hash, const char *key,
     -+				 uint32_t key_len, int32_t item_idx)
     ++static int literal_ancestor_insert(struct pathspec_literal_index *idx,
     ++				   const char *key, size_t key_len)
      +{
     -+	uint32_t slot;
     -+
     -+	if (!idx->ancestors ||
     -+	    (*ancestor_nr + 1) * 2 > (size_t)idx->ancestor_mask + 1) {
     -+		if (idx->ancestors &&
     -+		    (size_t)idx->ancestor_mask + 1 > (size_t)UINT32_MAX / 2)
     -+			return -1;
     -+		ancestor_table_grow(idx);
     -+	}
     ++	unsigned int hash = memhash(key, key_len);
     ++	struct pathspec_literal_entry *e;
      +
     -+	slot = hash & idx->ancestor_mask;
     -+	for (;; slot = (slot + 1) & idx->ancestor_mask) {
     -+		struct pathspec_literal_entry *e = &idx->ancestors[slot];
     ++	if (literal_map_find(&idx->ancestors, hash, key, key_len, NULL, 0))
     ++		return 0;
      +
     -+		if (e->item_idx < 0) {
     -+			e->hash = hash;
     -+			e->key_len = key_len;
     -+			e->item_idx = item_idx;
     -+			e->flags = 0;
     -+			(*ancestor_nr)++;
     -+			record_len_stats(key_len, &idx->min_ancestor_len,
     -+					 &idx->max_ancestor_len,
     -+					 &idx->ancestor_len_mask);
     -+			return 1;
     -+		}
     -+		if (e->hash == hash && e->key_len == key_len &&
     -+		    !memcmp(items[e->item_idx].match, key, key_len))
     -+			return 0;
     -+	}
     ++	e = mem_pool_calloc(&idx->ancestor_pool, 1, sizeof(*e));
     ++	hashmap_entry_init(&e->ent, hash);
     ++	e->key = key;
     ++	e->key_len = key_len;
     ++	hashmap_add(&idx->ancestors, &e->ent);
     ++	return 1;
      +}
      +
     -+static inline int literal_ancestors_load(struct pathspec_literal_index *idx)
     + static void free_literal_pathspec_index(struct pathspec *pathspec)
     + {
     + 	struct pathspec_literal_index *idx = pathspec->literal_index;
     +@@ pathspec.c: static void free_literal_pathspec_index(struct pathspec *pathspec)
     + 	if (!idx)
     + 		return;
     + 	hashmap_clear(&idx->exact);
     ++	hashmap_clear(&idx->ancestors);
     + 	free(idx->exact_entries);
     ++	mem_pool_discard(&idx->ancestor_pool, 0);
     + 	free(idx->next);
     + 	FREE_AND_NULL(pathspec->literal_index);
     + }
     +@@ pathspec.c: pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
     + 	return e ? &e->match : NULL;
     + }
     + 
     ++const struct pathspec_literal_match *
     ++pathspec_literal_find_pair(const struct pathspec *ps, unsigned int hash,
     ++			   const char *a, size_t alen,
     ++			   const char *b, size_t blen)
      +{
     -+#if !HAVE_THREADS
     -+	return idx->ancestors_built;
     -+#elif defined(__GNUC__) || defined(__clang__)
     -+	return __atomic_load_n(&idx->ancestors_built, __ATOMIC_ACQUIRE);
     -+#else
     -+	int val;
     -+
     -+	pthread_mutex_lock(&idx->ancestors_mutex);
     -+	val = idx->ancestors_built;
     -+	pthread_mutex_unlock(&idx->ancestors_mutex);
     -+	return val;
     -+#endif
     ++	struct pathspec_literal_entry *e =
     ++		literal_map_find(&ps->literal_index->exact, hash,
     ++				 a, alen, b, blen);
     ++	return e ? &e->match : NULL;
      +}
      +
     -+static inline void literal_ancestors_store(struct pathspec_literal_index *idx, int val)
     ++int pathspec_literal_has_ancestor(const struct pathspec *ps, unsigned int hash,
     ++				  const char *a, size_t alen,
     ++				  const char *b, size_t blen)
      +{
     -+#if !HAVE_THREADS
     -+	idx->ancestors_built = val;
     -+#elif defined(__GNUC__) || defined(__clang__)
     -+	__atomic_store_n(&idx->ancestors_built, val, __ATOMIC_RELEASE);
     -+#else
     -+	idx->ancestors_built = val; /* caller holds idx->ancestors_mutex */
     -+#endif
     ++	return !!literal_map_find(&ps->literal_index->ancestors, hash,
     ++				  a, alen, b, blen);
      +}
      +
     -+int pathspec_ensure_literal_ancestors(const struct pathspec *pathspec)
     -+{
     -+	struct pathspec_literal_index *idx = pathspec->literal_index;
     -+	size_t ancestor_nr = 0;
     -+	int i, state;
     -+
     -+	if (!idx)
     -+		return 0;
     -+	state = literal_ancestors_load(idx);
     -+	if (state)
     -+		return state > 0;
     -+
     -+	pthread_mutex_lock(&idx->ancestors_mutex);
     -+	if (idx->ancestors_built) {
     -+		state = idx->ancestors_built;
     -+		goto unlock;
     + int pathspec_literal_next(const struct pathspec *ps, int item_idx)
     + {
     + 	return ps->literal_index->next[item_idx];
     +@@ pathspec.c: void pathspec_build_literal_index(struct pathspec *pathspec)
     + 
     + 	idx = xcalloc(1, sizeof(*idx));
     + 	hashmap_init(&idx->exact, literal_entry_cmp, NULL, pathspec->nr);
     ++	{
     ++		struct hashmap empty_ancestors =
     ++			HASHMAP_INIT(literal_entry_cmp, NULL);
     ++		idx->ancestors = empty_ancestors;
      +	}
     -+
     -+	for (i = 0; i < pathspec->nr; i++) {
     -+		const struct pathspec_item *item = &pathspec->items[i];
     -+		int key_len = pathspec_literal_key_len(item->match, item->len);
     -+		uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
     -+		int slash_pos[64];
     -+		uint32_t slash_hash[64];
     -+		int n_slashes = 0, pos, s;
     -+		int overflow = 0;
     -+
     -+		for (pos = 0; pos < key_len; pos++) {
     -+			unsigned char c = (unsigned char)item->match[pos];
     -+
     -+			if (c == '/' && pos > 0) {
     -+				if (n_slashes < 64) {
     -+					slash_pos[n_slashes] = pos;
     -+					slash_hash[n_slashes] =
     -+						pathspec_literal_hash_finalize(raw_hash);
     -+					n_slashes++;
     -+				} else {
     -+					overflow = 1;
     -+				}
     -+			}
     -+			raw_hash = pathspec_hash_step(raw_hash, c);
     -+		}
     -+
     -+		/*
     -+		 * Pre-size to exact table capacity on first directory seen to
     -+		 * avoid repeated small rehashes on large pathspec sets.
     -+		 */
     -+		if (n_slashes && !idx->ancestors) {
     -+			size_t init_cap = (size_t)idx->exact_mask + 1;
     -+			struct pathspec_literal_entry *table;
     -+			size_t k;
     -+
     -+			ALLOC_ARRAY(table, init_cap);
     -+			for (k = 0; k < init_cap; k++)
     -+				table[k].item_idx = -1;
     -+			idx->ancestors = table;
     -+			idx->ancestor_mask = idx->exact_mask;
     -+		}
     -+
     -+		if (overflow) {
     -+			raw_hash = PATHSPEC_FNV_OFFSET;
     -+			for (pos = 0; pos < key_len; pos++) {
     -+				unsigned char c = (unsigned char)item->match[pos];
     -+
     -+				if (c == '/' && pos > 0) {
     -+					uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+					if (ancestor_table_insert(idx, pathspec->items,
     -+								  &ancestor_nr, h,
     -+								  item->match,
     -+								  (uint32_t)pos, i) < 0)
     -+						goto fail;
     -+				}
     -+				raw_hash = pathspec_hash_step(raw_hash, c);
     -+			}
     -+			continue;
     -+		}
     + 	ALLOC_ARRAY(idx->exact_entries, pathspec->nr);
     ++	mem_pool_init(&idx->ancestor_pool, 0);
     + 	ALLOC_ARRAY(idx->next, pathspec->nr);
     + 
     + 	/*
     +@@ pathspec.c: void pathspec_build_literal_index(struct pathspec *pathspec)
     + 		hashmap_add(&idx->exact, &e->ent);
     + 		if (!key_len)
     + 			idx->empty = &e->match;
      +
      +		/*
     -+		 * Walk deepest-to-shallowest: if a directory is already in the
     -+		 * table, all of its parents are guaranteed to be there too.
     ++		 * Insert directory ancestors deepest-to-shallowest; once an
     ++		 * ancestor is already present, all of its parents are too.
      +		 */
     -+		for (s = n_slashes - 1; s >= 0; s--) {
     -+			int ins = ancestor_table_insert(idx, pathspec->items,
     -+							&ancestor_nr,
     -+							slash_hash[s],
     -+							item->match,
     -+							(uint32_t)slash_pos[s], i);
     -+			if (ins < 0)
     -+				goto fail;
     -+			if (ins == 0)
     ++		for (size_t pos = key_len; pos > 1; pos--) {
     ++			if (item->match[pos - 1] != '/')
     ++				continue;
     ++			if (!literal_ancestor_insert(idx, item->match, pos - 1))
      +				break;
      +		}
     -+	}
     -+
     -+	state = 1;
     -+	literal_ancestors_store(idx, state);
     -+	goto unlock;
     -+
     -+fail:
     -+	FREE_AND_NULL(idx->ancestors);
     -+	idx->ancestor_mask = 0;
     -+	idx->min_ancestor_len = UINT32_MAX;
     -+	idx->max_ancestor_len = 0;
     -+	idx->ancestor_len_mask = 0;
     -+	state = -1;
     -+	literal_ancestors_store(idx, state);
     -+unlock:
     -+	pthread_mutex_unlock(&idx->ancestors_mutex);
     -+	return state > 0;
     -+}
     -+
     - static void dup_literal_pathspec_index(struct pathspec *dst,
     - 				       const struct pathspec *src)
     - {
     --	const struct pathspec_literal_index *sidx = src->literal_index;
     -+	struct pathspec_literal_index *sidx = src->literal_index;
     - 	struct pathspec_literal_index *didx;
     - 	size_t exact_cap;
     - 
     -@@ pathspec.c: static void dup_literal_pathspec_index(struct pathspec *dst,
     - 
     - 	didx = xmalloc(sizeof(*didx));
     - 	*didx = *sidx;
     -+	pthread_mutex_init(&didx->ancestors_mutex, NULL);
     - 	exact_cap = (size_t)sidx->exact_mask + 1;
     - 	DUP_ARRAY(didx->exact, sidx->exact, exact_cap);
     -+	if (literal_ancestors_load(sidx) > 0 && sidx->ancestors) {
     -+		size_t ancestor_cap = (size_t)sidx->ancestor_mask + 1;
     -+		DUP_ARRAY(didx->ancestors, sidx->ancestors, ancestor_cap);
     -+		didx->ancestors_built = 1;
     -+	} else {
     -+		didx->ancestors = NULL;
     -+		didx->ancestor_mask = 0;
     -+		didx->min_ancestor_len = UINT32_MAX;
     -+		didx->max_ancestor_len = 0;
     -+		didx->ancestor_len_mask = 0;
     -+		didx->ancestors_built = 0;
     -+	}
     - 	DUP_ARRAY(didx->next, sidx->next, dst->nr);
     - 	dst->literal_index = didx;
     - }
     -@@ pathspec.c: void pathspec_build_literal_index(struct pathspec *pathspec)
       	}
       
     - 	idx = xcalloc(1, sizeof(*idx));
     -+	pthread_mutex_init(&idx->ancestors_mutex, NULL);
     - 	idx->exact_mask = (uint32_t)(table_size - 1);
     - 	idx->min_key_len = UINT32_MAX;
     -+	idx->min_ancestor_len = UINT32_MAX;
     - 	idx->empty_head = -1;
     - 	ALLOC_ARRAY(idx->exact, table_size);
     - 	ALLOC_ARRAY(idx->next, pathspec->nr);
     + 	pathspec->literal_index = idx;
      
       ## pathspec.h ##
     -@@
     - #ifndef PATHSPEC_H
     - #define PATHSPEC_H
     - 
     -+#include "thread-utils.h"
     -+
     - struct index_state;
     - 
     - /* Pathspec magic */
     -@@ pathspec.h: struct pathspec_literal_entry {
     - 
     - struct pathspec_literal_index {
     - 	uint32_t exact_mask;
     -+	uint32_t ancestor_mask;
     - 	uint32_t min_key_len;
     - 	uint32_t max_key_len;
     - 	uint64_t key_len_mask;
     -+	uint32_t min_ancestor_len;
     -+	uint32_t max_ancestor_len;
     -+	uint64_t ancestor_len_mask;
     - 	struct pathspec_literal_entry *exact;
     -+	struct pathspec_literal_entry *ancestors;
     - 	int *next;
     - 	int32_t empty_head;
     -+	int ancestors_built;
     -+	pthread_mutex_t ancestors_mutex;
     - 	unsigned int has_empty_no_slash:1;
     - 	unsigned int has_empty_with_slash:1;
     - };
     -@@ pathspec.h: pathspec_literal_find(const struct pathspec_literal_entry *table,
     - 	}
     - }
     - 
     -+static inline const struct pathspec_literal_entry *
     -+pathspec_literal_find_pair(const struct pathspec_literal_entry *table,
     -+			   uint32_t mask,
     -+			   const struct pathspec_item *items,
     -+			   uint32_t hash,
     +@@ pathspec.h: pathspec_literal_empty(const struct pathspec *ps);
     + const struct pathspec_literal_match *
     + pathspec_literal_find(const struct pathspec *ps, unsigned int hash,
     + 		      const char *key, size_t len);
     ++const struct pathspec_literal_match *
     ++pathspec_literal_find_pair(const struct pathspec *ps, unsigned int hash,
      +			   const char *a, size_t alen,
     -+			   const char *b, size_t blen)
     -+{
     -+	size_t total = alen + blen;
     -+	uint32_t slot = hash & mask;
     -+
     -+	for (;; slot = (slot + 1) & mask) {
     -+		const struct pathspec_literal_entry *e = &table[slot];
     -+		const char *m;
     -+
     -+		if (e->item_idx < 0)
     -+			return NULL;
     -+		if (e->hash != hash || e->key_len != total)
     -+			continue;
     -+		m = items[e->item_idx].match;
     -+		if ((!alen || !memcmp(m, a, alen)) &&
     -+		    (!blen || !memcmp(m + alen, b, blen)))
     -+			return e;
     -+	}
     -+}
     -+
     - void pathspec_build_literal_index(struct pathspec *pathspec);
     -+int pathspec_ensure_literal_ancestors(const struct pathspec *pathspec);
     ++			   const char *b, size_t blen);
     ++int pathspec_literal_has_ancestor(const struct pathspec *ps, unsigned int hash,
     ++				  const char *a, size_t alen,
     ++				  const char *b, size_t blen);
     + int pathspec_literal_next(const struct pathspec *ps, int item_idx);
       
       #define GUARD_PATHSPEC(ps, mask) \
     - 	do { \
      
       ## t/t6138-pathspec-literal-index.sh ##
     -@@ t/t6138-pathspec-literal-index.sh: test_expect_success 'rm --cached -r -n works with indexed literal pathspecs' '
     +@@ t/t6138-pathspec-literal-index.sh: test_expect_success 'add --pathspec-from-file, diff, status, and rm work with in
       	test_grep "rm .pad/01." actual
       '
       
     @@ t/t6138-pathspec-literal-index.sh: test_expect_success 'rm --cached -r -n works
      +	test_cmp expect actual
      +'
      +
     -+test_expect_success 'log handles indexed literal pathspecs for gitlinks and deep paths' '
     ++test_expect_success 'log and threaded grep handle indexed literal pathspecs' '
      +	git log --format=%s -- $PAD submod >actual &&
      +	test_write_lines submod init >expect &&
      +	test_cmp expect actual &&
      +
      +	git log --format=%s -- $PAD "$deep_file" >actual &&
      +	test_write_lines init >expect &&
     ++	test_cmp expect actual &&
     ++
     ++	orig_head=$(git rev-parse HEAD) &&
     ++	test_when_finished "git reset -q --hard $orig_head" &&
     ++	echo needle >foo/bar &&
     ++	git commit -q -m needle foo/bar &&
     ++	echo "HEAD:foo/bar:needle" >expect &&
     ++	git grep --threads=4 needle HEAD -- $PAD foo/bar >actual &&
      +	test_cmp expect actual
      +'
      +
       test_done
      
       ## tree-walk.c ##
     +@@
     + #include "tree-walk.h"
     + #include "dir.h"
     + #include "gettext.h"
     ++#include "hashmap.h"
     + #include "hex.h"
     + #include "object-file.h"
     + #include "odb.h"
      @@ tree-walk.c: static int match_wildcard_base(const struct pathspec_item *item,
       	return entry_interesting;
       }
     @@ tree-walk.c: static int match_wildcard_base(const struct pathspec_item *item,
      +					 const struct strbuf *base,
      +					 const struct pathspec *ps)
      +{
     -+	const struct pathspec_literal_index *idx = ps->literal_index;
     ++	const struct pathspec_literal_match *empty = pathspec_literal_empty(ps);
      +	const char *base_str = base->buf;
      +	size_t baselen = base->len;
     -+	uint32_t raw_hash = PATHSPEC_FNV_OFFSET;
     -+	uint32_t base_raw_hash = PATHSPEC_FNV_OFFSET;
     -+	size_t full_len, pos;
     ++	unsigned int hash = 0;
     ++	size_t hashed = 0;
      +	int is_dir = S_ISDIR(entry->mode);
      +	int is_gitlink = S_ISGITLINK(entry->mode);
      +
     -+	if (idx->has_empty_no_slash)
     -+		return all_entries_interesting;
     -+
     -+	if (idx->has_empty_with_slash) {
     -+		if (baselen > 0 && base_str[0] == '/')
     ++	if (empty) {
     ++		if (empty->no_slash_idx >= 0)
      +			return all_entries_interesting;
     -+		if (!baselen && pathlen > 0 && entry->path[0] == '/')
     -+			return entry_interesting;
     ++		if (empty->with_slash_idx >= 0) {
     ++			if (baselen > 0 && base_str[0] == '/')
     ++				return all_entries_interesting;
     ++			if (!baselen && pathlen > 0 && entry->path[0] == '/')
     ++				return entry_interesting;
     ++		}
      +	}
      +
     -+	/* Hash base once, checking each directory boundary for exact match. */
     -+	for (pos = 0; pos < baselen; pos++) {
     -+		unsigned char c = (unsigned char)base_str[pos];
     -+
     -+		if (c == '/' && pos > 0 &&
     -+		    pathspec_literal_len_possible((uint32_t)pos,
     -+						  idx->min_key_len,
     -+						  idx->max_key_len,
     -+						  idx->key_len_mask)) {
     -+			uint32_t h = pathspec_literal_hash_finalize(raw_hash);
     -+			if (pathspec_literal_find(idx->exact, idx->exact_mask,
     -+						  ps->items, h,
     -+						  base_str, (uint32_t)pos))
     ++	for (size_t pos = 0; pos < baselen; pos++) {
     ++		if (base_str[pos] == '/' && pos > 0) {
     ++			hash = hashed ? memhash_cont(hash, base_str + hashed,
     ++						     pos - hashed)
     ++				      : memhash(base_str, pos);
     ++			hashed = pos;
     ++			if (pathspec_literal_find(ps, hash, base_str, pos))
      +				return all_entries_interesting;
      +		}
     -+		if (pos == baselen - 1)
     -+			base_raw_hash = raw_hash;
     -+		raw_hash = pathspec_hash_step(raw_hash, c);
      +	}
      +
     -+	/*
     -+	 * If base itself is not an ancestor of any pathspec (and matched no
     -+	 * exact directory prefix above), nothing in this directory can match.
     -+	 */
      +	if (baselen > 0) {
     -+		uint32_t base_key_len = (uint32_t)(baselen - 1);
     -+		uint32_t base_hash;
     -+
     -+		if (!idx->ancestors ||
     -+		    !pathspec_literal_len_possible(base_key_len,
     -+						   idx->min_ancestor_len,
     -+						   idx->max_ancestor_len,
     -+						   idx->ancestor_len_mask))
     -+			return all_entries_not_interesting;
     -+		base_hash = pathspec_literal_hash_finalize(base_raw_hash);
     -+		if (!pathspec_literal_find(idx->ancestors, idx->ancestor_mask,
     -+					   ps->items, base_hash,
     -+					   base_str, base_key_len))
     ++		if (baselen == 1 ||
     ++		    !pathspec_literal_has_ancestor(ps, hash, base_str,
     ++						   baselen - 1, NULL, 0))
      +			return all_entries_not_interesting;
     ++		hash = memhash_cont(hash, base_str + hashed, baselen - hashed);
      +	}
      +
     -+	full_len = baselen + pathlen;
     -+	if (full_len > 0 && full_len <= UINT32_MAX) {
     -+		uint32_t full_hash = pathspec_literal_hash_finalize(
     -+			pathspec_hash_buf(raw_hash, entry->path, pathlen));
     -+		uint32_t key_len = (uint32_t)full_len;
     -+
     -+		if (pathspec_literal_len_possible(key_len,
     -+						  idx->min_key_len,
     -+						  idx->max_key_len,
     -+						  idx->key_len_mask)) {
     -+			const struct pathspec_literal_entry *e =
     -+				pathspec_literal_find_pair(idx->exact,
     -+							   idx->exact_mask,
     -+							   ps->items, full_hash,
     -+							   base_str, baselen,
     -+							   entry->path, pathlen);
     -+			if (e && ((e->flags & PATHSPEC_LITERAL_EXACT_NO_SLASH) ||
     -+				  ((is_dir || is_gitlink) &&
     -+				   (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))))
     -+				return entry_interesting;
     -+		}
     ++	if (baselen + pathlen > 0) {
     ++		unsigned int full_hash = baselen ?
     ++			memhash_cont(hash, entry->path, pathlen) :
     ++			memhash(entry->path, pathlen);
     ++		const struct pathspec_literal_match *m =
     ++			pathspec_literal_find_pair(ps, full_hash,
     ++						   base_str, baselen,
     ++						   entry->path, pathlen);
     ++
     ++		if (m && (m->no_slash_idx >= 0 ||
     ++			  ((is_dir || is_gitlink) && m->with_slash_idx >= 0)))
     ++			return entry_interesting;
      +
     -+		if (is_dir && idx->ancestors &&
     -+		    pathspec_literal_len_possible(key_len,
     -+						  idx->min_ancestor_len,
     -+						  idx->max_ancestor_len,
     -+						  idx->ancestor_len_mask) &&
     -+		    pathspec_literal_find_pair(idx->ancestors,
     -+					       idx->ancestor_mask,
     -+					       ps->items, full_hash,
     -+					       base_str, baselen,
     -+					       entry->path, pathlen))
     ++		if (is_dir &&
     ++		    pathspec_literal_has_ancestor(ps, full_hash,
     ++						  base_str, baselen,
     ++						  entry->path, pathlen))
      +			return entry_interesting;
      +	}
      +
     @@ tree-walk.c: static enum interesting do_match(struct index_state *istate,
       
       	pathlen = tree_entry_len(entry);
       
     -+	if (ps->literal_index && !exclude &&
     -+	    pathspec_ensure_literal_ancestors(ps))
     ++	if (ps->literal_index && !exclude)
      +		return do_match_literal(entry, pathlen, base, ps);
      +
       	for (i = ps->nr - 1; i >= 0; i--) {
 3:  62b8d8fc4e ! 4:  e6e1c7fdbb ls-tree, ls-files: reuse literal pathspec index
     @@ Commit message
      
          ls-tree clears has_wildcard after parse_pathspec(), so pathspecs
          containing metacharacters missed index construction, and
     -    show_recursive() still scanned ps->items linearly for every tree entry.
     -    Call pathspec_build_literal_index() after clearing has_wildcard and
     -    resolve show_recursive() in O(1) via the ancestor and exact tables
     -    (checking EXACT_WITH_SLASH to match the existing speclen > len rule).
     +    show_recursive() still scanned ps->items linearly for every tree
     +    entry.  Call pathspec_build_literal_index() after clearing
     +    has_wildcard and resolve show_recursive() in O(1) via
     +    pathspec_literal_has_ancestor() and pathspec_literal_find_pair()
     +    (checking with_slash_idx >= 0 to match the existing speclen > len
     +    rule).
      
          In ls-files -m/-d, allow the pre-lstat match_pathspec() filter when
     -    pathspec.literal_index is present instead of only when pathspec.nr == 1.
     +    pathspec.literal_index is present instead of only when
     +    pathspec.nr == 1.
      
          Signed-off-by: Silvio Ney <sneycampos@gmail.com>
      
     @@ builtin/ls-files.c: static void show_files(struct repository *repo, struct dir_s
       				    S_ISDIR(ce->ce_mode) ||
      
       ## builtin/ls-tree.c ##
     +@@
     + #include "config.h"
     + #include "environment.h"
     + #include "gettext.h"
     ++#include "hashmap.h"
     + #include "hex.h"
     + #include "object-name.h"
     + #include "odb.h"
      @@ builtin/ls-tree.c: static int show_recursive(struct ls_tree_options *options, const char *base,
       	if (!options->pathspec.nr)
       		return 0;
       
     -+	if (options->pathspec.literal_index &&
     -+	    pathspec_ensure_literal_ancestors(&options->pathspec)) {
     -+		const struct pathspec_literal_index *idx =
     -+			options->pathspec.literal_index;
     ++	if (options->pathspec.literal_index) {
      +		size_t len = strlen(pathname);
     -+		size_t total = baselen + len;
     -+		uint32_t raw_hash, final_hash, key_len;
     ++		unsigned int hash;
     ++		const struct pathspec_literal_match *m;
      +
     -+		if (!total || total > UINT32_MAX)
     ++		if (!baselen && !len)
      +			return 0;
     -+		key_len = (uint32_t)total;
     -+		raw_hash = pathspec_hash_buf(PATHSPEC_FNV_OFFSET, base, baselen);
     -+		raw_hash = pathspec_hash_buf(raw_hash, pathname, len);
     -+		final_hash = pathspec_literal_hash_finalize(raw_hash);
     -+
     -+		if (idx->ancestors &&
     -+		    pathspec_literal_len_possible(key_len,
     -+						  idx->min_ancestor_len,
     -+						  idx->max_ancestor_len,
     -+						  idx->ancestor_len_mask) &&
     -+		    pathspec_literal_find_pair(idx->ancestors,
     -+					       idx->ancestor_mask,
     -+					       options->pathspec.items,
     -+					       final_hash,
     -+					       base, baselen, pathname, len))
     ++		hash = baselen ? memhash_cont(memhash(base, baselen), pathname, len)
     ++			       : memhash(pathname, len);
     ++		if (pathspec_literal_has_ancestor(&options->pathspec, hash,
     ++						  base, baselen, pathname, len))
      +			return 1;
     -+
     -+		if (pathspec_literal_len_possible(key_len,
     -+						  idx->min_key_len,
     -+						  idx->max_key_len,
     -+						  idx->key_len_mask)) {
     -+			const struct pathspec_literal_entry *e =
     -+				pathspec_literal_find_pair(idx->exact,
     -+							   idx->exact_mask,
     -+							   options->pathspec.items,
     -+							   final_hash,
     -+							   base, baselen,
     -+							   pathname, len);
     -+			if (e && (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))
     -+				return 1;
     -+		}
     -+		return 0;
     ++		m = pathspec_literal_find_pair(&options->pathspec, hash,
     ++					       base, baselen, pathname, len);
     ++		return m && m->with_slash_idx >= 0;
      +	}
      +
       	for (i = 0; i < options->pathspec.nr; i++) {
     @@ builtin/ls-tree.c: int cmd_ls_tree(int argc,
       		die("not a tree object");
      
       ## t/t6138-pathspec-literal-index.sh ##
     -@@ t/t6138-pathspec-literal-index.sh: test_expect_success 'log handles indexed literal pathspecs for gitlinks and deep
     +@@ t/t6138-pathspec-literal-index.sh: test_expect_success 'log and threaded grep handle indexed literal pathspecs' '
       	test_cmp expect actual
       '
       

-- 
gitgitgadget
