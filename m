Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963934;
	b=m1XEzOmRObrzgqAsfkhxUUMrDeGGOHlsT+FLPRxkLdOIVFOGPgdGt2sXbA4OxOgRRCNj
	 t+f/lZScb1M+laAzQCk/JBhFjTrB2v7RuFysieQIg6lvyoYGqKw2fAT48vdKCKwu+oAZR
	 o0DCxXkzyyVNqdEuIPVbmJIailAwN+MgDb9xUlsBDCDQbQUNqeSxwFcTvzapgr2ByE4gi
	 uAWteQgDB4QisAlMnzdnSfEjnkVHWWmUGkWOU+kzxejaJJTD38rIs0FM1RZlv9COe5zQ6
	 Kq2xWwKq0gMmo1uEDTxAcwRWPULymeqisdmj5tEqWmlIyVEE0CQQSUxm9vO01Rkq2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=72CAaOh8odNmcCJN6rkk2wVpQB7JQy6xCAKqJAacDwQ=;
	b=iFPJ8t+HOS7xnxNrvfaGeiOHNAVErLiGM4IU7VqtDATyePG6riN66mM23yyxvI5M5YXf
	 zLBTHiX5FoXZiTajTyMzpHqZrP5xN9V8+azbmGEL5LNdsaZdOZzumWuhr4Oq0iHXG0OyE
	 4+kgK0IGUal+NKqXsMVMF3UL0KqCVdDxBT+JmkquhZcDGjUjqGlH/iWkZN/KOGA66XhzR
	 XYYGoXbpVJ8Ha7Bv2ABO5k4O18n4+0vSYJkvKEP+asNM9vAt1M67IAIk5JMrQTCvnbmVK
	 fdDqIoD2SWPHGKUXbNxdzq7idT9MVL/iSg5mPW1UollAJUzIv2SKDXdGM+0UfUmTrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkeFYX+3;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C7F606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkeFYX+3
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so468807a12.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963933; x=1798568733; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=72CAaOh8odNmcCJN6rkk2wVpQB7JQy6xCAKqJAacDwQ=;
        b=xkeFYX+3I0RsvNiRuAFTeDU7yhe5fV8v13JylWxS2r59u+B0KauEhWMCEaqtpPZw2+
         BHVtLbtelBAsrKtZsocbzBbOh2KgSDLMeV4Y2OLTWQPd/P/RCpHUc5OQbToyrsu8Tl8W
         BThBK2CVwi86HWNGNSLf+oYvtuwLE+pas+oH1SqrEx3Q82W19jV8MIJlokcAc1KZR1Nr
         jdtN/Z3pt3WHHVoU/QoaP3OfPYTLq5+JxAKPUVqcDIMIAx9vWTpVvZndBvZzYAKHgG1K
         g6WQKu0HAiqqILA1a1ddYUeqwYoQEAIZwUnO+vPfuqKC933qMSS42Pw0zr30YzlnFoAd
         QPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963933; x=1798568733;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=72CAaOh8odNmcCJN6rkk2wVpQB7JQy6xCAKqJAacDwQ=;
        b=QZFZX6b7tCUCVL9RHX1RMOogrx1mARp+ET0r+9WPM0fFIb4ersu/iavgpFs1jhD2uY
         YpYEEazgPKJbWgRTYypNuMB1t0eQnLiRIHnzAe9cpztRS29rHuTNvZnpOUa20oEjGzYO
         cFBbFq6DjEBJATKIXI5H5VF3ROIkgMPexwoqQvT16XI4w6TX/7tPKxmmA/NAlvVP/zF1
         ANy7/ABqTiATtTusZzwSE5cfbS/Hw/WQ4h51S7dtIQEkOcCDrtYLa4wJAt1o6IP/b8EL
         geYb3ueiNcSKc0mgoW5+1P63HlwfQ+vHPjlZREse2MnQubbLoIndfW2qyno9AmyPtG2Z
         NGbg==
