Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943178;
	b=N/FOBPs0W2hXj9ztMR6qbG5E70AWBYu9DeRQrwKkNPkIuX0/zERtMcvyiEbpVeyT3sGl
	 mJwcJpiOfRIv/FHEyDF/Y2dqAiYdVBzv7P3Ifqk8JlQjITC2oHbZE/nvqcoMj48AFKVQR
	 JVJKDH5Rjy30/gpxxDClNQHBSeR0YCXfnptViWl/+98criE9jdhbIlfXUpMrILBHCzHtz
	 FMgql8onguywEGQv8vdbCOZf0ONn3k4pGcs19C7G4eaL13kIDHaTt+fK2RWddiHCohwEf
	 wVqN29UPogPVrwk0B16z2t14ApL6Vwx/nXlpt/7VGRaIRUqIwLffm4+IGL1G7yea7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943178;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=N8heeqmSxBikHimkFAT4E8fpa8OHNgM+QIsgvgl2X1c=;
	b=kSWGMitlm1LBp/Cox9AOIq+tJZIyghpOq2sn0iuou/UScaQqwv5kVtRsn6zvMChPwD9r
	 866PK/cwNVTgqPqzgoF/+LEJf7yX2/Bh8hjAqSSynxKNjDdzKp4NTsDfru7lJKXK/piBf
	 3+k6MgmDJtHvDPRb5eUce7JhqtyFXa6ECApBLJB0gM98sntc8g5frVy8a4zbcI+nMfBbH
	 APKa/BWBf1kudqusEwmtIlJet9A1cWkLBZCFSkD+Yxjd4xYCmy3AlNYxEcDeCLNvxywro
	 WMtTDDhXRpVQ1OfZBmKqSCkSC4XRA57/sDjDCIAmJhL5LAOkHJbZEb1Nz+pA/SK52ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=q5berMWj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="TWnV0/8q";
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD76606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=q5berMWj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TWnV0/8q
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8EC401400093
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 17:52:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 17:52:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796943176; x=1797029576; bh=N8heeqmSxB
	ikHimkFAT4E8fpa8OHNgM+QIsgvgl2X1c=; b=q5berMWj5++s8ZKMGfYTSvZGVN
	bwCWkByowbXhVewVHS7gqvl1AahbVYS26lPvysxmm83jA1nBmmlcX8a/2ZKpqerd
	Kb4HViBUXz8EXDqtj/lJ5YV4fhoT4TRuMm7a7nqwA9BBXyAsmUJOAz2HvaBaUVlq
	0XXRzM/BCt10oOWs4Ihj63MaM5QYXhxe/Dja1FtQ5BaUncTwgpW4v4bLrmx0VRM2
	TNJLefFMBbE/wG9R6KSXudO5z528uukSwi1r21IymOIakGNhk+WRSWnrO2SteMH9
	Z49Yg6I/qnKlxRnV7FuDRfOPFLE9C64qFv6bniIw6A6mhGNFWiezfosjEVCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796943176; x=1797029576; bh=N8heeqmSxBikHimkFAT4E8fpa8OHNgM+QIs
	gvgl2X1c=; b=TWnV0/8qOZMnBHhhbcjaQPvdKegpJlhla2nrzjgTo6xcgNZ9ewn
	vhMUZuFPAUYsulRQV/AkMNSOsDLTn3N9Ua+xv75gqYmt2LOkc0j+2DjQUZAdTn05
	T4n+dg17VrSBkMVxoXlz4DUGmiMjr9k9Dby7Lu4AcXXLgwBR6yIcuC7lA4lvKV6O
	U0lbmJHR/9GmZgHZDxaheWBDGxGWD3cH6pSNiAV0UI6eSvUQdcAEMHiLAbxY4pkV
	i5qc7T9RlccjlAAIDJSKS/unbdDVITZ/p57tUF5wrPIWDaV4J/NjH1lJYqzcLvNA
	4CvUVw5uipUXu119oaAa23F1gH9ioEdW2Aw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796943176; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KPy/kDcCeF5AcQn1qiisB4hAg0snvmxzv94EvX9f8w3x93K
	3BHXLxQNKgAH1DkY9Hd5DCjLRYaUpV4SdsuW4tzc7WycVC/luNVXQqCn9md5r4J9
	PZRl3hCa80h8uLy9/Ex/OG/Jp1jifxlHIf+puMRiOyROm5BzZ4QcemZDPALOQ1GA
	3Xkn+RgJbTuh7bXyi7JXO91wKJx3wKdX984W3InhQaNphUmTbf09K+scibZTLv/+
	o7Iwi0rfgeIgLnKxFRLGOLIl4us5U/ZCu2TZsT44qeMxGcnBv4QV7RZd/KeYSsYS
	/8EtFJmevanH5qITravEjIyIb9FSohpVfJMT5BA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:y43BDZhfemuci1AAJ4LpQd/NJAxjMaU4BQFie1vJraA=:RJXVfKDW3j1/Fom6mtlZ6rRKM/Ch9FTOPIWx5NsaHck=;
X-ME-Sender: <xms:SC0baynoOIvFEyebA73O-1N0ZYzN9RR7XxP5A77DwNsOpvK9qwhXpw>
    <xme:SC0baw1wyl7AYoP5tsnqHzpxoquQLS0PCoRl_mKStnzGg7iRskBTOAhmYz3g5PEth
    VKrhOpBb4XwH6WNpGPxQDr_688L6zXWABNZpsmQfGz153mtoQFb>
