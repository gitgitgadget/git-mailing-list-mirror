Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448759;
	b=5mfQn8nC86Isy7RQTbGyDcirAldfMjk43wCb0HJun6XGncGQvfzuXywVDpk6xreFBsSs
	 wGextCiyx9DtiHIN0VEGdapbrYdycMto5XA32or1tUVBBTAuDNNv3O7U0jQLavRCwLQr7
	 qqhrGra2FkOEv4XtHh3qPO15nDkfAG/G7izzXe1URhrE84W+Bcf/8O4mYcF29Aaf6Hecm
	 abwJWRu1ttJ9I7KJgH2YyO8OmllHe/3DKHAu2c/4xIY57/dWzSCpgff6bOcOmNUMvwfV5
	 RAH215ELQP5ePSpfLDYRywajCXS/WHH2uW1zN4JweSHCvPGgO3tXwdJIlFJLxBNI11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448759;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=C1D7TkQ2+wuJW9LwvA0Zk8QscWB3JAmm8sSRwtTuuDI=;
	b=b9eosfjPi2u7gK31chjiMUUDceZYffc6s33ztSysb/2oB21Z61QOG7VUqMgeaAoUd2n3
	 uGcDwriAIkDDGx6qe/vlEmnfYWKkCGG0ppQ/2h5VvcibO223kdmO+cDBiMsg9Vc93DIUV
	 IUZ3NuT30zLYDFVMFwO8RgZfYogmqFst6q0eiad0sZWu/KiII35Ap2dVkgVQyAwwRTTC4
	 6oQUd9mGZiJyTf5vKiUCo0qIIIUft/URvMtaicbRC+ulzdR4sEmT5AN4PV43NUdCxZENq
	 GCVgNGlcc/HN7a8lKewQxS45qdX6v0irDVsIuK/AJdT2Y1mB1ns+BNc6DnhActlZ4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jUo5JRFr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QYhVQ+js;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E316E606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 05:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E316E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jUo5JRFr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QYhVQ+js
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 0FFCEEC01A8
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 00:32:38 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sat, 05 Dec 2026 00:32:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796448757; x=1796535157; bh=C1D7TkQ2+w
	uJW9LwvA0Zk8QscWB3JAmm8sSRwtTuuDI=; b=jUo5JRFr1uCkdNSzCvsaddo3G1
	MiHQqC5Wy+JcZhuQauYDPShXSBxkgeAbPxUcxMd7OD0EXVG+EorG+ZZHgKl74/I5
	WMC4nAImsP51ceX9P3kVxQ/KoeixiF3E9v5UlHq1x3CesgnFmk4UZNQqELChz5mv
	z7rYyS5DYVUVfWamEls+2mOjHbfLYxw9Fm1gv02EuRcVi1zlUq9mXxv9iStnJ2aD
	qEC22hFn90P3Qg/XncItzYFTvhJAhdCkBbpU1X0+lbsP5OFLh+QV8+hwojt76qJA
	fFwClrCkGwKh77b08dmBqjp9g7qQ7+TvkR2N3X18Bf23lyOjdBQLl6OhmLhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796448757; x=1796535157; bh=C1D7TkQ2+wuJW9LwvA0Zk8QscWB3JAmm8sS
	RwtTuuDI=; b=QYhVQ+jsN+injMsJUdSAk+4fY6nT6J2IUMn2p4P0611VMxFyrHm
	v07thGsBRM+B+smWXbxjhOf967T5OEb0uyBOo2so56Gsj+xqFU76wqRopgFdjeC2
	RLbN6gma9QCLTqMcIWvV1LHaJWQdZGyASStwUvx8fUCdYvByKPERcv5vtMgCdJad
	dPiKkPn4K/y/qyFLEbhEecL6eXstXt6i8EqN0TIi1VHQAWy6HUv0Qy5ltTFksy3r
	qq1sFlmpHtjSCHvWYnKVOKoahKOZ9/fc/7/wJVlbnfciso+u8WxZAPO0x5zBrWT1
	OM72MogIZYYf40QuwZUdGihyPGPjkzPHx/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796448757; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OW0Qpe37HbeSYSBwbhqrbpmovX/yC6IENlhjqdgO5aD/ExI
	eWlsomACK3e9Ji/EzmEBEPcNdZBlgokDuK6CSmHn74NdjAl+gGdtY9yWwGj+lmo0
	2xu7JcFPq2KUJ9wUnJz0dEiWVlavcGCuRbwegBIAo005N5ZgaC0d3RVl9SmfN8Od
	hKUmF/Yew55aOpj3UfbF4/3hUV/Km8GB4yzxHqLyTTzG2EnYgK/oeOqwCZzrD8Ve
	4o+55yyJBLVor/yg6QMp6HhG6aiu1tyciFn2zz352PKZkei71NaCnqqzpNqZRCRw
	mWa/03oRMjiwufaSYySJ7Lyz4YpWLXYw2GkBzZg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KJmcXrYhYZZ+s0gJWTitce2kxj+IK0aBiK15LBs2o0s=:c6uFQOq7AZ/k/LtIyKib4wCv188W2+MQUuhYXB992OE=;
