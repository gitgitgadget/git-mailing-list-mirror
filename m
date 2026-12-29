Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503527;
	b=UE1lw499wdQaWUjrNm0RzqVMHXFknvOKWDvm/XF12IlpiFX3i58A+ENkXA4JFYe8SOfa
	 vOIyc9/uhObMC5hv7/fbNnLoXVa0u0OOSavoKjkY6PvfmHpZgzY/mDYBwNmmFF6VNKEk8
	 TQBCjxBjktwgERvx48cAaDV2u1Hw5FJeL7VZCxfqEk9+NYgZLzhl1iAo+dMD4Hoj/5Yce
	 uL8czSCgB/0mBXGpiNlZiQiB1o1++xj4URvDqcEZ179zTZSl6P+FkRMODAdtIFal1wlLl
	 4OWyX+a6uM65faCO7yCHwMb/h/Dnw01hUNVXSEZmgUCV3fofcEZvx/Tk6E0aoi5kMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=OUwraX32HRYM4Mo5YYssKQ4u7hg9xNHbI8G1JdBE0Fo=;
	b=TIS/kAajJ1jiph9ze4sFJ8bBCsnKdd1mCpuPJCtK8BLj58PNVTJkd8HWblhd41PToSMY
	 XrXXxkQY8qZuz9c1jJavqMwqvR3L3Fpg4abQYJjuM/2Ve4Lgt9UnuMYCJd/ziamT4XKXz
	 klI8DPpVj2oYRNawuO9hw3ip/JRZwxb45tfgXTI6MT5pFkKLNDIPwn5yLJhk9i9IsMl1v
	 cbjgwew03eNH+SDJqJ3LAHjSshSB8qh2Q8/2abn+x3LwuoLPgdd3JhNVtLAtKVNPQ917T
	 cuP4ZR4xPjHrXsfT7lVTwscFjzgRoGccwcD9frj7b7sD03f5DlBuLSPxIVfID6jzu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3r9Wrgw;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38743606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 00:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38743606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3r9Wrgw
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952e66f8555so706989585a.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 16:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503525; x=1799108325; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OUwraX32HRYM4Mo5YYssKQ4u7hg9xNHbI8G1JdBE0Fo=;
        b=e3r9Wrgwt4u9QS8gFsV47SnJ3MZzdENcGIvh+/IIjfa8nOolEryuuKnNMFYtDgkx59
         gz1Zcle4YI00Pk3f5V2nhzddBHUrg7qE5pfcBbjYoPRk24zK/OhGHnrORQhH5anAWxnU
         CdyZTfGWjsNMkUvmLVp4/7B7kiIAuM88NEa+ndDwzAMsHBlVHwecaYFIpLnTcnindB4K
         3qhaGftsnBrSfC4COg8Jue0saGdeukiSc0W7Fu7ZRNo0PZgcLiuXddKlF8oW0AUShTkX
         j6BEUBFTMi2R14ouyHQCx0eOWy0A9Cyvk/vo96wnLsxh4XLrmajJMRE2LoW+Y/fJciMs
         01GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503525; x=1799108325;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUwraX32HRYM4Mo5YYssKQ4u7hg9xNHbI8G1JdBE0Fo=;
        b=zHWKLRcJ4Qkju3Ll/auveEMeGjxbV+IuYei+Rsw5NRIIcEGiTLbMEnelaqZubc2d2Q
         x8XCYRA88Mpx0LiIXXIcjQee5Tokn2CNPbM/yMBBcw2zaATLtLAiArsUrh5ocZkF50pG
         SHpDQEv6Ax9Te97K/bquX3p/Kr3VqBLhxyFji1xLm9187TZTzs2SVIWOXAnXHxjOS5Oo
         nsZbP53f9UqrJ07EYrLSg98utIwGlTlxR7SeAO/CTcMpHBmKHtQm7TWrsh//nbVB6esy
         M7oWeEDbbFx3/brNCEFvyCISSddqLQPtvz0wYMU/GqjifUYBrygmRZ6Rsn4l9x0ZDyO5
         TmLQ==
