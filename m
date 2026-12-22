Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978648;
	b=E9AvQmrZLl15rqAAnZtpM8y0ilkQ72ESx7NJmjH9BFZIXYjpxSWAV8VDXTZPk96i2b++
	 ufkzH3mtRkuD2C04fj8l5TJldGKbjpTBY7FDEAvf4RRMNhLbRvgs9vD+30hMpzgWnh1qo
	 sazWS/Fohp3yJ/bMSAD4knTg9uryjVBu7ThNAjjxg3FiDaEtZ01D7mcWWzF1ac4qNMbRq
	 1TyZXqb2t7Xf5DVbJfq6B9dH6S2ffT3ZO22uS4x1cmNCHjiPJm2Ee41VaOjolVNaZU/jY
	 36OKXZAlOd1vN6bRb7/S6yHK/dNV7dZRtYFmSlW7vvyqrGbZS4hf/dRztxvfNeMFtxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aT5HYW6uP4HbdJTw0fo+QKdDjc7XAUaZccrUqp7AMpE=;
	b=OKdRXYRD4AO1mf3FiBMHglvTlXePtz5Yv7kujjchZjY7bEwCG+ndcqWBbUpC8uYhdjev
	 XSwy7MmPr5U5D26qADXDzKLYCiR91Z6AWhqo+giSSmkq7Y6aRKgXi8Y/oBHrMiRoq7D3l
	 uP0T/Om/BKUmkU9PT78ytJDnCgP4wPvRyopBt5/61YbDjqQ9HKWMF4vLd6pz2WyFxMsfj
	 QBCfAfDMPAQU2C42VRaq6CGBQsLW9E+07eL48x7q5f2P3ExCLS3cmOjgAnnbCFtxs3M2d
	 LEN1aPQqjZ3qAgPsT/W0mqnxSs35zyzPRnLkfE8eY9+j2CdMQUKutod4i6dWjKEiKEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GC1STWz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1DC606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GC1STWz4
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1340021d50.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797978646; cv=none;
        d=google.com; s=arc-20260327;
        b=I66EGdxPGYZ9ZqSqVcJ0kNwcTI14JaVG32qfe1Lx9ggwNXtzHBRXESkOr3pr+83ddY
         8FCvJxLBrB+qC6viuIgD7SzcyZBhzMpaQu2roVDPfsRww7mi/be8UwmgaWPc+Bc+Xlg3
         wEvCia9kEaUeDrfSI2JR2Mz+SzSLgKFSejeoVuoab0WshkJNnFIU3tJkBYtZvm6F1tr+
         IuMM8YTnnRmvpIJ/W5HIEdbYO8qA5q+Ad5WBAByNbroqx15V9NQzaQo1ywsXGeYEui+j
         MQnDS2te88WffRP7Ct9Uker72ITcNgg0qE5LowMP/bppdy8Z1OqgMlvL5JHVgaQ3LBc2
         WNlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aT5HYW6uP4HbdJTw0fo+QKdDjc7XAUaZccrUqp7AMpE=;
        fh=8E82A/H8yP2Y43OJQy/q55ien4F3znuPV63NGD1dLZk=;
        b=JtcS0crzSvrkpFsOknXbWxsDqkP8ULj2Su9N2Q23k22aqxym2dcexzUbtRlyi1M4b0
         qlOkt5GNT7f6oti+mRw0XJ1jvEVhPkV6CGgz/qU+W+sA0DgelkXylVUChFkb7eHjMsdA
         qTtjtL8spoxuihXMj2IMWw2JkNIIKA+uG00dzSRdxXDeCzCBRxhOW01UKbv5QBvklulE
         YJpLzNLCFL04M19VH3Jb+rYSTiQoIN1eZ3tT4YcBW2r0bY2oWFZldPOeePMcWkwgGERF
         UCH9PUnqfQ7ViGlpp5XDlVeixcsp5f2mA1frNi3weeq4+vVkwAX0g3AWzKxXv0RnzJlG
         /iBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797978646; x=1798583446; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aT5HYW6uP4HbdJTw0fo+QKdDjc7XAUaZccrUqp7AMpE=;
        b=GC1STWz4hRjVGg5qkCpVfyqKcr3UKaN0/BAW4iXI4E7KZxJ6EY2HqHOO/7LbccW2DG
         Qcg+MMo1KqkMDj0Zfv9MVIa/pq8QHQtw0slNtcmdnayL+rgwIwx/45+rsa1be5HkKjsw
         qLj/8Gkqjdem20lYdvVEO8xgR+ifNOp7E/fHwKJMLiYs4jfHu3/rjf6xZw+T4guZRnFE
         djD7brBBgbhW7rzV2A4gxAF9vVUjfkIc+Sp2leoktMoC+NLQqJzjFdygRqA3B3EZ6TtW
         czO7PHbZ0Z5LPNxcEmPXnJxY860RtoLdR8BYNf1ZZru7NN3Hu3jHCDSvJkBMNhS/P7T3
         b/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978646; x=1798583446;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aT5HYW6uP4HbdJTw0fo+QKdDjc7XAUaZccrUqp7AMpE=;
        b=XLcuqGPt8sjzSjXTNEOFXZy7ZcyEtT4B3Fy/5KyDDbv9ZfG1/7z1xyKZvrpG3qAdV7
         OQwgm+/ueiQPDvlU5PjwdyYNGie7DTIN/lfjSEEnji8RJIn3SbTNGWQVNWZmdUmxvun6
         hytwu9AqQwv5O8aIYLYMYT1TWqg9cG82prBpwCIt8FhfdenRclUd2C3D8ABYQK9EUzl2
         gCUMpnUSuvvjKcSoy9WqcjGtSUX4jOHCIOpybDgk4yAwJPNdRvSTrF7nT3Rp1WhhbeC2
         WlQzxZl1RH+sBr8XK8OdWX7nWKeyM7pr1HuszD8FyC1hahEifnQVHs0nDZhJxdvg9yqA
         9IMA==
