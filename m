Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146122;
	b=UcB2uvVjyG/Jm1vXbKfsNzIlHyprIOloETRWtlG1emS86LCoM+NMqlVnMhnH34PeVvb4
	 puG4/dw2DTmBN4rGaZ5COwWWvbsuEPA9sizuyeJPmGja8qy8zmALbXrRExiGoDhgy0LwN
	 GcCgT7L2VwL0NMfa2gG3gFDZMlffWY/pcwHHiRpt21kQ24AydEigj8vj7P/oqzaSYalUd
	 ywQH3dAIx1vNnaAdR92P87cqog1Ip6GE9r/FpMZ0hFlXJZNUTTF2UlnD+81CgEZBcnfLD
	 0PEpZKUukYTh68zC5l0J+oFd0ZB0IE3qH0FALTjXPSuBZhV0ag79Q4EfWTWpGXFxzQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NzShk/HU1bpOoQAWKMaKP0NjgTelP9SPQfxaSXRHtc4=;
	b=J4B1vqh1+xu/8zyvJ5DmDm/UbcqVyThoy90VYCFCfZFkzPsiLbuHg88hPIECXicPM8UE
	 Oh6dEZOZkfz/UuY2Yy7sEo/t358KwhyeMI99lQtaVveDrNQWNBha7ogLYMUXDZ11+mUwX
	 rcUjUhETrnRuEld5SBUKt8IAPAy1ObOymREKY2NB6UeXusUv28SA3mhG5sO9jc8fOt8of
	 fzoMC44xmq5SmIr//cCOq8vp53d51FS0j9li6EQEK7TpbtmtzTOZk+LvpTjuRN7oiaFce
	 j7+oWKpfMWTJXa3qYZly3H5Pw/DsX8s+/OUysdDF0hgSgRZ2ebV4bbkMeUjU3cQlcIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7MCfYmd;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC244606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 07:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7MCfYmd
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so5541732c88.1
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 23:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797146121; x=1797750921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NzShk/HU1bpOoQAWKMaKP0NjgTelP9SPQfxaSXRHtc4=;
        b=V7MCfYmdtMpQiXeZcbyZKiRX3q9ivczt1hPYEX4QWmd3mBFEOI8ANMXhBx8aYFNzMT
         sRxIeCWUVta73s2JEEdSqnPVN3AMCOI+aVLK8mweKvhcW+8hheaVJ0qUWdPC/fnzOuGQ
         ZsX6baQvY6hIkBLmrgYs1NjDgycysl7UXRga2TQC2+WglR+BPiXzXAA5Nw7IKFhn9Pw8
         z5Ys2OFww1K7XB6dbvdztFOg/OXJ0+4LD3vADqTAwT61OueFPP/wJ1yyQf/xU7IP0Vxq
         tTts4y6cESHbH7k5N5YjoLO9ihS8PvoNRCI7/IoyCjw74Qx+K7iSM6GM65dh+eyBsCbm
         Henw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146121; x=1797750921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NzShk/HU1bpOoQAWKMaKP0NjgTelP9SPQfxaSXRHtc4=;
        b=po1lyp047MgNLjCgnm2pjqXsYIHJH031rS+SP07DLp1fqgYqRsgEhsZNFS/bdQd0hL
         uP+A8Egxtg+IoQsLkTpi+0bdFrFXlzK250cNjcBkbngAHAW3b3XTHxFXNQrnO7q9RGSK
         1pp802ujH7pAVKcOnKfGYlMZP4E3Vi0AU3cfCyHRIUvKqmhYGeu8utZB64UVOZREJGpe
         V7YGTuJX2IeLL28ILMsHfosJcvmv/0X4q1TV+tqoJqBDV8y/y/0Zs4+wwI49xE7Eb5v0
         sU5+xuWw+2zbEwJtnhRubOcpSxQfFn4/axK/a7nUhdozz+se29EtJagQgqoYZC8XHlDO
         segw==
X-Forwarded-Encrypted: i=1; AL+hErGEZkAYKX7HW1r6MLXB0npM06tpqhxZPye2pJrRFRz1wuKFfFlLYlRkitgRtiepxJtx5R0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nJx2J3nOe3Z0sYGQPlLfp9v2iS9EYYpweuWxns7TXM5EgAXYo
	8iXfeDLhQ17i5S+RZ0L9VE/MDsGq4eZ9yhxRr3qngyoczhhbK0dizvk2
X-Gm-Gg: AZFdTZeDoAuLnXRlxE3k+SDRHwO/KEUbGhDQrQb2+mbWcyh5/jGd47qQsG2s83do2UH
	HK3jDGdtxkvXpT7sJlQpoVejb/d2HwlqNyjeX9XzXfWbJ6D22VLh78hn2HJ+oPBZ9olD5PL6VPj
	zjUOrLIG0tOMBXcdimJsvftZc3Fv94KzPcFeNGu14mi1qiq8QT1VOx0qhZB+EljI2V32lWxNMLH
	56cGyePME6XSm8EiHxzuXQYahqXcO7KdF/kVIIVPisgBmxe2pCdX4mIwbIyBZ4TAPfkQkZ5pBCl
	LRDOgF7zUfdiOtGnBmDFfFdYOGj6vnIXEVv+SvzTWPcu0sqXE7lLBn2zCwS2cRHOFLD6ZXlUKke
	wkSAqs8c+Chb3ITTimGwJmm++h5BP8XYPelXLq+a1JPYRLKiWaQYn0bm3x9Q1PkI+UFDfIijV6Z
	725qJORp58C0H12H9rdeUf62pWhvuHGYDgJrB6kI0zSh/jpvq2QboCQoCR2EkVvVozovTKiN7Kf
	zt0sZcYzXCxpKkK1oMbZe9BA9k+20AUlF3u9XAGhVjVL4yriHJ2NfENNSGoV5Sp6gNfLp1nD34p
	TiVtlprOPqaUNbS844vLpgH4CUB7Vx1OL0FHIUY09Aw+so2THiUQHMQtq5ekJ0MxEq8DSDzQU1b
	V1f6KiodSfj6x
