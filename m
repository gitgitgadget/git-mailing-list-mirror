Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484286;
	b=Mwq/WCAXl5SFlue4inHidr3c+9EKTVDkdFx4ov43Cl0LNR7OmLft2xdIeXTZpkgbzYCu
	 lvE+KHnr+4bGqFjfWTjkBfzHPKyXES5w27lXg2GZjmksoy0F/0uHrR6iN7Ca+1ggCygdg
	 ifhrnCxwbYCYBYwDkDcWYPmkj+6uzADeZ4Ypgl0JVODEhhkEO//d5KWLRtO0L5f6TCkcJ
	 h+LfpqZEHE9jsZLA3Frk7zSz4Bc8AAI44ktYRFfbGKKsJ1739NhbsL+S1uUKVqhsv2UiJ
	 9zKiSY4Znq1SMpF52Bw8FTyJtQ200B36goCdKJcK6l6AC9TOWONuneSWEFiS105QmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UlS8cyR4CV6LJOsUFfezELrximokWGdDxwMlQKHl6wk=;
	b=V8DhlM4u+iMgwAINTHyRk6Cud++XqZGjKgr9leIVCJTKacQHNS9rlA5z2LHg4Bw1FLiw
	 S4PV4Ettl2GG6c5Zzh0kX7pxyWsLGtpAekCpDeQb3tt5Ap92fFJqaTJ5yDv27hNPG0srx
	 poT1rEfUVRm7veA/2LMeYv+gyyAt5y0NxopXzNcY+nRlhIBNOYsP/ueBC6zv5Uyh82iy9
	 2YYr/0zBLNM589doSNcWmvdFBj//NDhauKPDbFNNPJPNBvmW28+jmynOYJV9tx+59kKht
	 AWBimOYQu+4JUrWC6dHfGBBThVJ+Ks4C69/oHGvTyeScKDifzeGoTeGh/+oq7VyJQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HS3glPou;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0m+dK2rt;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299CE606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HS3glPou;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0m+dK2rt
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 141281D00225
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:11:25 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 00:11:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797484284; x=1797570684; bh=UlS8cyR4CV
	6LJOsUFfezELrximokWGdDxwMlQKHl6wk=; b=HS3glPouxXq6n1QtdMtspKZ1Dh
	WESCXLiqcx+up7Yco04v8NX+MomS8c4Px4SVe2PFPO+KdzacVhGA8xpfZ3siD2yC
	12a32+9tnQFMkmoNg4zehFonTsJjMJvtUPD1b/HDrh6xgTl++Rl1P0E3IjFzJmKr
	NLkDUUjUNNdzE9IUYTyvsHVk/O//lmnUhCHQytsAFKXdEN/WbN/l5k0HCkfdFty6
	QO+2pFffirK8Ufnv2rgTGndjWgjypoEMzyum/Q4rNpj2DanDvVYarnSLPiRmqfu7
	3yfdNV/jMWrbqswyeNmMy9DUp15qD8xiGmZnhmwZWMFTNj0+T4KupKWJ968g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797484284; x=1797570684; bh=UlS8cyR4CV6LJOsUFfezELrximokWGdDxwM
	lQKHl6wk=; b=0m+dK2rt419623OgW3ngsDg2CNvbxx1qKj0b/ja416np06hqgbo
	JNYfbKJAvbLWMBnzNCgOcHKI8k9B+u8N+PlDAn9KpJBZgFAIyjYvwxOQDw3kTncq
	YoVby6/3AZt+xaWpeA0qIzo5WHAk3jr3Tg5ZcV7iCg76UsQHMJ8dvVNJinf9Fwin
	r1V5qDRcQaMxWorU/w5h3M4FvalWZNuH7YJThqYAmTVOamembb5ppxsu1oiK12Uj
	vTnSA2Ft8LUs9w1/iG7Vfg9KYI/5LQkyMF5vdKUYP2xWozU0PHJD66ax1tFAZ3Lw
	0nL/z/xwluUMwAIArU5v3sUU3tYzxH768wA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797484284; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:H4dOowFqhBQKrRUTkizpMYKSqUIAxSXO47wFikyLqBCZo6V
	4lTn6MvtX8V5XQh6ZGXEukKMrAzSFspD1YarGEC4iJy6vX3yMlwVEnknECcwSeDL
	HN8EilcFxHLT6T2GXA9cnAMju3afevZsp0MGsSA4TBqZJ2Orf1H6VQpv3o/td7SX
	78/ZHCototYHsBYZZQzz6EeELSNr/L7gUoS1PSW52UijOsIGjewMNBZDmJa0muTc
	XRwh6tWIkzmDGnrajdX08KrPxj++lK6JYAW7YVr8HYc3+Vya0F43gM3e+03uOFPb
	zlaUxgYacwYg49ME2EXOUmTS6MJM6EyqSyAz1iQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KnHexpkH3pubyfFphKA2pfFL5Vm6fyK5FoN167wT5zM=:ayZt/FUndWBoKFIfIRg3S4YNmdSYUeMYgKkR2hfrZf8=;
