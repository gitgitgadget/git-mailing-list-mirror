Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889485;
	b=BqfHJAu4xBi95M9NvdL9KmxsibOpCvg43IpHkr83T0L8xn34WMMsem7gkERUO/Ysxmp/
	 zSm4tFq313DJolXz0FcPbr/d5lc5NzxPXyFMN55bTzp9O6JQvo1VPVW8IyBhZ3rP5+I/z
	 9dQFvo6hWf/qALrqxwpmC3qLQEcYMH+wtfEDGavbl9M20HX+oOnbue/SpWbZj88lzwGvu
	 +4Gzdy4W50uY0yC9NuMgbZz6x7qNNY1wHAkQdkBLq82ocbFImrciCu8n0/2o9MsI5mlwA
	 mkGla/zHyPoT2A9qKy0EwGmiy8BNLDAGZKr+D4wTkmJTihbIzMgEJZj6dJUKVOH+6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jHURPrU7qH32TEXZOU8UiCOh8aDLdmr2XMYSGvMS9k0=;
	b=qh9lB/Hot2aQRjPk/CxeVqxbVYmk3IyrgmOfAax66BYiNfvFotlXr5TjSw2I0bYDugqv
	 uqANb+GDPu2b1R2ZwZuRkJtYOSxQQNXx8XNfv3pB8/PCT0lWTXbHgW94MTX7cwxdcsIOq
	 sTiXbDpc4Xbg3JDGx7OjX9fIHyGedRqkwguM47pvggT167wQB8TLyyKq0dHr2YKeACPfe
	 Emv3Ii5bdnxAzzuVJvhfEfuZ1sUzRbAY22aMEcdHPlt8rw0qiciaz3BRTKoRvhqHvTKNn
	 khDtevvp/k24E/0sZ5dmzrTrKSgSwps21cfxukeyAx0XfbYTPMu6l6+oy0pxthfu+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FyIHxw6P;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H3VsahR0;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F64606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FyIHxw6P;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H3VsahR0
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C3DB17A0268
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 02:58:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 02:58:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796889483; x=1796975883; bh=jHURPrU7qH
	32TEXZOU8UiCOh8aDLdmr2XMYSGvMS9k0=; b=FyIHxw6Phke1I1zmkdxk8b3DCb
	yOwMoIn83yY8qZB2/KL97fNmz50pC3CODIq16tga0xqe9vodUY8ggV/zMU7Pj8Op
	JxBD8dFCtCCByhiy3a0wcqCmidCwPoDk7bgNQOaxSdKIq7kJYbFo1OC6agDRPeKE
	aTBYYO1g1Qjbo+qxvMgrLN9ZfhG2N+/gFW2pwN6IfRMxMllR+bWsnbHzG1HDrOXe
	x4/1qF6O5toAfr3SfuCE9Bgbt3Lg1gXK/YX4O9BnfnfYIhWP4GInLGgm9vljQ8R7
	ERp1dDEAZJs9tVGgApuzO5jT6YfI88rSGLmcWkgzcWPJOJPBGKPPjis1la7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796889483; x=1796975883; bh=jHURPrU7qH32TEXZOU8UiCOh8aDLdmr2XMY
	SGvMS9k0=; b=H3VsahR0wAMXUWuWP4dA6q6cqbhIAMzQr5V+jf15t7HxNxjbtEX
	b27f+d++NjS2830P4Y4cXdwpABaiKBb95Ktc6+miTcuxXYqBhd+aI3ZpBBG6Q6+O
	L4YirR3gYTMDXVNVCIx4WlDDyo991X0R4MBBiVrIRSuFhT+4W0ynwR2Eu/MlQxfD
	xIc+pC/mtqMeipBpcfXKBk2fZjvmium3kCjt9zS9Idd9mkrvNs3AKlICZfxFEcWs
	OlwHq0V7h+kur5OqnLjNdYEgEX2zpNrq2mAi2KlE7UPZTmlkQqKenN8b9xZFWwDd
	K99Uv0rHrEY8rLvT/VQGKKHZoV/8A10u+gg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796889483; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:p3GDKCbrvK7pG4vYcfpUVkO3c1KdjUcV2Iy5gbognPOtCuY
	lw+PZ+Y51XHixZSOlgsKzXF5OgiKGuBrdT1poJ8JXsQLdeNwH0VwH24QRLEkYVwD
	YJbsG+6Z0RKWg2EqiG3kG6OfKNxR4SDPS6Ppjg8Hnw/km8WMO7765n7fjAlVYfUR
	+fS+sx0o2IO+DartLJwlLqPYIxO5E1Wiz2aibx2/w8SoB0vRSfb1DuHF0f+b2Lo8
	GtuehC5hkzqpdglftNz397GTuUMcLrJ0EkUnQj4/IxUy5OEt+p3+bcSUTnDbANGA
	3L649uz5AWh8tOKfvKmyhloUncOmj8P37toiA6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bzb/CL6n/5gpVOUH3C5QMPLD7VNX4HPY2P4TR+7XzQw=:HEKcgPeF8S8Dp8DshBCjCZQJHES2CaPIp13+r+jVIJA=;
