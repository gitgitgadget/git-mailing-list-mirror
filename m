Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503530;
	b=l8qOnxB5dZw6yvza9ewhH+ofIGXgoafMETIWEKf7w73b1CxcmHQwSOdRpo65Vyhei9qc
	 ot8/iVPTV4NL+cXG4BgaQjTqgvU+LJNqXRc8SPkJ9uOgnfy6hpw0/9kErHTAbnPhtgMFf
	 hll3eV/tNottra8NBBhovknc7JXpSbEfwkRwtPt9OlbD2T2DjPllZ197m83OLCGXX+pAI
	 +V1umaQPAwJU3xwOIW0oVySID1XUWLzFN21zWJ7mPbtdPCmEaiHmhUyt/ViFHZSEKpriC
	 /HEzQXj52MO0Je5tnmEjqweSV6i4miaOUtQr1HRXJ2VLasZpl7mLOXKm2JYO2QnSp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=KkWF6vfwdyhhhm5agRXN7DtTHk7rUj10dhLKq45tW8s=;
	b=yFnX64QSQ8HSStJzwETTPl/WkgnDE+lrz71W6dXrz3xub1bOl+OEMOHPyAgn6It1TbsZ
	 G4rqPU+D9VzhVfS+kUFSi22FUDAlhFh86S+mjRLuxgJxr/TXYymwe3S+PMDDq6mdeTv45
	 5uVaFZ+X0SvrIhCW/Zd2v0GKJ57CpEImwN6AGC7qXU1YJtCFXNcg7sATdYhVNxrE2Gu8t
	 My+wauhV1bPtlGo0dXP30F8l+BsM3FOrU4n8tFW3nhHd83/O9HzVQqERbeyLnU4vpRjE+
	 HRbpavcZZJzJaaR88P7T2VeHt9R9k1wp99atMLYF/EKPdqQ181Qtax0sFtn+neWspjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2HzpNIV;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0108C606A686
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 00:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0108C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2HzpNIV
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9247e3ea98cso52290796d6.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 16:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503529; x=1799108329; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KkWF6vfwdyhhhm5agRXN7DtTHk7rUj10dhLKq45tW8s=;
        b=W2HzpNIVFgAOE2e2c5xXAuVXkxfZ/JzXAdWCuwbFyCcBo0paPC4v51O3QI5q9NC2qs
         96G+KRr0ZPwoCZK89ntp8KliQCBiCvih3ljsl8ciMJKsMwxbDVdX4/M3cwe0wsSLCvuy
         Zp+CMzR6mFFdoV74JpO9anX+Vp9W3cQRD6kNOHsazmqLCBTYBaKa8Hln+W9pLK7IFMQa
         RtBYRTyDpkQT+e9hHDrzojxLDVeGOr9YZzXtEVnG+9yqZeGrAfdyz44Sm2hlZuBlKjoR
         4a1bCFQdU0vJu9TSpBrNfTENeFOgP6TAVS7ArDKujXTxLOwVl3lB6Ms1OFy5X+b5EbY0
         8Sqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503529; x=1799108329;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KkWF6vfwdyhhhm5agRXN7DtTHk7rUj10dhLKq45tW8s=;
        b=li186ZS16zHNOCkOCsx+68Dldf29ZH47NTwhS44dgsoOX9Xc400MbnZlukImAIwu3Y
         DqA12yQAjucr20fAadKTegbw4U1q5i/YORDF8TuyEPSIHVO9sEoDsUY1tfhmtvqPvWVl
         CnOcTvf7fBx2NEyGlvI50P8ARNfrQxQb58xpjyn8VFOG093F285VrezFLzrsNfr9H/qb
         eTo+aey+NAdbLm8jLqBQl+28wWih7rP8nUmqmwJ+vAKmx4U05O0zU1kZ2t4g+SVb7gME
         oGC1kD477cZZUnHLJZ6LuyAIJaXYPly1LXyJuP/mu8+vD1wQcGI3seIKtxprYb8d2H8T
         xZdA==
