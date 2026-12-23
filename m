Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036702;
	b=1Vx+H0zACoMUldfdvqJ6GKim9r0rp9c0mJMPYIR3bIC2A4TAWS2DmwNXsR/TEPySbjtz
	 33AeXn+lQcOS7WdOvylrgkKVKAm09JC4l756tKuXVH85BW4SjENI7afuSKZKBTsi38Hag
	 8qIjBs0hp2KFJn3YNB+eWVXN0UbGgL/5AFpu3BXMXcsrQ+EzwraJjE5aFKYkLPZtG1YaM
	 +6TERKRzocvgI6LWFuqrPUnZCvVtBxGCjM4zLjKyc7HfzVdwSp6VgWrAK8Ovt7Al22Gu1
	 qbHGqYgUiIlTuIQs+p7w5i4PcjR+YdpoYs/sZ5vgSx8RFVeS1cqkqUACyz2dBn1Ziaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0huLJw23VmXvDswjHR6inG44Ap3e0w7Km/TJ9643J0w=;
	b=aReUKxLT39rdFwyIBOaak6jugWNV0BMg6EuVp0LlLpOV7mSK37l1/LF6zrp4uak8UIeJ
	 I9ippLfTM/FaeixNciKvzqcAJwf2QtwRYkyDQramGpDzzdAPNOrwa8FU0AT1GYQQteyS5
	 v9FlFLfmX95gKG3xCnSqltPxt+Ec2IdwBvRun5s77TiWhgnS1tlm/UoXuRg4XH9CM0Gg8
	 XrsFrbN+biu3C2ltKEgzeGrj91o7lJ97G//sNsfsCDiFuetKFJ7CfRo3PG9TpsPMw4PWW
	 sVwCZsy45gKshB7nz0X/zhnIiYpEbhTTjO4j/UMxm+4LxCKY+v2koI0OXSr/M6K/hIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="M+iq7il/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wKRiVBP2;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769D2606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=M+iq7il/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wKRiVBP2
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9E2481400021
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-08.internal (MEProxy); Wed, 23 Dec 2026 09:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798036701; x=1798123101; bh=0huLJw23Vm
	XvDswjHR6inG44Ap3e0w7Km/TJ9643J0w=; b=M+iq7il/aO8RzNKkE+H+yfclqk
	SOmM9/nbcAVJQiQz0ja4OIHmD8Mt2gn+3pyZu08zHp4J8GSYZowXeZ+1qdO409C/
	f4FmF4tVHMjqlKHnt1u7i6Ps64S7Lt6utj0TWyIhdYA1UFSMdznaodEI6w/6lAyp
	ApiNFPbIgSGR++bKbgk0dUyuyvLys9nZe1AyGoqcTWAHPCdjjsH831xSEphnXbYO
	b06lWx5BNrzN0MtInsD3S2fPhgdmW+ezncRdkYAomGnzyyaeKLCfoFEJG6GLF3DI
	tl9IWp8FYojaLBip8oc8Dvgpu6Xw8RIWRanek3CXz/S/BKe3HiZT2lsgRElw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798036701; x=1798123101; bh=0huLJw23VmXvDswjHR6inG44Ap3e0w7Km/T
	J9643J0w=; b=wKRiVBP2SMY8N8Wgt0G28x/Nk7kKHAKCp3TQg1aQrq+W3NrrklM
	xdFqai4FMgvdL9bnUT64l4v61K7v54ZbbjMt2E0qMz2q7jDIXyyoojPieitaH9W3
	YU5r5tmzgmHkYzOOONDFbmzV0SSOOZg+IfZXOsvZvy9bCeDe8sv4AdwfK9/+a6Pd
	xSOn2n50GZENcP7aeCnVYyHL50bk2eFlJud7OS2D9IAuHm6kN5+LlGxp7Esqt41k
	R53kciuckh6nO68nd+UnVdG2vTGX1+23xOxiIm4Ym/YxOI0HIGN8CyhxqTsoM1td
	G7JcA791QO0a5zqovz23ueLcgrbxMo+4TdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798036701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:l+Zb17hbcqzMJlgiZ/3TvFsJcL7uXf8xNE+yq7to1X8GZLA
	NdkwlffzseQpWbx7K4eCzwwk0GZ4QOGcT++phOFRBl6R3DAXwNv2KkINnCKdy5gx
	h+k5Gpv1DVwaY1b4/HOs9xle9+eZaKBugBUAP2vss4Cg+NGtqg+j1x6WXZ43dnFj
	8HEjE31NDmc5DC3POOhIGYpr47HefkS+UjpKJm5BXIz5mYwsFIMhjpu1wQiA1u/f
	73P6KRDQb8CdtBj4ZmJ5JDf7WfYWSSmTimlj1MoIhYxj70N4NejrWAtikP64G2wB
	4DwBMTWfk0mAeIP3hXOcGHR8dLIECChUs7xOlRQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:km6SvOKXiU2Fw8IdMqRXiJDwHELDJWKFpujpapIaLpQ=:J3AZ0fNy9RnJZB+jhzHmkpjyaI4qCAt8krV8ZaLOS/s=;
