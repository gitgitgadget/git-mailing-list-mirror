Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340463;
	b=awHKF5Nh7Ce+xR6NCILEAnDKGGrqduw3oA5gc34anFgs5pn3jAYfrgwtvM9fDvBrHH/1
	 XPywRopoGzVr6U1xXZGNSQZqKjVy3+ENmVkLpvUsikC76SinLZW+IA2wlfb/kwWuwH8bP
	 cH8I+czTF5T6ZtFExbHXigJSaAgYHeRyUHWsWiHjBaB8nVeN1YVrMfHVoZF/T4jls2K5z
	 3MdtnPpwlt/wJSkqQ0nar/2RQMdPKWgbYAwmGTYfG5nLqT3Gyd+jx3KeYmykvRTfdObzb
	 sybq2SsSuXN/SowcFJhJj0e5Djrrio8jO3juqSSJWga5+O8KhIBkp5BBq9zs9dwhTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340463;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KvPj/PXySKFd6BlHr9/ZcBcjZkxhqMXWG7L/Jd7nrRA=;
	b=nOJtV9nVlhHOm9cExeygk5THVmVzeadwNpOQ4JULYxr5ZD+NZV5S1YV85+oj39NX0kmn
	 F/EdH1tsyYmoESR/rZOBX3o5dHFTSSKW9YI9YBE5D7NYcMg4wQ+6muNdvmsj1bDhYutL+
	 uWRtbfNPAisKVPY8nbtwFm57larAHRFERP5W8KsV3h0shH0ZY8CJP1FTrMJ60pinXswYi
	 pxoHto4rXX68xFZviKcyWdziC15o8mgNpvJBD1xaq/f/MF8z07023AIksf4Nvd6hTjNCv
	 5DuK9lbPqnY9sQoySqIy04c2dbzVh70dSjVu9al+hRWtSviHlr/DaPDlTdbJqm+M4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Cejtokti;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=alN08yuN;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DAF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Cejtokti;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=alN08yuN
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 9AD8E1D000F5
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:14:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 08:14:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797340462; x=1797426862; bh=KvPj/PXySK
	Fd6BlHr9/ZcBcjZkxhqMXWG7L/Jd7nrRA=; b=CejtoktiqyKWIz/YETRuJJY1Sa
	htqEymPm3iWUOF67Dbp8B9ZFIkwhCtifj7/OhlZlQEK8cU0z5VFrkJcKcZk1F0v6
	Ic4toCZFzP1WXvKEzoPgfK70GnHm3i7GbQ2w3hKWSwGyeMUecWexxYm5AWWSLi9H
	tGLiHmHMcq0sU32tmH/DJAkOMa83x4g8VqT6CIx1t8J2f2GRemGp7Cf2IpBsqq9T
	grC1RK1IqLN5j7O387yRWt8qNf9oBmGwlzaZJbpddBOvq3laLcqcNv5Hd3lmW9do
	f9FYpbgwwNkkovuLQNx28va/KV/k9ARQpdyoFE+982PSsow/ZIJzhTgSIB7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797340462; x=1797426862; bh=KvPj/PXySKFd6BlHr9/ZcBcjZkxhqMXWG7L
	/Jd7nrRA=; b=alN08yuNbrD/FeahJ0Ryr5BTWDJtI2LnStdtxMdsmB9GVLYH8zF
	1E+Rq+hCBZXl68pg1VbQqvROqsVwEcLjG6fIp3UeeqQNPc14Smjp1Wwiv8nNLz4r
	qtA3u80D/vDEwTebNFtsNcCDzKsScWwjZwdJuuuji1Der/gbBFiZ1sm8sQ+PMLAi
	uETSS6YHFTF4buE/cpGxjN/BjslQ9Ih5/J/aHFZFsFdvfpYk3+F+qIJmHrY3Vpnv
	4opvGY7Zye/Kl528GxlnLTv8iwGbk2Ho9Su92Aejj5Fw/3BuszDe/mtXVwbFfttI
	pZ1/4rFEFegOAUabJUStMJR96FtZryUIWwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797340462; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:E7P1Ah1zJpVqQzj/AFf3zvqVU2eOcE0dHMT5wfivHMqWNsi
	IC9dZqvJAJyx0RBHWGMyE3Cp5WQ9tE0eILqtseGv0uIYDXXp3GmbZH8ZG6MNfSfV
	1JsRoI9XmFnVA9bwSaGxn9H0YKrCZ7rFFVTjtRKWZdKUX0BCcF9sbanFKp0Ro1V5
	CXLUWOOS3kEHg+1wCClv9WrW8z64Bn2dECPiMgPZeA7Ox6zxvz7fubK6dlegsumk
	2w+QlXNdrWY9C3jXHypwiVPT/bwaMzLJoIrfUjUjlzN5arbyM1+mfsMYQGemGj1J
	e1fCIEA671xjD70DvALdYfdEn1462bE14EG98uw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2WnPSyao6+WlIFPIQKsEtIxAemRHxU2VcoBgZj5kTcI=:TDp9PO0PF3pzTGfNSo25yBUADDeAu0gITSMTkd7dhD4=;
