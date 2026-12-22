Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900065;
	b=mP373MjxFsD5NLLLByN260QUZH/nI2M1w3tmdU4a+HWElp9oyWWj6tk8YB0GAsflg48/
	 7gPzFCfBA+7KXvBtnyOqiLs5WqbkdCRW5E+QcWRpEdkSuurUYkoHH6dB4OnA0z72L4/ec
	 AcmolsUgPYxCjux5FbfneY+VuprUw2c2qjt6aFTLiJndC9NBTXEPTtswJZ1dceF6hUd8M
	 jQJdbNvL8nIKZoBqgVe0a6GHrnXbjF9/qMF4NmLTLX7VRUIDqzU/8CWUQhSZMNnnlF+n/
	 ynaYSBok0TnXu9jE3FafB+0LnfFThX0Ftpz7WWZIV2kHRrDCHnEYpTak4bIzVOQ/mnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900065;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=eI/cmq2w1291rm4scEi96gklMmsZED2Y0Ulde6VcvPo=;
	b=0NHfYy0Nn8WsRPZFQk1zAsXZsjfQ9+7FIbsQM0T387u9XbTc1jS2JslcVoEOdYut6KGi
	 +xCbaBgwg5fJWs/xaaqS0Mppnyh7ecqS1cGBJ6Lc7flRtb0e+27gLtgzWlmvPCxvDoZ/R
	 /EoqGQV2KeLnzrOc99u+bZLPJIgXmUzrmuUNkTlbDj3PFV2jUxECfkkspdp36eNrKppkv
	 Gzne8veTXih/ISUasLGvrX7xEeNEmAPvFFoDpmcZq6W3z5APpNkhAzjut0knUeYIV/Yo7
	 j4+ip1EGFpPe80jYpW0vjaU9FAwWcCuE9RPavnGqdqdn29VOwlaFwAyC7k2dv27zShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=g1B+ES7V;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NBgqa0Rx;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC58606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=g1B+ES7V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NBgqa0Rx
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3A64B7A018C
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 19:41:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 19:41:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797900063; x=1797986463; bh=eI/cmq2w12
	91rm4scEi96gklMmsZED2Y0Ulde6VcvPo=; b=g1B+ES7VIc1tDW/u88oJiqoi7A
	q/R7rJAobG+KA7lBoO02CEZDXV2mb7DyWxjffcSjUesb8KJT55PUojwvDTx6JctC
	g3SBzLPyQT+StddWYhBNXWRjvOyc7fsKRUCbumsUo7N4bHxdS93sV5rURIoqFoWw
	mUvatmCvS0J0a5/zZXTdfiEMB7ZIZSKDkWgSWzmz9JR9YNyaa4JOTrhYv1887Re6
	c5AhMOIvOZDXaZDoYqQ5m9zgRPTQZld2/Zoj1UvjoDYcseO9D6ZsGIkcu1+Wwh2T
	ArqVlkLiq5AV7Bw66EeIjL8R9paiZbvujq/rMKbjKBzlDa6zcuAZCjJ4cThw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797900063; x=1797986463; bh=eI/cmq2w1291rm4scEi96gklMmsZED2Y0Ul
	de6VcvPo=; b=NBgqa0RxmK3M7rGjOFFBBGPY8v1VFiHeuH0iVAL+S/rc3fjQ18o
	Yxuyg7mYuSyZH5OMBpFEL1kKltK8cy3lgvYxLG82actMCLRX6qAJ9P9usFLNdVWa
	sgByLdm7o05ocmXNmbJqaLNv9+5JrLLkaIaoiRqgK1ahdwYRAlicyquRjJy6QaqX
	/sKoHq3dNQ9gbQxbwoPcvfcSigLS0XubJIv+C3WPWY3i5VPHhxQhwD/9Zv6qxkOh
	NpkRZk8o4+hhV0PIMPhK0NWaXVRkx+Md1P6lqyRws3EDokFGu1eJdSP+0HQ4nBk3
	HtG186gNS0asa/mmzB3oZi91G/1GYSeghRA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797900063; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jnb5kiGSuS4c3qfMVhfCRWH7vWbndwZyhZgbX5UxYH6n4gQ
	WF/Htz/kRneLFZAaT9ZiMQgnzp1kcJD77AQ9zI0EBGAzettVNROlkZQ98p+n5JJU
	PYuqblDhG6TQ6vfA7o4S67hL+fvvV7ZxvJ/Xt5JYN+Ol2JG19bBIZ1I3Mf/m78gA
	42pfY+F4+Mq3QRS3/Rq1m2lMjwPEjXj4pgjbvfNbva/SbnG0zDBgdJ6trlXCY+qQ
	sKY+GIm45QfkAmjQ1UGXMPP9Rc8r8rL3Cj3Mw+knBNuqDi6R24rO4Dxy3IEbsIf/
	CkCZUZfKoQK0DCJRS9dNw69pxihAXFHvaSKUhhQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:SeKergDUJOi2PgtKZfndZbcREU2fHUn24B8DGmvU0YE=:U7ahYq1SjrPoP2MdT+Zx56vizh94qgAXWWoIzBAJtyQ=;
