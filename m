Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671757;
	b=oyXG+XWFuYH+EchMA5LALOjnLOGpI6YCWlUr6ae6puSRag4iNMk7ZvYxZmp6KbbT5P0K
	 Yo1slvHChFdqSrDAcDGbMqfDYSsVMY2j1NkfelltY9kEJ1qdHQIOmrChbiwtCkcRKJNrR
	 1CFVtjwvkIpFDCPKm+F1v/3Kw+UqsW/SUQYotsN4s7K+d+y7Dhctjes10E8QFRVTrCTj3
	 k4nRLqUIkFmm7OpFEmWsMcoit3Qf8fKS2BIO6qRc0aN2Tch6YgSnIEiZg6jBBBSiZs5dn
	 zX10je3xH8Mvoe3k7nEftpdr5dG4aXSFZES8jH0Sk/HQVTzaNMl0GQqS1+IFXxkKs6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Gqq9oqA2Vl1JVX9y3V41RvzWgtuLTO/6IlSZiIv04Ho=;
	b=mkGxuglFLDhKqbxV+NaO5g4iHCTxylAbtfN0ljtYLX13rBALZ5r0hcOlXJeQTIf49n3n
	 fDNeEnyOKzGlKWSX6PBDFZKOLhjCEtBwbsB4zmOo6NamCqejG0AAKBDgBExzjDXSgmS8X
	 k9Ixwln/nWKDHkUUe1u+jK36lbtU+oaVbMT0HSsrjeuyx8BhSgyPWAMEamPRxpX9kVb6E
	 Pm/id205oynNs/XprGSMaWLQBrIwhgQOmzshhYNKnJ9+A1l8mHpViflRqfcEjA2uf4Y12
	 Mqs4BPYT2AdrQidfS5m8pirngzVx7D7nKTbH9wxutzgyqJretkWF3NNMlit+pYU8J2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pM2VCacl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="o4vH/5hB";
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B2B606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pM2VCacl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o4vH/5hB
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 0AF18EC0216
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 04:15:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sat, 19 Dec 2026 04:15:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797671756; x=1797758156; bh=Gqq9oqA2Vl
	1JVX9y3V41RvzWgtuLTO/6IlSZiIv04Ho=; b=pM2VCacl/llcq8EvsxLSFiTvM1
	RDvCAvznnH/orAqG4cEXYpVFxMSnNJ7O+YfgcWG5yWiMCxHq0WlBq/6KncdmhvZf
	22QPXEg1ViHTVacSeflTNLlHCl1jpRGZauT15r0ATeCJuKjNZqpKS0gtiCWfXjo0
	mssr/kMDvv2mrM8ktrKV08TR7wX/vKh2vTJLlZOZTrtckZsqyj6/WThmNJL2fmys
	TEvYb7PpScas6bcYwxbApR34Ri6pWbOFstLSwmfEFRxC2fr7IiKXVqlSwytIJUYX
	EkRhEH1GBOEEc2oqhzSmXwGcBE7pNyIC6XMWQTd8GX7eSoOlONniw6hVVWXQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797671756; x=1797758156; bh=Gqq9oqA2Vl1JVX9y3V41RvzWgtuLTO/6IlS
	ZiIv04Ho=; b=o4vH/5hB/9lx2A0puAuMeoOHHc244aBoN4hFhJzQzrHJhk2epjq
	oQmmWfcn57BQUAGTImv6OGqWOML0QP8U4tyMyUgacmb2eZCok35uQwEnf9CzFE/z
	y8gXD6fZ8K8bustgYWt/VvIR5QGQKN2xbGjASsYWsQ6K/eEVFH6Pz1akZSdkCkNN
	p4BUYNzBgy+i8jJEBrvQ4+TtN+vCUvo7CbAf+d2rgJlca8kwI9XT1INcy2oBIraU
	7Uk7Zze5GDGoOhJIjbRBQTOgxlpOEM6fn/11wsLg+p5eDikD6jCcXzG80YsJbS/G
	yvA5teNYCAf9otExCEsA4Jp/5kzToYSFwkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797671756; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WjMGAMOoI3jv4bqpiyMlvPJw1CWdcdmxNmmvYAo+Ot/wijA
	b/MSMD5m8UeQizl0N+ZL4Pi1dhY3XBzn2wy+QQkykhlTST1o+IXQDMZMjYOxzrjK
	IkKDHRpPAQRKacR5WfSlCK0xxSh799l4Me+fLo3ttCDIOiM9SjDt+2lm9L6wDER0
	iAb2sNB9FIinNLJ1gC7SY4aIvvfFijoxUnada2VsaJ6s1ShZD+9htFvVk5+SERM3
	x591NC+mGUDKcOZVUQfQdxwcIRSsGMEhfdfbUxf1cOSYZqP4+fjz5+Qq8NAhc7ms
	rTRHuMhD85zWt+5qjfEttNzgn62SvSgHyL5yw9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:UbGCvTnZWxx5FdmH+dniS2EQtiLtDpMCdNxDe9oGYRs=:Gqq9oqA2Vl1JVX9y3V41RvzWgtuLTO/6IlSZiIv04Ho=;
