Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255684;
	b=mSt1TfhNYLKyBqJ7DPFrB0ac32FNK0/7lYOuAKjTHJhpFqJofQ7gJfA07HCrB+9drYVo
	 Ew3KrzsTuTCXQeDUG6r7UsdVOtmo32fcmEKMeZDF1pccP1BvO93wN3unWj9j7pvpQeV02
	 bZPTSjH0lXQXlKQcZKLC7fapI3wm0Tz1cJ0D+Jc2SGpoD3tD/42PWS6koHD3HqF8BPDRi
	 aNjQBKn4JREyB/RjXIrqcTRalKokbv09o8o/nu/voTVSuLCZ9MMUcBOTC3OiUdAZfSMqI
	 UC0fdJZyx6i9VNbRpqOah2D3olu5pVZzOzehS0DGb3Jf9WQA36QaU+HuOceIF6BhKpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=2nfu5BpMSRwggqFwjpsD1CAP9A0PvOaK/5poFC0Yxf8=;
	b=QDXvCfZ2wOuRfcFq1RqLeMeKevUNQHsgSPdIEIZrKZKuPPjoR8ag5+ufSQCNBCVnOTbd
	 ccwEcLEHxcik4nY4KfUdCeBRRIp9MUcxjm/BOwsnMtJVZHS1Wq8T0YbS+ORv+0Sb1E+zq
	 OMST3fScp0svaraizda3jkcn+368jblPxraaKaGAvuv3KottDvZCTAa/n11HebpSVVbfl
	 2U2dMmIBTsACK6BhPldiyJTJf75GLLuK+fcTJAKBOHv3IykssbzAXWx1cq2feXulYmySl
	 1/+ESBvhLe//oZlwvP0rnLV1ClZTJze34jFx6lJ9MmgQLcC4WSrODSjIQBw+mxMaYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsT08S4s;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA68606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsT08S4s
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so4158686c88.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255683; x=1798860483; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2nfu5BpMSRwggqFwjpsD1CAP9A0PvOaK/5poFC0Yxf8=;
        b=WsT08S4ssIXxYP1OsEfZgLFDOmkFMGvttXXbTYdTGOx1x2J2UcrZ7qo//iEB9RvQGe
         cKBmB9kLKG7Z0S8WH1HLM9SZgY0QMaa+SkteAAiPzg65vPlrUEkivSPpGGDmHuHwKLJq
         0sCMpZ8wEdOqfo2VPafYoaSLkiJO4mMJiTdCJ4T5hrNsNWHVHrs3Cb4s5o4bMDsOkmeP
         CBDtTXoHc+zSrEegvcG0wdHBRfnMQR2waPTXMOCWiRVf2KTfyVNLhkXkIbM+EC7mHBiV
         JRW8N60BxNvNRnuZO8WAX2o4E9UszwR1nFYjE9T7CE/wCZrO9RmiSqhkZe8sSJApNz+X
         x7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255683; x=1798860483;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2nfu5BpMSRwggqFwjpsD1CAP9A0PvOaK/5poFC0Yxf8=;
        b=XUcTwaeW0upDHTyOMvmhlh1TIPy/I2ovsdgpJOoh1eXQ8eleebBH0FwCLaAf7wPucx
         nZPBNFs9Un0RWS2ocBfe08CLEFn0Wb7Sk6Zpc4DDi9D7banmTvnnwSWpVs1JMPDaxb9R
         G96+2jf3ICPTL+AbDndXjAFqalw8ef7knifcJ5PyZbsJNO/0v5NiH2a5S/P9m+WphJgw
         L2OAixh2u5OwAEHjw74qyTHy5npm2U75H5+b+D9a/mmcHhDROqxA7FvVLgJejA8WQnKR
         UrHYtI1TDIRxEFPZLBto7/B930PDtbPm83IvF+vMuIdht8U9JkxYkOp/nJ4QoiOLLdOL
         DVyw==
X-Gm-Message-State: AB4q+uEQMIta8aXHv6UWS9c4V0zM2h0zaIIRHC+FhbB11i1gju8uGF6f
	nL7yQgSZY139udlz2Qjt3HlrhCso+ZxrX9UYJtldneTz8tNVjxJGK2lu0hFO0Q==
