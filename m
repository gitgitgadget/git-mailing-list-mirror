Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885885;
	b=p2tSvyyQT4F+zgYNey4AeekzDrT6LinBSLcsEsCQyx+qEYaQDQ4P2hyssDsFBL325taK
	 kvd/0PNHlmChB7qg1Ww0hty5g/iGDZ0BVhDPMHHa6Ga1GqfznasX63dwMKJIWY+7jxduo
	 xnoyP0FP9ecnedNfMNmZTSkcqKcIGjOMCqd9Ng4kc4waEpSlfST7JRe/VjVYl4c897ABI
	 IyoHbY4SmQc2bRHoEyo9syxvDs/RuIfFKkHLNbrrHPxVk1fVr4cHorlW82MmewQUwAN1m
	 JBZs7xhQl1YtYcemcHIIskuG0gWB/9zYxh1IxA+2zeCKmFmUF1P8oX4tkflcOJYGTeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885885;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=4sBLd9aiaegT77CoN8snUGeEwpi3wjwNFQB+CIwVzDI=;
	b=f/an7tB0B4BuBHxDMHf0sXNFqQfK3pH+4A5Zzp2VG8tmmToUKR7zTE0HWFmayKvZmKTq
	 iFQoMMlmPUpO7ApKS9nyjwhllrmah6q9CqqJM5Z9V5Z17Vt2K6REoGcvxdWPNmUwC8DUW
	 qfKjzyOYLR3v1wAVyscqWaDJXe4OMkGxKAzmslaDvAgCncJoBzTPs8LDm/DDlZHz+XfN8
	 mUB5+SjEnrmI2ub0MmVKiryR2k6kYeD9nJy4BCG+Gx6JyxCMPaGHAECWht4gUN+o7g3dW
	 qjLdFuKfyOxsgkr6JuZUp7U4kKM3B1yNfc8xkM00//iaXykuJQVxhYO50kEsAJTDivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mazMEg2W;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="uzzRXI/y";
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C501606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mazMEg2W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uzzRXI/y
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 225161D001A5
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:58:04 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 01:58:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796885883; x=1796972283; bh=4sBLd9aiae
	gT77CoN8snUGeEwpi3wjwNFQB+CIwVzDI=; b=mazMEg2WNvmlFZKiHWqKRgfrNe
	ArxsHJHjn2ou9eU6vDZ3R1Zwy1QWLm91yi1LeYldH40+RYWzpqTfZTfHtPYTQrv4
	afYeAiNVKalhxtucWVZsHCSTRxH/gbbMO29cxKsrZHdfQiCz8mQ1FPgYKqZgo51T
	Z+W6ojkRiWvaAYD8Dj+1Xr46s0lT8Nk0Bm7OlT+y6ybziRLU25XQRlgnWyxfgmLf
	q+plso/EGPgvng7lIpdyO06qIaOfBSFtu+jaK6p2ED6nQl7Lk49ul/KgIlu3vZ5x
	7b4hsFZT9ei/1HCnhsfCMBK9RQ4jqFn2KFAet6JOvGb2drh/lHBn4xup579w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796885883; x=1796972283; bh=4sBLd9aiaegT77CoN8snUGeEwpi3wjwNFQB
	+CIwVzDI=; b=uzzRXI/yJNX/tg2MpnpUohLn6II6bsX3TN7RTFgRV2Nu0vIBiaT
	pNkpeIskbPh4SghdSR7PH/WA/58ZZ5Vmg9ScR2MS3GXd3vr4vmuSW0PA/JvQINDq
	6kW59iXQ30PIe62CEl0xvw2yvmmV1ekbw3A2GrHBtAgL7a7eWK+04PcOhNMoxclG
	x0BigwW/t9McjVeE6Hq22oz8dvJCmYF/pF+E012i9B4lelK7GVPShmFcH6pUnWBZ
	YtIVa9BKCVNCx1xYkxHvFwc3yvgBiTsyqEjLXs0U6pzImxKp/0HhqJUT3j5ojjdZ
	Ry2HjxXnJg8E64B9lLkKwUKJQzkYiXgD2vA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796885883; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ckbs5rnnScMqWGChtG0iWdQJ0f0DK+Sv6I5u5xdJ3jJpYli
	PwulHLgcCaoR8I8hOlT3LVl6HOi6QQPbp+j2XnKEpPUAFG8yT8xyohl1UDdYM2uc
	FhJbRbyayAX+EJ/aom0m0mc+Jg3A3ig1GBagyux4BaWY4dCKP+lBcs59ypRVrinD
	aIDJOueiKXbXz7brKzNdFOSZJ+vttxxKZl4sjE+Djv4o93+KnBJN0xCQaNYcIDeE
	kSAKlswfmFqsXwf2lpU+UIvmOQz16wrGzsCalZpB8tNBf++/gwwZr3PyLNAlZXfc
	wIOJ9l8PyDFTxaMR/zfCUfzvy/DHsHV/xa3Gihw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:twegJFYcH4rXRWyAINaHV0SfRdtFj29KxKt55Ue4lkE=:a4SQwY6olK4gprD61B2kmkuzpJ6q6gw6fbpYxZfr+NU=;
