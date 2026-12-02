Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200694;
	b=j0sqzt2dXhU+WPq7hnYFy3QbvjWl6Ud+E9bdF14IWKYcFCFiXzLj0cZ/RGQ34TOvSz/S
	 h2/MEC7Sq8I0WTib6O7pVW0cD9whHMmLAiC5XR4pVt5su9H+aIXhARVwxUNreHpFzm85s
	 HCMf155PKjKKys22PGinYBL3VtKa+OqEx7jnGr7Od3Pk5ikI1Qdl+CvhXdAJJJhlY1p/h
	 A8YBkPQ8vj2Hu/tru+fCUfoO8OVOjteeOoTned8uN3Njsk8U6NJaolToALe3JOY4UxU9r
	 +kTeRxY9OFGUtCw6+nTbGZ5kfJVD7eWKNVlCx+M4v/Yy6DViVU5V50JJTVfdejgJFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200694;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RVRz2YHXB9fN5Mn60vq3WcN53az1Tti+lf4h8EAM8Jk=;
	b=Gw4xLJvjuBB94fyvwvZa4AbRqa1+N+4iN4jrOSDGOEDtSdgGoaROSEpoS6o+t3kEP56e
	 MdfIrDZB25q3UF7BE29X1Rh9OavevDSZMUcX60pbTne7ON8IbHsqOGoh50IhcRZMWpBJs
	 1HXTTvRgktn3qUcpUpAdvf1M9bIeNtxBtxIB4REY+epd5TquC35Xzw2OMsCOv1+K7Pu6J
	 Gsm60mKbKc5mhfEU8PI9uu14NH62DQZ5U2W5v4XyBWeo1Ib/Ljni5ZIOBlLHODj1GUaTt
	 SmFTtHFXmZaT+ts8IKBeP5yi4LNBbHy81KdVaBXPvVCOOysJ+kiaHKU7H4CvRbmqTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b="S9/5e3Vj";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxwVIFQH;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134A7606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=S9/5e3Vj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QxwVIFQH
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 32C2AEC054C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:38:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 02 Dec 2026 03:38:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796200693; x=1796287093; bh=RVRz2YHXB9
	fN5Mn60vq3WcN53az1Tti+lf4h8EAM8Jk=; b=S9/5e3Vj09LuqoerQFNvlQ9Eii
	YepoX2Z+matDNCBOjAgmV530sydJkbJPevOq+QhzagcZ2yGqsWtj/ZP+Nrd2U0Zm
	VSd2oxXEJeytYi1jn+cGuAakVuq8XDPSF0zFHFMJPLZO0oqT/B2JHkmrYCxoQol2
	UKEXr3ttoROJjxNcC1XLhCvmtd0PmlsH3Wyx565AYcvpU/OjxEn01PregX5G2jcF
	5Ics+feBiL8sogLbXiDKj/RUG7vXVh0bPNjUFCIWrif9q1tnkeu9vxQfEWkEherN
	FLGP5A0wwQq/hYrkQufs4f1Um742NkgnDVyh2Cs9jG7JqlFMxtEtHPlJyRkg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796200693; x=1796287093; bh=RVRz2YHXB9fN5Mn60vq3WcN53az1Tti+lf4
	h8EAM8Jk=; b=QxwVIFQH5Noov58lF42CC4DJpXXWvAR6ncg9kvKMolGBsm0IXns
	4GA5DzNXbnXP8gw4X5qCfhsYGfeQJ0yF1SgyWXT+DT0AhKg9+KBdI9TDnTLn46/y
	EA5BlPccnJKlf6x9pDOcs2+o/bgtbgeI4TbF3BEg+PieB7TP4FYtMljvqkHqei30
	rgQ2SrCRSkCL9kmOlwikOze9z3ZtvUQ9zfHMPfOlOScaJvFPH5ydL14rLd4G8gXV
	qQAtGqWTdNxmhOWNxkssj+TdjpdnBFfzPukdBV952rUwP/zZ3qCrJjWGv9lZJgbj
	DFZeK6S+VWsa3KVV+kVMQ3eWYrGQ5yFMzcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796200693; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ykPz9SaJ2BKw6bWq0Sw04XEurdFuKoRv8LB0fXW6qwDaddS
	/8jWyb+JRKHtRmJZftR9Bdht4DJQ335ZLbgYah1NPKVkzVwgYa+QrsLK2qSz6BHd
	aEsGJDsuXaFfv80eiwU8pEE+17CMkSzWKSocSHZph4Xcut7FtAkF7RZX4bigsdrR
	dnKdbQ/Kj1YJKabbZWt7jN9/Y6rfOdKlOmaFgyx6kRE8qU/xw8dwXQ4P9/OGab0S
	U7OAV+JkTJfmfLWuQEc3H0nkeBk82fsIZ67y4d6bGx7I/5mmpEv4ju4L/jSuUhg3
	2RpU7klaRIkI37lK7Ij9lJLAombLLSDVJoWsUCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6A3cVDINv0X1JUHqY21QVtEZ0IQ/7nZQBx0gwzL2Ezc=:P2PZsdj3xDkPazUG8CdTwMomK9QdKUxihC19zrwSdZY=;