X-Gm-Message-State: AB4q+uFrRBZHOWYqjTid2PaRispWh/FV0MkRU0KoRGtz3+0e09g766px
	jtd6OL+g/9fQ/CjZoraYC0ZH7Fhb7uZCoMeMh2YNsq2HU8jZ+jXQb3J5RwAYZw==
X-Gm-Gg: AZFdTZdM4d2a+7As38VaDdKUDJFEqf59ScbcEFnlvMxJKN6fyCuE9TtxEOE/qfyzPiK
	5m5T3eCds84nKiC32bCTNc+WXuW+bHTkKXYFX9lZwc9/pLd3gb0zoSZegp67aKT5mcifwt1hxTg
	wL7i1z+img0yoGmm/my3PUa1cA/v4PCkYf8RO2HVq4KXwMtSg/5LnPkfe339fR/dxfmAobimK3h
	//XBZzP3rYDekddZ1bg0dF3iNeScerzWk21IhghwRwVVqcXskFkoaHD/Czey3ABY1aIH8Eqbfxi
	Jwd/4B7cDxqHsY4j08JcQcrBgClg2FZbhQWOp1pqT3Yey7Wh5zwNzQzEE+OrkmpeoTQClLlcgcm
	hlT7BtYkIT14TpxJoivhCoyRQrJRP2X722CrsB28emD7QP51iIYthDOJcMGpiLywE15Y4luwDBx
	m/jA9GcVTQ7EV41Xog+LSk+qMEVJbrHGkehi/B9yX7GSxP27wxj9AxI5kBFyO/m9wJn7RggY/qH
	5q71Ut1a4Pf8OkNvnfMsgtcO/uQ8Fje8NUOSOMKPxXDkbTzTOeYgCqkPaBdGnqXjigkXViBJJp9
	RlQt91JzMGJ3Pls9eB3TWPN9GSCEdOaWX5viYH0UsRp3+DjR87lfgek=
X-Received: by 2002:a17:90b:17c9:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bbbb7d387fmr2318935a91.38.1797963932884;
        Tue, 22 Dec 2026 10:25:32 -0800 (PST)
Received: from [127.0.0.1] ([20.120.222.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm8010037a91.4.2026.12.22.10.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:25:32 -0800 (PST)
Message-Id: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 18:25:31 +0000
Subject: [PATCH] mingw: use CreateFileW to create checkout files without a
 separate lookup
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>

From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Commit 6fa50cc4a1
(mingw: special-case `open(symlink, O_CREAT | O_EXCL)`, 2025-12-17)
added a path lookup before exclusive file creation on Windows. This
prevents `_wopen()` from following a dangling symlink and creating its
target, but it also adds an extra filesystem operation for every file
written during checkout. On NTFS with Defender enabled, that overhead
adds up when checking out large repositories.

We can avoid the extra lookup by using `CreateFileW()` with `CREATE_NEW`
and `FILE_FLAG_OPEN_REPARSE_POINT`. This creates the file only if the
path does not already exist, without following symlinks, in a single
operation.

Add `mingw_create_checkout_file()` and use it in `entry.c` and
`parallel-checkout.c`. The change is limited to checkout files; other
callers of `open()` keep the existing behavior. Special paths and failed
calls fall back to `mingw_open()`, preserving the error handling that
callers already expect. If the file is created but converting the handle
to a file descriptor fails, it is deleted through the original handle to
avoid accidentally removing a different file.

For a sequential `git worktree add` of nodejs/node (about 52,000 files),
this reduced checkout time from 50.5s to 46.0s on Windows with Defender
enabled, a 9% improvement (median of 4 paired runs). On a GitHub Actions
windows-2022 runner with Defender disabled, the improvement was about
5%. On a Dev Drive, the difference was within noise.

Two new tests verify that existing files are not overwritten and that
dangling symlinks are not followed. Both pass with native Windows
symlinks enabled. Non-Windows platforms are unchanged.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
---
    mingw: use CreateFileW to create checkout files without a separate
    lookup

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2390%2Fazchohfi%2Fmingw-create-checkout-files-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2390/azchohfi/mingw-create-checkout-files-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2390

 compat/mingw-posix.h       |  2 ++
 compat/mingw.c             | 44 ++++++++++++++++++++++++++++++++++++++
 entry.c                    |  8 +------
 entry.h                    |  7 ++++++
 parallel-checkout.c        |  3 +--
 t/helper/test-path-utils.c |  9 ++++++++
 t/t0050-filesystem.sh      | 15 +++++++++++++
 7 files changed, 79 insertions(+), 9 deletions(-)

diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
index 2d989fd762..57805e411c 100644
--- a/compat/mingw-posix.h
+++ b/compat/mingw-posix.h
@@ -212,6 +212,8 @@ int mingw_rmdir(const char *path);
 
 int mingw_open (const char *filename, int oflags, ...);
 #define open mingw_open
+int mingw_create_checkout_file(const char *path, unsigned int mode);
+#define create_checkout_file mingw_create_checkout_file
 #undef OPEN_RETURNS_EINTR
 
 int mingw_fgetc(FILE *stream);
diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..17cb094f10 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -832,6 +832,50 @@ static int is_local_named_pipe_path(const char *filename)
 		filename[9]);
 }
 
