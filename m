Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522139;
	b=RT3JaID/WPm1zGyjPwWXD3YLNV2wLukgkgjAF7c5RmerUngM05+fRiv7UHSYy5QB+BFL
	 iWGdydyHab0u4BAuVdVe3JS6CD7a/awqGG+jXFs583cen+S4ccRiGoN6dxJIcXTTEyCoy
	 Qr8PuT8Vgq6QfZcKIJ60+HbLdFvPXLXuJAD6XSDDi69WMSE+HtFe7rFYVBKGN15T+c2GZ
	 pmN6cB+B70yE0+NGWLg77PWwMLwXkrGX+yR347HhPM4WU3BrE0NvBTd5hGy+hrvY7zwSQ
	 W9y06DIEpPERLajkM5BxArvUTvpJIIiMAAcjB5HJd29dKxCBD2OS0afEPnTcEE2QpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=0RwHPPtAfYGj2s6MQ8Cdaqymo4Wr376j9dvJSya9rCE=;
	b=RywuoNqfdG5yrYcTa5PWRL/BhYTTYajK9cPjncixqhPGLiwy0FrUOkCbZztRMD1bCZ7W
	 Hqi0UYfGUQZyHyD34Wha0jgRGG5Cwv9f2MHBtrK3V0UCtwC40I8sgk7ZCsmlnlx0+9Kz0
	 ivcOHXgDLSBWQ/Iswb7H4i9xGf1i1gVEpGXBqFGyd6qN1fNdrvjHJHzZ7229NmACuBQH9
	 GjkAZZMlg6o9JbVUqlrBWwNN0YKMl8cRBF+xgeGw01cfJFLN/eHHVH9JMncCc3u90taq2
	 ZD2rhWFABAClTPsFaEGV1FWcxYLq3F5AuAG9xWY9WE/TumTRmd5rHROiyHQx5HERjow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7JI56TS;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7B2606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 05:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7JI56TS
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so3521777a91.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 21:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798522137; x=1799126937; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0RwHPPtAfYGj2s6MQ8Cdaqymo4Wr376j9dvJSya9rCE=;
        b=J7JI56TSlda78Ek7uxP5X5oJ2ZCnY96tMuk0KFuQehIGuurq7lQ51lyS8M+kK2R51E
         DernrkOlmhJsjkuUi60XTPDXUJXtFhsOBWyRqkB0x7IBu0vlkEVaIXbjKQ3xGxzZzAPw
         qCOPH4nRu2w93CL5wX/mlD6THNj218fgl37DNwRQeDhOLFvrdtDVKiSPQV/+y2lHk+gp
         obskR36DKbHAihPVHiMEGyyHeWTZobhZMWot4ro/OXi4wR1o437D79RovwXSXRnOV5i5
         Bdu82OuTclTsJbFh4PC4Otv/caBsEtempM5zyyCVKZzibroZcOUcVrME5pz4qRMcyT5X
         Vs+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522137; x=1799126937;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RwHPPtAfYGj2s6MQ8Cdaqymo4Wr376j9dvJSya9rCE=;
        b=o58ZR2wz3639Ix4k0t/tMab6I2RpiI7UIcpfIHTXbtsIx7vYqtDIIfdh7ea3r/X2zo
         dcrBiecTwUwUomnadZPB7P0IfGTsIyt1V2aoKi0gu1rohIVqWwsfiwY3Rwk6s7YyBbbL
         a/uqZe4gCbL2erj2r5u8Lx7is+AciFLrlXYQ13NG2yZFPbvzvTIsfOymUbVx5Cm2+Uxf
         WZFglcZBSUt348IqB7r2HDuTDL/I2LQKGYWUXEbb8PXijDQhz29XG6Tzyv+D54FdaB3a
         jGTu7dXiwzGKzDYZzpUbpqoGZ6JAACsk2KKGHc2AyB01f02rBKO58ji/oyBenf0/UyC+
         GjuQ==
