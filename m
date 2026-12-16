Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407550;
	b=SkgrUM6Z6Tn5CM6KSd671mp/JUTdUn/H+RPwpYcu2AlpQah6dtfdyC2tT+UQBFq0EO70
	 K20TUBxZ+YWzIsOfGu4AZDD6nGOkY0h2uOgkrJLNciURA3Fjh54svLCWz8QUKv+tUZv47
	 qsbMcWviob9/coyHvZksYLI7lmZRoYuqYQxc0O2cXe58hMNCNQG7nanaNmvhwaG6FsXyu
	 dY3C0qCDxEWO04CHEcXSx6CPy/pZPPqkJGDln4Ow+ivpMk+olNdO6I1wxJOoAJF4Xb56n
	 oF3Ez6DLZ3IdERgGR/dE6c1qOWbNAaewcEx7ZygsFhwPsUZY5LvQu9ZlhS+GWWtfPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407550;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1oKVBUwA2dHsMhyooaVPKqIuxjGT4+y7dzG/NOxguhg=;
	b=N3V4ez+nIv2YBN4CXGBj3ILahcDQE6QbRzC0Byj8aj4EUtzSkj+VP48zicwYsLHE9bzn
	 IWzBoRSeOupN+kNl8I0K+T8I1UDp16/Xuanksc0PcuiKZ3qPaOymwVpOjV8SrGAWbLFYC
	 5xoerRkGy+qdCOiK3OfitDIQfNetRhODBA1Mt45jHWzShTnZNy4FyzJ7gme0HSkQkVmvp
	 LsvbESmUXkEM0gv7if6eh9EYKPUw5cXwwYueXnEpSaDIlQ8oSw4RDPX7Ym9JyNFhXAB1I
	 04DmZ+5/6Xs+UdhbByvMxRkHQ3EqM9fK6w//cGxyKxCCAWH4ZLkzUt9Erl1d4ZlhWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=cl6Vl2E1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XBQldSt1;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1522A606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1522A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=cl6Vl2E1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XBQldSt1
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 0E85CEC01E8
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 02:52:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 02:52:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797407549;
	 x=1797493949; bh=1oKVBUwA2dHsMhyooaVPKqIuxjGT4+y7dzG/NOxguhg=; b=
	cl6Vl2E13wTOQqFz1Br3TqvN7ns69OfB9crGyDVW4CqyGMqJHOK1IblgfASJzv4X
	nhanjJCoNjtJtZfjsmri6y4Z7Y3vFp0ipd/GQLZ4eQHcOPshnZEw95piO0RQEl0x
	+eDPQSzuHxHRsUI3TrcDb8cW88I8ru1Lgy9hy+HS2gIPgYcTbz0HfhMcxBzrYjIt
	zxEkLOZoGx0wH32/c3LkqhFqeI7Yqyx7vMEkf4Sg7Eea1xX8ZYwIznPLYFQPXynh
	4KLPumWIqrlKv5I/JU3GfCACMhlICFejudLBDOy18W8hCu/EaueL8V5HIl68y0dt
	0c1vnJrHEN9kEUQt5wJd+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797407549; x=
	1797493949; bh=1oKVBUwA2dHsMhyooaVPKqIuxjGT4+y7dzG/NOxguhg=; b=X
	BQldSt1iFvIu+WKv0Slw3MSHwaZA0Zkqmz/szgpPu6m9VrAlO7JHLr532IN0yjHD
	xZYosH6HQYtXR/nCENGYO8+qYoHPLi31x1lTEjOL+e+XBxCHe6zjOKMiRF9k4gib
	GbLE0XIoE1Q7w8IiIB97MrIlPkpWAWv4WVoJqywE/SzBvF7iaF/OEgK9xJzsR/aQ
	dGDEULC9LcupWw6l1oC2w8aKV9qhUsZmNct3ngqTUmmw44ZVH6sG2G/1LVepWVE0
	2zTpxoupEx3VHZS427uFKnDL1+26RfCgZWMbn3msOl1lxGT1e5Z3BJeLJNteohmn
	AvpKqzYSI2N1GtWBLIyfw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797407549; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:olG1wzJbRtGfWP7Nmdzdinjdlx+5jj15q5Q5RHSzA5rKQ+8
	B9r+Qrgsok4pt82o9IadAWYn3Aia5M0ABHfiSmgg41HUBI7K53Qgp5V7Uy5b0jER
	4IPSjvsTyaaCvLVVg+DBEQcvfIkJJzfUmKESafAUXoTSIY48WEVFW/AkOJSqeEOA
	wDEOnzIWN+aXiHnGyquBVf1UKHUqeirGRNOrW9Ck1ijqCeiEpYEm42lvdTnjAT3Q
	MeAFiG5rUZv1BmgPL128u5LWJU30kF3h0IM9Vi2ru+yjRr3jqBQZdlO26iO/O0l6
	kaHR1Y+jD2fVq3UPWlSxasKx757qXdrgGF/fgTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PpfYAtB2NlbS8m65IU2MHWSaTlOAg5+9Wj7UaW4pbeI=:DeV02Zua7a3hto0bVyPGANyDgRR+I5J7xAuqZTQreHk=;
