Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631837;
	b=NC7/s/iyjB7mefqpUFU1Q4y+QcKQ7+c/XxyJuaIhYu4HHReKQbnDOf0te+4FWuweVpbY
	 NZIcQAxwMGIkBjVYS6DDjXUBCr3JuoKjbBAWAD9TjEOn5llICVHSUOQk4xj0xIKqJtl38
	 mr4yprtFoGNrpFfPzfimeap1ZaoeP13iNU0Lh3C4CEm+ij2Qq0XJYlhmIeNCv/3x1Olfk
	 THoXUR8xgXs3gMFaktVkwcz8utEMKKHewP2eErgF9yN38fsauRELpkseVJch+hH+NNJHk
	 hnN7zEVSgKxkJ8J/qgdjM/KzY5ExJZRDi3xW5qD4MnVBvogs04LhhCx4zeLTBE7iq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631837;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=djuoOwISdBdiPRjZMF6B5C/EqaVkqULoIAN0VTjrpXY=;
	b=COu9sti9yuQO/waclSk0bg7PYtuT+G9xX7WJXfJav2LQn6yD56z1/9bgNPFSIJ9ZYSWk
	 gz4UO1XKXF/+HSVcvvcysA1YoJQUd/ZPNVZcvHTFAJIbnGM8x2S0DJdakFZlNmebhCXL8
	 kTztlLYum2ZqJCqufZjk34/81TS67HTeoDBapgvtUfFo6j1I7KQwFeC3aGIyXKULF8Va8
	 PD+ZbJ/AfpuC6qnvVjuR6A62HV+L0UWkvvZIw6geFN/Fce8E7fsYkhIR8U314EaQobEqC
	 SIhpg1ev/8yZPzkS2F69DmL8a/qz63Mk6/hDAUWXF2zqIYDTKsGraFeH0+UpS+w8TsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ggXqit2D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=091BKHNg;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D0C606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ggXqit2D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=091BKHNg
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 838CE7A0151
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:10:36 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 17:10:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797631835; x=1797718235; bh=djuoOwISdB
	diPRjZMF6B5C/EqaVkqULoIAN0VTjrpXY=; b=ggXqit2D8snYKSvyuv4nlOVKTn
	LGZRamS+8SGUwwBwfITIlc5kjUJbuaCp2nk9TenLeQjz0T2n/jPIH3cmisy8V5BX
	LsVG7fyuRGX8n8ArJNd/n3IKwhhe8VrKzRYx09qZRJaQasbxidZAHNJghkklL1uT
	UmpDdJv1t9IFtUFGBjr3S/5RKJ27D0La21SGMAFbZPor5X84ydhCfewocIqyX3Bp
	AMqNZTOHdaIiq9z7VEmAQjVixRxS1LmccVIoSdmwcV2j/ifPxK0Uj4HNEl6FQnWl
	eR3v0s6nc26EHUzv70nYzpYHta7jB2l8H/Xang9d7RMfpLASi1thEN3raB4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797631835; x=1797718235; bh=djuoOwISdBdiPRjZMF6B5C/EqaVkqULoIAN
	0VTjrpXY=; b=091BKHNgVJPSMDhPkQdduDPSyxfZ4k6Lkhga6ywVnVjkKeeSD89
	AxI9Hv5isJkzu4Zla07FpR5iHQOacxvgjzEr1I1WXscGXELZWBFsdNltm2U2C+bT
	J2c71QbyD2kqFUI2WNk22Wvu+kVjJ0WeaQiTQ+lxZPkf3bx9nI4tOo3UTjH9r+IY
	MLpogwVzRYTdT73+E6OQ1wNhtdY520Ddf0naGHrqZNgwCJN7eQASRL4/y/OMb+Qd
	7RtcwsQ69U6AkbRLJ+g/PoNq0X0xq1lOJIk9LDk1AT/cYz0S45q/oIg6jVslsAFk
	e6MNKYJH1QX9Ce8ngyukC5gCxBbSv8xw/pA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797631835; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bl4c0Hg0SMLHEhAs8iDMUw6t5hM/RkYktLdC80T2QmSN4eB
	bRbbnpXQjsG4157P5qgbxPGp+0wqklfDIDsuFjV04dyXjOlYUIQ8ABg6jYdTCRwu
	gqt6hqPYn7NQ+3DQQWbuyVFHzY00V+xFYaYdQI8F9qmZ7K++ESXeOjkna6eRDmW2
	HtuSdZvHo/XBtzMuMdN8q3ddfBdJ7OUqqTIzGt80PfTHhVhJqOK/FPvOQgyE9Wv5
	TkcwUYIMlcf+/uMb/Lx8VNAAVXxGz2OhJBf0MpQbUUcsM45l9FIKqUHqZhjX0UaV
	5N5+iirEqyEvS7ivUStNzGOPMdUDldMKDt9yTgg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:J8gS62PIhkTk8c2eaW0qBgRjb4TDENgy083Yx2mXQ0A=:b6rarwjP45+72lu0iRDbRPbye/qCDTdoZc3WKAZmfFw=;
