Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558933;
	b=dkerEeI/gMcrWj+O0XGiumwnt7p311YtfsFkOa5hb0xCCqzrq0Ffcw/Oy9RqT8eXs3NB
	 D76oNj2tRYVLekB1aKIBfvoxf+SuiX4Sc5XXzyzEdzWGkTYvMoFQsXR8GMfWwRnzTEa24
	 TSmGMk9Smoh8IL4wIZP89JJugK19PDazas3qwNn5sRvosdWgYEQfYZSPpirTFtenuZYyY
	 R5Y20pMaHFXTFBnv5buemYHIgUcXRfG3zvGvhOaJn+L69NsXlllNJy65WbLxjcrEVbM49
	 /rPpBckAv23J+as28GBXjKqGiFG1fq4Cs0fbyby2pi4f7nzaFQX4VT+mo7MzGI1P7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558933;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=GPdR+j4Nx37UTXdBLxsduvtRJgvIXw2I2JDwTU9mffI=;
	b=wmkJfPWJb9fDiUsSGEY95tWuw17nxRDjdgKxqRWys9uHnbtn+6EL5OV9T7DjNNUKzB82
	 p/izYMH/imOMVGxsHKBZNN2r3Pe9qLjig0xQ/hRaNiAj/T0+D4JNwnSpesrnP3qG0VGyX
	 ftzBxKx65JGPb8Uz2dqrqES9d19GkRKz5QKmkwf8LQwvWA1EVHm3s1wmKmZ4FX7eVUs0T
	 L8ZCmeivJtL/4P4dom3d83D6QN8XMU2MqPlCP7GQP46Yp9NP1aELLf2tG50IT7CtVLnxF
	 fylxASixJUGz4wqnF8saWnHi2yLuIkzs82msiChnGShNdR7gOo431egjGD23snC0lvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="TLH/97bA";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j8gU7w70;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679E0606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 01:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TLH/97bA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j8gU7w70
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id ADB67EC026F
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 20:55:31 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Thu, 17 Dec 2026 20:55:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797558931; x=1797645331; bh=GPdR+j4Nx3
	7UTXdBLxsduvtRJgvIXw2I2JDwTU9mffI=; b=TLH/97bALbUcRNa7/Yamh1KGJk
	/heci1nNCsIc4DR6+1jS/ELl44CIUmBn+JcyCBWDovJDvb9sXAjzRVtehnmQ4ucX
	6vXN7F7XazaB2HoRdTLk+Ca+N4Jmr2btk6woa5AQ8rV01wqKnI4u2+r8kJaxIdc0
	xmrFSMBFkWNCVfJRxDvDAOornaWPcZZu1k5hv7Vio5fsR6kFmJ5U66z/YZVNW/D8
	jsz+hUkuYD7eehu45XtmE2NtYYQmhr+DKbtM0UuoJFZb7AJDF7E9BDi6/QKuVIWq
	vUizQLIlUnr2NIVyUtvndiUYPv9Y38V2mDUQ2eF5ZNtyquzxC0PFslg2QGAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797558931; x=1797645331; bh=GPdR+j4Nx37UTXdBLxsduvtRJgvIXw2I2JD
	wTU9mffI=; b=j8gU7w70BGzI5lfXxckGwESZaPXPYR7khFAXrYotC/WHdgsDwPo
	Gxksea9hLXIZF94ZD55LCo8zWKdBXdhedV6qPcn8RkKeyUy1LUww3RH+78HFL5kR
	5QmPTdPgfw7/SctjAJ9FSibPueVayLA1o6MVF3+hmSu1ZY/ZMTieLvFK5VTU50f7
	hkf1GdH5jGlgtI1F2OmSOsQPpsYzCMpKn8M5BRk36mIgjwqQF/S1ppaDe4ca0FIa
	Uu6iCDfk+FaURIPJ2H09rLEfta5J/yQ5/NbUI6eVcNISSrokQMKimWAkFWaZ/DHI
	KVMG1V4PF8moydCXtbkni6iAqqgeSrJUcOg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797558931; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JoytHREMVpTlyK1mnZRGvEbXBp9DLvwQRkpvQDfN6IhzPBO
	v/Wc877A1nwFFQSSX+BVLxBO8irkVJK+61ouApSsKKeSHgq9+gQVIhMf0Eu9lXxx
	9LezeVo6JduyR2SOD0I0+0ANq3e33wGyQBVNMkCgwL+1lRObjA+6EXG0cHXzTIyU
	qKVuq4kbLI5N4G5oxs3boUQpRLlHQaMHDO+VyRPGWMbrGQxI15hFoAeDJRH5jR1P
	z0HBgTKMhx05jfHMVQPLVtM1dFmgguuLFDn8WDYeNcIiuPX4Jinp6NVXBnQSGYfy
	xpD9zsZmWLp6umEXxgiSIqTqv6gg7bC8511GKzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:eT/Skg2ASUIFCoJV1hhb3QmAuv9KWp/K0xf+QTa8esc=:GPdR+j4Nx37UTXdBLxsduvtRJgvIXw2I2JDwTU9mffI=;
