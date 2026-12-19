Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639912;
	b=fJwZ3HnADE4A5enwQxFGwI2shac99SOHtzBoAGc7sSvcUsvVfpgM+v4tDVRyULt+Wvt9
	 ID8dTcpyY/RqzVO6YiOskaQ1GDHTYOUp5pYuFr+bH0fPbZwKo5+VVJlNxI9txLOvIbLE4
	 Kr3dBF8v03aGYWhJwEZS3Gw/+J7C1OkdkmR6w35kodKU/zL5nMN6ZPvm4lsyfXZEqOmMD
	 QBjBNH6jGmdtmM63YgudJ4pSrSRjRC7C6E+9GDoqVQK/R95cJK5JBCY9H6r3xlealikFd
	 /U801tN/goLara7N82J00WF7i0O3Dqjfb25sAbou/XJFo/pJvmEHat5LfqMvVctLFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639912;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dAT+uqlYNt8BkFdGlz7WiWgEuE35n1j2aCfuWolAcgE=;
	b=Nzy57tgmBLYfyKkeBagFDWqGHhnpAlZjn34nqIo4zjT3GMd/TY9eYOICb3B2k3W1i6OS
	 w9yOyaf8ONJQdHMIACl9bLcHK997GaYJ6k5FJsDF1lKRxo4yEO38ga5zEacxjLpZ7euNc
	 uac4RjiAcJXqoXsjQyw3fH85IESnkLNwsdHx81uk8bCA16DLiwRCaQSK3nhzVexG96yCL
	 4MMNJ7/HOCNfTeOro0yruwPQdMNli2bDGQZvHRGVIk7NajJ3DG6agvCbH0AxjJ5HbLIp6
	 iq5exHU9oUEqtbukIr2sZM5VftszNz5efAtOoVe3F3oEXzndTEc2JLv4l4uL8a2haXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WXPsJlz9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d3al2CY5;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC007606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 00:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC007606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WXPsJlz9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d3al2CY5
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 4C5047A0151
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:25:11 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-08.internal (MEProxy); Fri, 18 Dec 2026 19:25:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797639910; x=1797726310; bh=dAT+uqlYNt
	8BkFdGlz7WiWgEuE35n1j2aCfuWolAcgE=; b=WXPsJlz9TYzzFiPOOUkVWIN/Pe
	Gm4eGFQ+hEHwNtZkVfDSUCAFLaOPrxACp4ZgB8CX5nA58+fiqYeVj3IF3ZuxjeLZ
	tb86saAWnOwrIO9ZWWgR0ek8IMtskqRwqXbYK2owggbsGpn9F57RwikauB4DeHjq
	77eE4TLbO0k57TGInSgDDdP9VKNyi3EiggkRkVHXex9sIsY07PB8X8Ne4M7gLLr9
	SOATnSF+i/1L16X8Sqs8tILgmY3uCejpELYxRwsf+545N8EI0e79fnQ/gtCtDzCn
	TnD3jbwmHluQdx6eqpARpzj8xRwyN5Y9U/2uoexn1KNm5hxIwSuUsI/JJHIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797639910; x=1797726310; bh=dAT+uqlYNt8BkFdGlz7WiWgEuE35n1j2aCf
	uWolAcgE=; b=d3al2CY5sf+zDYyRvrhISOgVh9AR3kF8EkXdwLxmWrK/pjwB6RL
	gmzk9IYn+JuisHzwK0ZI15QDIEcO9zspTGJ8KCOvQaDumLxvIKmNLV86rysFVEgH
	VDbsLFxxq4WKClL2lTg6zvfpRxcz2/PQ/pBFJDKc9qWAq9hVbr4P/Rb8j7ce5TN5
	ffR3/4qsfVmt/MFgQErO+ISUQV1yPsZuOqJWzmlm1vPIO7Gj8GtTpLVAiA5tHDOZ
	o7gRNxvq78QMID4NQJgH3Bywg1iOZy0BMq+DAtAkFaYmSnr0PBhSWZLbGnnca04v
	Hw1oPuX9HJWGX9Md/QraSDMwDQaJPIh7j/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797639910; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CXtVM3C/vianL8u/CtZy9dIK5M7iln3Ug8X0GIgjz2uZIwL
	Tem8T9Fha05AH0oebzDxzbUk/4AVt0VQsdP9yI0DF86PBGdLGL7MV/2R87SnG/Ta
	Tb0lVQ2wXsHth/qKZpOBN/rGWyxbrvg+IdQu47atfA1vB87/ORWyNuj4M3OGlhuG
	ZlLeTgnfRutLyGu4Ng6zttKPAkYGewCwkL1PDluaLsGNvygnjjDaFZ7ep+mIF+Ko
	9YauSvhajLrqVch0xQ3/lWOUhm28LlcBtZFp8BviSYsFFvdytxOJh36KZoXjKAH5
	6bHeXQXp4nJttzxT+zSg5QeAy2Mn9nfV0bD3YQQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FepnnFPZ/GiUyYknRKYIt1FIdjzV3rL1p4DcR28gYTU=:EbB5wYNM8YwtFTplaD4yRtyWgYTrgYQKTNX0cUerQnM=;
