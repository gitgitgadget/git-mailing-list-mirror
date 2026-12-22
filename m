Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963939;
	b=RwdTVmaXwgluH3JTrzFJdmKt7syGpgvDEpcrflqH0jJVCgAXWsx9PbcheXWeadWjynUG
	 QTXDX7L6WoULXs+WVaduxnD8Ia5sFepHCDBCtufsFZYUBwpi7bSx7tclXjc6r3XVWjmy3
	 hcyTxiyob/NYGM3Z2E15THV7/RtObssnLzm7BJWgCe5FkWPdJoYc4SN4pdRpJWt05Dw0/
	 8oTCj3DiJabaVipgvj/RNOcDvRuq/9JjGnT5W5zBoyZP+5GB2tDailD7APLB5q5WP62+a
	 3zGJzOEN3FbN2MrnKgE7fFElNiTku4huh6KUZeTClQqivTwve2Et3vLNMP4rP2BwKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=ROD9iAuhMLYoFbpS0WwE1F4TkWf1OmKUBt/amPukyB8=;
	b=z5wR1kwnhu0z1hxe2ZSws+W3x/Sb4pJj7YP3LmWig0k5T2ysbB0SmdYqBxQM0z8esu7+
	 JNFgoplNjnWX8RvnxCahVk5a3JrT3PQgVqoVfeFe4NSt57IX6hHPfN4GcsvmKUjnPPbHr
	 gmSEmWeD2/IVp5LIMUPscerAvt8mIT15SCg2Ih9QY7pM5RsrbUecRMVnf/hrPkkAcn7VP
	 5frfgB5/AIfyByk8wSaYGEeLVz8N++hH+izollTMvtrnmLJTJO3ug4Py8yPyMHMAhiNS5
	 pqZmP9xnWOlnIpqWYBra+01b3Jne0wxsOSXv/0vsvBl34vwY0ISjnB5E+y8pAU9JEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9RM+ni3;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DE8606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9RM+ni3
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71bcc2762so6341385ad.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963939; x=1798568739; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ROD9iAuhMLYoFbpS0WwE1F4TkWf1OmKUBt/amPukyB8=;
        b=x9RM+ni329fhZcRwPPm4CSOn6ZLuH1tJ61LDLCY+JbCY0CLfMK76KdnYN24PHJ+U8o
         7vJwPpy1+EtiqFCAhIv4yen408QqWFVCurV8ZkRKQA7GeTfXtFvkrgD+J6rY5c2IvLsK
         lAu58Ge7mrtvlKFa6LsRhB0Q9MwCfbhLwFFMmsIWxImyrdr4PqGaMWCYLltdr8FXPu36
         cex4X+lPUV9GaclYtCspPSe9lN7LccF427C7iarTtrrAQXoU6sgyTGjeuYtDMXfgmgzX
         XJ02hm1wpPZCxAfxChIm96noxFpjT5DlBl8k2GueDzz1lhsApXhKueo7YUKI6/iHwLr5
         Ds4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963939; x=1798568739;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ROD9iAuhMLYoFbpS0WwE1F4TkWf1OmKUBt/amPukyB8=;
        b=s/bV1RQJF4gU751DFr30wp1VAGwtYCIHoq9hh6UBvES9+BnMejdCWxyls/JlMIdyfA
         4+nDBbCFCiK7DHGuR2SDdDT9TaIt7xp3hb+lwgvVyVcJZBTgmeLdWXOguc+t6obX3DXI
         N0gVIC7KiYY97Bxsp5ktCcbDke9BwWnVI6UzJBExnCiL6TYcxVGUSn73u5B/jcasql3p
         OQw5hqPJlJn1BNxMvZMAD9xA/AhbFaibZvdzR4Ft3dKj7G8DOQvzPYNfsW04o4pEQS5N
         lAyPijC/URI2w13RZctpqTSoeFBAz838aAUBfyaLDTrGaXKOAO9QMGAx0MOlnNvPTFUj
         X7+g==
