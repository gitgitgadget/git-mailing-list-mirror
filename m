Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648176;
	b=tRRPcIpWnWX7zJu/e+HCFLmb8es0/U9Z4LcSj4evcx8og2/4nc7CABqzPCNus2qqXt9B
	 CzYtukz3FTQwWl+S6s+Fb9d1Jim0aXD8kt5FE0braM0QWc7mkT5aMEX3JlbijxldI45h0
	 PfSCcStkk0k7E+Fsb13Uj8iQIUJm+iv38lIYaZYurtfBbW9PsTVtVy7rV7JTwitQBmGIi
	 nGvx39ZWpXfy6BiRlCxQgAwBQYYrqBLhFiBTxrNz8EtjAyUY9E920rtPNmLc/HLJHOC4p
	 cUfDcwEc8iOnQI763PMshuYMYTpDGhagyBiHKShEb18u0ktyoVmoDWPguuvgVFOGGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648176;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OJ+PAK7YyqnMAaAQO45eepFpk39leL01u7hafSYbhB0=;
	b=0UEjFiea5+puvIeMvD80IPsrKLabHRPXcXknHGduBiS3q4SSKn7BpG+1jaqnwtf9suyE
	 Ixhc+BXCMqVTpLZzFQebs/XcoaesU1AXjLkPQgcN7U4UFczq1FDFyOSkJ/c8N7rKlNzOy
	 Y03fBS35axuqWvOBZKSj5ZYPG9Ymq7tZnZG3CxdvMogVuyJ5YS9OtPcEK8nxYBmkEz6PZ
	 4zToPzYKidjmkfdCQoU2VzbrIGwqZKjhbk9hF59v+TAP2S0XHqXnXnFDqL9kB+9jVlMTN
	 OwTu6Pu63GqF0yrSo1cv+XHxAZCpR+ObiXz0neJF7rkpv+pVtlq5ubmYw2lfDz1K2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bUatfQ6R;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fnckqTsD;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6F6606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bUatfQ6R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fnckqTsD
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9F8A01400123
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:56:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 07:56:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648175; x=1796734575; bh=OJ+PAK7Yyq
	nMAaAQO45eepFpk39leL01u7hafSYbhB0=; b=bUatfQ6RGqbfUepoKpYG7JvtnG
	nS5fL1w6ovfQirnedBpF6joQsRnkWzZWPLWaPqC5XBYULIdMnpUIZUtT8ncW8DHx
	cMB/LUEr6oMoIF7UlEvFDH/NhKZUTQEjEV0AJxp9letclWTptD5KkOAsxLymQ75l
	A6g5nKM2Ms/C29gHmqyjV4LaCn5uXEmvyaujIOpPT/MmtUy+XVTiiupW3VN9OucB
	G/nBAkBHdg5XGZlrA7T2XqRbJ8XrOpwN0+FSQTMPc9wOrtezGBZH7eEbm9K8gK7G
	AcuhQ39bvMxNZVHOms7fmLWebMhn52JyfN7lQfgj6Ly4xogU7NZrua03VYwQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648175; x=1796734575; bh=OJ+PAK7YyqnMAaAQO45eepFpk39leL01u7h
	afSYbhB0=; b=fnckqTsD5N8cXfN2fAJyqXxuO65uqF0padr6ailoa+G6hxhrB2q
	uSVZCUKffeY5MHJrMV9DUbtcNS9zDvw7Iu+xB62JFDWbalCnKrHYeJllTH12I5YG
	N41Vohy7jCIlTkhz/i0nZjXuNziT6rldsdEEQLQ+jdrD31fet32d6rvqV5Dneoxy
	wBAp/WywXu3v5cI/SEts984mn3viAkRMVwtavt5kCSmc2tH/xIgiouFsUvKfOcTa
	kYdxnXhDwobrIG16O34Csx4Dff8uUlYDIYuIOFlT0LnbPEbNID3ndO8j/Vqz1LBc
	5eF7rzEUGCW8Qa1ENM/T0HHjUj50WX0QM8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648175; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QU0XD9rOkUGRtAWV84lonTloNMXJYB0KT4fcZ8iGQFQQfcl
	0o29V85BVrCg5zyf+ORY8Smdg1qSmMJK30Vgf2ugsvzbB8dqjQ7lGZD+TnwkLpB6
	5OQjVlfVxD6i6Fjiq1+kR3mQz8VaCs/tH3f5D34D/sDmc/CiV7IpfwTI9dATU7Zk
	b8dxwAlMiaD/OYmS5RROA0huAF3ax1ySwMBcbJv8+q04ROPRhGBFf7lfinwoyD5S
	9/kD88AHgxjMunOqLxmrlSrlF7xalfJTJnfbjagmsWsC4SLDA1nK0rnL4gULMB08
	Z7KJKVC90ykmiMqYbW9Pe6IVSPHxLDEf2eJRb3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rxbn7Rga6ESlmuHC/loqJ6fa+uhdffiS+pK1t9gODsE=:U1Vtf+7zDS3PTVrWR8u8kJSpJ5ay16uvKJ8K+in3uL4=;
