Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239210;
	b=4f0gy624++qxIlP/+EPOe5wP8iihR5ELRq+09645lg9Q/JTOqPYQz+bm2WfO6M7fK61B
	 cd7eGrLpyvts1hNiN1C5Q9NqsCwgqyLjOsX7LdeRy3tzKub/6srBRq4m4X9o/Ju8esO7W
	 z/t48I/0QZRm7vU6I0n4zEY945uHTo8GqiYNzJ3MW9fjnurCWrINML2iOnc8R479HvBc5
	 uCZBHKP1axDfNBMuysQHDYVVO47vdZgUWriROZ0F3ScyliFEtZLOrDeedXK9Nnm52o6cV
	 rU/NXRC6ixj/yFeLj5br3SwucPELlRgpUGd39YtAXb1yP8WnZtHTQyjXnhL2chlfF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Cc:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Kt22AXAYpZe3A0voCVaBMx/pawO10p8A32RNHe4MQdM=;
	b=Jk+QWP56ZGAEE6pN7Zao4v5MRHVwqx81uJiEnM2Np7zrtOAy55/CcEnk7M4wDsmPUzSI
	 aUX6zHMHqK1UB9MXJe632VJlsGya0YAGpETX9AG8O2q9X8VuN2N2l4eJcr8VKjbzCE5Au
	 FqhsS7SSsMfRNFFH/JGA7pytqsaANbA9xWULTfXmvoVGbK0LyyZwbWA19r5uHAkZgDLLX
	 CQQJdaHxvk6SS2T3j9LFGmIWhoc8IBfa/FZgAQPg2Y1KY6tZXXH32Rm6ZCgDekzj4B8dQ
	 IolIXqPYjZMqpThNEvmddPeysnGeY8Nn4plGG1eVldBUtRO5kiNwWOtnRuEKgZ71qTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01jO8Wxz;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A595C606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A595C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01jO8Wxz
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1410922b3a.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 01:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239209; x=1797844009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:cc:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kt22AXAYpZe3A0voCVaBMx/pawO10p8A32RNHe4MQdM=;
        b=01jO8Wxz9eMerenM3DhTYtWrZcwcvJSLC9EqoKUqQWRfYbN3oULWvm8cbMv7uP+EZA
         iJ6+ilgkcFJjdZdNDt8VPUpUl/0dQaCVNVM/OIobVS0eoUBY38p+EsEJpwFMfwhia8u0
         jX3+Kz9gSeCrpTCZyZsWcCXZkIbz+SLCw2SX9sI1QZt+tjdFe9T8n2MrCVIjjVKVjVr4
         l2vEmSzv+N90k++CG2f/6yQWQwk27gJHnUb79XiO11wLokSdbFmBymoZGYppz4mutlMf
         i0HEcx4KCBpc5k9LKIZXEpLY2Od7YTN6hFTj3JKCFfnD4FnDS3xCNBpqjeOw7S/fBbm7
         qbEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239209; x=1797844009;
        h=content-transfer-encoding:content-type:in-reply-to:cc:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kt22AXAYpZe3A0voCVaBMx/pawO10p8A32RNHe4MQdM=;
        b=DCD4KH8PcjnHxquCBxMWCnP5FdPtBAkXKv6A0DODE+zp1MSTxmks5a2Wy3BTl4K8n+
         ++oH8JfpwS2nT9L5/GPlHQ4ms1TyJkTD+t1yMguvKq4TCt5PG6yzhxXGkvP/F8PkARuP
         wNUR6vDJ5+QOohiNC7hkbhJMsBsjtUI3J5WtG1AoXRqtAnhNLaJaS2a0aYoUyUdHdM3b
         RnBtXsFk5cwoqQwtTqV8sWofSgZ0lDBjuASpsQbNZ+I63QRi+h08+it4mvDn9RAfeYqe
         vlxmZRKAQi+2JArtFW7jDgIxIyRixWxOi/cEMxeC2tGo5I4e82/TyKRT2AOSKs84TjZe
         +Sdw==