X-Gm-Message-State: AB4q+uG3UVAIiGSwTPzGt1iARNOyazgHN7INAefNHl7V1Ke78/uVyfqR
	PU5FEAjxJkLz1SudSpqOz7z+4+O9vTXKT+RhwJjKc8QUmOaSPVA8oWYk8XoZuNfT
X-Gm-Gg: AZFdTZfWsEqwscg68czRBzlExcXGNPAaaKgDkkpzlbOVcUE+KPSzNEoZzN+Q+e0QlwF
	vg2GtPwrf0PAEGfn83VdXr5YuhHg+yeVrrv81izl7oLAI3h45c5MCnNEZKtPxGZJbp5W7ARo5kj
	O9/3HEMS/evj4OijVMTc6PZ16kFZYc54UAFidxx0eMFHvUPLwAEeMCpWA3RHxj6l1Mqx+Z83rs8
	oUeZSUyWcdKDSsTWCzUp1N0kMgxwlmCkgpBP3h0ZqXGym5aErJHAO8Zp3oiSxRWWceNHPHQ3oKX
	2mN39HAv60O04G9d8LdhQdPVKeNbsoNFRkF5iuY7Hsikvp7YVHXdR8LBuzOz2rtzzIKKXFEVND0
	lJJtKE2Clu1hFzTIt7ncXOuSAwxljvLX1Qo+By87FOgAg+LTUs4Djr2AWVFG4hgZaY4vu2p6DgZ
	hVKP10mRGQOzKcnVqx19J7jZlAEcIm7iQoVr6tbniFbxbcZ8dRKNhcZMUwgaH2f9gzU/Q14oNQ3
	rUdBpqfRHgc8xKAadqH6RbupDjPHtCnUlQ8v6rdou7Z1fkQfYyBbzVLehDYQNlcyU5MANi2u800
	/aOxWCEcMNTOWfEisYB/pZTFM8uh/MhCpAoeZ19EhSXreDqVNel3iz9JSPJBembMj72x8cHUAOL
	w
X-Received: by 2002:a05:6214:4992:b0:924:880c:7ebc with SMTP id 6a1803df08f44-9249fdd827bmr370607476d6.45.1798503528796;
        Mon, 28 Dec 2026 16:18:48 -0800 (PST)
