Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114990;
	b=lbyRediBfc8UMgur8PtIuQLHmGTAv5KP9YKChtjeQamm/tgA641wlqnHbTgi+F6FjzPK
	 pTS/dIw6Oi9vZTxwrbNmxJVPuP2N+t7J1o3jok/xKzsw0IVhswq+ISpafYhKg9yRYJ0o1
	 RTfq3JgBLwt47HcO5KmxVTVbHQvUd2L+ZjhfLloB/0ZWpoDKjNaOIurwKGK42mXZ/nDpM
	 T9Uc/bnxCaKB36+eAzk6fUO4YlfgP6jiq7ijBiMpBW1fwYH1k9W5mlQ4T6S8bLjKQU/6p
	 W8AsPuELiclv74wSaKQyRCpepXx4J8lc95tGWqrG5LLWz3sWplr1sJs/LLQMk7ZM6UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=atHoKSuRcf4xjRrkhMGXjXTakmdDQ/xlm15ia/P9QOc=;
	b=0o0k/PnVsGqB5UpYWvBU4CYZnBOjKeoYiIy8Iy6XfVxmAcicEKw8nzwepJ3rBKE2F2pI
	 s75/B85lQrmx76VeGS7IYVMief6BEiIsUla3ym3/EuTtT5/8Y55QjLVJUNs9Wu1xmmZl1
	 b9jRjbwldKR+Hc8LQ3h1KPKpVJiSVE6i4QF5+N2X596FMDDkA4db4NOmuMwSH4YiBzap7
	 rjeD7X5bOTrVCD+mkFwTa/I752paEZTmJW3jat+Lru0OrqIp4ULo0g7vm/SXe1rhA/MXk
	 qMU+tBihLjKkreeiZJAiL8UNhUp/43Pi1YRn5RACd2i1rtn6M7lD+EtYUu2fsCL6UZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGyi2uts;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B613606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 08:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B613606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGyi2uts
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so7921348a91.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114989; x=1796719789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atHoKSuRcf4xjRrkhMGXjXTakmdDQ/xlm15ia/P9QOc=;
        b=lGyi2utsrxY2vEXHCEITRXGHUxOwBfCJbs4rU6eupYx8HrJeabdSKg5F8lHgnAUjix
         L3EnR5N/QSFY96IobJt/UtTqCmZr2v+V+qh3Z9wl+/oraW5DD7zVY5lsk2rI0zIXS+qH
         NGYMbyGwI2Vy2Eq314rtC/xR0CGNZkYqRPgdc8Nb2NAExig7ZVpnp1QDvqbyOrezBlHa
         9ojvEn/J6r+JcodMkM1xqvAhw4I8OKd6V9qWWvpoRYuabRampC5bHqp5PvXorPZiGfDz
         ue7yHJod2PUZfj9US9tLinK7VP8LoMjIKmCxAJhjSGj5OEE1mA9lCUZE9cpZYHQoHmUx
         DnoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114989; x=1796719789;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atHoKSuRcf4xjRrkhMGXjXTakmdDQ/xlm15ia/P9QOc=;
        b=B7ibLzLMhCmTVgugxvNBLu8UY6M7s1CYPTshlhY3HQ98S8jCSf7RVW3rSdgY3B0bER
         cxZnF49Np1yFJLvxcW+ehy76GO5ypgXrF4yktabdpfkGpKY3gzYdh+aC0kXAABGjeNwV
         VRBov9OEgAw+3WxO7T6fB8IQejPc55znIb4dS2NfioKmxT+R6aYJyZuE72HNyY0iUj3T
         8LSWXat6oAwf462gPKJw3d6NrzjkdSRSAvdJUOsrgYynCwuFbErnO6UsE7w1G4Ock3WB
         3iyPuprihT5GXlkMm/aR3PLyscFyOjcbWcr6fWfRCX0lnmAe+QBqnM7+FeimOIQbNGfj
         xQpA==
