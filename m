Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332204;
	b=uceq1v4+TsOcR4gF0s/uDI8aDNCX4c0eOCskX4E3kFo3r4A2A2m2lwiy+b+mPbL3ACuZ
	 WtHo5ZkwivrqgzP8sn/yFkIPODUXQs3qNwE1N3Pjm5thvjuZ1n1RvWSzKrkNKsSpHQ7NC
	 qcM8VX826MMfn72eU/tePTXfUXnA3oPcPvOKD09vajVzEbwC3rq9EJrJ3YkGlwHP7XyC9
	 MuLp5ymlini2MOred6uWUdriWiwJnTRL4qzJ4Lloz0l/jhFCoBE4DAfQtKF8eCHvWH3cv
	 B5G/NKLH83tLxGlGXVro8ATuZJF0Mg+IDRVRRAKXZNtW+lw1asmfx/vIgEzWRUAagbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332204;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FdhzttL2zg2kboGfv5Hs/l70E1wmFrKTUK12XeWTPhM=;
	b=ZzvE/dGrYjvKhLYphifTUSlS53dH10BHkKS26hELguQcGZoMLA8k1gMI6dvfCjd9/FRw
	 GvBZx+rGarIoaDSXZnW4AcWGhan/sqaO7/d9ZqcnALQO7zpEkHreYpPuIrdUYbQfOJmIF
	 C65+rou1j5lOm3myIh52wxDAgzYHSWDEX0KLjDy8T811/ky8zIreJD4nqwPO01Rxl6r5O
	 PPM2oXGewuRv1f8XsAX7yvzliLxh5NMA58FtRoseIMCGFH0L2kvFXQI3nUUb6XztjCjFn
	 HL5/hp+olKHWDOfzXF1YnkHIYauIPt7+uPH/xq+KlcDc1V0OxPGOnED2v7vzLnw0OSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GPDxStQp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="vC8SYQ2/";
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFFF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GPDxStQp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vC8SYQ2/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5A5211400036
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:56:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 05:56:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332203;
	 x=1797418603; bh=FdhzttL2zg2kboGfv5Hs/l70E1wmFrKTUK12XeWTPhM=; b=
	GPDxStQpAxCs9DagnAxI75i5iqdoA0TGvA2TGmz7uVW+y/y3qbkkML27KFUM+Zpz
	aG3vNXE9TZUN/EtgLDain6B3M7Fux2wDGRS23OyE+lpItIny511837cBP/6fx/j2
	BVxfDNJQPWenhZukngWBihYo705yaBUuFkMVxVriyJxiG26TUTuE3ScDsJwY/zTY
	vgnyPXmveDSGX4mMGCxnAOAFMul971YX/mXozeyG44NU7dFe0DGjLo6Opb9CrWfM
	T4gOOtM0bSNv9on2Dfe4MKTR9/tXos0Kfp5kvY41q0g0tzGqx3kF5O+DEIYsQxU5
	MfQgCdObGWW5RkiuU71jEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332203; x=
	1797418603; bh=FdhzttL2zg2kboGfv5Hs/l70E1wmFrKTUK12XeWTPhM=; b=v
	C8SYQ2/R4L5HUulPf+W4J7/Fq0Aax9fhJCbFwzVf6MfuS1x+h6fJZU9FiOXHPhlP
	kzXkbDdqE70ggwX3DrDUHPUJ7GWwZMHJ45tHUWHF0wC46IoFQWFSbMeZw8vKh9mF
	oiVJJSUhTMn4EY8Cac7y7gdtsGaJDJhtrM3p4kDbf9khT2s6bLYAwkwN+Swc+AtI
	UwoO0stA3BnDCfkAQmw/kg0G88xmFgfZ6DkHMO0KiMngHf64QvJpVPumbgD6JTSX
	D2w2N7ReHwK5tH+QES6+xp5JES/60VGLCO3xetG/Am5RybeGDs0HUebyvBhosE/z
	cP+0k7xeULLdHoIN/EBhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332203; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:F5e+gMn5he+FrJHySsGZjPYCkjbHiKCNWm8j9Uo98Md9FDs
	E22Dy4bxjdFBOuB8L1RNsu/gAm+/P+Tpxl214MRkQxJFhNuflGZvQ2C94y1L6WN8
	XV6aWm9eSipEJeB70sIy0k3ijjHfeKyWunYSppiYnZ/VXOiOhKxQqg0VZXAoPLcP
	UT8qBei72EisjEneaecWfkrEq5B8O9SATnolfaz1NMA56h18D5r5E910Sk4Ryymc
	Ag8BZ1dk/udkGGCCnvwlIvLMwFTiBmGIuDhiSk48mdmBqrNLxNUM2gVn5fcAQDU7
	i5+XWWVdhPmDArmwzUi0Z1uhG//LTQ4ZwQfa0NQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LqsEGswNP1viwrA/88llE5zMOCi/Lci9ocHC86RbKXk=:PnxA9fnRsvTE9TXzZSvIJfU4gG3HQyJQ2T+ta8qGsyc=;