X-ME-Sender: <xms:H8cpayuMazX0NhmUAiQHuH66ruVjlIoPHI_UYpstS-iVqmGGQCEOhw>
    <xme:H8cpa-U2ivtTKpL7cAKVbahZxpgFkRSN7RBYaO5pSJWBkLyPaFe_OD3UUBTv1U2w6
    CpcasS-gGFzU5b2E4RpzEtt6EYO1efKeolNck8ibe1cO3v4_Mx_r9U>
X-ME-Received: <xmr:H8cpa2GwWRuIwqwlxDL8e95XXnqZbzpgX8LxxZgjtrvmjhuErZtRn7YZtUUCbYvBnxyicklbgihL3kzytZ5yaHlem6fvpkaJkQ>
X-ME-Proxy-Cause: dmFkZTFW3Xf5yyz7uVc9G4xnXdytTekn+VA+no5fnDaQX+DyOHFunhnLGO222am7v1nXiV
    KwE9rh/t37tD/ZoHWerkrFAEesbVhWV6m+PhLZqx/m6Oun7Z51bDPmjJeCCpR+SoV/ElZL
    zD+1Gb+D0Aze9S44YaxWzBREOmhAtkyAksBH1Ilr9MRwv721U/l+HAnYGW/PI8Oul+q4Cd
    0GitDqsEHNZUyigkK2aAEDuUj7HavWDDf/lPLHZ19RsxOG+P7nnfCSvgcd138mkqPdbQVT
    lBJrYRMGPXiPMr9a7GPITB7zwN5FqZavBlj985B6lYuRu3t5ZuOZmQGPZGYv0+VC2cVSRb
    fGXtgxAiclfyEoag51VuTBH5p9f0Gt4E4gdhLvH4AUXWqEAX/zATFmeRn/Dh/i0DfAGNk5
    MWiVhokseylx1IJeTnGSK79cq+oF6Q7aSTWp8/qPEZiC0TMWkZseD0f6szaImP0+xCm10K
    ZEkr7QVD9DHtvAtWrR2t6uSxuEgAo3BYG8iwr13MaWOdH8R26qX43CbL3bEXOHe0L2Ma1v
    1mkSY+dgoS9htOh9479vCzIK82XZkbPwXucjxunm7ae2O2RVkM556jfw52PnyIYuyveeee
    wtsPA1nS375PcsKVX/j9RAPyl/Gzn1x8KDeBSQng9d2YhGKmxmpptWmyNJGg
X-ME-Proxy: <xmx:H8cpa41ptHby2MNvYEv2aXnjMgcLHMXpTj3_Pf3NUj0YBAz1jgBzFA>
    <xmx:H8cpawNct2pzP9pnBOVWnB8ci4ysxVsx5NS9QXIGqbOT2TbXUNk4eA>
    <xmx:H8cpa_44fZ2kOY_S0_IjKDQVch4DqIjxeofoeZObn5rAQS0ndHh8xg>
    <xmx:H8cpay3A5rMwsOq4h5uHXClIkIyG149F5aUJbzAgYzVKiGxrFFdssA>
    <xmx:H8cpa9I6YddKotcOCRO0JK262iHDEx31br4LnYe88a3eGWNEddwHgU0X>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 19:41:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Zunnoor Awan <zunnoorawan@hotmail.com>,  "git@vger.kernel.org"
 <git@vger.kernel.org>,  "Johannes.Schindelin@gmx.de"
 <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH] compat/regex: remove pure attribute that breaks
 character classes
In-Reply-To: <aykZ1sEE10CQ3s7D@pks.im> (Patrick Steinhardt's message of "Mon,
	21 Dec 2026 13:21:51 +0100")
References: <AM0PR02MB553840C67DCE1C80B842AFF2AB592@AM0PR02MB5538.eurprd02.prod.outlook.com>
	<aykZ1sEE10CQ3s7D@pks.im>
Date: Tue, 22 Dec 2026 09:41:01 +0900
Message-ID: <xmqqmrpy5eqq.fsf@gitster.g>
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

>>  static unsigned char
>> -internal_function __attribute ((pure))
>> +internal_function
>>  re_string_fetch_byte_case (re_string_t *pstr)
>>  {
>>    if (BE (!pstr->mbs_allocated, 1))
>
> The fix looks obviously correct and matches what upstream did.
> Thanks!

Thanks for writing and reviewing.  Will queue and mark the topic as
ready for 'next'.