X-ME-Sender: <xms:S0sma3xpfAiKZ9pYcWX2xG6UC4lOaCcaMWIbLGR7cXZ1nxCi3RQDlg>
    <xme:S0sma2QSPY0ejkxwoV_nhE3MUv1HnbLLVXkztQWoWK3ieQUxzmq7MgQgdZ1iqENy_
    0SVjld41aKmwSBdmbEese-WxnzGDV2rD1WkV-sWe5B-If035WccCVc>
X-ME-Received: <xmr:S0sma2W6oBsTxKFEE2TOzYnqgpwJBKDD3Bj8NdxIIqeA4xZSykiNVe2YFPCksAbZLmenP2ifLSh9W7N32b7J1m-BHTk2cFxsCQ>
X-ME-Proxy-Cause: dmFkZTEFUYb08bo16Lvv+zuppgZhbumApZsTcxwQUYG9mJ473wVW++Oq9CWOQoG7l9CsJS
    VO8Lobx6lyJBeHWXSt9sueKn/uINqi3mGt8vRsd+ZsrpVUTVGzvUTzWRq8UzNFvnduW1Ws
    n+y14eVobvTeRcrLnOS8VccKKO8RiO0ua4LvEsSbssmnotBNBYQpixcZA+MNvoUbkpAlvP
    Z9cCZubqkLKsbti32IbsxyCvh2pPxF9QVe7iSUOaw3+xTmBb/27tAj5xsNEZFyMMW66IK3
    B7Y1afv29da87OXwaOevFt6JtPIrPwgOPA1OuzJZs//0cfgk65xsGqhyd4RHiGlmaRAYf8
    jrfc/M1lLRRkEhl7ACYYblDTNcPYFoo0gA1jw2R5zXTT8N0QyfaVDULXdZ71FL7ZeZjm2u
    d07o8/0hyJ/RxIZf+FvvwVGdwjOT1JFDo1B3kWRzqKxGfyVg1h5zZFEnQb8S5KgC8NyF02
    VMtnPZQy1ZcklFZoLGh9DxbnXLkLRaM+YZkee0UfT7pj7oTrkVWGfEC0/oRU2Lr7JGSp5F
    FvBz2yQpbofUqW/2+UgF0mVeybiD/K06MJi01I48CeH3nkhi2K9KeugKnnt88kOsIAQPiQ
    oD8+eeMMmDujt189CxVulhqjjsXXopBtQa0JE2IPn8TnNXOo2XfRy0bkGFJQ
X-ME-Proxy: <xmx:S0smawYpIm9nEsiE6hfJug0V7vSvunlU64QRzHrNvqLq9nNkXwZpEg>
    <xmx:S0sma00RMLUT6OrVfC0O5KetT8CtDTYwQL3gi0kQX2xxXEHNAgWt5w>
    <xmx:S0sma6jZlFx3BFbopwK9eEl34mF1Ym1SyR0SOX2FATTGeLKI3C0Knw>
    <xmx:S0smawawuAUPqBOijR9gUqRiuCM_lgbvrOKwoVfG2QCydvB3z1HKjA>
    <xmx:TEsma77byvUZjtwpYNoAYb1vf96Stal-RFVEVhKCeLkhf4L9Z5NWDyCe>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 04:15:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Matt Hunter <m@lfurio.us>,  git@vger.kernel.org
Subject: Re: [PATCH] t/lib-httpd: disable auto-detaching maintenance in CGI
 processes
In-Reply-To: <ayDddGzAXwV_YtJ2@pks.im> (Patrick Steinhardt's message of "Tue,
	15 Dec 2026 07:25:56 +0100")
References: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>
	<DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us> <ayDddGzAXwV_YtJ2@pks.im>
Date: Sat, 19 Dec 2026 18:15:54 +0900
Message-ID: <xmqqwlp5k4vp.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> Ah, right. Fixed locally, but I'll refrain from sending out a new
> version just to fix this one typo.
> ...
>> I spent a little time looking into this too, and came to the same
>> conclusion.
>
> Thanks for your review!

Now we have seen no activity on this topic for a few days, let me
locally fix the typo and mark the topic for 'next'.

Thanks, all.
