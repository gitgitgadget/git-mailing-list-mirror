Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665873;
	b=tc4RPGDTE+FbLEMoRbs2hJZQNmFdyECHJ6xmsE2MouG+97NGFGweQ87nJXYLPb0LxNBr
	 fzR7eHhjVLAA43VR93RILcTBjVHFC0qE2feH8pdjgVWJ+od0SFQyGIgAoMgyWeQ1tohwr
	 U+7hx7raDQL3yTtlhmraAVTwYpx3DYg2BBl4ynoehzMNGqicOAsAUmT/lya6Udgpc1TPa
	 mgHj/XPW3rgbys5fc2clBQ6EBKtdj+eZbrbStFaIdJ0kk2HMt3HMRmIz5ScPNAyJoN3+d
	 tB33nzPAdFlbpLRtZbChtIEEVwbl2G3VCdncY3D8844m+ZmAMSNzxkm3nk8WSWKZXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=d8r/sz4kL3nhxXOWoNEe7JwY/rkVlvU6V8A6xdCqjso=;
	b=2JN70Klb+vQIgGGRwDHCpNQrXsa9qpaDnXzMMdrR3qPDQeeZVHj7uPGnOBu4A+s5EJws
	 tY6FPiHeADzit7J2DgfR00KPeVGko7dvzjwhKCbLsjXgzomBJcDSaCXmUhN0QIboOCBml
	 CMfF4Go2B7kcd13Dag8+Q4uQZlaEFnZy/AbSlGPYIFXhtkDShAvwaJif0hAjNH9gUq9eD
	 9GTz/FbgWptowFCwZfBieliVom58YKgjxqEzmCiCK55zt8Y635oJFDvwhhoDP81RxNgli
	 D9ysfdLgo1oqVxB6kmvP0z4uk6Jwz0yKyf48WPUHCFv4a53u41do/dem1KrbV2RX+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGICbFbs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B220606A683
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 21:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B220606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGICbFbs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso4103818eec.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 13:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665872; x=1799270672; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d8r/sz4kL3nhxXOWoNEe7JwY/rkVlvU6V8A6xdCqjso=;
        b=jGICbFbsvx4GRn7qupFnk88LEPwUaYLy+u6qRxJvwKIKuWsueVVdwND+DQTSHIgBYp
         DFzHNnCcdn43jlNZWJ94aYBlWRue8RPEHPWwmnjruF/gqsWpdYI2BEG75V1uJBfzh59h
         agnWmuTZVxJNOZXNUDQ3OEvhTX1/5yYIl85DTdvKB/aCVTTph0XP33OPYI3vaULxybuN
         oy/upyRpCo3dj92pghBiH3NE5jdDVq+frZVzyzwokXT0cuYBEuiwu4x1iQcAeZGdtFH2
         V+WWkuV4V1/YNfPln2q042mP+daRsj78U2vqIsgUn3xxfIQoR9OIr562oe6zWK3Higzs
         dU9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665872; x=1799270672;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8r/sz4kL3nhxXOWoNEe7JwY/rkVlvU6V8A6xdCqjso=;
        b=UnVpKbXUT59hGX5+7YN9tnWaG1E/sHO0qdCCp2ed9WwZogLxy+ZcLxQpvGFOcfdDn+
         8UHbXsvlnhlSX7gEO6zCwoonutgK/IN/uJW1shS0xogtQgmzhv6NAwApY6iTRRt0ZSIf
         xsl4fU5pWHFM5sO6Ou4lYwDxvjjMCye0Y6EuLgDm50dqHMt0q6ZzqlHh/2iyknRvS/oI
         ViXKkSpq8mo8vVj44PctmVuse5wXBh8HtpBXSKxUyZwyYvYajo42qkF/h+B5G9p0+Cpl
         NtolcHV9509cNL0qvpRUFZnXls2GxKzhon77WHUom3XWsJvjxTIQ9L0Ce19OnUd6OLrS
         36cQ==
X-Gm-Message-State: AB4q+uEuL43jvQeu8B6ks68i9na/vKRJVy1d9+Y0SFF5MBr3AW81ieVv
	MNKSh4dymIsgSw3xN49W4cU+cnLCCFMhaJlTb9BSnrqW4kCyP6GACLf849+F/Q==
