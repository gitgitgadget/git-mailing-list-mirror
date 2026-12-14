Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241498;
	b=4qzB8bYQz4tlkmlvauTJKEc35D5PGWefaXhapqEf5gNpn5WqcPZmi1+I+quk/hoCjuwH
	 2xogb5yNhXm40ykYJKf9E+OIkLHDZAoeLKAf/U+YrT4s9VPtTtUzmEvlb68hxXu5FYDe2
	 CFdr93Dy/Zn+Ki2tNZy2sBP8h6pX7gaj0OCq8CySFrcyjxtwea5DGH2Y5nw30+CP5mWBN
	 PL08felX79MBWKW9cPpDLQ0CkQKOhFdRdqhKmtkxpym0olXTyuyIfGgem56pbAVcVLicm
	 kjss42mcJOYi7qP1131KKX90xk6U+u+30NeLskKUSPf3st+QzSq65mQ5DpTefM2LjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241498;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=idO9cifS9wfp/1mPADLUO2oPpKoaFpfwIIbqX9/rcnI=;
	b=m2u1QJt32GC2NcTsdu1aDTW0oHoSKleAd7NCosZGJrExITPMrl9phRgwKRJWo+KBALI2
	 vZwol5tLZcRUA8f7cZ3RMUh1WulAPiBQ9Ma3QkjRGZmNCV4MZ7MKryJJZNqjNcCT+PAAm
	 Nmnx/6b8A7zGG3nrNhA2gJ2ctTF0cySwt+Ti5OFhadIg/m3W0KfjprkCGwBBWCl0nlQP+
	 7dJ35FNbOJun6AOAQRT8LDc3VjcgVawcKPu84OMbNK5p0s/SHM10dL6sW4TwaCZZVAcGO
	 Cljb5lXAUHeUJKFe+QlvirZqgIvgZCT+XSNKFKRQuInS4fONDgm3E/Rdc0eR5VSiyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=iArmNd3d;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E1IL0irP;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99466606A32F
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99466606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=iArmNd3d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E1IL0irP
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id D5C10EC0265
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:44:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 04:44:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241496; x=1797327896; bh=idO9cifS9w
	fp/1mPADLUO2oPpKoaFpfwIIbqX9/rcnI=; b=iArmNd3dWd9JNccMd/KqV60O4W
	AiCoU0P971i+Qj3I1/EeWAWdO9II3FR2jr+IQrh0FZJvqG2pxRLhX/6+KX1Q52p5
	ojOthO3JW62t90u7chemO19WWikA7vpD/EhjyA5io2UyReCxcY0s3a/Bx0u3jkb4
	eWHKBquIi38KsdVcixWxWEcemMCKwjJ2SQHcLrxHaz9qkxI9SxgdejEIrtZNFG+A
	uwzTTO6nCh6BNKfNje6uYi47idE8PHMn9FnGbLjsZOb2E169x0ysFFxovUyRYJ+E
	LFXu+ZGkYhedW1nCMaA3+B7HLkiVfzQhafjut6GLWX/+JmgG5dwIGJSJRfJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241496; x=1797327896; bh=idO9cifS9wfp/1mPADLUO2oPpKoaFpfwIIb
	qX9/rcnI=; b=E1IL0irPVLFyNRJV1H9tWM7IQScDL/bKo91Ealr8GE6NBKpysyP
	SViZYGnsrwhha90Phoq4/nuGo9yxQhakV0dO5zcTgAJ3Ns9dvNnYSxR0hYJ++s+J
	wrX8BZpGYjbH/YMYcfvyyxnjLVid/3phRbXgjm0UZOswRw+PZfRpImObi3DUlBbe
	1mToDTOFMGA2gkURpaZnTHziF5/8g38hiPzY7WXmXwAC3PQpPRkVXOGXgFw/rzUV
	T7TT8XS6hOGV2d6/35jyWXWwAbKiXCeR3GESUlrToH+OV1QAXAq+QfWqyp9nwu16
	1eGF9w8nIbSAay6Ree/t1r8Ii4nWVWM2UyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241496; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pndh27dCpBlrw7OhirB0cgF21BzqxOb7OU49uo4wpO4z+5v
	pDZB4UOAQsZ6KRGOBEDmFmh9yuAJVOXosbmbtwU4VlqzCUbgGCvoktOkoUarnXMj
	5RA9cS8phSh1KsWn6W0qHtY8golxll0y9FEr+KmJFt+OXho4stLmtjh0mJmgfDtK
	+8PFwfzTyW4A7l9EyY2CZ2TDi/L3xPwoLLj1KaM4+9u8pTbe4b4XsITC2mUj9kzV
	vtoxgUjfLyVCiltvyz4INutfaDlNGOJFx+cpCncpzgByoLUsXEpzZyYsMxeTxZ9a
	aGM2kj8v6AzglpmlXpyYj4gxsCasPeoFXIvHJKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GE81OdG88WUoiZXpQ3HIZ4pYayvrrEB9NATRczDKnLw=:vpotrpQGUHZeEYY9e1f2lWMZGGszan9/E/vRk3D5ptA=;
