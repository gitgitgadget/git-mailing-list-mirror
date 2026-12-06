Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598341;
	b=oHiQxVIRsyzVKfZnO5RpfXFJvlfMNvuFTkqEWv5I4pvZHueI+VRyKWYRc+bOx5KRAe+S
	 x7Eiq3lcCap7pjEwrz/jVk4JTCL9cwemK0YHlzEGY441PEM+lzrHONCQv2anhRimQIoL5
	 0FLDqfaeLqPKxT22GVfGfL/s55CBRIioXuzrgHsfz5eKtGMnHM0C+3dFJ5TZgVNeViLOV
	 4ZL+I7kyApMiXDWKVY5aLfbuYV+URMDFCu8BQrdcC5qr94g4O33htzg4U6VihLRJ61m+s
	 kVE9Ax3ATihxzWwyV7tUjeduAVS6XCamMkiIafeJ15M0wlKgE3P50PsnPV+YuS5ABUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZZ15+7YRnLSG9yerjV1HOGctk81hvJhbtLuAwu1PpQo=;
	b=R32QwHuJCpLzCPCkr1ju0yvREg0Xac+hGzbAUKx4fdvOGTGk+HmkE8mlHxRv796mXiEa
	 ioMnHtk/BnUnpFQrf03nh6Cil2eXNlcGJzGxek6Y7wN/zfydTYbBLLK84PSKbQoiSMJ9L
	 OiJVeF7dHPjtuA4yTGk7nhcdKaVNMytb+1S6m97o26IYnVlxjFwVGppF+4lmXYSa+hzIj
	 tkjBpR0Rx6B7ycw+i/49101PYPzITMA8mbDyG4d5uTnWo+gYcb81DMf5Lfusj3Dc/sATY
	 A4sZJrwI7S/AX26bKAbIgmMtvlWXF4V/P6hNP9fyVryo1zJXLG48SB4nx2BG5mQOKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=E976LMku;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xAktfPOl;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A3960A3828
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A3960A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=E976LMku;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xAktfPOl
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 88B9DEC0311
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:40 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sun, 06 Dec 2026 18:05:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598340; x=1796684740; bh=ZZ15+7YRnL
	SG9yerjV1HOGctk81hvJhbtLuAwu1PpQo=; b=E976LMkuBorlNGH8m1fzPW3GgL
	h/bLGU6DLg8sW9Nl1tEE0BfC1H7fnbNDTI0xJwivveuhPATY0V4acBsLPhUk6i5k
	eeuTk6bX0zMyLWd55MUuscOfUXiD8L2pAg60qF2Azhj77nXgJJ9Gkft6ciNvgNBk
	BLgry4NLLYusaTpap9JMFG8GnZ+JnKVJvyId10cukYI78yQNayehz8rAUa/arcTy
	pMsi6lPI0L98svzwOAUkQD7dZVGEIA78TRUOLWyJr4nFDoSak7bEzJEYFirzXeRC
	UzukMuUhwjIP7AgyzMR7qQc9FmcnahV9N0+ar6qKkF+NfBK97DUSwDvIrUEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598340; x=1796684740; bh=ZZ15+7YRnLSG9yerjV1HOGctk81hvJhbtLu
	Awu1PpQo=; b=xAktfPOl0lT66gZMA0uKhIRozI4h0ROHBNvD1S8kqoVLDZWDus4
	M48FiJ6m0Q/fFDsC4KYYmzRcNUjGwuakTJxwaUPpMjNrQEi6IKb3CVpAHxRn3PxJ
	4tsfPdG+5OD/46Cb1vjpTTdyw7AkMhgpbq1Wn7Lq4lXIZqp2tidizwc99bxupzmY
	gl/SYVpNwBQbtDXrb21mIUo8pu2Js+xssEFw9nHxGk7jci2mLjoJBUL3TaAfWMF6
	Vn8bUl/ZShvJVPDSkls5UPIUneeQbLUpXCSnrjSXPnzGom6iZpq0XdzQ8y7F21v+
	Rbdc6/o0wdgLlIR7g/q9+IA9MvAHDSuW9fA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598340; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SsnpLHHIPdfIXKGIUTqimWbHfJl3/+30vShSTJVQYHnwyB7
	YgA3Zcr044XH3WITl1g3ZwPC2xDk6g22ruw40cXkCazd7evEa0oC+jSrZkY1DWSH
	hmjc7fF+Kt6+Gg5ez3Ywc8a6Mz/k/Xab35NrcMNQD4/UHtam+esNVlffM2E2p+a6
	yyxdR8dLqpRZrxbw5MI08J16kGkJuN0nJg0pumzxcGxN8tCBXgEz3hHNijAbGq7M
	lEeBgoLxfkWYHIyRPXghk5OPSYLdpMpL0aN2fimUdkAxdvuxns8NSHN7YZuuSuAG
	oWESaJe8QVeWJbt5zVveozWg78xirF9h6X5CIRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:lP2jeYnCrK1N+Lwu7c5Eet+uaptEyfZ5VAAZ6JBl1+0=:grN9allKl58CT+ZWy+WSpGpyIWXob9DhrB2HosbUR2k=;
