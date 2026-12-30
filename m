Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629561;
	b=glDqaBLfZ68oQyn547899XSXS+wQLEx/GXIedOmIZq2afONCwoaILhiCKZ+uLyEfwtxc
	 bQEs1/H+F0Tyly/whgNFhuEc30BFralEEoOvb/gZg3k7dp8cVRLtBhJGqruZ8oU97ZK9q
	 qTRnoe/s5GOCoy9gJ6dsUpW3jqJamScY/1+GinPGSeWtYCxP7hdRkp6zbXg1vDMmH0fla
	 81xW4O2pbTzQTDDkQbY2DLV4CHFKTix+DoxoDnEYakhN0icQAei3Vk78xwOND5fC3JEX0
	 7XlrsisS7yn40akBLWYNeWey+pfk02PICr0PLVX+jF3ye2WKxPl8hhdJIBtIEMyDc9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=emNjebpSb2qP5S7l2PNIUiliKgu4ejjskQ8d3a716JY=;
	b=ogSCnRAfuH26Z5d7qARBQkYyGngPAX451oufvzG8FV4+LUiqsJtWb82LHI6OWOrWaGXL
	 uSKxooFcccUoPhso8fol+9kdxLKNARyHppx3/AEy2ENeXtrlwrsjLAsN/1dL31Maz2X//
	 HEsiYeGwVgW8RUhdzCJap5uK2wW/kf79mX9GRESPi9eUyIJWpORosGdzyVqQAmllBtOwO
	 8FY/nj+VEDkLF8ugrZzJgxFfN4YG3E8KzW6bdHih0VRDPS+dqEKxwH8wTRc2IEETO2U8U
	 Az+zK+UvnvW3ODPr5dIXYa61wRARmyc1XscbsU/H7Y09G2cEwjH5gMW6qGWikoM/u7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb4XnlEe;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96678606A68B
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 11:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96678606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb4XnlEe
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3676964b3a.3
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 03:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629560; x=1799234360; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=emNjebpSb2qP5S7l2PNIUiliKgu4ejjskQ8d3a716JY=;
        b=Mb4XnlEeySTncMaH1ojUQg82WTWIgSWCO3l6zaRApF3/wiZsPzFfzHT/qq9sfgx7mj
         OItld/3CRN47wl2plibJn+cDpdMb+zSSmCXvdfCQGt9a2VLHDo6gklGg8Wyc5rSPsvve
         Bfz+Uct/zixczEyu5gbQZjVFO769ZnddVgdqsj1Nhhf9Gzw0YyS/0HfACVvbUuu6mnsY
         8a3lZmJ+tHlFnCSxNTONlQrTgBt+Zsf3MVofWYG6rwVatWuMPotQBEZTcGL+MlgRKlWX
         u3rQPwV50ZDe8H12scE0WHlfuHTjXLJFyZkjOXhDrNDJHa9LIa8dL1/pGCTlpO6GZ+9a
         efIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629560; x=1799234360;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emNjebpSb2qP5S7l2PNIUiliKgu4ejjskQ8d3a716JY=;
        b=DzF9EnHR/WMwt+sIJEh2pVbxvdLfEPC9RivW/PU6aVQuzYUTH58coP0w9L9vbSHMno
         YJCvhEB2kpR5gxAgIgFxEik5sjGJLdM4syFCUy5Pih09QBZcekVb/RdYbl5w3JtgSOhd
         WlNJJzg6CyvEvTe9aaNZiYBh4mssJrSZTjhbSTQr5hrIM5cwI9jWqLEqW+nEvGrFxc9B
         WZdLTPrVQ/uHGtA19yS8qbx4aUX6jG7ly2FtiVsVSgKwjYA+2gzseP9ZRuW/nBlvzufD
         a/RScoMvrmqnqiVBOskT4RuML6FN1w6VR2ddnPvqOHzZP0k4VOvtF98gi8+dQRnSt7sr
         m7ig==
X-Gm-Message-State: AB4q+uHeQuuqwf9C0B2+75yJRVM4UVzcQ6YMI7B4fml/8qcu/53Z/hd0
	JjUPSwzQYsI/TeTmQ8Im2F8XnEVsEp+64izguLt0HuzZFoM9akdCLwjL+NNd8w==
