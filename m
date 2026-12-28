Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453577;
	b=3OpVmXnuXrLsHTC+jyPVtKs0DkB1PIGx/lNowXddjmunJamP1SkYXOz06RdQ/RvkJJN5
	 0zPb21zgbaCq1eXClAsoZ4aQsH+G6FyuZdzCQDc8olRBLvQGiIDHd5nLdS5N98kruaRwh
	 pDtMytBXcYkxoDS8eL/DC7haYNTT+V2HC0zatN9VA3MC1EDTl1nTbLvNvDwr8fuWh8zSA
	 3zQn4QCWGLLmB9wrvjpa5kJbVMBxl6bkAo8JINnvZ+MkV7zpOrtKfd9rY+w4/1G8e4e+u
	 Byr20X/CFOz/QugTjrjRRI+BS6nmYJuvkj33MqEeThf2B25S80EjltX+ONM/DX9Atyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6VCbVxqHINFePvl7HZj18SOS6z8rtsYjBdgUdJA0COU=;
	b=cr7mzA50mRJXEFE8JfAfRQJmft9YjIL7YPxw7HiMXw94z3mjrycWMXk5t3utPNDPcTKD
	 1SWMT25jMFILMZRwofObsHsfESxUS/3l56PmijewJy8H2d5BUPO1MJswBM3VojD5do3X+
	 yggJOrErEBs4xnIVQDbhj9QAsdNREiOrmtRw9UfrvXlHfFRtpwDBHLcGPLqHrkx0GWbkF
	 mgjh6XEcAAlw6ptfJz8fGx6AGeBS9MRTZRr854Fp+kwCfzUPb3BjxUEzkgxhxLH+Shwnj
	 6z9uzZXSXcKEIsRovf1nHsRkQtoLGvoERJ0+OT6nXVYed/ZVY1aJoMYZc4yDO+ntwnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvcksbNH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD12606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 10:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvcksbNH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce145bdbso3091964f8f.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 02:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453576; x=1799058376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VCbVxqHINFePvl7HZj18SOS6z8rtsYjBdgUdJA0COU=;
        b=mvcksbNH+UPBfXY3Fzyp2cu/PhriEeh08w1DZh8yKBK9GjfmA1t0DzyaI8R7lm1xMv
         wMpeMjCGWEwNlFqqs09olGYumTKx4rKXgyh5rX3KGaMphwJrZOSWLfyudoav3tZkCEBf
         KDBz7rdYMYtjQP0o20NhLl5grdXrRKd8huWgmW9ANl6tLrri/PpTD7elSF4tpys4XmwE
         2fJwpJrWNAZXpHfdUlXZTdZ0n1KfosKYI1ZeD+jsNeMDjyQNmCdCHguhmvIwDywRu4f6
         yeXkrfg3ud5CEjhgZODWVJhnwsZt1DVlpSMT3KXmlSZY2h+dYNFyhqobrNOS/X7DOXY5
         0juQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453576; x=1799058376;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VCbVxqHINFePvl7HZj18SOS6z8rtsYjBdgUdJA0COU=;
        b=rC+PSuypeeOn9MqeX09pVjtCLjHmYSayxQT3SRudnO76Jm6AVdHi2QnQYXGovJ5PES
         JPHKy5Xp7Q9wWnyZEO12/3xjhgo8KMNjpAyoLp9yoPbWrP/JrcPYva/LSxafnoqcShQl
         RwixYUteG+6Dde8c8wfWfEJrFztfLckfXyLDEfWo2Vzxk+G5iQWJUV0c/PdloF7Z/cy8
         16tFEcJrrYUqBxwEnB72bvQ4NWpCOc6vP8a7FBVFNtQ2lUC2+klzZehIzVHE38ZIueZN
         1MMPKAzOC2PmWMLtO44ZPxSnwki0GPiiMXFRI36HGqJXQ3eL0vzJ1U1Z2jCpmWjqvyj+
         sAjg==
X-Forwarded-Encrypted: i=1; AL+hErFetaCh54YeMpdNQ3XWc8WtmPux/kzAjTq6laDVxCsuc67x4M7eD+mIia8gWiifcTFy0ac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFygRywDIYyvRHH23kqfCH9lsjk9PF4+m+nWJey7UgNxFqgD7Pa
	BpmSOGD0Rp+36B6lEfJ+FgjGSEiFMSkpO276W5ejBvlKBVdYpFCv2ZrwXQdnNw==