X-Gm-Message-State: AB4q+uFAlfVMS5f7tRsQmN2B6C4jsoXJKDNrPrNToB0cpky8tCE+/3K6
	pSlxUrjyS8rDAocp1Z9hUasMiq0bOo0nl7JCuLFqofoRyFuX0VdpzNDqUIuoxw==
X-Gm-Gg: AZFdTZfVHKp3e+YprX51s6JpLCOkPI2/9ROacnx3D6+qfYH906kZd5h0ijBgCZzgYOM
	DzfTo83MZGmGua/qMv0APa84WE2uY+ZanQ7dVpfR0SoGkPqxVuv/L/2DtLQOf+snniUsFsU0/Zi
	n6rdMoBMm5V4UHoI9aqWbaoNwbCoSHfyjdBjAOfNnZh9d3iHkySDmISmNDadMwdkEYOz2cibXtY
	SmYTN4xBzEfMeErXC58AsUA4jzW95E4CWrBMin7Lzhc661MdrWF8LGNC1GMtfyWxPtzYUs5hPdX
	JUJpglGj9RGTC6TzQAxGKJoXLYjKChZBtPSQdx4xI5Mo+4MnKn5EE+4aflb4ZpofRn8xa7PrYEq
	N15ycNAY4OzvoLB0qLM2DSHlGmzjbp5hxWDsR4T6J5liUraM8LuH7oObFKnww5QpXj8UAtRT8hU
	YPkb86qGtmxoywR7fSaZOjbeBTXjW+pGA63M/SXIq/b/9BP+nmCtyw6Fi6xxiGAO32wMxvfSxkb
	0Sg94UxKca4oEjWVgloZwUlmN1XHilyzaMZc8lNw1kYrUeQUsOE8VCK9PYDPHpBFzs79HVQJJkW
	5pdMNtFfd1Ie9yZRLU4D1gorhEpn3W03/ymW+vQnxaY6Ynu+fu088As=
X-Received: by 2002:a17:902:f78b:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f7723205edmr26475975ad.24.1797963938659;
        Tue, 22 Dec 2026 10:25:38 -0800 (PST)