X-Gm-Gg: AZFdTZemW9cYydxpOYCBRw2rkMyxf7WZTr6UwHQ9pz/UGSxZ43NDnuQLiKRZnh5ZIY8
	ktGm5htk5YQS4LHI8LyKqy+Q9ghclontqRfy8DJAU8ugdJqmaAN1x22Frw9D1ZVMGTX0bXIrIGA
	OozjxmWjkMCzy7xjEI7OUXqxtgD2ILrECoS5DHwcOHLQk/dWYb4TED+MAK5f2hIu9rv41LjoyPL
	2heSpwA0BZS+vYQ1z3oRdBsvLiivTJVaIrzhsKJE8fICf8RX3ltwtdvrkBRxB17kWiDKpTQSuC4
	M7gDek+QQmwa1ISjTBW4LX/XnA5MXe283yAUlAwubYnMV+jfBTlPx65lzx1LGwzpTe1VQynO7kX
	YliRpptmV2an7V+4UxYmwIo+OvYHi+CZZDVvelJqYa5ljPGgocpN6uv+/5XhIICswHlpc72U/p2
	5+4z1mAqOq5LdjUXS0moJyop4zNYX3Fjrbkw0ZXqAb0Xov/ysv9alt0Xf1Q+MSd9duV6IJVLvhK
	GwBj3kRTt4NAg7Xzzq5CB5b/iuhV4zNTKVOq+e5u6o2Qepyc6bb+r5WavgB7rAEEnX3PoQGE8R+
	aom/rhSQCZ0ab06/DpwqvNM43mJOr5IrzlN5egC/eng1Jpro0ZF9AqY=
X-Received: by 2002:a05:7022:b055:10b0:1c7:592a:5085 with SMTP id a92af1059eb24-1c9b7bc84aemr12441198c88.29.1798255682543;
        Fri, 25 Dec 2026 19:28:02 -0800 (PST)
Received: from [127.0.0.1] ([52.225.100.235])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm61200586c88.12.2026.12.25.19.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:02 -0800 (PST)
Message-Id: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:01 +0000
Subject: [PATCH] rm: avoid rereading trees for every path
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
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>,
    Sumit Kumar <sumitkanpur2005@gmail.com>

From: Sumit Kumar <sumitkanpur2005@gmail.com>

Unless --force is given, "git rm" compares each path with HEAD before
removing it. check_local_mod() does so with get_tree_entry(), which
starts from the root tree and reads and scans every tree on the way
again for each path. Removing many files from a large directory is
therefore quadratic in the size of that directory.

The paths are in index order, which is also the order of tree entries.
Keep the trees leading to the current path open and continue from the
last position, so that each tree is read and scanned only once. As
before, a path whose tree cannot be read counts as different from HEAD.
Add a test for that.

This was reported in [1], where keeping the trees open like this was
suggested as one way to fix it. Running "diff-index --cached" up front
was another, but it reports an unmerged path as changed even when our
side matches HEAD, which this check does not.

The new perf test, run on git.git (about 4,900 files), shows:

  Test                  before            after
  --------------------------------------------------------------
  3600.2: rm --cached   1.03(1.00+0.03)   0.03(0.02+0.02) -97.1%

[1] https://lore.kernel.org/git/xmqqbmkqa9vj.fsf@gitster.mtv.corp.google.com

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
    rm: avoid rereading trees for every path

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2397%2FSumit-Testings%2Frm-avoid-rereading-trees-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2397/Sumit-Testings/rm-avoid-rereading-trees-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2397

 builtin/rm.c       | 102 +++++++++++++++++++++++++++++++++++++++++----
 t/perf/p3600-rm.sh |  19 +++++++++
 t/t3600-rm.sh      |  18 ++++++++
 3 files changed, 131 insertions(+), 8 deletions(-)
 create mode 100755 t/perf/p3600-rm.sh

diff --git a/builtin/rm.c b/builtin/rm.c
index 081d0bc375..b3e438dd77 100644
--- a/builtin/rm.c
+++ b/builtin/rm.c
@@ -14,8 +14,10 @@
 #include "dir.h"
 #include "gettext.h"
 #include "hash.h"
+#include "tree.h"
 #include "tree-walk.h"
 #include "object-name.h"
+#include "odb.h"
 #include "parse-options.h"
 #include "read-cache.h"
 
@@ -97,15 +99,92 @@ static void submodules_absorb_gitdir_if_needed(void)
 	}
 }
 
