Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697544;
	b=2sXFmIDtZOBiI+DRyZNrNV2VcuBVTdlcyphx6CQVEcYv4a8xgluusOiJivHDpTAP4xr8
	 W07pLDchyIi1gS8z0KrlGpQ/uw4zBDJwgxe3AGRO8ha8tOw9U2BIsWIEnnVxKnU4dJUgA
	 sN2OTejh4dKrGEl/Y+DgBmOMS0F1BTQs052SWKjhax4pRE97FEFn01+Q0WD4tU7QME1cz
	 QS1TySPiiMR4Mz9XMRFv9pMg2FJEuwTHmndX528pJFPG2Ay0gHGvshFlX0zR7S482pMBp
	 VOSKPSis9o54PNvGp74CyvPitB7y4zhnwltQWgo8cqL47C2YJIZHCM0Z126Y5AyoTvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697544;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:X-Spampanel-Class;
	bh=iy/7UVuzaDNEuWoblO2SfIw4T2jSy5OD+5ooMxLtPws=;
	b=JtHLI25dnrXVrL9vA5p8S7EITM/Vc57pBlrRTTzNy1RD2VceWNlmTCN5LyWXmj8IT4do
	 5mI89EXNAYnKl3KDfi0zg2CCbxdekjw5VtV13YX4L/+Vevso5eEI5dTSovm/WkxX7MAp5
	 KqWeY2uP9parovsEhxtxAQ8mfrKaHYm+vaOsjbL5m5DOnImMKrZ07y8eYRueWHRSLZ/VA
	 BEfmgowFxxsJylsJSRvKbt1E1lf5sTKJjBcdUTlAIAaOnQDLuHnfR+KRvFmbNMYE3VUMO
	 dqv8usOwQkl5y2rqRIFYx0oMeeRZuXb+C5mIWLE5yZyWAm54ko79gvdmZ+2kw2HFz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=uc86tuM8;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1441606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 16:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1441606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=uc86tuM8
Received: from smtp.soverin.net (c03cst-smtp-sov01.int.sover.in [10.103.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4js8yS1Snvz1JCc
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 16:25:36 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 4js8yR6bGcz11bC;
	Sat, 19 Dec 2026 16:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1797697536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iy/7UVuzaDNEuWoblO2SfIw4T2jSy5OD+5ooMxLtPws=;
	b=uc86tuM8G0RlGTx0Knsl2zJaIV/cP9a4nXmbX3snPeUf/h3ZPwq8cDoVvpVEaZjlhuc1Kc
	+8fGwRyhpVB2sg7HsGrl/6wdKUCd7Jr4yNXA4oM5l27h/kQrfRGqksdQ9V07w1bqsLwlRY
	xrpMpVGXvDocaZFQNC/Kojg56lj6FKFHVEFn+Rd7xOw1SrkwBWLGxwwDw4fMUCK9vP4HIW
	Md01QIScCSeBUMPtJy0dY0CYgzcKjoV9CwKs/8UmrNMen/WJ5857/Rr5I2mZK6gM0KleTT
	MEMVUeBYq3BS9Xe85VnGYFXAkmsqwa2C30oO5ZelSmquIYSm6/hVf4FG4P2Btg==
X-CM-Envelope: MS4xfJXFgxISMMBCgVwFV64u/Y6x7uDdSzJqb6ARvDxF86/MOI0DudhIaOnCNX7ZQJMIUkAfExr3QZZi3Hpseeg1Tqp3Ia3c0342n1aCxrE+DZ+rapkF3So4 WHfhhFAeKHmbOVb3W0ndUNwXOz14RgcOBCcT2QOgpQsUM5GOMQCtEUfXzx8gAfCaCNMSVSwbFiLSwOrEkWjYSb8SrAoDcH4BdjP0jb8gzDX2L1kamJ7vYW+I 2BKd7ix10cuZmgBWavl4ovlARcOnGnFC5ktWno5AwZ4=
X-Soverin-Id: 01a28f1f-8000-741c-b6a8-ef5b72b688ec
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 58A38180026E;
	Sat, 19 Dec 2026 17:25:35 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] mailmap: change primary address for Karthik Nayak
In-Reply-To: <ayP6fAKKKWDEj9D0@pks.im>
References: <20261216-mailmap-email-v1-1-d423aec5127c@nayak.im>
 <ayP6fAKKKWDEj9D0@pks.im>
Date: Sat, 19 Dec 2026 17:25:34 +0100
Message-ID: <87fqvtgruo.fsf@nayak.im>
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
X-Spampanel-Class: ham

Patrick Steinhardt <ps@pks.im> writes:

> On Wed, Dec 16, 2026 at 02:34:25PM +0100, Karthik Nayak wrote:
>> Switching to my own domain, so map the new email.
>
> Karthik also mentioned this to me via other channels, so I can confirm
> that this is legit. Thanks!
>
> Patrick

I should have sent this patch from my 'gmail' account, but I got a bit
excited and removed any trace of that from my work machine before
setting up my own domain's email. So here we are. Thanks for confirming :)
