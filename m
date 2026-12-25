Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193697;
	b=cqGNH8HDeOAWoTMF4VwMiBOD42rS8Ci0H5HsEiESJmEEc3nn6wLF+DEA+xLfzKDr7Zi8
	 bcaUg6VW+haivYOYkS8UVBQ5AItnL8l2YJOxmCyxZzdhfCdczRkjbq/7+7nnTIOZyLBLn
	 NkF5CaMqHNZKkEkKchBWb+X3RFth644xSkz5KoNtLAHAvuG6aUC1OKdjbMvVNi0TmVmVc
	 /YUrynExR867EviGBUUZgxFixZn9LgFBwP6DLpYZDBwE6sU2IqCuj5mbmC19JWfoDZnXH
	 y0oB/zOrhkxYwVDoWTI5PfebkpeJl77hrxpifnB1X4WwKg/2+yu9x3xa9avFjvW7ttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193697;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8+CudU/qeCJJb8maUGxAa/YZUn+MKsa/xzdyphcxJHA=;
	b=BIyVe3GWM4HmEeKkFfoHRsYlGNLEERuCLCmLPJQdlhr9Eh6Cf/lqkUEsQEVcWYcKvfOY
	 Eq9r+8h+BbgjPmggzQMjRous2xPU22pduyZwQs/tzzfFzdGAPnsmZ8XeOlTL6UAvKOTUP
	 6Dp4WxqdyECnrNB/HVKWd0uIzzgMy6Eg/r44suUpNeeU9/qeUCmoxcDKkynKDqcY3/C/Q
	 0M1mYH+ptCAP3S9HIbn/WB8Z7yGblkFTtX/7r5txNxMxcxhWs7bi48CwS71rO3UZL5rQT
	 c9LYnLiykBcZfXjDNAa/mJxd+cd2MDl+gLpvQRWyWQCeJKA7iunJoLaNdFMHxbyCpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XkZjozZo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wwXQxgl6;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71113606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 10:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71113606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XkZjozZo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wwXQxgl6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A478E14000F7
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 05:14:55 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Fri, 25 Dec 2026 05:14:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798193695; x=1798280095; bh=8+CudU/qeC
	JJb8maUGxAa/YZUn+MKsa/xzdyphcxJHA=; b=XkZjozZo14FYz9LiYLU95btncD
	hn4gMUvBoEOwPP3igH/I9n4xK1rc/KpkXCzfQ/E0XEGdDt9ziqHt1ZZo3vp2qaRv
	nf41B5ewiMFBrfZrxJhxD/dYXnH2i/aqSAeycjYb/HdKQM0xXAoCcfHRgmEFxyw8
	QUnbCJRxE2Lf2DAwL5L+PC/mtV0j2CV9lEKjPL4UXKPEjKKfzBtH4CwwCVwqsbSM
	y+uWzPvIjSGGzdDdMedKzFw91JuKJD8c58xiCcNukweqCLJRcjEHGH9CxP4cVUiA
	d2VqnoxAT/Ojw1OUcuj9S8bBrMVwVevVebN57zQXwTgNRv8PbHqq60aNyrMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798193695; x=1798280095; bh=8+CudU/qeCJJb8maUGxAa/YZUn+MKsa/xzd
	yphcxJHA=; b=wwXQxgl60uNLyrXGBUm8W/SQtjNpyeXwPoSqkXIdvSiE4a4AsDE
	nOpo3XMm05TTcnggRSXC3ldaPdPVm0zgfEXfAN4sR9agfs7nHu27yr/U0wu3qY8A
	K7FlJ/VV5wfCeupZKLfhI/wfVtr50mQorNhzQy3rUBgSkqN4qLqpa+UnUFNbge0i
	XRefauC3D/V89LeXEFud1EXZEy3bRmJVx9GklEcTzxIHF1Og/yZw0SLZOcVegz8Y
	t1B5lAth6ug2n/i5Gg0JRZo1BdGv2UEGZIh2dO2d1Zr2XeEDljcJkQSlPF+T1SjK
	c2omD8WH5qdJp43TaNh9kyYwqQBjdeM3R4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798193695; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:T7YWjw5xppCpKGIcoRVTO2WhUkwBp6lagPsL8ZDnB+0P8Vp
	dXoZURNuy9oJR5ElabR0BP3KSTSlSywNIdXk03r6zErHszWUdmpRTpC3dfvqjFdU
	b8e+XuFQ85/paL5YpjnXNozFNMcuclwt44v8wwx6E+w/Fjv6GLQlsqC53q5v65Fx
	zF53DMJrDrHNON1th0BLqZcIsfKff9GMLvFkeAt4BQlCr7dQGx0z3Abih8rvHBAQ
	s4pjxux8c7z5f2TZWhv4rok1KLnbmJYV4JFcMDizuLmDbKdwOr0aHuxCNBorrYgy
	Lii7ZI++SJRafTj/mkoUHRwokw1V5DXEvGVuGKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zO33qlYxjWGIktkoQ4vr37RqvMgeiaMa6O8lTx7ib9U=:xLnnYZX3X6RmtBU5/Xmesmt1B04c7xMjyIm+9R+UHK4=;
