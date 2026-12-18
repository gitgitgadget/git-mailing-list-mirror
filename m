Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602634;
	b=ThxP8+iWdMFZ0t8bVnubqIOMQDsREYJLC7eEbk4Vgn424MuizDDCza47HEr+wqaoZFGd
	 q2NtkE1KkeYlUXiBGnAdJ9+jgElqLKMw2tX+kmUza4bVqfkG1YAoWbLU4Mtu14cOWuKZq
	 SfdKz9WRWGTHY0snnd4G6Sq8b3Ul4kJ1RZsuf1I9Qa2JfRSr0wl9t8QbDRE7DDsCxOXsu
	 bT9Gm7XPl18nQvp3L8JxRowGTH0WwaVjW8PIaWCZLFjfc/AjdRSIOJyzKXbBHtBNVg4JO
	 Q81T2Fv/1dX8l/VBZPSZLvwx/26sukrG0MzAQWf6Tu33vP9Br2Xtii0NdWv4YJvVZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602634;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eF7bVjk0iVjumq+zKwiycrZj71JufngZuh9ZZnFRpc8=;
	b=FSLWUIePNJbNisUNVVbgoGG8ar8CPs+yStZ2d22vsJW4LmM3kLSf+Qpekd6f/XiaQCwx
	 adNLEdML17aTnN4FAAc2oLYFKChZUCN3TlMjn7TRAgRVY21b6He/dnyRvR3kI+v4bVtpH
	 NT0xo7oFngtCXBPlnUUd9HJ93v8KSM8cozh1wE3COChEh6DiX6xSmh/cqQ07BVLBZtxoM
	 0bXtPCDZVFwbm8CeLnxdvJ35+RAiaPbBiXB9i1+hwz1fbkJawRkZek6MzvnlJ5Ac7Cii4
	 FaaopnoCOYlrS06Tn/v0V7+qhyzQdc/bxAAJ9VvIaxSNPU4cfDpbdoQBMWs7pNwf6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kzPqCGIX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Jgs1113;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664E8606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kzPqCGIX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Jgs1113
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id AFB9C14000F9
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 09:03:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 09:03:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797602632; x=1797689032; bh=eF7bVjk0iV
	jumq+zKwiycrZj71JufngZuh9ZZnFRpc8=; b=kzPqCGIXOl2UTik/X4ulgPOw4i
	RfmCb+uGaOv4Mw3qqqIinPXSAiZFmqzmiAoTi8ReaiqVlCcUot2sHlgZfJ2F56dk
	w9cd1aizIRN8ZcBx/snA4GhS+hb2Zz3QvSK5BWBaAui+A4yC7ZZzeEOBp8TakreK
	LhOFxVsAhHhofPMr6StDQjlHuY6ZNxWBvAyU3oCTUFO0mgUuxKseXhZQiT3vmIUg
	XSWSiqUOalcYeRmP/GZJhR2jUozdnLICUsAEuuJUSD/ETFmGYtK/HQQOwz79D7K1
	iAmDvIQaA5Q6vMHv7EqneTuIYcZL3AOz3c55WE04TzlV5c/aL+t7fBzXNNlg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797602632; x=1797689032; bh=eF7bVjk0iVjumq+zKwiycrZj71JufngZuh9
	ZZnFRpc8=; b=0Jgs1113tyS+p1leDjhOEmGUrDLSfZZNEe4OiD1sd7aOLPpVvXW
	BvzoFCPvIbFP5FhiMzmcWbS0Axt2LdaVaAbufINN9bWfI5f6X2uqqf63yzJn91DG
	aoNBTOf5z2XsToyd5sVuf0QA19VUNY+MQxSQRY6DP3b6tm+HJXCTTfgWZDoC8KCL
	h6u3daPu+J2jgMty00PHRJL7SjKEMrWU8+XM1w3IRUChTw/ieJKz8ly/H9Pm6Bpk
	crLGoPjHQbrTBO/zy8H+lowsc+HAPFDng5K2zkpq7pW8QOeiXiTaDQxpND7cBy8B
	nI3FfwzXan20CV7y1INO1dfcUfAJ6woe5xQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797602632; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IBgg3ySsGt4dOHA8ikBlmLx17ywwIwYAsplWfpmsOezzAPi
	RPaw/u2Fe9PMYleTl6LGBvmr//7Sn4K7SoPBTrUqHBmQvqhqqW63wiJTe67yOcIG
	BhaM8jhlMuc009gXHElEKQVam8v1woFlzz9ZyacqpvYzq85MuOlnWpXCs1gHdZFT
	9EX9NVOqN/Ech9EZcBkd3zGoFvig0jEfny5r0A7gE8TCrEJ2bx0ZOl2dBecqoXqX
	SRssrRhnE3Sa939XSS+HrxJJ0lHqcF70721+CvXeD58ENALA1GDaXgg2wlsTJPjv
	NltgxmDttPLZK+orTr9TfBAEquHWqpqAnZfZ2Fg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uIjzDWOcifBQRXvZy3Ma4pTWjwgfUZt1zwramu1vGTs=:VjxdVFpNNBIHtfohiG8TG51qC5WodyJ295kGSUfrQOI=;
