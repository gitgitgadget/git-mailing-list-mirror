Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244901;
	b=VV0eQVKnBT3u9EfqVYldxnBqPz/q5EMZWnviyJYVU6wO7q4/KLminKmI0p9MIZkVTm8A
	 p6ITs2dkddfNHWCZOc8NSMAPphxtq4NE9zEKEh2Nsut5KTteukcBP9SLLOQYeHN6c/uzZ
	 gJ5vfsFM7nUFIx5+p1y7owNMEvWheIJ03oj5B5sT0eMAWxUUSDqZ98qDmkZtquo4YgH6e
	 DMb0qPDV3Xv6pFInqGCqcMibZATTmKfvaYh9BwYQXBfx8krjcA0IcxCetTS7SZHO+uN3c
	 e/7jveN3M/YZDZMSn00kois+q/+6ojo4vnh3SayRdDQj0nrtbvXJ7A9Ff7/GDuaxaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244901;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1PoweZQ1cZfBeE24DkvjfpEGx+1Nth/cQo6l3YNGx6o=;
	b=hce3mwpz9varsDhajxou7Y28KQk04NSE7tIZNFI3B3tRJqIk0NHpf+yuKhzCmMI9dJrF
	 VCxhRp92C+7YYF+MClKU3FamrxN3oN2SfmIHtlAobJrhb3CeuYxJ5WkassstA0kfWsUc4
	 K9nksD9C9+Q3Glqem6oynycct+sP22cqf4jnNEzwsOOKnnQ+Y9/dJBusO/RL8efiNnFFe
	 bgvXwtPTBEgE2HMD0FbRvCJSyR++iMdKQKmkaqBWO9MDbWOEM2c9bTSWHBywDLmPSsoKi
	 jKb1hpjTC63qp6AvORDl/gmuaZQGZVLmTLcmUuPG0rBtL2mEEhhLwEYve7lw7COGHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=cZx+U6x9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c2Ym8HiT;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD29606A33C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD29606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=cZx+U6x9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c2Ym8HiT
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 28DB71400149
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:41:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 05:41:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797244900; x=1797331300; bh=1PoweZQ1cZ
	fBeE24DkvjfpEGx+1Nth/cQo6l3YNGx6o=; b=cZx+U6x9CK9K/ao84XGLQmiIm9
	q2uNmrOHt/LccacTJQNdnI0SNs74uS4QyWW+Vbj8opkXWur91O2moIG8OtyzaP+h
	xnEUaalUtzKn4x2yD6eAXhjFd23DY9zu137N8aAAactAIyUQLgtwyVbFa11aCim8
	ReA5O18wsXAOJ2pit+JDOxUYje8hoZT0NfNayr/yIRZ51oSSLAF3T4GWbQ0B8iw1
	2z8zKgzbJKdaDWrcOs0aLk2WBB4L6V9+hXUDd7rhmteXBpjQobwlDbP68B8iFkvp
	IFB+0CW6oRgZHMQmMcYII7hdxCW3b6GF1wsTuDUkkK3Wp6L919Iz4gd+aj9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797244900; x=1797331300; bh=1PoweZQ1cZfBeE24DkvjfpEGx+1Nth/cQo6
	l3YNGx6o=; b=c2Ym8HiTlxZmFqHluOnM9w/ztaPVNzEU2FuXyo57lhiicEHvhkr
	1L1RxVRkbb+KtxUlpGSTyOLJkxjirKFaANXcTSh/KzZuXgPN/4Gz/5JM5Eo4KQMM
	a345t2kzgZl1hZR80a++zrYQapthG0dO5MxBdWkhW0KPgZlWqj7Bm2gWWgDO687T
	Sp5/VKrbXGBHvvrXOwAw7MGg+XSGeht2UKmUaq7GbtHiEDE2R96HQQiWspDtky63
	HqKhAeDrZ2kM5E4kBNm7h/QRNyyS2emFwo+bCGcu8MsdEocADn1eBO6EUGPpMSHf
	R3gqdsL9GCRHD+pn9udGaPWEqS2BjmTvPcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797244900; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:d9fOvBdgu2R5sjqlFgysdcCAfmV1Hda/kKyPF3EyPqqsTNm
	QHZxChw+3Ii9bt/36rk0pkII6uicvmtyJeg8pdX8Doiy/YXnCFrsuMlS16JtAji2
	85lZFr5p6NRa+VF9jpVTkddOgZzPnZDxszC5cA8KUPt+H3mOW0ru28xb1hqwSGqZ
	xstNDFkxaTPgz9QUqUdArDfG6mJHlbL0VcbeCF5yLB2qYJgLGx3tLtZE5v5PJR1l
	bgzWzy3Rcj6hqeGCodNOKUtObpDBtPhwNlClgeHKHANpHAKLFjh8SBXZr2LkXeGz
	w3JcteIlL0301ess/zLneJfQ55rPsNQU03WaImA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KkkG3j1Qt+GZvwScBfUrT07G6BawGkRVNEcCBo801zM=:QT28+3MaWOmV5e36AcB4aKMcKDsMOxsD1Hj2dgQGp4g=;
