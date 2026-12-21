Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893286;
	b=wJqXKEFJY+6soj9w+JCiRqXzoai7jo/TmdiGrkeU70+583UVJWyqbIFEA19EsI6mPHW4
	 iHmrVpTQQ1fL/QlPhQoXnznavhwzvXx8OlyROCvwosow9mafCRXtwfmavNhcTj7QF44ZQ
	 aQXzQpYX7ye7UY3mVmFTy2S4iApuh6P5AYApWr/pDILLKG1h6H8GtUEQtfljDJvmNn076
	 iKpUviFibkZPvet1qUpyplW96C09f9BOy7okrPbp9fMfCIaAl0/QRQO6A548TvLLV6eB6
	 +bzxQtJHXah/1ajKWbO2s1R6ldEYcIGaBRciCUK+SlELpgQTuHN7nULMUtIjBUqR9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=b+N6I73EDvGteILzoycIxLKE4JoMmyU09Z4pGUqvGJI=;
	b=KpCe5MhxxINcbbZWUhcqhm2JN7knFR9YDiCSwjL5IEV2vtqnGNUVSeu+WwO51pEmDsBe
	 ZbBBDaDqbMypMCZI+5v0eukKFFoa2nNkyp5qV00z0CZI4TFYBtCD53rDveO4ct2adzOZo
	 zVakp2VaQBHw0Pz7Brpyixx+I05hsG5JfLlz4pWmsbW1d6Apn001t6yEMhYzDH6rS2wa2
	 gL25BS0sJ6cglIta7kHMaVhy0XK5jvTJGoe+a/OMxCqOIfqdx9svWntxkWNpQCbSlU2Sn
	 NuTNN6+1phssXRp5/+0lEoFxLEXFTNB92FqHKCgM1rGn2z3bNNyK4T1HuLozy+pfCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HgZb9YnL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SJjYS4RP;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42998606A330
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42998606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HgZb9YnL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SJjYS4RP
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id AE85A1D0026D
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:48:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 17:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797893285; x=1797979685; bh=b+N6I73EDv
	GteILzoycIxLKE4JoMmyU09Z4pGUqvGJI=; b=HgZb9YnLdZnBru9p/3wgvV0Dsr
	c4MH+dwRpY71LAr3PgYOsCtvH52V0EgFyhia6l/8rRiYZ1maeNzNAbFi39FLYzoc
	LTSXqtqEfEO/HbCXSzAxsLZFaihe4QVji1z6oPVV90MOrpKxL9vZZ6edG2mLAimF
	lXeRmwR4QH5Cbpk8gM/OLDB7AG6HeuzED+bRusxYHfZP84YWkuUJi45djqRittoO
	SZwxUmyAvhe+3d0QTEGbtfXrRveG292ag8nrbdbBp7lv0ZG+ijOdKWifaeo60+Us
	meyTIp4Ijw81Cti2x/BUEuUX3EVXn0BxJ9cy3GmTOayrE0YwU7KZJA/shlwA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797893285; x=1797979685; bh=b+N6I73EDvGteILzoycIxLKE4JoMmyU09Z4
	pGUqvGJI=; b=SJjYS4RPNGURNHEwyRzgGlbew31ZBeiNg/dF/otP9CEf+akwDgz
	kMlFCJJk46CjfwkMOpGbRNLY/QKq4T79zib4uv6/pkB2VrgfXbM4TS6tbm3OTIMk
	UShWobIoigGiEJborlil9kl2pYD0fUBtO3PBH/FAuWrSgdEUQgAr387NWxGJ6I0Z
	FMJ3uL94Q2PwoF2nxhdAsVzAKVjewGjRmNmRAce8C+fA0CJPm/X7LlX6rUTZPfoU
	Mqe2MJgftd4ojCgv8nuLkTv3iCvJZlWXYCfPtta2FrxafJr0GlsCtWLT+S2SXDBP
	dlHACrxQ+jXWRMq4/9lwQ7ppuigjb9s2BEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797893285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SQpIiWYZjxOygLM4e9DRPtQsuYom59CRLsFqHw5tGNsC9B0
	4e9AOWIhDjr6XKPVTEZDKmIGwHGDcbfX4+fne7vlCkqf+TdRVEYBfHfxAF2L4YiC
	EwIIgtF6Nm1g/OrYD4CeOH2y3H5m/ghvu6/OBmCCxJK8HwWpAiqe46yEGzkykCY+
	gljBG9J9ZaLVLCO1eTsLW++zUBz5VfLX9NtYzPEjUhIcTrCJxPKiOMo2ItydalAj
	MJE1Gl9mc8pvveMiCa6050OXjPo/Ow3gMhGz7Ql9QhLgZjbwur/43hhQX8MZi2y9
	su+6E55giY6znxE1c8A6oZ53weycqF4shC5hCgw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:MwZvKhXyvSXmGeph97mc7IKQVwElwSo77MeNIutleFY=:vk8HaF5p/79uQPdkGKLMs2hmIERFTddkjFrRvfsAEqI=;
