Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577833;
	b=ifbVjHOvU5rszyP8ceAR0Qq7zXLofK4cwJ3rRQWSlx3QXW85WGXI7FkdKz+Ndn2xu0RM
	 0k9TsNPMmvi8Nj4yVi2EUj0yr+AKqbAiXHw/smrt2zC0Unuge0XhW1zBD4LJPpt+tVuQb
	 HJSNh4i21quwsjLpNFj3VVTLjXdJCFVgzDCmMHcO8rTcVqbPpBmBRSLSTf2Mn8NXdhc4R
	 C3i6ApklTBHrSmTCD8mZEFKhb5YZYnM86elUYeone5sLX+ilBAmUBw0hrvIiomDj7Irbw
	 yAU6B8FS4ER//hn+W8g6xncdmNL9gk0P14UTLcNp+73vY72UcolbFTlKV3/9PDNhfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577833;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HvsXmG/AXemhv/6nyxbdPgB2iyCujjY4XO/vaBeGc50=;
	b=GzYkmLwTg9UtdBhjxGF58isxuZDgbIWchmhMNDbF8hKrhXXdK9y8LWaL9j8X6TiuhkcA
	 zFxKOSQfnlFeUHc81OFiqGo2Rd5dac+CnxAq1aJCajflB/diyrRS7QhFaTkFW/ktPbV1B
	 9xjp++czjeqEx0DN3K7UG827hWqOc/Cf5uqk2DGM4Og4JAhdOQAiReVOBO+7AorKx5axk
	 2Gh5RVLAqJgOVyB2ws55snHuO9jSEuRB+fWpWwGm7CpzLghnz/bjr3j0Oq//0MFGie1Dh
	 vp8Wlgx/Dln1xPksVneyJa985zwbwi4a0rYbvbp+ChO8rtzmrEOLhS0zU37tbYfAaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jlDXL+ut;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JnYR+p93;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FA2606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jlDXL+ut;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JnYR+p93
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 72542EC025A
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 02:10:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 02:10:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797577832; x=1797664232; bh=HvsXmG/AXe
	mhv/6nyxbdPgB2iyCujjY4XO/vaBeGc50=; b=jlDXL+utvkzFGV1p3Yx/HOwK0m
	Pq5EJOkhPIdInlCEdHzyeAZInX6P8l27ZTey7ahd+2cmRU4NFpQxB8/vG9py4q8Z
	SC+IkSCZhn/65nLsPou8Y2LNodhuKhK2pfIS5A4BpYS/5RVmacLAuho+QIIumqLc
	/QKRc4X3ndFdjfcA/qbP2/qexNJ7IbRURHdwEf0zYFQY73y4DJUstsbEPNfC/VW5
	g6YX2tI5HfAvUSOrl2CpWE6xZrSZ/EZHfyxzvgdTLZyBUt6Sqg4ejOjfEa0j3WFJ
	zWtm80DDkxyuEKJo96QGn81O+RdPHpS8otL8B34YU7gbKKK7mOElw8yRx9Vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797577832; x=1797664232; bh=HvsXmG/AXemhv/6nyxbdPgB2iyCujjY4XO/
	vaBeGc50=; b=JnYR+p93+7Pbna4ZjulIb7xhIMwE9ivsNqQSNjilfKyLqaO1Vko
	OzAD/oPLBPQzooITURCeq2L7SXCnzMEBSLBlxaEs9p5edmymMfqNInn05aMk0RQW
	eRL5kYoTbGvRXliiUgRYgDotGtS07e+g2BvANwlgTPvVp3qvEpc5woafDVgu4vUn
	LgGgYIE+Eoami7R7jk8vDmYatsjWFBn+1Pg2M9nxi51taY2NGuHIYMuF/Nk+jV3l
	UpHLJWIs7GZvfy40mscgP52dxuqYbR7LzIlGGr2UyPhpgaGWZPP5bfb1+JXuRo67
	nCwyB7pqFqmzLGtZTzKB79lDTX+0ZqXSAIg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797577832; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UP3r20MM55SfgwYQZU9fD0IDNoaWhNF9kkwagh0vAfy731i
	OYQANrv7psT0kOzjytZjDXaXmTPcWA6PtCB/lXFjWpUlFyffv5dG+SHun9ta2mbZ
	+YcQNV8Jq/qfQZgswvNPPSnz0vSHudw8tDEgyouHPRJ7OX2HKTA/lB/HdYCeqaBX
	U9QtoAzzRaDPZEbWaYTCNen7U4WYMbB2ohXvNEeK07KqF5zJc3FGaKx2Vndo0Uus
	VnKxrvy0noo5qp5UVD5LZPUmVdfZte6sIzacsuR4JbdJrlspLsM/EFQgEvHwUpaj
	MYQdzwnXhYxpK7tcbtmfAghLjKJ92enQV71UwOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bbbUkmD4Nx41rMixFdyAsfFM1s9Dm+XT4psNhUSgwuQ=:mlkcMawtDXjKHKO1zOWIa7BYsaL4JgamxYZEPy/BfDc=;
