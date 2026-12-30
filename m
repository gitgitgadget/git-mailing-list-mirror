Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654802;
	b=C4WptftkdA7Ba+sYF67MJ8AsIeQh6vwXiL9Oo8gkTKQJ60gA2CKhEkArPjFvamaudlbR
	 jlBju6WvQfrFXYCFrUaYvn6Le88emZhIjTxF6YZ5ByJaDbvF/F+B0JxyCmanxQAjESYHv
	 OOBfnSTJ6aTo2pel3KW4cRtLYkPFF0K8uNakYqDZuOLqkYJje1wdB8ZCWaIjd3Rw6Fz0G
	 7++Bq5i9fTf+RA2QHmNqG3Rt2bDwp7Nu8crGyl/40UWtV9ik7IZ8npVMXKjQPVM+qB/Kj
	 td6lwixdnhonvhjwKkUWDwClz6UtrgS+JPWXZSTbzc68pNskQYZA21sHfvkYECoAQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=GEm/LS74vjr+tO5qChmI7yXT95A2HiGREp01H5VkaUc=;
	b=fFDBH+iN1HfJWfPp14qE+V1xUTTT9dvha8KZvgzPJOUafodZuIBodESvfUpIQZQnRchf
	 x9IB7XE6teKlu3xKtuN0swntBo0Gc1KRkZk5Aqb7MoyLz+GMXso6VYBF/c2o2emgfFqT6
	 NJmjPK5SfYiWpkOFNxegr3bcdO68y0+RHOfg7pAlXdRdqSTWd8Y+fzp4ohvNMwLH+PKRl
	 gX9+5GQ1ThA2NQRkpMbI1QI21l/6sZ/Pb6NqzJPgvRB4RAdUBBWnb14zRagpDCOc/G51S
	 UAR8+aGY2l/lGvbqW/NhPesibVJDiO9sE0inS0b8TH8rf86fisBB5ViCLCfh0hhXnUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZqvOzbQ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB9F606A68F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 18:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB9F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZqvOzbQ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3506346a91.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 10:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654801; x=1799259601; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GEm/LS74vjr+tO5qChmI7yXT95A2HiGREp01H5VkaUc=;
        b=CZqvOzbQ86OxW8A7lF4qDLylbNgarhBWLLtDnMRVfc46lvSAKMpZwxUBVMdoci0w3v
         5U7r9hjbKCGGwlkiyu1dWHsnej/MXklAPIHCRGFwib/5oumKd7S9b+Mr58Bj13i9nlid
         qafYwixg8HlAQASC0lW7AQMDSFJb+wCmIpfh+OmT8mglTlTFwiXvE/pSyo+Oq2ut4R2Y
         Tmk8f1Wdx48g71abNO5aGCEwS3bnWQP+mrCvFfcdB85ylGw9q64HMphGS5vobZlcGUiR
         BKhe1YxZh9HOFVkMed1FbY2y6ezwk5BoVzY0qlDPu32rVMEXjGmvWcVnJeA5Vxs0LH9T
         FWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654801; x=1799259601;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEm/LS74vjr+tO5qChmI7yXT95A2HiGREp01H5VkaUc=;
        b=kfxxlm/qhyp/W6VVmJXEnjOATYwviTRfWhNCnO5v5DTX9FFZVqXbzH8yUJgukHHXiX
         0uwZWswA03ki/mmyRbtAvZgUj3AKj0QU8DPLKKil1voALAf3ebCl+YiR7kalWJz2CbrY
         1mUnGki86B4OJfL0/aAVSJ9MQegj2/Vxii7Fmo5Enia+CoABH7p4QiEvIkIPZwP24vTq
         bLa552IRciXufhQ1tYTKjMXidLyOTqfpl1hM+K97jML7GpufRK0RFo1i33pKjTA190E9
         jJNuAxxSshsC8aigiEdxZimjmOxVHe9VYfhLVbhK9eBmSsWgWNtLedgeEEKcDBgcAMpj
         wjYQ==
X-Gm-Message-State: AB4q+uH32a0b1HW48uF15Blj4fhApBW4Z0/y9AICShc7WS9eFWu+eTiP
	OT0+bCrPyyFhIAuuThHyJ4H3XILgaZvYY0kLlSoncd4orS2cu5doVhEvo0SIfw==