X-ME-Sender: <xms:mLofa05jnPTylPWLCjh6X5jidzRCacU0Wkq7059cEIUl-hUCBMTmug>
    <xme:mLofa4c8agoKOD9_yEoXkFwzDAIAxhe2MtFdwQ2D0ByIRxexbOpV3S4y0Ny-h3os9
    olFEQkYubHxWX0kHFqczkTL94dbQP_nDOi1gaaNKlEL9qv_46AG>
X-ME-Received: <xmr:mLofa3HkLkfkqBhzyCtzy8pypSgpsg4Jhu5VjTYl8QmUtf082JXK7g>
X-ME-Proxy-Cause: dmFkZTEWoDSNT2QIT7zF0XaEZWqdY5syYPA8ppTacqUjsRDEoVrMGc2Z5ApcLsDvIpL3Jb
    aTeLjF4qpIPqqZHGnexv9tnby0m7nZj1RC4nRyK9DevT5KvLWTzP30pMohMDmURNUeC7hm
    aT/zIuBBEpbZ9HbjaCK9SdNb3+aaOgyXDI6G6lvuMAHcaRxvULARK1p2N1pVM7DyyspqKZ
    60RPdJp8QdDmAqN40RSsD1C4N0MkYQrLV9OIsD0vnLEjTfiE8swLwKnByHOomY7pm1DkeL
    v3/nXAg96h9TW1sGrdjbb6zHUC5SFI6WoT7FuGaxl4veiqAAqZ4wCqbkctnMKn4OY2Ihq0
    hqMbT6bO1xWLCg0G4YkdWuATUQEYGHr3trM5p99siDhBvyw8O1Dmc+E7qVDzT3bOXDgBHm
    2uDJ4tfo2zA3oA5clELZEaDULPQFe+0+xPlW4Df6ccQXS2eVVtGeajrgJyrsP7SheWTK6S
    qmmZz0c3E72bICLaXCwRtVWtuKp746gTNwCvKGcAevgRsU6/1x3CtYbOeMTS2ewK8Oq47R
    XJc+5ouTGXBa+oaB6dWiUjS1ilsUmTmn0rifaOMqL9QnMsC0S9sNyzRNjNiguqUdRxD/ax
    4VaQ5nl+DF+4f1Z2NYvIyIBYjanOatT9gOOtyi6tHKt/xOtY8WV3uqrAtAlQ
X-ME-Proxy: <xmx:mLofa5R_7RMzRlK_CLRQOkc625y1kI181IBwMdKWtOs2hvI4B3KZ9g>
    <xmx:mLofa9Z5rlIQj1j2x4DKU__vIvc2H0eeEmzETJx1Im6IBATN1FRhqQ>
    <xmx:mLofa03aqexowkAg1mKU63oyKYhc1gba_QQsyIqXQmCUONcj3RlZew>
    <xmx:mLofawoddixir3s4NQ9-L1vHA8zxrDn3nu_nr5d_lncquv52b4Z4vw>
    <xmx:mLofaxdmcqEEwmpHrlMD_zLWN-ezqtReS2afUEaGpdEYKlPfJhDfzXwc>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:44:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d575a7c2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:44:53 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:44:48 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 02/10] loose: allow looking up in an object map
 directly
Message-ID: <ax-6kDviEEciOKRl@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-14-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-14-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:04PM +0100, Christian Couder wrote:
> diff --git a/loose.c b/loose.c
> index d235f9aae9..59ea801c83 100644
> --- a/loose.c
> +++ b/loose.c
> @@ -139,6 +139,22 @@ int loose_object_map_load(struct odb_source_loose *loose)
>  	return ret;
>  }
>  
> +int loose_object_map_lookup(const struct loose_object_map *map,
> +			    const struct object_id *src,
> +			    const struct git_hash_algo *to,
> +			    struct object_id *dest)
> +{
> +	kh_oid_map_t *kh_map = (to == map->compat_algo) ?
> +		map->to_compat : map->to_storage;

Hmm. Now that the loose object map stores both the storage and the
compat algorithm explicitly, do we maybe want to strengthen this check
and verify that the passed-in hash algorithm matches either of them and
BUG if not?

Patrick
