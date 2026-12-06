Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599409;
	b=pe3FeBmSXP8A5xqKgTJNXHtqr7L8tmrGZ87CnBXyG1WHq/KSbnqGgUMd6HOrw8Yo5/wj
	 0ijdLh4U0zET4cWoNjUd1dmlKlbUEG2prKgZNpQiOXgqFiUSTz9INDDFaxNm7A3FIiNCV
	 jgcMtjNz+IJawRsFr8qQGlAh5lyN0lEamPseP4Y3p7vTu3+SdcY5IGD+otpawMfE8EhB+
	 qDWlI8MKK/OKyoLQDve5qFtNeSpkCkCSVlD94ONPgfyK0B0YX46UAgQ1fU5gWQ3I8Y/bx
	 2ufPLg/ljFHZeExQKVhA6k5t++qYFbXb3192vxCMQayKlCY0wmYco87HZ/weNQZ3SGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599409;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=rj725CDGaA4JXTCBchLP7cPqaDe8Al2KZWtXk+rJlJM=;
	b=HY5FRyj7uZvO4pWnJyRslDTkUAH1l48Yd5jyHBWJDmU3s+b+uLYHuYqFDmNu0BHSJYaS
	 IiC6ZuUAejSDuMZeh11PRNKX2RWHtVopDmojNPtI7DICTIS8MBv4Z357nYhNyRxG8rbC2
	 LQswoPbbVALOtPXvomGsW6sNqJtku0+GFmNWXoDa7DnLgAVxmYoRwxEA6OVEwGeTWRQbj
	 RM4qXmyccH4n2Nf8TaPuTeXEUMDZBZ1MEiJ9597QoDubTxff8J77tdcE7PtXtyjkDOIkd
	 VFuPsrXwvX4NnMqr0N3oV6u/24+3t+0cnl47nSIU/Q6YBDMSPlFu8pbFj4hchluOIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="EnvkJJ/A";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FPaVaqxO;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5388C606A322
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5388C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EnvkJJ/A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FPaVaqxO
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7526814000FA
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:23:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:23:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796599408; x=1796685808; bh=rj725CDGaA
	4JXTCBchLP7cPqaDe8Al2KZWtXk+rJlJM=; b=EnvkJJ/A1lawMAflsTsOmGlVmM
	AztPHTO8BeWR+6xlZ8fISslHSkynr493k/7rwBP7/gZJAcBg+Xkt8lugRPFFL86J
	NzdxEyotn18U2oqCpBznMviRvGYyo0U2cPYYvsyL7M97lZ2LgAR2IYKZL7wKfZxk
	TCxUZ76xOHGIld+0esKsMr6t/O1jr5c5dFBJanXjoDNwcAszpzx04/2iwtTyZ2I3
	jp2RnNE4Wy4KfOLV5ngvyZ6TML3e7PQ/flIMy5FgSCtX17DcHYmhK8WzEirey2Li
	417xj9Fsj1tsyZ8kcBvxPhlOZoCu1E8nCUdXqcGRbGrSANjGmVSoLyykvlXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796599408; x=1796685808; bh=rj725CDGaA4JXTCBchLP7cPqaDe8Al2KZWt
	Xk+rJlJM=; b=FPaVaqxO6fv2Gi60IY9f+beMv/WcMq5D9+OfY8qeT6VKsofqN1h
	qNIxscrDthf8XUJBfyVa7lLPJWAdbcTsLKtfWdhY5tl+k7ruvOojyGyUgIWIIqPi
	706tkhxeWR7lGtpLrw/2D0IZ7iypXtz7+QtEc+1nDSeHTHceLSTc8biBwEs6gInP
	fSVXb4bewW3Je0+FQhxtf0GvMVEbvsaZFt2t5G15J+oUmfLS9M6ruVzAfPXn0Zw+
	acCU9RZBAqAtaDAza1uvrSHSN59x+TZPsw5qjR2Cj2r1B72Z7yOCSZbZ/lNKM0w/
	oodZ7D7vpdz+AQxHpaYX75IeoKcV0+lFUbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599408; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:AEKLSYVKoNmiEZ3mX7l5IpygQXCqdstHStryOI0zshWpAR8
	OlJvmdRbf3byaF3VWqWSIKsZfLfahBf9vkPg9FsMZrhdLjJgfORU68Eloa3dmp8T
	egg+rnEEMJJX8d/oIPRhasZvxtewD5V2LY4stHX3cUzhhQOtlmqyH4mGxM4J7YEF
	iF+hKm5LuDQTUcVZ6uoRSH9OwCaYZprV1M+QLcpJ75GS/cv8ngn9dKeVy1xdLQxY
	BP0nnozBPHUGyc4szYo19BT0VLAFhsJ8z7fG8VPwETigOqQ52eoPK3m9NmEpJOfb
	QB4PoEMecb8ujxayAiA1iwjMNPo7uEsgAUkvoeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F6yanwl+MukGZUjne29WhhtjQIbJeqW/OsZMiGMAg8w=:R4BHNNgaXxLbHdOc5ICRMtv+vAA1MoZjNk+Q8Nayp/k=;
