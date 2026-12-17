Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484528;
	b=xlFmTA5edmFy9sR3NmLpUxy4o77Woqj2eT/jOsmeEQ54KXb5wjBmPHl7Hlx/Qb8NCXOo
	 RkXAC6PPYML/gcN9NPU0kIOhCSEtZVZWNYPdSmzsL+VsKGv6Kdhpu903KY88GFAVqSb4n
	 +pO0Wa27fR2jNgdU024r7LO4acStqU5CH4p7jP2GWKCnuotKevq+OPvCZvoAXl3nSeAtF
	 P6HgVG/q7gInyLXwiMErvnx+reZGSTx+39aRZrqHsoh5lwF2vQNiEIBq73IMWSp2gFsdV
	 XBqR/E61/2JolzA/EuijDKLRu0OwXjcQ2deLSbEfUKcEVlOymSzelVcLRosj2BGApLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484528;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vEaHH+Z9hc/DdGhbUF3MHt1+95l1aJkc8QGur0UWhrI=;
	b=G5BoO7KPjxoL72fBb5lyVhBSou25jdqaRKHExxlQiJ/sLhMUaCAIAstJtMLZRA0rNhLT
	 vzG1iCv+0uJabnMtBMRkIC8wpFR5pL/n0JlIpFCXXuK4GxTIJJ5ifa8h8IYsVFuJDRsU9
	 6aM027boYgVTBhGGKyYxFSMOAEPq4yeGSFP4eKxH9AwQhlYkWuOQf8QVnsXpzuEbDW19j
	 scUWE7+qy2lEMvHHQUE/MhzBINqbyyOL7DI51yAxTAfAuFYgACSaFLonm+D2NEFxQEZAt
	 LlodTRNpSaC7fmK7s7qIkgyRiB3u4aIuH5b23tV8B8GA5q/VSihtzP2r04M2G92FcYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FbwGlM0T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LlzLzfsh;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD04C606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD04C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FbwGlM0T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LlzLzfsh
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id F38BA1D00157
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:15:26 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 00:15:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797484526; x=1797570926; bh=vEaHH+Z9hc
	/DdGhbUF3MHt1+95l1aJkc8QGur0UWhrI=; b=FbwGlM0TtqNgDVyFntqAdh2jq7
	TFuwT8V9j+TfwkllKAjPPeeXa9RKOhmarF9TXHse0bfQUOuz0uzEuYw/yxZQ1Zis
	qK/uJ4EM2Uz3e3zcCySWE7ABhub4JHeecc3L3gglcAMliRC9CG4/2ZseLcBY/QwW
	kx2+dY3GtGeXF73cscdcbBxPYbyVVxhbWNpIGhV22cM2KU4VlwR2r4Sc5Tgc2Ois
	1gF4pBYtyTZxf38Imiv/4Iaf5Rv4kvoS9zaVJjXyW0CrM5jFjw+zu5J1B5hAC9Mx
	gCHMWCQQeSiYgjkiyKqIUHnWSXTQZapxy5++QM1OAAFZlCy1+qtPwiTZNMHg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797484526; x=1797570926; bh=vEaHH+Z9hc/DdGhbUF3MHt1+95l1aJkc8QG
	ur0UWhrI=; b=LlzLzfshwcjavLQs/IWi1YsdykRYg4pkoi6Z9k4rzAYsmoADu+I
	FKoFVRwp4V2WP57z+4Uww6lBMeJMqjYMK1jHVH7vrUhnmwdAgtvDoF9Cs/wbfSyu
	TYDJTREYLHZywcjccYwPS8TRC7LU2bDLS2szXQvqNw42lr8oe2zKYJV72KOYaFbF
	3IvcUgVJ3dRgyhVSYTNfwlM6BQ9G3vvNJkba0CKFqB1oLcc1MbhZwWMnCYYViUNN
	PgCmTHPF4bliTpAfoiEupMVyoNPQthS/BMtj1+Ke+K2WnE44EhWUe8Lop9GaajHO
	kqkLgqDPNtRoo7jZfyeiRCIRly15yNQ4w0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797484526; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bbXAP0502Q+CnK/jmoBqTCS2QtWYpStJibTb6qclpUjCwVO
	NnieNtZ0s6nUvM1jNeVs4p3Hu0oOg39A3RRIAvRJq8wQiIxataSaomCk2pXVbMsF
	2Mlv9KyE439cxUeORJmQP+9vDR2joo/2+DsS4mREhBSJmYKEou/B1I01ctPTcG98
	Ip2zMWON1S50wOe4i0h60KWjDxahtlISpwva10wO9sBD+hjIWRzhJawZdltXM/Zn
	R6ICgUa7Hlv0SvfuqrgYeU5aTRRPzJCZodk2S81etsjwdVQWtMwcNDYvh0fcizjq
	xLd4kQT5lV69nfnbF0iLmAWdcX4BHg+Gjwi7FcQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:kQMVTjeAxk1pA9h/BQtO4tj+472YxtczWaPZV+K3vpQ=:dii/f351xWxNPE2bHKI9Mn1YMNuHGRZnt5f5XWqB34c=;
