Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598226;
	b=PYtg1uHx+Z4u5MjjCwTfc/9tDZbxt9gwd8pQpVKCcz41KsRVidhTW23WPBXby6LAXttH
	 TERpBxwBbPbxLlDAiHeVY5SDfIB+WZKzt1hJgtHf4e5mjfzP84W6dBowXPZffO+NPn1Nt
	 6tYud4yrz6koQPXGqPduEr3F6I4pSV+x1HYU3G552+dKjuEXPJC8RwPOUK8+1Hvds5bUp
	 eD+fBRto2ACw4dhyFUPInl6xix+YjqwHu3vwxNXlkt2bxsdhf/WJvMLJ6bPqMLaBLj+4C
	 hnb50F35Q7yP6aMdPKKj85zvOQazLkDLjyvyKBFBgwKxCn3D7lJfI4D6bPcEwC47P6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598226;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ex7mgkSehOkiFGgqPuX8zMhuNTqJ5r7YRCOx0/rcTwQ=;
	b=Aq4I6ckdxWqST3pgSbPONgLuRrHiAkjQBVwDGNcGtT07x9J3MLtF83VzMl7bj0yS0EDi
	 wTwvVIf+lykBK77i+N/b++OwvCAaiok3Aga0vE8+d5OLnuLVCsJ7m7c0L5F2E8C0RrGoP
	 T6IG6/kngqgDCfaTV6PiqYTsVDdxWp1YZvbxqZf09xGeNZHAMtbIlRX+yuWsJF6IdOWTr
	 yR47vz79jnZUjyRdNvwPKlZwUneB/Y9e448cUkcTybF5/165QGJHTDqCfnNPXdOOuNIO2
	 Wy9aKf3YjNfvF7UX/6V4joM+NLfY+iMR5fML7cDTxIRbz+qsngq7TA1jzKMz//HZi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=L8QRrG1F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Ylxb/am/";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CF6606A32F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=L8QRrG1F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ylxb/am/
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id D798CEC036E
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:03:44 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:03:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598224; x=1796684624; bh=ex7mgkSehO
	kiFGgqPuX8zMhuNTqJ5r7YRCOx0/rcTwQ=; b=L8QRrG1FXHV6fthnUqphvZ+Wgi
	nkwvH7VZrB/0MUVW1rXAetMyhV1UVQSLOasoMmeQc3nprsmNrqJ7b4NGJZl2TWlf
	1hGxsOuWkyWioFzpG6GzF/xzkGYVGmK9wwo3rkKl+DCCcnlJ70f6zo65sq/SBtRf
	F9amqrDRY3BMao6VqVDo3xtS07w19qFMMhv+c/KELvUbIliLNS3PmocBDHNt5krH
	yb+wXBJ8SAuVtT7Uop/qD6QU02hyfg+XwaFE7Vz4gE6TcvN7Lb5hrWilOKQF8Mh9
	6Q/1XBoivDHORSykD9uONGyPzb4fJ5h61N3NFnQ2V/CdzwCCLDFgW55puLNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598224; x=1796684624; bh=ex7mgkSehOkiFGgqPuX8zMhuNTqJ5r7YRCO
	x0/rcTwQ=; b=Ylxb/am/MFDb337V4QW8pFAHzSOvO7om+sArEio6lA1gN3/lWAe
	XOHl/uF3A3JDXSWXqL18jtB+98vTfuWEI42sI1iLMkzoOoCzGOpgW8TdqyFPcVvS
	o4m4fIRiwaXcf4DDi0dZK9WLp5YVwwZRFGnST/toVc9UWr2sWuIjwxQYR2dxk32D
	TFNC78d1r1K4YuZf0IdwbN6KZgu/+Yb3quEZ4xUFUcgxaG0gu4cj39kjnLdIDkoM
	PWFfU/+MdhQOmt1/k0YbgczLqUAAEntDdhfRDkwo9KBBKBD1jpc1oDYsKyNEFjk4
	SIBOd+6j/PwWI0dH83FD/wCcV6cfpWYFSVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598224; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Wvd6m+gOvLXl3ioSXJ1SWZ6VH+fOpQsHIm2odYUFKCoCDyX
	9v4ce729VvMLJG7piUdft4CjUzX1Zp5EGk+4aPa06N8r+bOqBsJzCfZZBl/UScqF
	Ecd84/R5Tti3aJWd+1vMrVtriHTVbvuxNRoP6WVIOv06d3r3Hon8iE9pvmVfgi2n
	bDC/LgBy6eGzv3nAPM+R2WJx/oX0pBuGILyWZtmqFAcSwPpRM4di4d/MdFiR5uIW
	mG1VB9d5Fm5xob+H0G2Eu2GWt/VzyZTsMoeHOfav1ST0R6VgNZqTlVkxwVBHivGm
	nO0YrNggc1KFoBs4SQorbsrFRgK56Hy1M8xz6tg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:o8sm1npe9bFTNFIMGYL7CQBUuFzlqEcXiVjI66Zt1fY=:3hSaHJJhM9FCY773RR61cuyhoJvsB6YsLCwKkar57U0=;
