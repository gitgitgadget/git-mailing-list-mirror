Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599920;
	b=gtKj5HVb1lTo0XYCTVq8YazGS//0+oVh0z8wZQPaMyck8CVYIcqE9DQhn4gih5//XsWE
	 HosnMU3fP8fa596Ms3oO3v58MWCu1W94EcSuqjEbQooImH5sP5E9ptJyyIyEYSxSAo8jz
	 n2/aOKix5sHGIQxcMfCmUTb/RAXpn07vbS2T714E1D1lrTC27HSZDIfceRCA1k+iAJk49
	 QyxUOjd+0kzOTCXM7IbvO2WYItOhZgrn3sCadTaFgXb/uuUraOTVqHE0zcEmfKDf4E8Gg
	 dSkBBUiMtc7PO+qx5LPoaEV9jsPsUvpya9Vzp/Lze33Tel8YmLjgAP/89OzCy6foH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599920;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vS8Ezpxm9MuXunakLdGEfO1Nwd3A66+a7Rjo1i3zBcY=;
	b=Yvw2dhd18YPnPQ4ynjblIFAMdn75TvRzfqnpQiARRoOTnvcL13oqGuQHilZQTHNj5svI
	 HfFuRauwUdMJ3JVMIqWj71MgkecVteySEc3pnoWfsa0QJPcFopfva2P9aOhePu3exXlI1
	 X7R+obke9Go5KLu1LrkASB9pPe9z3pKZK90vj1SRDt0GNwA4BFxJBRsoSlQ9QKCyeYixF
	 Dg7N2HqPiokFilxtPGV8TuSwY1QwUb8rOJyYHjzRZG5/IIExKe62HTPPHzbhqOpOmphdT
	 /GGygqamA41AxTMhBmEogN1YuTfhPVnfgKo8dCpDCMOfrTEgNHBW6JyGk4/zygCI5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=BURfXMtC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u8g9aYVv;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFBE606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=BURfXMtC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u8g9aYVv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 0034BEC02DC
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:31:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:31:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796599918; x=1796686318; bh=vS8Ezpxm9M
	uXunakLdGEfO1Nwd3A66+a7Rjo1i3zBcY=; b=BURfXMtCJnSN05iLAyCeJ/pA9t
	kL6XMvkVg+0OAITiuTLd/Duoi7YEHk3u9wve5Q/frfIuZycfXcH1lMhZk/HNfYMk
	NXuZk3BqmliFKikJEkB7dXUFuFL/7ETLbSoX6h6xtJ3LCsiREwKDgtzpjP5FepNo
	wc0G6/7pCRKH8C4mvbnTZVdQqhASw4Glo43D3DAwxfvO5ZWk3VjOWc2KSo5Cu3AJ
	rDBBcbVgpeWqddmW5WqYJpeWd/lZw62qIRN1A1cEOSHMQkrJcU2rU/JNeE86lv1M
	mYPM/2NK/pRw3K+8vgAHOdLKxrw9dnMHQJq37D0IqyUUxTAAyD8Xwh1PvhNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796599918; x=1796686318; bh=vS8Ezpxm9MuXunakLdGEfO1Nwd3A66+a7Rj
	o1i3zBcY=; b=u8g9aYVvWKshxDPloyyhJOKgbRLmY2x8oIJh0mlVJONyeWorva7
	d1jUDXbU0v6K51l1nlLrChVG5c4zcfVuJy4w2fV01bzKPXmfeQHZwqWizDMUTTv0
	VyLhL9I+vqYx4vCM2kY7jiXGWap+qfIU29dWETk86IS1QsSNNb2l6kmg0FeVfbPT
	PByUGNJatX7A/fKm7UYxp/l2anyr5zW5/1YzpVbNuhvWAGFLVWqDGDrI36Qtji3H
	zy4REEaKvuHKC3QQN2EiHm45kjJ2vXkk07hNa1PQu8fDJ6n3/1gtgeMhrEqA7z9s
	jXrYXdEYhy0CZwPJ3tzCVR8jzb1FTPhND+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599918; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:X33GB7RUx7VnWDE5O0lGUzOhrrET9mMXNugyAFw4MNCNjpq
	uDMKzIIDOnM7u+qZkASQcTypO7wj8gOb8ZLHUKLeB33CDG257FRnfLDy58TA0Mfy
	QaGJ92ktgDbu8C8qToDvaf7GyUCPURBOqdXjCAKpFxmtpkwcilpKZYpgHIJmkSjO
	rxVZFemQX6jgYThCE8hNn4wIcP9Viub6PGmVDdbsEB7IxckX1gXzOdGq/D8xQtAV
	e+ey6+/9WkmDieDsm8ibItuYyjHhu985kPqTzL4OfUXalQzcoQhQZ+HvnApOLpEh
	OxsosgkLbySrRM3K3W0pS/3+L7f9IszATLAhh/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:7h0yS+og69xxVMEPYUkA/Lbmn+XryMCuNIAMm1Y0M7s=:vW35grcF77Tdx1HRaK5xvSuCwqV4x/2kh5jvi1Eya4E=;