X-Gm-Message-State: AB4q+uEUBhukbIg+nydgY1olwNYsd56D2BMr3mif27C2uNag4YncEhrh
	9ib3CYLdyLA1bHL058nawldXdLq1bri4QpYyezMObAdNUkZlBtJdM6XJoqVtsA==
X-Gm-Gg: AZFdTZePbpSPG4SFwj6bVyERp80XGQDacuPcyqROWyJAmW/XPcUjkaR43u6QvJecfjF
	7gqmFBnx58i+lO4qusFylPBmn0Babc/xsnAC21PKwSH7RxcRAta/f0zBtLEx3h4DC56KEeAipw2
	dhJoIGt49z/KBKQ50ceRaNNZSfTzmSjc0HHX8lU9cIjiiXgVafqcZSj5CjKjSHC1/93skh2jGy9
	df3UTBX9oh5e4cFpVFYed2DbPQTnvw11AOhbDlE6TLqfBjfIxlrj37gD2O52E+qLvfaxH3KIbxj
	Pc6cvG0U32+3WBtUAlAje3vdoU2o8yUs86npy7kCDEa2Aw+YvE8epyLpgGyFN/ejThyutT2IsGS
	cPWt5M6/nMPpZ9dm/ZfaO2I4/1s0CmsHzy3OzuTO9Ha/2W4Mp8CzAyRUZchuPZPdOgdkSuhC7WH
	13ZEjSMY3JIGFqDhCgUSI1JsF0DZzav5d0WunYLSMA84+S35L0SKLJ44Z7ma8K2oNvN1jLiIJ7Q
	RUQLyp2ZhIAW9PAbzYQmdp0wpTPKyjX7hM0JNoNZDF7IL8YMFhIIBu1lNOfH9dVHOzlej+biQIf
	l7SpxE+TI1onvGLcjQdM6g57bniexVScc5V6Lj2QHYBtofK5t8rPvQ==
X-Received: by 2002:a17:90b:55c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3bbbaebaed5mr16466304a91.1.1798522137343;
        Mon, 28 Dec 2026 21:28:57 -0800 (PST)