X-ME-Sender: <xms:W68la9kx3Dfkw9fe3TSj3EXumyooRVlmPT0u5Dv6gwn_IxhfDyLZEQ>
    <xme:W68la7EzZL6ZDRSdeEIPS7LVO8bOjS-N6I8jqCUZCqyKTJn2JhKOHKfjPJ5bZC5zo
    -YMt4LsNLrjGOL_eS0X6oOSfuu8hAeS7EUEUaD3V_9KWOaY_Mi266A>
X-ME-Received: <xmr:W68la17kiiddSdSpCiW5UmOaQ4o1FvoXd-ZYTUhdYclNiY2IxBDZNa-qh0kx7Yel-6NHXHVf3cWpRaVa6lacrkRis2CNzxjQ3Q>
X-ME-Proxy-Cause: dmFkZTF3+aKqojkKMAy3XWa6OcaFMZmbPRZ5rnwxTi95Jmtyp7ZAE1pfsypwuXLKQfAG3k
    jdbtZhKFq+AOUe98FTyur1bHRqDNNJhMkRj7YItYSiCcP26YsbCUPU/Fs6S34h7aq14MiV
    BbcgOkfKB7sW8ermyUnDigH8qd1OiugQdpfVJesH2R2LXLM3597bDKCOgNYdargbqN8Rw3
    SJcPe/b4iAEgPMSBYYURihjGaF2L2x9S5w+ZFpj5Uu8+VWWGNO7avu74ipdiG0AYn/cYgS
    R/KmFTSM+6snlEY0qGujV/g89/icI3Sb27992AVC7woPXUJZoWkYL2NhbuKnjmJZwsMJN/
    rFjO1S1RaX3jC34AmwIu5rN11MhuRDQ+/zZGOIzfzyFv7L3sB96nPA59InBY0g2Pyc35Vb
    xl2hjcKSGvgJLaPf0kWDrONFE7n4szJVY1gH56Knx3iKazxEywEivcKZkem+FL2m+Bxksf
    FEd9ZsUHwMiyR6x7BkMm2Hvl7/V2/GD/UXWzBrl3rtUmj4GicTdQOO2IXisFCs9EaAuL1k
    KKnn/TGUFcaRdGJctMLdRjQwmpIJ/++YBxHJNEDDVXuNxbC38qXOiizkgPi63oOkxzy3YI
    McMbn6P1xDEC364RFEBoLaOPRDxEtNFmqpB5GdB4EXwz9cXbtipj/xu02Aaw
X-ME-Proxy: <xmx:W68lazkepzgoSq9WvMUYZWR4qijU1cSeOErcl4_xJiWWETO-6A70Sw>
    <xmx:W68la6roj9b-G1rLyqxKTTX8AOkFPCQJtAK2NksAITzJRRffDwZTew>
    <xmx:W68layssVOEGTjs4qJZM7YbH3yT-cm1HTYH9-fS9AI6W1sHUL3PilQ>
    <xmx:W68la_HLAwZCG_PxQEzxxPAJB84kWiI3bDMgKyTCQv2X7Ix6sSPnIA>
    <xmx:W68la-Gc-a9_o1eYYpOheOn3apsQ685pudusbCjT5DiWyAJyGORuSE4G>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:10:35 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>,  Daniel Zoghalchali
 <daniel@latchkey.dev>,  git@vger.kernel.org,  "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v4] pack-objects: handle missing objects when excluding
 promisor objects
In-Reply-To: <93d7a7e9-0b25-456f-9f7d-7ced5d5185b0@gmail.com> (Kaartic
	Sivaraam's message of "Fri, 18 Dec 2026 17:34:55 +0530")
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
	<20261214-b4-pks-pack-objects-repack-links-with-missing-objects-v4-1-da40a079ad3f@pks.im>
	<93d7a7e9-0b25-456f-9f7d-7ced5d5185b0@gmail.com>
Date: Sat, 19 Dec 2026 07:10:34 +0900
Message-ID: <xmqqqzfensth.fsf@gitster.g>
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

Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:

>> 
>> Changes in v4:
>>    - Detect corrupt objects.
>>    - Improve test setup.
>>    - Link to v3: https://patch.msgid.link/20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im
>>
>
> The changes in this version look good to me!
>
> --
> Sivaraam

Thanks, all, for writing and reviewing.

Let me mark the topic as ready for 'next'.
