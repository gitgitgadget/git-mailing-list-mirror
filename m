Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503529;
	b=gV/aqz8nzBi+YOW1uQsR0sjCJ6lYnhGq7INf/AF3B3d6+ocEb1qiJazNcXXFoLkkcrQF
	 pII1UrH/9spwmT13VDI9N/ytIfRLBr4dX/S4AiTQZv/2Izr+TAray2OtNixdM46/lfkVU
	 0QScREdVJRU2KJBiuXVWK0jFSGHax50Xpnk3bAJ642L/wAlMuK79e83tT1UILv4omjnUu
	 iUnggpjHEa/oz7mLGjbPu6wVzv7KEOIAl5l7cOz2OLKlX04J1s8hA4ALAy1WVFJc/Q0Uv
	 y9jcEcvk8pJInffeY/llhvBF9rNa9djOVfv+N5muLtnd4ayQ5ouFloZeAwiBeyeaBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=RQn+L5AfYyq3pbTH3MsudDV4bpCp76FpxgOk1xZLb/k=;
	b=r7QrDPZeJHz/rZyGgeXk0qwgEMguqNXmPNJX1nbbefowJ/Xqbr50R7j7ODUr4dwsHelY
	 ldOAMa3P2CL3vkglZho6VpdKUoD3dF2BJMzdnSQdTiHOzhphbI9LJe8DQyLqVZXNdwodJ
	 bSSKRoLWFDMjPRzc/hWtsJsPAEX17SFk0VGZaaCyIReFtgX9VmK5gCHzj8Zm0jumLbqGW
	 GzG6Q5d57kqqqIsJvqXRzgYUeC6Hl9LEVddf07CfikNPCbk9LcUd4JMxx2Z0y+7/7+U5k
	 vinv7QJodo8c/tIUorDo2N7xXyrCBPVu9ujYsPV30vl6F2mLYjuVgyHQSa4th5NKi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IflJVbEc;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B66606A68C
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 00:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B66606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IflJVbEc
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so6514572c88.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 16:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503527; x=1799108327; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RQn+L5AfYyq3pbTH3MsudDV4bpCp76FpxgOk1xZLb/k=;
        b=IflJVbEcMM7a8vpngztPdSmWkjRdqADdmPeoNHq33RTYP6Lek38aEQO0yslpF/uTfA
         FCxnSrRPQw2wOyun3vK8bgQR3Y/wafcLNHTslGazgjgsItRN87cjjof9U6uEA+Mu0LCM
         w4o18rIBry8IK+k5gKWQZXLYBqT4ExkAmQbWrh60K9tUc5BNycSHuusMtqNC1/bXRTdj
         CileOJtzrxBo3AGS4+vmbdk/ezhEH80Cl3E15Uet3wUcoujDVNc7HBWH8N+ugPNeSn8r
         QfQQs2d/YtR1+C3442mE0RRpfDKY9JCI3SfH7pvI8tn4At8SwTHcyVmUSB9Yu/Yj66u2
         buyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503527; x=1799108327;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQn+L5AfYyq3pbTH3MsudDV4bpCp76FpxgOk1xZLb/k=;
        b=x8znCt03aBTOHwIYJVKi4//vByyqwTy1IyyaaXZb0qOT2aOGrvEhJI/pCSpd0b/hZu
         dcph8MVQui/PH4o85VFLTiqWF4k9tjflKPO59eQJU9mwR9pDev0XP2lYdHlj+/yDqjlb
         6Hnmw00RanJzTI2207pNq0oMaMikwwvnrB7KM0WyEezIkdSm8rYr+sTMitfT/vw/Fm01
         AeOnpj4QcQjgzFHGULCk6OrcfMLiBjGMizcjpqhg0NqDv1tH28CTG/5WuOzoiSnctBdG
         wG2bnAzVp5z28tpehxzj/5eNdMtx7jdSuixq0dshQJYWu2R5dFtJryA32wmf3O4BAXY7
         0n/g==
