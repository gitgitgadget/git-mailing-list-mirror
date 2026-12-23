Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997102;
	b=kVrF0jW2I0pktfi1HhG2MZI2W0fotpcXgMTWf23PJEwa1SAw33+v9phLM81gqjqiUg2w
	 vdGAEdVwGK8Q9riPW1LkHChNveB6Q9H2tYC40J0SYXVYJ/Kz/ZBXPLMS/A7WkDy1F2kEm
	 pDj/BwjFkngmZmtTVujkmIp2RGkBOxh99dJZB1bnuaFRkOXOciYC3voFAypAETtwSiPaK
	 UK+cv8zScK9pTFTV7+3bswPat6EnmkKTiyHcjalD+cTIPAYmx5WYQQaPA2vk0izUcn5Hj
	 HjLzw6B9ByCkX74jMlWJ/noS/amQErI6Dfqk/021EmbimE7MyK/uQAKNnHslwHgolNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=66vh9t/ylVO76I1LDtScKT4/Op4S2Ws8okX19bb2PI4=;
	b=CC9JDN1XYgFWDrdOCG/cZXCv1DY+Hz7WbH5/BZAnVx0Z+wtLBIA/0sk6SJl+rT5fqeIt
	 fAQhSGZ41psfp6pgRiTs+VLSeBZETE9r/1rSf5iqKoHi9O+PSBjkQ/Cc8bOJQ7tGXh56/
	 sT9HNN6QbWr8gWsJioazNCoIqBwKmY35/VRHJfO/5MzRmyeF5GZzw7vull0zY5znUB4b8
	 ln8d4B+qh9uKao5LjvEGKrzt+WDn+G7XQkvS0jWDoSDUjWxzzdhRbisFe1lg0x6N7GwKQ
	 i/RfnJD3dhIc7tMfBkd3c6NKyMTRBnUgmq4bJ1WF74q7+drqLY3TFVvwtW2tIlzkVAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SGnLRMv8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XuC+rHKY;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3FB606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 03:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SGnLRMv8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XuC+rHKY
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 60D3D14002B4
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:38:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 22:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797997101; x=1798083501; bh=66vh9t/ylV
	O76I1LDtScKT4/Op4S2Ws8okX19bb2PI4=; b=SGnLRMv8vtTOuzp9kEH3yr/3ly
	TFGz7vyo9fm3rFw5uVIiJsPzdcs1GFGNRCTEGZSp32gBwN6lM0UHFEp2TXVTrBbI
	aZcTC2d2BjymhK/tg9VkXk3tGpYzA7Py0vElxRrdRXESUNh91r88v04NfLuoTswC
	ZiVESY2LVCVnqNrDoGhClEAAHnm7H33NRbhMM9MnLI7twBq2NoXkDmQrk2vxzoWo
	cZqeLAmuTWQDDzeILYLDZ2EB/5Yij4EMRSfUI0AGyD9uRlRKGcXfPs5zou3zjE3K
	v0L7/me24johihj7MsYm27ZKKnaf7OK9sqYBASiLlnuoXhTiJBVS+RWMWreQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797997101; x=1798083501; bh=66vh9t/ylVO76I1LDtScKT4/Op4S2Ws8okX
	19bb2PI4=; b=XuC+rHKYducXRAbqNOn62viz5dtitU5lwLh982l9diRU2Jepdak
	/hPSbtrnLUOwVsdhbUFHgS1I+TcwEHtckWoeRHY2u/6aIshr+HQzSexxxIGVZv2a
	Fda31bBG6U+ePGXTOWhsjRhGRsP/2n7Dis9AuxaXiWknMiC6On7CtugqZHBBTBxK
	7DqcPd/L478eJlKsMBF2BsIxS+BQ8SEuY0T/ImPx2mDj2j5YxgRG0QH8pterOa2s
	lm3wHMdZS2Xcuw6efOH32VjmRxWivGS6IK0DARS0YrSottnhVrUPcrhufkit79Ei
	kL9JDPb9j5fXIwZ2zQWi4ieYURkboYy6ALw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797997101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TBzx7zacHZO/3Mo1kskhdvMy5VM1MR8Lw7sZlDTkv4/ZGnf
	FvoblLe9NCH9zp3GPhUUbAriP7waaihUkmE9lJeBldjbbYBJ4/y1vvrP8Lk+A+kA
	JuAfg3CfB8Ml1E6yhYhBRUPvfXBdH4sNPqWbV0oChydzJ/HpXysdSob1ShF8nfUd
	mZwJd4gwa57ZVKqPrICZyUmdbOpQHYtO8T/SZPXhXCUF+K0PEBSNIICXQ1JmArA9
	1gFfTIEqHdvfVLlD+IdoPSWS4CeCFa1/6xm3oAxm1Deh+YjeByOO8iJP2MR+dYe2
	+lAggpHo1aDvqhdXpvvlUptg8S+wMV0uKgOiaFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:k8+R70jFxiIulPxYiaUvEq2Y+ggwS8siEtBrwYf6PgM=:5aHcJPmTpyXP0f37JHeGYSriNHPUPdJFBN5nfFamz/k=;