+/*
+ * A worktree file is always writable. Unlike _wopen(), CREATE_NEW with
+ * OPEN_REPARSE_POINT can reject an existing link without a separate
+ * attributes query. Leave special paths and errors to mingw_open().
+ */
+int mingw_create_checkout_file(const char *path, unsigned int mode)
+{
+	SECURITY_ATTRIBUTES sa = {
+		.nLength = sizeof(sa),
+		.bInheritHandle = TRUE,
+	};
+	wchar_t name[MAX_PATH];
+	HANDLE h;
+	int fd;
+
+	if (!is_valid_win32_path(path, 0) || needs_hiding(path) ||
+	    is_local_named_pipe_path(path) || !strcmp(path, "/dev/null") ||
+	    xutftowcs_path(name, path) < 0)
+		goto fallback;
+
+	h = CreateFileW(name, GENERIC_WRITE | DELETE, FILE_SHARE_READ | FILE_SHARE_WRITE,
+			&sa, CREATE_NEW, FILE_FLAG_OPEN_REPARSE_POINT, NULL);
+	if (h == INVALID_HANDLE_VALUE)
+		goto fallback;
+
+	fd = _open_osfhandle((intptr_t)h, O_WRONLY | O_BINARY);
+	if (fd < 0) {
+		/* Undo only our own create, before giving up the handle. */
+		FILE_DISPOSITION_INFO disposition = { TRUE };
+		int saved_errno = errno;
+
+		if (!SetFileInformationByHandle(h, FileDispositionInfo,
+						&disposition, sizeof(disposition)))
+			warning("could not remove incomplete file '%s' (error %lu)",
+				path, GetLastError());
+		CloseHandle(h);
+		errno = saved_errno;
+	}
+	return fd;
+
+fallback:
+	return mingw_open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
+}
+
 int mingw_open (const char *filename, int oflags, ...)
 {
 	typedef int (*open_fn_t)(wchar_t const *wfilename, int oflags, ...);
diff --git a/entry.c b/entry.c
index 03959a6c2d..77578a1c2e 100644
--- a/entry.c
+++ b/entry.c
@@ -83,12 +83,6 @@ static void remove_subtree(struct strbuf *path)
 		die_errno("cannot rmdir '%s'", path->buf);
 }
 
-static int create_file(const char *path, unsigned int mode)
-{
-	mode = (mode & 0100) ? 0777 : 0666;
-	return open(path, O_WRONLY | O_CREAT | O_EXCL, mode);
-}
-
 void *read_blob_entry(const struct cache_entry *ce, size_t *size)
 {
 	enum object_type type;
@@ -111,7 +105,7 @@ static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
 			  symlink ? ".merge_link_XXXXXX" : ".merge_file_XXXXXX");
 		return mkstemp(path);
 	} else {
-		return create_file(path, !symlink ? ce->ce_mode : 0666);
+		return create_checkout_file(path, !symlink ? ce->ce_mode : 0666);
 	}
 }
 