X-Gm-Message-State: AB4q+uG66u2dgX061GaiJG7jfz+Lt+7/QkB3MKvaZrtQRmHjxmEQVjMf
	ihFRoSZUWh+pHf7GfVLpO9ndbxS7vQAgybPYX7/Ksm5jrOIe4kMv9ne8TeFYqA==
X-Gm-Gg: AZFdTZdHaxCfXqHbuMn5T5zl3HHbtMBre3DpUAAt+Z+crbghTCU9dkNU6EshnZaToga
	ZMg/X9wxgp6GJ5Zt/6xyPn4DEcaVbj7sE1IO+8ZNBNe/P4CxUOrCA/3hHxinOUp5xv7L0971zV0
	sokGuQ/abj+MBUuiMTp0wZBKz4iuzbxX/+T5oJLNVSXByUzmn5KF0PioNj+QZn3lp6ZP6b+KdYr
	nhqKg9+Wqqc1b5NMpbMFsiLVoEDfpQw4uCwDHba9qGtkQT8v2NrFbMr5hiDZ0RFAiXPFQN4NOEo
	ZYPFpY9F/t76ZPhxLP2IJWh8J7EVKY0S4o5yvPFQZDo+h1x6Lzp7HBEj3eTrfRFyI7BOFm7gsq6
	fuUM+st3+0NqkQf4V8tcl5dIfY4ARKtEIrbLkj+Epj1OUjkE2P2rDfjRCHHmOwcvCMY8XG1VSCM
	HF5ZnfH4VcqCH7jfmGjMA5RG9lIyR8CiEFtEKHzAGd29OrlihJ1wzGD2OkkY+3azVDMjtrKk1PM
	Mm4WJQhUNT/tgtvghgiGHcY1bTsh0mRkXQlOUpHXiKEeIyRLTK3cYhApq2RaH7XGDzd5L1tAMyb
	xWhjL5YHPSZkge7TPpXo5dG1Ulv9eVVG8Ru4wy33Os4CsgY8UH4=
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr29976661c88.30.1798503526961;
        Mon, 28 Dec 2026 16:18:46 -0800 (PST)
Received: from [127.0.0.1] ([20.171.2.102])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm83785864c88.3.2026.12.28.16.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:18:46 -0800 (PST)
Message-Id: <pull.2390.v2.git.1798503525893.gitgitgadget@gmail.com>
In-Reply-To: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
References: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 00:18:45 +0000
Subject: [PATCH v2] mingw: use CreateFileW to create files without a separate
 lookup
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
    Johannes Sixt <j6t@kdbg.org>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>

From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Commit 6fa50cc4a1 (mingw: special-case `open(symlink, O_CREAT |
O_EXCL)`, 2025-12-17) added a path lookup before exclusive file creation
on Windows. This prevents `_wopen()` from following a dangling symlink
and creating its target, but it also adds an extra filesystem operation
for every new file. On NTFS with Defender enabled, that overhead adds up
when checking out large repositories.

We can avoid the extra lookup by using `CreateFileW()` with `CREATE_NEW`
and `FILE_FLAG_OPEN_REPARSE_POINT`. This creates the file only if the
path does not already exist, without following symlinks, in a single
operation.

Add `mingw_open_create_new()` next to the other helpers of
`mingw_open()` and use it when both `O_CREAT` and `O_EXCL` are given.
Besides checkout, this covers lock files, temporary files and anything
else that is created exclusively. Named pipes and /dev/null still go
through `_wopen()`.

For hidden files, `mingw_open()` retries without `O_CREAT` after EACCES.
Skip that for exclusive creation, which must not open an existing file.

For a sequential `git worktree add` of nodejs/node (about 52,000 files)
on NTFS with Defender enabled, this saved about 6 seconds (median
difference of 6 paired runs, faster in all of them). The median times
were 55.8s before and 51.1s after. Creating a single file became about
120 microseconds cheaper there, and about 15 microseconds cheaper on a
Dev Drive.

