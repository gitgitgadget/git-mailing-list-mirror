Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111968;
	b=oNKQUAtygMq2C4Q/I6U7rCCroj6LCqM98gsTL4aqy8wiBe8meUDxhZHbbCkGJ/zMbOWG
	 dFJ+gkNWmXQQdP/iWy4OnQddmNy7BzHs6sj7zptfYrU/8wnXMDbk/DglfviPzUN/ek6YT
	 deO9fp5yAF+282DppbSms+OyQZWZE7TYsFelljuz5vxw0OgSIWJ6bffoOI46UczrxmDMi
	 Cn79uvAWt+00RRxLTkxr6KPpn6ko0mTUGghKrO0KTwZvFRVJyC3mi211oEVRXte5lY3fi
	 Rv6ZdLOAE/vzhRIEUxUsDNcbO0EqZtcYY6vaJmuF68A04jl+Eds6Uokxxh8CYIdQxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111968;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MLEkOrwgAwPjkWh9kFpgmkCfOpZ8OAdaM9ES3DAqo/E=;
	b=HkSw5SzF2otXa36gBTFTO2rl4lL5Ub4V2L25pn+QofclrIXI6LnnsxpvFV8vwEm2+doD
	 KNWQj7kG/I9esAujnoqWe9J8+wBP4nIqgMGQo3/pOXvKg8oSxH2pa0Dsndg8IV1yDaRFp
	 EPTN5jHl43R+clYnbbL5HPiQ7WNpTN/UpaYfS0M88R/qAPmCQvz9aXe2cPlb5v1T6ERcM
	 NQF1V8K6Igp8e9yR3Z53YVRHFYJ2UYtQmmX84WxgLl7EjTUHMz8ZcIkxlC1B0xawT8snN
	 4jaOdEanG5uTdNXtPQ0RVUljqYZ1cQm/SGNI6Tb/xgrz5tGWLDR2Iz9dEGD79lbc5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=PFKRtfHZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Eo0tFDfG;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910C6606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=PFKRtfHZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Eo0tFDfG
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A166C7A058F
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 02:59:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 02:59:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796111966; x=1796198366; bh=MLEkOrwgAw
	PjkWh9kFpgmkCfOpZ8OAdaM9ES3DAqo/E=; b=PFKRtfHZEXDYV42wDEQG16ir0m
	fyAjmrN0eq8HIW8ntS6aYEZQ95o0zJ01aTqEKM7PYm1AFeC6p99hFssuw7rGuwKK
	khxAcx520b0q86iEK/1jFgaYBs830op3V6MpBkJWWEKHAelm0aBzaN+JI2DNBWBV
	eVSc7275PKw5aNDRRQ0sfZHXtIpGVuHrujYaHceSOiAyi3/CCdglpGxUTQUTDJCr
	CbmIGKDvwIfKJr9y+p/ldaDrB8nCMJxM83UiUFR4w63W+EQxya0t0/zhgsPzaaOi
	Wj3qWkP5o6Nv4k723ffk7p/5ePEvmiZGvdNRlZNi/l3ahl/5fXdJvI7Npj9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796111966; x=1796198366; bh=MLEkOrwgAwPjkWh9kFpgmkCfOpZ8OAdaM9E
	S3DAqo/E=; b=Eo0tFDfG5FB5EAxlOuM+E478sVCaGV805sri1FuC2drnsjbL/gc
	jfQ7aVfVbjkO+7sMTV6tMYdLfx3T7gquTQ06DjaicOEls/3Hp17BKNcBat+mV/YJ
	OCAVJqrNEH2G/Sa3XORzZbfbt4vPwt0Uye0madylzbMmsZr6muJ5sscm4EnORlC0
	/uArNfQzjieLTtX9dQbYVxscwf8RiI+BKJwvD7TmSWYtKYEHGhIy/cR6cToBZ4ES
	Z/D5WMPB/xq7W91z2IRont9URHf0a8+RWVVgjtLBgw+Q6nRPBMVVnsTR1FDYWk6Z
	9gU1kcr4ksbjkUGW2jBxija4geEJJ0LSRFA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796111966; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:a02ckw4ogxYCHBSmGlZMb/38uZ9ErbJ88XuP2zsRG4LWsqi
	D7j3QRIHwllStOgyPuFdMSmOmHoUr5RksZPEPpILucrr2tVUCkdJHgnVYXDF0J5l
	5rBis/vEKrBIZyf/qT0/8EFvhyRQ6VKtZy77n2eZzdtE3tkfAVvQFt9GWMRhdSlM
	3AW1ZRSj4Y0uzSeZ8atoA2lA6n1wYTImD6fGYjZh1GqfEZwECgjpXRWe8+6jMOQb
	AtAyBYy2kDW3tmE1BsiE2i/yjtaSWddxXYFftwp6Pryj0o9p+vVXfvtk6hnQIj9D
	L+JOV8e+R4ybnucOcdVqlBIqQEtpwYZ70RBoWOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:o13gDdTKK+aKA5yHQNrQqGdgnX57kGS1pWram02v7+I=:d0UcBpNJAzYVapIBLNuH6k1mAol2t8zGaHF2v8Zlimw=;