Received: from [127.0.0.1] ([20.83.230.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm34150630a91.11.2026.12.28.21.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:28:56 -0800 (PST)
Message-Id: <pull.2391.v3.git.1798522136132.gitgitgadget@gmail.com>
In-Reply-To: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 05:28:56 +0000
Subject: [PATCH v3] parallel-checkout: skip lstat() for files in newly created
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
    Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>

From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Before queuing a file for parallel checkout, checkout_entry_ca() calls
check_path(), which verifies the leading directories and then calls
lstat() on the file to check whether something already exists there. A
directory that Git just created starts out empty, so for the files going
into it, the lstat() normally fails. For nodejs/node, this means about
48,000 unnecessary lookups out of roughly 52,000 files.

Keep track of directories created during checkout and skip the lookup
when queuing regular files inside them. Before doing so, verify that the
directory is still a directory and hasn't been replaced by a symlink.
Forget the tracked directories whenever a directory is removed.

A directory is only tracked when our own mkdir() succeeds, so this
doesn't depend on the checkout being a fresh one. Directories that
already exist continue through the original path.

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

Add three tests. The first creates two colliding entries in a newly
created directory, with one written sequentially and the other queued
for parallel checkout. The second lets a filter create a file that is in
the way of a queued entry, standing in for an external process. Both
verify that the worker detects the collision and that the file is
handled as before.

The third one replaces a newly created directory with a symlink, and
verifies that the next file for that directory is not written through
the symlink.

Assisted-by: GitHub Copilot (Claude Opus 5.5, Claude Opus 5.6)
Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
---
    parallel-checkout: skip lstat() for files in newly created directories
    
    Changes since v2:
    
     * Dropped the strbuf in parallel_checkout_add_new_dir(), since the path
       is already NUL-terminated.
     * The test with a file created by something else didn't start any
       workers, because only one file was eligible. Added another file, and
       both collision tests now check that two workers were started.
     * Added a test where a symlink replaces a new directory.
     * Replaced the Co-authored-by trailer with Assisted-by.
    
    Changes since v1:
    
     * Forget the tracked directories when a directory is removed, also in
       mingw_rmdir().
     * Moved the repeated enqueue code to a small function.
     * Use a static strbuf for the lookup.
     * Corrected the comments that said only entries of the same checkout
       can be in a new directory, and added a test for a file created by
       something else.
     * Fixed the collision test, which failed on case-insensitive
       filesystems with symlink support.
     * Reworded the commit message to answer the questions from the review.
    
    The timings were measured with v1. On Linux, v2 and v3 make the same
    number of lstat() calls as v1.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2391%2Fazchohfi%2Fparallel-checkout-skip-lstat-new-dirs-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2391/azchohfi/parallel-checkout-skip-lstat-new-dirs-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2391

Range-diff vs v2:

 1:  638a4f051a ! 1:  56441ccbf4 parallel-checkout: skip lstat() for files in newly created directories
     @@ Commit message
          lookups without changing any other system calls. The single-worker
          control showed no performance difference, as expected.
      
     -    Add two tests. The first creates two colliding entries in a newly
     +    Add three tests. The first creates two colliding entries in a newly
          created directory, with one written sequentially and the other queued
          for parallel checkout. The second lets a filter create a file that is in
          the way of a queued entry, standing in for an external process. Both
          verify that the worker detects the collision and that the file is
          handled as before.
      
     +    The third one replaces a newly created directory with a symlink, and
     +    verifies that the next file for that directory is not written through
     +    the symlink.
     +
     +    Assisted-by: GitHub Copilot (Claude Opus 5.5, Claude Opus 5.6)
          Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     -    Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
      
       ## compat/mingw.c ##
      @@
     @@ entry.c: static void create_directories(const char *path, int path_len,
       			if (errno == EEXIST && state->force &&
      -			    !unlink_or_warn(buf) && !mkdir(buf, 0777))
      +			    !unlink_or_warn(buf) && !mkdir(buf, 0777)) {
     -+				parallel_checkout_add_new_dir(buf, len);
     ++				parallel_checkout_add_new_dir(buf);
       				continue;
      +			}
       			die_errno("cannot create directory at '%s'", buf);
       		}
     -+		parallel_checkout_add_new_dir(buf, len);
     ++		parallel_checkout_add_new_dir(buf);
       	}
       	free(buf);
       }
     @@ parallel-checkout.c: size_t pc_queue_size(void)
       	return parallel_checkout.nr;
       }
       
     -+void parallel_checkout_add_new_dir(const char *path, size_t len)
     ++void parallel_checkout_add_new_dir(const char *path)
      +{
     -+	struct strbuf dir = STRBUF_INIT;
     -+
     -+	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
     -+		return;
     -+	strbuf_add(&dir, path, len);
     -+	strset_add(&parallel_checkout.new_dirs, dir.buf);
     -+	strbuf_release(&dir);
     ++	if (parallel_checkout.status == PC_ACCEPTING_ENTRIES)
     ++		strset_add(&parallel_checkout.new_dirs, path);
      +}
      +
      +int parallel_checkout_is_new_dir(const char *path, size_t len)
     @@ parallel-checkout.h: int enqueue_checkout(struct cache_entry *ce, struct conv_at
       
      +/*
      + * While parallel checkout is accepting entries, remember that this checkout
     -+ * created the directory 'path' (of 'len' bytes), and ask whether it did.
     ++ * created the directory 'path', and ask whether it created the one named by
     ++ * the first 'len' bytes of 'path'.
      + * Such a directory starts out empty, so the entries going there can be queued
      + * without checking for an existing file first. If something is in the way
      + * after all, the worker reports a collision and the entry is retried.
      + */
     -+void parallel_checkout_add_new_dir(const char *path, size_t len);
     ++void parallel_checkout_add_new_dir(const char *path);
      +int parallel_checkout_is_new_dir(const char *path, size_t len);
      +/* A directory was removed, so do not trust the remembered ones any more. */
      +void parallel_checkout_forget_new_dirs(void);
     @@ t/t2081-parallel-checkout-collisions.sh: test_expect_success SYMLINKS,CASE_INSEN
      +
      +		echo d/A >expected.log &&
      +		test_cmp expected.log filter.log &&
     ++		test_workers_in_event_trace 2 trace &&
      +		test_grep "category.:.pcheckout.,.key.:.collision/basename.,.value.:.d/a.}" trace &&
      +		echo lower >expect &&
      +		test_cmp expect d/a
     @@ t/t2081-parallel-checkout-collisions.sh: test_expect_success SYMLINKS,CASE_INSEN
      +		mkdir d &&
      +		echo a >d/a &&
      +		echo b >d/b &&
     ++		echo c >d/c &&
      +		echo "d/a filter=drop" >.gitattributes &&
      +		git add . &&
      +		git commit -m files &&
      +
      +		# "d/a" is written right away because of its filter, which
      +		# stands in for another process that creates "d/b" before
     -+		# the worker does.
     ++		# the worker does. "d/c" is there to have work for two workers.
      +		#
      +		write_script drop.sh <<-\EOF &&
      +		cat && echo foreign >d/b
     @@ t/t2081-parallel-checkout-collisions.sh: test_expect_success SYMLINKS,CASE_INSEN
      +
      +		rm -rf d &&
      +		GIT_TRACE2_EVENT="$(pwd)/trace" git checkout-index -a -f &&
     ++		test_workers_in_event_trace 2 trace &&
      +		test_grep "collision/basename.*d/b" trace &&
      +		echo b >expect &&
      +		test_cmp expect d/b &&
      +
     -+		rm -rf d &&
     -+		test_must_fail git checkout-index -a 2>err &&
     ++		rm -rf d trace &&
     ++		test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace" \
     ++			git checkout-index -a 2>err &&
     ++		test_workers_in_event_trace 2 trace &&
      +		test_grep "d/b already exists, no checkout" err &&
      +		echo foreign >expect &&
      +		test_cmp expect d/b
      +	)
      +'
     ++
     ++test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'new directory is not trusted after a symlink replaced it' '
     ++	test_when_finished "rm -rf replaced" &&
     ++	git init replaced &&
     ++	(
     ++		cd replaced &&
     ++		empty_oid=$(git hash-object -w --stdin </dev/null) &&
     ++		symlink_oid=$(printf target | git hash-object -w --stdin) &&
     ++		mkdir target &&
     ++
     ++		cat >objs <<-EOF &&
     ++		100644 $empty_oid	D/x
     ++		100644 $empty_oid	D/y
     ++		120000 $symlink_oid	d
     ++		EOF
     ++		git update-index --index-info <objs &&
     ++
     ++		# "D/x" creates the directory "D", which the symlink "d" then
     ++		# replaces. "D/y" must not be queued as if "D" were still there.
     ++		#
     ++		GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
     ++			-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
     ++			checkout-index -f D/x d D/y &&
     ++
     ++		test_workers_in_event_trace 2 trace &&
     ++		test_grep ! "collision/" trace &&
     ++		test_path_is_file D/x &&
     ++		test_path_is_file D/y &&
     ++		test_path_is_missing target/x &&
     ++		test_path_is_missing target/y
     ++	)
     ++'
      +
       # The two following tests check that parallel checkout correctly reports
       # colliding entries on clone. The sequential code detects a collision by


 compat/mingw.c                          |   2 +
 entry.c                                 |  55 ++++++++++--
 parallel-checkout.c                     |  27 ++++++
 parallel-checkout.h                     |  13 +++
 symlinks.c                              |   5 +-
 t/t2081-parallel-checkout-collisions.sh | 109 ++++++++++++++++++++++++
 6 files changed, 203 insertions(+), 8 deletions(-)

diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..c36839cd24 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -9,6 +9,7 @@
 #include "environment.h"
 #include "repository.h"
 #include "gettext.h"
+#include "parallel-checkout.h"
 #include "run-command.h"
 #include "strbuf.h"
 #include "symlinks.h"
@@ -602,6 +603,7 @@ int mingw_rmdir(const char *pathname)
 	do {
 		if (!_wrmdir(wpathname)) {
 			invalidate_lstat_cache();
+			parallel_checkout_forget_new_dirs();
 			return 0;
 		}
 		if (!is_file_in_use_error(GetLastError()))
diff --git a/entry.c b/entry.c
index 03959a6c2d..51252dd1f3 100644
--- a/entry.c
+++ b/entry.c
@@ -49,10 +49,13 @@ static void create_directories(const char *path, int path_len,
 		 */
 		if (mkdir(buf, 0777)) {
 			if (errno == EEXIST && state->force &&
-			    !unlink_or_warn(buf) && !mkdir(buf, 0777))
+			    !unlink_or_warn(buf) && !mkdir(buf, 0777)) {
+				parallel_checkout_add_new_dir(buf);
 				continue;
+			}
 			die_errno("cannot create directory at '%s'", buf);
 		}
+		parallel_checkout_add_new_dir(buf);
 	}
 	free(buf);
 }