The dangling symlink case is already covered by t4115, which fails
without `FILE_FLAG_OPEN_REPARSE_POINT` when native symlinks are enabled.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
---
    mingw: use CreateFileW to create files without a separate lookup
    
    Changes since v1:
    
     * Moved the new code into a helper used by mingw_open() for O_CREAT |
       O_EXCL, as Hannes suggested. Only compat/mingw.c changes now, so
       create_checkout_file() and its override are gone.
     * This now covers every exclusively created file on Windows, not just
       checkout, so I changed the subject.
     * Dropped the two new tests, since t4115 already covers the dangling
       symlink case.
     * Measured again with the new version. The per-file numbers come from a
       small standalone program that makes the same calls.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2390%2Fazchohfi%2Fmingw-create-checkout-files-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2390/azchohfi/mingw-create-checkout-files-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2390

Range-diff vs v1:

 1:  d401a2c02e ! 1:  7ba416b051 mingw: use CreateFileW to create checkout files without a separate lookup
     @@ Metadata
      Author: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
      
       ## Commit message ##
     -    mingw: use CreateFileW to create checkout files without a separate lookup
     +    mingw: use CreateFileW to create files without a separate lookup
      
     -    Commit 6fa50cc4a1
     -    (mingw: special-case `open(symlink, O_CREAT | O_EXCL)`, 2025-12-17)
     -    added a path lookup before exclusive file creation on Windows. This
     -    prevents `_wopen()` from following a dangling symlink and creating its
     -    target, but it also adds an extra filesystem operation for every file
     -    written during checkout. On NTFS with Defender enabled, that overhead
     -    adds up when checking out large repositories.
     +    Commit 6fa50cc4a1 (mingw: special-case `open(symlink, O_CREAT |
     +    O_EXCL)`, 2025-12-17) added a path lookup before exclusive file creation
     +    on Windows. This prevents `_wopen()` from following a dangling symlink
     +    and creating its target, but it also adds an extra filesystem operation
     +    for every new file. On NTFS with Defender enabled, that overhead adds up
     +    when checking out large repositories.
      
          We can avoid the extra lookup by using `CreateFileW()` with `CREATE_NEW`
          and `FILE_FLAG_OPEN_REPARSE_POINT`. This creates the file only if the
          path does not already exist, without following symlinks, in a single
          operation.
      
     -    Add `mingw_create_checkout_file()` and use it in `entry.c` and
     -    `parallel-checkout.c`. The change is limited to checkout files; other
     -    callers of `open()` keep the existing behavior. Special paths and failed
     -    calls fall back to `mingw_open()`, preserving the error handling that
     -    callers already expect. If the file is created but converting the handle
     -    to a file descriptor fails, it is deleted through the original handle to
     -    avoid accidentally removing a different file.
     +    Add `mingw_open_create_new()` next to the other helpers of
     +    `mingw_open()` and use it when both `O_CREAT` and `O_EXCL` are given.
     +    Besides checkout, this covers lock files, temporary files and anything
     +    else that is created exclusively. Named pipes and /dev/null still go
     +    through `_wopen()`.
      
     -    For a sequential `git worktree add` of nodejs/node (about 52,000 files),
     -    this reduced checkout time from 50.5s to 46.0s on Windows with Defender
     -    enabled, a 9% improvement (median of 4 paired runs). On a GitHub Actions
     -    windows-2022 runner with Defender disabled, the improvement was about
     -    5%. On a Dev Drive, the difference was within noise.
     +    For hidden files, `mingw_open()` retries without `O_CREAT` after EACCES.
     +    Skip that for exclusive creation, which must not open an existing file.
      
     -    Two new tests verify that existing files are not overwritten and that
     -    dangling symlinks are not followed. Both pass with native Windows
     -    symlinks enabled. Non-Windows platforms are unchanged.
     +    For a sequential `git worktree add` of nodejs/node (about 52,000 files)
     +    on NTFS with Defender enabled, this saved about 6 seconds (median
     +    difference of 6 paired runs, faster in all of them). The median times
     +    were 55.8s before and 51.1s after. Creating a single file became about
     +    120 microseconds cheaper there, and about 15 microseconds cheaper on a
     +    Dev Drive.
      
     -    Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     +    The dangling symlink case is already covered by t4115, which fails
     +    without `FILE_FLAG_OPEN_REPARSE_POINT` when native symlinks are enabled.
      
     - ## compat/mingw-posix.h ##
     -@@ compat/mingw-posix.h: int mingw_rmdir(const char *path);
     - 
     - int mingw_open (const char *filename, int oflags, ...);
     - #define open mingw_open
     -+int mingw_create_checkout_file(const char *path, unsigned int mode);
     -+#define create_checkout_file mingw_create_checkout_file
     - #undef OPEN_RETURNS_EINTR
     - 
     - int mingw_fgetc(FILE *stream);
     +    Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     +    Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
      
       ## compat/mingw.c ##
     -@@ compat/mingw.c: static int is_local_named_pipe_path(const char *filename)
     - 		filename[9]);
     +@@ compat/mingw.c: static int mingw_open_existing(const wchar_t *filename, int oflags, ...)
     + 	return fd;
       }
       
      +/*
     -+ * A worktree file is always writable. Unlike _wopen(), CREATE_NEW with
     -+ * OPEN_REPARSE_POINT can reject an existing link without a separate
     -+ * attributes query. Leave special paths and errors to mingw_open().
     ++ * Create a new file, failing with EEXIST if anything is already at the path.
     ++ *
     ++ * When the path is a symbolic link to a non-existing file, `_wopen()` would
     ++ * follow it and create that file. Not what we want: Linux would say `EEXIST`
     ++ * in that instance, which is therefore what Git expects. CREATE_NEW together
     ++ * with FILE_FLAG_OPEN_REPARSE_POINT does not follow the link.
      + */
     -+int mingw_create_checkout_file(const char *path, unsigned int mode)
     ++static int mingw_open_create_new(const wchar_t *filename, int oflags, ...)
      +{
     -+	SECURITY_ATTRIBUTES sa = {
     -+		.nLength = sizeof(sa),
     -+		.bInheritHandle = TRUE,
     ++	SECURITY_ATTRIBUTES security_attributes = {
     ++		.nLength = sizeof(security_attributes),
     ++		.bInheritHandle = !(oflags & O_NOINHERIT),
      +	};
     -+	wchar_t name[MAX_PATH];
     -+	HANDLE h;
     -+	int fd;
     ++	HANDLE handle;
     ++	DWORD access;
     ++	va_list args;
     ++	int fd, mode;
     ++
     ++	/* only these flags are supported */
     ++	if ((oflags & ~(O_ACCMODE | O_NOINHERIT)) != (O_CREAT | O_EXCL)) {
     ++		errno = ENOSYS;
     ++		return -1;
     ++	}
     ++
     ++	va_start(args, oflags);
     ++	mode = va_arg(args, int);
     ++	va_end(args);
     ++
     ++	switch (oflags & O_ACCMODE) {
     ++	case O_RDWR:
     ++		access = GENERIC_READ | GENERIC_WRITE;
     ++		break;
     ++	case O_WRONLY:
     ++		access = GENERIC_WRITE;
     ++		break;
     ++	default:
     ++		access = GENERIC_READ;
     ++		break;
     ++	}
      +
     -+	if (!is_valid_win32_path(path, 0) || needs_hiding(path) ||
     -+	    is_local_named_pipe_path(path) || !strcmp(path, "/dev/null") ||
     -+	    xutftowcs_path(name, path) < 0)
     -+		goto fallback;
     ++	/* Like `_wopen()`, do not share the file for deletion. */
     ++	handle = CreateFileW(filename, access,
     ++			     FILE_SHARE_WRITE | FILE_SHARE_READ,
     ++			     &security_attributes, CREATE_NEW,
     ++			     FILE_FLAG_OPEN_REPARSE_POINT |
     ++			     ((mode & S_IWUSR) ? FILE_ATTRIBUTE_NORMAL :
     ++						 FILE_ATTRIBUTE_READONLY),
     ++			     NULL);
     ++	if (handle == INVALID_HANDLE_VALUE) {
     ++		DWORD err = GetLastError();
      +
     -+	h = CreateFileW(name, GENERIC_WRITE | DELETE, FILE_SHARE_READ | FILE_SHARE_WRITE,
     -+			&sa, CREATE_NEW, FILE_FLAG_OPEN_REPARSE_POINT, NULL);
     -+	if (h == INVALID_HANDLE_VALUE)
     -+		goto fallback;
     ++		/* See `mingw_open_append()` for why we have this conversion. */
     ++		if (err == ERROR_INVALID_PARAMETER)
     ++			err = ERROR_PATH_NOT_FOUND;
      +
     -+	fd = _open_osfhandle((intptr_t)h, O_WRONLY | O_BINARY);
     ++		errno = err_win_to_posix(err);
     ++		return -1;
     ++	}
     ++
     ++	fd = _open_osfhandle((intptr_t)handle, oflags | O_BINARY);
      +	if (fd < 0) {
     -+		/* Undo only our own create, before giving up the handle. */
     -+		FILE_DISPOSITION_INFO disposition = { TRUE };
      +		int saved_errno = errno;
      +
     -+		if (!SetFileInformationByHandle(h, FileDispositionInfo,
     -+						&disposition, sizeof(disposition)))
     -+			warning("could not remove incomplete file '%s' (error %lu)",
     -+				path, GetLastError());
     -+		CloseHandle(h);
     ++		CloseHandle(handle);
     ++		DeleteFileW(filename);
      +		errno = saved_errno;
      +	}
      +	return fd;
     -+
     -+fallback:
     -+	return mingw_open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
      +}
      +
     - int mingw_open (const char *filename, int oflags, ...)
     - {
     - 	typedef int (*open_fn_t)(wchar_t const *wfilename, int oflags, ...);
     -
     - ## entry.c ##
     -@@ entry.c: static void remove_subtree(struct strbuf *path)
     - 		die_errno("cannot rmdir '%s'", path->buf);
     - }
     - 
     --static int create_file(const char *path, unsigned int mode)
     --{
     --	mode = (mode & 0100) ? 0777 : 0666;
     --	return open(path, O_WRONLY | O_CREAT | O_EXCL, mode);
     --}
     --
     - void *read_blob_entry(const struct cache_entry *ce, size_t *size)
     - {
     - 	enum object_type type;
     -@@ entry.c: static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
     - 			  symlink ? ".merge_link_XXXXXX" : ".merge_file_XXXXXX");
     - 		return mkstemp(path);
     - 	} else {
     --		return create_file(path, !symlink ? ce->ce_mode : 0666);
     -+		return create_checkout_file(path, !symlink ? ce->ce_mode : 0666);
     - 	}
     - }
     - 
     -
     - ## entry.h ##
     -@@ entry.h: struct checkout {
     - };
     - #define CHECKOUT_INIT { .base_dir = "" }
     - 
     -+#ifndef create_checkout_file
     -+static inline int create_checkout_file(const char *path, unsigned int mode)
     -+{
     -+	return open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
     -+}
     -+#endif
     -+
     - #define TEMPORARY_FILENAME_LENGTH 25
       /*
     -  * Write the contents from ce out to the working tree.
     -
     - ## parallel-checkout.c ##
     -@@ parallel-checkout.c: static int close_and_clear(int *fd)
     - void write_pc_item(struct parallel_checkout_item *pc_item,
     - 		   struct checkout *state)
     - {
     --	unsigned int mode = (pc_item->ce->ce_mode & 0100) ? 0777 : 0666;
     - 	int fd = -1, fstat_done = 0;
     - 	struct strbuf path = STRBUF_INIT;
     - 	const char *dir_sep;
     -@@ parallel-checkout.c: void write_pc_item(struct parallel_checkout_item *pc_item,
     - 		goto out;
     - 	}
     - 
     --	fd = open(path.buf, O_WRONLY | O_CREAT | O_EXCL, mode);
     -+	fd = create_checkout_file(path.buf, pc_item->ce->ce_mode);
     +  * Does the pathname map to the local named pipe filesystem?
     +  * That is, does it have a "//./pipe/" prefix?
     +@@ compat/mingw.c: int mingw_open (const char *filename, int oflags, ...)
     + 	int fd, create = (oflags & (O_CREAT | O_EXCL)) == (O_CREAT | O_EXCL);
     + 	wchar_t wfilename[MAX_PATH];
     + 	open_fn_t open_fn;
     +-	WIN32_FILE_ATTRIBUTE_DATA fdata;
       
     - 	if (fd < 0) {
     - 		if (errno == EEXIST || errno == EISDIR) {
     -
     - ## t/helper/test-path-utils.c ##
     -@@
     + 	DECLARE_PROC_ADDR(ntdll.dll, NTSTATUS, NTAPI, RtlGetLastNtStatus, void);
       
     - #include "test-tool.h"
     - #include "abspath.h"
     -+#include "entry.h"
     - #include "environment.h"
     - #include "path.h"
     - #include "read-cache-ll.h"
     -@@ t/helper/test-path-utils.c: int cmd__path_utils(int argc, const char **argv)
     - 		return !!res;
     - 	}
     +@@ compat/mingw.c: int mingw_open (const char *filename, int oflags, ...)
     + 		open_fn = mingw_open_append;
     + 	else if (!(oflags & ~(O_ACCMODE | O_NOINHERIT)))
     + 		open_fn = mingw_open_existing;
     ++	else if (create && !is_local_named_pipe_path(filename) &&
     ++		 strcmp(filename, "/dev/null"))
     ++		open_fn = mingw_open_create_new;
     + 	else
     + 		open_fn = _wopen;
       
     -+	if (argc == 3 && !strcmp(argv[1], "create-checkout-file")) {
     -+		int fd = create_checkout_file(argv[2], 0100644);
     -+
     -+		if (fd < 0)
     -+			return errno == EEXIST ? 1 : 2;
     -+		return close(fd) ? 2 : 0;
     -+	}
     -+
     - 	if (argc > 1 && !strcmp(argv[1], "protect_ntfs_hfs"))
     - 		return !!protect_ntfs_hfs_benchmark(argc - 1, argv + 1);
     +@@ compat/mingw.c: int mingw_open (const char *filename, int oflags, ...)
     + 	else if (xutftowcs_path(wfilename, filename) < 0)
     + 		return -1;
       
     -
     - ## t/t0050-filesystem.sh ##
     -@@ t/t0050-filesystem.sh: test_expect_success CASE_INSENSITIVE_FS 'checkout with no pathspec and a case in
     - 	)
     - '
     +-	/*
     +-	 * When `symlink` exists and is a symbolic link pointing to a
     +-	 * non-existing file, `_wopen(symlink, O_CREAT | O_EXCL)` would
     +-	 * create that file. Not what we want: Linux would say `EEXIST`
     +-	 * in that instance, which is therefore what Git expects.
     +-	 */
     +-	if (create &&
     +-	    GetFileAttributesExW(wfilename, GetFileExInfoStandard, &fdata) &&
     +-	    (fdata.dwFileAttributes & FILE_ATTRIBUTE_REPARSE_POINT)) {
     +-		errno = EEXIST;
     +-		return -1;
     +-	}
     +-
     + 	fd = open_fn(wfilename, oflags, mode);
       
     -+test_expect_success 'exclusive checkout creation leaves existing files alone' '
     -+	echo original >expect &&
     -+	test-tool path-utils create-checkout-file new-leaf &&
     -+	cat expect >new-leaf &&
     -+	test_expect_code 1 test-tool path-utils create-checkout-file new-leaf &&
     -+	test_cmp expect new-leaf
     -+'
     -+
     -+test_expect_success SYMLINKS 'exclusive checkout creation rejects a dangling symlink' '
     -+	ln -s missing-target dangling-leaf &&
     -+	test_expect_code 1 test-tool path-utils create-checkout-file dangling-leaf &&
     -+	test -L dangling-leaf &&
     -+	test_path_is_missing missing-target
     -+'
     -+
     - test_done
     + 	/*
     +-	 * Internally, `_wopen()` uses the `CreateFile()` API with CREATE_NEW,
     +-	 * which may error out with ERROR_ACCESS_DENIED and an NtStatus of
     +-	 * STATUS_DELETE_PENDING when the file is scheduled for deletion via
     +-	 * `DeleteFileW()`. The file essentially exists, so we map errno to
     +-	 * EEXIST instead of EACCESS so that callers don't have to special-case
     +-	 * this.
     ++	 * Creating a file with CREATE_NEW may error out with
     ++	 * ERROR_ACCESS_DENIED and an NtStatus of STATUS_DELETE_PENDING when
     ++	 * the file is scheduled for deletion via `DeleteFileW()`. The file
     ++	 * essentially exists, so we map errno to EEXIST instead of EACCESS so
     ++	 * that callers don't have to special-case this.
     + 	 *
     + 	 * This fixes issues for example with the lockfile interface when one
     + 	 * process has a lock that it is about to commit or release while
     +@@ compat/mingw.c: int mingw_open (const char *filename, int oflags, ...)
     + 		 * again *without* the O_CREAT flag (that corresponds to the
     + 		 * CREATE_ALWAYS flag of CreateFile()).
     + 		 */
     +-		if (fd < 0 && errno == EACCES)
     ++		if (fd < 0 && errno == EACCES && !create)
     + 			fd = open_fn(wfilename, oflags & ~O_CREAT, mode);
     + 		if (fd >= 0 && set_hidden_flag(wfilename, 1))
     + 			warning("could not mark '%s' as hidden.", filename);


 compat/mingw.c | 101 +++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 80 insertions(+), 21 deletions(-)

diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..9432f8fdcd 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -817,6 +817,77 @@ static int mingw_open_existing(const wchar_t *filename, int oflags, ...)
 	return fd;
 }
 
+/*
+ * Create a new file, failing with EEXIST if anything is already at the path.
+ *
+ * When the path is a symbolic link to a non-existing file, `_wopen()` would
+ * follow it and create that file. Not what we want: Linux would say `EEXIST`
+ * in that instance, which is therefore what Git expects. CREATE_NEW together
+ * with FILE_FLAG_OPEN_REPARSE_POINT does not follow the link.
+ */
+static int mingw_open_create_new(const wchar_t *filename, int oflags, ...)
+{
+	SECURITY_ATTRIBUTES security_attributes = {
+		.nLength = sizeof(security_attributes),
+		.bInheritHandle = !(oflags & O_NOINHERIT),
+	};
+	HANDLE handle;
+	DWORD access;
+	va_list args;
+	int fd, mode;
+
+	/* only these flags are supported */
+	if ((oflags & ~(O_ACCMODE | O_NOINHERIT)) != (O_CREAT | O_EXCL)) {
+		errno = ENOSYS;
+		return -1;
+	}
+
+	va_start(args, oflags);
+	mode = va_arg(args, int);
+	va_end(args);
+
+	switch (oflags & O_ACCMODE) {
+	case O_RDWR:
+		access = GENERIC_READ | GENERIC_WRITE;
+		break;
+	case O_WRONLY:
+		access = GENERIC_WRITE;
+		break;
+	default:
+		access = GENERIC_READ;
+		break;
+	}
+
+	/* Like `_wopen()`, do not share the file for deletion. */
+	handle = CreateFileW(filename, access,
+			     FILE_SHARE_WRITE | FILE_SHARE_READ,
+			     &security_attributes, CREATE_NEW,
+			     FILE_FLAG_OPEN_REPARSE_POINT |
+			     ((mode & S_IWUSR) ? FILE_ATTRIBUTE_NORMAL :
+						 FILE_ATTRIBUTE_READONLY),
+			     NULL);
+	if (handle == INVALID_HANDLE_VALUE) {
+		DWORD err = GetLastError();
+
+		/* See `mingw_open_append()` for why we have this conversion. */
+		if (err == ERROR_INVALID_PARAMETER)
+			err = ERROR_PATH_NOT_FOUND;
+
+		errno = err_win_to_posix(err);
+		return -1;
+	}
+
+	fd = _open_osfhandle((intptr_t)handle, oflags | O_BINARY);
+	if (fd < 0) {
+		int saved_errno = errno;
+
+		CloseHandle(handle);
+		DeleteFileW(filename);
+		errno = saved_errno;
+	}
+	return fd;
+}
+
 /*
  * Does the pathname map to the local named pipe filesystem?
  * That is, does it have a "//./pipe/" prefix?
@@ -840,7 +911,6 @@ int mingw_open (const char *filename, int oflags, ...)
 	int fd, create = (oflags & (O_CREAT | O_EXCL)) == (O_CREAT | O_EXCL);
 	wchar_t wfilename[MAX_PATH];
 	open_fn_t open_fn;
-	WIN32_FILE_ATTRIBUTE_DATA fdata;
 
 	DECLARE_PROC_ADDR(ntdll.dll, NTSTATUS, NTAPI, RtlGetLastNtStatus, void);
 
@@ -857,6 +927,9 @@ int mingw_open (const char *filename, int oflags, ...)
 		open_fn = mingw_open_append;
 	else if (!(oflags & ~(O_ACCMODE | O_NOINHERIT)))
 		open_fn = mingw_open_existing;
+	else if (create && !is_local_named_pipe_path(filename) &&
+		 strcmp(filename, "/dev/null"))
+		open_fn = mingw_open_create_new;
 	else
 		open_fn = _wopen;
 
@@ -865,28 +938,14 @@ int mingw_open (const char *filename, int oflags, ...)
 	else if (xutftowcs_path(wfilename, filename) < 0)
 		return -1;
 
-	/*
-	 * When `symlink` exists and is a symbolic link pointing to a
-	 * non-existing file, `_wopen(symlink, O_CREAT | O_EXCL)` would
-	 * create that file. Not what we want: Linux would say `EEXIST`
-	 * in that instance, which is therefore what Git expects.
-	 */
-	if (create &&
-	    GetFileAttributesExW(wfilename, GetFileExInfoStandard, &fdata) &&
-	    (fdata.dwFileAttributes & FILE_ATTRIBUTE_REPARSE_POINT)) {
-		errno = EEXIST;
-		return -1;
-	}
-
 	fd = open_fn(wfilename, oflags, mode);
 
 	/*
-	 * Internally, `_wopen()` uses the `CreateFile()` API with CREATE_NEW,
-	 * which may error out with ERROR_ACCESS_DENIED and an NtStatus of
-	 * STATUS_DELETE_PENDING when the file is scheduled for deletion via
-	 * `DeleteFileW()`. The file essentially exists, so we map errno to
-	 * EEXIST instead of EACCESS so that callers don't have to special-case
-	 * this.
+	 * Creating a file with CREATE_NEW may error out with
+	 * ERROR_ACCESS_DENIED and an NtStatus of STATUS_DELETE_PENDING when
+	 * the file is scheduled for deletion via `DeleteFileW()`. The file
+	 * essentially exists, so we map errno to EEXIST instead of EACCESS so
+	 * that callers don't have to special-case this.
 	 *
 	 * This fixes issues for example with the lockfile interface when one
 	 * process has a lock that it is about to commit or release while
@@ -910,7 +969,7 @@ int mingw_open (const char *filename, int oflags, ...)
 		 * again *without* the O_CREAT flag (that corresponds to the
 		 * CREATE_ALWAYS flag of CreateFile()).
 		 */
-		if (fd < 0 && errno == EACCES)
+		if (fd < 0 && errno == EACCES && !create)
 			fd = open_fn(wfilename, oflags & ~O_CREAT, mode);
 		if (fd >= 0 && set_hidden_flag(wfilename, 1))
 			warning("could not mark '%s' as hidden.", filename);

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
