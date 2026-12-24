Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076903;
	b=gX5XXoBJ+O06/vqgP5zuPxLQA+zXuTcHvDRI0FG4y8jc3t8HnqV2h34gx+RUtKWLau1e
	 zzEB25ojzK8nCSlmOu8ggru/YEWtlLV+xcH1jCT2EQiVUQUMI0GnHZlJ/fcIa0IjIPtJt
	 yPWLWTrJ7TkmlpsTgeNXGo4NaVlR8ArCZKQWFk2D5U64FBmKgWaiJuax2deULHbeJoPpd
	 7r6wUBhqcq06SOQOaU8vQ2Xo2PaxPyVxBhUrK2tKXOvzGt4Mmq+qQDL+Wfi/cKsTg52aL
	 8zhioPaQTeh7FR2Y2bPIf2gQ78snKHCNUx72vF++aGx7pfpbajiyo4AkKVaxTGXleIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076903;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=1RoeCN47ZfFMOS/8Fq8kR/AMPhOACD2GJzw24toQOLA=;
	b=nSKhH7DaMkehcZ5N2cLgWeWC1Cig0Oxcr6C7ED3MkmvzMgmDdwMjL11Q4jP+FEcDB9eK
	 U5G/gDcLW9UMfHnQgQBEw5D8H/yGVxKfYbSV3RlxgNTYK0cwu6EaDn4ExDah1Ef5JCr0T
	 aKPLVCPgyht0UEeLcyRgQlPBBkF5p7giCLihZAeTrT4unc6ozbB0aut1yBImxvzbODcYX
	 q6V3q8F3rfmmBtSCwadj7qE5VdSwg3Ew4RvHpNB7g4whr57TCXcpTHw0oG2xn62bdAnV9
	 phX/4gxHSPCIGki31GByeA2WnJpd69dStXeSahKABORX1/Oyk5kahZCSj6HcLO63bXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hPMTYo1w;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RIVImYvT;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABCC606A31F
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 01:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hPMTYo1w;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RIVImYvT
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0B0467A00DA
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 20:48:22 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Wed, 23 Dec 2026 20:48:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798076901; x=1798163301; bh=1RoeCN47Zf
	FMOS/8Fq8kR/AMPhOACD2GJzw24toQOLA=; b=hPMTYo1wkNEeGkAh8H+wbgigPS
	UvbRbnO4KkrawWiM29Htf9+amfXZ70upwR3c1lJtlrUIQnr97Ag4auf5h9MI/Ttu
	2PrhWqZnXdoMHRnXvTGIfa/OO+DfuULOfAHjsIuTDYPMP3CVZRUtjAKfdI4H2A2Y
	kDREWCK9R0xRgAIIsHd4cvh4gDjZe5W//oVNmMgX4Mgu/qkORySykDz9VsuXJQ/B
	QsMUzufD2+103Lz53HnyzutAH+K6yy/ED1GOMF29LEkLKtAY6scFndqhYyngU9vn
	pFZGBHqvSQYABmmWkRHu/O7797NKmhTd01dXTVHYI7hXKY5wiOD8Z9YxN6JA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798076901; x=1798163301; bh=1RoeCN47ZfFMOS/8Fq8kR/AMPhOACD2GJzw
	24toQOLA=; b=RIVImYvTXMjHAUyU+BvtJ9sF2pr+MXubpCSyZX8v1hYHLWwChKa
	mEoNF0MIBbE/OKBx7WMusfQYL8cVDbV5Z71w64VZ0JqZD5f6pFKUHLV/Rc8Iyqm8
	eilchirwwOQvzOng8ta+k39bLct1zC1bwY4MGj4Iq3F9XTkqafLEHiJ2cPFuVg7i
	hM8wsXI9bPq7+Y+L+1jjSriLdA1QqcWKMxVJLco7uMPDVyxuyyBRNSuGu241Ta3S
	lDMSgXQCF2XEXmxVzkMMiHfUgvC6+sVlTYPPXtMWvaIHd5L/vfTG3Xj9yIhDBsd4
	ZUConPsNoj+9pLrzmuTGo4JcRfUwGgFWBdg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798076901; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mh+rpKEl3IwRWw9J4Y85doqMJc92OTYsJrNObt0XeZTm3Fd
	mBinLK3nug5CWl0DBf7GnQM0cvgfHmLLPKkcYtYxUU/RHCA9+oRVfLS2GitNBtNw
	xhuRhmtoOanxQWGtWt1HlNRoSS4BMm2txx3xIschKJ8DpdKLP3HQo0OHxnxXWJQE
	i+K6+r/iCIEGcD15ReC5WsIHcaaUWYlcHi/QtNzyOmm/rAKQNyA3o7s4lkCuFKf8
	ebUAFw1J0fVh+35sqMbN//yMi6v8/BJ/HqQuMAZswDjtiZewZgXt26ultR3Cv1DJ
	Dxh1e4msc6xpsZkqw8exweO+hNMFEEfLuzLBvag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1zFGE0hFyynz/g8wSl8zAkOlGytR3hgH3aLnOcsE/tc=:EkK7oKTbaY436wm8jzNFmEvXKPN6TkZYW/uZf+0NdOQ=;