X-ME-Sender: <xms:k5Ikawpc8VYyLH4vRcttZwUnjT7bJhbe-cC6B-C9WrLfbMcTZhVDJQ>
    <xme:k5Ika6VtHlqguY27sCmpsfO2xpMdNZ8dzm8Kj9N6sXAielSh1KhjbVMwFmIGa9vFk
    Jq8n41UzaA-THUvDP8uLV45Od579sWO_3H5HSRTXlgsBJqO4lv9>
X-ME-Received: <xmr:k5Ika_BHVihi5AuZ6x-c-7O_9fD56aV6VWkgqAd5woF9JKUqKKWVHTIDyx-eAdp26SYSCkb2wUAgeiEgePeIflhUtYROieeyAQ>
X-ME-Proxy-Cause: dmFkZTFjRwMqKK8ZWj4XU5r9ZjP8RBiqibryDchvGW/BBmje5F+JS+yeLKEVbb1L3crIAf
    /ougYAWAeTSKLLGbp6Qo1FdOCL9X4n0hHT0Cbf5KaFnbM55iGBlYzYiMDEB+54mdd4yrxM
    9cMbkWC61zGv5+g6aQr3LpvJsl4Lv9Pv2mU74nUDIVD2tci1vq9f9I5ciS1QAhgYy7f+aK
    MtVMg9ZrcTl+FPoatGVgFDeC1qh02rgQJ2KZbEW49E2QsgcuFFna00PEO/Am+4t5QlrvyY
    aR59OShuVF29m3FzRgi7aMJrL/Xb+cqkypu94iSYJX3HPVu/oQu0pnjoBKsJKJqD3QtTU5
    1mau/gjw2kc3D56vyy5tI42mAkcCbeJRRZuj7QwZD5Gq7RvToPGdgcfcnmljaBAC4i13Jw
    oFOyVvMdJrMEOuMM2lTMMffOLulEEQAeNrdOiFWabrINO1l/kQSUvsjUjO4XguYjK7uIUZ
    q4HQ5hEKVZ4WY8NvQL1jIftaxOanaCnI8wNSIcY6fou5Y4U9RzP6U0fUb1DJSN0sQ8r2Dc
    adnSwn0vi4KE0I4g6KxladIIJF1zEHiJOVIQ/FZJ1xpkYBCOATMC6hDVucPJziVW4/wVgX
    QSuB4suud/A8qY17nJhMtnpt7HI8NZLEXlN5bbOBptRfOAri4xiAGznwx+ug
X-ME-Proxy: <xmx:k5Ika-2wiwZ3VnV3jdQ_EZkkXx44Mpv-R3lMgVmBYlPq68xQtxltAw>
    <xmx:k5Ikax0SYVG_-fpLFC4x7Ciy0KM6L0LpLVP81FGs7kDJ3staeSKVJg>
    <xmx:k5IkazDjhkSHljCkXVTgWZw6g2S5vDfjK18WJHtzY0mOytenz_8qoQ>
    <xmx:k5Ikaw5S1HtSRNlL3Yc8Ewy0jVOOQ2fj9P_VXqfR0920jK_CgjKilA>
    <xmx:k5Ika4ES6zwuI2PmTkr9RW_zJ79V60B7Ulhg4LDu25-0D7_xuaDqX06F>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 20:55:30 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Ben Knoble <ben.knoble@gmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Attilio Alessio <aattilio@ik.me>,  Attilio Alessio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH] config: allow inline conditional values
In-Reply-To: <9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com> (Ben Knoble's
	message of "Thu, 17 Dec 2026 20:46:41 -0500")
References: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
	<9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com>
Date: Fri, 18 Dec 2026 10:55:29 +0900
Message-ID: <xmqqcxqzpd2m.fsf@gitster.g>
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

Ben Knoble <ben.knoble@gmail.com> writes:

> I do not recall seeing any replies to the feedback on that series;
> it is a good idea to discuss further before sending out more patches.
> That also helps reviewers invest time in meaningful ways, and
> makes it more likely they will review the eventual code.

Thanks for the reminder.

It is sad that new contributors need constant reminding of
MyFirstContribution.adoc:[[reviewing]] even though it is no longer their
"first" anymore.

These older iterations must be concluded by a discussion between the
author and the reviewers to achieve a shared understanding on what the
final iteration should look like, before a new iteration is sent.

If reviewers were giving prompts to authors who are acting as their
agents to change this and that, it might be OK to just give a next
iteration.

But that is not how humans work. These days too many people and AI
agents are more eager than honoring such a simple and basic way of
working together.

I'll depriotize looking at those new iterations whose older iterations
do not seem to have concluded cleanly from now on.
