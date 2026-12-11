Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970653;
	b=RCKxaajIrQjDbJZy/fC0bacLZZHXmdCkDKDiiKCW0/rNKcfzoQ6WCCPArCYHjjfW1D1h
	 N9OaXDgFGTjJTr3wH5UYVH4Vg33QTKNQEb40axHDcuVgnO9zfQNsYdra3jRRXqtGzruDo
	 LUfGeXm/AeXDFmacOCvTwPDrGtvk+4sWv40JiQB1QHeaUQU4+825BTGLaAjk/Y2ScT5tO
	 rcxGCAHV5CyZmTUvzdzw4UZ5EemazLiyXbpBJ+cf6+OHXZGvlkEcLHQCxmAtXEVawiAv2
	 mg3OgBBjd41zMELjHPw1pnic7xeDp8g9KYEaPM0UOvMtbZp1WOKx1sQ6UBvC+oreWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970653;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=bUnItZJxy+/X1EsPS93Qa8vzhxCVsbfhjzwJASHpGfA=;
	b=SPcsgx+8axonPX2/BkqwrQpQorPuPwtmO2SYnIM3OfG1TnQ+Jk9XYM/HJUqks1/3Cspz
	 C5g7vgaqhnO4GEqzwNeVwywi59Cytsm1Ekxoegp/1dBBPCY6MzyUXwFtMKrXwziazxVLU
	 rOTSyH5/hTIVVt9thi++M8GcCf5VgWnjsjBS1KDCJvd89nMtwOgNZ4SAFzZFJOfkpbURJ
	 mc2j+LTi/y4wYs+E0aiJOMqrABC8tOivoH19DBs7EphU4U7n/YgR5Q1+gsjUI2NP9UYB5
	 c56Afpi7bfVejx5NbxTLFW0fIcCVJmx3CorX8fhEn/8eMEJSW+HVEzMyIT8bigTg0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=WFWB3XlL;
	arc=none smtp.remote-ip=91.218.175.21
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68824606A680
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68824606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=WFWB3XlL
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4UiZv/3GR6mNHzb/guV+UF8v630MqOkShs0JwYUVFxw=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970650; v=1; x=1797575450;
 b=WFWB3XlLHbcg2H/Dp0GtC+WololVKs7y9+GDBYzW7MX/APZSxYr40kdfSQfvUDToc7gZlluO
 FjU9I8zq609gV5y/FY4H0+lSpAbe2wFBvQXr947StzljfHWj+jF68yqlsQps9wONC/VssfYXJhM
 JfUbnBbbpSTOasvDhzBKoZZ0=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id a68599f65544f082;
	Fri, 11 Dec 2026 06:30:49 +0000
X-Mizu-Trace-ID: a68599f65544f082
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>,
 Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 1/2] setup: follow last value of "feature.experimental"
In-Reply-To: <axazhbtWHAzsWvKC@pks.im>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
 <20261207-toon-init-experimental-sha256-v3-1-7be0a386bf91@iotcl.com>
 <axazhbtWHAzsWvKC@pks.im>
Date: Fri, 11 Dec 2026 07:30:42 +0100
Message-ID: <878q1ws50t.fsf@dev.null.iotcl.com.invalid>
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

> On Mon, Dec 07, 2026 at 11:35:55AM +0100, Toon Claes wrote:
>> diff --git a/setup.c b/setup.c
>> index b4862369bc..1e33ffcc00 100644
>> --- a/setup.c
>> +++ b/setup.c
>> @@ -2802,6 +2802,7 @@ struct default_format_config {
>>  	char *ref_storage_payload;
>>  	enum object_storage_format object_storage_format;
>>  	char *object_storage_payload;
>> +	bool experimental;
>>  };
>>  
>>  static int read_default_format_config(const char *key, const char *value,
>> @@ -2849,14 +2850,8 @@ static int read_default_format_config(const char *key, const char *value,
>>  		goto out;
>>  	}
>>  
>> -	/*
>> -	 * Enable the reftable format when "features.experimental" is enabled.
>> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
>> -	 */
>> -	if (!strcmp(key, "feature.experimental") &&
>> -	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
>> -	    git_config_bool(key, value)) {
>> -		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
>> +	if (!strcmp(key, "feature.experimental")) {
>> +		cfg->experimental = git_config_bool(key, value);
>>  		ret = 0;
>>  		goto out;
>>  	}
>> @@ -2889,6 +2884,16 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>>  
>>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
>>  
>> +	/*
>> +	 * Enable the reftable format when "feature.experimental" is enabled.
>> +	 * "init.defaultRefStorageFormat" takes precedence over this setting.
>> +	 * This is only applied after all config has been read, so that the
>> +	 * last value of "feature.experimental" wins.
>> +	 */
>> +	if (cfg.experimental &&
>> +	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
>> +		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
>> +
>>  	/*
>>  	 * If the user specified a hash algorithm on the command line, then use
>>  	 * that.  Otherwise, if the repository exists, use that algorithm; if
>
> Hmm. This raises an interesting question, given the following ordering:
>
>   [init]
>   defaultRefStorageFormat = files
>   [feature]
>   experimental = true
>
> Do we expect "feature.experimental" to override
> "init.defaultRefStorageFormat"?

No, setting "init.defaultRefStorageFormat" directly has higher
precedence than "feature.experimental".

> If it was the other way round we would
> obviously expect that the default ref storage format is "files" now, but
> as config keys are usually order-dependent it's not that obvious here.

Personally I never considered the gitconfig to be order-dependent. I
guess in many cases there aren't many settings that affect the same
thing.

But we have for example `fetch.fsckObjects` and `transfer.fsckObjects`.
Here also the `fetch.*` has higher precendence then `transfer.*`

> In the end I think that it would only cause more confusion if we were to
> treat this setting as order-dependent.

Agreed. But I don't think I was doing that?

> But I think we should at least document in git-config(1) that
> individual keys can be used to override the experimental defaults.

I'll see what I can add to clarify that a bit more.

-- 
Laters,
Toon