X-Gm-Gg: AZFdTZf/pj5SRBoHLIkHwmx7l1grLAFShHHb6f9oRfiHVUaWEPmEAZKSv40Ray1aBCC
	RACagjOUhELDgfyxIvUlj+JbusvfAU4837v7fhqra6Lyj69TGqzBIQLmz0oMMNre0rtjq/2B9X3
	w7NX6QFIpgYo+4j2IB7GXejB9paSWYBpuZnjFqZG/oEvsoq7gKrxJ7+zESTg/d/suX2LnZR3gRz
	zWRFMDiar3H3WE6VNevx4ddFfge9aUuwFin5NrkewR3Py8UelgQr78wpZW37fTdC0is13RoDHNC
	ec6EQ0ov2EliWmzLBzSCnSv/OqArCjg+MwdMPtQSee+soDtXTenGSRBed+jX1bRmw3soIZWB/M8
	Ojg+bLM6YZ1Yxwbgh5zMMh1U8g4zox9Wm51myk4xeCw1FaEsTlEqTkatCOfBbvX58VzKmftlsBi
	4WHA0tphxCTNRASd0yH86Ygd7wRBbzrpmrwyzT15EB7GEPHB8INwJb/yMhgulrlc3VPOB+3C+N0
	Yn44zwlTlCceQLGI65LKzOI7mQ3L3qxGMC6htQi30FAcl81X0UMyK47V+n+EwYSoLVKJm/Uz054
	+r4u1QSY52L9Pxe+7hKQJXRREs2cFLnb+qPADoF07coDTUqRBiXJFw==
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr20330867a91.33.1798629559845;
        Wed, 30 Dec 2026 03:19:19 -0800 (PST)
