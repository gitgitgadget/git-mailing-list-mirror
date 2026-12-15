Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347968;
	b=y4U7wNTkC/mgqHFaZlS+tA4B+H2/yWwXNdyOqBJ30yWOyjDNO5F3r5n2g4ZYcWQQKqX5
	 qm7gWBXbBvYTcYT+O3ba5AGYV+d8u1sp0HkjljiJmsn1gs5TYiOhnkFRlFPYafC1+FeKl
	 7Rm00ApAeXYpRhCCEXoZQjf6fNMFIk+3Hh6PScVCCwUM0bKlZmhN8CXgXdkPbs+IJGx49
	 7LtRKfcHTi/nayuDEMut8ZwGQZfPMmwwgENGnGMd86KB2YPShKTfQtkZhNCVzDyXG6xbT
	 +Uyqq+5ZlTU088a7EsUYCmn/ZCnRdlDnmCidtDLb5QEbC6/9epOpePY9H9RMjcnY/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347968;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=NqZcb36HFUghtv62cYCM6fcve/vsMGhIcmXzYe+ujNQ=;
	b=COBe3y3ny0rVaQZWys+uwhVQ0xo5yjdgJYV3klinVU4AUGmDuga0Oohxg44zYf4pd1Zl
	 oH+I2vfp5J5RQqn9byxZECsvWQA6S9qpQDBAhLNUpXO9NI+6qj8h2kjkK5qNYJ68/25O8
	 949EPZGeR06ErQqU0aR7Rjn+m/KJ7XnXWZp9GVUZ9OapoZsVK+W7SSwiTUPyPt9UrQByx
	 uK15y3/mMaymFZ8izKsR8KMPHZ6lWn8O+8Ds3qV0nFyWuDLp3z3flv3FgPcKYgmlKe13y
	 LmXf/7osnmRBAd+UtawcvewuGxkcl1v19W6lcegemYfbd0U1woA7+ffW2ikPNHmRUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=OHIMhjT+;
	arc=none smtp.remote-ip=95.215.58.245
Received: from mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D425606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 15:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D425606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=OHIMhjT+
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7Xc4B9iKRkmg0xkXHrZfwoCR2KB6ImeTypDtu7aH+oM=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797347965; v=1; x=1797952765;
 b=OHIMhjT+dCJL0cGNJVu0kqNIFpOenxYUBZGiN+LXDkfju0jOmRWTNBDC/MQDo4pj2t3hLYAM
 fHJ7V082dvhBqlMFpYWkSurBqbgXRTQXEI90GDzaoTpxu8j/PI/PfclaKWGrnYyGUr06L7eda3E
 25eDRpr1ZsrI8dfZDxyq/0ZQ=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 918dee0f2c8d89db;
	Tue, 15 Dec 2026 15:19:25 +0000
X-Mizu-Trace-ID: 918dee0f2c8d89db
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, "brian m. carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 4/7] packfile: fix open file descriptor counter when
 fstat(3p) fails
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-4-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-4-bb8be4aa552d@pks.im>
Date: Tue, 15 Dec 2026 16:19:21 +0100
Message-ID: <87a4m6r2py.fsf@dev.null.iotcl.com.invalid>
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

> We keep a counter file descriptors held open for packfiles so that we

s/counter file/counter of file/

No further comments on this commit though.

> can close packfiles when we are at the verge of exceeding the maximum
> number of open file descriptors.
>
> This counter is incremented when we open a packfile, but our accounting
> is slightly off: we open the pack and then immediately fstat(3p) it, but
> we only increment the counter in case both of these actions succeed. So
> in the case where the fstat(3p) fails, we won't increment the counter
> even though we have already opened the pack. But a subsequent call to
> `packfile_close_fd()` will decrement the counter again, and consequently
> the counter may now underflow.
>
> This scenario feels rather unlikely, as we can expect that fstat(3p)
> will succeed when we were able to open the file. But it's a bug anyway,
> so let's fix it by incrementing the counter before calling fstat(3p).
>
> Reported-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

-- 
Laters,
Toon