X-ME-Sender: <xms:3dwra5l1cJwOhVnwWrxAVB_8RL6MpD12uNU5QMBEfLajYaKeIU5kng>
    <xme:3dwra4jJBrShUs3jFWEHJmR9oecf2WgmZv9i6tBZo6Z7pCVkE_uixS_0Q1flgJv-K
    HU8zUoFjc00-VSQ7Gj2HMCY0yH_dqnKlMJKp2KFVC1MHqkt6hmVC28>
X-ME-Received: <xmr:3dwra5dZF8KWNAv-FlLyPBPMTPahBE9fCswdHDTy2MqqaiB2BQucjVjlrZGEGI2aNKPW5Va8pKYCFmcEW0nbWNlc2bjfcf8Grg>
X-ME-Proxy-Cause: dmFkZTE4wtFQz7saoEo5dbB04ZyVpKTR2b9C1z2Z7wGRT89eGhNKDqF5xncOeeR9vcDFAA
    1p1LLsHvboG03QATdveodguXujU+153lNScnIxCgREH0XjveAFa/ClTqqpCTktF3gSHAQT
    F8ENy/AjcPjs6qo+0/dGtn3S7NNq/WXAIdBWpw9YygUb40MDYfO/Ft8+qH6EPr+W0bjtkl
    kCu42by/9XCnt3Ako0rsD2kqa7Oe0q9KZtS49YodzGU3/GhnnuHuun965X3cc+Py7wSL17
    V0NXlXxFJSBHv/PhkiyO/u0SJRHo8QWA/VC5/SK9iq7tiCWseOldruvjrynFdVKT9VQ8iG
    cL+FKMWcr2E8zNznKWDGBlP3JzkpbtjHETS1juZBwV75VEPRrKBSaVGOAnyxoVlAbnkJzL
    qHNhnlkjb1ayJyZNDL/N/o40bpkVEIB0t6Ewi55jC0HEStSRvFfJllrKQSu2B0eJ1g6xhx
    r5jtz/WNDQJuwzZPNhkok/sTqwy5bnrKDa6Zugjxbhnq9z3nYMdNJNK7paJ2DCNcyALLRd
    jUIEQu1KCjmoKaCOOpe7FbVtEQqe88Jc/4u7rxQ9HZudaRyt9DbWxnwhpJ0HBAzIHkGTod
    Imq6Izx5+qnKt9PLIL70R9Pk1Yb+F7NnKfHXKmYwjeYVMSjCH8Yv10fNebow
X-ME-Proxy: <xmx:3dwrawg_kAuXUfbfpYL50yyLjDBNo00f7jGz-C78SmMvVF7vj7s2WA>
    <xmx:3dwra5zV4fZRsDV7dhVtQz4Z3F_icIos4BF4xuy-ZlnZwGU5Sc3r2w>
    <xmx:3dwra0M6EsfrvovQCXbrFFe03qURro03TOhxKGT7UGqkzWGypHWNSA>
    <xmx:3dwrayV35wBQlrmRrn3dBlPXqcDmfaUHbnfGcdTVAAJuD8U5o8NXJg>
    <xmx:3dwrawh5ffecj9HsvlmaJo2GgF0qJzkDvgY6GEVz13_q69Vj3oCVe9QE>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 09:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Philipp =?utf-8?Q?L=C3=BCtje?= <tech@philflow.io>,  git@vger.kernel.org,
  Derrick Stolee
 <stolee@gmail.com>,  Taylor Blau <me@ttaylorr.com>
Subject: Re: [PATCH] commit-graph: do not expire graphs after a failed write
In-Reply-To: <ayEc43-PkrX_rSzy@pks.im> (Patrick Steinhardt's message of "Tue,
	15 Dec 2026 11:56:35 +0100")
References: <20261211170654.2433303-1-tech@philflow.io>
	<xmqqld5r5uwi.fsf@gitster.g> <ayEc43-PkrX_rSzy@pks.im>
Date: Wed, 23 Dec 2026 23:38:19 +0900
Message-ID: <xmqqv74kawpw.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> I was wondering the same. And indeed, the two added tests pass at the
> tip of that series (puzzingly, t5318 even passes on master). And
> unsurprisingly, it's d4ea64b1044 (commit-graph: derive layer info from
> the passed-in chain, 2026-12-04) that makes the second test pass, as
> well.
>
> I'd be happy to also pick the test into the series and then add a
> "Helped-by" tag to that patch. Would that work for you?

Sounds like a plan to me.  Thanks.