X-ME-Sender: <xms:Rz0la_coJlvqP_UDJhzPQLp4rBVBkkCgtjdKOspLG-dV3YieJe0g8Q>
    <xme:Rz0lazBp4eYWlUJGqme_7NjpCJYOk_vA3EstOhX9vTGI7its5r1NQdpulslevpLIT
    mBK7Q9zSMbJm6YSWRLGdUWYvSK3szXnX2hI-0rKcIAqr159kPrM>
X-ME-Received: <xmr:Rz0lay8f_BeJIe9lSKxw4bfLmRlZ_1h_4d4Q-CRKVO1lIsH89iRPMzktAcsw13hXJtg1sA>
X-ME-Proxy-Cause: dmFkZTFPUy1NkMXxu3EtnJ5k4LItPvbwdAPUmy6s82Q2yghEuytwL5ISc1WiBxvcqNUH42
    z6XRQqJ2Pyn74VnoKa28JCFcmvqtPFmgksxnnUDkz/EE6Vvl3+0L31CDO28RWzV8w/DClq
    7EcHfjVHbW72dmDEGC32Y3J0yhFRU1Hm0ZiMVnQ1w2Epa+9aqULykYItyi/wVWJ8x8ljWw
    cAIa7Meg4KLHmVlZaOC/fdNWj4x80cC9whCTWSOuuEk6+RMjsR5OlEg/H26254R9IVvTjc
    PA6q3R0Ji9E6pKN7KkecIFkof/7XHhpRZUS303xMoNi8mhaXoZIVph4ZvrU84SYpMHR8BZ
    8uTyQ5T1GcacCSPTnw15xvdU9NYQ53vkRt6cNHkpRb4TTowqG4tDcRLeTIxPp/Hivj0j56
    brhr61kc703etIb1m+WgOu3egI6UegknD2EsiqBnbqECoR9CbN9BHIeNer9DWgVDTHQOkx
    LM5e4M42A/k5tScIpUvjMrwB2d/IYfaPjq8XjhNz8KbqDxKCMhfsMpJnV5Wsq54iPu4c5Y
    0AHa1KxJxlwfVUkFX20dSYWu62EZtnPhPjYRdfrp0fzKoUVjDfUSR7cfebjzVG0ptfX7uM
    KVfnzFC62oBuVor5bDntPvn/qK9kTatSna6c33HruWDkwGAH4GKGS/DdV0aA
X-ME-Proxy: <xmx:Rz0la-LOR4p53JGItbm-8eOFEbochX1oeZfL4LlWVv6Cg707a3Q44A>
    <xmx:Rz0la7g1taBY9OshQcT-HzN5XD5goJzqqhZMtd69AwoCEfhCi7V9Mg>
    <xmx:Rz0la-4VOGxG2xV0P75rOS5wz-PDM14leIhC_SJHElmehEkfqNZi9A>
    <xmx:Rz0laza9D7aUUcv1FQWM52dE-GZ18wrZ_fbpudHB2YnVuEINC1TMJg>
    <xmx:SD0la0s8wvhBEQMhS2Zzv-oJ0RaXl9c9UUkrQip8iq7h3QnmZI-mUkxk>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:03:50 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 44ab0142 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 14:03:47 +0000 (UTC)
Date: Fri, 18 Dec 2026 15:03:41 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Federico Boccaccio <boccaccio.federico@comune.novara.it>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org,
	torvalds@linux-foundation.org
Subject: Re: Git does not record the originating branch of commits: report
 and other design problems
Message-ID: <ayU8fB7KnRPutlSX@pks.im>
References: <CAMqLmU3ziFyQcTEBQy3X5yCw+_7FdCwahrv46XU6JR1fs+o_VQ@mail.gmail.com>
 <xmqqa4m3q770.fsf@gitster.g>
 <CAMqLmU0g6Gc8YZhNdi3WaS6AFaKeKcyRMsmyhJRYLu3ccTWmpA@mail.gmail.com>
 <CAMqLmU1tmg+caXp2RqG8HEeF5QMQgPG3Hoi9zYAPaJVt5aYAFw@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMqLmU1tmg+caXp2RqG8HEeF5QMQgPG3Hoi9zYAPaJVt5aYAFw@mail.gmail.com>

On Fri, Dec 18, 2026 at 11:55:58AM +0100, Federico Boccaccio wrote:
> Sorry, I had formatted mode turned on, and I'm not sure if you
> received the previous message.
> 
> Hello Junio,
> 
> thank you for answering. I understand that today Git has no concept of
> the branch a commit was created on, and that this is intentional. I am
> not asking about the wording but about the design: I consider that
> missing information a design flaw, and I ask for it to be added.

Sorry, but the wall of text that you have posted here is so obviously AI
generated that you likely won't get any traction on this mailing list
discussing it.

It's of course fine to post proposals. But you ask us to invest our time
thinking about it, so it's only fair if we ask you to invest your own
time first.

Patrick
