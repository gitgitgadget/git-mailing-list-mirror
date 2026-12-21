Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841956;
	b=OAm/1FvkcEPiNk/VVV1A7fufAqsWeP47Snb3RKySc0PdOkRm9cFfLj8yqhoLGE1es5ut
	 X3tdTGRQClhdNHnbj4zYAibCTD/tn3B8BTh6oyVsfnLK9DqcwiUedenEOLFs06XJxKzS5
	 dFODpFSVnqMjhTR862haZWVv8V7MfgBHVs/Xp9GgtWSIYqrYB9yI3OHrn71T6eU5wpnJK
	 gbgRSCLMm5YRRDykQftqBoo8LkGETYls1xNUMgrZDgYwVoQs9HGlCIO6ezwyWSt4ACbGF
	 m6187CorMxiEXXaEXz5mxOyWvxKti9leX+qBfnBgvU9WVaQ/Xnu3f8giQeuJ8M1vsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841956;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CZ54RKmRsclxYFaMImoXGYheFRbXl3MXOzDbhuLDl0E=;
	b=0s7ZHOUXD1Tq780jcvgI28rbscPdJtSiZiUzOeK9khIArHtF4KkkgCGFiJ2ktLgY/JU8
	 R9gRC1oRWPP5aXZ9XpfZlDstXU0P9F6Frgs2bPXMBF8qa1/YiBm/L7c0U0imywS/QyszH
	 O854pDWuPmSoYy1u31rsc9qSmHGyYWVpCc0UETeTRCIB/vIZ5BXLC0rzCqdGq6bIapzkn
	 E3QVXaDwmgw7c1lFeDgvzQBXjpqCcgcY3SUB4cPXzb4JfCQzTgQJz4fgOx32bRpGvNX6X
	 2iI2/EVCXIIPSD9LJsLV5Z3TAfqJp7PPRXL2UJevakmz7o4u5tPWmnAKRbfMCJiJ3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pTHRsURd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=h8GuQ176;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6931C606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6931C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pTHRsURd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=h8GuQ176
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 94A3F7A00F8
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:32:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 03:32:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797841954; x=1797928354; bh=CZ54RKmRsc
	lxYFaMImoXGYheFRbXl3MXOzDbhuLDl0E=; b=pTHRsURd8CFYBBpCw+h4kZmh1E
	Xtfs3P6lc2VJronEEv1s20uh3X4xPWWGuw7b4/jqvGR0nO5xYMCkHqFDWgTR/38G
	ZAyBtjo8ZJTspLGzO6UGj8pNWqCO04mYqKykde9FsB/ghoIY3YVUlpO75THvG6Fd
	7KSh6qJur/AsT7xTBeLbezQ/GVqtpvHilaX+VFjfQxE8fgv9ESr2WVouHBoGfxBt
	iBjdALMWFQma7IAaMVjqwaguZoqzwr0WwPkg+fGTP9IQd8WPkml5KVOy8irYAGRI
	HY/nDwLghsz7Aa0UXuF9olgkZ/S7eKFLNWBRs1DDd7SJvfhOLG4MVUlQ45cQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797841954; x=1797928354; bh=CZ54RKmRsclxYFaMImoXGYheFRbXl3MXOzD
	bhuLDl0E=; b=h8GuQ176cD/RMbaG941l1jXDGQxwIiC0E6HqCL9JVOTSynP4I3M
	FCaUXsCWT5V1gA6xacK9veU+ZXK8085wB22AycxU2xyL1VKWJPhVHZF8YZ8rWLxe
	V1qkrwTApwD8376402d2I7KQVmVUZdBr2KutkHqYNDgEa39SMBnywhP/+/m6k/IJ
	ZeJKkqULRsBw8ZDvnjnAy2NkKPf7aCUz6Har6RkL6cRPsl9x7yWDJIxUwkQSoREt
	EOW0NIDX7IDQG1bVbTtVxu/7AIhzqe2FNcd9P2Tpsrl6+mz99OCG4Ajp85d17Ess
	/A+XZoXOjCemFBA3QUPllV9ReyIJvQ+2Fhg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797841954; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PCeFV/2NbL8E8Kx8emhlDfkiq74RzHOwpfNta1xI1xXDFvX
	ssGVIvv5XYcGwQPMnBUfvI5DoC+/nslmtNaTKTEiHEs4zr2+oXtzaRkz8DNa9Op4
	anQk/+BT+kUjqZ18JrJFTap+EStz8j5EEJ9Wv3iwGCon405B1+mvIMsGOZjFZd3/
	DmIKDteuL2A+ZPIOaYZEvH9CZuNvCSiHOYSt2+wpgLIaCLpMxc+yOHvUNxoaLsEC
	tPk5tLRbwH03GCfXo2nQE4j+Rbe43ihFEnvjOqLua96NtZkOa918kSRnE67DoN/5
	XJlv3k8bFxN0Qh9UM7QUDeI2IGiaF3QBRMilV7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LmqPmc4jEqpZueoDZ+GFdd8vygSx/YqmTb4bU4vnaIM=:YYi05pekBtm4N3inrXmsstjIiKkkJY33l9DtmCrcLBc=;
