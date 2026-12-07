Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660211;
	b=QD0Q81Vg2e5TcrAMdk+g9mQd0CBfbQLXhfFoON68vGeJrph5vT33Dgj50Px5PFNVCekB
	 cON7kCVlr43IWOe79m6cDzz73F0pxg1ghrieP2s53oYCK55ffF5yPw8j6ovQJNroUxGdY
	 7raxem9K6YZDWwfzdInbYy7nMV1AXeqrQWCHOUIIa2dvHdIO4ELLjR3hUVSuVgTFWREXb
	 9i4ylXA95gAIQEDePc778JwRfyzCMLC2WVcEw6QpaIet8lz1S57t3uNI5jMFu2CqT6ABs
	 6OsfQ5NvecDW7520BcacJcfd3p/vdulPkIR9zjiOHgS55NoQZx2fruXbXYp9le0DrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660211;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iRNBmBfl/co2fbQku6tccghx8NprZjVYVa/WHukTV1c=;
	b=SdC2+3frElkJx8F+3ikkMg/XG0s/W74Rqh1WhtBds/+JIlTYzYgv8moEPPqvPHkgimPx
	 DhtdGp0lFvgdehScm8y5JNKpDOWcfkvbB/bt+mHifOgpJO6wq22NFl+2m6sw+Hi/Yz3w9
	 H3DAgK/ikkFVAExF6CqHdW9Hso4nxYvbxQRAUzhGEPrL9mqQ1Wt/AhrF21KqAvwtAGokS
	 s1jq4Dd8dt2F/i7iUsi90jOT9cgLCgWDwaJWhyGs3GbH0/e6BP6LT5zgdgerVVDShD8v4
	 B8U1ffz60M8HJVZJdSu4uY1k4a53DgEHg3D/Hl2fvbe4wDw6c08GZghD0M6Bl2xk6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="F/7Vw+TJ";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2LJ2ClLg;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DF9606A334
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 16:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DF9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=F/7Vw+TJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2LJ2ClLg
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 2FE17EC0441
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 11:16:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 11:16:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796660210; x=1796746610; bh=iRNBmBfl/c
	o2fbQku6tccghx8NprZjVYVa/WHukTV1c=; b=F/7Vw+TJAWd4RJ3wQFxxJ2NdQ7
	O7qbazt/GNTJYkn8ryR3xz7+3ZDheo8lbi7AR2/dWHSI7F0W0Z2hkHYxGQF81H7S
	kTpXWWgKFL0o6VnUMc8lQC83vYTub0fFORZ/w2Fo4lMFecHGToSPX8+EPrMoeAom
	TIb8SRZjHWkVlmhOvCTpj5q4wnonZD6VdEzcdHLlH9yUPBcFpxdwcgbcgtVi267A
	yKv0hMWTLVZuh6zc1IrKAn9dyEL3JGW4VUzR/QLfb4o5f82a2acC8m0FbB0DlMeT
	UnQnwTQdA0BP9T2ZMNRwZGyz1feJ/jE5P2C/f7a8Cw3ynRmcrKyAOrqHdymg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796660210; x=1796746610; bh=iRNBmBfl/co2fbQku6tccghx8NprZjVYVa/
	WHukTV1c=; b=2LJ2ClLgJ0RVB72w/LWSwtj3cn5btl4cV2NQQY3VeZ2bQdNwLrd
	luz3MPVzj5syXgsvHD5PVWiIAv/3xEd+SrN34rEjUv6jUkB0hbIIjusEnyx6ezD9
	YlCuWGppSFuUsWheY6aDYzQ5ZCQqyZkvTFhQWkciIkF2MB2LMZUDQBhnYxFL9Xxi
	oF5aEf4Qv+g1o6UwbDNovqdfqnp3P4Xvpy+N8BT5f3WuO2zo57pjH5VFqqAKhcpE
	LqnyXNUloO4ii/QQupoWDVE63D7yS7VxYplQIWlkEm6aLJTRnUPYGEp9W8jAJrR3
	l8OxVM77pMUEVQ9w4tFj3xO2Uuw0lmcr47A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796660210; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EweXIarISKqYEsa2vixFdAYnxrPqgsTpp1PqJspi4I94bBv
	iznrvbo4i3bP4wNRIteJOj1Z6JIBDcq8QtUWTfjYx/80AuBVemiawsmMa44JQWYh
	HIjgfmvfnxwb+gWl5MQnzT1pP9nU2op4CAbtCunYCwVrmRGeY62TC65C5YVXpd5+
	rocYaOIRtxfYoQNev9f2labwWeuD2pB1bWHjKR4qfCA9qcGaINh0nlZYOsjQ4nhJ
	HyyrlxneJbyRaLJnoPWoRsII9c5nr18/KFS9Iawlw+EfYASrX+Yntc82A9bhVQlV
	TuvgSHl4XEGLnSv+k3AtCNB4lGWc2upyaO6H/Ag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5qRdtRFBCmT4BK+z2Xt2WTSesZSj18REQ7IrOWPry+c=:0b8FARb6qszuGUFYNuXxonp41nmz9oAopgACBEk8OC4=;
