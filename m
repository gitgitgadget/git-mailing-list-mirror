Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138230;
	b=IxqiYCb03QAJE3qtPFgUKG64cpSUfI6JG9UWchIZUOWZ4jxdRvZOX+8S0S48Ha72bDui
	 ixbSnCRlZ4raGBhSj++M2Dlb7uK0c97AAe61Ty7PHxUo46hn0GcU7q3P/MHGVu9XBCo1F
	 6nHEIB4oOgRer9RaPOJpOtqdWdGh+HQf+pePrKoUCMmaM1EyJnIH9SRkKdFhy7a4+oa1n
	 M8HTDtTt5xES1phM3CBlwe3rDY2LOg8Y7g9sk/eQY7AKjkn7S98m/eoU6bbkTIDkwZ+Bx
	 lDhVLNvszT7P1BTu15FoONR7Yf5jfWMfiUI//wE6+gRyUNsXB2xjLsqr0ZoTfYiJHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138230;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=VLGboet31B+Frhx68LuP2wfeweBF4LAWsbR/j2Q8enQ=;
	b=qvnaf13aP677aLPN1PEfjJU4TryA+8jfUhdSG04IZaZTU/dxCZLBSwNcHbjRgWiJsMNU
	 +GNfjM3ZmIwigEY1niERThl53c3zDRrGJKGmyLKZxgP44bzLrvwn8U57AsLpuzjw7+NJo
	 s8qi+fB9k8Ig5atrikK8F15zZfRnuwLaTS3eQOWbsgKSHoOTY8OLtMZUbFIusJGxbsowu
	 RS0lx3DwIm89RS0d/AgVHI5sOFiCogAwWreBwgrblwgM5pWtc9c6CePyOfHiB6nAw3yTr
	 PmAPJ4iI+ksJz23+pKrmuei4tIzkUi07OTLqs2diGNGF/uBlpREAjJmFGVNKxDBuv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=SFQVHm1q;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IcaaRhcp;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7FA606A31F
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 18:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=SFQVHm1q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IcaaRhcp
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 41E767A0146
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 13:50:28 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Thu, 24 Dec 2026 13:50:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798138228; x=1798224628; bh=VLGboet31B
	+Frhx68LuP2wfeweBF4LAWsbR/j2Q8enQ=; b=SFQVHm1qV9EOpiXI/4GNSv1NL5
	MQZVE1ANnEgDhgLYiTCClzrzmVIGAtXEZdK8aT9dyNV6acpw4IdWASegxRJ9C8Ss
	f5uEpMY2Ax6KBl5O3RRgBwOyWBjKIEOeoarIQTrG0M2/BuOm1HyXKkTf2/UGdP/O
	ARtAJv/O/0lckcqlX0w8u47zbWzWQyOocYieHWR8W/ceu9djgpupFvgeyPCObbvr
	PDB2N5X9AG6XuWPYBNB3DmmTszKB+7hgXTs5GuvCgzIR+hUKP+Mgj6Hvd8CI8dC9
	9qyUcbyHUEUGiAmT7x7r9qMpbFvXXUCxdY7eTlLWetrQ4vlMAPmQprGdD6og==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798138228; x=
	1798224628; bh=VLGboet31B+Frhx68LuP2wfeweBF4LAWsbR/j2Q8enQ=; b=I
	caaRhcpF1N2EFDpiez37hJWWWqNR76G1Pcx19Og8FzWLy6VkD/y1zi3NRnfkC+ZU
	TbjndfDQLtcjEG2+Vxsm1wyjI1q52qtuRS0Fl0BoMbGXtjefgynVWoxIRxKquF/R
	jKvYD8IlJOKEJt25VVQuzPRjFr1+aIvKeI110z1vPie5FKk0uQ1msjVY5858erHM
	q4qFTHczUOTFO1ePndrHO/lsjktkYr3CfLO7g1XzAohE0b+cnXpxN5N4Yhe35LnF
	YLvwLRUdStLAGD+KZHkCwvZBvBXcutS4RFz15IEpVtKwPwALvp5bk30TkwYP6yfJ
	bS7gCLaNOh4oKEtCsW7YQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798138228; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AudnWX6eE+GAxw3aP70XHJSh04ttcRh776HaAKgzWjN22L5
	mVRq92iwiYX0Vmx8JEd8p/s0NgKguEUyZMGSiitTLlAYvXwfB4rY3kBtxKs2v0nJ
	YlQVlB7xPJ0qg0/27uDqaKUpdDaTm1DsRUOGe0rCA/gN5j/L393einlU1w3OVeyl
	aDL1sW0wl8dqIOUZ1iDFR935ad24YFdwIrZuq8umWB5744OATUSyOeupvWcVIUqc
	iUQcD/PslPXSJascCkvJs3EkOSDUGA8FFit6wt2FUZJdsfdIOG35IFcr4wYzxueF
	wPVoVnkcjdEBzup9MvO7eqLgO0dtqQMnBwiQTqQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GaaR9jTUNM6KUMIG/93dml3ZMyWj+1Oa02MmEB4hPTY=:OoxdEU+h+7Jod9KWsj+qRIzfxd546f5UINEZDL9VD5A=;