X-ME-Sender: <xms:cO4Va2ahpL2njx_Apdq42VUYbCO3YL21euUtoW9z4NwEDq1k93GuNw>
    <xme:cO4VawRDTwETDentIbwOmwfI6CuLRAsHjLNJ34miqCUZiorzdMjJF5Wg_h02_Twur
    jOGZH5jtx8Jk0_06dL4RttEflvbRThtnWTJFtXhsn-BG3QgZgMW>
X-ME-Received: <xmr:cO4Va5Szt6f2eIKdfkK9mFWrxs17w3wMZy6-U88pUHA5Xd8GyOtg0SfuHdKOJv_vn2tol2nAd_cYGlrW0p7oP1_7mQShc1kVCg4_>
X-ME-Proxy-Cause: dmFkZTED5TP2w8x/s9RwZqUfm+1dJoDvnRJwcvti7UDRACvEqGPN9Ni2pml0AGDqbYviMA
    gbv2IiB05ovlhMa5jhqSrbHJnWWVtzBe//Kwkj8SXKaUNlbfnSlqNDeTGIbcbi3Cq2bDLO
    Mbr4CpOzjHoGJuhejCa9sXCrcKwoPPKdNhBYnlSZGU7v+Zz0cS6XQKJNFHEhD/Dtiebx9K
    yItrEQo3YMwUwOd43CldM3RPFApmwqR5P3skk9EG/CHOY5hTrHP/VkpBr5rjUa1HSgNSrp
    xsAgVs7CojGqItWrGiQMKvCmXU5b41c3yy1MgmbVBHurhob4VaXtG4cMKVd84YlIF8Ygaa
    8BmJVCHXhyxzLTXYr/s0GiaswV+hboBdAXpnT6IHeyuZIETUCd5VmWvn4CH68QOlM+Ftcf
    GUiM7wRW4jwN1CsQDGzwTFYgMw0kiq1BlM0VCO53/JgcaOKD8NiqHjQz1NMHQYrfws1DK+
    4BONiSnU7/ULzIYy1yiI+7vQhdRoC89osj45/82a3n0+ybSVfRK/DFzbiqmiTeV47uq5xI
    +yUE82XI6LBl6qZihjEzQiYw9oFT18f/34RB69zvnXZoVB13SF7FWGXbpFaZhr1790vGDM
    bzN51WuIi5xv1svmDhihN+RBF+fFKHGEL1r9qMHGLk56id0hSRDAX7T14Z5g
X-ME-Proxy: <xmx:cO4Va0SYn97l5gTN3M3etT-bsYTCVqIrG57iiLci4H6MWgITD8SasA>
    <xmx:cO4Va-6phrh7lFo8i5ROBr6F3q8umm0iagqp2DAFV_WTUfRWWt3OiA>
    <xmx:cO4Vaw2IZp02PPjtjrWIjh50QYDefSEvel-GfydhecbwwtTHmEwwkw>
    <xmx:cO4Va5DjGCvmBHm4-K3ErLMyFW8FFCLECXwe6ZM8KMiys_n4WL4HKg>
    <xmx:cO4VaxuhyxdTox0qwmOq5_2Uvk2NleQN5C8Iig3RFMvEwCTjWRUu8cpT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:23:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org,  "brian m. carlson" <sandals@crustytoothpaste.net>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v2] setup: use SHA-256 when experimental features are
 enabled
In-Reply-To: <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
	(Toon Claes's message of "Thu, 03 Dec 2026 17:11:02 +0100")
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
	<20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
Date: Mon, 07 Dec 2026 08:23:26 +0900
Message-ID: <xmqqjylmc7td.fsf@gitster.g>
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

Toon Claes <toon@iotcl.com> writes:

> diff --git a/setup.c b/setup.c
> index 6109d2ad52..8be3364466 100644
> --- a/setup.c
> +++ b/setup.c
> @@ -2840,13 +2840,16 @@ static int read_default_format_config(const char *key, const char *value,
>  	}
>  
>  	/*
> -	 * Enable the reftable format when "features.experimental" is enabled.
> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> +	 * Enable the reftable format and the SHA-256 object format when
> +	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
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
>  		ret = 0;
>  		goto out;

I do not think it is a new issue introduced by this patch, and it is
very possible that it may not be an issue at all and I am simply
misreading the code, but this tweak would happen only when the config
reader sees an entry whose key is feature.experimental and whose value
is true.  An earlier feature.experimental == true cannot be countermanded
by another entry fewture.experimental == false.

Is that what we want?

Other than that, I agree with the meta design to control all
experimental features in one place.
