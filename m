Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998492;
	b=iJcNPlXmD6Li/VReGwXm87J0at9j9t4a7ilxOwTnn+SUBn8yKP9g3FjZplbCcgcjcQ7r
	 MZUQJMEty39KgRqFqNK8tDhZCH0NlnSUKpLVS0JhJsQJLWxOi0cOevJmgP0mvuHrzDVZH
	 fnMmvw43KmuSzAbY8S0P/uuwPejO77/mCiWFilAy6uq6KLF22/WvDAAuNLc366zPmDvFO
	 l23t6HEs1/lHwzOHiFeD0Z9yFeIfKMtqqhLxq/BED2m0ktAShapkPUbUMaL64RflpqtqZ
	 vCGn2JRGdGad6KKKucEaQnFDgfbvXIIA4HEgxvvZvFeWs6yei+vZNT+mHRf1/NSLdzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998492;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=mtbHcvBOjVT0rN7YEw1A7A/8mQpiDPk1lyaQuv2cWKE=;
	b=iMiLJ3W0ioG1ctPPJ0HUjtzs7ZWjoSKXV2yMUBUsG/I7/mHPz0kJDd15752p+7OHJlbU
	 OpqHUvahOlHpNLPQnupWVrWFTPGzbfXYE8jRjUZjazSgtqJf/wO5ODUH4/p1+eSjNwKdj
	 jPzyaR8qs3k/DS8RDDLJORSDiWtZup83TtaHmPnAuCYfN/iO13QHAhr6r5lEeRy2rMT6a
	 EyozewpwPAqciHqTES9KLayNBGbvUUKQrC7Gd66aD19BZF9edyxsZAYNUdf9IL9Qf/hj6
	 vYgOILN03iHNG/bricPcUza4L7a3CIO0clnjTKsJnLPSloFAjCNz3FDcDsut6xBMIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QKIsWGZz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3YN2hnuy;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C3606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QKIsWGZz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3YN2hnuy
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id A3A8FEC0472
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:14:51 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 09:14:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796998491; x=1797084891; bh=mtbHcvBOjV
	T0rN7YEw1A7A/8mQpiDPk1lyaQuv2cWKE=; b=QKIsWGZz42oFeNlgH8t1ejUmMB
	ubXyQIBh2qetq1vdVIQMo9ofHD9vvs9O/hi6MSlnRIKLp8yLDL4SZIYRPFIG0OMt
	MY/v8uZin5/HpcCaGwP1C6tghO+A1+VelhQLYnmaAqeuNRRncXU7APfItJNBmXx5
	4mlLiqFo1mY/EiXew5ABM1SfLb7kRT6Hy/wOKm+vHCVpxYryGYXLV2jQOMCsPgkG
	dPSha8b1I/x/MiMYnSbw/MRaDLGtJk+x1IT/N3SHzC+lWy3yXvn/tNDG/62U3jxw
	tZIhKl0nHa8xx63wN8Fi79kewZLfD0ivpp43Xou6Ta1eY1Sm7xSLL0G4DcAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796998491; x=1797084891; bh=mtbHcvBOjVT0rN7YEw1A7A/8mQpiDPk1lya
	Quv2cWKE=; b=3YN2hnuyJeH2VRToc1/6L/DKMQZ7HFhPdzDBM7ro8MgQDMEhy6y
	vm3dr3DaE/dKgZc9MFSx7MTZmK9sQ9OICMgDnIriq+ZHhsldFO7TB1oTQlA3RlVO
	0r1TQGqq61gpW81eD5XIr4qDAfbeKRQeuxxxg1wKTVT52cvm/YCIp7Gz4lI5+xQ/
	Qka+cN6figMDAgnvbl8Bnf87oYvMg74dR0wcy3JnF6LyYipB3Ojh1sXWmlOHpMow
	Amfh1+00H60+SBTsAkeIb5JXFHTO8Wp3TdlAvJ7V4MN1BnDNjZ8yiY1TS4i2Lb9Y
	R+s7EPWS/hWuxzR7fpN4egMEuU9almvbHdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796998491; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:o0KNcu4/SfN7ZPuXa5jJ7FVXumK/sMTUpSfJy7xHBPMxfp6
	ZU3+YIKfi7zjBw8e/ROQt22SJ6HnDfcJth2B3H+eiYbjcUu50EzC35XTiAxqojxc
	+w5fUcZfBce9SthJICYzSwkaVJ1VcqoVAoiVICk6elJGpSOXiyk/fXRqWg1eM28D
	nCIYawj2SLL2NyhVwCHGT6nWlTeMFUL1rEhBWBOLUUxhPXRMC+w5BxshDwjAPHgR
	yQYavkH7u89ceOUpFASw3/c6rnu4VdhuJL7JghBDnV+RdL5qrLB0leNKAIkAQNxq
	hIGw+Yqx8ULXHNJcPxZWnKjeKIzNRnnSf59yJLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:AW38rv4mJpif0W4eAhElsbvS8BZU51n7LyKW3EMnTL8=:VXbis67mK/3eoAV6IEs+FT6Be6uDIbzSXCQ4BHUIqB4=;
X-ME-Sender: <xms:WwUcawQxcIBiJtCVf9X9IPzvnloNhqqEWshxLRwoChaLC5L9OdC9yA>
    <xme:WwUcaxe47xpxpKiUBrZVdhKuuIV65bzmXgsZOwXtCPxr5Rqtom9IHj59q5CVyemTR
    Onr3R9v9DCrs5uATn7IKAgSX2HpJ93dbI6dxH3wZQU3pfFM2XarVw>