X-ME-Sender: <xms:aNwka6_W1uVd6QXrCLfKOZJUUfYcG6qAynQtdBRQY5w7E7jT9g4oYA>
    <xme:aNwkayKagD5BJD-EhoNu1luJcRUe8VbTb2a0YLJixcDZYEvrSizIR8gveLLFToKEW
    ei_srvJd0YKWHOZkRUCiYYRHXNnmzVGdYQkbiRXevIQ2VJB5quTHD0>
X-ME-Received: <xmr:aNwka9Y0Eu_-OSGKffNSK3asV4uhF87aSqVx0LEVL3MZw5aoK6EulCBJOSpxcJPpZK3MAg>
X-ME-Proxy-Cause: dmFkZTEhPeu/v2cmYGpRHkagb8g1pakyHbQx8W+kLsFIn3NN7Hkq/n8XChF1kMoLfUIML4
    KtlNeT+Tq53yeFURq6cMWo16KEAcT57T2caemeKu6PmHjukeyIQhU4B9QMd1IyKgyNujnH
    CgDpJaFfjXVlz4PVQYlhkh0PAF7mPhdTzsBr9XCb++ZbBeec7d0uMe4LhJdYR+PHkxbdH9
    PPGQqMxqMBAIaudljYe1kHeAUtwVsoIoO+C0q9H6QG7Uwdhz9QkwOSGL6araLwQRF9cw3g
    Y49vi/wUbJ691enTjjGda13oI5WdNW69b9cZ91tmauDNdW88cy2v+iNZDf+Cc69r1MoSDX
    gISMmCYuYwOuspr4c4qdPxqG0JKz7Gu3bJg8Kfe65XlVZWqwr/PbEMrAib3/NIPomex1Kh
    gagStXPES516eKOwLvC2yJMOhnat1TkzKmoTu1DJYzW/x51LKAbMJbx0R6EbvNvj3SeXLk
    fTzDaCGbbndR05ihixJhylqkSBTUCEs3tCoWEfMblqsrZBKSYFcHws/Z6lv7cWIXMF7ST0
    gDuXV/qfZoQQbcol8xXiabXiN4oxXobRu3+3fZijJ4uCAEAei/pWFyqNCd5jXM7P6RjJ34
    969eSbh/09dfBtmsjSTOCZv1pJEkpVra2+V/84J37InLQBZyLZNsijE+C9JA
X-ME-Proxy: <xmx:aNwka8JGS1gzel6BEfyc42kwQjkJw2dsmACFSnlx7bPNPVuS00ihYQ>
    <xmx:aNwkazDo2BqsudU-zGIlcXP13brjRqnLcXR-hH3q0G9BQzdyKDJPYg>
    <xmx:aNwka5p9xwU3qJlxLY5KHQNK995KMpvp6emVVH6KhkW1n8PappRo4A>
    <xmx:aNwka2jgk3REJcc1Iy8I0L6DlJz1bBEC3f_G0WIfMnXq7U9Ze-krZw>
    <xmx:aNwka-KCRQpbEk4pIN0M6a9bEXnio3z92tXLUZ7NPhXAFhq0qWQ5NqBJ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 02:10:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 32969d77 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 07:10:30 +0000 (UTC)
Date: Fri, 18 Dec 2026 08:10:25 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH v2] diff-delta: extend candidate matches 16 bytes at a
 time
Message-ID: <ayTcYcC97p2pGICe@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <pull.2367.v2.git.1797535751600.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <pull.2367.v2.git.1797535751600.gitgitgadget@gmail.com>

On Thu, Dec 17, 2026 at 07:29:11PM +0000, Daniel Lockyer via GitGitGadget wrote:
> From: Daniel Lockyer <hi@daniellockyer.com>
> 
> In create_delta()'s inner candidate loop, extract match comparison into
> a static match_length() helper that compares 16 bytes at a time via
> memcmp() instead of 1 byte per iteration, falling back to a byte loop
> for the remaining tail.

Nit: We typically start a commit message by explaining the context of
the change first. It would certainly help the reader to write a short
paragraph (two or three sentences) what the function and loop are even
doing, followed by the observation that the loop is very hot and thus a
good candidate for microoptimizations.

> The generated deltas and packfiles are bit-for-bit identical (verified
> via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).
> 
> Benchmarking pack-objects --no-reuse-delta --delta-base-offset
> --threads=1 on git.git (33,440 objects in v2.50.0..HEAD, hyperfine
> 5 runs, GCC 15.2 -O2):
> - AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
> - AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)
> 
> Suggested-by: Patrick Steinhardt <ps@pks.im>

"Suggested-by" is a bit strong as you're the one who has suggested the
optimization, I don't think I deserve the credit for that. "Helped-by"
would probably be more fitting.

> diff --git a/diff-delta.c b/diff-delta.c
> index 7cbedeb507..5917f40548 100644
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
> +
>  void *
>  create_delta(const struct delta_index *index,
>  	     const void *trg_buf, size_t trg_size,
> @@ -382,17 +397,17 @@ create_delta(const struct delta_index *index,
>  				const unsigned char *ref = entry->ptr;
>  				const unsigned char *src = data;
>  				unsigned int ref_size = ref_top - ref;
> +				size_t matched;

Micronit: while at it, we could also add a blank line after the variable
declarations to make this at least a tiny bit less dense.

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

Other than those nits I think this is in a very good state already.

Thanks!

Patrick
