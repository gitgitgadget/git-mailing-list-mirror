Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972502;
	b=JAxVhaXj1eAVRheYek3kvZc200riRFF8b6wV35HBgfBpyBjsvNgsm0lN4ybmZApHSELv
	 ZJzwihA5p7ieX8tpr+gnQDgRtX+w9gnX5L/ykUxvua/jQtogTvOKF449nHBLsylrcbNXY
	 HhWwNNgT9x78EGHxsRs9gKo05kIp+b+Ah0g9UelzI2XeyX8B1WFgrajQ3fnn4X8hvLeKw
	 BeaAI/hxw+jyKFyqJ9IAPkHVqtrnEnidgH/SHbsL1fxtoY2TYTm4x1cS6PQCFXV08Hvlu
	 DTKLTBCDekC/dcNvG3BDcNwafebd2R8tOe23f7R0FX37rgqQPOcgwR3K0woHbQtwz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0Im+6MczFwUvau0M4jAav0PR+HeHao4qZITsRJsC9eg=;
	b=lkirlER+s485c3iItEsMJLkFOvGZsoId16B1g/zUl1Z6ExcGV58FTE3bqAcJVP4OMc6H
	 u144ONojDgbJFJIRt2Qlh4MGZKFWxZSnEncXWnx2iOZIdLfWDR/73b8vJIOwblD9TJll3
	 x79fs4ikQNuoTcufQMQ/I6g6ydiIs+2AwxJ3RR7rmXwy1oPTKpC0P9ZcPxZFya7Q6NYd9
	 zR9CudXWOwf59lKZSLg/HqXIrVK6sVSCkIGaubIbz4bMwRnyXgIdLR56loosr7SQvuXn4
	 821vC7xM07iQ9+Ceza0A7L8TW+24arO6pA3FG2Mlp1pSWQxvOGde0AOocS0qbOvpW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VZHt8FQn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQcTEt1Y;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF30606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VZHt8FQn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQcTEt1Y
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9AA4A7A0047
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:48:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Tue, 22 Dec 2026 15:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797972501; x=1798058901; bh=0Im+6MczFw
	Uvau0M4jAav0PR+HeHao4qZITsRJsC9eg=; b=VZHt8FQnECkUDCwe/1J/1oef9p
	51qrgfNkOWsK4DZaOfQQLhzRuwiWq1jbXbx2e+yruDkHzsVKDesmNh4xAclDMsSi
	Z8XH5xQ/YuY2atnbKojDeEfDhTzJta6+sFWgi2HZeOi4y+47WoCSvuuXO6++sMKK
	3LTmYwbdrz25bWSOHwj+TYxe3k2P+/NQz+CNwfZHjkuJ1kD23jk20DVkTGJoovNv
	EzFrHjgV3PI27dHMXDUWec6kMDIdSpyknvORT2+wI9ejt+kVN9jG3QPI8dklndDn
	FKRFgFL3t5VPB936j4aiwbigU2/ZDz6BGTHQNDiGnCjCoZy3g8NdsUFb+tJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797972501; x=1798058901; bh=0Im+6MczFwUvau0M4jAav0PR+HeHao4qZIT
	sRJsC9eg=; b=ZQcTEt1YPhdwbKqnjcnHUpc+q2Yd7CO4n/BqGgQdqLYXBhHIug1
	YVB0WITuIM9JnGWfWC7Iu7EGvvzuEggIhgwq9+t1R7dPnsbuTaR3kHLQ7eo8yiJZ
	UQ3WHmY6Fxddqy93JVEH367dy5b0GOTYIDPsbN9NO+UX+P3vYz5lc/XsMIH8pPuK
	zRzfYUL9wkG05qEGwjSpHIUaJmd6EJrdbW9zmEUvRXJCLvhKY3s/STZpM5t2EXI9
	R1Hep1noLTyiErcZWx4hdAJA95ZvMB8xBiwKCp1xpm5yVR/4In1T/QaIUZp0MaY+
	MXDZqhV7yWcTTbBBkfWCYL066DEWa0IT+tg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797972501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:drQQM2iAKVeSXkeFP3CNBpcfF1ohIHmOYPDl/3xeh4jQuqO
	DxzM/jFj7o5ezaCjPzzLKZPG1ZOBM2QBEjA1v6bxnZ2nAmKXF+ZF6q7gH1tkrq4J
	bUHKgIwmtx6Ia+PERGxvCnIdXdcqI16ImR8hviGC84goAV8FYA2XtwuvYaNU9G3b
	YQyGIGz6lmMDgC0OEO7bNMKWoA8UVDjfxLDY4Z6I4mBwcf1DfqNDal7ePEFoXOOk
	1OP2V9Z8DjsyHW+7GNJBDeVHbGyvpirLirqISfB3OCv2LV33ePXj404iymnqTtTh
	9ldqSnPb0LABjxsdxRs5iVKcoeqQ03lHBH5bMZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:z8HwngPLri7tN+8LkYyjD93y0IHCyHoj45ejxFp8vTY=:h3asgMxJYb6K/gHi1tKLi3fvT8xbuo93+nQsVmyjiKk=;
