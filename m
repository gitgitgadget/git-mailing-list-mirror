Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792226;
	b=Qhpn4f6l+qT5unh9NOw0noqQddzoSH1gaoKYO+03BfsfBgAcV/y0lF4Q9+wX0iQGMV9R
	 qcKX6rz9RMUTjn/YoQ79OcU9DZtoCGNTdDmFjepPNZ9pARp7glqI1EdtbxIoNlRwuhOeQ
	 M3vnt5RRs8PNMRK7YeZcRoxIw8ikWUN5R9NwEOrNI2B3f1gdeXOyAm2RqNf+BqWVQqwf/
	 6cDCqWsMRZ423E503Foc46YMYrrXprkFNXnUO96wJgWT9agLfXshW5mH7ckACwsgk1moG
	 DbkY/uc43UOq7zz11iOsnpojfneLBKcrJSZMzwYBUTHaHHYp7HLFHfUKhLQf1QK2COg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792226;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QTTD0pszNZr8pNP3rPNcEJyXL00FWytROJMEut1qI4Q=;
	b=X2Hydt3VTxGeUsE2XZmdjUAeNxT+2t9bu4PUPVwE8Fv493ijNEZfOWBLEIbNdHjSlRhT
	 KIitxrCs+83P/Zlr7uQrrAMzwNABCN1ziJjZNs/l2mhiN/o6HCstxZCjaSboz7RvnV0oA
	 NZu0x5p27Mi9rhZ1PXJMaTBuoSw5HCuf4Rif82acbSKFjNywgy9awV+nc4r61/ZnrBjtG
	 9ugVy9HnoizptZNDjlI6D/a4+VGRvsxUdRF/AbUAXc6FYUDogkk8eNIRfD950caisb/yd
	 EPujR274L9Fe2Ex3alIx4pwDoXuxkyo6iIW8sC1Lo7C74dzyO84LhzDx/zTZ0NSy7XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PZxotjTM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Sq4eP8Qj;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9168606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9168606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PZxotjTM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Sq4eP8Qj
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0D0081400130
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:57:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 23:57:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796792225;
	 x=1796878625; bh=QTTD0pszNZr8pNP3rPNcEJyXL00FWytROJMEut1qI4Q=; b=
	PZxotjTMZkiICiq1phhdI255afq8Q41Co/NCpN8wPvscUM1K3aBTQvd/zMv9CHDx
	jarGuO+vy8CzhJnG6NyP9Q6icQlUVQnH9vvYQcb8/N2nkWS36s+imSGrDhLJh+Sw
	SUPmzdnPjBI+vkj/YdhOCUyUpiF1bhJbciF6Ym24J16F8IyC9NaPhwsNOTvl+IfV
	IvA1Ymdf5eda7I4VY2DTylkzRUkrI4EH/R2SACT9mcFE4bUgcGJUhgFw5K7QPRik
	SZYXIn1/J1/VXCQvH3hHqT7XUbX2oVk8UsrX55b98lr/bO26k6lsDjGa2pXsa3ob
	MuRWr07CsYtQo7d/+eRo7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796792225; x=
	1796878625; bh=QTTD0pszNZr8pNP3rPNcEJyXL00FWytROJMEut1qI4Q=; b=S
	q4eP8QjtkQbQelG6iZGpqIANK6spM1Yp2/q+pG2Y3bWl8ykBM+BTFOcf15RwMa+6
	8y2QcGgJABXBihBzq4w92yJqV7YBJSCDv/BmaH14JZ6KXF/epSjXAvGkDnGgiKhC
	0ldJ6wW7JqO9qMp038Ig2l6aKC/IzA3Ay5uHrqwTh9bdHCvCp/3ELPgKQwtZ1Qvr
	oKMdw/9d4RRcMx9AJZXJn7Z/7nqFYmT6usCGNQA2+2Y6JqsEwS0NHBKqXLlpP0kp
	F1HOfJB0VKDg/gpoWBz+ljq0UraFDLtxw6HCDQ5SxGvg0hJHaAYElKDHW4HUn4y8
	rzD7QconYD0BuCobq0fbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796792225; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fydOuQcBKAkyHyNSsBCxxMXdFd4U8lQs/pKA+p1KFabjdh0
	bdr3V9Ihg1N8CC6PvlB8uuQioduqzYE+SDeqlDlx7IxGuvn+XMztZt9SQGcG/5h7
	3ztjjVX/jijzy8cBGyNILrAqRH+Hs8CVzNFjlP+EGFSw/viz3yDlVT+yquxuEkmV
	qtsDBDCsd7v5sd5MkVefdJi/ShzswTr/J3oUL1rhKDovMgArazFvZTetfKEotWQJ
	ozfZ2QoDFcINKS4ACJxram/wkRhddnQafuFbsxdKw/MBk6Y3NxhKzrepW3l6miGl
	HbHTHhsnxRmanPw6SIZ6FE5tXNl8piEdvU+/3Zg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:yEfimX57UKZOpgmo4sFH40buC3U6dIBcO11kWIJIJ3I=:ZNIDa4JyFvoN2RuoPFQ0lr4WZotpZPDS2NwEhRhJexM=;
X-ME-Sender: <xms:oN8Ya12jUu9SzUc9v7x5C8I1o4P4nlQJO5FU3j72FylDb2nRKWy7VQ>
    <xme:oN8YazHd38cF2Ih7C4So-rRQicbHT-UnMcSnbSsiQyG6wRQ7hFjYnLBLjF66yE-y4
    t2ZIjuuJNsgefU6jQBVVjlozY4yYBVUFzWYNj36ilzvmadTufAmEA>