X-ME-Sender: <xms:XX4OaymIfqaHdaZPfelRZ4UjQLvldCAv1j8Yh50SE2q9ZnNIY3tjMw>
    <xme:XX4OaxTH0lfUTWqSMinqjlvA4hRqRCHxv6eAQ_z0W4zL1lNadSd9NFVlNTXODsugS
    sgVvlReMQ0jpOR7hPhLPHaL16gK1Tx6-ziHSapUqil_SIam5r5hbDA>
X-ME-Received: <xmr:XX4Oa-DDiNbBxFHFJBRQRsJKynCAfiFi3TrKvwS82eCxtydGn1lslV20osY0KM1dFRDAXA>
X-ME-Proxy-Cause: dmFkZTEMtr6hyFh4oWHb2Wjah9TAOJ6YkVxMg+GmvD7H4GggT4Otch2gsS3e1Bf2LM43hn
    +n+hrHP1IetbP6aMG4cQsQOUUZ6E0v7E1mYne1G9ApWa41OpYmb5uuRe0uUHr24u1hyK3M
    uvW8656okG8SBRVaIGITzlST1zDfn62SfyUpMi1SfqPlS3Win0EKNcxWZ3yK2WbgG4KB31
    vQJP9LA5N/c79oOG0m9Jjjweyl1XKmV/GiWMSJK+fQLBQ+kt0eKnTREdz47Di/0n55Lz1e
    qbuNRfyNhQfBTGOc4xYxGwG19VpcvAMJT0XqIbaOco6+v1Qud89GwEiN2p67DcNbZ2Qtml
    olhgkmk5CdSnur+a/aa2Ny8lbf2UCEqyATvhB9Zah0PsvaXVGTAF7p8WdCQEYZaghpVQlG
    mUPrDLo9IbHoPvrNZSgWRUCF9CJtunh9cYdJ1840dXAs11MVnwdzfJouKP9YfZ8fOEhowp
    XtneqRa7qY24tJDIqgqZFzPwupoGUatpUhUDSdF0zqLVGt0wRYMB0vxWQmIY3uQMJ9wyCK
    EMRkmjljNavSfAPHy4dRG9xB1ltuWthwucGYnWJC5pWC6J49VJN/waRDgB93NWQzNNWTxz
    XYlih24qXQEoYh8CnhqlAVz0zrJElywXivjgkGE9A8XMR9Pg4iGZiRwNMBxg
X-ME-Proxy: <xmx:XX4OawQqgfMPwHpfJRfodUu90fBhw25OPl8JanpdoLyMbetMIP5_Ug>
    <xmx:XX4Oa0r3z1csiGXx1lnc17HgROJ0HMtCQOBy-TxjHbEWWOsizVgMbw>
    <xmx:XX4Oa6xHgmroV8XP91xDfjcATXEcoxefA6jYVprGAt8V3d1Z2EFB2g>
    <xmx:XX4OaxIWQA6L-IhEODIT-ryMJNH7SfP4mRdYJqKDrMODv1XOEJSQfw>
    <xmx:Xn4Oay9IJoJ1HANWPkuCfld0LiaWGFxB_uKwYqOmLW6EVMqG0qD55mWz>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 02:59:25 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id daafe282 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 07:59:23 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:59:19 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH] setup: use SHA-256 when experimental features are enabled
