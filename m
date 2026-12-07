Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650811;
	b=E6DtSsgoteV+6HNR8urJB5EQbYlLFsUE48I8nlfec6ViQEQxARNPNKA2df3Lg0THvMDs
	 1p8SFbyxzoFXLSj00aPDFli3tZdIFD5mrLNze9oGj7u3aT84wwD39bIYfM9IaQzTMSufh
	 71ntW97CTD/Y/5Ks+jnelLsp+7ZzQP4lCaNEA7f7x9rpEdU6PxUn2vYIIH3u8gZ3PjMZ0
	 thsJkvE5F/QcXkFzgvX9w5Pgh+AOyTc2C8pKHiGyBaMUWMYEpYYCatsVCN2ngNQii84s8
	 8TxysrzVxIyu2pQJNA4z8Jh4T7SHYn9wI9mNX4aSJDpuJtNa/SACQKGsHYIjpOlultA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=zsynXVl9cGYD/usSD51ZchfqVkdQPOYpQEVh207urvA=;
	b=0TmouDH/2AXsT4S6KJyYagj/VRrfQYg2CGPrxc+DySa1WOjHQLtb1Lp6nWqQr/2x4vRY
	 VGlVM2tL36wO0CxC+0lwLimgsno3t9cvNLFCN3ScG+nsuQr42yTyF4JKk8o+mUP5J08eg
	 bUfko8Ox3ldzfehyfbYTx1qOCTCwJm555fMkLkJ2HpCThCaJdbK4oSfSDp9Ra0FQWqA38
	 aLsiXl5+LGIy4oTCYZFHlSBCEUecaOU0wx+LJkVjZDpR+kR0jcbpV8f6GT53SYg/1K1Nj
	 MSfbfd3QWww/0DQw/rzNUxIbg3vQiJGVEghopZ5ayDe+/5ULO0ZrrZErt9Cru5Kondg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WKJMPTyA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hRKroSuC;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D6E606A68E
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D6E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WKJMPTyA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hRKroSuC
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E0B431400137
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:40:09 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 08:40:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796650809; x=1796737209; bh=zsynXVl9cG
	YD/usSD51ZchfqVkdQPOYpQEVh207urvA=; b=WKJMPTyAGWqj8PS8fbAMS+tIEU
	prhVCv+H1JROW1OIwDwCToDO8kw2Qvb/Q2YnXM4wEnTpzH0I0pSWwBhRQtV39Grk
	i0KKYXiXx+RWdPugAySAqel3SfwuYz0tZzvHHXPBDXlr1/aMp4RNYDeM+mu1kHB6
	VrRDNK2rKx3dLTCS1z1+Roc9BTpGo9inK1/DbmcgJTjJVGzFZ1bY6T2KykWLxjqU
	2J5KlCgBEzm0FMa2TJdi0Eg7RtHnHnwYwh5ebMsN3ZHEQIXJeih6gzSqaAuyslMH
	LZ5g4Qfflwr2TIcC0GEJpsRY1iCoBTZ/Z/8LRTBdFWnX0FoFJ3dwF3zrq7Jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796650809; x=1796737209; bh=zsynXVl9cGYD/usSD51ZchfqVkdQPOYpQEV
	h207urvA=; b=hRKroSuCxxPgXaVlIbE315j25WA8ZrqDJOfnXvuOOm4Y+XD/i82
	THRTz7ogzprRI+ZbsgyB4D5XLS9vihHNzUMA6NEhRpbqerCioDLUFRs1J/wuRvWy
	BOfjI9wrZKztjQsKgXCdfXYyPbJXN/lCbvYIUOt7k9LDx10TBi7y9Rmxz9fmSEM/
	WWrC6ZcTI1KSYjfh1nQ9UhADEoeOAIgL/VMmn+u7c+byy5Xbbgrb1+FXL4xy3TP9
	hBRMxnkUyLwpvayNE02voEJJK0CjvBavZ97DVVX9KShfqOFpugdBxTU+9SsUOFZI
	SUUOdDSryxCPC9fx06AxS1JuRL3VY824/Kg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796650809; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HUdzYKHaCNR3T3mfjgDNStpUS1ZS5UEkeh/KTeZwujfYegc
	whfrBumecyyVdmsOW41iIC3Zz4dWMtOFtHtoZRPf41f61j9Dhnngl6jMSFcToAVB
	cXDSQjB2MvkQWdmKc7i1j6rpyYmSJrInikEVQ+YUwdXwYHI+ijSUF7fq0KC3HgXz
	qhnueHgInjz6A8qP6WiEru5HpNvXLFn+mrqYfwca2J9qnnrCSCRxnAirXKTkLpPv
	gV9P7csXn1fpWEX8QMI12LvaTLvCBjg+Ft3+0OqemtxLQGNSn39HsB855qwdPdK+
	9rfLWcpsF3QIIMYXc78rob/VFKOIvkMXnm/OrzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xR4iFX9HYwVp7wvIEht2CCmyTmvb8WIql5obCgMGNFo=:M4ldssdoDWekT0/f4qsSND38NdWpOJ0F3qN5N2OHPQs=;
