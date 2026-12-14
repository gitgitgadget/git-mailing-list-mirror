Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238507;
	b=H+5aXRMbF7pLpOIiBD8RWQawYWBspgnTSLCCU2YBkCDfS3t01U80o5NMFDtzYQCkgzop
	 N0A+BRjiZ/OWMk11Xox50spKoBzHEu3ri4BYXLEgpXq0WXJFyw1HXWegiCzlDErkshrZt
	 B/3C05MNjwSoJFZu5eEp1Jh7IFIWNB/3cZr3tjf/icFPsCpKoBadP3TUxEwBIrBVOq+ZD
	 Ph3HIm22ZTQpYTJPENxFlLM4N0J/DvGdDFvqQEuJmCKYQFDtPwCqQdWxrsXyUepcKntje
	 2H5GQxckP5s6nZ3lx+ZwfFlWRZie+KkIkJ6xlt/eW0PmWEjQYB6g7BPcfn7KyMV/SeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238507;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ELFAMJN3FJJlZi7Stip79IoKwJd9pcbwCwW852JjgpI=;
	b=nrOrG/aurlsrJoWAcUAg4UevBGMu97tTdKZK+dn6a5RCoJrmxoOHXtqDq1ZNyT6Pn9fS
	 U7ktSI2noifghctvQJ6aMxQjU541ZUE7LTAqh1ozTDwm9eu3TlnHYga0TmD3j0WVHcg03
	 Q73egp6wr9mRLRTsvwSrBjFcfBKjoUBCq44gkqQ8PV5yPmx80fylUjqyIhL1BEu3sb5e1
	 gJskugtKquplynTNZVMxhWJ18opFXNhmjPZNvdPH9KmXJNoedaaqTnfvegiu5okj0ZEnT
	 CfLMkEmPKOARZxARRTYxL0fLQWwQ6C0wtLFQJh0+LWDdBK3+A2aPE+N7NxSw3jY/flQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kSKuO14X;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2gS1qSpO;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6A1606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kSKuO14X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2gS1qSpO
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6A8F314001DF
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:55:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 03:55:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797238506;
	 x=1797324906; bh=ELFAMJN3FJJlZi7Stip79IoKwJd9pcbwCwW852JjgpI=; b=
	kSKuO14XvCorNn1sSbTRNqqJHIuW4M1CAvUjzxxV4viZ245JVHBpj9QhMhCls4n1
	n8cCDlC93sz272dh8K2I9jZnXw+mRazgqz1r3pf2AfOdh1SLWlSzgAfoQgR3kv3W
	uK8PisNtRJ7x3pUnPrpDBrAtbUWf6dhxXV0cXRKB2kAhgLYDrulc9csOHM+D/fir
	emzlv2lYJdH4vceV+BZ3hurLyOHb+F4+q3/CjuKFZxo1S24L4SA/kuhRsXiSxAMv
	032PRCakmQ6GsNFb7Ntt7t93r+l6iWsLu7WAGj1i4a/2Sz7gb9WIQ3RccB6fHAQG
	1vPggqk9eHJJLF+8NhStIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797238506; x=
	1797324906; bh=ELFAMJN3FJJlZi7Stip79IoKwJd9pcbwCwW852JjgpI=; b=2
	gS1qSpOvYevzzKt9KEW3J6IxQ0yLUhnNtsX7pcd2Imh7Utv0GR44s4FTHUyhfE58
	TkU7zHB1/OW0PB3iwtVLQfkxrY5CSjUhJQ0/jlbtlxXisOqvgrSmrz3+IuSvZ3fC
	enKWir5O3RVEKBuqCjHHT0kyv0etttGxoT7n6QG4+FVmTQdpkQfQt1qaH6SZ1T8m
	MMsvhBfEKfuX8wqY8/yZ8NiPzSqyCP3GoxLJzglj28qGJSjHZeASlo4qRChCHYMH
	nbqiXk+275h5xt22BWO2CF+Et7kyh1Qn5qsaoAVhyoWmCttaMFMfiq4WsFTBKvA4
	vgzlgeQooNbmqvufgnfHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797238506; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UUH36xvF4eK7wKnI4zsNrTiGrBc4+FagKuJfKKaGLSQxbPx
	f+zDf/Cv1SemuIw8x2Lw5eYfl+ikS4mhLYbuKi9Foa88+CsgQbUnFSpD52TUdIRE
	XLiQCgVwsVBbXKM5yHdOOIFkBOmi2xki/R60U3jcqWwtwHZvVHp0uJTAYxOC1rwq
	Vo9kB5VH90uUhpTC0GkBw7b+e6fvHGGuoeW3MxlF9NJO72SziOAm/s+7Fcav9S5l
	Akd6ZOj4LoUA98UKcmM+igfU1OwXBG6IWxAqlJMo4Lp/tOv9jgpqTK0lPTuThKIC
	e2BSv58arysKQQoysAlolQJvmX8wQtMCWFKBS+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1rRuY3vLGMtKG6Sy6arFkqOyHSvI1kx/6+YCY8PsPno=:NQB7xTCWMKgay4gfbGe37UioQQeDF6gg7/4JfTVg+FI=;
