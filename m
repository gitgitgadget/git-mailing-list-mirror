Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407565;
	b=eJzsLg3iXavbe9zboDLlrYQTNBaO2r3X6udekg2KWp7+PYW/yP/QM+lbJbNKQcISIzAa
	 fP2heIQ/f6YOy9nj3itiY36abCDyAOhT3cb1rOuTglJWLmc1OURKdj+RsHN99K3ciMn8F
	 TZ+otKXluFLXE4ABusKq6CtW9WkiolpHssD/uQAJEzlfYfrtjgc5hvjVZpglx59OuF1qR
	 a4Uxn3VNmmG/lE7gLAU/xEXsxDoEHzFNlVYeW0Su0IL0zMOEEUNvk6kQ6JIOC9DdXnCl1
	 ww3G6el9Mp8gOjVeFj0lkhLBsgkxWJonjuF/5abMoTlDP7HterSCwPsImPnzc1VNQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407565;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FqNm1GQ6PAFRYDqIRosMmgWp/aamdV9zNtwDgVwAWiw=;
	b=GKa8mJv1dcGH82t9UYCKZh/TH81L8uKmTcCly4539QQaM9jhExyZJzoiz29fHuFW+h6v
	 6EgvCbCCf9IxJGJwigL/KNhMyR9K7n7ZyzSSuUSf/gslOH1HxjC9wxQtEIpVB9CmrnNss
	 Es4CuQB+B1nKpbtZKZkGFydTwhoO4sbPdVNNwRGrjttO0Akytvo6b1mg40RcCtinA7aRA
	 UoDpvTgJqEKcSeUpn5MXdEkiQw7hIdAgsBrmlIP1Gp2gL6cdhfIIYpfDRDlmrICvDBNHy
	 jx41/CCXCtZ744RMX3i3a6pzcvjjlN9MX2Q2uPaLSjrZFBAuklgVHeora94gLzGlo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=AkQBIbO6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2bcLm+HE;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D2E606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=AkQBIbO6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2bcLm+HE
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 56CD614000F7
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 02:52:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 02:52:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797407564;
	 x=1797493964; bh=FqNm1GQ6PAFRYDqIRosMmgWp/aamdV9zNtwDgVwAWiw=; b=
	AkQBIbO6ss11D8bxWZK0A3QWXziZf9ETjByT/WIznnd8rwOGnazhXB/EAWc7b+lJ
	S9iBMMd9xUDUCoSspAeus/7mpZcFCa5v3ZbOSVEP+NI+1f5Gsy5MxVsGHEs/sUKV
	JK0Avnr5WLQWBjXDB9QIZdI3SKCRq2+eX1gogLGEZDpTlpYo7pY86x9ZAqOH1Jhn
	ixQrxHk5TMfMMk0RPUw/403MbemWd2yrh8RkB3wdIo+Wy0u+Hl4dXCcYeXfxL5bB
	j5ZAynQ1LpwhQn9mtZsJ0LTqjoSGuQ/WU29Ti7gWqd7CaAWzTCztG3xftk2ERtlD
	jHjCnP/01wldTg36D3vJlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797407564; x=
	1797493964; bh=FqNm1GQ6PAFRYDqIRosMmgWp/aamdV9zNtwDgVwAWiw=; b=2
	bcLm+HEX0SoOj35ytZPPDnLfOrRSQnRQD4QMWvIZyaoIhJkJPQEZgyJpVNs4D9aL
	xQY/w7yKbg5Bq61/3bi3AGCtQKUTybAJHiAx9Jf7i1b6JHEuSYPCHT4maihRYEjl
	F6PDFSY6uXDQCzYE7hr8xfQ6Z54O2Bqde8EBIrfM100f7tVWSTIw/gawFEY174nY
	3pprCIP494xi+8afV1g35WN0A1nX4vlxW5K/5dA7YdRayBuigeMXt0ufuAw0CeR2
	qYAnfe7somW0oJs49ZLB9wzzTmjRgaVfqsjHLwGND3f0J6KKkXdb2XpRFX5PkUqt
	N2ALUZF61T4tNUKSiXY0g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797407564; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hcJqRK1NQPtgPo3royCDzD4b8QK0RS5R+YpS+TsaYBrQSgo
	6bONCAxf+izDdox81X1tmGH6AGP8WqOLiu42uTYlb4xW/0wSYpc5kTTbhyxoTkKQ
	NTjEm8arj9SfS5E/x3/uZRei7kFlfhdqyXDwmar7d6G5CzRdam5g/FfwH8/sySZE
	b8W7+3WlHj5xqtQnqh5ipNjFw9PYstfceTCBF2ysvbHMMI2uUBZW9iEMaauUhTa+
	S1W2PwxEE4D+vDdOxmMTXmkx7rQATZ7HzNCIRWZnPvXPaapIkxgdz8+qQhIc1/Qd
	Us+ms/sJ0n+uSG56CEw/7M37NqsRruiaOVTnvqg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RU8u+CxVvT4caBoKBaw0yqNoAOwvYuB+Fm2cUbcYUSE=:be0Ai7FldCMIUwNCFOL982BMrjAFvxNU/XMONqbcFS0=;
