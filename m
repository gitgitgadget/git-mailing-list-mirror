Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010302;
	b=2Zu1VKxu7ExqrilA1WsMfeTztczz8E0TWkYfwWQGG0ZPx5OQuZr0JU54s6NqmZl3XriL
	 a0PEO9KzCyxkivpzISzL+VugtnxZ45TG7MCRNxeQ2jNjLMJAhWOZYZMt0gDjWnGn33D7m
	 pX/FBahp8pemsthzS4s9TJ4GedZWonluq5vf/IcGaHSuCqXRLCHuRKm37jVGYyA9oUMVR
	 m5VhZNakfyZ8lcAwo4mveCDLHurCBd7NSQWIJxq5h5+86ZWA7IUM3jr8ZvSLJToYlj5pe
	 zVAGiVhf4PPDAtnsdUJgdIfMRPM2Rz+UmSE0+Y8g3gNVkhq7erSnR8zIZqmh+8v8kZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ISzM7GZ2NuYigpeVXpQz4DBNq0pOxp8moB2XyqbT9XQ=;
	b=2a61ArmHnPZl4nOaU1P/g7Y0ESRyvtFN3aMuFYpkof7d9eWXC/Aak1NyyOP7TGcY874a
	 XJit3N0qE2BZLKGNBl6R+j91DU+MofATyq6zgYsbOuaW+BJJ732KyLqmKPnikbc46jYXX
	 IMl7a9AF7pkAW+7Ss/IFvZr4SJchjbl2BuE+nPnjHc9xG9UavGW9qMl6JijHpFCCG54GV
	 MxzJyrrx8FmlKtVhJt/K0A45aoVVRbwqKpPA8QB4Bj3fuj8a6aJ9IsKJoIM3y2ewzeEJ1
	 9ewt2pzdh+D9dOllKcOyFhbPTEkZg7t3RZpFT50RGfPP/8prn6G+58Eq5xLB44dv8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Xm9V0zub;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EvJMjPxB;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB867606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Xm9V0zub;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EvJMjPxB
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 0886BEC0278
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:18:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 02:18:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798010301; x=1798096701; bh=ISzM7GZ2Nu
	YigpeVXpQz4DBNq0pOxp8moB2XyqbT9XQ=; b=Xm9V0zubZX0Dc/NJsgQzXhbGXZ
	iUojB4OYE6eysJu/5EdHC+0pO557o4sXEwIiEk5X4W0xA6yD8wq2N0OilqXHyidU
	bNaQ1LudyMe8yq+6kG1B5j7DNjAPUx8v4ymFEtqZ1hNy9JqagOpBkAbyPClVs1wD
	DXglAeNLzoQCpZ65tHzF4mG4YYvPowdxHa27U9QYBDKAO+9VKVTzny7bMT1kpW4r
	xMX7Fg1fKsHiDKXYR9MiBwc2cTohjB78TMMVLF+aBamax5p0T1nGYMdCIqlfwZJF
	P06YzaABRYYMrBHBmj6SQmyV8v7tro0dPHhOvi8JPp61g/a07XM0Afea13lg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798010301; x=1798096701; bh=ISzM7GZ2NuYigpeVXpQz4DBNq0pOxp8moB2
	XyqbT9XQ=; b=EvJMjPxBP1nKj31cUCJs0/PH/bhY8C3IATWRq5Y2bDe691dLkX5
	lzgLJBR2dr6UAdz56yoob2h3CPvgfqjQNnvLMhVIBTyAG5EW3fXcG130ZrKYcG8K
	pIsT+hOY7dEyXiKJrLpvskAivbQqGEGr8EzkbPkzrWAL7n+MzT2YPEBI2eOTSbd+
	zrrC02UhANh3N3fQTg26Ms6mnbOK7uZ3hCFGpwnrlqtAa4FOaOVmZHNk6/FMh1qs
	VQjE38b9VZYgZDCOUDhv/HWd94XAmYuxXJxn6pHVvBSpwyBjGDlztpehbmHpOA34
	XYn+jIYKqX1u8CdJhUp3VgwfzDw3kvIwBAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798010301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rYQNv8oAJP7jfzNooC9HHPAdkUxpHEyJ5qBSTwVy4CU8Osy
	tS0JQ6cVnMUx/I+jLoYRKZBB4kiFXhTcHHsj8PcBm0XRlKOFZk04zOay6VWToC99
	UrYWUCD1Ea+OaCaxee8AaPHtlL5p2mSZGM+ZZfYG8Xv2iw/VxcX6ywDoz75/NzRf
	FyrJYFmV5UV1CkmNLbx4LJkRHJ3050IIwaBLtz4SLuU6OSXP0PdteyVyx+22fjE3
	4BuPFBb02HTh9fXnnENqcO+R4PFh4NI2xOjSrDiRJiBkTljcmb4gvJNvlwUcO6j8
	7mRYDMSJpYnSMEJu2kTeFKRK82pZgS5GbTj1/Mg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4cqTrAB9LhFW1jdSyCAa6yaOh+LVA0ddjFzsOQ4hXps=:8rI95/eL44RQWnAaJHLbPQcfDMFX4fcf+ze7RyLCKGw=;
