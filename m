Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794883;
	b=C4jl5LVQBsXEIGxhTywxUgD3E5e7G7u7XmQsS9II66v8BAikkMZ/GAP5pVq5pYdAhVV4
	 vS3kCM9wJ4A6bSjJ5/lXsae5yRr1Gb7J587enkr5yNLvpubqHDLVMcD4MCArmze1fv9ro
	 D9Af3dY+xV34bOjdt/BiDRrwbTXRHGOxf8RjjAv6xLJlj7td0V9VdElg90qharGq5lAyw
	 1QThW3GomqcIgE2T7gL9ulEYY2UjQvhYmxfr7UlaexbVRpQtD1hRGnw6HPflUYsjqXIGJ
	 k2Dqw1v9xP+/XQ6HInspYzsDOXlanRvOmk0ceQYYBE2d4Ztg/0KGeZxi8ezCU3L7WQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Uo3QqQrGrqFoBTdkH02/7fnuG33Z81mtd2gKKBHvsIQ=;
	b=Zm8TFQs3ughal5tlDT0vMd0q8jl2fKKRGe4mQ2lQMtiZsUabstgeAHgQh0LECNeY4S/3
	 sDBrkrjSuumDRE26dtbYoE0tBtWLb5GAHcVcui/O3qx9i6/55YvIfwFxYClQOUPo/H44p
	 SDfr7qnv0hkOLi2FX8QkfYd/YAcQuGmNjj+L55w+qQ+5krnuXCPjR8QPDw7aHzwPxvDl5
	 exYECqamb38eB0k9p3OtyjHqExhffgzo3uczpN/vvBMdTms5EbBM8Z7Ry0uhr4rWskerU
	 EfSNEvKm2gjro7vuTr5oDVija/MdUc0ja3Yv5Q5ouOGU1yH5+Se3F8lefjZbjS1dGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sU+cXI95;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OvFME6Zj;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F8606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 05:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sU+cXI95;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OvFME6Zj
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id E4DEBEC01A2
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:41:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 00:41:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796794881; x=1796881281; bh=Uo3QqQrGrq
	FoBTdkH02/7fnuG33Z81mtd2gKKBHvsIQ=; b=sU+cXI95KDz0lssGrsW1n3YZiX
	Kz2BjsFpNPV/HGI9ctLv7J6iuDumEKxmOVL8MIYuK8PbNx2bCCpRuKDwF2/Djzy2
	Y7oCIikrZoAFYbjlwDiPSuTKuIJcZBcpsZyDZD3mHUi5ESfk7vsS2fwTiA6Dd8ha
	xhGO4t4yGYOewe4eMvehi8KEC/XmWItF0EFku74Y8W3Lu3X3g0lG60Ifkp65hIRo
	hsuj83Y49R3jU+rEjVrdYXxhhvrRO5ecgjZ8RXscDRW/Ob1woQSHCEkuULq5ZuyX
	lFnnT+Ldafpd5D1v5GsOXiGbEqlqjGhzuUduOXeGAbsGdiq/WF0mXXxCzb5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796794881; x=1796881281; bh=Uo3QqQrGrqFoBTdkH02/7fnuG33Z81mtd2g
	KKBHvsIQ=; b=OvFME6ZjT2NGVRdmLJCw+XgkeXyQo0aRPK0b8VBXLHuiIE6qsuw
	l3pcy4STO3jyXgI25umwVJr2VxLLven/D4wdWliwRS05SqFKNZUcWALbY0wcT3Zs
	24eUlYFmpO5gx1QSOAh9Bg9frCzwbH5QbRm4EnTSt/498ABpZALLUfgKDhBwcRMy
	VgbyyskfQF+IYLJs2Qt26dps6i2xoALnMm4fyKd3UFXQOn6Beh7G/sGA0O69Q7hH
	SlxYFxc166HxhDsYEBCt/HIfNzOn5XCwuzMMCcCdNMOFo4Pv3m6AyMGXWq2zLE7l
	1cCmXWNlipz89+xP7AwwgFkXwJobrC3jXkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796794881; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fGl0xkwPmZ8at5CL5qY/IT1ljSHvQkgcAm8hCFRGTo2F7pw
	XH8GOdX9XMKq0xTR+uxssUQ0JQRIM1jd/08cPR3TNZKJCBpamMIQTlVmOJtFAFpE
	YjARijOydmYCs28Ra/VYYrSxefiZFGC6RafNQmFNA0qMfDBYwl31ajFmt7yL7wL2
	ZZquJMzcUJayg6gtgjSwTTsABbm2Tkip3ht4keBfaehkQgGC9A7F32+wZ2H6Sqi/
	KJhmXv2/uLJygI5OJlA+FHYTFRDIZEsu/Fwn6cWz2MIKypF7JcVn1D0Lpzc0eGZw
	woUK703xYemq6ucZrln3Li2tSzdjDz2Nl7ZlfAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FWtZloqhdmZsUkD6K1zPdb/+kyU6pXk6KP7QCvndhe8=:lCe8IZ7wInlOvOI305MG2OG1ZBDgz8Vgujho8OQnEOA=;