X-Gm-Message-State: AB4q+uEtiDE/wVkTE3BjCBetopCc8E3q832TvBz2b8ccCkKJUWUf9T58
	hjQMfr2dHppNJZQhUr+ZrKqKHreWTNVl9fPZ7F2B7kKZ48a8Z9X+Z1uQHZL9Dw==
X-Gm-Gg: AZFdTZcCQRIFZKO1+xm6ui34O7KgDkuhy+g5Z74moZPnvvgGeCKc8Nq0WTWDBRJfDcD
	qA5J1zyJ4FC8L7292L0rrqTC3gTVV8VTrptZ5h3KS+SWH/HesUldeMyO2sjvFQWdDR2iIgDSXI4
	yqcplL+opQ7pEx0XE1DQixeUd1iTgNjY4v0r5JxWrb7utj4Z0WzAS4bgCPeKXjK87Ag2LtA9Gkv
	HJKJTCHaKdJ5UzNSRGEG/iHZsOp21P1B6FdI675xmzn0ogZov4RFswyY/X8FpLRb/DSUT1CN125
	2ONY0jsPfpuXhbyRuu026fl57T4hC7O3ba2MeYCTBnfwS16Myb8NzaY/cub1ls5ma7lf1EV4VrX
	EjAyAAjRr7ysl+t2zVu1O1ULpXq736p3RsMSS2TffA7aXigpFWdXXhFKJGUPk0AOjrxpvTWmFYb
	oF1HdHTXAm7+sfuTtEUV7ESkdhww+P+wOQGitkkSq4Nqw4Ldo8RIPrtaNK6sjglgLOIPviAGHI7
	PA8fuHvCPJkbZa4GAwZVtpUw4R3MR3xRteORxGrMKFcpdRr712qT17DTMkupYGy6Jqe1pxe08N0
	PN3vA5C7BXDo84uktvVWf2GPAZ8HsOIjmPI6a0JMZ9+sx9x3/CAg
X-Received: by 2002:a05:620a:458b:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-955a15b8868mr4055021985a.12.1798503524710;
        Mon, 28 Dec 2026 16:18:44 -0800 (PST)
Received: from [127.0.0.1] ([9.169.198.75])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm2206179885a.31.2026.12.28.16.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:18:43 -0800 (PST)
Message-Id: <pull.2391.v2.git.1798503522258.gitgitgadget@gmail.com>
In-Reply-To: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 00:18:42 +0000
Subject: [PATCH v2] parallel-checkout: skip lstat() for files in newly created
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

Add two tests. The first creates two colliding entries in a newly
created directory, with one written sequentially and the other queued
for parallel checkout. The second lets a filter create a file that is in
the way of a queued entry, standing in for an external process. Both
verify that the worker detects the collision and that the file is
handled as before.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
---
    parallel-checkout: skip lstat() for files in newly created directories
    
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
    
    The timings were measured with v1. On Linux, v2 makes the same number of
    lstat() calls as v1.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2391%2Fazchohfi%2Fparallel-checkout-skip-lstat-new-dirs-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2391/azchohfi/parallel-checkout-skip-lstat-new-dirs-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2391