Message-ID: <aw5-RGeiG-axDxX2@pks.im>
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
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
In-Reply-To: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>

On Tue, Dec 01, 2026 at 07:47:09AM +0100, Toon Claes wrote:
> In 793b14e1c8 (setup: use "reftable" format when experimental features
> are enabled, 2025-07-04), git-init(1) learned to create new repositories
> with the reftable backend when "feature.experimental" is enabled, so
> that users can test the format that is planned to become the default in
> Git 3.0. The SHA-256 object format is also planned to become the default
> in Git 3.0, but "feature.experimental" does not affect the object
> format, so new repositories still use SHA-1.

Huh, interesting, I thought that "feature.experimental" already did
this!

> Teach "feature.experimental" to also make SHA-256 the default object
> format for new repositories. As with the ref storage format, this
> default can still be overridden by setting "init.defaultObjectFormat",
> setting the GIT_DEFAULT_HASH environment variable, or passing
> "--object-format=".

This makes a ton of sense. Now that we're moving closer to Git 3.0 we
should make sure to give upcoming breaking changes more exposure.

> diff --git a/setup.c b/setup.c
> index f9c03b6c47..d4c263d599 100644
> --- a/setup.c
> +++ b/setup.c
> @@ -2850,13 +2850,16 @@ static int read_default_format_config(const char *key, const char *value,
>  	}
>  
>  	/*
> -	 * Enable the reftable format when "features.experimental" is enabled.
> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> +	 * Enable the reftable format and the SHA-256 object format when
> +	 * "features.experimental" is enabled. "init.defaultRefStorageFormat"
> +	 * and "init.defaultObjectFormat" take precedence over this setting.
>  	 */
>  	if (!strcmp(key, "feature.experimental") &&
> -	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
>  	    git_config_bool(key, value)) {
> -		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +		if (cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> +			cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +		if (cfg->hash == GIT_HASH_UNKNOWN)
> +			cfg->hash = GIT_HASH_SHA256;

Looks straight-forward. And this function still knows to properly
override the hash in case "init.defaultObjectFormat" was set. Good.

> diff --git a/t/t0001-init.sh b/t/t0001-init.sh
> index 9e57a06cea..da73ae7395 100755
> --- a/t/t0001-init.sh
> +++ b/t/t0001-init.sh
> @@ -575,6 +575,40 @@ test_expect_success 'init warns about invalid init.defaultObjectFormat' '
>  	test_cmp expected actual
>  '
>  
> +test_expect_success 'init with feature.experimental=true uses sha256' '
> +	test_when_finished "rm -rf repo" &&
> +	test_config_global feature.experimental true &&
> +	(
> +		sane_unset GIT_DEFAULT_HASH &&
> +		git init repo
> +	) &&
> +	echo sha256 >expect &&
> +	git -C repo rev-parse --show-object-format >actual &&
> +	test_cmp expect actual
> +'
> +
> +test_expect_success 'init.defaultObjectFormat overrides feature.experimental=true' '
> +	test_when_finished "rm -rf repo" &&
> +	test_config_global feature.experimental true &&
> +	test_config_global init.defaultObjectFormat sha1 &&
> +	(
> +		sane_unset GIT_DEFAULT_HASH &&
> +		git init repo
> +	) &&
> +	echo sha1 >expect &&
> +	git -C repo rev-parse --show-object-format >actual &&
> +	test_cmp expect actual
> +'
> +
> +test_expect_success 'GIT_DEFAULT_HASH overrides feature.experimental=true' '
> +	test_when_finished "rm -rf repo" &&
> +	test_config_global feature.experimental true &&
> +	GIT_DEFAULT_HASH=sha1 git init repo &&
> +	echo sha1 >expect &&
> +	git -C repo rev-parse --show-object-format >actual &&
> +	test_cmp expect actual
> +'

We could also verify that "--object-format=sha256" overrides
"feature.experimental", but eventually it becomes excessive.

Another thing we might want to test is whether git-clone(1) works as
expected with "feature.experimental" set when cloning a SHA1 repo. But
I'm somewhat sure that our test suite would probably catch such an issue
if it didn't.

So overall this looks good to me, thanks!

Patrick
