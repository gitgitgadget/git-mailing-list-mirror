Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276803;
	b=SNJ0KzkqZBxb0v8M0t5BdKDAfrbHwjh/OpodmVDNwucRmfu7kd/6m2ofTQFC9qdRbyW4
	 x+cbBdzfEPsq7tXVhZWehrTM8Wijnb9s8Qg3SxhLPFvy4WYAhbfOGUJEiDrzS/hfVYdyk
	 vM/0zY3CGYQs90PQL62X/FkGw+19LpD2Yac2wvUUFgfF0MLOC7i3WqXTUmHV/2L8Fy9hE
	 jlOJAiuogg9Og17bKV/jpKg/Yp9juiekkTcMgqd+dkks9fQFY0d7babg+dERZWNyOuHsV
	 reGbdCw4wRQcmSTGboikFVogD6SriM79qMgbYyc+V5bqIcsOXLMmAzVGmg/0AlWdDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276803;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yPXr3HSTjmAgQBvNAO/qkqW8jTaJBujtpm9hBq/z5yY=;
	b=HfG6/Iffo0p4NAUv0vo/bF7k5x6XR3sut8V5AiCJFFg3t5VzPZLE9PTpxI3nKPrSuyHX
	 J09UqVILMDFOdXL25vOvoC5Iqt5luKoTsM4cX1xyE7yelOuEC8Kf1DravZNMn3gG+QJZY
	 MhwnP2IbIsVbBnAd6SL/5Ntir2BKFy3EwbWfCUbqkjfvsox+WIuiX9kJSONOPeDE4l7yQ
	 viUAt0hc95k+utQt6CZxmCpEiikQOcauTlFg2AVyVGfuJqQNRtmW2yOipfe5VuKTP3Q+B
	 /gccnjNrqlP47CofaABRQZ718c00EsjB06Y7Cr/1oo6ydnzPFVgNrCQ+NHYKJVUg0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.15
Received: from bsmtp1.bon.at (bsmtp1.bon.at [213.33.87.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E9D606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 09:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp1.bon.at (Postfix) with ESMTPSA id 4jxHB16gKvzRpKW;
	Sat, 26 Dec 2026 10:19:53 +0100 (CET)
Message-ID: <e12f8771-0f0a-4a98-94c8-e11c7f6ffd96@kdbg.org>
Date: Sat, 26 Dec 2026 10:19:53 +0100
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
Subject: Re: [PATCH] mingw: use CreateFileW to create checkout files without a
 separate lookup
Content-Language: en-US
To: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
 Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org
References: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 22.12.26 um 19:25 schrieb Alexandre Zollinger Chohfi via GitGitGadget:
> Commit 6fa50cc4a1
> (mingw: special-case `open(symlink, O_CREAT | O_EXCL)`, 2025-12-17)

BTW, these lines are wrapped oddly.

> added a path lookup before exclusive file creation on Windows. This
> prevents `_wopen()` from following a dangling symlink and creating its
> target, but it also adds an extra filesystem operation for every file
> written during checkout. On NTFS with Defender enabled, that overhead
> adds up when checking out large repositories.
> 
> We can avoid the extra lookup by using `CreateFileW()` with `CREATE_NEW`
> and `FILE_FLAG_OPEN_REPARSE_POINT`. This creates the file only if the
> path does not already exist, without following symlinks, in a single
> operation.

Nice!

> diff --git a/compat/mingw.c b/compat/mingw.c
> index 0c8179f345..17cb094f10 100644
> --- a/compat/mingw.c
> +++ b/compat/mingw.c
> @@ -832,6 +832,50 @@ static int is_local_named_pipe_path(const char *filename)
>  		filename[9]);
>  }
>  
> +/*
> + * A worktree file is always writable. Unlike _wopen(), CREATE_NEW with
> + * OPEN_REPARSE_POINT can reject an existing link without a separate
> + * attributes query. Leave special paths and errors to mingw_open().
> + */
> +int mingw_create_checkout_file(const char *path, unsigned int mode)
> +{
> +	SECURITY_ATTRIBUTES sa = {
> +		.nLength = sizeof(sa),
> +		.bInheritHandle = TRUE,
> +	};
> +	wchar_t name[MAX_PATH];
> +	HANDLE h;
> +	int fd;
> +
> +	if (!is_valid_win32_path(path, 0) || needs_hiding(path) ||
> +	    is_local_named_pipe_path(path) || !strcmp(path, "/dev/null") ||
> +	    xutftowcs_path(name, path) < 0)
> +		goto fallback;
> +
> +	h = CreateFileW(name, GENERIC_WRITE | DELETE, FILE_SHARE_READ | FILE_SHARE_WRITE,
> +			&sa, CREATE_NEW, FILE_FLAG_OPEN_REPARSE_POINT, NULL);
> +	if (h == INVALID_HANDLE_VALUE)
> +		goto fallback;
> +
> +	fd = _open_osfhandle((intptr_t)h, O_WRONLY | O_BINARY);
> +	if (fd < 0) {
> +		/* Undo only our own create, before giving up the handle. */
> +		FILE_DISPOSITION_INFO disposition = { TRUE };
> +		int saved_errno = errno;
> +
> +		if (!SetFileInformationByHandle(h, FileDispositionInfo,
> +						&disposition, sizeof(disposition)))
> +			warning("could not remove incomplete file '%s' (error %lu)",
> +				path, GetLastError());
> +		CloseHandle(h);
> +		errno = saved_errno;
> +	}
> +	return fd;
> +
> +fallback:
> +	return mingw_open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
> +}
> +
>  int mingw_open (const char *filename, int oflags, ...)
>  {
>  	typedef int (*open_fn_t)(wchar_t const *wfilename, int oflags, ...);

If you look further down here in the implementation of mingw_open, you
will find that we already invoke different helpers depending on the
flags passed to the call. I think that it should be possible to have the
above code in yet another helper that is used when we see (O_CREAT |
O_EXCL) among the flags. (There is even a comment addressing the O_EXCL
case.) Then we can limit the change to just compat/mingw.c and do not
need all the other scaffolding that is invented in this patch.

-- Hannes

