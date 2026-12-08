Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740085;
	b=Vpmug7MKJzBCiBMsUOJnx7dLsBPvS4d2eQQmsWc4hy5EW94KuRKbU3gbS26l9JWwyiOM
	 DhhkoKobnH2adbC+cwRL0iBIXejc7tBMArbzfGZeTof6R6yN+vctoA/VVd9PpnSGx5rjb
	 ya4DZA9vJxc/eceMwj6k6geNSdZ9bcG+f3mL9z/zORJKx5k8/w7+cuILdNNRBPABKOUX5
	 DuBFecYu5f3k/Y+REUMcyYnhQg8U633bXaT9ixBJqwkVLMW2zzmI6onDkdM++cEWoy2W3
	 gjZcd0eGHbxs2q1Zt06Kwtm837Q71+re7Tmwd9IcGZ5qQRyrFwDGNpcyYYPXL3m6KxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740085;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=BnS087o0+zhpvqNcGWFXCpEAQqOh5tDgn6SpQpYG/qw=;
	b=kbzeihiOhZvj3Oap9ihT5k6lLuDn3Dx8qPxG6zlp+IK3G3Xdv3OET04IJOgdaxRe99Up
	 vMkhic7uk230f0NXCum7Yk2KASUPHC/AxUKFtAp8pdOlJ8XujQCfz9eEo01mnvLwnMZgY
	 34N9jN2hbPCEETHEBxS23ZTSzveQBYgPuAS/GwZXBVf0ZEt6lXuKEeLgAAYDDoBtBbaTi
	 6UOH4FDj1eQjZeOqXzUrcy8GOgLDOyUB2bRXNf5rqLaLzNO/GBO6sVkrnaLfcm2w5BIBd
	 Ven47OQnIw6ZBtV4s8L9JttqH2qjXiGXrWBvKCbzH+Ar0NpDFPq7vnW8UmzwvXA6CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bk2kiyQQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yrdy0X8C;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82FB606A33B
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 14:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82FB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bk2kiyQQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yrdy0X8C
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id D64891D0008F
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:28:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 09:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796740083; x=1796826483; bh=BnS087o0+z
	hpvqNcGWFXCpEAQqOh5tDgn6SpQpYG/qw=; b=bk2kiyQQ4MS1TFjhgruKLFjElK
	zDG/T9cTZQTwqb7apca6NWQ4IiQCo6vVQaOo6RCkx4V1VuIkJ3P+hQMvxIM7qA9W
	VnSUbcQEGURCGpzMyyfgpwIm/89R3ZD0Yjm7W8/mAiC3Zp3YcvFU17kFCborPjbX
	n6jW9SjY8JWdV4/0whTPoMPBAkuupHgBzjn8G5tbYAzgSQWqCGI+8gB8toaqa3EI
	fMFx1+0EmAFjlubMlqsk++ZwJb9JZKaAK1qD3Zm79yk0H4wV67/4ODajz0n/TPHe
	dFRj70porgSjMYZcWhLJyZAYwMaqFJAK87Q5kOCXS9dJXVsZBE5K0dOHhrmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796740083; x=1796826483; bh=BnS087o0+zhpvqNcGWFXCpEAQqOh5tDgn6S
	pQpYG/qw=; b=yrdy0X8CCJV86JEj0/i4rtknANO2myN8w8ctmYwT1XODv7lt36w
	23dH7t/tMnuwlYn57x5owqU+IW+MDztM5YGdE0BEqIE8hyhGYdTqey6y92aSod+0
	46S74hLSCsR7kJRM5XimaN0UfzLQ0sSdM3Npb4ys4H1XvvLguiQ2QnFCiDd/qSkx
	alMaw8GTLpmkdGAZeyS9YP6+hvIaB/I1Rkg7py2s2uTDAwEVrM1LL/AhfYyxzT5Z
	bvjSdBIYAJOTO6Sp4mTUqu6hQ//bybVlmSHaMlC6mXzx6liknG0TE8cJw5iCutL8
	6n+1CtchNOorHZ1+JqGk/igsmHmGMCfOI4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796740083; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:r42m5jltX8gAUDhu1ZO+IQ8jvl4etkXX79JcjajHLECZ1rt
	F4HzZyQfV8OUHyFcLScXlwVmcQpze/qq2BnZrHTaJPpKLDUIFHOvdOFZfP17iMRF
	QJfPqlh+FD+OyNk9Q1EvJo/RM1NuqOxJBIVZoaRNlWJ5lA0O44kVCoNCGNGN5OxO
	6Y/1vpKIk2h1z2x8XA4NJCCSFr7wqo2mu6HcAPwIWCNwMhg6lIDWN/D8BMUYSdJY
	JktDn1Od/htS7C2VQw6ZiAX0RBSllQ3VauIQrFAn7byq8SIpJHZYlvYNpOJTqwOA
	xrWWRNQuz7DGey+xkSyQV+ORDUz0fcelZkJ7IbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:DBf+2Kdvshb8BaTyh9o6VvCR7SEU/yp8zf344xL3Amk=:/ml5UWu9gLOKGWdWNGCBp4qmT/FcDOgccmL8Uzraupo=;
