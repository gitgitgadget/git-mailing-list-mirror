Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349897;
	b=JmbdYBNPbYiduRvfD+Sxx01XcR7OPPOr86wOjRknajX8og4uxP+qcXFDF1ojAvhnj+Pm
	 Ul0Oq1KDB7fPkytB4B7IJHDnYm0YNJdI6PWhOcWSIGYD8KBaR4k2otV3MyaA3X0S6Cp2y
	 fIe7gOeXniufVbqOxoIoFxyPwNFfU/I1/LFblyKCFZtxDuKgnk/7N+ATxQ3gpTVG4liLn
	 C6XEonSB1jGY6Eju84rPclKf1JsfxVLxeCgXJ+61vL9Qf2h0Vx5VJjeTq6bB8Ay+2UGji
	 KNGnCqsQm7wJHy6DhzEaoKk507R0Xu6lQukjQqNs+pBOl2iTlufldXYcYKCiY0RXUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Eq6o2TiaiBsV8AVjUWYYwa3crC0rT0uLyysc+5uxLQg=;
	b=vwFglExERTZCMzKvDnK3cxKzhA1fwgQpftct0J7S6B6A2rgX3ezqmgvzvq5pf0ETzjHX
	 6/f9qvzLgV+ZCQahCDmh+3EhugZoPxi6C3bDcbPDCBk9zj73y0KFiIiyKAnZInISoK8V3
	 1/Y1dSxHaHu4DUuUhvYuBJ3SlWmNcOHNfQpm8G/613dlYHgy0vXfTV+xVu8rYaQIeiF5c
	 Fhje/bImMX/XGKxHfDes6nn36Duf+EOXO7I0WofpgN+0vQbWp2xxqcAMh6CHsQIF0YmIM
	 T9Blvr7cYoIpmjPn2K6a5L8rPLFfAq4+TQvTPzqvmBQr1GBviv73NI0sMVXpTVk7GCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="M/rS752o";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1Qh1oaH;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7638E606A68A
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 15:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7638E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=M/rS752o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1Qh1oaH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id AA5831D00077
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:51:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 10:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797349895; x=1797436295; bh=Eq6o2TiaiB
	sV8AVjUWYYwa3crC0rT0uLyysc+5uxLQg=; b=M/rS752opRUy1EB4X0IEnXqKKo
	FTsLRWyTBNh3nuwKTVWKkNSVwBkfMrFAxWxcYfUURnxAPQFXj7CdaYcJzccGeGKv
	4fIDusbX0W10+0v/TXF7rfWToAjfgToS9GmoC8wzj4qqtfv/SkJRhkOu8fAkP0n2
	xqw/sjJzzyDahUafeub2HT+iWzmuwFt7VaBUsPjPuOf0nM6kJbHwFtfEmfoQK1ZP
	B8ioFUFTVMW/tRIOx7uh1uTeAPrm9oiM/XAr2wUI2VA+TPw7O+byE4XZxcL8iQqF
	o+qcwyJC/tCl41UFJxeTjhFedkG7tx1kH5mR3nenCWpmbUkWaDGXjoY9vBZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797349895; x=1797436295; bh=Eq6o2TiaiBsV8AVjUWYYwa3crC0rT0uLyys
	c+5uxLQg=; b=U1Qh1oaH3+JTbomk3wEL5CZWVwUNg/fBVA7e6qCPkUCLhRA4t3R
	9kppwMtF8fkyh+g4adOb5jn4r8LKQVt7KNd7DOr9TMLTweBAf0d9u/elSNMNR4Xz
	1gD+PlseTq1wdh5bkswb1ot+weEJcoEXCXT8fp4AFdpD4TeEPFaU+TA4OOQj4+Ki
	EOQxuKD9TFxiEtQeJJQIMSmPYKaOmBWD87FZ3wAlRwykvcAEZ8PRwsujxwf0hlga
	jzNRtHaXkKm46np8DImMGRgsX6XEoEGZteuK1WE8+Q65d4H5d5lIwJxbIhNJEK28
	wV0Fb4LYt62VNVwyjkfGKQvyay1cr4n5zAg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797349895; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MXeJWt5jO/pzJ+t0fVfomDK9MIsqS4CttaPO9NkThR9qmq7
	20e2ZZNW2RcJgUjAiRTckq8cuLLEwbA32CeYcvP9UTNw1J2pS47G83kRqqAzGVjb
	0zDzKaeo2Vcm4Jh8jZ+Q8vBfviZmgz3dI4Qgug42pdVv3PIHyP8SP5px0PkOrDFf
	L6VKzSZSYNn7gH4/N3GsYczgUOEAubHr2IoQiYueL7eNoP+Or0zF92NBF4oSXKUP
	XFLJfBJGQcOlhnLkOQbfC0+gxpoACvAgxigdiPI3KQUjoiYOw97zdg0S2R+krhZf
	ZBIUeZbf1C52qptw71REAGtb6nmw6Wy73hbibLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xw7qlWewwJTRqarAp8a7NNEl3F4pF/JcneKBoIUCJpM=:fqRJU64LxIV4HHj+kaQMSPwlrdt9HSJQQeP6usp7FLs=;