X-ME-Sender: <xms:6q4faz0nAMK_wcM-6dyHhogBxOwOvpe2ngG2u5JmOS1FFqg5E7476w>
    <xme:6q4fa5FDvDIK29cjZJgxg_DHIPfWnyTRc4v36wIdgLWkLQadK_xrh4XhMmiFBvcjk
    EicgifLnQ437nIKxbTu3uQYdCftCqS-SUvKqicYr-BQ8zf8LJzp7A>
X-ME-Received: <xmr:6q4fa44YczTN0rbvf_1HaIxtYa1YWjt7b9b9x1Lot-aC5LwHFJ1Fnw>
X-ME-Proxy-Cause: dmFkZTGLZPpS+A1bJ9ZUIZZKLG3OS3RWILQnNgaElvWTPyMAQYSRR+m2fedtb6tJT4rIRF
    mx+HnLRZwLhz4+OKMjZ6JSJziANgnM8T79DGX6zknI212V8Xj/CjTFpYZuLCwQ4DmwLItg
    /v2wokpPbu7OTWkba6dVwfZPCjioi2t9lguKsvkrqxw4X0C5vw9ln+qKIL5118aj1ZketT
    D70ubszDMcJZ4JYblywWTPYOUdEb6Qc+9EAbWBSi6hoRJuudkVc2JHFx5gaLz+PcnXbbQQ
    eX1PBFskcg/9sx12BTv4KFDPLqlrs/3iInnkpFqWlhFhh3EL6C6J3xciZoyxV5WgrV7ZXs
    0aqhJ3TQnNyFNltipuV3H0K3VIRCCcOYFpt/2EZiuPqcpL+sGvoxNI2KJQqoL4CXupKzN9
    om9fF2hjuzjHY16LhaohS9li+xoh1lPPKHydj01aCpHEO6iSBp7S57lePiyrmgbNuMRCEA
    B5RSN5RHjWTDEQosNvVyLN0PqBHvyzZVo1XeiEBVe7SxyILejRy0vtFDsFlVugU1BrgZEH
    fHPnPr7tKs17sydxM8CTfXa89Oy9pmHyxjXuUBSWv80h37jDM8hT8M+HPZtHsOwGAl6tGJ
    PbQF1exfqeGEY1eSeyqOMDHOA4rz1USHJ1/O8Kadw+kM5QAYvViMwgHMsBnw
X-ME-Proxy: <xmx:6q4fa3sWGV1CJV6o8JY_uKxkf2p1vPuHJvxkPLxt6v1WixrGLSKx-Q>
    <xmx:6q4fax5Khj4f1XvZDkv4-tlO7G0uv1IJGhNLdu1Nf5-v0US8GWFPjA>
    <xmx:6q4fa6XQAuxhvuYBbsqGi_3OGCzGNTqBFgg7F6i-2cfr8zKN8f6Xjg>
    <xmx:6q4fa78nrvpzn0gYhNt2VBUVBxtlCeku-9bFl3irKZZ_4cfcmkxPIg>
    <xmx:6q4fa0Y8Z6c93fh8Gz9fq7ji5ziTjmygWOJS4r8hzgy4p4NDiuPP8LQJ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 03:55:05 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7ad0f340 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 08:55:03 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:54:57 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v4] blame: fix theoretical leak of suspects
Message-ID: <ax-u4VvkVQxNH8sW@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v4.git.1796990736543.gitgitgadget@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <pull.2330.v4.git.1796990736543.gitgitgadget@gmail.com>

On Fri, Dec 11, 2026 at 12:05:36PM +0000, Onur Gündüz via GitGitGadget wrote:
> From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>
> 
> When setting up the blame scoreboard we also initialize a list of
> suspects that we may blame to. In contrast to the state of the
> scoreboard itself, this list of suspects is stored in file-global
> context. And while we initialize suspects in `setup_scoreboard()`,
> we don't release them in `cleanup_scoreboard()`.
> 
> In theory, this asymmetry could cause us to leak memory in case
> `setup_scoreboard()` was ever called multiple times. We don't
> though, and because the suspects are stored in a global variable
> their memory is still reachable upon exit. So this leak is purely
> theoretical at this point in time.
> 
> Fix the memory leak regardless of that by releasing the global list
> of suspects in `cleanup_scoreboard()`. A better fix would of course
> be to move the suspects into the scoreboard, too. But that requires
> a bigger refactoring and is thus left for the future.
> 
> Helped-by: Patrick Steinhardt <ps@pks.im>
> Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
> ---
>     blame: free the suspects slab at scoreboard teardown
> 
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2330%2Ftetsuo%2Fsubmit%2Fblame-lifetime-v4
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2330/tetsuo/submit/blame-lifetime-v4
> Pull-Request: https://github.com/gitgitgadget/git/pull/2330
> 
> Range-diff vs v3:

Thanks, I'm happy with this version.

Patrick