X-ME-Sender: <xms:LUIra6HnpJ4jHeoK6twJyRKyj2_EUA-RpJQ8JRZiqYJjdlK6B3RfYA>
    <xme:LUIrayUG7D0Wh58WdBK9D7yW6BUKf25DInaMTZL26CeQhuB_d3X_omLyDdmtoxKQ2
    a93zwm9mvsY2XyHGTaIcFmT2E1W0QtuoR4PQBGwtsh-gKSWYLLj9Lw>
X-ME-Received: <xmr:LUIra5LpCZkqkZHAx5rY7YBjoo2oawz52uLqsDtBLVjCOk6rQZj-NnYw-0CRXMwO8iWiZO4qOvX_sqCTWDt91JpXEipRfVKlvA>
X-ME-Proxy-Cause: dmFkZTE9/IHsHbfM7IZdQeFpS60zcU/GQtE8SqSR4RRWyIi+oY08HP612iVcup7I4rnspF
    Us1I42csIBilJl1E/Zn0vJiPLOyPyJEhGqTEmp9szhaaqNiQUXm+3gO24WG/YzEHfrab2l
    mKgkdSTwxT5+CuRRqLrw8DJZDK/oTZ4Fzoy+HUNS5zknz8zi0bEZOCiPXiQqm1YBQNdzwX
    GUuF6wloYCRd5WVbV1unOAAit71EZNc3TQKzEhMMw2AlBUvPaD1kiVtvqpvS70nZh2oghQ
    oLPPANEpY57KgDJNEWqfdxduppumTBcpp5ZZgRwhHESejIEGuP1aAB1LRwVYVEfxlARMtl
    9/a8qu1WVinMO/5l8lgeiNnUW6vg/81FJFDZyVxJEY0ykab+h5/uUK0H6cfrwMByT5gKiB
    mjZw7kopBiNiyRAYprd7NGDFH9exh5KP2s/dyl1nQw8lqTx5VS1TBQIrxYpqhLdpl0yC/b
    RCQdo/79h+p6WbZT/q9F2lj+oC1Dw9lcBbknCGy/p57fab9lEhZgi6lKDkIFrouhn7zUxS
    c+l0X6Q7mQ4yaADDDf6Dn17ETaQ90r6sYYv4vPO6HeohKftreGEW48EvAK9jpZ0cBZQZkS
    XRLi9mKFUha9E7WZnJNfsCgzZwdKt31E8i077rKvff4lLf+i6RuMOJYWwuzg
X-ME-Proxy: <xmx:LUIray-tydi_IL5UOHOWpGF-rHYPfyeOhBnmPS7JU4HeuOfW9v8OhA>
    <xmx:LUIra8IsDJYEaoqr3yRkHDwCkVIET1f_YZDtaw40RgvrJNVwckaeJA>
    <xmx:LUIra3mo06AkmtCbrurgpJnVGGAXKWXH4xW3Y7PLySdixJeitPy5EA>
    <xmx:LUIrawOF8mgGisnnxlw7aErVChCxAs533xj3pURtPS8Www0oiUsGnQ>
    <xmx:LUIra0HgzwmoNfpPsyVkozWDw4rGpiBbwAH35T9VMkB3DyfOCGD6Rgcq>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
Cc: "Patrick Steinhardt" <ps@pks.im>,  git@vger.kernel.org
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
In-Reply-To: <2db0dd13-55d8-4aa9-ab4e-e85845ff09e8@app.fastmail.com> (Wolfgang
	Faust's message of "Tue, 22 Dec 2026 12:09:16 -0800")
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
	<eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44>
	<ayJO3_q6dfaVtBwp@pks.im> <xmqq8q1pz9pj.fsf@gitster.g>
	<2db0dd13-55d8-4aa9-ab4e-e85845ff09e8@app.fastmail.com>
Date: Wed, 23 Dec 2026 12:38:19 +0900
Message-ID: <xmqq33roll90.fsf@gitster.g>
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

"Wolfgang Faust" <contrib-git@wolfgangfaust.com> writes:

>>> Also, it would have been great to add a range-diff so that I can see
>>> what has changed compared to the previous version. Like this I have to
>>> manually compare the two versions to figure out what's changed.
>>
>> Amen.
>
> In this case, because of word-wrapping, the range-diff looks like:
> ...
> ...which didn't seem any better than just looking at the two paragraphs
> side-by-side. Possibly I should have manually created one with
> --word-diff?
> ...
> Or maybe I'm overthinking it and the regular range-diff would have been
> fine and helpful.

As the change is on documentation _source_, you could have chosen not to
line wrap many lines that did not change at all, and instead left the
right edge slightly jaggy.  It would have prevented issues in your
range-diff, no?