X-ME-Sender: <xms:6xwha9Vc3aOp0cgZUhM7yZxGLjTVAi2G-eO436tERB5bKwQqHcpBvw>
    <xme:6xwha0fLMAwmQarEmHSFB2SQE885ltD_pfPUDjDzgV_SD3Bb3OpG3MpkKUz0vygCa
    QOtXKGwnxOJdpGfE-ox-5Vo_ePOhzsQ3n0-lig1AG2LxvGinF5MVA>
X-ME-Received: <xmr:6xwhaxvq7qHugqYaNsCOflBKxx4U12z1HsHN85Z6Ur7x2fNrzmiow5Cq1O9at9ylAoEoig>
X-ME-Proxy-Cause: dmFkZTE6DeLirNrA2pSKf9uv0orQetXyFS0cQKP6u0BDcESoHaxObMNXvyo3FM+d1ZX3By
    U5oRmasUdB1ib2NHrYf57uexSeGnQbuWC4OzjhukyDvrwdOwZ7HnJvilBfXr/E82YZUsHW
    k+SNSnWs0lV5T8d9tnf61eR2iWUI0B4j0WaIVxPLqCIDcfN/qn3vHbjRESt6dHEnNoF04J
    KwNc/X/iBLGXwCw1YJt2tmgRmtOMryHRWk8MVojJk0IKPYcNXSQRsm1Cw+1lWyGzy09YWC
    +f9dDHBBvU08mxngJpCG6phJhuZSDWlriTyV7ZAMalXcNwxRxjt26DEFnJbenYYzJnQTHX
    /nBSZL6eMUwT6mMZ39SqypGv5No1fn19kwpLwEPfNIVMvAdyxXg9ncUVu8yL4XCKovtU49
    xdluRFvbIeqpUdIu4mse20V2D2hAFQx7cj7qdCbbHwdE0GvhP7rZeENoMHQjP94Kb/LOZl
    9EGWerTz/KJmjL6hgnMZ7KgYyXTEpy6k5KaxtRb/K9b4LcnnmvDOVXhzIM9IjOa67L5dIX
    jH3iFMgZ+KKcg2afPIS0t/9La7ZTuLW2HphBhIDJfbLpzcrq0dwJ7iH54zpGesOflG4W/C
    guqPzXDRp7PiyhNvJDUmXCW+GcBGWFdtzt5/iOgYWd/Kn90FucIxFcq0b5cw