diff --git a/entry.h b/entry.h
index ca3ed35bc0..636c922498 100644
--- a/entry.h
+++ b/entry.h
@@ -21,6 +21,13 @@ struct checkout {
 };
 #define CHECKOUT_INIT { .base_dir = "" }
 
+#ifndef create_checkout_file
+static inline int create_checkout_file(const char *path, unsigned int mode)
+{
+	return open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
+}
+#endif
+
 #define TEMPORARY_FILENAME_LENGTH 25
 /*
  * Write the contents from ce out to the working tree.
diff --git a/parallel-checkout.c b/parallel-checkout.c
index a0dddfd0bf..5236364e03 100644
--- a/parallel-checkout.c
+++ b/parallel-checkout.c
@@ -335,7 +335,6 @@ static int close_and_clear(int *fd)
 void write_pc_item(struct parallel_checkout_item *pc_item,
 		   struct checkout *state)
 {
-	unsigned int mode = (pc_item->ce->ce_mode & 0100) ? 0777 : 0666;
 	int fd = -1, fstat_done = 0;
 	struct strbuf path = STRBUF_INIT;
 	const char *dir_sep;
@@ -358,7 +357,7 @@ void write_pc_item(struct parallel_checkout_item *pc_item,
 		goto out;
 	}
 
-	fd = open(path.buf, O_WRONLY | O_CREAT | O_EXCL, mode);
+	fd = create_checkout_file(path.buf, pc_item->ce->ce_mode);
 
 	if (fd < 0) {
 		if (errno == EEXIST || errno == EISDIR) {
diff --git a/t/helper/test-path-utils.c b/t/helper/test-path-utils.c
index f77b3f9d70..e861a89a5e 100644
--- a/t/helper/test-path-utils.c
+++ b/t/helper/test-path-utils.c
@@ -3,6 +3,7 @@
 
 #include "test-tool.h"
 #include "abspath.h"
+#include "entry.h"
 #include "environment.h"
 #include "path.h"
 #include "read-cache-ll.h"
@@ -510,6 +511,14 @@ int cmd__path_utils(int argc, const char **argv)
 		return !!res;
 	}
 
+	if (argc == 3 && !strcmp(argv[1], "create-checkout-file")) {
+		int fd = create_checkout_file(argv[2], 0100644);
+
+		if (fd < 0)
+			return errno == EEXIST ? 1 : 2;
+		return close(fd) ? 2 : 0;
+	}
+
 	if (argc > 1 && !strcmp(argv[1], "protect_ntfs_hfs"))
 		return !!protect_ntfs_hfs_benchmark(argc - 1, argv + 1);
 
diff --git a/t/t0050-filesystem.sh b/t/t0050-filesystem.sh
index ca8568067d..1aca50f272 100755
--- a/t/t0050-filesystem.sh
+++ b/t/t0050-filesystem.sh
@@ -137,4 +137,19 @@ test_expect_success CASE_INSENSITIVE_FS 'checkout with no pathspec and a case in
 	)
 '
 
+test_expect_success 'exclusive checkout creation leaves existing files alone' '
+	echo original >expect &&
+	test-tool path-utils create-checkout-file new-leaf &&
+	cat expect >new-leaf &&
+	test_expect_code 1 test-tool path-utils create-checkout-file new-leaf &&
+	test_cmp expect new-leaf
+'
+
+test_expect_success SYMLINKS 'exclusive checkout creation rejects a dangling symlink' '
+	ln -s missing-target dangling-leaf &&
+	test_expect_code 1 test-tool path-utils create-checkout-file dangling-leaf &&
+	test -L dangling-leaf &&
+	test_path_is_missing missing-target
+'
+
 test_done

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