X-ME-Sender: <xms:i1saa9QTLja9mLkzonqMVSeDDeCjoPqkvG9OgVtgUZLgQKokMtYPGw>
    <xme:i1saa-PgsEjq-UMcWBkcQH1q--NcHaC1ItV7SHaOtfbfmTQrkNb7k9ooq94CbSQ2q
    -bpYmesrr3egb40yQ73uFcyOZY_n7zmRex8pcEMN6NFYQpKJ16if2M>
X-ME-Received: <xmr:i1saawO7HT0vA_DxAdqWJH5b08zpOGnmT6AwifTg6uRJG7AKEov_hHPbg5D5kWq3fa8cydNabY0_Mo3bKlF5z82XhFdPFYay9-hH>
X-ME-Proxy-Cause: dmFkZTFqrFJ/3UNyOUMt+jVavvE8NHE4snkf+g6D8d24SZwPWA0z9zf8CI5i64tei9NBma
    DvzamKDSutab9xLQwNijzpOCca8WqBu74X4wu87+qjjZil3CmvbaUnRNIdu377GbNQrOdd
    8NRtQpclReLv6pIqQjIBHcj6GLM6MgGVFTY1Qn99RYSyV1vBBb5pNnQdNIZ2R2quMoBGm2
    l8/Bp+QaLi4BShCZ48co5pIl71oXGwi/9CK/lkLmL8Iwfe9sD1/sd6fPs5/nxDU29vvQHf
    8XtTYh4Noy161Z1vM5RGn9fxt6Mv8Hmi+YkZoVFoDurEdp5v+/60wAyg2lClmm5CilaUKN
    HddWoMQQVB7N2qvYVu957oyZadwXX1QC8BShdT7FZlIKt8N8C/zJ1T32mmmu81mxN06zeF
    bv1Oy8kDKzErVWuomzzeVSJcYycZ6f/+OrzFyp18aISohIjpIUNrRKCy4WUbndcUBKbnyw
    2UugRKjBGclDNbAPlhMDHWZgss6+W6/qwbjAXeo5MNc3Ih7S7Gza8a1jWqL5nojh+lfi8m
    +8Toqd7YAr6p0luPE9TSS3vOLIXzXSuNpoXEa70F5Erq2utox1/2xGkTVygsNuGXUQxBev
    SGlWmWd7MPy/ZPMUP4f9F+a14BGaPQSVIsQHXJOdlNd8Cw84q8qu4du6H+6g
X-ME-Proxy: <xmx:i1saa-vVO6VaYNYug1JjHcfIR5Vcs0bpYgpfvXfWG27Dd2XZ6edLtA>
    <xmx:i1saa6WysIXODh4WBTEX-1AH1EsxsIMhHNvFZ16HL422fi_8LzSxBQ>
    <xmx:i1saa2vPaX0JYCR2GOfjvdtRL1cq6n16sf2y5ZLaXNn-rxyFaQtekQ>
    <xmx:i1saa2V83uQKZeHhj-ZUGTGwdDiHlMpH-RgKHGxb--Us-5tu38yQWg>
    <xmx:i1saa2V8FWcJuOtOWtsdK7SbbAHi7DCf22L7CB5ju04Z44Kdbp9zsEkj>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 02:58:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Cc: <git@vger.kernel.org>
Subject: Re: [PATCH v5 1/2] repo: add level of concern reporting
In-Reply-To: <DN8RSPIE1QRY.1VVV43E8RCG75@fastmail.com> (Mark C. Chu-Carroll's
	message of "Mon, 30 Nov 2026 13:51:33 -0500")
References: <20261102-b4-repo-structure-concern-v5-0-2d8f37b70b75@fastmail.com>
	<20261102-b4-repo-structure-concern-v5-1-2d8f37b70b75@fastmail.com>
	<xmqqwlq8wqqc.fsf@gitster.g> <DN8RSPIE1QRY.1VVV43E8RCG75@fastmail.com>
Date: Thu, 10 Dec 2026 16:58:01 +0900
Message-ID: <xmqqbj6tmut2.fsf@gitster.g>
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

"Mark C. Chu-Carroll" <markchucarroll@fastmail.com> writes:

>> Hopefully it is not too late, as "git repo" as a whole is still
>> marked as experimental.  Once some of the subfeatures in the command
>> prove useful, hopefully they will be given a more appropriate name
>> and UI and migrate out of the experimental "git repo" umbrella.
>
> I basically agree with you - I don't like structure as the name for 
> this. But I'm coming in as someone who's enhancing the features that are 
> already present; it doesn't feel right in this change to alter the whole 
> name of the feature.
>
> I think these are useful tools, but they're awkward as "structure" commands;
> perhaps in a separate change, renaming them to "git repo statistics" would 
> be better?

Yeah, it would be a good idea to have a preliminary step that removes an
awkward "structure" subcommand and give it a name that is more
appropriate, and then rebuild the current series on top.

Thanks.