X-ME-Sender: <xms:9aETa5E_sNt_81NqO3l8_PFEPmYgqCn4vI_ZfO0XtVLBSxOKOsYjQQ>
    <xme:9aETaw43h21Wt4vujNtDzix-xZck5DfFu6j8jaxndLION4AMFjC3KlurzjRN3qViO
    Pi2BXeyClfihAzXv_6ZguEo2oSR-nlPLRkBsA93cP55OlgTtH4-BA>
X-ME-Received: <xmr:9aETa-zZDoqunG4gLIqGZdwq3JDZGI63H0LfmqHPZyth44RpVrsqs6YmBy5jA0u6E1SfXaMuFJ2t9x_EBUbVQC9BDBxyx0H78g>
X-ME-Proxy-Cause: dmFkZTFK/WdtqddovQ0cQzQRJ3YAR4MGx6HgCmvuMDGNYT3eD0bJ5l0/yEIIiwSSS82FJV
    rmrtqIya0PLtGWK4GNgsbZ08apj00rZh5o5EMdyl+tGaUF/+Zo8i78LY4qIBFw4UfO1vdg
    TcVILtDj5jrpBK9FWsNGyEqYsp4b7bjxEMj6VjfCY3KitNK+irxycMTTZvyQmtkO/Pr7Tz
    zVp8emYTvtlqqUN2JS4hojA3aHsprt1lJ1pyLrX7ZIPnu0cmBWbAAcIRqyX5jXM9ewXhRD
    ZxboN0UkcvgA9ehta4s2cuE9CmdL+2UhDYwJkXeOlHtxJp4otA09780qPlaxDQurcpFYKm
    EVGQ1Rds1iNC1VlJUDVaPDSqBZOlaX8uotY8U6PHnbpkUT1SZRgaFAcU0oC9a2+hXY/Kh5
    VUy07GlWfPKK0LVoFZRx2INRpHXdFd1u6KBnrbW+NmI9bSQBgbE7bTM23f8GQmL7Axnoko
    W5/cVngBWKY1i3bkU4DT1Dj/e17Bf7+sMGCPVcSxWQy1gSK4PE7ge5StjyYF1WYVw+CsPP
    KF38QSCCmbOM4Ov1THGB3jU5VNf54McglymCzeVNjFnp9cetxoupBzTUep+oOFo0jGdFHZ
    XqfEvXFTu0z3UZRePyJprNrt39tfQPmwcAkIiNdRjfVGjUAP4BpVOWB6NMZQ
X-ME-Proxy: <xmx:9aETa_OGObswDiM5a_FTnzil_7RLOOT8DdmXanr6VaH43J0jNH8Kkw>
    <xmx:9aETa0n3QAqB3oONSFSYyHSRL7Sx21oprar106E_7pF2RlQtlM1T4Q>
    <xmx:9aETa0SWwhKCgsk2UIRXgHku3ThAmy53FDmNefaBqlQNvo-pC8em1g>
    <xmx:9aETazUPkhdQu5Y_-yWodrYnx-EdkFjV-5Z4Fs1wJl9gXzn-AERNyg>
    <xmx:9aETawXaCSrbbvZXtqa_UwKW2DGG5WZLWV3iM7QZXUeZMU-RiabZqCqI>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 00:32:36 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  Patrick
 Steinhardt <ps@pks.im>,  Harald Nordgren <haraldnordgren@gmail.com>,
  Simon Richter <Simon.Richter@hogyros.de>,  Aniket Gupta
 <aniketgupta3001@gmail.com>,  Johannes Schindelin
 <johannes.schindelin@gmx.de>
Subject: Re: [PATCH v4 4/5] wrapper: add read_in_full_or_error()
In-Reply-To: <ef314d773f1ea4129494e3e392ba9a7e65705dd5.1796394942.git.gitgitgadget@gmail.com>
	(Johannes Schindelin via GitGitGadget's message of "Fri, 04 Dec 2026
	14:35:41 +0000")
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
	<ef314d773f1ea4129494e3e392ba9a7e65705dd5.1796394942.git.gitgitgadget@gmail.com>
Date: Sat, 05 Dec 2026 14:32:35 +0900
Message-ID: <xmqqecbwnvgs.fsf@gitster.g>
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

"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>

Only a minor nit persists in the proposed log message and a comment.
The code changes in this step look good.

> For those callers that do not require the return value to report the
> number of read bytes, add a new function, `read_in_full_or_error()`,
> that returns a Boolean to indicate success or failure.

"returns an int to indicate success (0) or failure (negative)"; the
function does not return a Boolean.

> diff --git a/wrapper.c b/wrapper.c
> index 87e1b4bfd2..5ed58f7df8 100644
> --- a/wrapper.c
> +++ b/wrapper.c
> @@ -283,23 +283,52 @@ ssize_t xpread(int fd, void *buf, size_t len, off_t offset)
>  	}
>  }
>  
> -ssize_t read_in_full(int fd, void *buf, size_t count)
> +/*
> + * Read until count bytes have been read or EOF. On success, store the number
> + * read in out if non-NULL. Return false on an I/O error, with errno set.
> + */

We assume "out" to be non-NULL and require callers to give us a non-NULL
pionter, so "if non-NULL" can be safely dropped.

> +static bool read_in_full_1(int fd, void *buf, size_t count, size_t *out)
>  {
>  	char *p = buf;
> -	ssize_t total = 0;
> +	size_t remaining = count;
> ...
> -	return total;
> +	*out = count - remaining;
> +	return true;
> +}
