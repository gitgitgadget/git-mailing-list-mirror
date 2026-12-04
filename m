Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387568;
	b=NeC6CGXQgArjBZIrkeJjvGFjs75xTCsABVPOSxguTg3I3TD8VxCSSGMv7z90B2Q76cOF
	 /SUaxJ5tDDARtJhWB6uYspV1QdNXfuff4jq0JrYwUD2YelZ2FV33/4hRwER7LPKcYXPAb
	 57dru5dfF3DpyPypS67I88E0lTuw+aLx0ALUdvIzxZJZfKz1xh7BmaFLc1gL43TbNqSoH
	 LKUAblGd8bji8H//OjNXpYVNJLw2kI7hmphYtv8bojicmp3u0eU9ZRAxChA7cjmGEbsMC
	 DpgJPqNtw4oJwCeaLj7TktuUptBIiDWibS0Lu+Mvqivg0qSRXD107wJWhG3nhIrdxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387568;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=hpMOQK1RvjHY6lqI+noLzPqUcBOgUP1evqvuwbsVnb0=;
	b=iWcNKS2lapLm6J5v2JrQU5Z1h5R8YJSNTe8yHs8J2GGaHFIQrIh5iFJzxov0q48ukcAk
	 rDVnvyYZY2vV00RHd1wz/Mlx838JqaBGNoDbi6zgMfnG/uK1oFKlXn5FjIQaKD48smCTp
	 1uEWXvX4Mx3QsP8++M9x862ypNUT8K7MDT9y7adbld5FZAf2AXVfSLzYjX7869DVNOmnX
	 rHl2v4Jt1ahNcUkE6jYCnanU4G+aCeGIkXyF4ZtbFmcvsCQgMlaeCGSEpZ2GLNYP7RmKq
	 CKnYyi4xSWc0XXCRYII66fkLlnjdPjfVFpvpNn5dah9kMFAeAW2ROB6QCIuGKRWPAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b="d/sglden";
	arc=none smtp.remote-ip=91.218.175.5
Received: from mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2B9606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 12:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=d/sglden
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BeIDwSZlby7Xt+qhqUSbg3MKYBYI+tmEg97J361FZBY=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796387564; v=1; x=1796992364;
 b=d/sgldenBgkWpLThlgZXUxlYQ61RVAPWu+O2jgn4bVhwOMyV+RU0vsuA09fE5ttvcIl6vul9
 zavLlTH+8j+OJIe0L5srztEGWKp+PwP8rD99pkNaCC4oo4b8GmmHbKlILNmo7t+WbYK1mvB2F6d
 KFJMwEvWBQkqcjxfgWMdCnbo=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 94ca77cf9c14be8c;
	Fri, 04 Dec 2026 12:32:44 +0000
X-Mizu-Trace-ID: 94ca77cf9c14be8c
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: What's cooking in git.git (Nov 2026, #11)
In-Reply-To: <xmqqfqwjcly1.fsf@gitster.g>
References: <xmqqfqwjcly1.fsf@gitster.g>
Date: Fri, 04 Dec 2026 13:32:40 +0100
Message-ID: <87fqwdql93.fsf@dev.null.iotcl.com.invalid>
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

> * bc/setup-default-hash-algo (2026-11-24) 1 commit
>  - setup: fix hash algorithm detection
>
>  The hash algorithm detection logic in repository_format_configure()
>  has been restructured to correctly apply the default hash for new
>  repositories, preventing re-initialization from inadvertently
>  modifying the hash format of existing repositories.
>
>  Needs review.
>  cf. <av7GuJC5gMVsTaQL@pks.im>
>  cf. <xmqqmrr0gu1e.fsf@gitster.g>
>  source: <20261124225952.1616547-1-sandals@crustytoothpaste.net>

Because I was working in this area related to `feature.experimental`, I
had a closer look at this. v5 looks good to me. And it seems Patrick
acked v5 as well [1].

[1]: https://lore.kernel.org/git/aw6A4bX0pnxA654h@pks.im/

-- 
Laters,
Toon
