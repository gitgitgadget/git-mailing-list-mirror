Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970724;
	b=xrka3UxTPzfAX2gCyeYS6iI5AzERSqyyE2j4OewzdEqdJakBBDp3R0JKBnvuwGiUioxp
	 KKYKvRbYP40v7aTzu0qf8rhxlSZrdBIE174l+2FXstUDnHHwn5gyvbsdAcIkAYvD7DWJj
	 zZl2Ik3xafTUGYMivhUgho12twUEzbfjCV6WgVOTkHLf/qEguuSq5lpXWMfAJ0QvF846c
	 P/E1EV+KaEeIsCH1U5+vd0lZ48Xq9w/2dmuwHrsFRnZxmY74X3IYDUeqaSgRyBZvgj1sO
	 D+FoJ6ZuiiHQXMVQHzbUU0m16BEHhJhB4r7/fPP6NqsjOtZNdtwEtyT1L5It3Ak8eIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Tk5hM3DY3D1qtS57ECyiP/qqCLzj0gMN2uYrnwp0Kp4=;
	b=3PvJEHZhOP5CS9dShPrO8jLhww0y1nN9HVpIyiEjuOz2+UaAOOAkvADdgTXaXnltqWkm
	 iN4dNNtK/nm3Ljl7DJs8h5+/Pi7XfkWYVnAtoWSlgoj/ZIY1wMCPn/FvJHAZuPCgokUzb
	 2lVaDFbZ73jnCNp2/TqvrIQgE/5U//tCxuC3zp+XPMi0ThZSKmFEcdWQPr7adx5ciqdFR
	 bcXLiffJP2ycruexvC7r0I6fUKZKfpxGskarh5No+JtubAWkrKYiRqMgDwlGS6/7Y8YWu
	 J2SF8rquM38LbAgzj7bXD64I1oAWqipP7/xB7opBbmaxksJ2NK4p9q1VZSD9z/BpChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b="J/MtZsKO";
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE780606A33C
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE780606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=J/MtZsKO
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hCZF0e8P1NY5ZvU35gz3rwISoLDwXxHvlpGTVn55FtM=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970721; v=1; x=1797575521;
 b=J/MtZsKORZHX7NS+inDBDrAWK1WYRFqXCWokEDhQAGU8+FaL+4Ct3tJ4hU94fEphp33fheZl
 RjvgoOJwvJOwFgDy/qab9x/sMf+ils8NukMJjSmPor7F/UY1LLVorVDEOSYebFljdAV30xFNCr6
 jdmFameJrCQ8m6lmVw4aFB9g=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 74bd08276cda3dd9;
	Fri, 11 Dec 2026 06:32:01 +0000
X-Mizu-Trace-ID: 74bd08276cda3dd9
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 2/2] setup: use SHA-256 when experimental features
 are enabled
In-Reply-To: <axaz3lbB78zYb8f0@pks.im>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
 <20261207-toon-init-experimental-sha256-v3-2-7be0a386bf91@iotcl.com>
 <axaz3lbB78zYb8f0@pks.im>
Date: Fri, 11 Dec 2026 07:31:58 +0100
Message-ID: <875wx0s4yp.fsf@dev.null.iotcl.com.invalid>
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

> On Mon, Dec 07, 2026 at 11:35:56AM +0100, Toon Claes wrote:
>> diff --git a/setup.c b/setup.c
>> index 1e33ffcc00..2e9a498fce 100644
>> --- a/setup.c
>> +++ b/setup.c
>> @@ -2885,14 +2885,18 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
>>  
>>  	/*
>> -	 * Enable the reftable format when "feature.experimental" is enabled.
>> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
>> +	 * Enable the reftable format and the SHA-256 object format when
>> +	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
>> +	 * and "init.defaultObjectFormat" take precedence over this setting.
>>  	 * This is only applied after all config has been read, so that the
>>  	 * last value of "feature.experimental" wins.
>>  	 */
>
> Should this maybe be turned into a bulleted list? Makes it easier to
> extend/shrink going forward.

Sure, can do.

>> -	if (cfg.experimental &&
>> -	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
>> -		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
>> +	if (cfg.experimental) {
>> +		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
>> +			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
>> +		if (cfg.hash == GIT_HASH_UNKNOWN)
>> +			cfg.hash = GIT_HASH_SHA256;
>> +	}
>
> It's a bit funny that you have to reflow this whole block even though
> you've only added it in the preceding commit.

That's a valid point, I'll address that.

-- 
Laters,
Toon