X-ME-Sender: <xms:5Xksa67mb30OYtjRAxaDm1tXvhZMBoAwHBr_YaYAur5hlbcJPQvdbg>
    <xme:5Xksa65MfOHOdSUYy14nnXgYt5be8l6Mzt5uNpv3yVbIfim8TjoNCHZ064ggLOBOS
    HwOYCnkstKKrnoIUe_d3pYHfQBfFtzdw32T8U2m_CvkfyXL-CcU_A>
X-ME-Received: <xmr:5Xksa-cHI7EeEXUFraDA4Femr926OE6OJ4zbBppt3Ft3MRk6whZp-0lQId-LZxkWSZM9Qr8D5p0VSDwl3FWuug5YJtdyHP7iJw>
X-ME-Proxy-Cause: dmFkZTEodYIZineGXOhjlGxaLriyz6EWXPWBcNeivtNJXW+yBuXuVF2/yGExIX6ziJn6VI
    hLdzPAsSf4S1cCHaLcuF48Gd6ZygX+Alxw7rMICO53ndys6GxtuGzoO71j3+H5yFFExDpO
    FjdgbiE2MEzoiopJ3aOExJu8jmMAAr8AGph9b7R7+pE0GQvI+Sb9559zfAEXWRGE6edpUQ
    toE2I01mTYYUIEqhkfF/xCzJopdQ2cjyxDbwvLcKgMB25xYJXLWbQR/rnc8qJ8Ay+qPOAF
    fBZ1iLf1EdcEhE1kdVPxRKP14gVmnmQVHBwdSVIQkkP3wsWq5mCLVYShMiYOgceHNKuuCw
    OI1GnV/vj6rlmLm/lkkJf1NRo6EoCP9ZdTCLweQ8PLIE9cSusggWn5rso+QiokQodwQHR0
    fBQ2hiXylMR6SoLu5c0k3Ns15i0ilMsrVFymujH+gxwnGB8doAcHCvi7CWyFPRVCLZzKUZ
    KHzJmRUMh9pTCjibDwEgqy/EPKMOK7mRq8Ro0P6KAmQq6rJ/KR9GYE042vCXwnkZgZdaOU
    VSZMtrwYvJGyUjUhM8H0+/uSiPIIT/s/H2APNMtaySN12Ra3dDGWiV1aT7mqmcjYHGSF/Q
    UenkNKMUIYVD9PApSV3KiU48wdK5qd84ZbLMISn6KFZJ9TIjm3n84OAMeVHg
X-ME-Proxy: <xmx:5Xksa2D1F1lZqDAHThV7aAXCPsi7azNc0jftLiy9Z9aB0gDWV1a39w>
    <xmx:5Xksa5_vaJe0B37A-SlC_cjLn9lP7ltj2ilhilc1VpLouJVFeAscRA>
    <xmx:5Xksa5IuIdYPoRuqtgF81_514u-Lf7r91_7SVwyMLCpeCL4wKtTGWA>
    <xmx:5Xksa6gTew5NJCGL7XBOqwvTLiPdLa8z8eMzJbcWzLKJxGTpjG14jA>
    <xmx:5XksawZFCXV4WmB1tvBwDjrp_jUfQv24XKiyAJdJThaHPoXGi-hrDG-0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 20:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: ocampeau <ocampeau@proton.me>
Cc: Patrick Steinhardt <ps@pks.im>,  "git@vger.kernel.org"
 <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
In-Reply-To: <fMcYursXND66YZSQTdHL9PFotm3GA_QxvrQzUlveFvAEHMjGOxI_WwiCuDs2nbC4LBNS_NXaTL2MvQVgQ2tGhWBp7VjDD7CM1g-NxLbf6vU=@proton.me>
	(ocampeau@proton.me's message of "Mon, 14 Dec 2026 16:56:55 +0000")
References: <20261207185818.55404-1-ocampeau@proton.me>
	<xmqq1p7rui2n.fsf@gitster.g>
	<Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
	<xmqq5wx1oimu.fsf@gitster.g> <axpthk6CQF14p13H@pks.im>
	<xmqq33s5mjgs.fsf@gitster.g>
	<fMcYursXND66YZSQTdHL9PFotm3GA_QxvrQzUlveFvAEHMjGOxI_WwiCuDs2nbC4LBNS_NXaTL2MvQVgQ2tGhWBp7VjDD7CM1g-NxLbf6vU=@proton.me>
Date: Thu, 24 Dec 2026 10:48:19 +0900
Message-ID: <xmqqecb7a1p8.fsf@gitster.g>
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

> The `receive-report` hook is the only hook that runs after the ref update is 
> complete but before the client is told the result. When the default Git client 
> is used or when a user wants a report, it is the natural place for a server 
> to finalize a push. Adding a new hook might duplicate the functionality.

So what?

The server operators that rely on existing hook would be relying on its
behaviour, when it is and it is not triggered.  Wouldn't it break them
if you unilaterally change the same hook to trigger when it used to be
silent?

You can keep the existing hook as-is to avoid breaking them, and have a
separate new hook.  Unlike your proposal to rob Peter to pay Paul, both
users would win if you have two hooks.