X-Gm-Message-State: APuU4Z+ATyAMoxV5FJRsko6a7j24BFlYiH9ZLg27toKK1EJSjcdaH5S5
	90GCWXDisYL4RdzuRL1xbvBDVjy5cOtFMZYPAl3jXPcUMbRagA7Q9oKV
X-Gm-Gg: AZFdTZdKcSZFU/jeOJ/ipWECh9DE0l8DLc9Iwt2HbfgQ/zmdoKNw4KvJvHiqj3u1nKR
	7gfZKfBEhlcO8Q2dN/ESXlnf11SxaETngYvXdLm0T9/JZoJt81+5KdY9+x96Jbr5Xu8IAs/dKOv
	gEyR+EOykDyc4s0zwAoqCNoyWO32HE9oPOStzSuSsqS2c0bvNL9i2dxQEOgfrntLTwZxqQWEBRY
	c8+E9J125cNu+Tov9Gu7zIUz2lCrkuB7OcJWATpLDWep6l/jQeX3Qd9o/Le/87BBAsP99m296M2
	fM1xVldsd2bUG5QJH+DOeZWhfASzqc5kKLi6ZCvc4eoKGaDV6UZXZsgk6A364Y/wMQdNmBEHoSf
	lYpc5drpDZ8LTmrQJdmDehxn17KCl6V3UT9HgooolkvcBBc9MhQuBShvlt7fXYzfjsQDD1i/23p
	oci3lMB89RxwQktIz8fkg394uQRDETwTPgafp6g3GM1xDDESlVORGDfjtakt+2oAdzcd1/ZHlv7
	GOy2bpsc44QzVrsmPMQrokl27Wd3SzBdISe8L/14skrnFZ/fP8VPDpDkDwAhDWN269HZrqlyFhV
	6bqJvagD+Aj1kZoXhRZcDps01PU5B0KYyT1D3Py6XQ==
X-Received: by 2002:a17:90b:5407:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b41c961528mr34328253a91.37.1796114989328;
        Tue, 01 Dec 2026 00:49:49 -0800 (PST)
Received: from [192.168.1.34] ([103.215.237.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm59405760a91.17.2026.12.01.00.49.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:49:49 -0800 (PST)
Message-ID: <8a6e7bff-50e0-43dd-81b3-b3b44c332732@gmail.com>
Date: Tue, 1 Dec 2026 14:19:46 +0530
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
Subject: Re: [PATCH v4 2/2] t0000: test taking over and releasing the
 EXPENSIVE lock
To: Patrick Steinhardt <ps@pks.im>
Cc: Git mailing list <git@vger.kernel.org>,
 Harald Nordgren <haraldnordgren@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
References: <20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com>
 <20261128-ks-ci-long-test-hang-fix-v4-2-f117badd2e13@gmail.com>
 <aw512E8H5qZFNcCW@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <aw512E8H5qZFNcCW@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 12:53, Patrick Steinhardt wrote:
> On Sat, Nov 28, 2026 at 08:28:00PM +0530, Kaartic Sivaraam wrote:
>> The previous commit serializes EXPENSIVE tests with a lock that a
>> waiter takes over when its holder was killed, and that the EXIT trap
>> releases when a script dies while holding it.
>>
>> Add subtests checking that:
>>
>>    - a lock left by a dead process is taken over, held while the test
>>      runs, and released afterwards;
>>
>>    - a lock carrying the script's own PID, which can only be left by a
>>      dead holder whose PID was reused, is taken over;
>>
>>    - a script exiting in the middle of an EXPENSIVE test does not leave
>>      the lock behind.
>>
>> None of them has to wait, as a stale lock is cleared without polling.
> 
> I would have folded this into the preceding commit, so that it's easier
> for the reader to connect expected behaviour with the new logic that
> you're adding.
> 

I mostly kept it separate to avoid blocking the main patch in case we 
get into some side discussion related to this test patch. I haven't seen 
much thoughts / suggestions on this. So, I think I can squash it in now.

-- 
Sivaraam

