Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289689;
	b=HpQyApDR2yKGXmmWqUS6R9+w6vrBzjvY4x1HE9XMSuV/xg2aReJ+7DWIgzsuVtTxVMq/
	 oSbMm/2DsUsCFDgNLrXBRUj51RKVdI0Dz1nQE+DeYFuPVQ1fOugRdX6rCjNmy1aFdmOkI
	 7uBetKkGl1dWW7zFdNtd+iAIGd970+KonzMzzmFjoj9K0oiKrRuBDr0eyort04hSHxGzD
	 jI/NugoFeWnAzAo+nChlGTk8Ibb72Gy+l9AC74Aldaup8hNfPfwLOpEIidRPggS1IrTPg
	 6wMI/F0G8X9B72MauOgr1vOYkjvwZqxwVaWvJumwY3FwmjyKrgAWcF4YglUsWIk0nTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289689;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=223vSF60jxGdprqYn9oNMrxqxzfzokKQ/YX4id9GBHU=;
	b=B7qVFybHbeuynqNnnwtX0a4QwH26ncOiRE/MPZdnBV7NexikO6XIvwnuA9Q8Dbs1HV7E
	 Qg8mXxEThDtMGzZ1sNWCPnc4FUw38t8P/facyYXJ4jsDOahOg3ePl9PbDAWHQHQpRf267
	 rZf0Y4r0bAZZgw7yqGmURVw8BWvlberEqfGPeL6Twg9C4DVDK9PRygc9udgsGSI5zVBGX
	 Mo4Z5CXINwjxM2BrDg5lwT4HW0+b6uW6JOwdcGvgqLkcZj+p9W+VUvFcROso6UYk+Ovmg
	 KIn9L5dvSboKMztH4biAFxFHK9aOsnaLqTqjDx/+JA+PGK5q9yIrpfqLl1PrNNjsVqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=h9dqsvVP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mtO4A+p2;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50160606A334
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 09:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50160606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=h9dqsvVP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mtO4A+p2
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7B9577A0260
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 04:21:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 03 Dec 2026 04:21:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796289687; x=1796376087; bh=223vSF60jx
	GdprqYn9oNMrxqxzfzokKQ/YX4id9GBHU=; b=h9dqsvVPua/GlHLyK6AtYhc5uq
	Kf/UMPZRDZ4CxcMzrPf/Z3q53T4CNY4wai6u2qd2S59RoI+X0wUVRue8izsWhPEx
	Mu40kzNcB/VTgcQ3YvQRA4yEWGAGGSOCf3dyPmtzfbH9KfFwiFocphaEWwh/mb7D
	r2LpZDddxlEGI0H2W1NcGt6mCan1xT/pFB0Pu4taxq2Abx/jD8XACQiXrdP66yrt
	Lx77T+Q4AKQKwpyZxkbeNxBbTB3A+eBfvDZws4irULLBHgMTgYVhaXWS6vVeGVqM
	n9oSMpFcPw04knRIUEB7VYK1CVixYqUlYIk0rERmTdaN47RLTkjDatj+fYeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796289687; x=1796376087; bh=223vSF60jxGdprqYn9oNMrxqxzfzokKQ/YX
	4id9GBHU=; b=mtO4A+p258khrwf7IUNmrQJjwhxZDxezCWCMEw3Y4RjwZL38D9I
	QTudxZigeRKbB+RicJb8/+y1Qr+Oalvhn6E3NffrWf+soE7ovGIYPcZz6pqIYRBV
	VvLO+ucYeTZhsxA/IKHUT3daWrlWGsgqYboqUMqVCVKRiSokHFpMAZGykPTeCYwg
	omN0mIrhwHjc8kX1WzwkrGO4QByPElU+0vkZyJFvJiK1EUohV9VqxS/oqooX5D6O
	jdmBWfL0XfAqvNkEshY9OICOsECH4+xHqv/p4k5R/uk9vTxyA8VHI4fo9a5EtMQJ
	OjXFCZvl2ytZRVUJjHquuzNNdFQ+Yxdzk2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796289687; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LhUYvIlyHRHUiormBIX+7jTbe86etvc3+rnqKJYykYwmfyd
	K+IkYqpetZ2YKZorc7kXsEJiUrAdl6BTXQFV7W8drzkjub9aAdu7eZ7Ymdc8doG0
	GeWvdhdQfAOHSdBiuFWs3sM45CwTiH16YzHVN3pw6NuDn9gH9vn3vSwoPvgYkozf
	FVya2REgzECUqJtMcC132Mbbv5VEqNCO9H5klv8YerUMFGVOwbSHeyF91VpJjl82
	M7PZHGojWIOvQHt+pWWnAz8JCUk4oy8u+obgNpagNz7oQq59drB5tNocyuUCqHhD
	3Ya2rJczf/TDRCD0ZdeIEAnOKf69iFOH6Bg1U0g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:S3re0ZKW81GLQo47PPCNvowV3LYsTAH9KmdpysW+MTg=:+MvL7ptoE/nntlNx/+wQgF3dAFJUG2s9y2txIHwWE/4=;
