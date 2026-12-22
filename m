Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963954;
	b=arrKszAhB/szGx86HSZsXYuIpg0eY5uzbbVk2In7+cx0E1gV5L2ca72A7QvztaVn9sbc
	 7SaEHmQazm9LKF+7B1lHrjRcWxKMnSbpva/AI6BDYj3VU24/IT8OTKCMpW333wQmstGPr
	 W0wPqIq1qptTFT/uuKVftUOmdrajuZ1gSxY4u1hjQtwjE4649zw4pyL45Ynx9CX+GF6Do
	 gYleWGAJps4q8m4+paV4naX0u224iv8kOQvgdxzx6xUjBhjTDD31YZjIGl4WRaugMociF
	 exBaV2goErfjOcr8xAg3Ij+xpuT1ecO7rrrG0azY4cvg/X9TZzem0zjVN3dNkXWVKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=Vb1u5/pjiI7NRQRW+Q1RYKZwRSM5vkyxuuUE+I1m5MY=;
	b=y7jRXR94RnjnHOct6CjlJSizta+CV71JsnNbLJJAyVp6m2MjjXfmTNJvUwbY+MlCZiNY
	 jbcUl4QF+Bvxy1i63mq1Qg2KUfIEt7TfpaMVpo5p52paW0av/RUSmAsJiuuwtZyCYmutA
	 NmCNZk7QVXsvnnZ5rixcyxQ3gP1DvnK1J/DN11le7EWKRIewjgB99Tyw1v4LSQbJJId0r
	 wADhWAltNgS7oneF1yDdZPwpdy8ipMEOTfamDmsWjVAdQobldnjAIs91HbGhxtVy93UUY
	 d9X12n4dkUllgRcXY8ZqsCsfXtkySRqJv9hhczm+qTxsRMq9fUDXSV5TONViCi5QS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuAsdjjX;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75296606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75296606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuAsdjjX
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso553412a91.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963954; x=1798568754; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vb1u5/pjiI7NRQRW+Q1RYKZwRSM5vkyxuuUE+I1m5MY=;
        b=JuAsdjjXvfrN/BGQr9x+aHQA+2TbNg8A0kH5jhmRoLUbt/YveAYZAs1DROZBEFEQQD
         hG+jEEZ4Sk0R2oApL/SPB+73OoF9Iu2kJ7lWjUAIrQUx4gHh1MnUCxwjnZ1aaZVM/cEO
         NUqYQkvbvhNmHBtqlWAKGJ2ZdUjoync9DCUaptfkaX4EQMj092C1oG7m1MtAkGiWPKI9
         JlIFmNSzKie/U+FuD+AEnRes9IZZAWTRtXaGYtNWF+IYXDAbYFirv678msRlhGL+vI0u
         bLV8yXTs7hb2kPCpKTKz0aODZyrIkVE131u93ZzcZACV/YFluIIQLpQwtE1UXzcHJ6gg
         bnhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963954; x=1798568754;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vb1u5/pjiI7NRQRW+Q1RYKZwRSM5vkyxuuUE+I1m5MY=;
        b=dMtUk8AFTNYnECmevpmC+GyHkbwp6LjizCakwh5pHsl5QoEQc3B7b23BQFvOilMeqk
         nZQzJ+Dmc92tx1KnlcWSDYgf5gI+9as9TmWeMugK23Rx2E+Fpx1A33Xg1He2OADp6/u/
         zcGB3rAc/6S4uzG1oVajlFI5C7apRqX9TooTNVJ2MOxok+UOM2W0bICupbRZFrGjXo+D
         B1whOlaG+iPsPZ6tpifH26yJToj4soWTBze3CABdsI/bXBV687s/V+D0Z35W8oSKODmF
         ZLbdw9X5sfQhE0Mdte+OyAFJH3uUauDWpY9+ZbbLS0b+YFY1aujM+ChxH7TW4Ird7kpP
         Rq0g==
X-Gm-Message-State: AB4q+uG/z/kQLh8siVvLy++j3btQjSMNMxvG+ADQ/I6iNVaJ/oi4WrLR
	aFYPnlNsK7VGjddQdiFoy34QLO28G4LLuwCUdZtOOHG7kfEKUTrciJDDqo69UA==