X-ME-Sender: <xms:bvAVawskc6r-X_8God4Q3X1cWrxytqfKAeAWobmJB4i6To1BIEafdQ>
    <xme:bvAVaxJ8_cBXGtihddWAe94T_KGf8lLF2lCKNJ-K-J7NGoQolJvfR7VQpAq4s0yJF
    An_lSI2Rot_40n3s18M46ANppC-s-HXWyJR7jwINbb59b24ncuEluE>
X-ME-Received: <xmr:bvAVa1lawS4H4pCLnwpJE2dofIiEDF0nRzCgGuU8gy-25ZFfOgVkc6AKxUZ_iJupeWQDh80VYearj2fKsc9gFJC53hUEEHVn__6_>
X-ME-Proxy-Cause: dmFkZTG4TX3O2zQ7FSk+nIdlFu5L1I6n9uss2vSc9v5ZDik8R7PxZuhidlTYLAdDqsS1zO
    cssVlTbsd9HsyL9Uw9NRz2R2fIrKC90CojyjHthWVaby3gKG3roNJZl9HAPo+mQqPQzXDv
    G6J4PVK/7HTXheRFirFqcpIoRuFynYf9SJNKV/DchZvYHK5yuV8VjaHgJVj2egtpMVurNL
    NECI+worxQqXL0pXkNg1KkOVTW6/rMfM9WGhs5F5yy0nrY3k9aWIJtSSL+4Yf+pzKStHTu
    T+5YjoteFVtPI/3wkpdXbBmHV+tjY6NwoTlAm3zfMTpWwJR4lwP6u73GXfQMh8O/rmjEaq
    ccwoszdViRrXfpMyx82zTPezl/In1s7v8dLBsMNGro5bShomrM1meaXM0lLhncuNeZq14b
    1D9ZPcaHbv8nsd0DdY6LwpjJRtn+OcNjEuH8enPktjVd6OsXePfUCGr6K6mbq8XwRTbBu9
    ri7q60IYUuDmIc6xGUyk3rxju8mGUIetGKCzYRxXcsAW81dLgxXSe5S33ZLVQmjjzoLwcH
    g4S/zDr70KzpsMN7K/xkrNuLbYutOUIh7rK+U0Q6I/J0xKMLIQgea+k2igJ4EJA+JiYpzZ
    FNDtE6XuiZwtEdRl7j+bw9vhP19HGpxSjZoNUqu0G+DOFvBnlGhHw8pHUSzw
X-ME-Proxy: <xmx:bvAVa6LdePtz9VjCjsBm9LRpQ-D5zb67Q5B41fsDLToNNnh2X-5Dng>
    <xmx:bvAVay65Y93GepG5OQWOxotKRylQyPFKQMqlRt8aKdS-uslPw13C7g>
    <xmx:bvAVa21LbQXQrpxmuLhrsmwceuEDunUzROwczR0v--wDFOcmiSl5Zg>
    <xmx:bvAVaweC0Z2s48WnFvFogqPHuGCZU5rP_Nr00L6VD6Hc_i7P-DbHEA>
    <xmx:bvAVa9vppL4ngM4AYE9qwoAnwwIeOvDpnYnv0qVyvVqPjMDmtw3-FkfR>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:31:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Phillip Wood <phillip.wood123@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2] config: make the suggested "set" command safe to paste
In-Reply-To: <65a734d2-51ec-42fe-9f2d-9026b58838a5@gmail.com> (Phillip Wood's
	message of "Sun, 29 Nov 2026 16:08:17 +0000")
References: <pull.2457.git.git.1795632875345.gitgitgadget@gmail.com>
	<pull.2457.v2.git.git.1795889610538.gitgitgadget@gmail.com>
	<65a734d2-51ec-42fe-9f2d-9026b58838a5@gmail.com>
Date: Mon, 07 Dec 2026 08:31:57 +0900
Message-ID: <xmqq4icqc7f6.fsf@gitster.g>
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

Phillip Wood <phillip.wood123@gmail.com> writes:

> Hi Harald
>
> This looks fine to me. We could quite happily test the quoting of the 
> config key and config value in a single test but it is not worth 
> re-rolling just for that.
>
> Thanks
>
> Phillip

Thanks for writing and reviewing.  Let me merge it to 'next' then.