X-Received: by 2002:a05:7022:b047:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b6252bbb7dmr2096354c88.23.1797146120804;
        Sat, 12 Dec 2026 23:15:20 -0800 (PST)
Received: from ?IPV6:2401:4900:ca76:3a18:e25c:d264:aa46:feb2? ([2401:4900:ca76:3a18:e25c:d264:aa46:feb2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62b65aac5sm6936877c88.13.2026.12.12.23.15.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 23:15:20 -0800 (PST)
Message-ID: <59ddd5ff-5830-493f-a996-637394ce1959@gmail.com>
Date: Sun, 13 Dec 2026 12:45:16 +0530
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
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 12:07, Patrick Steinhardt wrote:
> Instead, we can simply observe the fact that a missing object cannot be
> a local non-promisor object by definition, and hence there is nothing
> for us to pack in that case. So instead of calling `BUG()`, we should
> rather just skip such objects. And coincidentally, that's also what
> `repack_local_links()` (which invokes git-pack-objects(1) with
> "--exclude-promisor-objects-best-effort") already does.
> 
> While at it, also pass `OBJECT_INFO_SKIP_FETCH_OBJECT` to not backfill
> such missing objects. This flag is redundant in practice as we already
> set `repo->fetch_if_missing = 0` when excluding promisor objects, but it
> helps to clarify that we are indeed happy with missing objects.
> 

Thank you for the rather detailed commit message explaining the change!

> diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
> index ca3a891dfbc..33dfd7962e5 100644
> --- a/builtin/pack-objects.c
> +++ b/builtin/pack-objects.c
> @@ -5084,8 +5084,17 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
>   		.source_infop = &source_info,
>   	};
>   
> -	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
> -		BUG("should_include_obj should only be called on existing objects");
> +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> +					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {

The return value of odb_read_object_info_extended() is a value of 'enum 
odb_read_status'. Since the enum has two non-zero possibilities, 
ODB_READ_ERROR and ODB_READ_NOT_FOUND, I wonder if we want to 'return 0' 
only for the ODB_READ_NOT_FOUND case?

I could understand the previous code didn't distinguish amongst them 
either but it was failing with 'BUG:' message. So, I wanted to double 
check we're not accidentally skipping for corrupt cases also.

Correct me in case I misunderstood something.

> +		/*
> +		 * When an object cannot be found we treat it the same as a
> +		 * promisor object and exclude it from the pack. It's likely to
> +		 * be present in the promisor remote, and we cannot pack a
> +		 * missing object anyway.
> +		 */
> +		return 0;
> +	}
> +
>   	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
>   }
>   
> diff --git a/t/t5616-partial-clone.sh b/t/t5616-partial-clone.sh
> index 7cc6f58a31f..97a72e161ce 100755
> --- a/t/t5616-partial-clone.sh
> +++ b/t/t5616-partial-clone.sh
> @@ -747,6 +747,61 @@ test_expect_success 'after fetching descendants of non-promisor commits, gc work
>   	git -C partial gc --prune=now
 >
 > [ ... snip ...]
> +
> +test_expect_success 'repacking local links tolerates missing trees of promisor commits' '
> +	test_when_finished "rm -rf source target" &&
> +
> +	git init source &&
> +	test_commit_bulk -C source 4 &&
> +	git -C source config set uploadpack.allowFilter true &&
> +	git -C source config set uploadpack.allowAnySHA1InWant true &&
> +	COMMIT=$(git -C source rev-parse main~1) &&
> +
> +	# Fetch a single commit as a non-promisor object, then unshallow it
> +	# with a filter that omits trees. The commits below the former
> +	# shallow boundary are now promisor objects whose trees are missing.
> +	git init target &&
> +	git -C target remote add origin "file://$(pwd)/source" &&

Nit: I wonder if it is worth extracting the above setup steps into a 
helper function since both tests use the same steps.

> +	git -C target fetch --no-tags --depth=1 origin "+$COMMIT:refs/remotes/origin/main" &&
> +	git -C target fetch --no-tags --filter=tree:0 --unshallow origin "+$COMMIT:refs/remotes/origin/main" &&
> +	test_path_is_missing target/.git/shallow &&
> +
> +	# Fetching a descendant of the local non-promisor commit causes
> +	# index-pack to repack that commit into a promisor pack. The revision
> +	# walk must not die when it reaches the missing trees of the promisor
> +	# commits below it.
> +	git -C target fetch --no-tags --filter=tree:0 origin +refs/heads/main:refs/remotes/origin/main &&
> +	git -C target rev-parse --verify refs/remotes/origin/main &&

Do we want to verify the lookup against the source repo just like the 
looped test above this did?

-- 
Sivaraam