Range-diff vs v1:

 1:  3fb6637a04 ! 1:  638a4f051a parallel-checkout: skip lstat() for files in newly created directories
     @@ Commit message
          parallel-checkout: skip lstat() for files in newly created directories
      
          Before queuing a file for parallel checkout, checkout_entry_ca() calls
     -    lstat() to check whether something already exists at that path. During a
     -    fresh checkout, most directories are created by Git itself, so these
     -    lookups usually fail. For nodejs/node, this means about 48,000
     -    unnecessary lookups out of roughly 52,000 files.
     +    check_path(), which verifies the leading directories and then calls
     +    lstat() on the file to check whether something already exists there. A
     +    directory that Git just created starts out empty, so for the files going
     +    into it, the lstat() normally fails. For nodejs/node, this means about
     +    48,000 unnecessary lookups out of roughly 52,000 files.
      
          Keep track of directories created during checkout and skip the lookup
          when queuing regular files inside them. Before doing so, verify that the
          directory is still a directory and hasn't been replaced by a symlink.
     +    Forget the tracked directories whenever a directory is removed.
     +
     +    A directory is only tracked when our own mkdir() succeeds, so this
     +    doesn't depend on the checkout being a fresh one. Directories that
     +    already exist continue through the original path.
      
          This is safe because workers already use O_EXCL when creating files. If
          a file exists, whether from another checkout entry or an external
     @@ Commit message
          lookups without changing any other system calls. The single-worker
          control showed no performance difference, as expected.
      
     -    Add a test that creates two colliding entries in a newly created
     -    directory, with one written sequentially and the other queued for
     -    parallel checkout. It verifies that the worker detects the collision and
     -    that the file is eventually written correctly.
     +    Add two tests. The first creates two colliding entries in a newly
     +    created directory, with one written sequentially and the other queued
     +    for parallel checkout. The second lets a filter create a file that is in
     +    the way of a queued entry, standing in for an external process. Both
     +    verify that the worker detects the collision and that the file is
     +    handled as before.
      
          Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     +    Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
     +
     + ## compat/mingw.c ##
     +@@
     + #include "environment.h"
     + #include "repository.h"
     + #include "gettext.h"
     ++#include "parallel-checkout.h"
     + #include "run-command.h"
     + #include "strbuf.h"
     + #include "symlinks.h"
     +@@ compat/mingw.c: int mingw_rmdir(const char *pathname)
     + 	do {
     + 		if (!_wrmdir(wpathname)) {
     + 			invalidate_lstat_cache();
     ++			parallel_checkout_forget_new_dirs();
     + 			return 0;
     + 		}
     + 		if (!is_file_in_use_error(GetLastError()))
      
       ## entry.c ##
      @@ entry.c: static void create_directories(const char *path, int path_len,
     @@ entry.c: static int check_path(const char *path, int len, struct stat *st, int s
       
      +/*
      + * Is the path in a directory that this checkout created, and that is still a
     -+ * directory? Then nothing but other entries of this checkout can be there.
     ++ * directory? Then there is normally nothing at the path yet.
      + */
      +static int in_new_dir(const char *path, int len, const struct checkout *state)
      +{
     @@ entry.c: static int check_path(const char *path, int len, struct stat *st, int s
       static void mark_colliding_entries(const struct checkout *state,
       				   struct cache_entry *ce, struct stat *st)
       {
     +@@ entry.c: static void mark_colliding_entries(const struct checkout *state,
     + 	}
     + }
     + 
     ++/*
     ++ * Try to queue the entry for parallel checkout. Loads the attributes of a
     ++ * regular file into 'ca_buf', and points '*ca' to them, if '*ca' is NULL.
     ++ */
     ++static int try_enqueue_checkout(struct cache_entry *ce, struct conv_attrs **ca,
     ++				struct conv_attrs *ca_buf,
     ++				const struct checkout *state, int *nr_checkouts)
     ++{
     ++	if (S_ISREG(ce->ce_mode) && !*ca) {
     ++		convert_attrs(state->istate, ca_buf, ce->name);
     ++		*ca = ca_buf;
     ++	}
     ++	return enqueue_checkout(ce, *ca, nr_checkouts);
     ++}
     ++
     + int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
     + 		      const struct checkout *state, char *topath,
     + 		      int *nr_checkouts)
      @@ entry.c: int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
       	strbuf_add(&path, state->base_dir, state->base_dir_len);
       	strbuf_add(&path, ce->name, ce_namelen(ce));
       
      +	/*
     -+	 * A file going into a directory that this checkout created can only
     -+	 * collide with another entry of this checkout. Queue it without the
     -+	 * lstat(): the worker opens it with O_EXCL, and a collision brings it
     -+	 * back here, after the queue is written, to take the path below.
     ++	 * There is normally nothing in the way of a file going into a directory
     ++	 * that this checkout created. Queue it without the lstat(): the worker
     ++	 * opens it with O_EXCL, and if another entry or another process did put
     ++	 * something there, the collision brings it back here, after the queue
     ++	 * is written, to take the path below.
      +	 */
      +	if (S_ISREG(ce->ce_mode) && !state->not_new &&
     -+	    in_new_dir(path.buf, path.len, state)) {
     -+		if (!ca) {
     -+			convert_attrs(state->istate, &ca_buf, ce->name);
     -+			ca = &ca_buf;
     -+		}
     -+		if (!enqueue_checkout(ce, ca, nr_checkouts))
     -+			return 0;
     -+	}
     ++	    in_new_dir(path.buf, path.len, state) &&
     ++	    !try_enqueue_checkout(ce, &ca, &ca_buf, state, nr_checkouts))
     ++		return 0;
      +
       	if (!check_path(path.buf, path.len, &st, state->base_dir_len)) {
       		const struct submodule *sub;
       		unsigned changed = ie_match_stat(state->istate, ce, &st,
     +@@ entry.c: int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
     + 
     + 	create_directories(path.buf, path.len, state);
     + 
     +-	if (S_ISREG(ce->ce_mode) && !ca) {
     +-		convert_attrs(state->istate, &ca_buf, ce->name);
     +-		ca = &ca_buf;
     +-	}
     +-
     +-	if (!enqueue_checkout(ce, ca, nr_checkouts))
     ++	if (!try_enqueue_checkout(ce, &ca, &ca_buf, state, nr_checkouts))
     + 		return 0;
     + 
     + 	return write_entry(ce, path.buf, ca, state, 0, nr_checkouts);
      
       ## parallel-checkout.c ##
      @@
     @@ parallel-checkout.c: size_t pc_queue_size(void)
      +
      +int parallel_checkout_is_new_dir(const char *path, size_t len)
      +{
     -+	struct strbuf dir = STRBUF_INIT;
     -+	int ret;
     ++	static struct strbuf dir = STRBUF_INIT;
      +
      +	if (parallel_checkout.status != PC_ACCEPTING_ENTRIES)
      +		return 0;
     ++	strbuf_reset(&dir);
      +	strbuf_add(&dir, path, len);
     -+	ret = strset_contains(&parallel_checkout.new_dirs, dir.buf);
     -+	strbuf_release(&dir);
     -+	return ret;
     ++	return strset_contains(&parallel_checkout.new_dirs, dir.buf);
     ++}
     ++
     ++void parallel_checkout_forget_new_dirs(void)
     ++{
     ++	if (parallel_checkout.status == PC_ACCEPTING_ENTRIES)
     ++		strset_partial_clear(&parallel_checkout.new_dirs);
      +}
      +
       static void advance_progress_meter(void)
     @@ parallel-checkout.h: int enqueue_checkout(struct cache_entry *ce, struct conv_at
      +/*
      + * While parallel checkout is accepting entries, remember that this checkout
      + * created the directory 'path' (of 'len' bytes), and ask whether it did.
     -+ * Only the files of this checkout can be in such a directory, and a worker
     -+ * that finds one of them in its way reports a collision, so the entries
     -+ * going there can be queued without checking for an existing file first.
     ++ * Such a directory starts out empty, so the entries going there can be queued
     ++ * without checking for an existing file first. If something is in the way
     ++ * after all, the worker reports a collision and the entry is retried.
      + */
      +void parallel_checkout_add_new_dir(const char *path, size_t len);
      +int parallel_checkout_is_new_dir(const char *path, size_t len);
     ++/* A directory was removed, so do not trust the remembered ones any more. */
     ++void parallel_checkout_forget_new_dirs(void);
      +
       /*
        * Write all the queued entries, returning 0 on success. If the number of
        * entries is smaller than the specified threshold, the operation is performed
      
     + ## symlinks.c ##
     +@@
     + 
     + #include "git-compat-util.h"
     + #include "gettext.h"
     ++#include "parallel-checkout.h"
     + #include "setup.h"
     + #include "symlinks.h"
     + 
     +@@ symlinks.c: int lstat_cache_aware_rmdir(const char *path)
     + 	/* Any change in this function must be made also in `mingw_rmdir()` */
     + 	int ret = rmdir(path);
     + 
     +-	if (!ret)
     ++	if (!ret) {
     + 		invalidate_lstat_cache();
     ++		parallel_checkout_forget_new_dirs();
     ++	}
     + 
     + 	return ret;
     + }
     +
       ## t/t2081-parallel-checkout-collisions.sh ##
      @@ t/t2081-parallel-checkout-collisions.sh: test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'do not follow symlinks collidi
       	test_path_is_missing e/x
       '
       
      +test_expect_success CASE_INSENSITIVE_FS 'worker detects collision in a directory created by the checkout' '
     -+	test_config filter.logger.smudge "\"$TEST_ROOT/logger_script\" %f" &&
     -+	empty_oid=$(git hash-object -w --stdin </dev/null) &&
     -+	lower_oid=$(echo lower | git hash-object -w --stdin) &&
     -+
     -+	# "d/A" has a filter, so it is written right away, into the directory
     -+	# "d" that this checkout creates. "d/a" is queued without looking for
     -+	# a file at its path first, so it is the worker that must see that
     -+	# "d/A" is in the way.
     -+	#
     -+	attr_oid=$(echo "d/A filter=logger" | git hash-object -w --stdin) &&
     -+
     -+	cat >objs <<-EOF &&
     -+	100644 $attr_oid	.gitattributes
     -+	100644 $empty_oid	d/A
     -+	100644 $lower_oid	d/a
     -+	EOF
     -+	git rm -rf . &&
     -+	git update-index --index-info <objs &&
     -+
     -+	rm -rf d trace filter.log &&
     -+	GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
     -+		-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
     -+		checkout . &&
     -+
     -+	echo d/A >expected.log &&
     -+	test_cmp expected.log filter.log &&
     -+	test_grep "category.:.pcheckout.,.key.:.collision/basename.,.value.:.d/a.}" trace &&
     -+	echo lower >expect &&
     -+	test_cmp expect d/a
     ++	test_when_finished "rm -rf new-dir" &&
     ++	git init new-dir &&
     ++	(
     ++		cd new-dir &&
     ++		git config filter.logger.smudge "\"$TEST_ROOT/logger_script\" %f" &&
     ++		empty_oid=$(git hash-object -w --stdin </dev/null) &&
     ++		lower_oid=$(echo lower | git hash-object -w --stdin) &&
     ++
     ++		# "d/A" has a filter, so it is written right away, into the
     ++		# directory "d" that this checkout creates. "d/a" is queued
     ++		# without looking for a file at its path first, so it is the
     ++		# worker that must see that "d/A" is in the way.
     ++		#
     ++		attr_oid=$(echo "d/A filter=logger" | git hash-object -w --stdin) &&
     ++
     ++		cat >objs <<-EOF &&
     ++		100644 $attr_oid	.gitattributes
     ++		100644 $empty_oid	d/A
     ++		100644 $lower_oid	d/a
     ++		EOF
     ++		git update-index --index-info <objs &&
     ++
     ++		GIT_TRACE2_EVENT="$(pwd)/trace" git -c core.ignoreCase=false \
     ++			-c checkout.workers=2 -c checkout.thresholdForParallelism=0 \
     ++			checkout . &&
     ++
     ++		echo d/A >expected.log &&
     ++		test_cmp expected.log filter.log &&
     ++		test_grep "category.:.pcheckout.,.key.:.collision/basename.,.value.:.d/a.}" trace &&
     ++		echo lower >expect &&
     ++		test_cmp expect d/a
     ++	)
     ++'
     ++
     ++test_expect_success 'worker detects a foreign file in a directory created by the checkout' '
     ++	test_when_finished "rm -rf foreign" &&
     ++	git init foreign &&
     ++	(
     ++		cd foreign &&
     ++		mkdir d &&
     ++		echo a >d/a &&
     ++		echo b >d/b &&
     ++		echo "d/a filter=drop" >.gitattributes &&
     ++		git add . &&
     ++		git commit -m files &&
     ++
     ++		# "d/a" is written right away because of its filter, which
     ++		# stands in for another process that creates "d/b" before
     ++		# the worker does.
     ++		#
     ++		write_script drop.sh <<-\EOF &&
     ++		cat && echo foreign >d/b
     ++		EOF
     ++		git config filter.drop.smudge "./drop.sh" &&
     ++		git config checkout.workers 2 &&
     ++		git config checkout.thresholdForParallelism 0 &&
     ++
     ++		rm -rf d &&
     ++		GIT_TRACE2_EVENT="$(pwd)/trace" git checkout-index -a -f &&
     ++		test_grep "collision/basename.*d/b" trace &&
     ++		echo b >expect &&
     ++		test_cmp expect d/b &&
     ++
     ++		rm -rf d &&
     ++		test_must_fail git checkout-index -a 2>err &&
     ++		test_grep "d/b already exists, no checkout" err &&
     ++		echo foreign >expect &&
     ++		test_cmp expect d/b
     ++	)
      +'
      +
       # The two following tests check that parallel checkout correctly reports


 compat/mingw.c                          |  2 +
 entry.c                                 | 55 ++++++++++++++++---
 parallel-checkout.c                     | 32 +++++++++++
 parallel-checkout.h                     | 12 +++++
 symlinks.c                              |  5 +-
 t/t2081-parallel-checkout-collisions.sh | 72 +++++++++++++++++++++++++
 6 files changed, 170 insertions(+), 8 deletions(-)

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
index 03959a6c2d..72fb565456 100644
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
index a0dddfd0bf..e460215474 100644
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
 
@@ -179,6 +183,34 @@ size_t pc_queue_size(void)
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
index c575284005..2ea48ea9e7 100644
--- a/parallel-checkout.h
+++ b/parallel-checkout.h
@@ -35,6 +35,18 @@ int enqueue_checkout(struct cache_entry *ce, struct conv_attrs *ca,
 		     int *checkout_counter);
 size_t pc_queue_size(void);
 
+/*
+ * While parallel checkout is accepting entries, remember that this checkout
+ * created the directory 'path' (of 'len' bytes), and ask whether it did.
+ * Such a directory starts out empty, so the entries going there can be queued
+ * without checking for an existing file first. If something is in the way
+ * after all, the worker reports a collision and the entry is retried.
+ */
+void parallel_checkout_add_new_dir(const char *path, size_t len);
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
index db45f5f30f..ca06d75836 100755
--- a/t/t2081-parallel-checkout-collisions.sh
+++ b/t/t2081-parallel-checkout-collisions.sh
@@ -101,6 +101,78 @@ test_expect_success SYMLINKS,CASE_INSENSITIVE_FS 'do not follow symlinks collidi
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
+		echo "d/a filter=drop" >.gitattributes &&
+		git add . &&
+		git commit -m files &&
+
+		# "d/a" is written right away because of its filter, which
+		# stands in for another process that creates "d/b" before
+		# the worker does.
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
+		test_grep "collision/basename.*d/b" trace &&
+		echo b >expect &&
+		test_cmp expect d/b &&
+
+		rm -rf d &&
+		test_must_fail git checkout-index -a 2>err &&
+		test_grep "d/b already exists, no checkout" err &&
+		echo foreign >expect &&
+		test_cmp expect d/b
+	)
+'
+
 # The two following tests check that parallel checkout correctly reports
 # colliding entries on clone. The sequential code detects a collision by
 # calling lstat() before trying to open(O_CREAT) a file. (Note that this only

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