X-Gm-Gg: AZFdTZfCFy1+OTJ8skQEZVRgywtizBQTqa2TtznTxhrbSpsGSc6pgSdsnf176DYvQ29
	wCvdyUCd9q+XfaWzEq/qaCK0b2yI0wk3sY/hU7QvexTjwmgmxoU2pnhJiW6J509+uywRFMW5sht
	3sFeWazv1McxAYjy397maI5VGx2w1rn4mDLp8U6VgU9tbp4Bg94+PpMmj+RAwpD6ouffQp5RL5Z
	FXunnsAZ2U16emVdaEZc1b4hgEQAE6CVSQwOPKTOTfcnbwOsgsdXfdMbOhh/5k+BT+ZJpOrGBE+
	4ogM0kp8Sbroesm1CA4XaK9Qfi7t0mpOcH+Buv2n/0qdJfXH2HP0HoqZKJtoYc3rvPxQVlF3ES0
	M+cTicX8rYbORmh2vB1V6odvGho73qoOfmO8URFbKNGVD7uRz+aEHgIU/ASxg/rU4XBXUYvYilj
	3hV+vTy2KfyM1PEUhs6XhbVHzEJg1PZZgPP3lrPXGUlwqeUpqwNmAblAzJ+hOMmBMLpwca6NPgt
	cVu5d4et0P4xVhBzohUrUdihqJOsjE1va5FnEtL/mdCu6JaaGoSPpyRGY//vpFI7hkxAjg9zIUj
	BCdtNQfRTOg99CxILOYd0+tMN2C7IkR9x9mW7HDbFmmuLk38ZNSGPg==
X-Received: by 2002:a17:90b:2812:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3bbbb4a1e23mr2428740a91.48.1797963953637;
        Tue, 22 Dec 2026 10:25:53 -0800 (PST)
Received: from [127.0.0.1] ([52.157.32.204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm2325444a91.11.2026.12.22.10.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:25:53 -0800 (PST)
Message-Id: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 18:25:52 +0000
Subject: [PATCH] parallel-checkout: skip lstat() for files in newly created
 directories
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
Cc: Matheus Tavares <matheus.tavb@gmail.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>

From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Before queuing a file for parallel checkout, checkout_entry_ca() calls
lstat() to check whether something already exists at that path. During a
fresh checkout, most directories are created by Git itself, so these
lookups usually fail. For nodejs/node, this means about 48,000
unnecessary lookups out of roughly 52,000 files.

Keep track of directories created during checkout and skip the lookup
when queuing regular files inside them. Before doing so, verify that the
directory is still a directory and hasn't been replaced by a symlink.

This is safe because workers already use O_EXCL when creating files. If
a file exists, whether from another checkout entry or an external
process, the worker reports a collision. The entry is then retried
sequentially through the existing code, including its lstat() check.

The optimization only applies to files eligible for parallel checkout.
Symlinks, submodules, checkout-index --no-create, and checkouts using a
single worker continue through the original path.

For a `git worktree add` of nodejs/node, the results were:

- Windows NTFS with Defender, 8 workers: 17.5s to 14.2s (17% faster).
- Windows NTFS with Defender, 4 workers: 22.3s to 19.6s (14% faster).
- Windows Dev Drive: within noise.
- Linux ext4 under WSL2, 8 workers: 1.71s to 1.64s (about 5% faster).
  With 4 workers: 2.07s to 2.00s (about 3% faster).

On Linux, strace confirmed that the change eliminates 48,063 failed path
lookups without changing any other system calls. The single-worker
control showed no performance difference, as expected.

Add a test that creates two colliding entries in a newly created
directory, with one written sequentially and the other queued for
parallel checkout. It verifies that the worker detects the collision and
that the file is eventually written correctly.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
---
    parallel-checkout: skip lstat() for files in newly created directories

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2391%2Fazchohfi%2Fparallel-checkout-skip-lstat-new-dirs-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2391/azchohfi/parallel-checkout-skip-lstat-new-dirs-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2391

 entry.c                                 | 37 ++++++++++++++++++++++++-
 parallel-checkout.c                     | 28 +++++++++++++++++++
 parallel-checkout.h                     | 10 +++++++
 t/t2081-parallel-checkout-collisions.sh | 32 +++++++++++++++++++++
 4 files changed, 106 insertions(+), 1 deletion(-)

diff --git a/entry.c b/entry.c
index 03959a6c2d..3a1c9ba6e1 100644
--- a/entry.c
+++ b/entry.c
@@ -49,10 +49,13 @@ static void create_directories(const char *path, int path_len,
 		 */
 		if (mkdir(buf, 0777)) {
 			if (errno == EEXIST && state->force &&
-			    !unlink_or_warn(buf) && !mkdir(buf, 0777))
+			    !unlink_or_warn(buf) && !mkdir(buf, 0777)) {
+				parallel_checkout_add_new_dir(buf, len);
 				continue;
+			}
 			die_errno("cannot create directory at '%s'", buf);
 		}
+		parallel_checkout_add_new_dir(buf, len);
 	}
 	free(buf);
 }