X-ME-Sender: <xms:TEMiax2rXvqnr1ZJwjyYp2bUta75ZL-KqcpCSlvTAUzK3WSuohprJg>
    <xme:TEMia_jgmD5qxbwmOQA6RczwLT49U8HGYm7ZR983-8wZCj5j3OPgaQwp5gfn6FHmc
    UWVWqKMsP1RVXiM1_eGcJ3W4VdvpXgRvVTOs7TumViQMjOYKsYKKA>
X-ME-Received: <xmr:TEMia_ShVKpt9eE6kgAB2wNsSBdn68E8zaqK56CwJv3xm-JQmfC2ZC6Epf4PKu7ttiLffpM>
X-ME-Proxy-Cause: dmFkZTFGnK8c403sIyZmY4DUb5GlkjzF9Rylr5ShayAEa52WCocz2ySX3l9YkVAqpJfHif
    UQNLFNPaX4OuWIG8NAysPap8r0Hr1ZEQYDYs7HGcCU39nN8hKh+mfrJ+BRldxtC0ynpZaw
    BLQ5SgzQkqwZiWxUhCIHVV2U2XcFSOLbrs9qxrPPyUXpQw3purFnBO7dLe8X74UEs2DMUT
    IgvZ+/CkBANSKhxPZGOK3f/D6V/4jo3K8WPdNAW3FhYidxZwD0M4qyivNYEgQCl/batIdv
    SdaFXEkqGp3kMke+iOs+yZfYuDimgZCcepTQxlacBkigkm2maGwLaHoLEhIsB99wUP0DrF
    xFM3bEbttierU1ZgMVzxIGKktZ02KBWdAW8S9SFOW4r4TYulfpw45GWZLe9HolWxO/DLip
    BlEKAlWFKpbALX9U2rLAggpBcYJ2Sv4Tus9rSEvOVJsS5bWzcxfGY7KHVc5QLDHoCHef8D
    FlMGXWWs33dfbOgeIo5wlFemewBciuCwKRa/kCRdbLcEZmaP0Tf0kGzYlYBnb8CsTctmYZ
    rIwLihVez8+wYYCfZx6d/zbDvZy//C3IAxR8/mVBzBkkFZ+f90Cq7dddzKn1eixiw+1FJ6
    1seYBbrZpisjK7+/JgbyxtnYvbdm3KSGdAV8yPGriqQdKT1AYL4Rt3JNTrwg
X-ME-Proxy: <xmx:TEMia4iwRF1g1FZMFv7k8RazE69vEHn_7Tk-ai9GWsp_awuxyoxWsg>
    <xmx:TEMia37VmoTg5casiTVoErgu8R7HG4uNX-rYqeN1bp6I6JDbdiRSgA>
    <xmx:TEMia9CbdbDReRulBn_LKl94EYZpyoKVeNym6AW8fUUMRh5uBOto0w>
    <xmx:TEMia2ZBoz0XdTp3BQtE6dcxBdJQPAziCT2eJmEpDFo3bkDaz5h5cg>
    <xmx:TEMiazhxVIiNF2JBN91JpjtPneStiFfCGe9VTNfrn7ew7JJYxBceDx98>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 02:52:43 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7daf608f (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 07:52:41 +0000 (UTC)
Date: Wed, 16 Dec 2026 08:52:37 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH 2/2] diff-delta: extend candidate matches 8 bytes at a
 time
Message-ID: <ayJDRaOOxBMbu3_S@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <b13e7a2bfabe8b31a34ea4d4f8c4e126242bed5f.1797326987.git.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b13e7a2bfabe8b31a34ea4d4f8c4e126242bed5f.1797326987.git.gitgitgadget@gmail.com>

On Tue, Dec 15, 2026 at 09:29:47AM +0000, Daniel Lockyer via GitGitGadget wrote:
> From: Daniel Lockyer <hi@daniellockyer.com>
> 
> In create_delta()'s inner candidate loop, extract match comparison into
> a static match_length() helper that compares 8 bytes at a time via
> memcpy() into uint64_t instead of 1 byte per iteration.
> 
> When a mismatching 8-byte chunk is found, locate the first differing
> byte with a single bit-scan instruction via first_diff_byte(), using
> __builtin_ctzll(diff) >> 3 on little-endian hosts or
> __builtin_clzll(diff) >> 3 on big-endian hosts (gated by GIT_BYTE_ORDER
> and defined(__GNUC__) || __has_builtin(...)), falling back to the
> byte-by-byte tail loop on other compilers. The big-endian path was
> verified by inspection (not tested on big-endian hardware).
> 
> The generated deltas and packfiles are bit-for-bit identical (verified
> via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).
> 
> Benchmarking on git.git (AMD EPYC 9575F, GCC 13.3 -O2, hyperfine
> 5 runs) on top of the previous commit:
> - pack-objects --no-reuse-delta --threads=1 (33,440 objects, v2.50.0..HEAD):
>   5.294 s -> 4.708 s (-11.1%; -23.3% / 1.30x vs master)

