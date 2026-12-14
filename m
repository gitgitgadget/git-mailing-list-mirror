Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256912;
	b=OwlPBRii7krB8M+L218baABwyCxJj541Meo1h7S/y/tTtQomOSdLdN3p8iL19ZDL2+N3
	 FUpSAQAfL5VCUMcU5GKmbUgXyu9rY/a6K/z0wlNys3POBciRZrodxTw42uWa/gzLeicD2
	 urEZbqID231iCx0jmv8Ww1YBGRV4y+ZA+LyJYx95kYpPXXUxam3z7hpib7x8bBV+IEwoG
	 BwRQ9qX4UbrHa2hRymFGmm4T6912YSNAApg321r4BvziXQYOYHlXo5GivH7Bt9Lz6HAMo
	 aGhgvmHJCCkuKW96MZe7HxkZwhSUvRN0doAy1Ubd7OOavIaV5yJrdrs5Cap3E9kG16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZeOhgo5A6jC9vM01cIr5vnoSBNsMBj4YwOR+irQxsGs=;
	b=JwaIXObtohU1qMpzE4tnC//hbKg2M0e483vmIe0TqFY1Xn0kRrK9YA+WrGYL92+QHxJ6
	 OlmgR83+gflxccFhvt0Ys3xlru9N2DgR/BwXftHKRU1CJ4IHGiHwnE2aCBRvpa6Xc0DUO
	 Jywu90Z9xuhvCUILYPAF9o5mp10oiWiMjZFy58pgVNUGqGnNKglLh15hfD/UgECa+4k1l
	 BM4kSFFzpsbC5cEb7VZ5Wg+JuGMiHNw5jW2AgMHl9LO/zZD3OvIQHUWRtOi3S9ZU8fZgi
	 rcpf7O256h7Cap4AHACMtWhOlm6Rppkln8ivRk+mysgj2hP7vQVdyhi4ZfBw4Vs2rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPjYQObN;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8AC606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPjYQObN
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4f5bf835dso1937575ad.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 06:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256911; x=1797861711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeOhgo5A6jC9vM01cIr5vnoSBNsMBj4YwOR+irQxsGs=;
        b=XPjYQObN7iGhgEPBGOSAddmP9j+o2J9zaimjllZ8+tVQMygSYfKisoFz0QQTE5AKhD
         l31J7+hHYOvz3++xlQL2Fopo9usrLn1yLSbWYhYTIFaqx5iLtWRHGQAGpVcXp5tuYUKJ
         ZOVfn3jCYjMUFKJBXI5mwiaUneQgmSSLXtRYy9MAqNwgZdLNet8bpR7H2XlrLZMf0Qg8
         8H2Ac0DjDKCZcf4ZxXm2iuCM3MwlCAlqkktIcqSMx78FUm7Xwyh39VPSODsEKN9Kms0V
         WGtoESE8U2zkrh/5echKHMKyNTPP6SBYC5jtds/GkWN+i0JAKo0aDBbV+vYHfAxTEedA
         yFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256911; x=1797861711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeOhgo5A6jC9vM01cIr5vnoSBNsMBj4YwOR+irQxsGs=;
        b=10iLuHeR6L77933pC++H55zHJz8xsBzvIHt2JHho4zej0WPbeZEHsBMnUCCU0NneoK
         4yqGDLgWJQjPDnZMZfHV6eUS+cSxtjCKU7sKdrMhiF2OeK2jqn2G/fOjSh57qB24UEHc
         cCU5GgxAOAyEWSYleV/BYlN8Be6zgfUTgAbFEaRhg/DCc1d6L+XHpycDA0IauLrFuo0O
         PtKx1mnfrw1J9loKjlLsE/KXmwaf64H9tkry5B94waEXyUq/UVY6ypF6TVd/hCdM/iXx
         i0P5yUM5AgyIx6LIkn7y0tyAltRkaLP+qeY74ABSpvAzMdgTe7WR4KJHFAoNc7imO/mC
         0mmA==
X-Forwarded-Encrypted: i=1; AL+hErGNFYFF8bQV1sHWZnoY7JB+BU2EXrzLW34jMa/FcjWrxxtC+jH6JoVDphY5Mt32sXi3Ugs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0329hnmCQD0rKBL/YPip4oYeJt3fHuNvwzXwbuLs7BouvCa3+
	6V3D+8rquHEnLCAuI0PzzxAMvthS3YB1cvZdI9piepzeebDBLY7lQ6db