X-ME-Sender: <xms:AeoYa2OuEXO0SIcMfgrUFnHJR4ZhW_dSyiyzcbrWTq-cgCvMRnAZWw>
    <xme:AeoYa8YpSjCjabOwSw4tn4upcKeV-JPW_wfRnKMY3rJpP7DqYfW79JVwmcuoFCDIR
    WTPfYfuOshPoEZDa9UREujw9YHfgjzAJ6gj826jGapcBe25m4FNgQ>
X-ME-Received: <xmr:AeoYa6q1IZw2bWlrhOcdJMlNDLC7FEtEfvoen1Ck27kXGFYhJ5qziKyIr_dQOkX7p0WCAI74zrZbYst-_xZlMJB-U3HwhOp1f50a>
X-ME-Proxy-Cause: dmFkZTFm/5EOKx3uDraRHHiqaAYA7zOVEC+dZh8e4QFbnjRVSVyhSYvGgilRtr9lQvp0gi
    +VM9Z3ucdkQtdzvd5HyjngUF/pOnFbwfSZ6qIuIlmTNjQfRuWNaivgst7Lsdc2xGSEErKv
    rMIzaAlHtQAZ++9AIA7LH6lbEEIqYojsMLyMM91BOm74gcvzQECkoUW/bmnvKZd+C5g5yI
    jyWmZJ8Z0JQeLJIxyVOD3nAbzf8zeG1CRIR8I4WT1jBmTNCUG1PS/a7tv9ZpYAyKYZaUTj
    zmUXBroeHo9JEkhijLqQhrgHJC6V2qxJqj6j4nlg6hWhE2iIGH6+v1gfflWQBxMpHd2hQY
    UPtfWwvJ+P0aCpzBYHOS8YwWhmPRQ60I6OdjNHEaOX372+Tu217vDYBNpuK5wJecQO/56M
    yrE1PlOMbqrJgHZDoEl2G+sAr0SdfdONyRKTLaswh41TKvEOrD7rAlsKo2GxqwsFzAAD5j
    zKcDYQnkvwf2yb7SyMe8GnQSbGlDccmrXT88ucSSpGJmsXBsIrZEpJ8lEabWnJysjGV6po
    VSDaHiCqKaOuPF/Gb6ZAnVEMDBwqmMmF7Qlxsorf9qkzSq3iEXg0CNJs7PUQzEypDifDYV
    j/qVUdaP3gJttiZD4J2yBaFwLfAYh0jHP+aI5FngK9v9UbxChdJCkNj3dusA
X-ME-Proxy: <xmx:AeoYawaZE5FNPfbW0auutjmZTV2jTLQVYNTmA8hMcka8iw3IGdXbLw>
    <xmx:AeoYayQHvRD4phu4HDHMke6bSWnVLlHeg-h7bISrYrqo3wIDU2JrWA>
    <xmx:AeoYa37jp8weYv-yf7M_4FWdM1PtKq-hF3shjjsu06-Vgk3sE7b-qA>
    <xmx:AeoYa3wa2mNTaOxju7qRRFS_fCKXxwRgXwagl3dE6M0f8p8ke3uiXA>
    <xmx:AeoYa8CvR1qt03EQISAEQUO8RrhHH1ktU2qFJ38ibSjc8gMHuMgFVZaA>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 00:41:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
In-Reply-To: <20261207185818.55404-1-ocampeau@proton.me> (ocampeau@proton.me's
	message of "Mon, 07 Dec 2026 18:58:23 +0000")
References: <20261207185818.55404-1-ocampeau@proton.me>
Date: Wed, 09 Dec 2026 14:41:20 +0900
Message-ID: <xmqq1p7rui2n.fsf@gitster.g>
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

ocampeau <ocampeau@proton.me> writes:

> git-receive-pack(1) runs the `receive-report` hook only when the
> client requests a status report. The hook runs after reference
> updates have been applied, so it can observe the push outcome and
> adjust the report before it is sent to the client. When the client
> doesn't request a report, however, the hook is skipped and cannot
> observe that push. This is problematic for hooks that need to act
> on every push regardless of whether the client is interested in its
> result.

This sounds like a typical "I am running a hosting site and I want to
abuse existing hooks for my statistics or whatever purposes" feature.

> Always run the hook after reference updates, regardless of whether the
> client requested a status report. If no report was requested, the output
> is discarded.

Oh, how wasteful and selfish ;-).

A separate and new hook would not negatively affect folks who want to
push with '--quiet' because they want to skip the overhead of invoking
the receive-report hook and having to wait for its completion.  If the
"always record what the push did" process is heavyweight, instead of
having everybody wait, you might consider backgrounding it, but I assume
that the hook writers can do the backgrounding themselves.

If you really have to change when and how the receive-report hook is
called, the server operators may thank you if you give their hook a way
to tell if it is invoked even if the caller does not need the result
(i.e., 'push --quiet'), so that they can avoid the cost of generating a
full report, yet still record what the push did.
