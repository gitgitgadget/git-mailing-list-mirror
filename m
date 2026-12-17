Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519645;
	b=xkPw/UpBVUA1oo0luKqbfytDRtwUmslScerSkD3JUWmlnhgXdKhADi4mXdYc5RQxJ7SX
	 7JPVHvUUORLDI358RC+JtlsC/h2kie5zajB0V9Jt+MGbSJgVdYRcJm54kLUwHCgNdM3g4
	 EfuFhsSNclCjkSW86tMCp/VfBdjbhf0kE3fBPgHPmQdZLC6YQor96OEQGsz1QKPWVeONl
	 uVEv1pHAQr0tZlzYp22qSssnRGV8czHgnaMFa1JBhIYYRB2jrB09iYhznbTDBFcxSMGra
	 +H6g48F8YYz7QzV2pd6NgUUMjkmLTIK/ASuv5K8WmCgxHK5iX2yq04HaHUue16q15YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519645;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XclF2HMQ7agk2eSvb9COVIm0a7uQ8x+E5ZJ7qtUUjaE=;
	b=FehY2NLig1PN33oTLTl2ySoomzz8R1O35dx1dGZBFsN2q0hJajJgrIagB5+LzaPiLg2h
	 4MUKihcvI83bzWVer8FIVlYbyx9FJOhO+0Miqp2bqWQiO/Sak6EoZfr7HKJfGm4JjDwwQ
	 mWTNT7MnaOffFClnoP/mEyFx324oB8Br8ez4Zab0O3rVF9/ua0Ot2N4r3QNqf2Yh2U1NC
	 +LX9JJtmgKz4XA9BGxRcEQHxkd3FomSVextrw4yvKEaGHKnm0OZ3eJ+3KbU6KJCNxhbnM
	 MyiINghd93KYxVO3LA2YaUP0+A2MBkKwPs/k7khQFu9ZUJlPVzohv6ylkdDHIZ8X0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hehKTizu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Iv+dkgI/";
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960BC606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hehKTizu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Iv+dkgI/
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8715A7A0141
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:00:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 10:00:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797519643; x=1797606043; bh=XclF2HMQ7a
	gk2eSvb9COVIm0a7uQ8x+E5ZJ7qtUUjaE=; b=hehKTizunqwJ/uD0NwAwsQLalr
	xk77OtE/ZKmS70mdZkqc6ClJd2NIaCMK4+wL4cS6PfADSbCQJ8B2zMsWUweBX39k
	7Wg3wVy9KVq9xvwvSOa91etR3OQ6ZV7bVJuviwXVUJiXs1GEjS3BI8p0re/Xitw6
	+M7+BpbdRPnrv/9FGcFOibNRMgSn6W3w7bjMA1rXO6c9DXg0JSMFa5jPaI7imLso
	C3GV+qEJZVDMvSh4K7hz7kQymqyt05i3EjADqleomncgWE4ajTUPWe3dal7iQss1
	h/7ZsTMUUzbDNkCYMroTo9v46BjmubuWpf9EpVFaEJXyS+OCPTHrro35MgVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797519643; x=1797606043; bh=XclF2HMQ7agk2eSvb9COVIm0a7uQ8x+E5ZJ
	7qtUUjaE=; b=Iv+dkgI/qcE2AEcDPbMqzlvAhpnDa0TLltV0iYJivglaLyyiK/J
	FoEmYMMJzv82QMjRRb9RVbL9QOxg4Ni9H2n/4P/MTH9hq8bD8IbuqH3VI+D9csEU
	6n+iJNryMzvTJoRJbwzs8eqlnhWdp9XD4cGqhsowV28VF8RpIGra46kP5KcCnh+G
	MOqHh2jJlNOwbr+10MH3K2ZvDmM3+K4jrGJ9OxJKHkSV0Whdty36LMI7krmcWTZ8
	rB+gyrydcpv/V98wRQxgpI+tTDvYgpYNbLKeAAIen97K89d6Am7uMOboBQkNNoGJ
	d2yU3niCppRDBRoi1f5ibEyR4uK1ONWK1dA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797519643; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:d8q7Y64sjCeT4y3BytZQeAcfOQavIm52Fj/Vv9Z8+U5TJrG
	/51mgX0gyT0JRp55wUgZkkKkJXKx7ZOE8rYULn7IfOKVHUePHqA0pUydfTGpXqrb
	yYBwEGcBaVI76Eibpdb3kHrg8oRKOeFRG0ekiMKM6AwGujStLqNt3PvdtiPZ8qZS
	X6MIpjG1SEfsJNfYR1ifNCLPXGbXTqfRsRGngZH6jF8ybeVCumqX/m8adi9V/pfg
	qELuIQxax/VhBrsoEOpxtuu7yIdvVJou+kElhPOfby1D/xpMbsqb2k2saZwmgAUh
	99HGQJ51h6Uv8EPYCRIPP1jMNLMiLaMkmyJKAMA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:e1jsTWSvJOAJzIKf0zcYOeQerclbjdHYJrsugvyk3nI=:wZsm78kD7hRLURuWAq04a56aQ6sPdRunwtv2kryisFs=;