X-Gm-Gg: AZFdTZdjXmOp0ya1FvGmj2VQTDH7NcXsqGkdpOSVr9n3NVnKm4UlqFOdl39BG67lxHI
	JPgnqSY32WGSCk+zUMLF2apkEfvqJsIVxoCZlfRVPDom+Ksnv+xoPVwrioWpvO1ll4T2bJBZd+p
	0ZMjXHzUsku8visuZaz/rF+uoNUd3hlO+5khS8VsalA1WVkzxqacA7Yhhj9CSC3htmOx8pthG0s
	AH6pbgA2EKG6wxl1vHOx5ZiA+4R/xEj3GINgaBUjXKe9yKwrsvrWoA2bpsNXJiYZrsrSwYIro72
	WDFyIH559vzpKEEO0h3pcxIr7wW8QFncl3RsjmoEFK8iIT0xJDw6yqIEkk5+YXU1AWF81GPRnhU
	7+BjJDWApWCkVh6CBxe60RXKw0cuON1nrlxS6yWg50DbgvFAd0gsSEEX41uh6banohJHrAK+JvH
	tETDIenb3G0/04UNpU3pJFFJ11bKhRuh6uR0idchMNwe5KzcT0VZCP8BPFffFBWRcdetOc0wBTR
	th4CDKx0q/7N0vN3UyYM5yDi+4dSgf+DGFjpoSjrqIj/PupOvCA+QhrS6IY5a4InJjflrn8aoRZ
	zKYYne2x6aSst6fyouaFAjPLZaYqiO+lDpMVK3npUlZdD7aVATcApQ==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr21987372a91.67.1798654801331;
        Wed, 30 Dec 2026 10:20:01 -0800 (PST)
Received: from [127.0.0.1] ([20.120.164.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7718323a12.28.2026.12.30.10.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:20:00 -0800 (PST)
Message-Id: <e6e1c7fdbb9b1cf000a5b67b6e5ad48c5ac1ac18.1798654795.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
	<pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 18:19:55 +0000
Subject: [PATCH v2 4/4] ls-tree, ls-files: reuse literal pathspec index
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
show_recursive() still scanned ps->items linearly for every tree
entry.  Call pathspec_build_literal_index() after clearing
has_wildcard and resolve show_recursive() in O(1) via
pathspec_literal_has_ancestor() and pathspec_literal_find_pair()
(checking with_slash_idx >= 0 to match the existing speclen > len
rule).

In ls-files -m/-d, allow the pre-lstat match_pathspec() filter when
pathspec.literal_index is present instead of only when
pathspec.nr == 1.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 builtin/ls-files.c                |  8 +++---
 builtin/ls-tree.c                 | 19 +++++++++++++
 t/t6138-pathspec-literal-index.sh | 46 +++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+), 4 deletions(-)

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
index d25bbffcdd..149393d6f5 100644
--- a/builtin/ls-tree.c
+++ b/builtin/ls-tree.c
@@ -9,6 +9,7 @@
 #include "config.h"
 #include "environment.h"
 #include "gettext.h"
+#include "hashmap.h"
 #include "hex.h"
 #include "object-name.h"
 #include "odb.h"
@@ -69,6 +70,23 @@ static int show_recursive(struct ls_tree_options *options, const char *base,
 	if (!options->pathspec.nr)
 		return 0;
 
+	if (options->pathspec.literal_index) {
+		size_t len = strlen(pathname);
+		unsigned int hash;
+		const struct pathspec_literal_match *m;
+
+		if (!baselen && !len)
+			return 0;
+		hash = baselen ? memhash_cont(memhash(base, baselen), pathname, len)
+			       : memhash(pathname, len);
+		if (pathspec_literal_has_ancestor(&options->pathspec, hash,
+						  base, baselen, pathname, len))
+			return 1;
+		m = pathspec_literal_find_pair(&options->pathspec, hash,
+					       base, baselen, pathname, len);
+		return m && m->with_slash_idx >= 0;
+	}
+
 	for (i = 0; i < options->pathspec.nr; i++) {
 		const char *spec = options->pathspec.items[i].match;
 		size_t len, speclen;
@@ -427,6 +445,7 @@ int cmd_ls_tree(int argc,
 	for (i = 0; i < options.pathspec.nr; i++)
 		options.pathspec.items[i].nowildcard_len = options.pathspec.items[i].len;
 	options.pathspec.has_wildcard = 0;
+	pathspec_build_literal_index(&options.pathspec);
 	tree = repo_parse_tree_indirect(the_repository, &oid);
 	if (!tree)
 		die("not a tree object");
diff --git a/t/t6138-pathspec-literal-index.sh b/t/t6138-pathspec-literal-index.sh
index de7f1dedb4..86268bdab9 100755
--- a/t/t6138-pathspec-literal-index.sh
+++ b/t/t6138-pathspec-literal-index.sh
@@ -209,4 +209,50 @@ test_expect_success 'log and threaded grep handle indexed literal pathspecs' '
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