Received: from [127.0.0.1] ([20.57.180.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm24943137b3a.26.2026.12.30.03.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:19:19 -0800 (PST)
Message-Id: <62b8d8fc4eefaa1f29dd0f7f4998ea95da9e439a.1798629555.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 11:19:15 +0000
Subject: [PATCH 3/3] ls-tree, ls-files: reuse literal pathspec index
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

ls-tree clears has_wildcard after parse_pathspec(), so pathspecs
containing metacharacters missed index construction, and
show_recursive() still scanned ps->items linearly for every tree entry.
Call pathspec_build_literal_index() after clearing has_wildcard and
resolve show_recursive() in O(1) via the ancestor and exact tables
(checking EXACT_WITH_SLASH to match the existing speclen > len rule).

In ls-files -m/-d, allow the pre-lstat match_pathspec() filter when
pathspec.literal_index is present instead of only when pathspec.nr == 1.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 builtin/ls-files.c                |  8 +++---
 builtin/ls-tree.c                 | 45 ++++++++++++++++++++++++++++++
 t/t6138-pathspec-literal-index.sh | 46 +++++++++++++++++++++++++++++++
 3 files changed, 95 insertions(+), 4 deletions(-)

diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index 1ef77b59d1..b057b6d4e3 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -454,11 +454,11 @@ static void show_files(struct repository *repo, struct dir_struct *dir)
 		if (ce_skip_worktree(ce))
 			continue;
 		/*
-		 * match_pathspec() is linear in pathspec.nr, so prefilter only
-		 * the single-pathspec case. Only entries shown by show_ce()
-		 * satisfy --error-unmatch.
+		 * match_pathspec() is linear in pathspec.nr without an index,
+		 * so prefilter only the single-pathspec or literal-indexed
+		 * cases. Only entries shown by show_ce() satisfy --error-unmatch.
 		 */
-		if (pathspec.nr == 1 &&
+		if ((pathspec.nr == 1 || pathspec.literal_index) &&
 		    !match_pathspec(repo->index, &pathspec, fullname.buf,
 				    fullname.len, max_prefix_len, NULL,
 				    S_ISDIR(ce->ce_mode) ||
diff --git a/builtin/ls-tree.c b/builtin/ls-tree.c
index d25bbffcdd..157d95013f 100644
--- a/builtin/ls-tree.c
+++ b/builtin/ls-tree.c
@@ -69,6 +69,50 @@ static int show_recursive(struct ls_tree_options *options, const char *base,
 	if (!options->pathspec.nr)
 		return 0;
 
+	if (options->pathspec.literal_index &&
+	    pathspec_ensure_literal_ancestors(&options->pathspec)) {
+		const struct pathspec_literal_index *idx =
+			options->pathspec.literal_index;
+		size_t len = strlen(pathname);
+		size_t total = baselen + len;
+		uint32_t raw_hash, final_hash, key_len;
+
+		if (!total || total > UINT32_MAX)
+			return 0;
+		key_len = (uint32_t)total;
+		raw_hash = pathspec_hash_buf(PATHSPEC_FNV_OFFSET, base, baselen);
+		raw_hash = pathspec_hash_buf(raw_hash, pathname, len);
+		final_hash = pathspec_literal_hash_finalize(raw_hash);
+
+		if (idx->ancestors &&
+		    pathspec_literal_len_possible(key_len,
+						  idx->min_ancestor_len,
+						  idx->max_ancestor_len,
+						  idx->ancestor_len_mask) &&
+		    pathspec_literal_find_pair(idx->ancestors,
+					       idx->ancestor_mask,
+					       options->pathspec.items,
+					       final_hash,
+					       base, baselen, pathname, len))
+			return 1;
+
+		if (pathspec_literal_len_possible(key_len,
+						  idx->min_key_len,
+						  idx->max_key_len,
+						  idx->key_len_mask)) {
+			const struct pathspec_literal_entry *e =
+				pathspec_literal_find_pair(idx->exact,
+							   idx->exact_mask,
+							   options->pathspec.items,
+							   final_hash,
+							   base, baselen,
+							   pathname, len);
+			if (e && (e->flags & PATHSPEC_LITERAL_EXACT_WITH_SLASH))
+				return 1;
+		}
+		return 0;
+	}
+
 	for (i = 0; i < options->pathspec.nr; i++) {
 		const char *spec = options->pathspec.items[i].match;
 		size_t len, speclen;
@@ -427,6 +471,7 @@ int cmd_ls_tree(int argc,
 	for (i = 0; i < options.pathspec.nr; i++)
 		options.pathspec.items[i].nowildcard_len = options.pathspec.items[i].len;
 	options.pathspec.has_wildcard = 0;
+	pathspec_build_literal_index(&options.pathspec);
 	tree = repo_parse_tree_indirect(the_repository, &oid);
 	if (!tree)
 		die("not a tree object");
diff --git a/t/t6138-pathspec-literal-index.sh b/t/t6138-pathspec-literal-index.sh
index ac5d12baba..5d8d96eea4 100755
--- a/t/t6138-pathspec-literal-index.sh
+++ b/t/t6138-pathspec-literal-index.sh
@@ -182,4 +182,50 @@ test_expect_success 'log handles indexed literal pathspecs for gitlinks and deep
 	test_cmp expect actual
 '
 
+test_expect_success 'ls-tree show_recursive handles trailing slash and literal brackets' '
+	mkdir -p "dir/[a]" &&
+	touch "dir/[a]/file.txt" &&
+	git add "dir/[a]/file.txt" &&
+	git commit -q -m brackets &&
+
+	git ls-tree -r --name-only HEAD -- $PAD "dir/[a]/file.txt" >actual &&
+	test_grep "^dir/\[a\]/file.txt$" actual &&
+	test_grep ! "^dir/a/file.txt$" actual &&
+
+	cat >expect <<-EOF &&
+	b/c
+	b/d
+	b/sub/e
+	b/sub/f
+	foo
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-tree --name-only HEAD -- $PAD b b/sub/ foo >actual &&
+	test_cmp expect actual &&
+
+	cat >expect <<-EOF &&
+	b
+	b/c
+	b/d
+	b/sub
+	b/sub/e
+	b/sub/f
+	foo
+	foo/bar
+	pad
+	$(printf "pad/%02d\n" $(test_seq 1 20))
+	EOF
+	git ls-tree -t --name-only HEAD -- $PAD b b/sub/ foo/bar >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'ls-files -m filters correctly with indexed literal pathspecs' '
+	echo changed >foo/bar &&
+	echo changed >a &&
+	echo foo/bar >expect &&
+	git ls-files -m -- $PAD foo/bar >actual &&
+	test_cmp expect actual &&
+	git checkout -- foo/bar a
+'
+
 test_done
-- 
gitgitgadget