X-Gm-Gg: AZFdTZcoZad83UlMfuwSV76epjP0374sCdEJjRuIIdfNeUBYwZncoN0/WtuIgq8CUwt
	PIIhi2+4A+hiPYjVtZatA2RjCUBE+tThJX4kPDRKk8s5z+UjviNy8AZmUfBkQ+vqL1CM+HLYslD
	JMZWB+Ccqg+9IPK6YIIHhFFZztkG3tnKOHxq2geaCBTuWhOgfj6f55ta8TPYUdRxuhcFe2nDkTT
	2mureVJ20NHq4OOkXphHO4nb36+eI5kQkGfBoaS2jxMHw7VMt9T+QLHUGkeiksnYEQGeUYdZWxB
	EMDbK5+lXK8SG8HvF5oYvyC8ZP2EzRjmceFDKynrzO333za2smRoBITR12aqJ2llr1IcuA3gWX1
	Ej+LVarAWz7+grpyKL3UzLt5XJCzjsojoXA0zHOKeLqcYNcCe2ZLmxFkUgXqRE5ZyxwEaDNr2JJ
	jd9sqyKdriHnVgj0mITAOZ+pL3t378q2yuIYFjIlYCCz+HW3Al0VG4W0I9xlF8Ak0LEYPxK/Tnb
	gOQzvAgjEYJ1PHiwjXnlawFXiB01fGMV1ntMMD0UotvH5l7DfqDvG+9fMo8WVqh+xjMgS5upaA0
	7TNSsrYgdCcrXgLAZHH4BLJGeIuHt8+snV93lvopE9zKch8W7Tsq0ObeI0v3YHo=
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr13059495f8f.44.1798453575535;
        Mon, 28 Dec 2026 02:26:15 -0800 (PST)
Received: from [192.168.40.98] ([149.13.196.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm860952f8f.12.2026.12.28.02.26.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:26:14 -0800 (PST)
Message-ID: <4ca7c371-ed07-49aa-a0c5-4eca52133e80@gmail.com>
Date: Mon, 28 Dec 2026 10:26:11 +0000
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
From: Phillip Wood <phillip.wood123@gmail.com>
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH v2 2/7] status: say when the push branch was rebased
 cleanly
To: Harald Nordgren <haraldnordgren@gmail.com>,
 Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org, Aniket Gupta <aniketgupta3001@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
 <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
 <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com>
 <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com>
 <20261227161115.24235-1-haraldnordgren@gmail.com>
 <dff58c24-7c86-4c81-a15a-4265007dc410@gmail.com>
 <20261227222508.23282-1-haraldnordgren@gmail.com>
Content-Language: en-US
In-Reply-To: <20261227222508.23282-1-haraldnordgren@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harald

Everything below sounds good to me, I think we're on the same page

Thanks

Phillip

On 27/12/2026 22:25, Harald Nordgren wrote:
>> Right, but we should also be suggesting a force push when the local
>> branch has been rewriten, or there were conflicts when rebasing, so I
>> don't think tying the advice to a clean rebase is a good idea.
> 
> Agreed. With the reflog check the hint covers any rewrite and no longer
> depends on a clean rebase.
> 
>> If we wanted to detect a clean rebase, I think we could use range-diff,
>> but as I said above I don't think it is helpful to do so.
> 
> I would still like status to tell a clean rebase apart. After a clean
> rebase there are no changes of my own to push, only a new base, and
> after an amend there are. Without the wording both read "1 and 1 not in
> 'upstream/main'". We can make the check as strict as range-diff, so
> that the commits have to match one by one, in the same order, with the
> same changes, messages and authors.
> 
>> No, it uses the value of the remote tracking ref when push is run which
>> may, or may not, be the same as C. An unqualified "--force-with-lease"
>> does not prevent remote changes being overwritten.
> 
> Good point, I can fix that. The hint can spell out
> --force-with-lease=<remote-ref>:C as you suggest.
> 
>> So long as there is a formulation of "git pull" that does the same as
>> the rebase command that's fine. However, in a triangular workflow, if
>> there are remote changes and the local branch has been rewritten then
>> "git pull" is likely to create a mess; so I'm not sure we're doing users
>> any favors by suggesting it. I that case I don't think there is an easy
>> alternative to inspecting the changes and rebasing manually.
> 
> I had that wrong. For a diverged branch, status only suggests "git pull"
> against the upstream. For a push branch that is not the upstream it
> prints the counts with no hint, and that can stay.
> 
> 
> Harald