X-ME-Sender: <xms:8xMYa7C7iN7buw5zYHHczWg5U9SADmPLXHL-7GpStPidGKltWz0Jmw>
    <xme:8xMYa4jKRqLtPPgMPEu1OFpGEsn7AuROP6MJVjLVKBsq0ckk73almGK22UPyPaZXS
    8xFamLpVSr4YfnMljde1797O_W3oGAOcefC1vOaOZknSdTYpAeRjw>
X-ME-Received: <xmr:8xMYa7l5ZMVC0yOrn5XDBIBoKTJAqkahwnclHzXbtC18WOfmDT15b3Z3fCzjW0_IeG97uKbhg-OZcFJga6GCflMTBTHOblPOzXKu>
X-ME-Proxy-Cause: dmFkZTF4T4Sf+tDr8n4JtWSsFfngciNhw/OdCwff/Rf1UM8mVCBJ3H2QmuEHqyG4QurAys
    gm8gxEKEmN8tLPR/J006q4gmLk/Lu4ufXFbfJ00QvD5t/7p0aPmDVV2GAschMi6ZCjk12D
    Ufnx0E0bYrzyFYATzm7M+c/KeHlABHmJKCykYiwOhNp4pZMznZ2FK8mqlv33VF+xP3L87v
    w+q27v3G4d66JrFyBxseuAk8KWHYzDxZLX2Ch/qaT/u6TxR46TNf5S6R1TErQDZRb3KIi6
    r/MveM9kk1c21csmj89jylxvkDF7uerkPxrBfU+nL5g8mQvxb667JN62L5CGgIfLCjc6Mc
    8APjSwcwocFdgt87H2Dnq8XCWx6SMPmKNQD1teYdg57UYQNjho0JxGmQi/c+0HjEc0PcSG
    SUW+mCkODglTH4brkPPcq1VIWF85AibVAIqs5C6kzsuo79yj3M3E4/Ww1+On/8tZipscBb
    rl3ZD1rORaXYqqEnp8srvTqQtDrllFXb51Q3v9ItPbHEvdaqucyOaFtz3p0RelCyyXEWwz
    IqWL7PS5IrmEeTcqFSCkNbl77Mdb3acHcxIq5gqQbpIb4/sWFseHz0MfzAZ+unP5jBPdti
    YWzV+IuWFrPipQPjj77rtgkxEpxOWM7zN7PM6DqT1xCUyUHxcjX+PpnHCEOQ
X-ME-Proxy: <xmx:8xMYa8oX0M444WwEexBdPH8UMw51M4QKK0cWtbw7gdh0PBiw7sUORQ>
    <xmx:8xMYa8HScsuLM0PST_0iU5PGDYT4fBLnAf7X5z6UfmkHeCgIdE0UGQ>
    <xmx:8xMYawxwv79OUjbobdHDl6933ltBmar-qiLS2_QH5C2oPuZrw8RUTg>
    <xmx:8xMYa5qQKN7IuTN-py433AjiMbd0XD2-UNAspujlF2yXXdj0pHfAig>
    <xmx:8xMYazGhYr2YR0hYDWRTe4QWhA57RliAUVB3MWRfYSJIZakPJ6Wl_w2Z>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 09:28:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: t1600 long test seems to have been broken for quite some time
In-Reply-To: <axawMuueyfqHhF0m@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 14:10:10 +0100")
References: <xmqqy0a144vz.fsf@gitster.g> <axawMuueyfqHhF0m@pks.im>
Date: Tue, 08 Dec 2026 23:28:01 +0900
Message-ID: <xmqqy09zx2xa.fsf@gitster.g>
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

> On Mon, Dec 07, 2026 at 10:06:08PM +0900, Junio C Hamano wrote:
>> When t1600-index.sh is run with GIT_TEST_LONG=true set, it fails with
>> some tests.
>> 
>> --- expect-overlong     2026-12-07 12:53:26.707855134 +0000
>> +++ err 2026-12-07 12:53:29.355848370 +0000
>> @@ -1 +1 @@
>> -fatal: index entry path is too long (4294967298 bytes)
>> +fatal: malformed mode in tree entry
>> not ok 13 - checkout rejects a path before its length is truncated
>> 
>> 
>> It seems that the breakage happened some time ago, before I went
>> offline.  Bisection (along the first parent chain) took me to this
>> merge:
>
> Yes. But isn't this already getting fixed by [1]? At least that's what I
> started to pick into our pipelines to make them pass again.
>
> Patrick
>
> [1]:  <pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>

Oh, yes, the message mentions exactly that --long breaks t1600.13 so we
are OK.
