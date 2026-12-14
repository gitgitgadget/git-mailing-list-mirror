Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241517;
	b=4k2RNjHx/zl8e4S60tVcwe7A+awQ4ic6qSePRtvuBE4oO/R5CDW5Si2qBc7h9xZeDZxk
	 f30uIT4sSCUz5kdtK8Lb18zW6YYjhArB+Llqf0I//pUAPeRXBFHH3fwh5I8E7UtM8Uw5d
	 cddtwV3GMYBsRVA1gj3x5GsVQHUd26R8w17ucrGln+MyI5uXd3GnQoaTzs2vrDXUxm1WQ
	 Sngg5N5IZ+IY5RbpMJc8r6jjn4rWojkjVJJokT9UDCeZNenEMDziIhPcJVMBLNcFZZP8y
	 3T1WA29g2hO3k58UlUiPVPu7mHOvot1qw80UlpaBnnW12TLHRDJ3T99pnpQmEAfvm5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241517;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/00sMhYQhtTwTq4u8kE5QwA60vYWHmuF5jNWKziCUJ0=;
	b=slhS1fmBGZX4SGgtCVCcS8FUmLwnF07JJjdkm8YtXjmDq4w/Tbb8TrayxXYF8k9wmL5G
	 9r+l3UbsUbMfMrmU4E91Z6q2++SrVaWT/T9sBhCHrg4AFlZoGsdWJxtcX3VFN+AH4esRf
	 jXMhqJmpSutA1bMugU6cXY4yupeo5tatthyTDHWcPapx/sE8VQd9rMSlkLwnU4msufL3N
	 JLecxFF0U24E97CzTak03I1ov7h4+5psxw9GicAtQGkD6Tm2SW4y1SxuHqd1gBSY5uF5H
	 8AQo2Kkig/D2HE7gZFWaKsiGG2cxIGecQ5a3JMgQVPt3mmGyaZyMy8/Vii5wKL1ZcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hMDGtwie;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OX7hjxKw;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE44E606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE44E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hMDGtwie;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OX7hjxKw
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E733514001B5
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:45:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 04:45:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241515; x=1797327915; bh=/00sMhYQht
	TwTq4u8kE5QwA60vYWHmuF5jNWKziCUJ0=; b=hMDGtwie9eM+Qm9PHR4COA3sIj
	GoMKGDihys1Qc8mZywrZhNW4c501TiFwaUD+KgSae/SW9n4CwZEGIvSzKai/H3gy
	NrFsvknUBEdpmTzgWSNZLxJaFISdF9YdiZyh7nU1AGFrcQ0CTcq05SHnb5K5vsuQ
	9H1K2hztsezPP87EXIw27GbCro4YMmXAInbIbWj01LnNXrj5OA0PvgmsbHuLQHxH
	sYgJIWmDh2doqR8Uw5QK08XizMFaSTwbElJcG2k7jQZ+sb21FM1coZQQSzXKlCnK
	7U4p4YgFZS6Cnk2qR1KOdQZvxx1uOs1J0C0QDr3/NkmC4ni74ubcoybJfwTQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241515; x=1797327915; bh=/00sMhYQhtTwTq4u8kE5QwA60vYWHmuF5jN
	WKziCUJ0=; b=OX7hjxKwZG0h7/M6VZkaYSmlnvhOo2zrfxvbYEo4e1/DHQL8JUK
	HpeEzd5jxSm9flifSEchefwc7zslRYcpONN90OX7MEaUAOc3ftOewdYuo+kgYyy0
	FSf5wAKun/9QhreHFX3J7nThEPURd8UQt3MKyIxdTBqXnjcpTP70UEISNm1bs9QW
	rjg3mwldWNGd6HTHDh+vwYaH1r8YdaJTkvNBEDMt4CsokX8R+oBbM8QuknicTr1H
	V4vsl+gWugihp5ikllZJ0vTbyXy7q+oeUdyvKyBfkh7Y0saSWx2Ic6wxDJwTyKVC
	PLqmYgRbFLsMRighkgPX3Vtd9n4T5u/MnrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241515; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TpB+V93AHCqqe0gk3B3tZOd+jh/V039ItWit8PNz3Nlornk
	Wywvf+UOqyc6YCcvN3ncc7y7Zxs5vAMv7zB/L8fgpkEqBR0c45sedqQz6dqarwJs
	OS61kKPxySZMk/KnMRQWCoNhzSdI04mDVMQNBJMBQphyvY6MNMCs//I1v7b7b+W2
	o105y8ERdBwC7kEf94BY7Y0Xc3UiEr3UiWIXKAOM1uHlXRuKwcL1EqXqa5i+pDKh
	fd3CD/WMbJ+jcoWF3Gj5ijSgUs2TG152Vx/3GXCR37RrSxerRXGICM8Mwn4tOawd
	8rZ53lAEPdDUhk6fAhtSitieQ0BnYlUfXRbgAuA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zvcLJiZ2yyAUHlmVyiezJQUOistmTpu/UNlhCF2oLTY=:4n9cK7gJ3droZ35l5srrmlIenF1t5qGjw4qJRKkgwVc=;