X-ME-Sender: <xms:pawpazY4t7-8VX_6Q2RU084hhAVXAsS1Z3-bD5sAoFxZUdsE6MEJpQ>
    <xme:pawpa5YzekaJvQtyKqyJoRskNw9ZfsNqZKvpzFeRAFJk32u6f1LgusKwg5dh8qNfK
    bp3jtTEPh8E4aaM0GG2xgfQZ9wytwy8ULhM-LCATcNn5qJWTBk4uk0>
X-ME-Received: <xmr:pawpa6_IktxI45SnuuckRbGptOLHbVeKCbrMQ_j86wklbSzh5xYUjzXiNV6_lTRMJyhlmHYzdgwvQNOKNV92_G2D1EFxyVODbg>
X-ME-Proxy-Cause: dmFkZTEG26di7RUL8cTn31TT8w7e9B9YMczuQZGi6UjREPdVTNI95T5fB5s/UNYXMGOGR1
    4CpDzzQ/Ey2ZXlTDpmWCz9E51vf8NikHEHnlJ5GBgQki73Wx1wY5cbBkY77kufq3LrnCcE
    S1HCin5FOyzHTzr43lw9pCjK+O5XyFalXaq7r1mMyAgKULodkM+UU9iyE9H9hjbw99r5SO
    tE0uhKj8UI1TP5lYHEYvSMZ7DNjLyaS+fE06QoVjZG+Va+Nf68byaYtlnXaQZoQuKK3t+w
    5eOtd0hM0lZ/GG3dD0/YrQRyo2FLtDOrf/OmolMHamHLa+ycOyKWrKjx7zmJdzXMNQUhVF
    6T05AxF4iRFc39LNGx3XS+yYVrIMq9ZW6rm66s66vE7gUc1soTKzQYEXaQowjpwuGVFQbZ
    NCTdI/oPnLnFPHV0AoInDPpcXzX1dhwQVyATQS2hVXz5bBufzKK/lt05B80fCKSqMkyvn3
    sginc2tXsDIUWrA0e363WTzdgG3s1UsWNpCnlV+RJq9uw+zVMoaeuvJWqTiE3GXvKsCEl7
    thP3rvHI6Mj012Yspxn5d/pqfQi9MfI5hds66NICjO7NmAdQDQoUoPiVdRkC7f+Afbuj0d
    Ne43IgXXrJd6quhdgwQmdskkeu0V03rUeoFq/ZgTXx2Jt1msactwMfGjrrcg
X-ME-Proxy: <xmx:pawpa4i6QGf5p8s3SaRgI-9Huo0_FftbUncn4E64SONR4q4av5tVNg>
    <xmx:pawpa6fRxrAuBQKqxt6tIuTNKhWnCYZ4sfynB2C7Sg5TQ_xPdXd8tw>
    <xmx:pawpa_qbjUsSariCpYkzfFE_cIXdetWiC_B2hTTh-gSLDwC8pWzCOA>
    <xmx:pawpa_AY0YPD0Yc-kgXhIXQyRYiEQOoYVU6BHSWA9mf9ogYSjbZdBg>
    <xmx:pawpa44fYWxjhDu-So57UvH0USSfqGBOdN0gFnZn7Wf3JiXlSiP2uHTQ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 17:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Jeff King <peff@peff.net>
Subject: Re: [PATCH v2 0/3] A couple of follow ups related to EXPENSIVE test
 serialization
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
	(Kaartic Sivaraam's message of "Mon, 21 Dec 2026 16:17:02 +0530")
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
	<20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
Date: Tue, 22 Dec 2026 07:48:03 +0900
Message-ID: <xmqq7bh28d3w.fsf@gitster.g>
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

> This is a small 3 patch series that aims to address the last set of 
> suggestions by Junio on the EXPENSIVE test serializaiton patch[1].
>
> This is sent as a series on top of the master @ 2b8f67cf02 (Git
> 2.98-rc2, 2026-12-13)
>
> [1]: https://lore.kernel.org/git/xmqqo6ayare9.fsf@gitster.g/
>
> CI is green:
>
> GitLab: https://gitlab.com/gitlab-org/git/-/pipelines/3227349460
> GitHub: https://github.com/sivaraam/git/actions/runs/50767330368/job/156661274197
> ---
> Changes in v2:
> - Added 1/3 in order to wrap the expensive lock related sub-tests using
>   here-doc snippets to improve the readability of them.
> - Link to v1: https://patch.msgid.link/20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com

Splitting out the here-doc conversion into 1/3 ahead of moving the setup
into its own test in 2/3 makes the series easy to follow, and the
range-diff clearly shows how v1 evolved.  The tiny "serializaiton" typo
in the opening sentence is not worth a reroll on its own.

Everything looks clean to me.