X-ME-Sender: <xms:H0Iua_-8_N9oXB6wGBqsqbla1xFnw8UZj1wY6yGPGuRXVPi-0HE0sQ>
    <xme:H0Iuayl5qujhwsLcdAjpkzg8FOuBKnezrcns2EhGcNVlBs7LwPaKD4kEJGG_xQg7F
    ZHraIutYbBmu-G_yH3CYOlbml38n1GH9esLJM1TR7WskF4szcdYnZtb>
X-ME-Received: <xmr:H0Iua1X_ThzMLEsfXTvuarWBY7uVE14BtJbuH6YgyEmz1jx4b3UbyPXKrhGBch2oR59g8y2pqfGlf18z-TlH4ykECq5pFAAzPA>
X-ME-Proxy-Cause: dmFkZTFoTW3Fjcc61J0N/ZY9IKgYZLUqpeiV4Dm7/C2J/DlQBARuiHg+xW6VgpXSihiXoe
    XUUjJX9A2DpK3lRHLVsXvt83oK6+p0XpQRfVaavKWwW/34GP53/YvxnmcDC/U4nDjIOD0D
    8uvgWhX0a2AIhGOgTzqy4sWMTWZnfJMtoJFCzsLy7HM9ztSBFgLDqyhVx0JhBowwboE4kN
    BxFVr+klKVLrV/aR+4tZ+DkYdgQgavSvAbukIcH/l7F1k5JwWBhf8JSL+WZ9rUpZSuRXaO
    OB1dDHN049MhPUYLxCRlg1sFwHq8Nkx797ahj4oZ/Bhqzi/ayb3wC+uY3tthZAZHmEwHN4
    DqKxjdH3Wp8qPSysOWRCNJN3v0x9xDEBaZ2QdwBCoCbiWCaIJSiJocmnf+tT/9ViVh8Cis
    fCd2Ze6FvgCuqrzFn7d69gI0afQllQnJI5YKR/B3MclkE+p+PceWEh+qQbKQ2XliwKjxA0
    ZdfEXDMyemKdGNpaY/4T60FFz8/W3XA77+2PzKvO0tWYqNMtFnma6xGOtS77HKnz0d6irf
    woMFbPauyPruaLaDEaPXu5lkQ+qW/YcW6Uk3I4Z4cF1CxpJIvWrA2csngjFF9tZjgNwGRx
    EIjdHEwWIDbLdCl9a/5+Mf8ocV16Czy2ypWxXpFDcWkETaJB2SrrxCGEMo0A
X-ME-Proxy: <xmx:H0Iua3E_BqWLyEXw7xwZ_8dduYE8HI2IYBBFwu8b1hZ2A41ippxSeQ>
    <xmx:H0IuaxdG6o-v0LsCw7iG0ROYUbYPFoSS-EBdECirCJ1k-2HX1m7dfg>
    <xmx:H0Iua4Lb6FRpdBzLzcmHEp7SIW3ZFe7jyBa4plkdIQWDgWVaRnDe6w>
    <xmx:H0Iua2GKbcpJzKkW32fwZHIAUPZYQyg_TsfL3eFZurvkZD0Wmucrow>
    <xmx:H0Iua01qDc7OiSMDY-Mw2Jzmrp5lQMbpmjjZLmV_G5H_aIhUx0_DU5fw>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 05:14:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Cc: aaron.fareed@gmail.com,  git@vger.kernel.org,  gitgitgadget@gmail.com
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
In-Reply-To: <20261225071054.40643-1-divyanshuchandra9027@gmail.com>
	(Divyanshu Chandra's message of "Fri, 25 Dec 2026 12:33:18 +0530")
References: <xmqqsdzm2cer.fsf@gitster.g>
	<20261225071054.40643-1-divyanshuchandra9027@gmail.com>
Date: Fri, 25 Dec 2026 19:14:53 +0900
Message-ID: <xmqqa4ltzmxu.fsf@gitster.g>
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

Divyanshu Chandra <divyanshuchandra9027@gmail.com> writes:

> Hi Junio and Aaron,
>
>> I think it is in
>> category_list function in tools/generate-cmdlist.sh that uses a rather
>> inefficient pipeline to parse each line
>
> The "tr" invocation leaves tabs untouched, causing distinct categories
> to be treated as one.
>
> Replacing "cut | tr | grep" with a POSIX shell loop could handle both
> spaces and tabs consistently with command_list() and
> print_command_list().

There are other users of the command-list.txt file and they, namely,
cmd-list.sh and lint-manpages.sh in Documentation/, are fine with
whitespace expressed by a mixture of SP and HT.  As you mentioned, other
functions in the same tools/generate-cmdlist.sh script can grok it just
fine.

This category_list is the only one that insists that SP to be used and
never HT.  Even if we changed the MyFirstContribution source, those
aspiring developers working from a printed or rendered version would be
easily tricked into typing HT instead of a run of SPs, so I would say
that fixing the script that reads these lines is the only sensible fix
that would last for more than 5 minutes.

Thanks.

