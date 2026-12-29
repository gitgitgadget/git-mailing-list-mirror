Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550891;
	b=hRk+evypVQ1JQxWEPhlsg4F8giSpQ/G26FgPTPqKiX4LwHVYi3v/OJJHOOSNs4JWBPsF
	 z/JppSNr1ODhY+FuZq8T2oBq5bL0EGh+Q+0RmuFvHwYzAYZA5ZaZH3U3cvjBKWdMKnV9v
	 167F6iIBR3djG52KYhHApwab29tuDhw2ZleZfK1GwwFcniUgHDIZCUQ0T9hweQVOut9+n
	 oHIlwIXSUU7xkQ2Q8MrTSJbPiCJqzsCdvnsKmbLsKO+GRoCswMagqTrPeDrG1Ya6RJrVh
	 vN6qYxdb8lkt7AIPkwqYndgAchZfgiq6Xd4IYP5Xks8y9oxqvheXTq/nyzzrN4PrBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550891;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WCcO50OnXSjcQO/dYPqfTKe92yHzNfOZiyTQyHRvxJQ=;
	b=BPv3UqmG5YLPscNMy0Od1LLHbEwWnAxIO0I2NhL1IoIOS3xNG/NrJ1J1lUCTO8Xz2s9u
	 qWIjTXez1kK+ljCQwiXPK1/VAtnNBxUdgERKQ3ZUZmDO5yBiA6OJIi6YQJyU3XXTxo16J
	 5XSo3va4sJDFWSc0oqM8LYvMB3M3gs7XDUm3kiXdtPvPdpckhNCWOcD9Q5lhjG682CvEn
	 kxI/AwkcIUARX6gaVDo2fxCRTmc8bP/8gZZ0SqBcREWSply0ptLTPYJl4D2Pu16sQbVAr
	 jrvpNlkskcJzo9F9vfzxci36P1L98GvJ0JK+zw8c+EuoVT5jXVQ7xr9PrdBIqW8hgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.14