X-ME-Sender: <xms:5s4la8WqdDreRuv0FQkxiN_LAfluFqCfhC2nfWgx6Jbclkl5sPuFCw>
    <xme:5s4la3l05FtPx11L69OPigQ240AgttdX-on5zU9BP-M4YyO1RGYmZKLqiOGAlO6p3
    J9qW42KmDUa9HhG3Z0cAwgYd-uc70rPWIAahJvQFVVuK3xnEhyNZg>
X-ME-Received: <xmr:5s4la1ZbYBxUuNnuSWLGBltGIo7gQH4fvxoqmglCOVezdEjP1Z5JI2DQ8CXrGdlQ17DHQeAnRj_jZcyT9Gm1MXpCciZXZvzL3w>
X-ME-Proxy-Cause: dmFkZTF7azyqCpJZe9+cQ7NPkh57d+YHn0yv2k4E4qZ3lqADrucx+twknBs51N7VYhLGuI
    Vo5TGUqqlAC8i4HF/jgI/p/FYbKRgnfmeQSbCN5Cec8B+4h5lW+JT/yGbP7vEQz8nTkNIA
    tIm3gImxAE3Oj1KOjRD1YlgymaUknorN8AUeIqebB4F8q1qpit24AhLLj8tZxtEpxCt/8M
    vu9RLOIgZ3UNpeckLNawxRNTyOHHxke+VxSDhTuEMKIQyfu6OVU9Rmw+9SUCpLkVJQj2bp
    qXhxZLvhXuYDWkKm6RjXi+5wnCw6RrHojAafZAIA/OFppqJ29DlGR5e+HcL3EoAqC5ztJ5
    tPjk17M31kSmhCrNbRd1JuYw6zD/yTcA6lynIJJBmyxX7w0K3YH1lWi4v1XPlENR40oCOk
    lEolT3xd0iKgxabGS0hGOVJgJTEU8lIxuE8ubqxzbGNrZt0PUWhPVwopMgiMdKC9WgoocQ
    4sL+9Clixd+GUwtYi4SYzKVcJNBF+qYF0XC6EjLdV577LTg+/YwJMXhcqSou/XJnYpZ1Mv
    Acs7q7KkKq6aig2BYnZeaO6XYeeGgvXjKEsRI9KulAcgJGy1GDEj8fLvUJnCMp11b7xY4s
    3ZpPOWRpYHBBN0sblbACDsQkTqmEGNlqE8cXtVdiqtArgY1lgtKIObvCv45A