X-Gm-Gg: AZFdTZdfW9wDAMl94OwQZ2AviuC7cezebxvLL+88DRevVlvsvDbugoPBvzp4TtXfnh4
	m6mn2nutAApfn0GARxTu9ItC4UGWWKSv+y/ECB4I3v2AsbDOI9aWgpFAgNCp7E9zlqBo/3rPyYJ
	gFBhiTvoOG2+36kcGpNNZbBextOtCYJpLZp9lKd4oSLzRGtgsbhhaEyjKFePLzpiyl5/TBzc56B
	S2ZA1zkLZrG9enr0YBs4cOgqhqjGnGZIR4mdHBUWO9Q6yLj2564wr0XQ3rCtBdG8cFZ/Td2jDRY
	im+eGh3ZnseHHps/+/e10RR5oJYYw2Ed1JWuW5BS/j5mUTQoJhX49niZ/lzZvDi7bPghmagf724
	7NudcGem3EIc0yCQpkFxqf8qQQqZvUhFKwLcIGJKe+K7UVVpePF6vdC8a6StRhowxaw+CQqlACP
	LAmKpM/38a5aFQ9pKhk1Do4nixqcou7o7U45ODC2An7OcnMl7YBRSKTguLZcYS3jnVAlvOvyqkQ
	m4O4HH3RxmLArTfZB7veyaPKz5de7YP0VIKRUCJaJhgf/6uxdWTS60i0oeE9bs7ZrcnxeSM284Z
	UeNiTacRX4yyRbRYbw984CA5wvvQGyMYB9Kw3JPCVZo=
X-Received: by 2002:a17:903:2acb:b0:2f0:43fa:566e with SMTP id d9443c01a7336-2f49f388d7dmr49942955ad.10.1797256910872;
        Mon, 14 Dec 2026 06:01:50 -0800 (PST)
Received: from [192.168.1.34] ([103.215.237.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm46278735ad.74.2026.12.14.06.01.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:01:50 -0800 (PST)
Message-ID: <8ad711d2-59f5-4ecd-9ac2-ccaae57681c7@gmail.com>
Date: Mon, 14 Dec 2026 19:31:47 +0530
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] pack-objects: handle missing objects when excluding
 promisor objects
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Zoghalchali <daniel@latchkey.dev>,
 "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>,
 Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org,
 Alessio Attilio <attilio.alessio@protonmail.com>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
 <20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im>
 <59ddd5ff-5830-493f-a996-637394ce1959@gmail.com> <ax--uWKFpUtFygzw@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <ax--uWKFpUtFygzw@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 15:32, Patrick Steinhardt wrote:
> On Sun, Dec 13, 2026 at 12:45:16PM +0530, Kaartic Sivaraam wrote:
>> On 12/7/26 12:07, Patrick Steinhardt wrote:
>>> diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
>>> index ca3a891dfbc..33dfd7962e5 100644
>>> --- a/builtin/pack-objects.c
>>> +++ b/builtin/pack-objects.c
>>> @@ -5084,8 +5084,17 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
>>>    		.source_infop = &source_info,
>>>    	};
>>> -	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
>>> -		BUG("should_include_obj should only be called on existing objects");
>>> +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
>>> +					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
>>
>> The return value of odb_read_object_info_extended() is a value of 'enum
>> odb_read_status'. Since the enum has two non-zero possibilities,
>> ODB_READ_ERROR and ODB_READ_NOT_FOUND, I wonder if we want to 'return 0'
>> only for the ODB_READ_NOT_FOUND case?
>>
>> I could understand the previous code didn't distinguish amongst them either
>> but it was failing with 'BUG:' message. So, I wanted to double check we're
>> not accidentally skipping for corrupt cases also.
>>
>> Correct me in case I misunderstood something.
> 
> Hmm, yeah, I guess we can. How about something like this?
> 
> diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
> index 33dfd7962e5..44bdd3dcf4b 100644
> --- a/builtin/pack-objects.c
> +++ b/builtin/pack-objects.c
> @@ -5084,8 +5084,12 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
>   		.source_infop = &source_info,
>   	};
>   
> -	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> -					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
> +	switch (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> +					      OBJECT_INFO_SKIP_FETCH_OBJECT)) {
> +	case 0:
> +		return source_info.source->type != ODB_SOURCE_PACKED ||
> +			!source_info.u.packed.pack->pack_promisor;
> +	case ODB_READ_NOT_FOUND:
>   		/*
>   		 * When an object cannot be found we treat it the same as a
>   		 * promisor object and exclude it from the pack. It's likely to
> @@ -5093,9 +5097,9 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
>   		 * missing object anyway.
>   		 */
>   		return 0;
> +	default:
> +		die(_("could not read object %s"), oid_to_hex(&obj->oid));
>   	}
> -
> -	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
>   }
>   
>   static int is_not_in_promisor_pack(struct commit *commit, void *data) {
> 

This reads neat to me.

-- 
Sivaraam