X-ME-Sender: <xms:BmIha7TnklwmIRBEg6RFpHpBxwVJyByFev18nPQEiriM8JKBtoxigw>
    <xme:BmIhazwg13sj0aVPn4yNrD9b71hZ-HYeSUFBJVss3j3_DeQt31CuC1g6aL5vHSqBW
    QaEyFBU-qhErf5R0G0lufnocOSewj8WxpfAG4w0rpTQx1OarUhk4l0>
X-ME-Received: <xmr:BmIha12vyC5shlwgc9jEG56me5OhjwwrPwJaILIOPLmaOygrRzakYgnE11AVZeOjrNFAEOWLWAxOWzCzgVvbhCyOMC9nS47D9A>
X-ME-Proxy-Cause: dmFkZTGsHs6ba/0zWbDslC9j71EAdcqFDMUnZsi3nVyTu7T6agzhF7Ch56N3m116ZlgeZd
    uqY1B8c9B2vZBqdpU7jg3M26W+voXXlbgvXF+rfIQdOfILaQMiWFXFHyGKaY6WqeuH8ePD
    Rbd/NO8puxb8pl7AASYsdjXnE0nfi/4PHuNiE643hTLRanwNwlLmbPBUPfxevkBcJCSsiX
    3pmTl6R1LcUvJmr3YoxuO+EzhKSuyjzM4dR+Wk47ShLoEZ42+21jBwsz4Z8+B3zPa08dqS
    Z/zylWizA3rVMVyNB0do7yPZhV6W3jikM1zS40Y5hrOcrdI9IR4L4zYvUoPKRD5L1iLIUr
    +tiygE6Z596od7E41C4ug4/5PTWFQSzpDCqjRO1qb6hfR2UzgRCgcT1l2RUYv1LKrwDChm
    HgsNtBfQ6bELKCgYojNfPje7iFscSHSUXQZK3f6BgjpChFpekC9D4TjHkefImN7/EaNw0h
    L0PGtHEkWtpfHF9DDE9P380oY3EgadqD7wALJqLxH6fOX4npjFPxnR4kSUCU8e684pOepR
    519htAwZHiwJhxj7Tcbi7448Ohu8Y8Mn4SgXkrGH/bG6XBRJ5tYiLTmIBIeENpSta49pbN
    /mlgFq/T5iKT6CBjO1ELoeW0pU2ridJPhUf1xpA/TjPmlWGBdezuEYZI4qvw
X-ME-Proxy: <xmx:BmIha55G3GHOPmhmDbozdpi4M0qeUZ24Hsz2dfI0Hy2DHRrqZOnT7A>
    <xmx:BmIhawU7JV0aLym2S8ynz2fZs7Vcf0ovRrZq1XXVeq4fyCe0fRX_ng>
    <xmx:BmIhawDtEin-vNv_joEfWBvVPBMYHrR_6lxOhXIaYptsKK1a35YVGw>
    <xmx:BmIha37854HrAaY2n8CoAF1Mhla3X0i9AwGiEfz5OeIqfN1nirXCdw>
    <xmx:B2Iha-ilbEJng_mg1i64ApuXC1StQY8ni7U2zWANXuIqjTvenVlI9on8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 10:51:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aman Ganapathy <amanganapathy@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v5] mktree, bisect, remote: load the default config
In-Reply-To: <ayDf5hkIxK4fVPc7@pks.im> (Patrick Steinhardt's message of "Tue,
	15 Dec 2026 07:36:22 +0100")
References: <20261210181652.48062-1-amanganapathy@gmail.com>
	<20261214191951.33044-1-amanganapathy@gmail.com>
	<ayDf5hkIxK4fVPc7@pks.im>
Date: Wed, 16 Dec 2026 00:51:33 +0900
Message-ID: <xmqqjyla35kq.fsf@gitster.g>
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

> On Mon, Dec 14, 2026 at 11:19:51AM -0800, Aman Ganapathy wrote:
>> Changes since v4:
>>  - t1010 uses core.fsync=objects instead of loose-object, so the test
>>    does not depend on the object backend
>> 
>> Range-diff against v4:
>> 1:  44384062cb ! 1:  ebc2c5045a mktree, bisect, remote: load the default config
>>     @@ t/t1010-mktree.sh: test_expect_success PIPE 'mktree --batch survives a concurren
>>      +	printf "100644 blob %s\tafter\n" "$blob" >input &&
>>      +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
>>      +	GIT_TEST_FSYNC=true \
>>     -+		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
>>     ++		git -c core.fsync=objects -c core.fsyncMethod=fsync \
>>      +		mktree <input &&
>>      +	test_grep ! hardware-flush before.txt &&
>>      +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
>
> Thanks, the diff looks good to me. I'm happy with this version.
>
> Patrick

Thanks for writing and reviewing.  Queued.