X-ME-Proxy: <xmx:6xwha78Zk1nyVDENqnx692BRMRGqvcYKasHHmTTydLdnxYTOebiAGg>
    <xmx:6xwha01N7d9VeWrePrRQOepgOOjEKWdHtmmhg-oszye6OxaGqAgDHw>
    <xmx:6xwha4BxdZhv3AGW1jWQJf66zqosOhSTkveQY7jJmveazsSA9uuF0Q>
    <xmx:6xwha4ebM2YphAxHO4SPAfJy19K30xtp8YHbWN4j_C8r69MVlG6BhQ>
    <xmx:6xwha7Fs9LEcu3NctNT85U4S8ZNIYe_Z4reJb8wvoRq5uNAA7JePLXG3>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 05:56:42 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7d6f1d84 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 10:56:40 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:56:35 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Philipp =?utf-8?B?TMO8dGpl?= <tech@philflow.io>, git@vger.kernel.org,
	Derrick Stolee <stolee@gmail.com>, Taylor Blau <me@ttaylorr.com>
Subject: Re: [PATCH] commit-graph: do not expire graphs after a failed write
Message-ID: <ayEc43-PkrX_rSzy@pks.im>
References: <20261211170654.2433303-1-tech@philflow.io>
 <xmqqld5r5uwi.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <xmqqld5r5uwi.fsf@gitster.g>

On Tue, Dec 15, 2026 at 08:01:33AM +0900, Junio C Hamano wrote:
> Philipp Lütje <tech@philflow.io> writes:
> > @@ -2732,9 +2740,15 @@ int write_commit_graph(struct odb_source *source,
> >  		free(ctx.commit_graph_filenames_before[i]);
> >  	free(ctx.commit_graph_filenames_before);
> >  
> > -	for (i = 0; i < ctx.num_commit_graphs_after; i++) {
> > -		free(ctx.commit_graph_filenames_after[i]);
> > -		free(ctx.commit_graph_hash_after[i]);
> > +	/*
> > +	 * Without --split, num_commit_graphs_after is 1 but the arrays are
> > +	 * never allocated; on success expire_commit_graphs() resets it to 0.
> > +	 */
> > +	if (ctx.commit_graph_filenames_after) {
> > +		for (i = 0; i < ctx.num_commit_graphs_after; i++) {
> > +			free(ctx.commit_graph_filenames_after[i]);
> > +			free(ctx.commit_graph_hash_after[i]);
> > +		}
> >  	}
> 
> In non-split mode, write_commit_graph() sets num_commit_graphs_after to
> 1 only to cause write_commit_graph_file() to write 0 base graphs into
> the file header.  Previously expire_commit_graphs() reset that count to
> 0, masking the fact that neither commit_graph_filenames_after[] nor
> commit_graph_hash_after[] is allocated.
> 
> Because split_graph_merge_strategy() always allocates both arrays
> together and nothing else does, using the null-ness of these arrays
> as the if() condition makes sense.
> 
> Having said all that, the in-flight topic ps/odb-pluggable-commit-graphs,
> specifically fab973a910 (commit-graph: derive layer info from the
> passed-in chain, 2026-12-09) at its tip, reshuffles the data structures
> quite a lot and commit_graph_filenames_before[] and _after[] arrays are
> all gone.  Do you want to review that series at
> 
>   https://lore.kernel.org/r/20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im/
> 
> to help usher it forward, and if you find the series reasonable, perhaps
> then rebuild this fix on top of the series?  I have a vague hunch that
> these three issues (i.e., feeding NULL to strcmp() leading to SEGV,
> premature deletion of live '.graph' layers (in split mode) or the chain
> (in non-split mode) on write failure, and dereferencing unallocated
> _after[] arrays in the cleanup leading to SEGV) may no longer exist
> there.

I was wondering the same. And indeed, the two added tests pass at the
tip of that series (puzzingly, t5318 even passes on master). And
unsurprisingly, it's d4ea64b1044 (commit-graph: derive layer info from
the passed-in chain, 2026-12-04) that makes the second test pass, as
well.

I'd be happy to also pick the test into the series and then add a
"Helped-by" tag to that patch. Would that work for you?

Thanks!

Patrick