X-ME-Sender: <xms:lzQRa1_nZN94-vN51aQKExGEv6QtaB4oqjrwp8ipngse_YZ5uHMx2g>
    <xme:lzQRawuemNa0Aj55paSg_WFvExCsMBWpl0-eV8tGFzrRXvA9_5muhjXupu_aTxpLp
    DOadE4EI6AwCuXE8fNw_V2u4zDCLrBwNnL-IfyTJyagQypPyx7QeYs>
X-ME-Received: <xmr:lzQRa4A6ByebfjpJOQnNXfitfWrKhYYSFxFoztfMpmFHkQ_oLnu8aw>
X-ME-Proxy-Cause: dmFkZTFQKdpsJMBQNOKAQd+808j9zyEzpT6EG8+xEq/y0aCaC48LN6SVZDfIpsBcNpZZhn
    KsIVTQ+bPQj0IVBQKh/+ex3AVQuiXYE+RC/kIhUdcEH1rbvxggrqS7wlw3XqUBdRYgnwPh
    rBeW1Ph5dfwwu3F1E4yx7bEq1BJC8DaDb9/aT+Rbjud6AIDnB14aaGk6wPo3FX7J/tlNHY
    bZGjRN+UlmQ6l855PfDD/jeJgZEaENw1jxRZvNAlJE9IC6eZOoKtCunog0bMr22CFnPAwE
    SzSfUPeMq4Ru/stdP7kLHir9FTQ1+6JwGTIpWiqQLjKJdkhgFlDYjmt60XFiK0vqNL2KbP
    J9fgQ+eKltJF5uyE4XfirSzIoqz0bPOzvZOi8Tdkn2+0wd7nY8cR5Nc2Bb9BTg2hY8IzlA
    uYZj0AtAAPErLuCQkmaWxu9B1iPGn2JgN2MUl/D6kzOnEGJ5bTuUURjOZ9IG5uyITVqnB1
    Cb0i4Y0NeXchH9QvZbqfiANr4o3tScZpO4YQya50sBRRbW+br5njBpk8BZirXzzjZMfm2P
    8jRu0qUqeEcD3npvBw9vbFSwfUchW9PAhDKC3xAzwYCmzzUJ8SwsQzS4qH87nJiAW34UXT
    j6d7DR5aejxBy7oXxg3fyRw2wHojw3LiJMHdiPwukTkigpr1iorLtnHNOAiQ
X-ME-Proxy: <xmx:lzQRa4X2wuMgJjpXSCaoNC3kUBs8plYN6hrUEiIo9cuT1oFD4ONNLw>
    <xmx:lzQRa2CqW2nVcV8a_jwRvgzwYGej8nB_3aJS9Wn7jJV1g_hYimMTeQ>
    <xmx:lzQRa78YMNa8O2tGNNzD6x5q0E9csvHrua60olBsVlmijg5eQebTEw>
    <xmx:lzQRa9E2tWKSYAVkpjzgxpXuqubiT0Xjp638zhDsTvS7stnuRdVg2Q>
    <xmx:lzQRa6xgvZxNYgTh3q4Jd5K9ptawD6KaZPxUBFo6DKUNZbWmmHifCo5G>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 04:21:26 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ae28b61a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 3 Dec 2026 09:21:25 +0000 (UTC)
Date: Thu, 3 Dec 2026 10:21:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Laveesh Bansal <laveeshb@laveeshbansal.com>
Subject: Re: [GSoC PATCH v4] fsck: report the number of objects in the
 connectivity message
Message-ID: <axE0kcdCmbt7WM9w@pks.im>
References: <20261020102134.42151-1-aniketgupta3001@gmail.com>
 <20261129100214.46634-1-aniketgupta3001@gmail.com>
 <20261130123613.75255-1-aniketgupta3001@gmail.com>
 <20261202200909.38901-1-aniketgupta3001@gmail.com>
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
In-Reply-To: <20261202200909.38901-1-aniketgupta3001@gmail.com>

On Thu, Dec 03, 2026 at 01:39:09AM +0530, Aniket Gupta wrote:
> Changes in v4:
> 
>  - Move the assignment of max down to the loop that uses it (Patrick).
>  - Rename get_object_count() to get_parsed_object_count() and mention in
>    comment that objects that were only referenced are counted too
>    (Patrick).

I think this version is close enough by now. Thanks!

Patrick