@@ -439,6 +442,22 @@ static int check_path(const char *path, int len, struct stat *st, int skiplen)
 	return lstat(path, st);
 }
 
+/*
+ * Is the path in a directory that this checkout created, and that is still a
+ * directory? Then there is normally nothing at the path yet.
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
@@ -479,6 +498,21 @@ static void mark_colliding_entries(const struct checkout *state,
 	}
 }
 
+/*
+ * Try to queue the entry for parallel checkout. Loads the attributes of a
+ * regular file into 'ca_buf', and points '*ca' to them, if '*ca' is NULL.
+ */
+static int try_enqueue_checkout(struct cache_entry *ce, struct conv_attrs **ca,
+				struct conv_attrs *ca_buf,
+				const struct checkout *state, int *nr_checkouts)
+{
+	if (S_ISREG(ce->ce_mode) && !*ca) {
+		convert_attrs(state->istate, ca_buf, ce->name);
+		*ca = ca_buf;
+	}
+	return enqueue_checkout(ce, *ca, nr_checkouts);
+}
+
 int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
 		      const struct checkout *state, char *topath,
 		      int *nr_checkouts)
@@ -510,6 +544,18 @@ int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
 	strbuf_add(&path, state->base_dir, state->base_dir_len);
 	strbuf_add(&path, ce->name, ce_namelen(ce));
 