X-ME-Proxy: <xmx:5s4la6M1fkca3Usfecmsut5VW6O9VGrOzhppV7vxv8p3JHdeKouMGA>
    <xmx:5s4layZ-ck7JLuNKrvJr142zpb5Bbx-wgD7qR7EDX1Ib0x-w5vak9A>
    <xmx:5s4law0otNE9qRacNTGf37QLvbR6WqlMZ9UKPrDVJOefZLaL9F0NGg>
    <xmx:5s4lawfPl98lojV7yBYx68_TEHaCYmCAJTLBgz86IVjYuBDaFZi54Q>
    <xmx:5s4law7JsDPYi_KzqMBPl-xVoeWYUP6gWkBIkm_M7hClHaXzdpQ9mpzg>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 19:25:10 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH v3] diff-delta: extend candidate matches 16 bytes at a time
In-Reply-To: <pull.2367.v3.git.1797609863263.gitgitgadget@gmail.com> (Daniel
	Lockyer via GitGitGadget's message of "Fri, 18 Dec 2026 16:04:23
	+0000")
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
	<pull.2367.v3.git.1797609863263.gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 09:25:09 +0900
Message-ID: <xmqq7bh6nml6.fsf@gitster.g>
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

"Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Daniel Lockyer <hi@daniellockyer.com>
>
> When generating a delta between a reference buffer and a target buffer,
> create_delta() looks up candidate offsets in the reference index using a
> rolling Rabin hash and scans each candidate to find the longest matching
> byte sequence at the current target position. Because this inner
> candidate loop runs on every matching hash bucket entry during packfile
> delta compression and compares only one byte per iteration, it is very
> hot and a good candidate for microoptimization.
>
> Extract the match comparison into a static match_length() helper that
> compares 16 bytes at a time via memcmp(), falling back to a byte loop
> for the remaining tail.
>
> The generated deltas and packfiles are bit-for-bit identical (verified
> via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).
>
> Benchmarking pack-objects --no-reuse-delta --delta-base-offset
> --threads=1 on git.git (33,440 objects in v2.50.0..HEAD, hyperfine
> 5 runs, GCC 15.2 -O2):
> - AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
> - AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)
>
> Helped-by: Patrick Steinhardt <ps@pks.im>
> Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
> ---
>     diff-delta: extend candidate matches 16 bytes at a time
>     
>     Extends candidate match comparison in create_delta() 16 bytes at a time
>     via memcmp() in a small match_length() helper.
>     
>     Changes since v2:
>     
>      * Added a context paragraph at the start of the commit message
>        explaining what create_delta()'s inner candidate loop does and why it
>        is hot.

Well described.