X-ME-Sender: <xms:c2ktawfxRyxTVEpI6hKynCHyWnqKJ3cBdrOXhXu5iYn145VJgCptrw>
    <xme:c2kta9C9MJ1QaG0r_Oo7y1ufDr1Ud_H37J5rRaK7XXR9uST-eGCQ-7Bc0uLF0e-on
    SMg13WMSLORvslqeSYmerbS1UiKB3Ie7LpZhMYC_JUjwPHWfK3Xtd4>
X-ME-Proxy-Cause: dmFkZTGBtcwC6FifevcYL+3W9Dp9Iq0SKhL2u54ZabXbIOnv64pRBKWa/YAgLZUNc65gnm
    ZGeheic30+Y2qEDzsclnOGQCSosbgqtWGvfZK6rHvZlPi7uG/GSsWjmVNfR84PgS7JeCHA
    TOjm8TzAED5woH0s3x7FHr77osvDoRuPH3FDcL+Rt162HXqo9uo0uwVtuDbXO3jDQiG8gd
    DF7KUAgbPv4q/YYx5egpa88f6mMdyO5vaZ4K86Ft9T9FbtnXufAhMiYoyKMvnJAV44VWX4
    rx4F3PVKpaM8hWxKIl835kbRtrJKnW9nTiXWe3K76KtX9Ue/5jegTpFcWM1MQ78cJuT2ZJ
    A1bFQ5mxlnf8FZCs2SOMjUE/6tMy0uMRXAPeS0TkNks8tCOmPeI700cmvHnqGgY1aacYMK
    NJn9a52ZkD52g/ZfB+Dkoz6nIpDg6zwZyvpxBMDnrjlkNTepbtitNFEHkwBitBqBPuHUo5
    +up/u7ygqbJlWfCdLB99ZTYOf6iMv+8QDpcb+qZHKE9rZlD2b2FGS62ffcdzUZw9FHnrmv
    lJUVcdxXWaU6IPkkENt4TtF1DlJeC3YavKDx1lR9W+yEOhWnDClinPlbUa3DpjLBFqHTNP
    n1uUJ9TSyAJk7ctbT9CfXxtwKLGZT2UgR8DLbOpDs1cIiXZSF9dzCE04A2cQ
X-ME-Proxy: <xmx:c2kta5JcxKVyd0w_rIvvpPzk0yDnmapsCihXA24bqMKUaVrPzfmbVw>
    <xmx:c2kta8ARwFz0s9fiI4iaoxLIBetdVqVZTofksKyY_0PCGQKV-gR9AA>
    <xmx:c2kta-qPS_UTJbfkVyGPiclXBqp74rI4v_HwIofo_butxT-cwb4qLg>
    <xmx:c2kta3iMA1p-RYTjYSPHSFPleqcbGPQlZnec_Vj3ZzATnr_Orv9nCA>
    <xmx:dGkta3Q2mXDJFnA9-Vs4wQyRW9Gj6Taj65A65sbi4yo1rOGLjv1IYHW0>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 7DDDA1FC0092; Thu, 24 Dec 2026 13:50:27 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:50:06 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: "Junio C Hamano" <gitster@pobox.com>
Cc: "Patrick Steinhardt" <ps@pks.im>, git@vger.kernel.org
Message-Id: <4ded96bf-5597-44c7-9f28-acf6160a120d@app.fastmail.com>
In-Reply-To: <xmqq33roll90.fsf@gitster.g>
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
 <eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44> <ayJO3_q6dfaVtBwp@pks.im>
 <xmqq8q1pz9pj.fsf@gitster.g>
 <2db0dd13-55d8-4aa9-ab4e-e85845ff09e8@app.fastmail.com>
 <xmqq33roll90.fsf@gitster.g>
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026, at 7:38 PM, Junio C Hamano wrote:
> "Wolfgang Faust" <contrib-git@wolfgangfaust.com> writes:
>
>>>> Also, it would have been great to add a range-diff so that I can see
>>>> what has changed compared to the previous version. Like this I have to
>>>> manually compare the two versions to figure out what's changed.
>>>
>>> Amen.
>>
>> In this case, because of word-wrapping, the range-diff looks like:
>> ...
>> ...which didn't seem any better than just looking at the two paragraphs
>> side-by-side. Possibly I should have manually created one with
>> --word-diff?
>> ...
>> Or maybe I'm overthinking it and the regular range-diff would have been
>> fine and helpful.
>
> As the change is on documentation _source_, you could have chosen not to
> line wrap many lines that did not change at all, and instead left the
> right edge slightly jaggy.  It would have prevented issues in your
> range-diff, no?

I somehow got the notion that adoc files were limited to 80 columns.
But "git grep -E '^.{80}.' '*.adoc'" shows this is obviously not a
strict requirement; I think I started by style matching the existing
files and cognitive capture took over somewhere along the way.