X-ME-Sender: <xms:ROoVay-E7WBs1YD7WGLSG_mnpSskrrv-aNnQzUtIw8_xQv3q35t7mA>
    <xme:ROoVaxx9oNUThNHBRybCLa1K84aPuCf2bMirKWAS2j5GUyLoHAFrcPNogl0GcYj4J
    ZvPoVGzNucJMEBWygW--F700AeOrB1a4VwzCB2clKQ8T4y4vKn4Aw>
X-ME-Received: <xmr:ROoVa-MqGVdDBCWR45z2vyoEg84GmkDi-SmrcDYTqSXtIdNa9sVQyEhJrPwb_83MyKl0j6IgvYQzB_wPMsKb0H5niceJb_6odCj7>
X-ME-Proxy-Cause: dmFkZTFLBMbAvRXhj/k5HdwqqBpGucel5Vb2GQXgP4SQxL/0wlXEPBXaT7CJdK9roiY/86
    cUZunW7QWbcgl3qcx3AQT1vGDPTXzaDloHy2jjwesegUcyyVZTTtLFo7Qjw+YKRkFPx/9Z
    VVj9xXusY2T1PQHwGE8QAF2r+bQ58LFRmOMlSgvhkEPVV3eXdBs4aoM53OzExeivcV2C5B
    2qBlUPiQLPLgAO26cvXdEg8caLYly1RqYXsv6xn+EK4CXpNmENo854yg54VhRVK7psMb4g
    31qYhhwqj6z1WYWZnf7Z/+n2iVicrnWJ12oiA+ivwtZ7Xup01+hTv68hvjEGpbFQldixAy
    XwafCcomt2/AtLL5WzwHvYHCvjWX1def3b4kJ2WJQUZLz83y6DANkP8dP5Xh9WNVhRzq7Q
    B/3vfcAamaDnpvKhzTbQlPeIpEFfsWag7Hd1l6zsVkdxEt9bRzXvbrsBex3uybnWMH4ZH+
    3Dr4e40YtqJAnPgeFA44GfyaqByYUVXEMDOOfM0Daou6eF4/DmRTUTjbXvkMV0Z4woxsKe
    rUpa3nNb8kO0pZHL7tWHzCpcauVWiO/JmBp239rQWsPUbS6QgD7v37MmJ5MmrQju+MDzmt
    GcMh1BOK7pUFVhTHQ1CJpgfGL/ij57Pwlln4iUBb1lOWFoo4ZqeiRJltgh2g
X-ME-Proxy: <xmx:ROoVa29SbIro0JXgFYIXjvkd9RYLpTqZTqAabZcKKQKBFtWSdsijbQ>
    <xmx:ROoVa75hwapl1puU6GR5V6Ziyfj86yYfmNi6Rsd66M1tZj8P2ZU3cw>
    <xmx:ROoVa85PBzKl1Z4x6mtGXcicz1QncNo3NgdAfBMPjeyLxnyOVwHHsA>
    <xmx:ROoVa0pfe5fT4o2aQAHCxn_o37zBNVnVetOQOUoUguk2tk7IDReh_Q>
    <xmx:ROoVa_nXyO-02r7sIjiSzALAVfnWa5975BbmWDerTwT0lz9q8P1eJxfb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:39 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jasper Mayone <me@jaspermayone.com>
Cc: git@vger.kernel.org,  phillip.wood123@gmail.com,
  sunshine@sunshineco.com,  kristofferhaugsbakk@fastmail.com,
  ben.knoble@gmail.com,  haraldnordgren@gmail.com
Subject: Re: [PATCH v6 0/3] worktree: treat a branch being rebased or
 bisected as checked out
In-Reply-To: <20261202072850.1555-1-me@jaspermayone.com> (Jasper Mayone's
	message of "Wed, 2 Dec 2026 02:28:47 -0500")
References: <20261111152811.99986-1-me@jaspermayone.com>
	<20261202072850.1555-1-me@jaspermayone.com>
Date: Mon, 07 Dec 2026 08:05:39 +0900
Message-ID: <xmqq1p7uf1rw.fsf@gitster.g>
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

Jasper Mayone <me@jaspermayone.com> writes:

> While a worktree is rebasing or bisecting a branch, its HEAD is
> detached. "git worktree add" and "git branch -d" already treat the
> branch as checked out there, but "git worktree remove" deletes such a
> worktree when its files are clean, and %(worktreepath) and "git
> branch" do not show which worktree has the branch.
>
> Patch 1 makes "git worktree remove" refuse a worktree in the middle of
> an operation unless --force is given. Patch 2 documents how to read
> %(worktreepath) safely. Patch 3 makes %(worktreepath) name the
> worktree that is rebasing or bisecting a branch.
>
> Changes since v5 [1]:
>
>  * Patches 4 and 5 (%(currentworktree) and the "git branch" marker
>    change) are dropped, as discussed with Junio [2]. Phillip agreed
>    with keeping only these three [3].
>
>  * Patches 1 to 3 are unchanged.

Thanks for a clearly written description of what this iteration is
about.  When having to juggle too many topics, it greatly helps.

Let me mark the topic as ready for 'next', then.