X-ME-Sender: <xms:_G4jawLMA4l8ydp0tmHp18fhL4912oehuBgvnB66cpa0bNsiU77FRw>
    <xme:_G4jayatjYzZEIc7dnTHfbGXaDTxZbIoAG8bo45TKxD_d5AzH9_8xe69Qu0xEYUX1
    URcDz8xOpvxserhAulIMlLDqd57VM94cjwg-qlM_gCH6KzEa059Z10>
X-ME-Received: <xmr:_G4jay-5LqCRq-SJ_Bn3TqvYc9eeEeugkM5HXlaQa9swMNaHCfK9EUq5qWqCCCWrQANgukTVcuzmap_VwoWsZGHNSrBQS7nBew>
X-ME-Proxy-Cause: dmFkZTGmqYJLrvGmSd07wGxrlOARfFEcIZhrA6tNXhRDDKdwtYYDMWgZrGINks1XBelfr6
    frdiZ4BTcqYR2qWS2qQF0KKy0eTIFpFAfwtiuScZ0hVzb8x3O5qZ/viA97RnOs0o/1vS15
    rTHIYoXwBf5WnB4hVJBJ0IXfMCiJDOXC0R2dBp/bpAkhdIbFkgfZy9FihWfOl/zbv6vrMU
    r9EbwyqfyFMrd2JmsqMfPOBnDZyNL67OWR/BF1NWtRckxZ71yfuEOeCo39Uv111oThddMs
    OdtHYRbz+eaqxVvnw+exBRJWhzmzpv3MFnTJdWv4GYL/4C+gK5/kM5dFYu6rsvUp0k9ABw
    Kgut4EE6DSpp/72DGjOPo37a3rxiSXSNbWZn1ozOumTynyU+SYR8bThJTDAeTEYf1BYx3G
    KsUrxs92cG22biOPGN7p5bQzF4/7lrjQZSkO823CwHjcSaTX+XvifA7OwFo9C+3nuydhnk
    8pbT8hAF3zkm000pyeWqFj7nVVI7GCLcnIUyGMOJvm3bJZrnwEeKxCNsjz1fRstzA8dKZy
    fGgfiCcOCpHkbISaE+weUH1DBlMtemQuOcP6Fwm0zl/0IICbZJv4SOj4tdPO9B6z8IS2Tj
    i63QyKt3Cu0h3a/8KnDIBnWOfOm2SMNluQ2lGUzN+awLs5X6ZrJJnvhfhAAg
X-ME-Proxy: <xmx:_G4jazaBSDaXZ5uKOUX_iBusys1eMrpRl2Ori1wVU1eDv2Lf-ySdNA>
    <xmx:_G4ja2NccnqjtMMlwm-mOBl6tYbpkvaxnM241WCMZJa3Uf3X3WEosA>
    <xmx:_G4ja_CnQzmCdLjlsWgHibZtQmfS7aXJUW3aPeAfD7QSATWIOsIXeA>
    <xmx:_G4ja9J8yo987Ops1iCkxxZJB-tR8kGCRVJ0ePq611hTNonT8jF8KQ>
    <xmx:_G4ja3CvOo21Y6PM7k8JEcOzkxj7CLz-IQeQSDPafGPkR-EbJ49o6Jpn>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 00:11:24 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 0/3] tree-walk-pathlen: follow-up cleanups from v4 review
In-Reply-To: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Mon, 14 Dec 2026 10:33:29
	+0000")
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 14:11:23 +0900
Message-ID: <xmqqy09osd8k.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Follow-up patches addressing the remaining minor review suggestions on
> aa/tree-walk-pathlen (currently in next):
>
>  * Widen name_base_len to size_t in grep_tree() and grep_cache() in
>    builtin/grep.c.
>  * Add a test in t/t1450-fsck.sh verifying that negative fsck.largePathname
>    limits (e.g. warn:-1) are rejected.
>  * Clarify the NAME_MAX phrasing in Documentation/gitdatamodel.adoc.
>
> Based on aa/tree-walk-pathlen (40adc362c9, integrated in next).

I left comments on a few minor nits, but other than that I can say that
these patches are almost there.