X-ME-Sender: <xms:G_kja_rNN3EwTiNBzc_3spBlccR7Vjtuf2egZy4OCVIkMJ3adI4jYg>
    <xme:G_kja9WQuv10JqETYeOwkAsiECNgLb2Ak05_B8_zThKVsDXN5eLIzAodZP1JcmtTd
    udw9fXATA2PM1yUb9u6nEDERSuQZtjeFfYJ297nfzEtBgbpBkz0-Hg>
X-ME-Received: <xmr:G_kja2Bjrin7nMlHJGAUWzZEL_-EMg2VsdQ3-ufn5WbPPA2yfTzATMQyKS1uwbL0yofQq1w>
X-ME-Proxy-Cause: dmFkZTEj8FNxVygqinJCGpLIyhuRarmFEAODiymgbudtADqn7vF7zpelFOE2uLXCGpzlIu
    +UAtttvDMKwZ5gTdIfv4ZXNeMoMSDEWZ6c4JJnbAf2PMzfVDnnh8WtSknDm0r7o6jfvJ3J
    4KFDZiswJYfOZRqmNHMs2NzSy7a/gyrJISCcWNqzpA5IsFW7JeXNQH4xlxg+njrVOjpkPb
    sdwg+owmFj7CwVlNRQcrE5rliahHSQzgw1/MJOBMl3KPJj/u9XPg3TA4yEQ3s3gITvLXt+
    PRYDZSxkfKx7uU5RvgPnksavnGjUhJgkFiSZsUnblv/HzTGAmqGucDRudCwVHYxq4az5P1
    y/+98zT/BttDq/ApnF2Euw8c68127lAMDjhiZ1C7MiDeSxQ/zOhUptuSQ4Y2nMZsGrlAri
    FehsxptWOTGgtgAwiSzJKxfJgF1xP3lamQ3v7ggqI01HjKYx6c2YInLLpcnZkUSmQkgED1
    +TTGWAyDm9QJnHTYCE7P4orjDYE99UeykpFIyr14NuTHEOwfTKCEalLJ4dqkuNeuksyb/Z
    414R6nhg3ljTPcDHuUP5ggG47wMd/2C6UAV34i6GlwgBC5zNMzG8zI3jlbpqBT/0iM7GPp
    J7DgsroMhphmKTZxuv/WXuRtw2ZmakUPPVAHSMv5z0gLJU0eGN6b5BgWyluQ
X-ME-Proxy: <xmx:G_kja53_9SwqNDHzsJPJL0KHRUweXcBjXFDvt7o7CvVFJ5ubWVIQSw>
    <xmx:G_kjaw2zllmUKjDN693MX_humzTKTDNa4sBhKvewfKSA0Bo1mDXpCA>
    <xmx:G_kja2AJNG-2EK0JDt-C1HO-8NcGZmxu43RuZYhWFDkUB1INsKjNmA>
    <xmx:G_kja360HAwJVLX3QkVQDwU02fE0gE4wZKMt4wSQq2Ca9VQCj8j7yw>
    <xmx:G_kja1a2uk8kSvRJk33ECyW8hMzq0D8LaEy4dZUGMovgGIMovFOQEQ-J>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:00:41 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 45adf09d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:00:40 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:00:36 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>, Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 1/2] fetch: test that --force clobbers a changed tag
Message-ID: <ayP5FBfgny5zDr5m@pks.im>
References: <cover.1797430656.git.orgads@gmail.com>
 <cover.1797497491.git.orgads@gmail.com>
 <6e44fba0e219609298dfbf5ba72e06bcdbef4e2e.1797497491.git.orgads@gmail.com>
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
In-Reply-To: <6e44fba0e219609298dfbf5ba72e06bcdbef4e2e.1797497491.git.orgads@gmail.com>

On Thu, Dec 17, 2026 at 08:51:44AM +0000, Orgad Shaneh wrote:
> Changed tags can be force-fetched with a "+" refspec or with --force,
> but only the refspec was tested. The test also didn't check that the
> tag was actually updated, only that fetch succeeded.
> 
> Add the --force case, and check the tag after each forced fetch.

Makes sense.

Patrick