This result I can actually verify on my machine. Nice!

> diff --git a/diff-delta.c b/diff-delta.c
> index 08017bb703..c1cb49ef69 100644
> --- a/diff-delta.c
> +++ b/diff-delta.c
> @@ -316,6 +316,47 @@ size_t sizeof_delta_index(struct delta_index *index)
>   */
>  #define MAX_OP_SIZE	(5 + 5 + 1 + RABIN_WINDOW + 7)
>  
> +#if GIT_BYTE_ORDER == GIT_LITTLE_ENDIAN && \
> +    (defined(__GNUC__) || __has_builtin(__builtin_ctzll))
> +static unsigned int first_diff_byte(uint64_t diff)
> +{
> +	return __builtin_ctzll(diff) >> 3;
> +}
> +#define HAVE_FIRST_DIFF_BYTE 1
> +#elif GIT_BYTE_ORDER == GIT_BIG_ENDIAN && \
> +      (defined(__GNUC__) || __has_builtin(__builtin_clzll))
> +static unsigned int first_diff_byte(uint64_t diff)
> +{
> +	return __builtin_clzll(diff) >> 3;
> +}
> +#define HAVE_FIRST_DIFF_BYTE 1
> +#endif
> +
> +static size_t match_length(const unsigned char *src,
> +			   const unsigned char *ref,
> +			   size_t max_len)
> +{
> +	size_t matched = 0;
> +
> +	while (max_len - matched >= sizeof(uint64_t)) {
> +		uint64_t a, b;
> +
> +		memcpy(&a, src + matched, sizeof(a));
> +		memcpy(&b, ref + matched, sizeof(b));
> +		if (a != b) {
> +#ifdef HAVE_FIRST_DIFF_BYTE
> +			return matched + first_diff_byte(a ^ b);
> +#else
> +			break;
> +#endif
> +		}
> +		matched += sizeof(uint64_t);
> +	}
> +	while (matched < max_len && src[matched] == ref[matched])
> +		matched++;
> +	return matched;
> +}

I feel like this helper is unnecessarily complex for what it does. Can't
we just take a variant that doesn't use builtins at all, like this one?

static size_t match_length(const unsigned char *src,
			   const unsigned char *ref,
			   size_t len)
{
	const size_t BLOCKSIZE = 8;
	size_t n = 0;

	while (len - n >= BLOCKSIZE && !memcmp(src + n, ref + n, BLOCKSIZE))
		n += BLOCKSIZE;
	while (n < len && src[n] == ref[n])
		n++;

	return n;
}

The funny thing is that it's actually _faster_ compared to your version,
even if only marginably so:

  Benchmark 1: master (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    5.501 s   ±   0.060 s      5.436 s   …   5.583 s
    Memory       405.5 MiB ±     0.2 MiB    405.1 MiB …   405.8 MiB

  Benchmark 2: builtins (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    4.825 s   ±   0.072 s      4.737 s   …   4.924 s            -12.3%
    Memory       401.0 MiB ±     0.2 MiB    400.5 MiB …   401.3 MiB           -1.1%

  Benchmark 3: memcmp (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    4.816 s   ±   0.094 s      4.721 s   …   4.919 s            -12.5%
    Memory       401.3 MiB ±     0.2 MiB    400.8 MiB …   401.6 MiB           -1.0%

The difference may be in the noise though, but that means I would
strongly favor the less complex version because it's more maintainable.

We can also play around with different blocksizes. If we pick for
example a block size of 16 instead of 8 then we may use SSE2 on x86_64.
Using "-march=x86-64-v2":

  Benchmark 1: block size 8 (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    4.787 s   ±   0.006 s      4.780 s   …   4.802 s
    Memory       402.2 MiB ±     0.1 MiB    402.1 MiB …   402.4 MiB

  Benchmark 2: block size 16 (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    4.719 s   ±   0.033 s      4.680 s   …   4.766 s             -1.4%
    Memory       401.1 MiB ±     0.2 MiB    400.8 MiB …   401.3 MiB           -0.3%

There's certainly diminishing returns here though.

> @@ -382,6 +423,7 @@ create_delta(const struct delta_index *index,
>  				const unsigned char *ref = entry->ptr;
>  				const unsigned char *src = data;
>  				unsigned int ref_size = ref_top - ref;
> +				size_t matched;
>  				if (entry->val != val)
>  					continue;
>  				if (ref_size > top - src)
> @@ -390,11 +432,10 @@ create_delta(const struct delta_index *index,
>  					break;
>  				if (ref[msize] != src[msize])
>  					continue;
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

The change itself makes sense, thanks!

Patrick