X-ME-Sender: <xms:vHUraxagh3H8fJ8MV3aJCTmlbC4cWpUdxMpnGXkFg9OK725rGSxz_g>
    <xme:vHUra3foQ2dCE6lf5OeYjOx4_RHuTPrEOkBAGgRswfacxfybWT3PxstAHyAVRqZbA
    C5ss3WZJhY9UR6s1q5FRS9JmDauBO6sNlPkW_GzxnlX65uzfov9ZA>
X-ME-Received: <xmr:vHUra6KiBQ55pFR64NBrx2eJeWEjU-7dQy7xI6cJZ_ixfvbrJhSKSLW1Aa6Z0zB8zcxDazzT9F4SLYE3MKBpDtxeun3S7eDOGg>
X-ME-Proxy-Cause: dmFkZTEXWa1w7f0CeOx/JR0Y8xlxYwzpDOEgHuVAbU/LLxlrHIKN6OLI0AK+uRy0aELZd0
    J9cHjCwLZ4QbG/LRj/djy1bqmcxGZ+ivz0Q3pBxf8BXiRGmFzXKhJY7O0HR3GVi5aPKX/s
    LQHTzWVV85gyuNPJD5PpUAjvNRoDgIp4pqBzP4ckeLE0AtprAu531+vOC6b56NT+C9pND0
    7rgcZMoWKY0eNZkjPoH0ab8kaLSP3LCx9iIKUi6HM9wSOMX74bhrE0etFLjsF3s5afo2+Z
    vyk8KtB3aO2aoyfKtnQdA/AIRuVMP0Y3nw8dFIGKQQrZCZ8J+Rv+gPqSRZVFlcIbr41jDs
    A85D/ev0FoDVoQfGfl7CBkvErhJA8g4RkHk1K+eTzwAK7lhbyTDn4OMD5NVQIllgS3Zh/+
    yy+4qdWsGJdUwrfn/DnPropfM3+RwPdmpSos2qM69FI6wKKVxqiG6KtnvMsoTwpUKe2R23
    g0xXRiyweSXbmg4W68zm1FEYOnOTrD4ytvuLIdTWkfGseEsibIMvwxtuKASgOPtWvk5DV6
    KusQux3yD4VYXPGg5ghhnsojKmiDrXLoDtHvWtClSQIRaXjd84vpfF76QCsczBCC6vQR+W
    iVXPsFhNLCoQ8ijOv/XlmycYmzFKAiNgOdWfTyDGL7INUqSy9VydVDMVWNjQ
X-ME-Proxy: <xmx:vHUra8LoxOZQSkDq5wqRAWsYx6PHKzhm_fc_7gwZWxULVAXcBfHwXA>
    <xmx:vHUraxX1CyJfDS4x2WPZ5i1W76pQRNoirmVlt2OfjBlfDqZIS15ETg>
    <xmx:vHUra9k1XEO1eY8PIk7kASLm-zuy-BpClpl9qJQcYYaWSlxl9Ja2Vg>
    <xmx:vHUra_kzc9sIDEtvM2i7kXXBNAiquuomV7HmwG9h1sqmUCz7zh0QMA>
    <xmx:vXUra5F1vFvU40hBSKL4uUmM_h04oITMPobPH-JdrxE6FLU4jazqGJUr>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 02:18:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v18 5/7] fetch: add remote.<name>.fetchUpstreams
In-Reply-To: <25e40190e132a6289d867ae731208716a2af6d41.1797980386.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:59:44 +0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
	<25e40190e132a6289d867ae731208716a2af6d41.1797980386.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 16:18:19 +0900
Message-ID: <xmqq7bh0h3d0.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> +static void add_branch_upstreams(struct ref **head,
> +				 const struct ref *remote_refs,
> +				 struct remote *remote,
> +				 struct ref ***tail)
> +{
> +	struct strvec upstreams = STRVEC_INIT;
> +
> +	branches_tracking_remote(the_repository, remote, &upstreams);
> +	for (size_t i = 0; i < upstreams.nr; i++) {
> +		struct refspec_item refspec = { .src = (char *)upstreams.v[i] };
> +		struct ref *rm;
> +
> +		for (rm = *head; rm; rm = rm->next)
> +			if (refname_match(upstreams.v[i], rm->name))
> +				break;
> +		if (!rm)
> +			get_fetch_map(remote_refs, &refspec, tail, 1);
> +	}
> +	strvec_clear(&upstreams);
> +}

Calling add_branch_upstreams() inside get_ref_map() after the
remote->fetch loop and before add_merge_config() keeps the invariants
clean.  Duplicate upstreams or refs already fetched by remote->fetch are
skipped via refname_match(), deleted upstreams on the remote are ignored
via missing_ok = 1, and only the current branch's upstream ends up
marked FETCH_HEAD_MERGE by add_merge_config().

Because add_branch_upstreams() passes destinationless refspec items into
ref_map after filter_prefetch_refspec(), those entries also flow
straight into map_refs_without_dst() even under --prefetch.

Looking good.
