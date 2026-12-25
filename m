Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210704;
	b=BOU2pgYMRL2rvkAhGlgSZX+uGctuUyTI2OSbp34eqDbwmO3/CODYF18v9EyiZo718Dyr
	 8zaYeuzxiNVlpJP1aqA0dbOHJaKnsDtcT89whkKLph76XePzBtqkO4iA4z7fxllofAKwg
	 m0j9WaNm4SEFmQq60cLzm8XN8RyTYF6HDwviwGwJ6kS2TGAGqIIyMZ6xPSxY9uYm5GsDr
	 bD62CqC2LLaFMPVBmKr4fYXA7pQg9XhrqGawVyaR4+4mR9Lg6qh2RDcJv9fy+bViyq+et
	 iZkgcxoXgeqBY5culvKniXsC0AAsfLxsyJiL6dGTHzne24YLHdax/u7P9M6y0LRg8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210704;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fClrTwnePX9gypxfkz9MmQCLAPw3StEAP/hSfHQQxHc=;
	b=VFiRcYTgbnqbzv0PTqaWd1hLW+XvF1rVhbPk/XRMbqc8GiQ4rzgKnWBYcXkf76pCUP0E
	 OQkTgiLSGREN6URszbIzuYwlIJDhxk/yAuZ2uh6E3Va2TZaZOR3Cu6r8cuZxPitTWqefO
	 yC+xN/C9CcHUR04u2eXYTNU4Iz8FkX6YfGf+ZsfMxiciZG4zz7fU1q49Mj4JCzdQuzesh
	 0sXH+A+4tNHCwsh086y5AkIcGzrfPnaz+Rkw0htNTzu40iNHhi4fwN4NAdfoRQZtK1Do7
	 EDS4qCa4kcku7KQ0OXtiUZvR56z2LtBceev0ekY4Jk3TrPKFxd2mdCaJSCBpyIA/xCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TiY7ovSD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=k4eT6rGk;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0858F606A329
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0858F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TiY7ovSD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=k4eT6rGk
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 318C4EC0250
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 09:58:23 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Fri, 25 Dec 2026 09:58:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798210703; x=1798297103; bh=fClrTwnePX
	9gypxfkz9MmQCLAPw3StEAP/hSfHQQxHc=; b=TiY7ovSDdo/dRuZ0DPXMoJ8t+J
	FJCr1m6bPY3djCu99/64VSqJY1RjcOf2tnJYUcvivc9D4xoKWvIuJI+jqvYZpPpZ
	cBBswt024Wk8GfUKOVKGTUdoYCjf+2D7sK6hFUNTurLGN2zIKlTJl8DN2R14/whR
	W+2KHx9hyQiP4eozRTy7P5X4xTuEgwcg/2HuTmaQz6BxZQKQeHWatd0UbYXvjgbC
	5hFM6Em7/N+TbZ4HiyUOBm+eHcf1HLDBEiJSEwhhazPS1KpDysVj3jqqLnCZlg4O
	2mcht//kL7IFDRbVDN52P6W/VXcq6xFJ3QlkIOJHOW94OUUKUvc80aZaSW7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798210703; x=1798297103; bh=fClrTwnePX9gypxfkz9MmQCLAPw3StEAP/h
	SfHQQxHc=; b=k4eT6rGkbdbtc9Y+GY0Pd/v5BdeiZZ9v1Q3J8YNN4eGYtgZgbEV
	v2TQaJAq67A5jvED0QETpDk2IgUyFi264/+PQcEEcelcs3o9hC/8AhSb+gLtZf5m
	mUJ9JOJYjqCnwOdNrAWtmntNnUY536H+rkRjoI0ET8LKlKvHmPA/7W7T7MJHbQxl
	ko7NpAOvB2+oQuC5LxSWGFKXSQBlSpkfop8wDV4hXOLORRgvuY1C2P2Jgj0vv3N4
	MTBuH2mrljXMG5OU6fmDPSbZNfVytyl8iC3MQuj5/7GWTHzSkzsKrTrRhExcL7QZ
	84jv5ptiJuKy0J73Nzm2uqwLIto/HVGpiRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798210703; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TAOEAP6qig8iNcnM1e/+bIkFGX6KxRJag5+DmUdwAs8PYjs
	S0Z+i98T523fGcqBtp6dgX7fplgIF1XyQblpIB/wFxgBYsapi12R+ngBZTvHSznu
	p1pGJuFpANp6z5v7/GotI3gxV3DCqhiKzHX99z91wW7uysvxPbdq0AkhVa22wdp7
	CD1HmfwjYSBajDjq9ehA6CK/BA0u6CpULj68+lvlOYQN935yyb3GPSDyF8YIqUPk
	dPzHM2p9LoCylayc6ngRE4JhMMS9Glbzd9lWaMbjhzceGg6H8PR4neTNjmSVBflh
	76OjCW6N8s6NJMjS+yMsPCygK/Glbvwycgm7bLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Esy2tLWAWA1levzwdmEdI64EzVh8tNR6fd8z6a0o9fY=:hvkaIwah4bCT1KgahhzgibJ5jq1BG0ZZKuNT55vc+Wc=;