Received: from bsmtp.bon.at (bsmtp.bon.at [213.33.87.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFA1606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 13:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp.bon.at (Postfix) with ESMTPSA id 4jzDXx1mGdzRnlr;
	Tue, 29 Dec 2026 14:28:01 +0100 (CET)
Message-ID: <48afd00b-6f80-4477-8b52-d4e56d9c6c06@kdbg.org>
Date: Tue, 29 Dec 2026 14:28:00 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
To: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>, git@vger.kernel.org,
 Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
 <pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
Content-Language: en-US
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 29.12.26 um 01:18 schrieb Alexandre Zollinger Chohfi via GitGitGadget:
> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
> 
> Since 34779c535c (Windows: Skip fstat/lstat optimization in
> write_entry(), 2009-04-20), Git on Windows calls lstat() after closing
> each checked-out file instead of using the stat data from the open
> handle. This is because Windows may update the file's timestamps when
> the handle is closed, making an earlier fstat() potentially inaccurate.
> 
> That extra lookup adds up during large checkouts. Each lstat() costs
> around 140 microseconds on an NTFS system drive with Defender and
> several other file system filters, compared to about 20 microseconds on
> another NTFS drive that has Defender but fewer other filters.
> 
> Windows provides a way to prevent further last-write time updates
> through an open handle. Setting the last-write time to -1 with
> SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
> makes the timestamps read from that handle final.
> 
> Use this to read the stat data after the last write and before closing
> checkout files, avoiding the subsequent lstat(). If freezing the
> timestamp or reading the stat data fails, fall back to the existing
> lstat() path.

Make a mental note.

> 
> Do this in a new fstat_written(), which replaces fstat_is_reliable(). By
> default it is a plain fstat(), and with UNRELIABLE_FSTAT it fails, so
> that the caller uses lstat() as before.
> 
> For regular files, Git's Windows fstat() and lstat() return matching
> values for the fields used by the index: size, mode, modification time
> and creation time. This was also verified on 1,080 files ranging from 0
> to 16 MB, with the values matching both immediately after closing and
> several seconds later.
> 
> For a sequential `git worktree add` of nodejs/node (about 52,000 files),
> the results were:
> 
> - NTFS system drive with Defender: 50.5s to 45.5s (10% faster in the
>   paired run, with improvements ranging from 5% to 10% across runs).
> - The other NTFS drive: 22.2s to 22.2s (within noise).
> - Git for Windows with fscache enabled, on the system drive: 46.7s to
>   43.3s (7% faster, in all 8 paired runs).
> 
> Parallel checkout workers use the same code path and benefit as well.
> 
> Add a test that checks out both a small and a large file, then verifies
> that `git diff-files` reports no changes. This guards against recording
> incorrect stat data in the index.
> 
> The change is limited to Windows. Linux and macOS keep the existing
> behavior.

Good so far.

> 
> Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
> Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>>  compat/mingw-posix.h            |  2 ++
>  compat/mingw.c                  | 21 +++++++++++++++++++++
>  entry.c                         |  6 ++----
>  git-compat-util.h               | 14 ++++++++++++--
>  t/t2006-checkout-index-basic.sh |  9 +++++++++
>  5 files changed, 46 insertions(+), 6 deletions(-)
> 
> diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
> index 2d989fd762..cf6985e159 100644
> --- a/compat/mingw-posix.h
> +++ b/compat/mingw-posix.h
> @@ -374,6 +374,8 @@ struct mingw_stat {
>  int mingw_lstat(const char *file_name, struct stat *buf);
>  int mingw_stat(const char *file_name, struct stat *buf);
>  int mingw_fstat(int fd, struct stat *buf);
> +int mingw_fstat_written(int fd, struct stat *buf);
> +#define fstat_written mingw_fstat_written
>  #ifdef fstat
>  #undef fstat
>  #endif
> diff --git a/compat/mingw.c b/compat/mingw.c
> index 0c8179f345..0c1111a6b3 100644
> --- a/compat/mingw.c
> +++ b/compat/mingw.c
> @@ -1391,6 +1391,27 @@ int mingw_fstat(int fd, struct stat *buf)
>  	}
>  }
>  
> +int mingw_fstat_written(int fd, struct stat *buf)
> +{
> +	HANDLE fh = (HANDLE)_get_osfhandle(fd);
> +	/* -1: do not update the last-write time through this handle */
> +	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
> +
> +	/*
> +	 * Windows only promises that the time stamps are right once the
> +	 * handle that changed the file is closed, which is why fstat() is
> +	 * not trusted (UNRELIABLE_FSTAT). The caller is done writing, so ask

Currently, UNRELIABLE_FSTAT is defined for MinGW, MSVC, and Cygwin
builds. With this patch, Cygwin is the only one that requires it. For
the MinGW and MSVC builds, fstat_written is defined and the value of
UNRELIABLE_FSTAT is irrelevant. I suggest that we do not reference it in
this comment.

> +	 * the file system not to update the last-write time again through
> +	 * this handle; then the value read now is the one that lstat() would
> +	 * see after the close.
> +	 */
> +	if (fh == INVALID_HANDLE_VALUE ||
> +	    (GetFileType(fh) & ~FILE_TYPE_REMOTE) != FILE_TYPE_DISK ||
> +	    !SetFileTime(fh, NULL, NULL, &keep))
> +		return -1;

If the file type is not DISK, we return an error, i.e., we treat the
call as if fstat were not reliable, as noted in the commit message.

None of the callers of this function is interested in the value of errno
in the case of failure. So, it is OK for now not to set errno on this
error path.

Good.

> +	return get_file_info_by_handle(fh, buf);
> +}
> +
>  static inline void time_t_to_filetime(time_t t, FILETIME *ft)
>  {
>  	long long winTime = t * 10000000LL + 116444736000000000LL;
> diff --git a/entry.c b/entry.c
> index 03959a6c2d..551d607dd9 100644
> --- a/entry.c
> +++ b/entry.c
> @@ -118,10 +118,8 @@ static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
>  int fstat_checkout_output(int fd, const struct checkout *state, struct stat *st)
>  {
>  	/* use fstat() only when path == ce->name */
> -	if (fstat_is_reliable() &&
> -	    state->refresh_cache && !state->base_dir_len) {
> -		return !fstat(fd, st);
> -	}
> +	if (state->refresh_cache && !state->base_dir_len)
> +		return !fstat_written(fd, st);
>  	return 0;

When fstat is not reliable:

- The old code always returned 0.
- The new code may or may not advance to fstat_written(); if it doesn't,
it returns 0. If it does, it returns !-1, which is also 0.

Good.

>  }
>  
> diff --git a/git-compat-util.h b/git-compat-util.h
> index e2d7a2d4ad..43a6026a1d 100644
> --- a/git-compat-util.h
> +++ b/git-compat-util.h
> @@ -1017,10 +1017,20 @@ int git_regcomp(regex_t *preg, const char *pattern, int cflags);
>  # define FORCE_DIR_SET_GID 0
>  #endif
>  
> +/*
> + * Stat a file that this process has just written, such that the result stays
> + * what lstat() sees after the file is closed. Returns -1 if that cannot be
> + * promised, and the caller has to lstat() the file after closing it.

Good.

> + */
> +#ifndef fstat_written
>  #ifdef UNRELIABLE_FSTAT
> -#define fstat_is_reliable() 0
> +static inline int fstat_written(int fd UNUSED, struct stat *st UNUSED)
> +{
> +	return -1;
> +}
>  #else
> -#define fstat_is_reliable() 1
> +#define fstat_written(fd, st) fstat((fd), (st))
> +#endif
>  #endif
>  
>  /* usage.c: only to be used for testing BUG() implementation (see test-tool) */
> diff --git a/t/t2006-checkout-index-basic.sh b/t/t2006-checkout-index-basic.sh
> index 6538a24c95..bb16500f82 100755
> --- a/t/t2006-checkout-index-basic.sh
> +++ b/t/t2006-checkout-index-basic.sh
> @@ -107,4 +107,13 @@ test_expect_success 'checkout-index --temp correctly reports error for submodule
>  	test_grep "cannot create temporary submodule sub" stderr
>  '
>  
> +test_expect_success 'checkout-index -u records the stat data of the written files' '
> +	echo small >small &&
> +	test_seq 1 200000 >big &&
> +	git add small big &&
> +	rm small big &&
> +	git checkout-index -u small big &&
> +	git diff-files --exit-code -- small big
> +'
> +
>  test_done
The logic of this patch is sound and looks very good, but the comment in
mingw_fstat_written should be rewritten, IMO.

-- Hannes

