Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293748;
	b=StSFJf0PcPbppqDiUIT68CiHG6K2LhvVKb/z5iiZpnMmcOmqwYIF6PU2w6bcu6pioaBO
	 iDBG5aMfEcn4FOznDDM3IzSWDjEAUpec+Vomc5BytyLMF724CIsrqloEs+TWgLr/Lnznk
	 guQiSoiixuaM1DdQjzzNcgmRRpLPqoc0s9Ar04LDuNzHXKTVFmDhNvmbBW6TU8uJ4Scv3
	 fDvrG2GtlHKekfsSeXm5cSwCvPP8/AoYTvLifJx2xwS2tp/VA0iWVBtrHzCbrvg/6V43Q
	 74loBHbynQyY4HNVEKClPq3lExizPX0363Nj9dxyzE1fj4da6rRCDpebWPk+bGtAKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293748;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kwAhDHH7L7EAkyVM6qWSz2OcRZ3fn3ijKTC0t7mRXto=;
	b=BtuaCcBEtyBOWPHqJCjwJ5lMe550NtbddK73pHD25WB4CB4ous64aATS2H/Od0/SmEqH
	 qppYN/UiIFkUXwjtJU99u0K1gk6aXct1LRR4gQC9fjPg0IaOZBpqaA34wXlqIAE0jU3NL
	 cBLakXOQ2kY/rZtDwoXoXNGmibqFxyQ59RWsG3tpI94FxqfuiA+hHL1advPIbVtD7nsvN
	 SfcialsfzXUR+lPTs8Qjf35o9Uamr1wd9M+HfkJcPCtS1yACBjP5whjKD843xIpY5qtnY
	 J7aML3TFOQbJ8sTH5teu4djPtn2j92YlTBAqnK+sqpnUMseWJPuBSO0aHciTIrE2LMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.14