X-ME-Sender: <xms:FeIqa3YuTnp24PSxjR6u5mBkPMOyXOrHGbFdAalfDJAyzzwSjURjug>
    <xme:FeIqa9Sy_JTq2QzSL0-Yov2wMwhamKOWXXQLn9WPpOvuJ4NqckulY-R67bkdiQbdF
    gTeXu3iRZRrCSnqLrdAplHE1KHo62vfi3YQrRn2GcuUFNLSiCmOYfI>
X-ME-Received: <xmr:FeIqayQvxc5UFnCThDBnkIwWFqutADkJpHsw1VxnK8BNx82ZCpKG2U246ax4rOCc0BiH4WJnTedsKNiWPKFdAaDK4Fmf8kmsIg>
X-ME-Proxy-Cause: dmFkZTEVPceBydml6uQilG/+cZHmLQSyj7jdskmYqvsod7pwCgPdevHYLjFj1Z4CJ2Mo2o
    e4wjnxMiLwKah+Z08SyWtReDeEDBP8uGPW4C1CrQWJ3y9BnuyKiO/3TszsN7Vr1Zc3QfGJ
    7Z4P8lvEbcqllIaXXoE0+ovhDFCfKvMp1swG8To3RpcWSZ2IUSZjjGo0FdyRo89J5HvUT1
    vBWxf7X12VH4TiKs6WEebItEpCY7yrOqEFQedngqJ9SjqzbbS1Qr77SEpHjFt204aF781m
    nUXciaBuaPIPD+fr++lmf6b/wslc2gMkleaDwelpYdxMjbjEVf8UF7RUWRAfjwi7Z5Y4JR
    4NmnLYhYBnzSdf5BWCrtRzzacpJtmf2bSNUt+O+mAPIY/1RpMlc7CrK/7ZvIFErCn+cj4i
    NQYphxEowV8HyXfUguHy8ln1cPK3GELPH5rY/1ESB2WKrfFCzy6LLxJ5dgMkzxUTxbrL9M
    UtsA9B4J7/FSvgcAIIFFYc+iYrN/izY29ucD6BKLe9Xkk5J9W3mYLB48m8p7DkvGbjkNcJ
    aQ7bKG1dh2x7orKk7ZzI6CSebuVcMVlf6qRfNPbf5yYF0T/wV/VymL6MsEha0GBLc+SK3y
    HThYlnasEX2YmXfNqSOIgByEHC/8lP2HORUCHLc17dQLVCWcXeTw+6zdoYXw
X-ME-Proxy: <xmx:FeIqa5SUIGVnn-1_rO2eX1tK5f9BtwGac2CSPdYTo0h3-zV5pYbXXg>
    <xmx:FeIqa_734dlZklkJrFV5MGW7VPNmNgZV3ueebb8TNVvw69UDxfkuhA>
    <xmx:FeIqa90kKbDG4yzYKEStaaAeYVnhs4XIp5ngPZ5HvZxn3r93FZJ0zA>
    <xmx:FeIqayCImPA1Zfm24kLj_cMWtCd9UAEECqSrnS7FPs28z-RMUz3Z0w>
    <xmx:FeIqa551Hub_akVM9TedxfCfCEsoDXfSFdNZhzsJPFcTvRGQaVM4W-v2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  =?utf-8?Q?Ren=C3=A9?= Scharfe <l.s.r@web.de>
Subject: Re: [PATCH v4 4/5] cat-file: use size_t for the length passed to
 batch_write()
In-Reply-To: <f29bc0282fcca141a0e0989b0c21baad5d86de3f.1796728916.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:35:24 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
	<f29bc0282fcca141a0e0989b0c21baad5d86de3f.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 05:48:19 +0900
Message-ID: <xmqqik0lt52k.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> batch_write() takes the length as an "int", but its callers pass the
> size of whole objects. On every platform, an object between 2GiB and
> 4GiB gets a negative length, which fwrite() and write_or_die() take as
> a huge size_t. "git cat-file --batch" then dumps memory past the end of
> the object until it dies with "write error: Bad address". Larger
> objects get truncated. Blobs are only affected with --filters or
> --textconv, since they are otherwise streamed.
>
> Both callees take a size_t, so just change the parameter type.

Simple, straight-forward, and clean.

I wish every fix looked like this ;-).

> -static void batch_write(struct batch_options *opt, const void *data, int len)
> +static void batch_write(struct batch_options *opt, const void *data, size_t len)
>  {

Looking good.