X-ME-Sender: <xms:76wWa_og6MBOib7WLCIt5Gh-qjJJrV-bAsAxfFCx2zoaBQDCkxUsBA>
    <xme:76wWa76qvOE5UAJ5KGhoIQL4hcZgbYfN3djh0K759YGSGeH5v_P7z4qynghz5jG_B
    GH1_ODdBLr2NVvC6hLnsWUCM6HRcS0U4DfZGRkzhxXaIEWzvW7qn8W2>
X-ME-Received: <xmr:76wWa-dCJ7UU1wTJWZK438j1lL0cyJ3bDqKaNfgHwmOwSjceb6bpoQ>
X-ME-Proxy-Cause: dmFkZTE5Q00kISsp8mLWetkXjoo3YRkWtU6Z0995OJgYCmCghmZGBtiUg6/XbBUBJybg3B
    g+cy4rMiuGtpa9cf6TydwtiITl2JamMN3zf5bzyfLuvwapLf2F5Hk9Q3YOdzPqbZjA1G2S
    J5fW8mA8T7Xzmqcc3C80cAHd7bZL2odA7ju+1PjzVB+rSm5MVmjxvPBMQRjBpTYtRZHX67
    BKKi0FfCZ+6uT/5rjUPIcJ7UmISHbtj9dYSkAzTt8Ui8TqDnEXLY/VfAgkEujJ/174ZaXX
    1M3lV2L8ppofZU5emwGHN1nzmL9qFtZWaLePqxSS0b513IgKAGTB8YF5juBiLUoNmhnKe0
    tTi6BnGdDY+vz2spT4oWp9PtufHIrItaqCVjCn2RqqCyY2OPnYiEIhVTGnbElnjDhKa9H+
    Lbvy/995f5gndAlNsoKNOXyWXyBLgux7FXqbhwljwkJ3aLfFZ1Yl2D8vznMVVhRFh9L6J/
    QIfq/vrevKbCHZuRQkPzf7AYaanOKL93l3Qq3C9dWxc6ZIHliGT0dfM9fzvIZOa4C72nOr
    lKOymz3H2Mlv4tvZudSwHVY8tiL7GE2QnLLUqqCAQXxkXD647LQve8kAig6Rm3p+6/swAv
    s+RwKdhOP4wXTTze2+aOX+M5gynxmhbWD3YI4bXuUhIc8dILHsP3Kbf2BSvQ
X-ME-Proxy: <xmx:76wWa450dvWcurw9-cpJyHCHujDhyeujfCCFPaQGxWButME3OzUEXA>
    <xmx:76wWa9sIxM7wafP3HruEZ0jXHhhfbnR2tkUi5TNEh1ju4HnXrZ8HSA>
    <xmx:76wWawjnnY9UlwwUBfBtn38fQLCtJZ8V3b6yAtaALyp4sjp2s8L8ow>
    <xmx:76wWawrqBmNt7CAUXatm58A1l7LXjFjlTFMKvKY7lNEn0APehvcMZQ>
    <xmx:76wWa92KQaAvKMCY0qqy_NCAkKyuVUK5-c7FlYaQnGyClfML6rL2dzSr>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:56:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 69825402 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:56:13 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:56:08 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 06/13] pack-write: add support for pack index v3