+	/*
+	 * There is normally nothing in the way of a file going into a directory
+	 * that this checkout created. Queue it without the lstat(): the worker
+	 * opens it with O_EXCL, and if another entry or another process did put
+	 * something there, the collision brings it back here, after the queue
+	 * is written, to take the path below.
+	 */
+	if (S_ISREG(ce->ce_mode) && !state->not_new &&
+	    in_new_dir(path.buf, path.len, state) &&
+	    !try_enqueue_checkout(ce, &ca, &ca_buf, state, nr_checkouts))
+		return 0;
+
 	if (!check_path(path.buf, path.len, &st, state->base_dir_len)) {
 		const struct submodule *sub;
 		unsigned changed = ie_match_stat(state->istate, ce, &st,
@@ -581,12 +627,7 @@ int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
 
 	create_directories(path.buf, path.len, state);
 
-	if (S_ISREG(ce->ce_mode) && !ca) {
-		convert_attrs(state->istate, &ca_buf, ce->name);
-		ca = &ca_buf;
-	}
-
-	if (!enqueue_checkout(ce, ca, nr_checkouts))
+	if (!try_enqueue_checkout(ce, &ca, &ca_buf, state, nr_checkouts))
 		return 0;
 
 	return write_entry(ce, path.buf, ca, state, 0, nr_checkouts);
diff --git a/parallel-checkout.c b/parallel-checkout.c
index a0dddfd0bf..a3daf0f376 100644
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
 
@@ -179,6 +183,29 @@ size_t pc_queue_size(void)
 	return parallel_checkout.nr;
 }
 
+void parallel_checkout_add_new_dir(const char *path)
+{
+	if (parallel_checkout.status == PC_ACCEPTING_ENTRIES)
+		strset_add(&parallel_checkout.new_dirs, path);
+}
+
+int parallel_checkout_is_new_dir(const char *path, size_t len)
+{
+	static struct strbuf dir = STRBUF_INIT;
+
+	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
+		return 0;
+	strbuf_reset(&dir);
+	strbuf_add(&dir, path, len);
+	return strset_contains(&parallel_checkout.new_dirs, dir.buf);
+}
+
+void parallel_checkout_forget_new_dirs(void)
+{
+	if (parallel_checkout.status == PC_ACCEPTING_ENTRIES)
+		strset_partial_clear(&parallel_checkout.new_dirs);
+}
+
 static void advance_progress_meter(void)
 {
 	if (parallel_checkout.progress) {
diff --git a/parallel-checkout.h b/parallel-checkout.h
index c575284005..69a1c05e1a 100644
--- a/parallel-checkout.h
+++ b/parallel-checkout.h
@@ -35,6 +35,19 @@ int enqueue_checkout(struct cache_entry *ce, struct conv_attrs *ca,
 		     int *checkout_counter);
 size_t pc_queue_size(void);
 
+/*
+ * While parallel checkout is accepting entries, remember that this checkout
+ * created the directory 'path', and ask whether it created the one named by
+ * the first 'len' bytes of 'path'.
+ * Such a directory starts out empty, so the entries going there can be queued
+ * without checking for an existing file first. If something is in the way
+ * after all, the worker reports a collision and the entry is retried.
+ */
+void parallel_checkout_add_new_dir(const char *path);
+int parallel_checkout_is_new_dir(const char *path, size_t len);
+/* A directory was removed, so do not trust the remembered ones any more. */
+void parallel_checkout_forget_new_dirs(void);
+
 /*
  * Write all the queued entries, returning 0 on success. If the number of
  * entries is smaller than the specified threshold, the operation is performed
diff --git a/symlinks.c b/symlinks.c
index 9e01ab3bc8..b9015d36d8 100644
--- a/symlinks.c
+++ b/symlinks.c
@@ -2,6 +2,7 @@
 
 #include "git-compat-util.h"
 #include "gettext.h"
+#include "parallel-checkout.h"
 #include "setup.h"
 #include "symlinks.h"
 
@@ -346,8 +347,10 @@ int lstat_cache_aware_rmdir(const char *path)
 	/* Any change in this function must be made also in `mingw_rmdir()` */
 	int ret = rmdir(path);
 
-	if (!ret)
+	if (!ret) {
 		invalidate_lstat_cache();
+		parallel_checkout_forget_new_dirs();
+	}
 
 	return ret;
 }
diff --git a/t/t2081-parallel-checkout-collisions.sh b/t/t2081-parallel-checkout-collisions.sh
index db45f5f30f..507bcaed86 100755
--- a/t/t2081-parallel-checkout-collisions.sh
+++ b/t/t2081-parallel-checkout-collisions.sh
@@ -101,6 +101,115 @@ test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'do not follow symlinks collidi
 	test_path_is_missing e/x
 '
 
+test_expect_success CASE_INSENSITIVE_FS 'worker detects collision in a directory created by the checkout' '
+	test_when_finished "rm -rf new-dir" &&
+	git init new-dir &&
+	(
+		cd new-dir &&
+		git config filter.logger.smudge "\"$TEST_ROOT/logger_script\" %f" &&
+		empty_oid=$(git hash-object -w --stdin </dev/null) &&
+		lower_oid=$(echo lower | git hash-object -w --stdin) &&
+
+		# "d/A" has a filter, so it is written right away, into the
+		# directory "d" that this checkout creates. "d/a" is queued
+		# without looking for a file at its path first, so it is the
+		# worker that must see that "d/A" is in the way.
+		#
+		attr_oid=$(echo "d/A filter=logger" | git hash-object -w --stdin) &&
+
+		cat >objs <<-EOF &&
+		100644 $attr_oid	.gitattributes
+		100644 $empty_oid	d/A
+		100644 $lower_oid	d/a
+		EOF
+		git update-index --index-info <objs &&
+
+		GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
+			-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
+			checkout . &&
+
+		echo d/A >expected.log &&
+		test_cmp expected.log filter.log &&
+		test_workers_in_event_trace 2 trace &&
+		test_grep "category.:.pcheckout.,.key.:.collision/basename.,.value.:.d/a.}" trace &&
+		echo lower >expect &&
+		test_cmp expect d/a
+	)
+'
+
+test_expect_success 'worker detects a foreign file in a directory created by the checkout' '
+	test_when_finished "rm -rf foreign" &&
+	git init foreign &&
+	(
+		cd foreign &&
+		mkdir d &&
+		echo a >d/a &&
+		echo b >d/b &&
+		echo c >d/c &&
+		echo "d/a filter=drop" >.gitattributes &&
+		git add . &&
+		git commit -m files &&
+
+		# "d/a" is written right away because of its filter, which
+		# stands in for another process that creates "d/b" before
+		# the worker does. "d/c" is there to have work for two workers.
+		#
+		write_script drop.sh <<-\EOF &&
+		cat && echo foreign >d/b
+		EOF
+		git config filter.drop.smudge "./drop.sh" &&
+		git config checkout.workers 2 &&
+		git config checkout.thresholdForParallelism 0 &&
+
+		rm -rf d &&
+		GIT_TRACE2_EVENT="$(pwd)/trace" git checkout-index -a -f &&
+		test_workers_in_event_trace 2 trace &&
+		test_grep "collision/basename.*d/b" trace &&
+		echo b >expect &&
+		test_cmp expect d/b &&
+
+		rm -rf d trace &&
+		test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace" \
+			git checkout-index -a 2>err &&
+		test_workers_in_event_trace 2 trace &&
+		test_grep "d/b already exists, no checkout" err &&
+		echo foreign >expect &&
+		test_cmp expect d/b
+	)
+'
+
+test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'new directory is not trusted after a symlink replaced it' '
+	test_when_finished "rm -rf replaced" &&
+	git init replaced &&
+	(
+		cd replaced &&
+		empty_oid=$(git hash-object -w --stdin </dev/null) &&
+		symlink_oid=$(printf target | git hash-object -w --stdin) &&
+		mkdir target &&
+
+		cat >objs <<-EOF &&
+		100644 $empty_oid	D/x
+		100644 $empty_oid	D/y
+		120000 $symlink_oid	d
+		EOF
+		git update-index --index-info <objs &&
+
+		# "D/x" creates the directory "D", which the symlink "d" then
+		# replaces. "D/y" must not be queued as if "D" were still there.
+		#
+		GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
+			-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
+			checkout-index -f D/x d D/y &&
+
+		test_workers_in_event_trace 2 trace &&
+		test_grep ! "collision/" trace &&
+		test_path_is_file D/x &&
+		test_path_is_file D/y &&
+		test_path_is_missing target/x &&
+		test_path_is_missing target/y
+	)
+'
+
 # The two following tests check that parallel checkout correctly reports
 # colliding entries on clone. The sequential code detects a collision by
 # calling lstat() before trying to open(O_CREAT) a file. (Note that this only

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