X-ME-Received: <xmr:SC0ba1pxwzwy1abONtwNW1B5YocRP9vnDS79wpDs_e7nQv2PyGtvaYV9ARhJ8wFyDY5Yo8SSpzOazakI3h5MxhIOraQttUR-iyzO>
X-ME-Proxy-Cause: dmFkZTEc4pxObGbp/BjiTnLrEQMRmXZycSI8QS2lg1IXQxjU/+2pUCD7DRBM6kGfkJOj5m
    ZFxSzc9vaHJL2bzTRkuGRyrJZh3lrrFA4LpNzGMKbKrMYHFiIoGCAzAaq2reQGgM18LiQ+
    5DdpoXpnIHq/yiox+DjF6RpbfUqpAbS2bfBtb/M9/vTisdwwtpJGOE3xGD5UGhMvAUPj3u
    7nlpNfO6IJEbPvJn34rJps7Ny5O54X0JIdI8vur5yt/YaJqb3f7D3cWnjyzVJNCp8Sm/gI
    BZFT4lWzpA9Sha9ZnXQBK/xUcPou01OO+IpnnYwIAnfauGsgHeo37K4MW9c3A/PVSztkTT
    RCiqPfvx98wSdxSgjfDD4y56nk947tmBPbHIV49BOn0SsOGN3akpXAZv3m/x87Mh6svqgg
    zsY2SQgseccgQlx3mypk4F+GrlBPiWEp3xU2iTYNf9EwBrJAw2iRu8TuyUvPhpx41Ooiqk
    NT+kIZiYXq0Od7eRfANxgPt/EzSJthZMngyNqUame+HUhs7BabQkZgpZA8+uSc6F2ff8k4
    8GUcGqpBhaSkNTmoTTHNvnYPlGI9cBZA+VOZjKHBi+jc/OsgvhtFkY+DWEQK2qElluCh1D
    amugX1SKYEnUDA99uA8yBSsTOX5I5lC98LGVVpFh0j3QRkfV/lgisa/jIZ3Q
X-ME-Proxy: <xmx:SC0ba1ctJtuKgfX9ol84p6BGhgn0Zp3MohUmy-VqC0T8PQGDhr_XHA>
    <xmx:SC0ba8qtcoeTCFN0il11wn2NC_dHtU4nLkD4d6pF9dYO7FVEfWZ-UQ>
    <xmx:SC0ba-HIxWTS3Tkj0YzmyMm2JHy7-IbkoLfM7iMgslTIuHd5KGM4qQ>
    <xmx:SC0ba0vBB3CzGH1Uq8r1G4mKy7hXvr2qBqmWx_iT5ap_fMdHiG12Rg>
    <xmx:SC0baxIMBiZVEz94AZKV9n6IjqNaEKS2F_zmgRJC7wRYROYN2e4Fs-7Y>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:52:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v2 1/7] fetch-pack: inline `fetch_pack_config()`
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-1-d6e98cb12fbb@pks.im>
	(Patrick Steinhardt's message of "Thu, 10 Dec 2026 11:56:18 +0100")
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
	<20261210-pks-fetch-pack-honor-fsck-v2-1-d6e98cb12fbb@pks.im>
Date: Fri, 11 Dec 2026 07:52:54 +0900
Message-ID: <xmqqv750iw8p.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> The function `fetch_pack_config()` has only a single caller,
> `fetch_pack_setup()`. The split mostly exists so that we can
> short-circuit in case we have already set up the configuration in an
> earlier call. But still, having this split across two functions feels
> unnecessary and allows callers to accidentally call the wrong one of
> these two functions.
>
> Inline `fetch_pack_config()` into `fetch_pack_setup()` to simplify this.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  fetch-pack.c | 14 ++++++--------
>  1 file changed, 6 insertions(+), 8 deletions(-)

Calling fetch_pack_config() alone wouldn't have prepared the process for
full operation, as the rest of fetch_pack_setup() has to post-process
what was read from the configuration files, and it is rather useless to
be able to call _config() alone.  I agree that it makes sense to combine
these two that are split in a rather arbitrary way.

> diff --git a/fetch-pack.c b/fetch-pack.c
> index 55d311c0c32..8e22bf2c89c 100644
> --- a/fetch-pack.c
> +++ b/fetch-pack.c
> @@ -1974,8 +1974,13 @@ static int fetch_pack_config_cb(const char *var, const char *value,
>  	return ret;
>  }
>  
> -static void fetch_pack_config(void)
> +static void fetch_pack_setup(void)
>  {
> +	static int did_setup;
> +
> +	if (did_setup)
> +		return;
> +
>  	repo_config_get_int(the_repository, "fetch.unpacklimit", &fetch_unpack_limit);
>  	repo_config_get_int(the_repository, "transfer.unpacklimit", &transfer_unpack_limit);
>  	repo_config_get_bool(the_repository, "repack.usedeltabaseoffset", &prefer_ofs_delta);
> @@ -1991,14 +1996,7 @@ static void fetch_pack_config(void)
>  	}
>  
>  	repo_config(the_repository, fetch_pack_config_cb, NULL);
> -}
>  
> -static void fetch_pack_setup(void)
> -{
> -	static int did_setup;
> -	if (did_setup)
> -		return;
> -	fetch_pack_config();
>  	if (0 <= fetch_unpack_limit)
>  		unpack_limit = fetch_unpack_limit;
>  	else if (0 <= transfer_unpack_limit)