Message-ID: <axas6MOkZ2MnmNZn@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-7-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-7-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:51AM +0200, Christian Couder wrote:
> From: "brian m. carlson" <sandals@crustytoothpaste.net>
> 
> As part of the SHA-256 transition plan, we'll be adding support for pack
> index v3.  This version supports multiple hash algorithms so we can
> write both the SHA-256 and SHA-1 object names into the same repository.
> 
> To do so, let's add support for the compatibility object ID and the
> entry number into the index entry structure.  We then use this
> information when writing the pack.  There is no code to populate these
> fields yet; this functionality will be coming in a future commit.
> 
> We always choose to write the minimum amount of padding that is
> necessary to cause the end of the short object name table to end on a
> multiple of 4.  Git reads many tables as 32-bit values and if we didn't
> do this, the operations would fail on architectures which don't support
> unaligned access and would be slower on all other architectures.
> 
> We choose to always write the main hash algorithm first in the pack.
> This optimizes for the case when we're interacting natively with the
> remote side by permitting us to use the CRC32 entries.

Can the pack have multiple compatibility hashes? That's not necessary
right now of course as we only support two hashes in the first place.
But I wouldn't think that this will be the last two hashes we ever
support, so it might be required to eventually support two compatibility
hashes in the same packfile index.

It's of course fine to skip the logic to write multiple compat hashes
right now. But we should at least have the theoretical ability in the
on-disk format to extend this going forward without requiring another
version bump.

> diff --git a/pack-write.c b/pack-write.c
> index 85674e4b72..1834394a77 100644
> --- a/pack-write.c
> +++ b/pack-write.c
[snip]
> +static void write_v3_header(struct repository *repo,
> +			    int nr_objects, int nr_large_offset,
> +			    uint32_t short_name_len[2], int padding[2],
> +			    struct hashfile *f)
> +{
> +	struct pack_idx_header_v3 hdr;
> +	struct pack_idx_format_header format[2];
> +	const struct git_hash_algo *compat = repo->compat_hash_algo;
> +	uint32_t nformats = compat ? 2 : 1;
> +	/*
> +	 * signature (4) + version (4) + length (4) + nobjects(4) + nformats (4) +
> +	 * each format: identifier (4) + length of shortened names (4) +
> +	 *		table offset (8) +
> +	 * offset to trailer (8)
> +	 */
> +	uint32_t hdrlen = 4 + 4 + 4 + 4 + 4 + nformats * (4 + 4 + 8) + 8;
> +	uint64_t offset = hdrlen;
> +	uint64_t short_table = short_name_len[0] * nr_objects;
> +
> +	hdr.hdr_len = htonl(hdrlen);
> +	hdr.nr_objects = htonl(nr_objects);
> +	hdr.nr_formats = htonl(nformats);

I guess that `nformats` is exactly this.

>  /*
> - * The *sha1 contains the pack content SHA1 hash.
> - * The objects array passed in will be sorted by SHA1 on exit.
> + * The *hash contains the pack content hash.
> + * The objects array passed in should be in pack order and will be sorted by
> + * object ID on return.
>   */
>  const char *write_idx_file(struct repository *repo,
>  			   const char *index_name, struct pack_idx_entry **objects,
>  			   int nr_objects, const struct pack_idx_option *opts,
> -			   const unsigned char *sha1)
> +			   const unsigned char *hash)

Nit: it would have been nice to avoid the rename and maybe move it into
a preparatory patch. There's a couple similar renames in this patch that
I would have all moved there.

>  {
>  	struct hashfile *f;
> -	struct pack_idx_entry **sorted_by_sha, **list, **last;
> -	off_t last_obj_offset = 0;
> +	struct pack_idx_entry **sorted_by_sha, **sorted_by_sha_compat = NULL, **list, **last;

Also curious that we retain the `sorted_by_sha` thing here while
renaming other code :)

Patrick