X-Gm-Message-State: AB4q+uEImjl5+ImcOJYD9aPec6qdhQpYKV9EgG3kB+sZLr3224KVc7x5
	b2Mq3u0k20smm+8RsfrC/l2yQFlLvAuu6OzrJaWfmx2BcClPU4RrV8o24UPFMy4gFFn+BShORq6
	xnCrb+F5HTrdyiymLfXP+0OhJaEiRwhaqcp4G
X-Gm-Gg: AZFdTZdeMjeB4/FxeYF4BTRJt4qiWIKCLj99/gvnD2ZuV45UpLOhMHDZQc6lfnDrx2F
	RZMmanasqH2kKDy0lI3bOCgINtBFZowniyS/SFMVYYWjLD2/ofqU4rNNiholmrktnT6uE1yWHxD
	eNUoq1qydj9xXPEw4FZtzcbgKWOrbSyxUo/6ceZdB1g2ES4Xsnh7BFjExy5J2ncr4GuwhJVwmAK
	1EhHQUFxO1AIdZnfhCwjUFSWFCUCetcp75GHfSfVz/7GcxOA/2BbdUbJRJ8jQxLSC7MneF9lheR
	MGc65YsxTSqBPLBcu2gLbH6+AlYMMJ/AyS+yysoZ+RoCAkLYtOW3BnKMZEAcQgZwK77ZQ86Ilcb
	daEuKXy0cE5YxXclnpiaNXu9b/ZYMAPiD3rsjzZfelFCCO7f6mjE8KkSFpN+e1FDosQt3RTUHMl
	VACCq1At1U7VqQsA1j
X-Received: by 2002:a05:690e:169d:b0:682:e0:79d5 with SMTP id
 956f58d0204a3-6820ebdf26cmr959182d50.128.1797978646432; Tue, 22 Dec 2026
 14:30:46 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213120151.202114-1-jim.carreer@gmail.com>
 <20261219121330.366956-1-jim.carreer@gmail.com> <20261219121330.366956-3-jim.carreer@gmail.com>
 <xmqq1p7bdkgk.fsf@gitster.g>
In-Reply-To: <xmqq1p7bdkgk.fsf@gitster.g>
From: Jim Carreer <jim.carreer@gmail.com>
Date: Tue, 22 Dec 2026 17:30:34 -0500
X-Gm-Features: Aa3M54p3AKj0BfNuzuAh9UIMgTQ5gfgPxHCpWMeSUJbn4ffIj9EhbExI9FvakPE
Message-ID: <CAM+z4zytfrvgDXfpLm61JhWFui1-72smv+epc6TrWSWjsdTAcg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] sideband: sanitize split lines as a whole
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, johannes.schindelin@gmx.de, grawity@gmail.com, 
	mail@thomasbachem.com
Content-Type: text/plain; charset="UTF-8"

Junio C Hamano <gitster@pobox.com> writes:

> Trailing whitespaces on the last two lines.  No need to resend, but just
> noticing and wondering why, as "git commit" usually sanitizes them away.

Thanks for the careful review of both patches!

The trailing spaces are my fault: I edited the .patch files by
hand after committing for wording I didnt quite like. I'm new to
sending patches this way (GitHub has spoiled me). I'll amend the
commit itself next time.

>> This also means that keywords like "error" are highlighted only at the
>> real start of a line, even when they are split between packets.
>
> This paragraph could spell out both halves of the keyword change
> directly, e.g., that a keyword at the start of a continuation packet is
> no longer highlighted in the middle of a line, while a keyword split
> across packets now is.

Good point. How about:

    This also changes which keywords are highlighted. One at the
    start of a continuation packet is no longer highlighted in
    the middle of a line, and one split across packets now is.

I'm happy to send a v3 with that, or you can amend it when
applying, whichever is easier.

One thing still bugs me a little: the unbounded buffering you
asked about in v1. We could cap the tail that the final
"if (*b)" keeps: past some limit, sanitize and print what we
have, and start over. The trade-off is that a longer line would
be split where the remote didn't split it, and an escape
sequence landing on a split would still be mangled. 1 MiB seems
generous for a line, but I also don't want to break anyone doing
something exotic with their hooks. Do you think it's worth
adding, or is it fine as is?