X-Gm-Gg: AZFdTZe5XBgpTGygvZSdHxUo8pOWrmUQxSJd/yryAQFxj9HrMmFxvogxRaNIgjQFE4E
	V1ulL7MiokTIJbgT9LuIGz6sp9vKnG4zhT8B29oTIG5k5Zp7ZaZ0bBqiVjuL0d1b56XVqtEa97L
	eLlIofvRG5fVhrG05A3R76BZHvZxuyi3gL8tc+z+aoTDbDJP66s4245daDRoNa0K0yCqxq8UB2u
	DZ1uwFrsBoBt5albOG8M0R2vzdo3NlpB0vvSbullL+dvD7ENH6/5MkKrmQEY5Yhzit1FUrzM7tt
	kEq9BDdY6VkHlV1k6nzh6sO2F7dhITwX3TbdUtYtt3pb9eoWFcuNDdwsFcLu/yCoWtLH5iQA5Xp
	5Io3Anu0Ne914TUAjHToBFlCn5H0ptq9toWJR9L19aitsEx0XUoZ24htd9aDLng/N8uGP/sBhsF
	rdNpMl8gnYFcgOKHQtdkWsjHdja3d9QRF+hCkqP7niKgGHdz/3g4ra3SD0eN6qleIS7CMkbfICR
	f+5kg0A/yti7d5/t2wAgxxRZGdPV047vv3j3b8OSubL2f6oExlm3fCEK96SZwqRS8Imfg+BAJI7
	9wXWzVkt0vKfCIo0Zau/oByd9+m/L1Ts/F8wTJCt9Ij+qtf3gkXq/If/bRWYzbqe+1ecjv4Rh7c
	=
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr46574731eec.4.1798665871817;
        Wed, 30 Dec 2026 13:24:31 -0800 (PST)