X-ME-Received: <xmr:oN8Ya65BIRDfoDPnPIhEtUPOnaKJ0CfbhhmSdgiO5KcFzRT_bLMCzPEFBYWtyFdlE8IeWZGWSYFtbkEyg9dDVNks0imrYNJz3OEd>
X-ME-Proxy-Cause: dmFkZTEsx0sjcRTz3hYciumi7d7TDmdgwsGq+QK8oX6chFZ+KeAlbPyhaG+Xn4G+SnxBm5
    uFXJfAPcOJ7zGhAeu8L9fF74lzzKi7ua2ivE2b6yfSi/ehwscwMtgWoc+YYg68YQ0x4Ysm
    pD6SxAiA+KY9el2Ybp4JlQmBAM6aIN76+b/tpycAMri7usCxmcm85QZ8BFj2zUI7wrw10e
    EfVghZjuSALbP8v37YWqbwgggQXFiw5HAeYJ0WvdReZzr3i4CpTqmZn7+Bar+oDaEUqlmi
    1/dnY+qIEqV8u+wE8VOmmggyylQxK7GxpK9e/cmzUNEIYxP8+vS7HsatJVmGSHWpxTEDgI
    S08M8SBGA/3Vaj7kXM2224xic9LPIEl2ZUGo3+yxw0RcUa7daOLr2obovPRmSEhfEqowb0
    tRr5rTXk4MBjUVuuD6aTffO22AZ02EIIfmXYS+nkO/PYPeoXcsamlSGESKB9XNJd8QhIko
    CV0hJr9O/ZsLY4qIPXKIEou1exZHeoHdV3pJmg5bqoTBe0W70umHx9A1hK2ZgE+u2LqNmV
    IyU4i+6KE5wzcn4YACne00//HMbLZ/67DSsVBjh9VtM8Z/TGWwIhBs5mheUapYY+aN2Ro8
    oBEXlUrwh9HxAP4J8EPUkIVSYrkaVS1+vHxfJUPsBqumvU9WsGYke4xl001w
X-ME-Proxy: <xmx:oN8YaxtZswib7V9wBMNgTPbvkzHBcD4CJtivn4HUO8PnF4Ya6l-Zwg>
    <xmx:oN8Yaz5okBLlYEXz95Bb7C1cThCfK4nzxOJd8ICq_QuM2HdiUIx5rw>
    <xmx:oN8Ya0Vk4tDDxzRcug6anmGbdK0ImdNGIqaNn4h9cxsJ3pTCfoum1A>
    <xmx:oN8Ya9_CASRlNK18s7P_UQ55AMXHkJ76CbbFQZlfGNB1bQSst5Rz3w>
    <xmx:od8Ya45G3Sftf621004Nh-tEQZQmivt5nn1AVSEvUPzA36sLr2NajCB5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 23:57:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v2 3/4] doc: convert git-fast-import.adoc to synopsis style
In-Reply-To: <2fb5b7eb26e1b022d3c03251ebd906975b8283dc.1796588791.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 06 Dec 2026
	20:26:30 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
	<2fb5b7eb26e1b022d3c03251ebd906975b8283dc.1796588791.git.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 13:57:02 +0900
Message-ID: <xmqqfqw7uk4h.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:

>  `--signed-commits=<mode>`::
> -	Specify how to handle signed commits. The following <mode>s
> +	Specify how to handle signed commits. The following _<mode>_s
>  	are supported:

Can a single-underscore "constrained formatting" _<mode>_ come
immediately before 's'?  Or should we write __<mode>__s (similar to how
<refspec>s is italicised in fetch-options.adoc) using the unconstrained
form?
> -Here `<name>` is the person's display name (for example
> -``Com M Itter'') and `<email>` is the person's email address
> -(``\cm@example.com'').  `LT` and `GT` are the literal less-than (\x3c)
> +Here _<name>_ is the person's display name (for example
> +`Com M Itter`) and _<email>_ is the person's email address
> +(`\cm@example.com`).  `LT` and `GT` are the literal less-than (\x3c)

Do we need to lose the backslash before "cm@" here?

> -where `<count>` is the exact number of bytes appearing within
> -`<raw>`.  The value of `<count>` is expressed as an ASCII decimal
> -integer.  The `LF` on either side of `<raw>` is not
> -included in `<count>` and will not be included in the imported data.
> +where _<count>_ is the exact number of bytes appearing within
> +_<raw>_.  The value of _<count>_ is expressed as an ASCII decimal
> +integer.  The _LF_ on either side of _<raw>_ is not
> +included in _<count>_ and will not be included in the imported data.
>  +
> -The `LF` after `<raw>` is optional (it used to be required) but
> +The `LF` after _<raw>_ is optional (it used to be required) but

In the previous paragraph, `LF` was turned into _LF_, but here it still
is backquoted form.  Intended?

> -The <feature> part of the command may be any one of the following:
> +The _<feature>_ part of the command may be any one of the following:
>  
> -date-format::
> -export-marks::
> -relative-marks::
> -no-relative-marks::
> -force::
> +
> +`date-format`::

We have two blank lines before date-format now.  Intended?
There are a few more double-blank lines added by this patch.