+/*
+ * Looks up paths in HEAD. Paths must be asked for in index order, which is
+ * also the order of tree entries, so we only ever move forward in a tree.
+ * "level" holds the open trees from the root down to "prefix".
+ */
+struct head_level {
+	struct tree_desc desc;
+	void *buf;
+	size_t prefix_len;
+};
+
+struct head_walk {
+	struct head_level *level;
+	size_t nr, alloc;
+	struct strbuf prefix;
+};
+
+static int head_walk_push(struct head_walk *w, const struct object_id *oid)
+{
+	struct head_level *l;
+	size_t size;
+	void *buf = odb_read_object_peeled(the_repository->objects, oid,
+					   OBJ_TREE, &size, NULL);
+
+	if (!buf)
+		return -1;
+
+	ALLOC_GROW(w->level, w->nr + 1, w->alloc);
+	l = &w->level[w->nr++];
+	l->buf = buf;
+	init_tree_desc(&l->desc, oid, buf, size);
+	l->prefix_len = w->prefix.len;
+	return 0;
+}
+
+static void head_walk_pop(struct head_walk *w)
+{
+	free(w->level[--w->nr].buf);
+	if (w->nr)
+		strbuf_setlen(&w->prefix, w->level[w->nr - 1].prefix_len);
+}
+
+static int head_walk_find(struct head_walk *w, const char *name,
+			  struct object_id *oid, unsigned short *mode)
+{
+	while (w->nr > 1 && !starts_with(name, w->prefix.buf))
+		head_walk_pop(w);
+	if (!w->nr)
+		return -1;
+
+	for (;;) {
+		struct head_level *l = &w->level[w->nr - 1];
+		const char *base = name + l->prefix_len;
+		const char *slash = strchrnul(base, '/');
+		unsigned int want = *slash ? S_IFDIR : S_IFREG;
+		int cmp = -1;
+
+		/* A directory sorts as if its name ended with a slash. */
+		while (l->desc.size) {
+			const struct name_entry *e = &l->desc.entry;
+
+			cmp = base_name_compare(e->path, tree_entry_len(e),
+						e->mode, base, slash - base,
+						want);
+			if (cmp >= 0)
+				break;
+			update_tree_entry(&l->desc);
+		}
+		if (!l->desc.size || cmp)
+			return -1;
+
+		oidcpy(oid, &l->desc.entry.oid);
+		*mode = l->desc.entry.mode;
+		if (!*slash)
+			return 0;
+		strbuf_add(&w->prefix, base, slash - base + 1);
+		if (head_walk_push(w, oid)) {
+			strbuf_setlen(&w->prefix, l->prefix_len);
+			return -1;
+		}
+	}
+}
+
 static int check_local_mod(struct object_id *head, int index_only)
 {
-	/*
-	 * Items in list are already sorted in the cache order,
-	 * so we could do this a lot more efficiently by using
-	 * tree_desc based traversal if we wanted to, but I am
-	 * lazy, and who cares if removal of files is a tad
-	 * slower than the theoretical maximum speed?
-	 */
+	struct head_walk walk = { .prefix = STRBUF_INIT };
 	int i, no_head;
 	int errs = 0;
 	struct string_list files_staged = STRING_LIST_INIT_NODUP;
@@ -113,6 +192,8 @@ static int check_local_mod(struct object_id *head, int index_only)
 	struct string_list files_local = STRING_LIST_INIT_NODUP;
 
 	no_head = is_null_oid(head);
+	if (!no_head)
+		head_walk_push(&walk, head);
 	for (i = 0; i < list.nr; i++) {
 		struct stat st;
 		int pos;
@@ -188,7 +269,7 @@ static int check_local_mod(struct object_id *head, int index_only)
 		 * way as changed from the HEAD.
 		 */
 		if (no_head
-		     || get_tree_entry(the_repository, head, name, &oid, &mode)
+		     || head_walk_find(&walk, name, &oid, &mode)
 		     || ce->ce_mode != create_ce_mode(mode)
 		     || !oideq(&ce->oid, &oid))
 			staged_changes = 1;
@@ -212,6 +293,11 @@ static int check_local_mod(struct object_id *head, int index_only)
 				string_list_append(&files_local, name);
 		}
 	}
+	while (walk.nr)
+		head_walk_pop(&walk);
+	free(walk.level);
+	strbuf_release(&walk.prefix);
+
 	print_error_files(&files_staged,
 			  Q_("the following file has staged content different "
 			     "from both the\nfile and the HEAD:",
diff --git a/t/perf/p3600-rm.sh b/t/perf/p3600-rm.sh
new file mode 100755
index 0000000000..9d2c335149
--- /dev/null
+++ b/t/perf/p3600-rm.sh
@@ -0,0 +1,19 @@
+#!/bin/sh
+
+test_description='performance of git rm'
+. ./perf-lib.sh
+
+test_perf_default_repo
+test_checkout_worktree
+
+# The index was just written, so its entries look racy and every file would
+# be hashed. Make the index newer than the files to leave that out.
+test_expect_success 'avoid racy index entries' '
+	test-tool chmtime +60 .git/index
+'
+
+test_perf 'rm --cached, all files (dry run)' '
+	git rm -r -q --cached --dry-run .
+'
+
+test_done
diff --git a/t/t3600-rm.sh b/t/t3600-rm.sh
index a371ea690e..049172d6fd 100755
--- a/t/t3600-rm.sh
+++ b/t/t3600-rm.sh
@@ -900,4 +900,22 @@ test_expect_success 'rm empty string should fail' '
 	test_must_fail git rm -rf ""
 '
 
+test_expect_success 'rm --cached works when a tree in HEAD is missing' '
+	test_when_finished "rm -rf missing-tree" &&
+	git init missing-tree &&
+	(
+		cd missing-tree &&
+		mkdir dir &&
+		echo one >dir/one &&
+		echo two >two &&
+		git add . &&
+		git commit -m initial &&
+		tree=$(git rev-parse HEAD:dir) &&
+		rm .git/objects/$(test_oid_to_path $tree) &&
+		git rm -r --cached . &&
+		git ls-files >actual &&
+		test_must_be_empty actual
+	)
+'
+
 test_done

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
gitgitgadget