Received: from [127.0.0.1] ([20.169.110.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm58628762eec.14.2026.12.30.13.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:24:31 -0800 (PST)
Message-Id: <pull.2393.v3.git.1798665870600.gitgitgadget@gmail.com>
In-Reply-To: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 21:24:30 +0000
Subject: [PATCH v3] mingw: avoid lstat() after writing checkout files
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
    Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>,
    "brian m. carlson" <sandals@crustytoothpaste.net>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>,
    Alexandre Zollinger Chohfi <alzollin@microsoft.com>

From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Since 34779c535c (Windows: Skip fstat/lstat optimization in
write_entry(), 2009-04-20), on Windows we `lstat()` every file after
closing it, because closing it can still change its timestamps on
that platform.

There is a little-known trick to stop that behavior, see
https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-setfiletime:

  To prevent file operations using the given handle from modifying the
  last write time, call `SetFileTime` immediately after opening the
  file handle and pass a `FILETIME` structure that has both the
  `dwLowDateTime` and `dwHighDateTime` members set to 0xFFFFFFFF.

Let's do just that, after the last write, replacing the previous
`fstat_is_reliable()` logic.

On NTFS with Defender, checking out nodejs/node (about 52,000 files)
goes from 50.5s to 45.5s. On a drive with fewer filters there is no
difference.

Helped-by: Johannes Sixt <j6t@kdbg.org>
Assisted-by: GitHub Copilot (Claude Opus 5.5, Claude Opus 5.6)
Co-authored-by: Johannes Schindelin <johannes.schindelin@gmx.de>
Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
---
    mingw: avoid lstat() after writing checkout files
    
    Changes since v2:
    
     * Johannes Schindelin worked on this version with me. He renamed
       fstat_written() to fstat_after_last_write(), put the plain fstat()
       case first, rewrote much of the commit message and changed the test
       to use genzeros. We're both confident that this one is good to merge.
     * The comment in the Windows function no longer mentions
       UNRELIABLE_FSTAT, as Johannes Sixt asked.
     * The Co-authored-by for Copilot is gone, and an Assisted-by trailer
       names the tool and models instead.
    
    I said I'd wait for Junio before sending a new version. Johannes talked
    me into sending it now, so blame him :-) My question still stands
    though, and I'm fine with holding this if the answer is no.
    
    Changes since v1:
    
     * fstat_written() replaces fstat_is_reliable(), so entry.c doesn't need
       conditional compilation.
     * The test reuses the existing repository, and uses --exit-code instead
       of --quiet so that a failure shows the output.
     * Corrected the commit message. v1 called the second drive "plain
       NTFS", but Defender runs there too, with fewer other filters. The
       numbers are the same, and were measured with v1.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2393%2Fazchohfi%2Fmingw-fstat-checkout-files-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2393/azchohfi/mingw-fstat-checkout-files-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2393

Range-diff vs v2:

 1:  e5e8a240f0 ! 1:  9879a78a54 mingw: avoid lstat() after writing checkout files
     @@ Commit message
          mingw: avoid lstat() after writing checkout files
      
          Since 34779c535c (Windows: Skip fstat/lstat optimization in
     -    write_entry(), 2009-04-20), Git on Windows calls lstat() after closing
     -    each checked-out file instead of using the stat data from the open
     -    handle. This is because Windows may update the file's timestamps when
     -    the handle is closed, making an earlier fstat() potentially inaccurate.
     +    write_entry(), 2009-04-20), on Windows we `lstat()` every file after
     +    closing it, because closing it can still change its timestamps on
     +    that platform.
      
     -    That extra lookup adds up during large checkouts. Each lstat() costs
     -    around 140 microseconds on an NTFS system drive with Defender and
     -    several other file system filters, compared to about 20 microseconds on
     -    another NTFS drive that has Defender but fewer other filters.
     +    There is a little-known trick to stop that behavior, see
     +    https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-setfiletime:
      
     -    Windows provides a way to prevent further last-write time updates
     -    through an open handle. Setting the last-write time to -1 with
     -    SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
     -    makes the timestamps read from that handle final.
     +      To prevent file operations using the given handle from modifying the
     +      last write time, call `SetFileTime` immediately after opening the
     +      file handle and pass a `FILETIME` structure that has both the
     +      `dwLowDateTime` and `dwHighDateTime` members set to 0xFFFFFFFF.
      
     -    Use this to read the stat data after the last write and before closing
     -    checkout files, avoiding the subsequent lstat(). If freezing the
     -    timestamp or reading the stat data fails, fall back to the existing
     -    lstat() path.
     +    Let's do just that, after the last write, replacing the previous
     +    `fstat_is_reliable()` logic.
      
     -    Do this in a new fstat_written(), which replaces fstat_is_reliable(). By
     -    default it is a plain fstat(), and with UNRELIABLE_FSTAT it fails, so
     -    that the caller uses lstat() as before.
     -
     -    For regular files, Git's Windows fstat() and lstat() return matching
     -    values for the fields used by the index: size, mode, modification time
     -    and creation time. This was also verified on 1,080 files ranging from 0
     -    to 16 MB, with the values matching both immediately after closing and
     -    several seconds later.
     -
     -    For a sequential `git worktree add` of nodejs/node (about 52,000 files),
     -    the results were:
     -
     -    - NTFS system drive with Defender: 50.5s to 45.5s (10% faster in the
     -      paired run, with improvements ranging from 5% to 10% across runs).
     -    - The other NTFS drive: 22.2s to 22.2s (within noise).
     -    - Git for Windows with fscache enabled, on the system drive: 46.7s to
     -      43.3s (7% faster, in all 8 paired runs).
     -
     -    Parallel checkout workers use the same code path and benefit as well.
     -
     -    Add a test that checks out both a small and a large file, then verifies
     -    that `git diff-files` reports no changes. This guards against recording
     -    incorrect stat data in the index.
     -
     -    The change is limited to Windows. Linux and macOS keep the existing
     -    behavior.
     +    On NTFS with Defender, checking out nodejs/node (about 52,000 files)
     +    goes from 50.5s to 45.5s. On a drive with fewer filters there is no
     +    difference.
      
     +    Helped-by: Johannes Sixt <j6t@kdbg.org>
     +    Assisted-by: GitHub Copilot (Claude Opus 5.5, Claude Opus 5.6)
     +    Co-authored-by: Johannes Schindelin <johannes.schindelin@gmx.de>
          Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     -    Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
      
       ## compat/mingw-posix.h ##
      @@ compat/mingw-posix.h: struct mingw_stat {
       int mingw_lstat(const char *file_name, struct stat *buf);
       int mingw_stat(const char *file_name, struct stat *buf);
       int mingw_fstat(int fd, struct stat *buf);
     -+int mingw_fstat_written(int fd, struct stat *buf);
     -+#define fstat_written mingw_fstat_written
     ++int mingw_fstat_after_last_write(int fd, struct stat *buf);
     ++#define fstat_after_last_write mingw_fstat_after_last_write
       #ifdef fstat
       #undef fstat
       #endif
     @@ compat/mingw.c: int mingw_fstat(int fd, struct stat *buf)
       	}
       }
       
     -+int mingw_fstat_written(int fd, struct stat *buf)
     ++int mingw_fstat_after_last_write(int fd, struct stat *buf)
      +{
      +	HANDLE fh = (HANDLE)_get_osfhandle(fd);
      +	/* -1: do not update the last-write time through this handle */
      +	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
      +
      +	/*
     -+	 * Windows only promises that the time stamps are right once the
     -+	 * handle that changed the file is closed, which is why fstat() is
     -+	 * not trusted (UNRELIABLE_FSTAT). The caller is done writing, so ask
     -+	 * the file system not to update the last-write time again through
     -+	 * this handle; then the value read now is the one that lstat() would
     -+	 * see after the close.
     ++	 * Windows only promises that the timestamps are correct once the
     ++	 * handle that changed the file is closed, so a plain fstat() is not
     ++	 * enough here. The caller is done writing, so ask the file system not
     ++	 * to update the last-write time again through this handle; then the
     ++	 * value read now is the one that lstat() would see after the close.
      +	 */
      +	if (fh == INVALID_HANDLE_VALUE ||
      +	    (GetFileType(fh) & ~FILE_TYPE_REMOTE) != FILE_TYPE_DISK ||
     @@ entry.c: static int open_output_fd(char *path, const struct cache_entry *ce, int
      -		return !fstat(fd, st);
      -	}
      +	if (state->refresh_cache && !state->base_dir_len)
     -+		return !fstat_written(fd, st);
     ++		return !fstat_after_last_write(fd, st);
       	return 0;
       }
       
     @@ git-compat-util.h: int git_regcomp(regex_t *preg, const char *pattern, int cflag
       # define FORCE_DIR_SET_GID 0
       #endif
       
     +-#ifdef UNRELIABLE_FSTAT
     +-#define fstat_is_reliable() 0
      +/*
      + * Stat a file that this process has just written, such that the result stays
      + * what lstat() sees after the file is closed. Returns -1 if that cannot be
      + * promised, and the caller has to lstat() the file after closing it.
      + */
     -+#ifndef fstat_written
     - #ifdef UNRELIABLE_FSTAT
     --#define fstat_is_reliable() 0
     -+static inline int fstat_written(int fd UNUSED, struct stat *st UNUSED)
     ++#ifndef fstat_after_last_write
     ++#ifndef UNRELIABLE_FSTAT
     ++#define fstat_after_last_write(fd, st) fstat((fd), (st))
     + #else
     +-#define fstat_is_reliable() 1
     ++static inline int fstat_after_last_write(int fd UNUSED, struct stat *st UNUSED)
      +{
      +	return -1;
      +}
     - #else
     --#define fstat_is_reliable() 1
     -+#define fstat_written(fd, st) fstat((fd), (st))
      +#endif
       #endif
       
     @@ t/t2006-checkout-index-basic.sh: test_expect_success 'checkout-index --temp corr
       
      +test_expect_success 'checkout-index -u records the stat data of the written files' '
      +	echo small >small &&
     -+	test_seq 1 200000 >big &&
     ++	test-tool genzeros 1290000 >big &&
      +	git add small big &&
      +	rm small big &&
      +	git checkout-index -u small big &&


 compat/mingw-posix.h            |  2 ++
 compat/mingw.c                  | 20 ++++++++++++++++++++
 entry.c                         |  6 ++----
 git-compat-util.h               | 16 +++++++++++++---
 t/t2006-checkout-index-basic.sh |  9 +++++++++
 5 files changed, 46 insertions(+), 7 deletions(-)

diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
index 2d989fd762..e16a916fda 100644
--- a/compat/mingw-posix.h
+++ b/compat/mingw-posix.h
@@ -374,6 +374,8 @@ struct mingw_stat {
 int mingw_lstat(const char *file_name, struct stat *buf);
 int mingw_stat(const char *file_name, struct stat *buf);
 int mingw_fstat(int fd, struct stat *buf);
+int mingw_fstat_after_last_write(int fd, struct stat *buf);
+#define fstat_after_last_write mingw_fstat_after_last_write
 #ifdef fstat
 #undef fstat
 #endif
diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..00bae6110f 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -1391,6 +1391,26 @@ int mingw_fstat(int fd, struct stat *buf)
 	}
 }
 
+int mingw_fstat_after_last_write(int fd, struct stat *buf)
+{
+	HANDLE fh = (HANDLE)_get_osfhandle(fd);
+	/* -1: do not update the last-write time through this handle */
+	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
+
+	/*
+	 * Windows only promises that the timestamps are correct once the
+	 * handle that changed the file is closed, so a plain fstat() is not
+	 * enough here. The caller is done writing, so ask the file system not
+	 * to update the last-write time again through this handle; then the
+	 * value read now is the one that lstat() would see after the close.
+	 */
+	if (fh == INVALID_HANDLE_VALUE ||
+	    (GetFileType(fh) & ~FILE_TYPE_REMOTE) != FILE_TYPE_DISK ||
+	    !SetFileTime(fh, NULL, NULL, &keep))
+		return -1;
+	return get_file_info_by_handle(fh, buf);
+}
+
 static inline void time_t_to_filetime(time_t t, FILETIME *ft)
 {
 	long long winTime = t * 10000000LL + 116444736000000000LL;
diff --git a/entry.c b/entry.c
index 03959a6c2d..c260d08ebd 100644
--- a/entry.c
+++ b/entry.c
@@ -118,10 +118,8 @@ static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
 int fstat_checkout_output(int fd, const struct checkout *state, struct stat *st)
 {
 	/* use fstat() only when path == ce->name */
-	if (fstat_is_reliable() &&
-	    state->refresh_cache && !state->base_dir_len) {
-		return !fstat(fd, st);
-	}
+	if (state->refresh_cache && !state->base_dir_len)
+		return !fstat_after_last_write(fd, st);
 	return 0;
 }
 
diff --git a/git-compat-util.h b/git-compat-util.h
index e2d7a2d4ad..279ba80ee4 100644
--- a/git-compat-util.h
+++ b/git-compat-util.h
@@ -1017,10 +1017,20 @@ int git_regcomp(regex_t *preg, const char *pattern, int cflags);
 # define FORCE_DIR_SET_GID 0
 #endif
 
-#ifdef UNRELIABLE_FSTAT
-#define fstat_is_reliable() 0
+/*
+ * Stat a file that this process has just written, such that the result stays
+ * what lstat() sees after the file is closed. Returns -1 if that cannot be
+ * promised, and the caller has to lstat() the file after closing it.
+ */
+#ifndef fstat_after_last_write
+#ifndef UNRELIABLE_FSTAT
+#define fstat_after_last_write(fd, st) fstat((fd), (st))
 #else
-#define fstat_is_reliable() 1
+static inline int fstat_after_last_write(int fd UNUSED, struct stat *st UNUSED)
+{
+	return -1;
+}
+#endif
 #endif
 
 /* usage.c: only to be used for testing BUG() implementation (see test-tool) */
diff --git a/t/t2006-checkout-index-basic.sh b/t/t2006-checkout-index-basic.sh
index 6538a24c95..af53f4b17f 100755
--- a/t/t2006-checkout-index-basic.sh
+++ b/t/t2006-checkout-index-basic.sh
@@ -107,4 +107,13 @@ test_expect_success 'checkout-index --temp correctly reports error for submodule
 	test_grep "cannot create temporary submodule sub" stderr
 '
 
+test_expect_success 'checkout-index -u records the stat data of the written files' '
+	echo small >small &&
+	test-tool genzeros 1290000 >big &&
+	git add small big &&
+	rm small big &&
+	git checkout-index -u small big &&
+	git diff-files --exit-code -- small big
+'
+
 test_done

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