X-ME-Received: <xmr:WwUca3pmbcfxHVYjLkYG4OfUb61PUPqIp5cbXPcNr40hfYrE0ng-z4iR8fgv-HIzQP3wUXA5Q_5X8eXVUyqp6AKx_hdmihDWHvEZ>
X-ME-Proxy-Cause: dmFkZTGg6m9cSvUe83JlNB0bZnHLvDUMJDZYq094Oho6ej3wIS2YShShecAYdqKgvPUl3B
    qkt4e3ntPC+wn2mvE4sRBCc2xcpyw3f7G+wBAptkdE2UopsTRx6LeIzm4ad/Z+gGuZZrHb
    9aBFzlANG5NnO/KP+FRSBxd0nzOxERRDm6iqrajJajq+xiCADKyCiuwen/uYUJFhx2ncgj
    A1ndG1s9jLrfqSDVgK5Wc/XMBecX/7zJd15/DrCmztssMJblIRk/wnJwdcqiItu21jV5/h
    lX3KfiaMTEvnBecAbrIyrRCMiUlcumQf4pGk3rR1kRGB4aDXsI8a2bX1LQ7vbAh6/rpGpt
    6thjQ1W23LwSdxRfnJUkNWGwLrbaA8Uswb3bz8VyrWGJTiLRJ3402mll1ILT4Fa7P4HQxj
    UsDKH7gNSZFFb0pXJjGjgrEbQUfJAv72A3EHro8dqE5qz8GTi3SvE1Qmlq9PPQ6mqS2edb
    OjuK2oQG4G9ccQkQkP9hrOwNgbe+STzd8YPd4Y89wiCAAz7Rwu9FVwJZeXNjRmN2aaqKfc
    fgHA+8QaGi0KotTni0zziqel7Ukm8JBxXuvTdWsS3xHp6X1BIsgxw83g7KhoU1wCTKUeBu
    5m6l7apCyj3+qa4h1DiJ9KMNJVYIwsjq8u9ux/cuvYxi8C45QCvwd7F8zGxg
X-ME-Proxy: <xmx:WwUca6-tC1z_tpXP8Ay4rTlXgTj4FCRLrvaB98SVgnaMuf7CGCEzVw>
    <xmx:WwUca7f8zfQZre6CtB6MOwuGyoOget0HgXB35NE4ydp3ADy70-auUw>
    <xmx:WwUca8IipYYHiulMeGqt_o9_VghAsruFq-ZYusDleRRPPttMEWTXGw>
    <xmx:WwUcaziPagYt6kW6fBK7EiOqcUPJ2f9kTR6VoQBbZgySuaLfA4-phQ>
    <xmx:WwUca6tmsASY8dvbZqTnQ9IG48yBkn9sBrCxQNnyM2AbfTPvOzyPslMV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 09:14:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Abhishek Agarwal <agab0323@gmail.com>,  git@vger.kernel.org,  Jacob
 Keller <jacob.keller@gmail.com>,  Adrian Ratiu
 <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
In-Reply-To: <axuzn2wyOznasIuC@pks.im> (Patrick Steinhardt's message of "Fri,
	11 Dec 2026 09:26:07 +0100")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261210143938.1453845-1-agab0323@gmail.com>
	<20261210143938.1453845-2-agab0323@gmail.com>
	<axrDhIrBgtqSUD1k@pks.im> <20261210172001.9910-1-agab0323@gmail.com>
	<axuzn2wyOznasIuC@pks.im>
Date: Fri, 11 Dec 2026 23:14:49 +0900
Message-ID: <xmqq33s3dhuu.fsf@gitster.g>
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

>> >> +	Introduce an option for a number of parallel jobs. The argument must
>> >> +	be a non-negative integer that fits into an `int`, and may include a
>> >> +	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`.
>> >
>> > Does it really make sense to support those suffixes here? As a user I
>> > wouldn't ever expect that "--jobs=1g" works.
>> 
>> No, I do not think it does. I only kept them because these options use
>> OPT_INTEGER() today, so "--jobs=1k" works now and gives 1024 jobs. I
>> doubt anyone relies on that, so I will drop the suffixes in v3 and
>> mention it in the commit message.
>
> Yeah, makes sense.

I would not bet that '--jobs=1k' will stay ridiculous for more than
several years, but at the same time I am indifferent.  Whichever makes
it easier to reuse existing code is fine (meaning, if sharing code with
OPT_INTEGER() parsing is easier than writing your own, it is OK if users
do not get an error message against '--jobs=1k', and vice versa).

>> > It's a bit curious that "--no-jobs" sets it to 0. I would have expected
>> > it to set it to 1, which essentially means "don't use threads".
>> Making it 1 would change what "--no-jobs" does today for clone, fetch
>> and "submodule update". I am happy to do that in v3 and say so in the
>> commit messages, if Junio is OK with it. Junio, what do you think?
>
> I'm not Junio, but I would bet that the answer is simply that nobody
> really thought this through. It's just way too surprising that
> "--no-jobs" means "all the jobs" for anybody to have designed it this
> way.

> I'm not Junio, but I would bet that the answer is simply that nobody
> really thought this through. It's just way too surprising that
> "--no-jobs" means "all the jobs" for anybody to have designed it this
> way.

I am ;-) and I do not think there was deep philosophical reasoning
behind the choice, either.

When an internal variable for the maximum number of jobs is -1, we use
that as a sentinel for "anything reasonable on the system" and default
to online_cpus().  Whether it is 0 or 1, the code probably should do the
same non-threaded mode, instead of erroring out on '--jobs=0'.  It may
be logically correct if --jobs=0 and --no-jobs barfed, but what would we
gain by forbidding them?  Doing so would only leave the door open to do
something more sensible than "limit to 1" later, and I am not sure what
that would be anyway.