X-ME-Sender: <xms:8tsWa7Fv2aZUKwVheq2uiRz53CdR18EC-E2bzSvyHmRCOEIMnyfDSw>
    <xme:8tsWa-UzrbLgWV5vk0acg2JlDg_JVRjRdnP1QPitvag2NV3FoOlylRd52vRL1F_2n
    q-yLXIXFfNUFvXg9SZTntwEYCG_8PrOzJMGdSiaAkQPyHC6SvI3iik>
X-ME-Received: <xmr:8tsWa6zMw1GiV1gdM8xkhe1EEZpuObWrdoDTtQhgpc6ZZIWb9hKFSg>
X-ME-Proxy-Cause: dmFkZTFWL07XU2ZRCr5V+OZJFr5e+2UN4+GtNITB0CuyAjyY76X0tpnYQSBR6gL9kMMn8N
    qKj91rB8IIkXoAYvNwkNSUsaKyNGq0XB3pJiejjByBqofpHM70Exj5zk9XIflD9YL2SLsg
    yxX3LFon1sYXJbPhxcbO9RsXNCmDt1am9Y+tbinUSx8z6pE9zFcALN5adKowR2SX14WbwX
    zdRM6bYXs83s6y8Kiep91CnZUR5NBGIVOXDwc/suhsnLjZgGf7eI+qPuUJFxQshNjpeqaV
    8YfYh1OshOJE7tM1l5ILW7VvYnOQgY2vjFCU5/dA2cBxDAjKhs1RgSkgYh1kVWCRWnrjbW
    qPgQQ8XnUIhrIg9GSFhryzRSUuvCfgpQtZab+QAqacVqACNqRZ1BCqI7CGOinXnU7jMv3h
    XYFd1572Souyd1SDo0qhH8aIltI4EV9meFZoarhTcESJSZWE56WB4zH6cnT6Zd/D9Fghpd
    IjN1lUOArL0V4yMEr8Uumw8ET2eWnJ2hWqXyjaObaGf3QA6AzaKkFYkAdlRNU87R84IiWu
    d+jpEkAYJgIZL3QTfcjvnW3rM0EYh8vxBD11I7GpyxU2SwBEw00J+wsFNcCn9NiMVc38ba
    wGSQm3FM4WF9C6K05FoYfx4IVerfbMHIlncesYJsGS9xZKFpBoFeiOnWbDUg
X-ME-Proxy: <xmx:8tsWa0P2qrgwY6cii2l4RGpOvLbtQyRKUv_mzsN_2pQEfxTang02_w>
    <xmx:8tsWaz6KlUPTqlPfULC8zhkWGodd8VuIKtRSjFcx6FpO-2ce6LCIew>
    <xmx:8tsWa9N7n_Oy8KxmuB_H3T-bCWSqgedRmQ64MT2PxP9c8AVyDxahBA>
    <xmx:8tsWa5n9PwDqXd-gI0wuPJSsHB4O72kOPNpSKXeiBToI4FUdD7YBAQ>
    <xmx:8tsWa7099PM1ZXsdh5n4W8TG-968a6LBHz13w4Zl2I-5LNqJBTwEvlX4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 11:16:49 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9e9bbbf8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 16:16:47 +0000 (UTC)
Date: Mon, 7 Dec 2026 17:16:44 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Ahmed Omar <ahmed.o.omar@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git log --follow on one file is about 100 times slower in git
 2.55.1 and later than in git 2.52.0
Message-ID: <axbb7EJXnvF30k9r@pks.im>
References: <CA++0dypqojnftMA6diSXtbLxnRxCbJ_FTw0Ufg=gwWazJBjygw@mail.gmail.com>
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
In-Reply-To: <CA++0dypqojnftMA6diSXtbLxnRxCbJ_FTw0Ufg=gwWazJBjygw@mail.gmail.com>

Hi,

On Mon, Dec 07, 2026 at 02:38:08PM +0000, Ahmed Omar wrote:
> Hello,
> 
> in our daily operations we observed some huge delays on querying git
> log history caused by the bundled git version, details below:

thanks for your report! This is in fact a known issue that was fixed via
[1] already.

Patrick

[1]: 1f8ddba9df4 (log: make --follow following renames for non-linear history optional, 2026-11-16)