X-Gm-Message-State: AB4q+uFTjz3t1uehF1XxQ82NiVxh1FS0qdBEzFNM1J1Sqczmz9HWWJiE
	1YV5kUJ8oZvuH8PbjLHeg/3Gm3MZgmTMgLSxFtF65aFk9MoTX3cMtEtG
X-Gm-Gg: AZFdTZfvDIaboCScOYzZl/AQQ2rswZNLZ5EOF5EjBXopB1ZgOmt4/lXAfnEIK627IH0
	uwonegVxVkyPk3/Mi+smKJTTDOs+TCkLClO3gWmNqVU9xZyyC3QMKan5dqF7D4r4q+fwV9c8hjm
	at2KZyEdMpJvwZTDjUsgUhU0R0JqQzIeVG59efmf76JTcVtnG1hr2cur2yfHwhZjzNPheLpNOcb
	et4WUwyvqFZ6ReA9M7TQhQnhRaTqsDss4zHl0yrmIzEaegw8xzjrs8tyOK5aQkyMuy1X2E0APzx
	TaDiOFoms3RITzm1f66U3YC+bKhdwGYbZPemlD1nrDqYKEDl/bNjA/4kLuDiK00VHdCl+l09Acn
	VCFNWzTP7PRF2mU0V6dOWch/tqjXJfG+hLFf7pjcUtR7f4PhXppa7QcdOQLS72R89019gbQxGbx
	4D5LXTCdJXcyONz5uMJONh2KALbPyvwSevKbWZvpVdAzjkR65PDVNS5xLjEMezTFvMvGYaRAkbL
	vJJIVsqtbzEcaauElMeRKNsnnlLuEg6M/tJSmDBqgqBY2B4n357CdrtYF+jWiHR9QhPixXS6IR8
	3R3SMMRIm6ezcIVc71dQ4ciUBBI8J4D2aaWpQ+jQvqIUSvACQhuaZjOjccGNkJo5zJVJMAiEGuz
	6VVZsCbqE6HYTzUF32iI/x4NsoGT3wA==
X-Received: by 2002:a17:90b:5867:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b8e063a9camr4398312a91.23.1797239208885;
        Mon, 14 Dec 2026 01:06:48 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:6815:b25d:aac7:94d7:ebee? ([2406:7400:12b:6815:b25d:aac7:94d7:ebee])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm16137343a91.12.2026.12.14.01.06.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:06:48 -0800 (PST)
Message-ID: <66fb80ca-c203-460b-b6b6-4b9b44e61a28@gmail.com>
Date: Mon, 14 Dec 2026 14:36:45 +0530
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
Subject: Re: [GSoC] Introduction and microproject: avoid suppressing git's
 exit code in t6407
To: vansham bhatia <vanshambhatia66@gmail.com>
References: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: git@vger.kernel.org
In-Reply-To: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Vansham,

On 12/11/26 22:43, vansham bhatia wrote:
> Hi everyone,
> 
> I'm Vansham Bhatia (he/him). I'm 23 and work as an AI engineer, and
> I plan to apply to Git for GSoC 2027. I've gone through the GSoC
> rules and I'm eligible.
> 

Thank you for your interest in Git and for submitting a initial 
microproject! Just a heads up about the following FAQ from Google about 
contributors who also have a full-time job [1]:

 > Are professional engineers eligible?
 >
 > While open to various backgrounds, GSoC targets newcomers.
 > Professionals often find the required time commitment difficult
 > to balance.

The Git project doesn't yet have a final stance on this. We are 
discussing this here[2].

My current suggestion would be for you to feel free to continue your 
contributions to Git but be wary of what projects you apply to. It would 
be better to avoid applying to large projects (350 hours time commitment 
ones).

[1]: https://developers.google.com/open-source/gsoc/faq?authuser=8
[2]: https://github.com/git/git.github.io/issues/889

-- 
Sivaraam