>      * Changed Suggested-by: to Helped-by: per Patrick Steinhardt's
>        feedback.
>      * Added a blank line after the variable declarations in
>        create_delta()'s candidate loop.
>     Changes since v1:
>     
>      * Dropped patch 1/2 (ref[msize] != src[msize]): re-testing with GCC
>        15.2 on the same Zen 5 machine confirmed the v1 speedup was a GCC
>        13.3 codegen artifact (only -1.2% on GCC 15.2, +1.1% on Zen 2).
>      * Replaced the uint64_t + __builtin_ctzll/__builtin_clzll
>        implementation with Patrick Steinhardt's simpler portable memcmp()
>        loop using BLOCKSIZE = 16, which beats both the builtins version and
>        BLOCKSIZE = 8 on GCC 15.2 (-17.2% on Zen 5, -11.6% on Zen 2) with
>        zero endianness or compiler-builtin #ifs.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2367%2Fdaniellockyer%2Fperf%2Fdiff-delta-swar-match-v3
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2367/daniellockyer/perf/diff-delta-swar-match-v3
> Pull-Request: https://github.com/gitgitgadget/git/pull/2367
>
> Range-diff vs v2:
>
>  1:  05dca880e6 ! 1:  011432bbc8 diff-delta: extend candidate matches 16 bytes at a time
>      @@ Metadata
>        ## Commit message ##
>           diff-delta: extend candidate matches 16 bytes at a time
>       
>      -    In create_delta()'s inner candidate loop, extract match comparison into
>      -    a static match_length() helper that compares 16 bytes at a time via
>      -    memcmp() instead of 1 byte per iteration, falling back to a byte loop
>      +    When generating a delta between a reference buffer and a target buffer,
>      +    create_delta() looks up candidate offsets in the reference index using a
>      +    rolling Rabin hash and scans each candidate to find the longest matching
>      +    byte sequence at the current target position. Because this inner
>      +    candidate loop runs on every matching hash bucket entry during packfile
>      +    delta compression and compares only one byte per iteration, it is very
>      +    hot and a good candidate for microoptimization.
>      +
>      +    Extract the match comparison into a static match_length() helper that
>      +    compares 16 bytes at a time via memcmp(), falling back to a byte loop
>           for the remaining tail.
>       
>           The generated deltas and packfiles are bit-for-bit identical (verified
>      @@ Commit message
>           - AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
>           - AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)
>       
>      -    Suggested-by: Patrick Steinhardt <ps@pks.im>
>      +    Helped-by: Patrick Steinhardt <ps@pks.im>
>           Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
>       
>        ## diff-delta.c ##
>      @@ diff-delta.c: create_delta(const struct delta_index *index,
>        				const unsigned char *src = data;
>        				unsigned int ref_size = ref_top - ref;
>       +				size_t matched;
>      ++
>        				if (entry->val != val)
>        					continue;
>        				if (ref_size > top - src)
>
>
>  diff-delta.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>
> diff --git a/diff-delta.c b/diff-delta.c
> index 7cbedeb507..5eb3ac25ec 100644
> --- a/diff-delta.c
> +++ b/diff-delta.c
> @@ -316,6 +316,21 @@ size_t sizeof_delta_index(struct delta_index *index)
>   */
>  #define MAX_OP_SIZE	(5 + 5 + 1 + RABIN_WINDOW + 7)
>  
> +static size_t match_length(const unsigned char *src,
> +			   const unsigned char *ref,
> +			   size_t len)
> +{
> +	const size_t BLOCKSIZE = 16;
> +	size_t n = 0;
> +
> +	while (len - n >= BLOCKSIZE && !memcmp(src + n, ref + n, BLOCKSIZE))
> +		n += BLOCKSIZE;
> +	while (n < len && src[n] == ref[n])
> +		n++;
> +
> +	return n;
> +}

Let's check the bounds and arithmetic in this helper.  The counter n
starts at 0, and the first loop only adds BLOCKSIZE when len - n >=
BLOCKSIZE, so n <= len holds throughout and len - n cannot underflow.
Because at least BLOCKSIZE bytes remain in both src and ref whenever
memcmp() runs, every 16-byte comparison stays within [0, len), and
memcmp() remains valid even if a caller ever passes overlapping buffers.

The tail loop then advances at most 15 bytes until n == len or the first
mismatching byte, matching the original byte loop for any len.

Makes sense.

> +
>  void *
>  create_delta(const struct delta_index *index,
>  	     const void *trg_buf, size_t trg_size,
> @@ -382,17 +397,18 @@ create_delta(const struct delta_index *index,
>  				const unsigned char *ref = entry->ptr;
>  				const unsigned char *src = data;
>  				unsigned int ref_size = ref_top - ref;
> +				size_t matched;
> +
>  				if (entry->val != val)
>  					continue;
>  				if (ref_size > top - src)
>  					ref_size = top - src;
>  				if (ref_size <= msize)
>  					break;
> -				while (ref_size-- && *src++ == *ref)
> -					ref++;
> -				if (msize < ref - entry->ptr) {
> +				matched = match_length(src, ref, ref_size);
> +				if (msize < matched) {
>  					/* this is our best match so far */
> -					msize = ref - entry->ptr;
> +					msize = matched;
>  					moff = entry->ptr - ref_data;
>  					if (msize >= 4096) /* good enough */
>  						break;

It looks like all nits from the previous iteration have been addressed.
Let me queue this version and unless I hear otherwise let's mark the
topic as ready for 'next'.

Thanks.