X-ME-Sender: <xms:PEMia-8UQmRZwClieJEnfbIjuRO8-bTcfRr7fLMBYSsD81Q4jwN4vg>
    <xme:PEMia2KbF0_6YN0w1-_omxgq3o7-B90WzQCn14uBMptnp3ppmgI1fzT_a8YZYA14h
    wV6muGNZ78cLbxbHG_k0Tuqi5ZZSqaeYMN5QQYIdJDobw7XclT_wg>
X-ME-Received: <xmr:PEMiaxY9fVG47vCczXIu15ZPKZ5RVGjEY3YS1sfGBhPDIsIqF1ORidoyY5G0F50pBTW2OLw>
X-ME-Proxy-Cause: dmFkZTGiqkYaZiiL1SSk+G4tkeBh8okeoJE9Jc2tHdhpoKiQrUnBTldoJd6rNBCVl5GE7a
    lr8UrQbBuvICUreGh0pJ68XKmGxaGDyT/OBEpBNMFKIqO2un8DiUKrC+51hLZaCvqsT0XD
    TrepwVkZOlNa8jkSHJE2Mdo3NlSPsHpjPNI1NmB8Rz0TKbKQ+jTFaqMpTANpfGx4+eCdvR
    Yj4Eip2WZEfHf+46/q4KrAXgFueZCLKW5oYMk4R7S7QAN/r2PVZEwcwwoAd0SMZzCzu6lp
    i+6mXIKkO/L3AFKMMoMhHEFPj73b/l9m8qXQBlgORiFVfIExTEKVXKpLrQt9jSXLBOPXmU
    rw03xQ3gYbCRsnHvD/Hc/WsGCvumWDlyiLMFaOPuW1GeXNHg+MswfVyUEbon4h56xC1DON
    p7zvRuRXbDl2DG/qOIIIwrRYn1dVqaxHTnD86XTzxMLbNsp71iWhTKwyml3xUmBskCzpC3
    TOkqwKtEsjZXp2y5xRNzirRe5dYALHYSliYLNwen+ux6hvfAvqfPYejSnlg6GbglfQgD7H
    0ox9HmaFobpkpgokP82cRZbB8nc9fuK7ccne3RTIQt4Lhi235Zo8vPgNGW8zZDgEHjc1Jd
    mPBMLWPNwpmggS1aP9G06jyCGXI06CXfiIfrj2TP34qi/tYKvkBoKN9xYiJw
X-ME-Proxy: <xmx:PEMiawJKR4Qcw3bNMIeyY4ylB2DBESB2sQjnpgyHobVxo9NliYwt1g>
    <xmx:PEMia3DKEb_6gb9mxkZy7Lzyr704Pk8G9o0sWNv2AeVlwJAnja5IEQ>
    <xmx:PEMia9pSRSBACiK8_61kWKWRyXb1YTfZ9zJSXPsjWiaMoxtGJh99CQ>
    <xmx:PEMia6gsv-D3CymN_BeOaTpKF492MtjCVLwl0pzV3FeMDTgxErcRlA>
    <xmx:PUMiayKU8tO9Ax2Zb3MzmYKSY94A3HgYANzteUsxmsVdWdEpqtX2wX-0>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 02:52:28 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id aacde8c0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 07:52:25 +0000 (UTC)