X-ME-Sender: <xms:ObcWa6ycFXmkgjK5ITrznu-5zo4TwEjLoIYbwSH4GRyXf_--I0NO0g>
    <xme:ObcWa9s0WEGami2vty8BR-125xbnOSjC5T3ccchDM3a8XXD20vXMT38kCpRgz73Fk
    7Sgk359t0SsZYYjUjA7pepdxEAqLYUsvUVouPvv95c6DGR-dhEPSIg>
X-ME-Received: <xmr:ObcWa5tLbeqD9qcyDa3W54QaDYr3oDO3y9R-6ypngHCO-ZqUu2qFoFPuAd5Gi3MGWfQRhxDqvyoOHmt4_e74VawSUqThgLXntGnt>
X-ME-Proxy-Cause: dmFkZTGA+UxFFPptx5CIHJZb5kwPf8uBYJCg1T4KipWLIF5NilvG8XaARtrL2acua+Ox4Z
    ioPPKo9N5tDssP66d4duhOAnnMiEGnRn5G/SJMsS7fLRmdrm5T75YegR3lZiLU0TVOGPXt
    V/SJcEcjcnacUCvA9FeLBSbNtQcDKQps4NiYgpkLh0CLIagdFT8JuVd26AHjlcDeKxlKBH
    cqhYhu3vyyA9l/ibiWYSbTVldUnZKnZeet1TOEdiTTQqDjxZ3tOWNZaAMnPVvII5Wnn0vT
    aaEoy7B5Ha/kmV81UVmvKVZUCGR7Knmdwia5AIpm0iJ2RyckJgs/gW2lS1Wz+lGTTuohUb
    cDAAyfslZPI6eVfr0EBHKxyMwSikFKQlQc8+k0FH1ANqzL2rVglHLwG3UV1kdB3Onagx30
    6SG7IHreWkwzFM7hT7E7WoxC2/+hV2yomThXWmbe/lQtTg10ElCtIxQ+YMKeUENAfg5v2Z
    QQ22vTeWipW3GLOavphkmMQaRCw0BbJQw5pMptVFKzPEAJOMLXeh8hU2CNycQ79W3b7KNt
    fGwrkHrMu51wimRfiT/RLBmV2inIgV36AAOX+vAcbeGayEfivli9Qwxdwj3Qst2eJ++HUb
    Czra9QpgCHWphYrIEJL1X1tRkOaERynxC5dMwLvSg+ueIIwgI8AgbQdqM0uQ
X-ME-Proxy: <xmx:ObcWa6P2JAixqHehWXx4FwLmEzyX5KI-wSAxKOuausHxrjuBylh49Q>
    <xmx:ObcWa_3w-M-Un4LtH3vTVJo9Xj5_xfuN3llp9aOpsGqa93YitsU1OQ>
    <xmx:ObcWa-NqT8_p1lTJV5ZXSB0qv3uY8SRptco9t_XnjlN3BBqeoZpIaQ>
    <xmx:ObcWa31-72_owaX9e0iJDrQLrPXzY8E0HGDvDlgOs74cVfppoMyOKQ>
    <xmx:ObcWa10sjjIa5eV39fMeDqvTMOOgPn4lxN_OdhfN_kPRKi2rrlzsfA9e>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:40:09 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 0/6] getwholeline should clear the buffer upon EOF
In-Reply-To: <axLhAERdAK4Wd3u9@pks.im> (Patrick Steinhardt's message of "Fri,
	4 Dec 2026 16:49:20 +0100")
References: <20261122140347.41990-1-gitster@pobox.com>
	<axLhAERdAK4Wd3u9@pks.im>
Date: Mon, 07 Dec 2026 22:40:08 +0900
Message-ID: <xmqqtskp43bb.fsf@gitster.g>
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

> On Sun, Nov 22, 2026 at 06:03:41AM -0800, Junio C Hamano wrote:
>> This series, which is structured in a somewhat unusual way, addresses
>> various issues that are caused by a long-standing API bug that the
>> strbuf_getwholeline() family of functions shared for quite some time.
>> 
>> When they see feof() on their input stream, they immediately return
>> EOF without reading anything (which is good), but they do not clear
>> the output buffer.  It is not strictly *wrong* per se, but it proved
>> to be a rather error-prone API contract, as we see in the early part
>> of this series.
>
> Yeah, all of this makes sense to me. I think the best argument for this
> series is that it also aligns the behaviour of `strbuf_getwholeline()`
> with its `strbuf_getwholeline_fd()` variant, which already used to reset
> the buffer. Quite surprising that those two variants had different
> behaviour.
>
> I didn't really have anything that warrants a reroll. Thanks!
>
> Patrick

Thanks.