X-ME-Sender: <xms:e00aayDOM2uzyVbKJW2nz1sE06Fp1A224TdvdMY4tz14NYG5NTarPQ>
    <xme:e00aazZq7BCr4WtVPgpJETBmuQQZfM1wCmomZGqRvCb6agRAeEG0GKdPLycEUIVzn
    gStctm3RYAQ962G6cx0l63KMq98PZ9JPk06V_-W9G1IWef_JfUEl4M>
X-ME-Received: <xmr:e00aa95P8PyTjC3JHIGff1n_mavjLNavCreVBDvB3Duu1aAq4bcyyyTSJYgbtq9Qj-Aroy0vqPUMCqTOWHU5aUisDrXTtsGDxiwB>
X-ME-Proxy-Cause: dmFkZTE2TGjG+BHrV1VBxJonZKcs0GnJJO6DwfUfXBRFfVuprs9D0Uio+EkGdHoz3oP02O
    0v5Cyv9FSMgcBD/9/W7QW5hH/SraspBVL4hTsRrMwFiAXD41uMvgB8L0+5AmR8+xU0xJ4B
    3N8xz3Gf6GyVFzvsoF2bxUY9rWHs/A3+jbbHJiI7aLGuQIZhM9gSEW2bLHwbEMiYyFW8Bn
    TEv06vLOvxUpM1D+yQ5u4okUzCAM+7oQV6TSD4nyEtJjopH87P+OhX8WTZ7+nOOZtIisAR
    kNFcLO9jmWqAh/YF4CdE34C25dMM/euVn/6oaW6H5CsQIXFZE6LJ1fVEk9DQR1S8rqkzQL
    G3/e1mhyiSf7droNHbNU53hcxQJS4dSaqg5ALbVAGbuy44t+LwCVuW5+Qc1du1FKtuKGLf
    1/tys1TDjlBq+xtIskw96nW1/jzHqBX8VC2Ah4brJOePN3v23CqqEE9TwOxqbbopA3pAC2
    sk0PDqeUFBYhYTzlnu33RWlorDMjwZERBlnnPw3wI63z1lSe09WZNuzp9HJO+tbqun9CVJ
    WLj+iWMxXRQDUv5IKBBrWWdGqq+NJ+t/b/sE7vmuwonRDWaIvMjVA3fObQHeJApLW4jRSJ
    va4FjKUi1lXWAOx6toaPgqBlukFdnEk99Sduro7PrruE1cQ1+I2nxNM5lOBw
X-ME-Proxy: <xmx:e00aa8afXEQ2gFbPaembGTQoUw_pmSetOyM4aziVAnx0V1whxEYlrw>
    <xmx:e00aa0iomYZmE54nefcTGqGBZGy7ZvdOMyxD1XSxjLUhILd9Kyb0tg>
    <xmx:e00aa1-w-fJtfRJyjTgZcSJBejrfC-HDsHYFbV5OlEvodh9xD3aHzA>
    <xmx:e00aa3q6khiuZKtkcUuE1s5Zjqtec8I7iNKBJQPNwYCMC5usVn2mpg>
    <xmx:e00aa74TKrL5PR9TG83zrDK4htIuIXQbgj6NDN5xJHYbkAfNxQALC5Dd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 01:58:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Wyatt Holden <wyattj.holden@gmail.com>
Cc: Wyatt Holden via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  stolee@gmail.com
Subject: Re: [PATCH 0/3] Make orphaned commit checks configurable
In-Reply-To: <4dd2d232-8c7c-4be3-8e65-83392780f527@gmail.com> (Wyatt Holden's
	message of "Wed, 9 Dec 2026 15:49:43 -0800")
References: <pull.2264.git.1794337920.gitgitgadget@gmail.com>
	<xmqqcxrjz7a5.fsf@gitster.g>
	<4dd2d232-8c7c-4be3-8e65-83392780f527@gmail.com>
Date: Thu, 10 Dec 2026 15:58:01 +0900
Message-ID: <xmqqfqw5mxl2.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Wyatt Holden <wyattj.holden@gmail.com> writes:

> That makes me unsure how much stopping the counting loop early
> would save in this case, particularly given the ref enumeration
> seen in the stack samples. I'd like to measure those parts
> separately to understand where an early exit would help most.
>
> Would it make sense to keep the opt-out in this series and explore
> a bounded check as a follow-up? That could preserve the warning
> for users who want it, while callers that don't need it could
> still skip the work entirely.

It certainly feels it is worth measuring before doing anything
(including "tentatively queuing this version").  If the measurement
would certainly change what the final design should look like, it means
it is a bit premature to talk about implementation.