X-ME-Sender: <xms:IeQoa3Q1mxqoGXsOmQgQ5K9xXwUb1TCh4htBbtHk0EtM40mJcJPdAA>
    <xme:IeQoa_y6OgjxoOrYL_3AmANVVX9XqkAS99TPtH85gh8ybGmEcfsqAnriwCO33AE5i
    mMIFe2glvb4nDVxb3NK0Jdv_cLcvGTPdvqm-G_1OmGwvvUXaSfqCgU>
X-ME-Received: <xmr:IeQoax0TOpupd8jbLd60YpNR9Wb6ufMLaoBJfQMRsUpdTSUPcIEiMQ>
X-ME-Proxy-Cause: dmFkZTFSUdb+B0fRfDdLUqa/yLpeYS4AE/L8LdCCDa+Vms8ka7PMiWowo8rnttLHXrJtiq
    zr+Dj63BMJIY0nrNgl2r5+Dd068xBJUvtE3B6C0o14FHnVoCKG1ucF1dRSsxb+4aagK31q
    YsuIHxbW0+dWH3nN1NH+lZIGJa2pDNblsh4kpUmVrY9K9Gww/GEvCcSf0uEj05Plnu9MPn
    U6QNrrhSbn05Wix9KuDSt5iriA9ytubVpeiJW0m+hxM1JKu4CXgGX0ODXLlxmykL59cUQ8
    15BTdGrGJ0CoykSQeqe/ryuext7lNYtnPF3TpwBn5/hHmt6zdXRmMU/GT4pBtcj1H1vlDD
    kceH0nLdxRqK5cEIVJoi9pl8Ml0a+klx9BoyYW/LDHQl5eGtYa7gIZOOHCxvMH4a+m6PZn
    N+J9/Xkusb6ZUdhstjVygw1bG7D6deVQ+IIuOXwI0eE6jC9vyNMBjTq47OK174v79niMYJ
    /sNgDCFqWEOUj0owS+evUObKMkLdZCOdIr2Ve42/ochLrQ15SNcUsHS72Md3FCSuw/VKHy
    bMD2HVPDb6GPAWge30tcH6O8j+WkPvdc8Iq1S9xpR8ReZsOFtnkFeU9VdbBVqGhWNI7V4X
    0BzgAoMWV692wxpZcbwH0wF/XMedpiPoj8t41PE532MhF1SNnLYEcpGLqMwg
X-ME-Proxy: <xmx:IeQoa14_wuK0iHj7hCgvqCOnnUts-odD2Yq1I2edkwij7wMsjWwRCA>
    <xmx:IeQoa8WkjK2qVn_Cm156gM5V3HwmbkUmFpyA7kXe3NzXiph8R-8EXw>
    <xmx:IeQoa8BzHUvZb3dqeOtWlANumFKuqjDf3LD7FNLWYke3nitXy_Givw>
    <xmx:IeQoaz7ccy4QLjLqKgS2R3ayvT7igyVQB77aiVyJ3dAkYca9cSmuUQ>
    <xmx:IuQoa7_uKJ2CVSHN-8gKfWutgVJSQkGDvtwMwNhznS_ULN1sQdsUWOvC>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:32:33 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 341ce13a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 08:32:30 +0000 (UTC)
Date: Mon, 21 Dec 2026 09:32:26 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Toon Claes <toon@iotcl.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 0/7] packfile: some lifecycle improvements
Message-ID: <ayjkGvIGrJ7gMcSU@pks.im>
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
 <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
 <xmqqv74qnsum.fsf@gitster.g>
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
In-Reply-To: <xmqqv74qnsum.fsf@gitster.g>

On Sat, Dec 19, 2026 at 07:09:53AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > Hi,
> >
> > this small patch series polishes our lifecycle handling of packfiles a
> > bit. The original motivation of this patch series is really only the
> > last patch, which fixes how we handle process-wide limitations. But I
> > took the chance to also polish this subsystem a bit, as a lot of its
> > parts feel rather dated nowadays.
> >
> > There's a minor semantic merge conflict with "seen" that can be sovled
> > like this:
> >
> > diff --git a/odb/source-packed.c b/odb/source-packed.c
> > index 77f8227ae52..e24f6cc7ef9 100644
> > --- a/odb/source-packed.c
> > +++ b/odb/source-packed.c
> > @@ -898,7 +898,7 @@ static int odb_source_packed_map_oid(struct odb_source *source,
> >  						       &hash_algos[src->algo] :
> >  						       repo->hash_algo;
> >  
> > -		if (open_pack_index(p) || !p->num_objects)
> > +		if (packfile_open_index(p) || !p->num_objects)
> >  			continue;
> >  		/* Only v3 indices store object IDs in both algorithms. */
> >  		if (p->index_version < 3)
> >
> > Changes in v3:
> >   - Address some commit message nits.
> >   - Link to v2: https://patch.msgid.link/20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im
> 
> This series was already in good shape at v2 and I do not see anything
> questionable in the range-diff below.  Shall we declare a victory and
> mark the topic as ready for 'next'?

Yeah, lets do. Thanks!

Patrick