@@ -439,6 +442,22 @@ static int check_path(const char *path, int len, struct stat *st, int skiplen)
 	return lstat(path, st);
 }
 
+/*
+ * Is the path in a directory that this checkout created, and that is still a
+ * directory? Then nothing but other entries of this checkout can be there.
+ */
+static int in_new_dir(const char *path, int len, const struct checkout *state)
+{
+	const char *slash = path + len;
+
+	while (path < slash && *slash != '/')
+		slash--;
+	if (slash - path <= state->base_dir_len)
+		return 0;
+	return parallel_checkout_is_new_dir(path, slash - path) &&
+	       has_dirs_only_path(path, slash - path, state->base_dir_len);
+}
+
 static void mark_colliding_entries(const struct checkout *state,
 				   struct cache_entry *ce, struct stat *st)
 {
@@ -510,6 +529,22 @@ int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
 	strbuf_add(&path, state->base_dir, state->base_dir_len);
 	strbuf_add(&path, ce->name, ce_namelen(ce));
 
+	/*
+	 * A file going into a directory that this checkout created can only
+	 * collide with another entry of this checkout. Queue it without the
+	 * lstat(): the worker opens it with O_EXCL, and a collision brings it
+	 * back here, after the queue is written, to take the path below.
+	 */
+	if (S_ISREG(ce->ce_mode) && !state->not_new &&
+	    in_new_dir(path.buf, path.len, state)) {
+		if (!ca) {
+			convert_attrs(state->istate, &ca_buf, ce->name);
+			ca = &ca_buf;
+		}
+		if (!enqueue_checkout(ce, ca, nr_checkouts))
+			return 0;
+	}
+
 	if (!check_path(path.buf, path.len, &st, state->base_dir_len)) {
 		const struct submodule *sub;
 		unsigned changed = ie_match_stat(state->istate, ce, &st,
diff --git a/parallel-checkout.c b/parallel-checkout.c
index a0dddfd0bf..54666c6197 100644
--- a/parallel-checkout.c
+++ b/parallel-checkout.c
@@ -13,6 +13,7 @@
 #include "read-cache-ll.h"
 #include "run-command.h"
 #include "sigchain.h"
+#include "strmap.h"
 #include "odb/streaming.h"
 #include "symlinks.h"
 #include "thread-utils.h"
@@ -29,6 +30,7 @@ struct parallel_checkout {
 	size_t nr, alloc;
 	struct progress *progress;
 	unsigned int *progress_cnt;
+	struct strset new_dirs; /* Directories created by this checkout. */
 };
 
 static struct parallel_checkout parallel_checkout;
@@ -72,6 +74,7 @@ void init_parallel_checkout(void)
 		BUG("parallel checkout already initialized");
 
 	parallel_checkout.status = PC_ACCEPTING_ENTRIES;
+	strset_init(&parallel_checkout.new_dirs);
 }
 
 static void finish_parallel_checkout(void)
@@ -80,6 +83,7 @@ static void finish_parallel_checkout(void)
 		BUG("cannot finish parallel checkout: not initialized yet");
 
 	free(parallel_checkout.items);
+	strset_clear(&parallel_checkout.new_dirs);
 	memset(&parallel_checkout, 0, sizeof(parallel_checkout));
 }
 
@@ -179,6 +183,30 @@ size_t pc_queue_size(void)
 	return parallel_checkout.nr;
 }
 