X-ME-Sender: <xms:5Mcfa-HfLtLzcfbYvsLkRNZpZXjrDh2sSms29e85Me-EEk46AbQVEA>
    <xme:5Mcfa1UYGfU1YCROjxBE_9ln4DXqwYLDXG7Wu7Z7opThhBxNzEGDq-WaI5qiaTXVF
    o66XJ7cMOd17JTf9Sv1EiSvmpQXvdmFP1Lp1ZBKRo9Zv3yc6zr6>
X-ME-Received: <xmr:5Mcfa1ywMECrEfqQ4UvIgDXYPFJVygqIUJfwI2uCAnYw3JS2nISYhQ>
X-ME-Proxy-Cause: dmFkZTGYhgJ2YG4UHRYKwi7SWd7nm7/XbDfRo9RFRgVInyimIanE5ZGfg+cUnWbNA5O9fg
    OREMa8okjFFo7dfVML2GbtUjn1O3AnQlVuW+z6HgBFSkGG0Bwm+WgBV0xgqyD/zVc0uOAn
    vB6GAO23bUjR/HXjkYIz3VFUMjazR4MZn+MYJE4SVVx+pouFPmX1i0jssr0OE7ygwr/hLK
    65W+22jfCJF8ifU9j/rLELLOhb04Dfg73eTcN1Kx+gpug58YJf+8KM8seWDyafcLPmCLWY
    2za1in4WpZo3eZvRHuACUYmkohBwgmgp0xgEpDefhf/Y2qolPEYQkxK4/vIaJJuFM21Zlq
    dkFLYs7bEElcjCchUmDOEJmDnJemkju5h1rrp9cxBqx708VjWLaHOesx+WKCEJo8amecxh
    r3k264OXTaQte8XKkNqahvZsFzBlhgUqqTHF7kh0y5L+DNSNAPCKoedCfiRZ/QdWKTmGHe
    i5vD5qHGv0whWXwjdByMJXVKKSVx+1b+mYGpEgFtv0LUWJOfVC89HVWRMw36dbHagQSCY2
    CWV+PxeaJRbeTif/XX6zS1G1thaGd/keanaqAWPhOUbGPzyaOPcVREKeA5R2aYNIt8vBDh
    /E7UhgkORU/LjDUAdiesjAFIZZZ0Hougo/cqGOOiqeyrjaMnKp23ZFhgINtg
X-ME-Proxy: <xmx:5McfazMI2JdTHQKTthlauPcXZw9MisZVmBQXoiH3QgHtEz1lnP-5Vw>
    <xmx:5Mcfa27NI3G17TiHpxCG-VskMAbWQfUtD1l9nYbZpqQOsWw9rvwFdQ>
    <xmx:5Mcfa0M3z7lCQD2lQghgJMiKHpr3tpLT81G6PtgwxRvdTaaOb2VOtA>
    <xmx:5Mcfa0lsOTCm70sh81n-2AEc0GJRJCv_OniFab6-rU62C2b740LhPQ>
    <xmx:5Mcfa5dyvga8gbu8rDJU152Rq18KkaUU2tILZX4L_IYRmgFPGjOtuu8Y>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:41:39 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0d776c06 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:41:38 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:41:33 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 6/8] odb: rename "incremental" optimization strategy
Message-ID: <ax_H3R0HPhVra0MZ@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-6-155ec19bdbae@pks.im>
 <87pkv7rg20.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87pkv7rg20.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 04:29:59PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > The "incremental" strategy that can be passed to `odb_optimize()` is
> > essentially the algorithm used by the old and venerable git-gc(1): we
> > pack loose objects into packfiles, and eventually do an all-into-one
> > repack when we have accumulated too many packfiles. The name for this
> > strategy is misleading in multiple ways though:
> >
> >   - There isn't really anything incremental about this strategy, as we
> >     perform full repacks very often.
> >
> >   - The strategy is used by the "gc" task of git-maintenance(1), but
> >     there isn't really anything indicating that.
> >
> >   - Even more confusingly, the "incremental-repack" task of
> >     git-maintenance(1) does _not_ use this strategy at all but instead
> >     uses an entirely different strategy.
> >
> > So overall, the status quo is very confusing.
> >
> > Rename the strategy to "gc" to create the connection to git-gc(1) and to
> > disambiguate it from the "incremental-repack" task. This is purely a
> > code refactoring, the change does not have any user-facing consequences.
> 
> I was a little bit confused because you're saying 'rename "incremental"
> strategy' and 'no any user-facing consequences' because you're not
> mentioning in the commit message you're talking about the enum. Or it
> would have helped if you would have spelled INCREMENTAL and GC in full
> caps.

Fair, will adapt.

Patrick