X-ME-Sender: <xms:9NgPa2Q7aDvttlZrwx72pCeDPGj5OK19MuG2NU82Dot81KT5Qwr9AA>
    <xme:9NgPaxzBgEGm33wVCpyxFNhkE7kM-Jb0zA0owENqPq2z2LgmyNprJyCTv3Db09NtH
    IIWAVW9Lzaz4FMDUoOw1MW2G3eOp0K4ekqX9SdSHpcfgQQsouYnAdTB>
X-ME-Received: <xmr:9NgPaxdXahN0IPMmzCORUSL6ze3RLtCk2yCzgajC9cJGzrCMatOqdQ>
X-ME-Proxy-Cause: dmFkZTFKBX1ukCQLKJo3eQStYP1Iunz0BZceg70k2VcoVbrSYSJI7oFh+VOb8IEAvaOjyO
    xPtiPzI0l6fLnfpqtV1UoD167LhemhXNnQU5hqcrnvO499rZxHOdSM+UGmMZYdqtZYOAAa
    couuYbz22aj/5+Uh22/qv+5DFmZNgI26rQ6tTBFexcBQh3081SgPRK45HVI3sFemFtRCUH
    MQCuDsy1SvwxSSkFwzqIAtozXmoQy612y00bAyLuQY/xyf9lWcVf+YGWAB/jCKPp05kRX/
    uDj49liDSR5OkEh8ThZgfw20S8RkmwchlhQpcHbGGd/f9sLkrj6oBjoUdUuHi08oe2xkdS
    NjoEmnl8LNLUpvwA9gm0TFjIFhk5GRPiYdAMTKoUow17TpT5Vkt/dt270CxOcst45w8q/d
    N10vubBAIZL6K+0lPzVeYT0EaaK1GfE7hoAZFhJ2KVsqmZ4cFALLw21olZud1VkUgzy8rd
    vXY3UXAn4P0MHJkh7NHyXlq49hB0mTGtiw5z7YtG3P0WtvvkBG2kO++77W+5Kk4Zw7FISv
    mgkNESUjDtC8fV1Ylc3WW9j7UemH/aiwYeLJhRbj430ynuA7d6Y6cbwZzKy1RpWfEZFLEn
    PIbq+U7fGZWJEMDjteC8Gm+wzHSIRCa2AkhYqSRgkS0tQP0NSew/z1xf/6bw
X-ME-Proxy: <xmx:9dgPa9IHlDFwvLoHa_0yFFgMGFpb70JVER_iE9eDPIvCXw0f7hF4Rg>
    <xmx:9dgPayF-bFYfJaORTADNGB22bRI9LN7StzCxg6uBr4pt6IhWVS2qTg>
    <xmx:9dgPa3pFh8dLTvxkLTNCLRqSdsIDLXA7nnOR5oa-EQA_7lXK86ja3g>
    <xmx:9dgPa7TjEDHfYTL1a5n53eviDp_VzOoYTvxbvHSken0VrVDwepfcLg>
    <xmx:9dgPa5rLEp5MqPu9E85CFeUnqqgtM4-CFR7MD1N580TAjaM3rXqy1f6f>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:38:12 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 75db3df1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:38:11 +0000 (UTC)
Date: Wed, 2 Dec 2026 09:38:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/6] packfile: rename lifecycle functions
Message-ID: <aw_Y8ckGo-P7M8K0@pks.im>
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
 <20261120-pks-packfile-global-statistics-v1-2-19beb83b145f@pks.im>
 <87cxrrsmou.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87cxrrsmou.fsf@dev.null.iotcl.com.invalid>

On Thu, Nov 26, 2026 at 03:16:01PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > The packfile subsystem is kind of the wild west when it comes to
> > function naming. None of the functions have proper subsystem prefixes
> > and the naming of `struct packed_git` feels like a relict from the past.
> 
> s/relict/relic/

Ah, true. In German it's "Relikt", so that's why I was confused here, I
guess.

Patrick