+void parallel_checkout_add_new_dir(const char *path, size_t len)
+{
+	struct strbuf dir = STRBUF_INIT;
+
+	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
+		return;
+	strbuf_add(&dir, path, len);
+	strset_add(&parallel_checkout.new_dirs, dir.buf);
+	strbuf_release(&dir);
+}
+
+int parallel_checkout_is_new_dir(const char *path, size_t len)
+{
+	struct strbuf dir = STRBUF_INIT;
+	int ret;
+
+	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
+		return 0;
+	strbuf_add(&dir, path, len);
+	ret = strset_contains(&parallel_checkout.new_dirs, dir.buf);
+	strbuf_release(&dir);
+	return ret;
+}
+
 static void advance_progress_meter(void)
 {
 	if (parallel_checkout.progress) {
diff --git a/parallel-checkout.h b/parallel-checkout.h
index c575284005..f4dbfe21e2 100644
--- a/parallel-checkout.h
+++ b/parallel-checkout.h
@@ -35,6 +35,16 @@ int enqueue_checkout(struct cache_entry *ce, struct conv_attrs *ca,
 		     int *checkout_counter);
 size_t pc_queue_size(void);
 
+/*
+ * While parallel checkout is accepting entries, remember that this checkout
+ * created the directory 'path' (of 'len' bytes), and ask whether it did.
+ * Only the files of this checkout can be in such a directory, and a worker
+ * that finds one of them in its way reports a collision, so the entries
+ * going there can be queued without checking for an existing file first.
+ */
+void parallel_checkout_add_new_dir(const char *path, size_t len);
+int parallel_checkout_is_new_dir(const char *path, size_t len);
+
 /*
  * Write all the queued entries, returning 0 on success. If the number of
  * entries is smaller than the specified threshold, the operation is performed
diff --git a/t/t2081-parallel-checkout-collisions.sh b/t/t2081-parallel-checkout-collisions.sh
index db45f5f30f..ab79105927 100755
--- a/t/t2081-parallel-checkout-collisions.sh
+++ b/t/t2081-parallel-checkout-collisions.sh
@@ -101,6 +101,38 @@ test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'do not follow symlinks collidi
 	test_path_is_missing e/x
 '
 
+test_expect_success CASE_INSENSITIVE_FS 'worker detects collision in a directory created by the checkout' '
+	test_config filter.logger.smudge "\"$TEST_ROOT/logger_script\" %f" &&
+	empty_oid=$(git hash-object -w --stdin </dev/null) &&
+	lower_oid=$(echo lower | git hash-object -w --stdin) &&
+
+	# "d/A" has a filter, so it is written right away, into the directory
+	# "d" that this checkout creates. "d/a" is queued without looking for
+	# a file at its path first, so it is the worker that must see that
+	# "d/A" is in the way.
+	#
+	attr_oid=$(echo "d/A filter=logger" | git hash-object -w --stdin) &&
+
+	cat >objs <<-EOF &&
+	100644 $attr_oid	.gitattributes
+	100644 $empty_oid	d/A
+	100644 $lower_oid	d/a
+	EOF
+	git rm -rf . &&
+	git update-index --index-info <objs &&
+
+	rm -rf d trace filter.log &&
+	GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
+		-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
+		checkout . &&
+
+	echo d/A >expected.log &&
+	test_cmp expected.log filter.log &&
+	test_grep "category.:.pcheckout.,.key.:.collision/basename.,.value.:.d/a.}" trace &&
+	echo lower >expect &&
+	test_cmp expect d/a
+'
+
 # The two following tests check that parallel checkout correctly reports
 # colliding entries on clone. The sequential code detects a collision by
 # calling lstat() before trying to open(O_CREAT) a file. (Note that this only

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