Received: from [127.0.0.1] ([172.214.37.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm224720866d6.21.2026.12.28.16.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:18:48 -0800 (PST)
Message-Id: <pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
In-Reply-To: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 00:18:47 +0000
Subject: [PATCH v2] mingw: avoid lstat() after writing checkout files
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

Since 34779c535c (Windows: Skip fstat/lstat optimization in
write_entry(), 2009-04-20), Git on Windows calls lstat() after closing
each checked-out file instead of using the stat data from the open
handle. This is because Windows may update the file's timestamps when
the handle is closed, making an earlier fstat() potentially inaccurate.

That extra lookup adds up during large checkouts. Each lstat() costs
around 140 microseconds on an NTFS system drive with Defender and
several other file system filters, compared to about 20 microseconds on
another NTFS drive that has Defender but fewer other filters.

Windows provides a way to prevent further last-write time updates
through an open handle. Setting the last-write time to -1 with
SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
makes the timestamps read from that handle final.

Use this to read the stat data after the last write and before closing
checkout files, avoiding the subsequent lstat(). If freezing the
timestamp or reading the stat data fails, fall back to the existing
lstat() path.

Do this in a new fstat_written(), which replaces fstat_is_reliable(). By
default it is a plain fstat(), and with UNRELIABLE_FSTAT it fails, so
that the caller uses lstat() as before.

For regular files, Git's Windows fstat() and lstat() return matching
values for the fields used by the index: size, mode, modification time
and creation time. This was also verified on 1,080 files ranging from 0
to 16 MB, with the values matching both immediately after closing and
several seconds later.

For a sequential `git worktree add` of nodejs/node (about 52,000 files),
the results were:

- NTFS system drive with Defender: 50.5s to 45.5s (10% faster in the
  paired run, with improvements ranging from 5% to 10% across runs).
- The other NTFS drive: 22.2s to 22.2s (within noise).
- Git for Windows with fscache enabled, on the system drive: 46.7s to
  43.3s (7% faster, in all 8 paired runs).

Parallel checkout workers use the same code path and benefit as well.

Add a test that checks out both a small and a large file, then verifies
that `git diff-files` reports no changes. This guards against recording
incorrect stat data in the index.

The change is limited to Windows. Linux and macOS keep the existing
behavior.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
---
    mingw: avoid lstat() after writing checkout files
    
    Changes since v1:
    
     * fstat_written() replaces fstat_is_reliable(), so entry.c doesn't need
       conditional compilation.
     * The test reuses the existing repository, and uses --exit-code instead
       of --quiet so that a failure shows the output.
     * Corrected the commit message. v1 called the second drive "plain
       NTFS", but Defender runs there too, with fewer other filters. The
       numbers are the same, and were measured with v1.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2393%2Fazchohfi%2Fmingw-fstat-checkout-files-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2393/azchohfi/mingw-fstat-checkout-files-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2393

Range-diff vs v1:

 1:  1bc14acbd3 ! 1:  e5e8a240f0 mingw: avoid lstat() after writing checkout files
     @@ Metadata
       ## Commit message ##
          mingw: avoid lstat() after writing checkout files
      
     -    Since 34779c535c
     -    (Windows: Skip fstat/lstat optimization in write_entry(), 2009-04-20),
     -    Git on Windows calls lstat() after closing each checked-out file instead
     -    of using the stat data from the open handle. This is because Windows may
     -    update the file's timestamps when the handle is closed, making an
     -    earlier fstat() potentially inaccurate.
     +    Since 34779c535c (Windows: Skip fstat/lstat optimization in
     +    write_entry(), 2009-04-20), Git on Windows calls lstat() after closing
     +    each checked-out file instead of using the stat data from the open
     +    handle. This is because Windows may update the file's timestamps when
     +    the handle is closed, making an earlier fstat() potentially inaccurate.
      
     -    That extra lookup adds up during large checkouts, especially on NTFS
     -    with Defender enabled, where each lstat() costs around 140 microseconds,
     -    compared to about 20 microseconds on plain NTFS.
     +    That extra lookup adds up during large checkouts. Each lstat() costs
     +    around 140 microseconds on an NTFS system drive with Defender and
     +    several other file system filters, compared to about 20 microseconds on
     +    another NTFS drive that has Defender but fewer other filters.
      
          Windows provides a way to prevent further last-write time updates
          through an open handle. Setting the last-write time to -1 with
          SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
          makes the timestamps read from that handle final.
      
     -    Use this to read the stat data before closing checkout files, avoiding
     -    the subsequent lstat(). If freezing the timestamp or reading the stat
     -    data fails, fall back to the existing lstat() path.
     +    Use this to read the stat data after the last write and before closing
     +    checkout files, avoiding the subsequent lstat(). If freezing the
     +    timestamp or reading the stat data fails, fall back to the existing
     +    lstat() path.
     +
     +    Do this in a new fstat_written(), which replaces fstat_is_reliable(). By
     +    default it is a plain fstat(), and with UNRELIABLE_FSTAT it fails, so
     +    that the caller uses lstat() as before.
      
          For regular files, Git's Windows fstat() and lstat() return matching
          values for the fields used by the index: size, mode, modification time
     @@ Commit message
          For a sequential `git worktree add` of nodejs/node (about 52,000 files),
          the results were:
      
     -    - NTFS with Defender: 50.5s to 45.5s (10% faster in the paired run, with
     -      improvements ranging from 5% to 10% across runs).
     -    - Plain NTFS: 22.2s to 22.2s (within noise).
     -    - Git for Windows with fscache enabled: 46.7s to 43.3s (7% faster, in
     -      all 8 paired runs).
     -    - Combined with the checkout file creation optimization: 50.5s to 44.3s
     -      (12% faster).
     +    - NTFS system drive with Defender: 50.5s to 45.5s (10% faster in the
     +      paired run, with improvements ranging from 5% to 10% across runs).
     +    - The other NTFS drive: 22.2s to 22.2s (within noise).
     +    - Git for Windows with fscache enabled, on the system drive: 46.7s to
     +      43.3s (7% faster, in all 8 paired runs).
      
          Parallel checkout workers use the same code path and benefit as well.
      
     @@ Commit message
          behavior.
      
          Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
     +    Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>
      
       ## compat/mingw-posix.h ##
      @@ compat/mingw-posix.h: struct mingw_stat {
       int mingw_lstat(const char *file_name, struct stat *buf);
       int mingw_stat(const char *file_name, struct stat *buf);
       int mingw_fstat(int fd, struct stat *buf);
     -+/*
     -+ * Stat a file that this process has just written, such that the result stays
     -+ * what lstat() sees after the file is closed. Returns -1 if that cannot be
     -+ * promised, and the caller has to lstat() the file after closing it.
     -+ */
      +int mingw_fstat_written(int fd, struct stat *buf);
      +#define fstat_written mingw_fstat_written
       #ifdef fstat
     @@ compat/mingw.c: int mingw_fstat(int fd, struct stat *buf)
      +int mingw_fstat_written(int fd, struct stat *buf)
      +{
      +	HANDLE fh = (HANDLE)_get_osfhandle(fd);
     -+	/* -1: leave the last-write time alone for the rest of this handle's life */
     ++	/* -1: do not update the last-write time through this handle */
      +	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
      +
      +	/*
      +	 * Windows only promises that the time stamps are right once the
      +	 * handle that changed the file is closed, which is why fstat() is
     -+	 * not trusted (UNRELIABLE_FSTAT). Ask the file system not to update
     -+	 * the last-write time again through this handle; then the value read
     -+	 * now is the one that lstat() would see after the close.
     ++	 * not trusted (UNRELIABLE_FSTAT). The caller is done writing, so ask
     ++	 * the file system not to update the last-write time again through
     ++	 * this handle; then the value read now is the one that lstat() would
     ++	 * see after the close.
      +	 */
      +	if (fh == INVALID_HANDLE_VALUE ||
      +	    (GetFileType(fh) & ~FILE_TYPE_REMOTE) != FILE_TYPE_DISK ||
     @@ entry.c: static int open_output_fd(char *path, const struct cache_entry *ce, int
      -	    state->refresh_cache && !state->base_dir_len) {
      -		return !fstat(fd, st);
      -	}
     --	return 0;
     -+	if (!state->refresh_cache || state->base_dir_len)
     -+		return 0;
     -+#ifdef fstat_written
     -+	return !fstat_written(fd, st);
     -+#else
     -+	return fstat_is_reliable() && !fstat(fd, st);
     -+#endif
     ++	if (state->refresh_cache && !state->base_dir_len)
     ++		return !fstat_written(fd, st);
     + 	return 0;
       }
       
     - static int streaming_write_entry(const struct cache_entry *ce, char *path,
     +
     + ## git-compat-util.h ##
     +@@ git-compat-util.h: int git_regcomp(regex_t *preg, const char *pattern, int cflags);
     + # define FORCE_DIR_SET_GID 0
     + #endif
     + 
     ++/*
     ++ * Stat a file that this process has just written, such that the result stays
     ++ * what lstat() sees after the file is closed. Returns -1 if that cannot be
     ++ * promised, and the caller has to lstat() the file after closing it.
     ++ */
     ++#ifndef fstat_written
     + #ifdef UNRELIABLE_FSTAT
     +-#define fstat_is_reliable() 0
     ++static inline int fstat_written(int fd UNUSED, struct stat *st UNUSED)
     ++{
     ++	return -1;
     ++}
     + #else
     +-#define fstat_is_reliable() 1
     ++#define fstat_written(fd, st) fstat((fd), (st))
     ++#endif
     + #endif
     + 
     + /* usage.c: only to be used for testing BUG() implementation (see test-tool) */
      
       ## t/t2006-checkout-index-basic.sh ##
      @@ t/t2006-checkout-index-basic.sh: test_expect_success 'checkout-index --temp correctly reports error for submodule
     @@ t/t2006-checkout-index-basic.sh: test_expect_success 'checkout-index --temp corr
       '
       
      +test_expect_success 'checkout-index -u records the stat data of the written files' '
     -+	git init stat-data &&
     -+	(
     -+		cd stat-data &&
     -+		echo small >small &&
     -+		test_seq 1 200000 >big &&
     -+		git add small big &&
     -+		git commit -m files &&
     -+		rm small big &&
     -+		git checkout-index -u -a &&
     -+		git diff-files --quiet
     -+	)
     ++	echo small >small &&
     ++	test_seq 1 200000 >big &&
     ++	git add small big &&
     ++	rm small big &&
     ++	git checkout-index -u small big &&
     ++	git diff-files --exit-code -- small big
      +'
      +
       test_done


 compat/mingw-posix.h            |  2 ++
 compat/mingw.c                  | 21 +++++++++++++++++++++
 entry.c                         |  6 ++----
 git-compat-util.h               | 14 ++++++++++++--
 t/t2006-checkout-index-basic.sh |  9 +++++++++
 5 files changed, 46 insertions(+), 6 deletions(-)

diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
index 2d989fd762..cf6985e159 100644
--- a/compat/mingw-posix.h
+++ b/compat/mingw-posix.h
@@ -374,6 +374,8 @@ struct mingw_stat {
 int mingw_lstat(const char *file_name, struct stat *buf);
 int mingw_stat(const char *file_name, struct stat *buf);
 int mingw_fstat(int fd, struct stat *buf);
+int mingw_fstat_written(int fd, struct stat *buf);
+#define fstat_written mingw_fstat_written
 #ifdef fstat
 #undef fstat
 #endif
diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..0c1111a6b3 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -1391,6 +1391,27 @@ int mingw_fstat(int fd, struct stat *buf)
 	}
 }
 
+int mingw_fstat_written(int fd, struct stat *buf)
+{
+	HANDLE fh = (HANDLE)_get_osfhandle(fd);
+	/* -1: do not update the last-write time through this handle */
+	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
+
+	/*
+	 * Windows only promises that the time stamps are right once the
+	 * handle that changed the file is closed, which is why fstat() is
+	 * not trusted (UNRELIABLE_FSTAT). The caller is done writing, so ask
+	 * the file system not to update the last-write time again through
+	 * this handle; then the value read now is the one that lstat() would
+	 * see after the close.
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
index 03959a6c2d..551d607dd9 100644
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
+		return !fstat_written(fd, st);
 	return 0;
 }
 
diff --git a/git-compat-util.h b/git-compat-util.h
index e2d7a2d4ad..43a6026a1d 100644
--- a/git-compat-util.h
+++ b/git-compat-util.h
@@ -1017,10 +1017,20 @@ int git_regcomp(regex_t *preg, const char *pattern, int cflags);
 # define FORCE_DIR_SET_GID 0
 #endif
 
+/*
+ * Stat a file that this process has just written, such that the result stays
+ * what lstat() sees after the file is closed. Returns -1 if that cannot be
+ * promised, and the caller has to lstat() the file after closing it.
+ */
+#ifndef fstat_written
 #ifdef UNRELIABLE_FSTAT
-#define fstat_is_reliable() 0
+static inline int fstat_written(int fd UNUSED, struct stat *st UNUSED)
+{
+	return -1;
+}
 #else
-#define fstat_is_reliable() 1
+#define fstat_written(fd, st) fstat((fd), (st))
+#endif
 #endif
 
 /* usage.c: only to be used for testing BUG() implementation (see test-tool) */
diff --git a/t/t2006-checkout-index-basic.sh b/t/t2006-checkout-index-basic.sh
index 6538a24c95..bb16500f82 100755
--- a/t/t2006-checkout-index-basic.sh
+++ b/t/t2006-checkout-index-basic.sh
@@ -107,4 +107,13 @@ test_expect_success 'checkout-index --temp correctly reports error for submodule
 	test_grep "cannot create temporary submodule sub" stderr
 '
 
+test_expect_success 'checkout-index -u records the stat data of the written files' '
+	echo small >small &&
+	test_seq 1 200000 >big &&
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