X-ME-Sender: <xms:joQua48mQH7gXcnlyJTMAsg5b1zHXizkLBMltq2speFXzLy7PsBYDQ>
    <xme:joQua3nL9QxBZjDqyA0WS6zLwau-mHDXedbEYvaPokW7EgOW8qSpRWJPKP45oM85t
    4ZF6eA2Nlyr1YQ4ka0kc0QszS6k8UkM4IgpMLTQ36PG8At5KDFFxw>
X-ME-Received: <xmr:joQua2XrFH4oF1nP7rks9-wfdNefxuzP5j9Z9Bb0og9wdkDDeHeSKRnK2W5GpwmeFtKajiR4xCGM4enIfrtXcEUEFult60nNEA>
X-ME-Proxy-Cause: dmFkZTGrI2Zg05/BhGNj80WI04sIg5waXSowgSoUJ2Y+5hLor5UHMii6oSTJ/rApT7EV0R
    3h3mmG8Ql+ZWAG3AqR6omvVg4R+MAsKuSrIPSG93N2/1eqVx8+s1QaaLcIikd8ZfMX+YfK
    3+UuCN/KHD8OmJhNyd0Af372loEKKIOUXt+bmrHj3HwRJdrcIAxTpU2lZpbBP6PRfSLdD0
    Ws+90YL4s4NDAuSplAipZsYEswW8k+2k44IzXmxBEOQbLkeWAFnYYs0s19MBIwtj2TBwAZ
    ieVfKhNZbGSfO6U7896olb40usHV3JRRIdDQsR/I3hLifEFvkot1wZR1mByn2sBw9vcnmo
    21o1Ofb22diJe/6RMX0MtT9WV+aROUYd+FMZAjHUTLWP9Tx0fth19Y6X4BN3K8rZlB54Dp
    MFVsvRJJXByEOB+X7YyBQ2Numwv5D21j8ATrId/VE0irpmioMdj7AfXhPS9KPJi0TGHUse
    BV6dH8vlzR2kszh2xVp/A6y2ciySMpl4trIvZKPoDZ/1WsPNKlsdfA1zE6M5Xb/2GHQ5ie
    G5fIKcboAVKd7zyNzThs8qWx1MAsnurKJZoEh7FFaHJOPByT6fWsxqyxjuqjDZT8arNjaa
    4/QSEZVn9HKwCLh2IstsAqkzr2oD3ca3XpSjtKfJZLhenMiEsDoxjCtR2H4Q
X-ME-Proxy: <xmx:j4Qua0EiIpdDeXt8xXB6I7srybvXx1rVQ-Jzm94y5W9xeq94IyopOg>
    <xmx:j4Qua6e4UCvHosuWyUiHdD9W8Q2Ywj4MjAXj2f2mRxoNXTCMbRWdEg>
    <xmx:j4Qua9ICNQfS4eVS1vVp1SnIULpqJG1TpS7SmpP98piHKJ6rhJd-_A>
    <xmx:j4Qua3En7L1S71sew_bqUtK9OB0tSNV6R84Gz6Kz6vAB_1OuGkv5QA>
    <xmx:j4Qua588CZe6YzMZ6RPjPeiSa3OKrrn9TY_jn-zPJatqi-cFAD_AX0xy>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 09:58:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Subject: Re: [PATCH] mingw: use CreateFileW to create checkout files without
 a separate lookup