Date: Wed, 16 Dec 2026 08:52:20 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH 1/2] diff-delta: skip candidates that cannot improve best
 match
Message-ID: <ayJDJ5b88rbuTmni@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>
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
In-Reply-To: <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>

On Tue, Dec 15, 2026 at 09:29:46AM +0000, Daniel Lockyer via GitGitGadget wrote:
> From: Daniel Lockyer <hi@daniellockyer.com>
> 
> In create_delta()'s inner candidate loop, the preceding
> "if (ref_size <= msize) break;" guarantees ref_size > msize, so both
> ref[msize] and src[msize] are in bounds.
> 
> If ref[msize] != src[msize], the candidate's match length is at most
> msize and therefore cannot satisfy the strictly-greater check
> (msize < ref - entry->ptr). Skip such candidates immediately instead
> of scanning up to msize matching bytes only to discard the result.
> 
> The generated deltas and packfiles are bit-for-bit identical (verified
> via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).
> 
> Benchmarking on git.git (AMD EPYC 9575F, GCC 13.3 -O2, hyperfine
> 5 runs):
> - pack-objects --no-reuse-delta --threads=1 (33,440 objects, v2.50.0..HEAD):
>   6.137 s -> 5.294 s (-13.7%)

Hmm, I can't reproduce this result. The proposed change _is_ faster, but
only marginably so:

  Benchmark 1: ./git pack-objects --no-reuse-delta --threads=1 --stdout --revs (rev = bench~2) (3 runs)
                  mean     ±       σ          min     …     max
    Wall Time    5.429 s   ±   0.008 s      5.420 s   …   5.434 s
    Memory       404.1 MiB ±     0.2 MiB    403.9 MiB …   404.2 MiB

  Benchmark 2: ./git pack-objects --no-reuse-delta --threads=1 --stdout --revs (rev = bench~) (3 runs)
                  mean     ±       σ          min     …     max
    Wall Time    5.392 s   ±   0.004 s      5.387 s   …   5.395 s             -0.7%
    Memory       402.8 MiB ±     0.1 MiB    402.7 MiB …   402.9 MiB           -0.3%

> - pack-objects --no-reuse-delta --window=250 --depth=250 --threads=8
>   (11,453 objects, v2.55.0..HEAD; smaller range to keep --window=250 fast):
>   3.931 s -> 3.603 s (-8.3%, user CPU 19.404 s -> 17.451 s)

And I saw the same -0.7% here.

> diff --git a/diff-delta.c b/diff-delta.c
> index 7cbedeb507..08017bb703 100644
> --- a/diff-delta.c
> +++ b/diff-delta.c
> @@ -388,6 +388,8 @@ create_delta(const struct delta_index *index,
>  					ref_size = top - src;
>  				if (ref_size <= msize)
>  					break;

Okay, here we ensure that ref_size > msize.

> +				if (ref[msize] != src[msize])
> +					continue;
>  				while (ref_size-- && *src++ == *ref)
>  					ref++;

Whereas here we compute the shared length of the current candidate with
the source.

>  				if (msize < ref - entry->ptr) {

And this block here ensures that we replace the current-best match with
the candidate when the shared prefix is larger than the prefix of the
current-best match.

So what you propose is that we can skip all the work to check whether
the prefix of our candidate matches the prefix of our source in the case
where we can trivially prove that the candidate's prefix cannot be
longer than the prefix of the current best match.

This is of course a bit of a tradeoff, as we now perform an extra check
in the case where the candidate _is_ better, whereas we may skip work in
the case where it's _not_ better. If this would yield the results that
you mentioned in the commit message then that would neatly demonstrate
that this tradeoff is worth it. But at least I cannot reproduce the
results on my machine, so it's not clear to me whether this really is a
clear win.

Patrick