X-ME-Sender: <xms:LT0ha1UA0Wv8FLvMtzh4W1oNUPoes5UlQnR3PR5r5x-Qy_2IbNjI_Q>
    <xme:LT0ha9B5d2SmGLAZKZar85Iq5uv8ss0yUhkhVTDrKCzXGq4WmMHv3Lh8q3x8H_E_h
    JWvzitBBrS2rG-ngjk-vxHV_PLdqt91twI0QgYGg2iGblYLFrCsEH4>
X-ME-Received: <xmr:LT0ha-zFjf6Ri16qU1wFn_T3xm62VSLWCfIipuklRpQgyAraN46cNQRjbk0p7GQlS_7jBA>
X-ME-Proxy-Cause: dmFkZTFG99K6Y/hsrlKMjpTUvuCYtQFUCcp8jh9xxSERKIsP9QPKOCFSvAB6EqsRy++9R9
    FBZ6Fd5MCwWK1MER/vo9O3z3lSekvM9HYuy0+x6h6fBV8DZ+LmmNhctLf2+DnVIB9peTg+
    soROC5jqyVji0g+EvSJGcjt3Y1rNBddk3txIJNT+KJBaC8EX3SG7LW3BIuW6WlFkSnSjOn
    JBOFSdTgMcHGcHDSUF9qZfgbo9obKvHYESguISsj8u09cPnW+c21K37KvR383pSvr69N6Z
    ZZJ4Ps6qhrSJHwDruMYoFpvnryooo1AfHCbMR6d+uMo5RdKNDZbnFlrPibF8ZvR+kOOZJd
    +tiJzfY75f6pXaBztirihSOBJ9nxicVUBRcYFoaiJmz0YzCXSslJSxfAuojiXHDTgifiw8
    TibKU0upZywOlPbMZ/TU4BeKvQXyr2mba6WOXmvVJK267Gn3PTMYmIySbRSSmzeS6PaDpz
    gLxlu19+8IFxlOWtMtDH1Fh+z4KclGqUmNo0jrhMMXEczHnvuVNUUAM0zLeBvfm8dVJYU0
    KeT4uRn0rbwXuwyuVRTCo0zT0I4AjfHrYESCs67MtXvrOPHVALIqbEqRN1eFl/D6fUiOru
    jby+V3iaIVIuhXse8RQXRFj4WaatRRdSk8eGKVTDC4YrOxNX79HMm3z1tSiQ
X-ME-Proxy: <xmx:LT0hayDRichH93Wkpopf7DGeyNLrjvKmo8I-zec2gtUcBwXaPc1b2w>
    <xmx:LT0hazZGciif1lQ2fTx36J97uyc2sdk8QSUOfzd9go4xVqFApYQ94w>
    <xmx:LT0hayjqFXw4A7T-5tnPVkPd4Y20ymRudhfI7LAgAIaRgN25d8lKxw>
    <xmx:LT0ha96sZ4DXzg_I-StvKccLuUo0JSOSIwH_OUQWBIEx15w8cBC4qA>
    <xmx:Lj0ha3ZZkM7_6M5XGEYgrSDo5h1QG0OMvIeR4AiNGdCZmncOmwmQq8j8>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 08:14:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 30b2edae (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 13:14:19 +0000 (UTC)
Date: Tue, 15 Dec 2026 14:14:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH v2] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
Message-ID: <ayE9Jx0rjFfC3Nln@pks.im>
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
 <pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>

On Tue, Dec 15, 2026 at 01:02:27PM +0000, Daniel Lockyer via GitGitGadget wrote:
>     Changes since v1:
>     
>      * Move the declaration of uint32_t base_pos into the single-pack else
>        branch that uses it (suggested by Patrick Steinhardt).

Please make sure to respond to review feedback not only by sending a new
version, but by also replying to the review comment you got, as
documented in MyFirstContribution. This encourages human interaction,
which we value quite a bit in this community.

> diff --git a/pack-bitmap.c b/pack-bitmap.c
> index d3c7997fb3..171427d36d 100644
> --- a/pack-bitmap.c
> +++ b/pack-bitmap.c
> @@ -2299,7 +2299,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
>  
>  	if (type == OBJ_REF_DELTA || type == OBJ_OFS_DELTA) {
>  		off_t base_offset;
> -		uint32_t base_pos;
>  		uint32_t base_bitmap_pos;
>  
>  		/*
> @@ -2315,8 +2314,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
>  		if (!base_offset)
>  			return 0;
>  
> -		offset_to_pack_pos(pack->p, base_offset, &base_pos);
> -
>  		if (bitmap_is_midx(bitmap_git)) {
>  			/*
>  			 * Cross-pack deltas are rejected for now, but could
> @@ -2335,6 +2332,8 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
>  				return 0;
>  			}
>  		} else {
> +			uint32_t base_pos;
> +
>  			if (offset_to_pack_pos(pack->p, base_offset,
>  					       &base_pos) < 0)
>  				return 0;

The change itself looks good to me, thanks!

Patrick