Received: from bsmtp.bon.at (bsmtp.bon.at [213.33.87.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7A0606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp.bon.at (Postfix) with ESMTPSA id 4jxPRs3Q4NzRnm0;
	Sat, 26 Dec 2026 15:02:17 +0100 (CET)
Message-ID: <c031a0e8-8664-49b3-b714-f32211932c4f@kdbg.org>
Date: Sat, 26 Dec 2026 15:02:17 +0100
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
Subject: Re: [PATCH] mingw: avoid lstat() after writing checkout files
Content-Language: en-US
To: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>, git@vger.kernel.org,
 Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 22.12.26 um 19:25 schrieb Alexandre Zollinger Chohfi via GitGitGadget:
> Since 34779c535c
> (Windows: Skip fstat/lstat optimization in write_entry(), 2009-04-20),

These two lines are wrapped oddly.

> Git on Windows calls lstat() after closing each checked-out file instead
> of using the stat data from the open handle. This is because Windows may
> update the file's timestamps when the handle is closed, making an
> earlier fstat() potentially inaccurate.
> 
> That extra lookup adds up during large checkouts, especially on NTFS
> with Defender enabled, where each lstat() costs around 140 microseconds,
> compared to about 20 microseconds on plain NTFS.
> 
> Windows provides a way to prevent further last-write time updates
> through an open handle. Setting the last-write time to -1 with
> SetFileTime(), as documented by Microsoft for FILE_BASIC_INFORMATION,
> makes the timestamps read from that handle final.

So,
https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-setfiletime
says this:

> To prevent file operations using the given handle from modifying the
> last write time, call SetFileTime immediately after opening the file
> handle and pass a FILETIME structure that has both the dwLowDateTime
> and dwHighDateTime members set to 0xFFFFFFFF.
This sounds like not even a later write operation is going to change the
timestamp of the file. Is this appropriate for the use-case? In
particular, for the consumer of the stat information it only looks like
the write operation was completed earlier than it actually was.

As long as we only open, write, and close any and all files
sequentially, this should not make a difference, I think. Under this
premise, it shouldn't even interfere with the racy-Git logic.

> 
> Use this to read the stat data before closing checkout files, avoiding
> the subsequent lstat(). If freezing the timestamp or reading the stat
> data fails, fall back to the existing lstat() path.

OK.

> 
> For regular files, Git's Windows fstat() and lstat() return matching
> values for the fields used by the index: size, mode, modification time
> and creation time. This was also verified on 1,080 files ranging from 0
> to 16 MB, with the values matching both immediately after closing and
> several seconds later.


> diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
> index 2d989fd762..8a69ac742f 100644
> --- a/compat/mingw-posix.h
> +++ b/compat/mingw-posix.h
> @@ -374,6 +374,13 @@ struct mingw_stat {
>  int mingw_lstat(const char *file_name, struct stat *buf);
>  int mingw_stat(const char *file_name, struct stat *buf);
>  int mingw_fstat(int fd, struct stat *buf);
> +/*
> + * Stat a file that this process has just written, such that the result stays
> + * what lstat() sees after the file is closed. Returns -1 if that cannot be
> + * promised, and the caller has to lstat() the file after closing it.
> + */
> +int mingw_fstat_written(int fd, struct stat *buf);
> +#define fstat_written mingw_fstat_written
>  #ifdef fstat
>  #undef fstat
>  #endif
> diff --git a/compat/mingw.c b/compat/mingw.c
> index 0c8179f345..f9c6aba8a9 100644
> --- a/compat/mingw.c
> +++ b/compat/mingw.c
> @@ -1391,6 +1391,26 @@ int mingw_fstat(int fd, struct stat *buf)
>  	}
>  }
>  
> +int mingw_fstat_written(int fd, struct stat *buf)
> +{
> +	HANDLE fh = (HANDLE)_get_osfhandle(fd);
> +	/* -1: leave the last-write time alone for the rest of this handle's life */
> +	FILETIME keep = { 0xFFFFFFFF, 0xFFFFFFFF };
> +
> +	/*
> +	 * Windows only promises that the time stamps are right once the
> +	 * handle that changed the file is closed, which is why fstat() is
> +	 * not trusted (UNRELIABLE_FSTAT). Ask the file system not to update
> +	 * the last-write time again through this handle; then the value read
> +	 * now is the one that lstat() would see after the close.
> +	 */
> +	if (fh == INVALID_HANDLE_VALUE ||
> +	    (GetFileType(fh) & ~FILE_TYPE_REMOTE) != FILE_TYPE_DISK ||
> +	    !SetFileTime(fh, NULL, NULL, &keep))
> +		return -1;
> +	return get_file_info_by_handle(fh, buf);
> +}
> +
>  static inline void time_t_to_filetime(time_t t, FILETIME *ft)
>  {
>  	long long winTime = t * 10000000LL + 116444736000000000LL;
> diff --git a/entry.c b/entry.c
> index 03959a6c2d..fd63f99e64 100644
> --- a/entry.c
> +++ b/entry.c
> @@ -118,11 +118,13 @@ static int open_output_fd(char *path, const struct cache_entry *ce, int to_tempf
>  int fstat_checkout_output(int fd, const struct checkout *state, struct stat *st)
>  {
>  	/* use fstat() only when path == ce->name */
> -	if (fstat_is_reliable() &&
> -	    state->refresh_cache && !state->base_dir_len) {
> -		return !fstat(fd, st);
> -	}
> -	return 0;
> +	if (!state->refresh_cache || state->base_dir_len)
> +		return 0;
> +#ifdef fstat_written
> +	return !fstat_written(fd, st);
> +#else
> +	return fstat_is_reliable() && !fstat(fd, st);
> +#endif
>  }

So, you define a compatibility function fstat_written() that is used if
defined. If it's not defined, then use a different compatibility
function fstat_is_reliable().

Notice that this is the only use of fstat_is_reliable(). To me this
looks like we should replace fstat_is_reliable() by fstat_written().
Something like this in git-compat-util.h:

#ifndef fstat_written
#ifdef UNRELIABLE_FSTAT
#define fstat_written(fd, st) 0
#else
#define fstat_written(fd, st) fstat((fd), (st))
#endif

Then we don't need the conditinal compilation in fstat_checkout_output().

> +test_expect_success 'checkout-index -u records the stat data of the written files' '
> +	git init stat-data &&
> +	(
> +		cd stat-data &&

Can we not just reuse the current repository instead of making a new one?

> +		echo small >small &&
> +		test_seq 1 200000 >big &&
> +		git add small big &&
> +		git commit -m files &&
> +		rm small big &&
> +		git checkout-index -u -a &&
> +		git diff-files --quiet

Do we need --quiet here? If the test fails, it is usually helpful to see
the output.

> +	)
> +'
-- Hannes