X-ME-Sender: <xms:7m8jaxyK8qRvOYtium-HHN10fp4Xo08GDNDHRQpvq-r0tiAWsPlhdg>
    <xme:7m8ja083m7QPy-YTYrIgyD2ZVi2NCy4zLQkOSKl_EGUF6YSx8HIZMI9Nai-JwtzEP
    xnaMzBroZl6bsez36yhFbK433BFnpUcQkMBrWeIhUJJMIFnI_wId88>
X-ME-Received: <xmr:7m8ja1LhXiHLqc9B5ruXqJ-58yW9W_V9JNx2VA0SQJjCQGONZZcJBEvKEaebE6oi1nfgXcp5Tlcw8hCYuNJMKcIfIYdwWSzQSQ>
X-ME-Proxy-Cause: dmFkZTERDrsCtsZQku1ax95846lXjhSGYShEs3nTk2ytcHpK0xlMYsgMd3xi3dsI0fbc5D
    /XZVRtqyoI1EsLC+LklneNt8e7tv8qbfCahiSBPeTnYQb3nyjgW9cLhKJGExBvNIK4w+ZD
    wHOUY86PWvDJRXJu4yMcAo4BAT53SlIo7otbX5nI0mwj8dGoiCpWJfthg2O18GFEpmLco7
    nyOKDS74m64tgYDhLu9NMliZ56el18iE/XuAi/LxjgmlZaexQ3JXBqWUAjDCE7Qqw7+ucs
    H4jn8HDfnFLoKjw1oIKthUPPOznVxHdlzUpD/a17v/bjxlMgHqlhxgCzx5X58mq3HVHHfM
    yCClN+qJMv0SHoraCZBBaGdNR99Vj2rv9xYIEOYFBwZCM7Qf2sfn4dNhm5aXvpO9QAkHNY
    ZKRDorAOMhYK2jDKEF7t1o+5nmM9CoSdU1HZuFVz5PpRcDimTsf9lGUanOJwBVQRLiZxEv
    KAHAKurgK5wR10ChO674UD42t5nqekBMJPAugksEoTxVEK8ExmQ4gIM7QuwFk7ITPj0/hi
    sUJfDUe1G6A1JFhIZfbgvGAS0DCHn1FlfHcUiKy8GY+pPf0mJhskstZLLb6KdsK81UFsxt
    B0PLhARELaJnNoxtLgqEuNYLED7INB6ye9LdPLYTmnAzi76ok1nxIGjVOkIQ
X-ME-Proxy: <xmx:7m8ja6cLWyv3zA9iT-frXsSKyhbHnfJ6xiTyzJ4QXKnpm_4vgl_aeA>
    <xmx:7m8ja0_PpTjoYIlcZe2LdtZzulknRMJKPGwS2H66k5UCjOEh7AM1MQ>
    <xmx:7m8ja3pd3kRldppjhcQSmTXI20_8v6RTdifHEa9M9fLSCmav7F8eLw>
    <xmx:7m8ja5DfKSF-DRz07LRDVSmOcQJ9iTnmrnx5whnyFHGQzIt_X75eTQ>
    <xmx:7m8ja8s-1QQEH-ocQiI7GeiJ3a1GsW1OsidvsANo38RPKJ55fxluctU4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 00:15:26 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Antonin Delpeuch <antonin@delpeuch.eu>
Cc: Antonin Delpeuch via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Christian Couder <christian.couder@gmail.com>,
  peff@peff.net
Subject: Re: [PATCH v2] doc: document the current project governance
In-Reply-To: <8774c474-a465-4bdf-baf8-622f86d14b0f@delpeuch.eu> (Antonin
	Delpeuch's message of "Tue, 15 Dec 2026 14:01:18 +0100")
References: <pull.2479.git.git.1793632435937.gitgitgadget@gmail.com>
	<pull.2479.v2.git.git.1796905715268.gitgitgadget@gmail.com>
	<xmqqecbndis6.fsf@gitster.g>
	<8774c474-a465-4bdf-baf8-622f86d14b0f@delpeuch.eu>
Date: Thu, 17 Dec 2026 14:15:24 +0900
Message-ID: <xmqqtskcsd1v.fsf@gitster.g>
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

Antonin Delpeuch <antonin@delpeuch.eu> writes:

> Another note about syntax: GitHub user taahol suggested off-list (on the 
> GitHub PR) to use the syntax `link:DecisionMaking.html[Decision-Making 
> in the Git Project]` when linking to other documentation pages. Can I 
> indeed use this syntax,

I wouldn't claim to be AsciiDoc expert (I am not), so using whatever
works you and other contributors found is very much welcome.

Thanks for researching and experimenting.