X-ME-Sender: <xms:q7ofa7jgRx8Kw09jzEAEOovamgFJ2lRv3vFem7QrEA1J4Aw8MvBvOA>
    <xme:q7ofa6ne09G6j73VxK8LlTz-j9tvcLzfSRcQfvlnycb17Qg5qxLogPJnZVw7sLTCm
    iksTCw2I1oe4CKT6fgzxMmac9LOKjp4N1k_rYRxa8ONczOn5bTIOYg>
X-ME-Received: <xmr:q7ofa-t4KwoAZ4VbPmG_Gn6J7gBu2vqFSdkZLbsxV-WXJSuR_RgTUg>
X-ME-Proxy-Cause: dmFkZTGRRzXF4ypVoFrZbntYWotD+lE+cOYf61wiw99GMWnTitzPSUidPJASMoaEd52pyn
    RhFcGNpuiOIAicQT1xK0J01uB+TgPUlEPIpQjc1aORZY2XZfk5YDNY/leX2A3xeWpOG3NK
    Oh8xy5R7+AhKcdtBfIubHj4bLRnyUk2zyLIkSrkQQ3rsSujC9HST8e1tabUWMdNuJNc2XA
    1nzrR5eWupn21Ckbqp4zNKR+KghjpcfsJK3ZzlhuqInCDqMgyN1OYlkENi58cbxRTUGe/c
    yuIqU29ErCdQN8PeKzYe7uC+wHJs4VWZcb7Y0rbwdkzs3DC8MSJWtOip9s8rq8Z//FscR6
    IFx81w5z1uHyXX4MVJRyO+1R13BafSy1V408iZWT6LPkbfPV15tAvmSAHMUcHAuo1sPRO7
    t+ybSreJwOygcibjzpjIZ2cJdAez2qnB/c8IM+iWphxlhd6G0WNYieTYbutaO0rqsc4iqg
    9V2SNiVjxMVYLcx0+q1K4HrQQU4alOSTC+ADG/MUce+ivYM3ikah6crLfcMTLQH9FpMjhN
    mULL8DTXcagq11IalZk6bg9kv7iTo8eHsW1rUhLx1j65T0Uebiv3Mfnn24JUlT9fYo7HsI
    z+sEQxzWInFquRUHorNYYgMMEhcGYh1iXvHlgLX1Zo5xM73tzRivoGXwz3iA
X-ME-Proxy: <xmx:q7ofa4ZTVrPY27gr_DLQF_KT_MMpEpuIRZich0JmMGPu7bw72Uzn6g>
    <xmx:q7ofa-Aj1J9EP_yRAeu3X1Z7poWKaceazH7NJSqwZ3S0jOSFYAhFMg>
    <xmx:q7ofa488sAli8wI-xzFeLAbhOWI8LzBqY4jaAWsIrb3cfREmFDgcWg>
    <xmx:q7ofayQ_TRVmp5ZCNRCTNHuwDJKxNAAxE9KTLYuky3HRBlfLq0JKKA>
    <xmx:q7ofa9n3vATRRiLyKBr_ADqqQIc2-7yzyDmFHe1okYSjYNK4haC04eq7>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:45:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d553e5ea (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:45:12 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:45:08 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 05/10] loose: move adding mappings to
 "odb/source-loose.c"
Message-ID: <ax-6pLqH3qgiQNUB@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-17-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-17-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:07PM +0100, Christian Couder wrote:
> diff --git a/odb/source-loose.c b/odb/source-loose.c
> index e6d908229b..111e7c877e 100644
> --- a/odb/source-loose.c
> +++ b/odb/source-loose.c
> @@ -843,6 +843,35 @@ static int write_loose_object(struct odb_source_loose *loose,
>  	return 0;
>  }
>  
> +static int write_one_object(struct odb_source_loose *loose,
> +			    const struct object_id *oid,
> +			    const struct object_id *compat_oid)

In "source-loose.c" my first hunch would be that this function actually
writes an object to disk, but it only writes the mapping. So I think it
would make sense to also rename the funciton to `write_one_mapping()` or
something like that.

> +{
> +	char *path = xstrfmt("%s/loose-object-idx", loose->base.path);
> +	int ret = loose_object_map_append(loose->base.odb->repo, path,
> +					  oid, compat_oid);
> +
> +	free(path);
> +	return ret;
> +}
> +
> +static int loose_add_oid_map(struct odb_source_loose *loose,
> +			     const struct object_id *oid,
> +			     const struct object_id *compat_oid)
> +{
> +	/* The map is only allocated when a compatibility algorithm is in use. */
> +	if (!loose->map)
> +		return 0;

True. But on the other hand, this function should also only really be
called when we have a compat object ID in the first place, and that
should only happen when the compat algorithm is in use, right? Not to
say that the invariant here is incorrect, but it feels like another case
where we may want to BUG in case the function is called without a compat
algorithm.

Patrick