X-ME-Sender: <xms:0OkVawe7f86ToWbWtl3aVev3UqGRTcXQ0Xh3ZVNqoq-i1QV_Klh3Rw>
    <xme:0OkVa5rjsNwvoBi8zhRS9h2zZS3NIeOa8CKw9CdK_7uJcLLX5pqZ1-d0zP-3K6zYa
    AM8dbA6r5rYP2bOciCo-wfKzkE0xzf3vBEOZ1oNZrPKX14pxlox>
X-ME-Received: <xmr:0OkVa-5MQ3Yd4jpSOUnQ3Mtkf_yjTModyjfA_zGrEKFWhwQvCc26tPXgh3JajAkWfQMuo16VK138xAqyu_zd3XWrl-sZfQPgNnno>
X-ME-Proxy-Cause: dmFkZTFKAfFoGyz5zuz1ldTvUdsu4pjzVTpnglGggTaGl7CbEEpB0SrXZApKSznI4BCScC
    M3E3qE0rB+DYjqtD87+vrqJI77rUQGtnjYMGO8QFVX6BvRc3VGT9pNQxV9J7DJk9sVDGJu
    stv1f3mGC3mHKTMOLuYDwLbw8ya+75tIND8znLG0CeacKB+Bhr1vUBzfvhDvePmi0h+RGh
    cyh3VUqEYKjsMYV50RiwvjhwOkzu3s0aYYpV1xCJTkN7C1aO9rd9rwc6Csx7o9vUQj9zIK
    bsQ5eBrMN9FYyh6pITpo5avynHPOTXhLG6PID+OECSpo487xoFgLP07lEwbjw73G3vRJdB
    OQL1QwBGXhnWpfiomoyAu+suq5wNox6Nd3f2+Y/bhEQ92lNAx5jOJKmKG2uB8dLSxrB7Ny
    8lnXOxOPGUczd3MOcmgAzSF6phZ5MSSs+t16ztpf48ASIAPLXT5VB61kjc3WXZ9nTMLJ7c
    6XtyGq2lGg+xaizq7t/D7Fsw/lqjGhOElcJlqmNmOu4tC+bh/dzB8AQdzbMS1GKc2x6uLy
    kAmTulpvQfVQmbCQcaUGnVVyfOAGlMz8g9ajmy7VEAlQSNDIcANe7UV4HwvKMkwzOtf1Wc
    DgXpcOQRBJc4Y8YgqDdTP/vO8P0mycy9EIyJjXETbY8cLG/PAxCBBZQLoDWA
X-ME-Proxy: <xmx:0OkVa_oY-AnYiBAO0pEcXtf_7FiLN2N6IgLbh1QsphtkMDGklDZBcg>
    <xmx:0OkVawi67GEM2dYZQ7hr0woe7343EREiU8UxBimCOWsspDbSu6JrJg>
    <xmx:0OkVa5Lm39piSP5uEdZCbX8GKcANOpWsAwsevhA6qi4qXslVO1j1SA>
    <xmx:0OkVawBi5_Kn8P1X66UTzDytPwtTXSYpwbU0POcLoNQ07H9u6Tr7sQ>
    <xmx:0OkVa1TbmZx3erMd1Ktrdag3bFLAsCjf6Gwxu1jvVvJ_DSulU-fVB4gZ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:03:43 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: What's cooking in git.git (Nov 2026, #11)
In-Reply-To: <87fqwdql93.fsf@dev.null.iotcl.com.invalid> (Toon Claes's message
	of "Fri, 04 Dec 2026 13:32:40 +0100")
References: <xmqqfqwjcly1.fsf@gitster.g>
	<87fqwdql93.fsf@dev.null.iotcl.com.invalid>
Date: Mon, 07 Dec 2026 08:03:42 +0900
Message-ID: <xmqqld62ggfl.fsf@gitster.g>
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

Toon Claes <toon@iotcl.com> writes:

> Junio C Hamano <gitster@pobox.com> writes:
>
>> * bc/setup-default-hash-algo (2026-11-24) 1 commit
>>  - setup: fix hash algorithm detection
>>
>>  The hash algorithm detection logic in repository_format_configure()
>>  has been restructured to correctly apply the default hash for new
>>  repositories, preventing re-initialization from inadvertently
>>  modifying the hash format of existing repositories.
>>
>>  Needs review.
>>  cf. <av7GuJC5gMVsTaQL@pks.im>
>>  cf. <xmqqmrr0gu1e.fsf@gitster.g>
>>  source: <20261124225952.1616547-1-sandals@crustytoothpaste.net>
>
> Because I was working in this area related to `feature.experimental`, I
> had a closer look at this. v5 looks good to me. And it seems Patrick
> acked v5 as well [1].
>
> [1]: https://lore.kernel.org/git/aw6A4bX0pnxA654h@pks.im/

Thanks.  Let me mark it for 2.98.

