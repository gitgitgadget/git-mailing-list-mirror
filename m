Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850210;
	b=hb2bdk9PJ4wEIZ6+hSZd6qYNIUm5gLcZ+hbIAfMpCtlrpG14kfv93HDKzlD/hz2a7TJk
	 LcKADR5jPANPxAUjul/feHq3NFZ01DHlPzHv3IjCkGNExxwC4n+gL9+ngAxuL23m/BRu7
	 D7SdIZQwzufttQaOkqwKUA1/DzfJLQ3VuSv7a7mACmIZVdDAMSkS53dbvTrGIxF4xCo+K
	 PqvWoFFUFxJxMAGIzGU0xY/kemOiwcGS7KYZkeTBLRD4oun/Fj42gJKLngwkdrdDd6Nch
	 1+BKxg7f25s5hZkmjgRRIrPsen1y8ra4u1qBGhMLUcBET2s1VmM7zHC0zaE4OcoTPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=fcxldZ9PHYygECCJJRw2Q1E2CopIXdwnlMWCQb84pB0=;
	b=OzDrmNML9YePwzeU7Krzzp2/oZFUpIEK4jUxbYVDm6mBoZhXviQZGfvPHiAfsxQjmKc8
	 BTodewt1ranB+IKAZJqh2hDdCPdmJcYqLJBuTjfTN8d7wsrnpIMdntBJO9Nv/qW/kBqGQ
	 zzUNRx/khzDa1RWYZPjT2NJWckDW1yDvxpPWA3LFfKRm3AFYq2tbO/CX0BAh+4RfZ9N64
	 G0jHk8tfGyYcEU31dO6U3RFHQwiMEbvyRmwF+MSmLa8AVVB9t6p9l18bhBWEXjXcUxO08
	 Tpiu4Zga43Op1v74Y8Yu+ZpOKr9yatbv6mJ0aFskMmpqs6dAZT+0nIQ7aqqAfHWADsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=OAKHL3ef;
	arc=none smtp.remote-ip=91.218.175.56
Received: from mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0603A606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0603A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=OAKHL3ef
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+9WyDfm05W6msUMx8f3vghzuK22esBHiDz4Tl+AINSQ=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797850206; v=1; x=1798455006;
 b=OAKHL3efKmVJPJVOMXnLaeD+/wnG/rgj+J33z5mZd6qSE6l6SxFMOK+cI8jDt7ia9x6Ut3aE
 Tgow3yb/wUGXQqA3vn47rTHpTEhl8vRTqkx3P+8Mn6lNNXdkMCJqoHYqGzR+g3yIVB8uzAyxurE
 Mk6Shcgite5xFB2rS7c5NWOo=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 600a4863c4c8e367;
	Mon, 21 Dec 2026 10:50:06 +0000
X-Mizu-Trace-ID: 600a4863c4c8e367
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 0/7] packfile: some lifecycle improvements
In-Reply-To: <xmqqv74qnsum.fsf@gitster.g>
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
 <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
 <xmqqv74qnsum.fsf@gitster.g>
Date: Mon, 21 Dec 2026 11:49:59 +0100
Message-ID: <87tsk6q560.fsf@dev.null.iotcl.com.invalid>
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

Junio C Hamano <gitster@pobox.com> writes:

> Patrick Steinhardt <ps@pks.im> writes:
>
>> Hi,
>>
>> this small patch series polishes our lifecycle handling of packfiles a
>> bit. The original motivation of this patch series is really only the
>> last patch, which fixes how we handle process-wide limitations. But I
>> took the chance to also polish this subsystem a bit, as a lot of its
>> parts feel rather dated nowadays.
>>
>> There's a minor semantic merge conflict with "seen" that can be sovled
>> like this:
>>
>> diff --git a/odb/source-packed.c b/odb/source-packed.c
>> index 77f8227ae52..e24f6cc7ef9 100644
>> --- a/odb/source-packed.c
>> +++ b/odb/source-packed.c
>> @@ -898,7 +898,7 @@ static int odb_source_packed_map_oid(struct odb_source *source,
>>  						       &hash_algos[src->algo] :
>>  						       repo->hash_algo;
>>  
>> -		if (open_pack_index(p) || !p->num_objects)
>> +		if (packfile_open_index(p) || !p->num_objects)
>>  			continue;
>>  		/* Only v3 indices store object IDs in both algorithms. */
>>  		if (p->index_version < 3)
>>
>> Changes in v3:
>>   - Address some commit message nits.
>>   - Link to v2: https://patch.msgid.link/20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im
>
> This series was already in good shape at v2 and I do not see anything
> questionable in the range-diff below.  Shall we declare a victory and
> mark the topic as ready for 'next'?

Yes please.

Reviewed-by: Toon Claes <toon@iotcl.com>

Laters,
Toon
