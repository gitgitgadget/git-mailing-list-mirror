Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344356;
	b=Sjluzzpp+JaeObTv/lpi3fnPAV6EX6zXiZv7tvxiUXIwDjrm8qEWiOAPBQJBa9yoHV++
	 hIgueLZIaxpF7Zi+joezWRv2+0KdEMYJwPoWM7IibOORangiVk6rlN11MXR2UP7G31vkr
	 EbnHLmRADzH/Ll6/IA8N0bBtZBSZjMn16c/W378yHLunGq2Xro3RhfwzNz/WSIZQcY/O1
	 MLisaqhCkh81rITf6UTR0bnGKhz2mfQxB3NjvCfekYiJ2DoZwmYkXC5yE0ITQH2a9ZLZE
	 V59gDDw51wCXKX2c7mGPoVqk7K88Xg/8SE8VUFF/VZxCb0aZpNhbontx6P7FWb36DQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p671YyRALSX09xHhFq6mRuRy0jT7lK8GptZEqFnNsbo=;
	b=XTglaB9oeowQQ4NOR5B8M0JR2Y8KFaZg+7kPTuz1SV7uUivbU/qu79lP8efY3Ms9RUoG
	 FQq3kzSL0/fDtyT0QpeG7qIjYIJpIkN9aN4/crocQhbHI/Z85/dYkSBlrIOTmyUgY++A3
	 iPtfe28cg3U4R5+AOuxuT9e8zQl5W7/9ej56kdrdWx+9Y3aw74X6XIDiJNEAhS6t/NNaU
	 afZEHJMkjdeWGsg0d4svzYNlEZBs96Im4UZWqz9eqN4eqtrGw+LgeoH9OQ6km6XGNk1gF
	 qfA+b4jA1C4yl/2iJu/0FiGhrc0iFqAXo3jm0/rlFZPfVqQ/AfZ2P2/FvaYFRF5bzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAfxRdJZ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BCB606A6A8
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 14:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BCB606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAfxRdJZ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c3441515fso87018185a.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344355; x=1797949155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p671YyRALSX09xHhFq6mRuRy0jT7lK8GptZEqFnNsbo=;
        b=YAfxRdJZEuDI1XFt73eFcRZ3gbV3UQG7z7JYpG7j6pBqTYuaRS3U7GgAH2HWMFGFo1
         OrXYWLnxf7bmIvqnReX8vXR26OSZxDiQV29eqHe6g+lZJLQtBBqvYy4bJDL2MowVuf4U
         ihjGXa5E0jTyNkhb9BOfgTmLfbD0+jHA0/xlbnyoucUlejDpyIIcIFvntR0IE5yg3DpZ
         MvLPxYteg0kXGOqEAf+dek8i8ObSh+7KjqsWmzNCcjyZftTIdY76HllkfS2kCbqLT/zc
         30uqy5+RzBDDbSDePoT9k1pdT/XjrVsqTHIH8ioa3mipF8HQHnql+jukVvlyb/jLIoke
         Jc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344355; x=1797949155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p671YyRALSX09xHhFq6mRuRy0jT7lK8GptZEqFnNsbo=;
        b=lNvc35j558OMO14hLCgHVoAXLt1u7IvF6adbWUVoayGQDPl/+ieXJe8i7OpuZqgPE1
         eB/0moGUibh2wpX3VIOWAwjsWxU/PeQgl7s1cirjJHQ0bz1XsLJnBhf//7TIpyYYxzhj
         lq/NuQhcOCgvuS+gf8XrU2iiAPJxlPI0RTKsgUcIDilEaEIt16Hzxr+xRWodDh7G7Gl3
         JRmKiOtaz10iAuiuzj78pfZFlV0CjZysPiHdDoj0jENiTWbw21q70QvjkkaPL7OXB8GV
         lKMvhGQUpt0h3mGZId5b01hz+L6e6+fGRfGiYiQ88FsLfatLAUNrtQzVW4rEY5lbty18
         oovA==