Received: from [127.0.0.1] ([20.115.213.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm71104695ad.46.2026.12.22.10.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:25:38 -0800 (PST)
Message-Id: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
From: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 18:25:36 +0000
Subject: [PATCH] mingw: avoid lstat() after writing checkout files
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

Since 34779c535c
(Windows: Skip fstat/lstat optimization in write_entry(), 2009-04-20),
Git on Windows calls lstat() after closing each checked-out file instead
of using the stat data from the open handle. This is because Windows may
update the file's timestamps when the handle is closed, making an
earlier fstat() potentially inaccurate.

That extra lookup adds up during large checkouts, especially on NTFS
with Defender enabled, where each lstat() costs around 140 microseconds,
compared to about 20 microseconds on plain NTFS.

Windows provides a way to prevent further last-write time updates
through an open handle. Setting the last-write time to -1 with
SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
makes the timestamps read from that handle final.

Use this to read the stat data before closing checkout files, avoiding
the subsequent lstat(). If freezing the timestamp or reading the stat
data fails, fall back to the existing lstat() path.

For regular files, Git's Windows fstat() and lstat() return matching
values for the fields used by the index: size, mode, modification time
and creation time. This was also verified on 1,080 files ranging from 0
to 16 MB, with the values matching both immediately after closing and
several seconds later.

For a sequential `git worktree add` of nodejs/node (about 52,000 files),
the results were:

- NTFS with Defender: 50.5s to 45.5s (10% faster in the paired run, with
  improvements ranging from 5% to 10% across runs).
- Plain NTFS: 22.2s to 22.2s (within noise).
- Git for Windows with fscache enabled: 46.7s to 43.3s (7% faster, in
  all 8 paired runs).
- Combined with the checkout file creation optimization: 50.5s to 44.3s
  (12% faster).

Parallel checkout workers use the same code path and benefit as well.

Add a test that checks out both a small and a large file, then verifies
that `git diff-files` reports no changes. This guards against recording
incorrect stat data in the index.

The change is limited to Windows. Linux and macOS keep the existing
behavior.

Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
---
    mingw: avoid lstat() after writing checkout files

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2393%2Fazchohfi%2Fmingw-fstat-checkout-files-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2393/azchohfi/mingw-fstat-checkout-files-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2393

 compat/mingw-posix.h            |  7 +++++++
 compat/mingw.c                  | 20 ++++++++++++++++++++
 entry.c                         | 12 +++++++-----
 t/t2006-checkout-index-basic.sh | 14 ++++++++++++++
 4 files changed, 48 insertions(+), 5 deletions(-)

diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
index 2d989fd762..8a69ac742f 100644
--- a/compat/mingw-posix.h
+++ b/compat/mingw-posix.h
@@ -374,6 +374,13 @@ struct mingw_stat {
 int mingw_lstat(const char *file_name, struct stat *buf);
 int mingw_stat(const char *file_name, struct stat *buf);
 int mingw_fstat(int fd, struct stat *buf);
+/*
+ * Stat a file that this process has just written, such that the result stays
+ * what lstat() sees after the file is closed. Returns -1 if that cannot be
+ * promised, and the caller has to lstat() the file after closing it.
+ */
+int mingw_fstat_written(int fd, struct stat *buf);
+#define fstat_written mingw_fstat_written
 #ifdef fstat
 #undef fstat
 #endif
diff --git a/compat/mingw.c b/compat/mingw.c
index 0c8179f345..f9c6aba8a9 100644
--- a/compat/mingw.c
+++ b/compat/mingw.c
@@ -1391,6 +1391,26 @@ int mingw_fstat(int fd, struct stat *buf)
 	}
 }
 
+int mingw_fstat_written(int fd, struct stat *buf)
+{
+	HANDLE fh = (HANDLE)_get_osfhandle(fd);
+	/* -1: leave the last-write time alone for the rest of this handle's life */
+	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
+
+	/*
+	 * Windows only promises that the time stamps are right once the
+	 * handle that changed the file is closed, which is why fstat() is
+	 * not trusted (UNRELIABLE_FSTAT). Ask the file system not to update
+	 * the last-write time again through this handle; then the value read
+	 * now is the one that lstat() would see after the close.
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
index 03959a6c2d..fd63f99e64 100644
--- a/entry.c
+++ b/entry.c
@@ -118,11 +118,13 @@ static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
 int fstat_checkout_output(int fd, const struct checkout *state, struct stat *st)
 {
 	/* use fstat() only when path == ce->name */
-	if (fstat_is_reliable() &&
-	    state->refresh_cache && !state->base_dir_len) {
-		return !fstat(fd, st);
-	}
-	return 0;
+	if (!state->refresh_cache || state->base_dir_len)
+		return 0;
+#ifdef fstat_written
+	return !fstat_written(fd, st);
+#else
+	return fstat_is_reliable() && !fstat(fd, st);
+#endif
 }
 
 static int streaming_write_entry(const struct cache_entry *ce, char *path,
diff --git a/t/t2006-checkout-index-basic.sh b/t/t2006-checkout-index-basic.sh
index 6538a24c95..8f66cb3caa 100755
--- a/t/t2006-checkout-index-basic.sh
+++ b/t/t2006-checkout-index-basic.sh
@@ -107,4 +107,18 @@ test_expect_success 'checkout-index --temp correctly reports error for submodule
 	test_grep "cannot create temporary submodule sub" stderr
 '
 
+test_expect_success 'checkout-index -u records the stat data of the written files' '
+	git init stat-data &&
+	(
+		cd stat-data &&
+		echo small >small &&
+		test_seq 1 200000 >big &&
+		git add small big &&
+		git commit -m files &&
+		rm small big &&
+		git checkout-index -u -a &&
+		git diff-files --quiet
+	)
+'
+
 test_done

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