In-Reply-To: <pull.2390.git.1797963931758.gitgitgadget@gmail.com> (Alexandre
	Zollinger Chohfi via GitGitGadget's message of "Tue, 22 Dec 2026
	18:25:31 +0000")
References: <pull.2390.git.1797963931758.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 23:58:21 +0900
Message-ID: <xmqqwloxxv8y.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
writes:

> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
>
> Commit 6fa50cc4a1
> (mingw: special-case `open(symlink, O_CREAT | O_EXCL)`, 2025-12-17)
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

Wow.  Having such a specific mode of support at the operating system
level certainly helps ;-) 

> diff --git a/compat/mingw-posix.h b/compat/mingw-posix.h
> index 2d989fd762..57805e411c 100644
> --- a/compat/mingw-posix.h
> +++ b/compat/mingw-posix.h
> @@ -212,6 +212,8 @@ int mingw_rmdir(const char *path);
>  
>  int mingw_open (const char *filename, int oflags, ...);
>  #define open mingw_open
> +int mingw_create_checkout_file(const char *path, unsigned int mode);
> +#define create_checkout_file mingw_create_checkout_file
>  #undef OPEN_RETURNS_EINTR
>  
>  int mingw_fgetc(FILE *stream);

Git-specific Windows overrides such as platform_core_config and
platform_has_symlinks usually live in compat/mingw.h rather than
compat/mingw-posix.h, though win32_fsync_no_flush is in
compat/mingw-posix.h as well.

Windows folks may want to clean these up when the dust settles.

> diff --git a/entry.h b/entry.h
> index ca3ed35bc0..636c922498 100644
> --- a/entry.h
> +++ b/entry.h
> @@ -21,6 +21,13 @@ struct checkout {
>  };
>  #define CHECKOUT_INIT { .base_dir = "" }
>  
> +#ifndef create_checkout_file
> +static inline int create_checkout_file(const char *path, unsigned int mode)
> +{
> +	return open(path, O_WRONLY | O_CREAT | O_EXCL, (mode & 0100) ? 0777 : 0666);
> +}
> +#endif

Nice way to give entry.c an abstract interface.  This requires
system-specific header files to be included before this header to work
correctly but that probably is the case already.

This takes over the create_file() that used to be file-scope static, and
giving it a more specific name certainly helps, now that it is publicly
available.

Wait.

Is it necessary to make it available to others that include <entry.h>?
It is included by things like "mv", "merge-ort", "remote", but they
certainly have no business creating individual files anew using this
function, right?  Shouldn't this be in an early part of entry.c where
create_file() used to be?

>  #define TEMPORARY_FILENAME_LENGTH 25
>  /*
>   * Write the contents from ce out to the working tree.

That is ...

> diff --git a/entry.c b/entry.c
> index 03959a6c2d..77578a1c2e 100644
> --- a/entry.c
> +++ b/entry.c
> @@ -83,12 +83,6 @@ static void remove_subtree(struct strbuf *path)
>  		die_errno("cannot rmdir '%s'", path->buf);
>  }
>  
> -static int create_file(const char *path, unsigned int mode)
> -{
> -	mode = (mode & 0100) ? 0777 : 0666;
> -	return open(path, O_WRONLY | O_CREAT | O_EXCL, mode);
> -}
> -

... here.

> diff --git a/compat/mingw.c b/compat/mingw.c
> index 0c8179f345..17cb094f10 100644
> --- a/compat/mingw.c
> +++ b/compat/mingw.c

I do not do Windows myself, so I'll refrain from making a comment here.

> diff --git a/parallel-checkout.c b/parallel-checkout.c
> index a0dddfd0bf..5236364e03 100644
> --- a/parallel-checkout.c
> +++ b/parallel-checkout.c
> @@ -335,7 +335,6 @@ static int close_and_clear(int *fd)
>  void write_pc_item(struct parallel_checkout_item *pc_item,
>  		   struct checkout *state)
>  {
> -	unsigned int mode = (pc_item->ce->ce_mode & 0100) ? 0777 : 0666;
>  	int fd = -1, fstat_done = 0;
>  	struct strbuf path = STRBUF_INIT;
>  	const char *dir_sep;
> @@ -358,7 +357,7 @@ void write_pc_item(struct parallel_checkout_item *pc_item,
>  		goto out;
>  	}
>  
> -	fd = open(path.buf, O_WRONLY | O_CREAT | O_EXCL, mode);
> +	fd = create_checkout_file(path.buf, pc_item->ce->ce_mode);

OK, the limiting of mode to only pay attention to S_IXUSR is already
inside create_checkout_file(), which inherited it from create_file(), so
the caller does not need to do that.  Makes sense.