X-Gm-Message-State: AB4q+uFEDRs4j36lp7btNvArPQfqa6HQDpLbX/+sDWWUyxtpWK+yNbUB
	WwbU+hOz6JcwasmPQZBQiiYI+xW+jN4M/eKrNmOafKbDODLd+XPFaPM5
X-Gm-Gg: AZFdTZfKLmC2Wq8R8De/o4YNsP6yHW7rmveFEsBH2bPwbIP8+vr/iWqrMgSwFRPFKhR
	8hMeNfwwSaLYy2HNluxeeaEfpGi8jqibPKxRz3Q9NG/PuemzQUMffh3PjztS3Z1ap3lb7MY1sAL
	BHaNDu2qmAXsHxgKt8hUOwQdKq6JEcC8fx4OXKp4GwECAlkyfXmJBgXOVFmIrmhQrDMY6XNurAj
	uFdzxdCUafpFjeHPqT0bZvILbPpOwo8e/4GqpklPpOE94lmdU0PJBI0GO2OH2SL/X2pubwsCsq5
	cdvPcR9eqUieW36bGakck6Y3Ih7T0I3+EpE8cxDBX3qcKCXh7Gk93ipXlweFdLVzJNcWO2u12Nu
	pHxc1/1o9Sy6gVv1ZiIjXSEkJ6gWsYJFPy0axVK2rxumfYGMQmfNhAtp4KLQUYSu68vXdE5xngf
	dwfvdJnegnb9MwzrLT2JUuJweV0r3bxcRfG4sf574hXgcIy7FMXZ8Yfn72B6hfUcFxe95uSgBr1
	f0Z9ayyr2f2m6q6BGnkPCCw/iynDz0iBqvCn5/dsm1/505XltFusUY1T2reweoxRkrFOJYtF1//
	12hPor5XFS6a0vy0oMuWmrtwnQouiegf7LKvD2JFfBdEGC7WJkNJCHwgu5xBsBg7i27+c53RMpZ
	y2Jd33Ym2utyiSYTaODgOggacvoJ+7DDSuaHRQQQxlQ9tPw4WIjPyHDdozzDZ4D76l4PJa+cIum
	iQFdmBz8Okj5JF6pdqwA8X1DwTTaXRvNgv5PAjtR/CUMyAVrce9/ISrtQ=
X-Received: by 2002:a05:620a:878d:b0:94b:3374:8571 with SMTP id af79cd13be357-94ca9490f9bmr446480885a.40.1797344354684;
        Tue, 15 Dec 2026 06:19:14 -0800 (PST)
Received: from [192.168.1.109] ([136.61.86.144])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ede073sm125708085a.12.2026.12.15.06.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:14 -0800 (PST)
Message-ID: <98da8869-28d8-45a3-a70d-a8c76b2463bb@gmail.com>
Date: Tue, 15 Dec 2026 09:19:13 -0500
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
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
To: Patrick Steinhardt <ps@pks.im>,
 =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Elijah Newren <newren@gmail.com>,
 Taylor Blau <me@ttaylorr.com>, =?UTF-8?Q?Patrick_L=C3=BChne?=
 <patrick@luehne.de>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
 <ayEFwNmbhxNDbbS0@pks.im>
Content-Language: en-US
From: Derrick Stolee <stolee@gmail.com>
In-Reply-To: <ayEFwNmbhxNDbbS0@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/15/2026 4:17 AM, Patrick Steinhardt wrote:
> On Mon, Dec 14, 2026 at 04:14:26PM +0000, Patrick Lühne via GitGitGadget wrote:
>> From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>

>> Add three variants of a test that demonstrates the issue and mark them
>> as known breakages, which the next commit fixes.
> 
> This pattern is nowadays discouraged. It's easy enough to just partially
> revert a commit, so we tend to introduce tests and the bug fix in the
> same commit. This also saves you from having to re-state the problem
> twice.
This pattern is my fault for recommending it. I'll just continue to state
my preference for this pattern because it helps to demonstrate the bug
before fixing it. Further, if we revert the commit with the fix then we
don't also remove the evidence that a bug remains.

But I still recommend that Patrick L follows Patrick S's advice in v2.

Thanks,
-Stolee

