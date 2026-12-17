Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535625;
	b=BIegv1hdtuOHGJXGQzpodsuRcoV7qa9W7MNGRejE3eJY26QHhT5df7OKuSy5TdfESDnx
	 E7dRxjPvFPqu5EtEiOGk6nHY5K+ocVvHpcvmUeqjh7z09vcamRMpCPhbTY4IbGUm16giY
	 b4gpOTwTGv1GnzdEhgGHsV7B6FYTIaZLBAkLdSF3wyP2ej2ewm5gF2YQIrP7NtHZv5CTX
	 AkH2k6MNpdXOwycwD8wYJkzbBIErdcojewXld4eWNTqVc2ZXo/MwEkL92tXzp2NvS/1e2
	 l7xBMRhI7a82ZVSpK53dYqrI/XGspluMQDa5jntIu1FUxyzqiPwfPIy8B23WERjU54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535625;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ws4eoLUj+bwrEeBbVGxOpTRHV6Dujyxan4bek5g/E2k=;
	b=PEDL6/ySfTzA9dr9UtSSLLZnEQvx/Kbq73yQtqVUfUFTgJMNmaQefwjjOXaxPd7HSO/Q
	 +0k6kDWMOwUfnlwF+kyO1gLW+sN55LlXi1bKuEF1jpuGVvXgPZgHLMUH+NLsKX19QZiyB
	 bNG7mld1m/XFFgWmyFw4EsiISVhvCKNS6c9ZnKkCv4MbN6z+NZmYVBwQWEII2AUxyQcaw
	 S0ubHbo4W/UYpkSiS5wrNm8J37As366ylWwXBndid53f46rN++R2j96RS5kPuLP7SlAGE
	 8xgQvhu7mp/2wBJkPQet1ncVvetypXJa/Uy8ycvwyuYkXTmouRieUb0XSdDkH+DmJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daniellockyer.com;
	spf=pass smtp.mailfrom=daniellockyer.com;
	dkim=pass header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=WVxaIcOr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OaP75Kg8;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0DC606A69D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 19:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0DC606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=WVxaIcOr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OaP75Kg8
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id B0F2F1D00097
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 14:26:57 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:26:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	daniellockyer.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797535615; x=1797622015; bh=Ws4eoLUj+b
	wrEeBbVGxOpTRHV6Dujyxan4bek5g/E2k=; b=WVxaIcOr0tXcGl+f/Fbg8h7LiR
	Z8GH4ko7v8PXMufI6xdGQseSWg5AQZLTqgVOiFb0pnZngHzw3hjPvt2tgrKh79lC
	oJJBCK9/DkPbGeQOrJ+u/9GAUBYD18JtrhZm4M7v0NnVOigPRm350lWKTMKEcmkv
	kp42ZnV84EWsthJNmkcC0m+7w1RSHCUKoTv0tr7VZk6bm7ecPsoRd5jnJ9m4DoAl
	LdLrUz9L90mzZQPgmGv1g/dUR7/lk8dy05S9536GsM4kN9WVf0RJKoxRVL8XEv0i
	kt0QK8tQxVxN+YYLJ62U4si4YUoP1M7sFDwy4wc66kI7gtzptjPMhwDhrBEQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797535615; x=
	1797622015; bh=Ws4eoLUj+bwrEeBbVGxOpTRHV6Dujyxan4bek5g/E2k=; b=O
	aP75Kg8bIVlCmaRdnRM+Vkv3ejnnD5mCOxlY+BJ7jCTJgAbVWAFMLuXW0TcQqdlQ
	vSByI0aGD1uqM0FV7BKQHWnaju5Ug+kuxiaEDwtb7YixzTWj22RohrIpip/8ZAL9
	fyuMao8DPcz3KxLFJmHsq4ReatLhug8eN0LANWmd+4XGHl7IlHMf8Og2IqOR4KjO
	xvcgzyHEaOgPCm74GStWDqo7fZPgn5hjVKQ05H5FD6O/7JuMVnOzZqE8P6BH+GBS
	lNXqk6WeroK+nTXCYhV26qDX4GiiH/4iOIdEi4sjw25UDpoEQgWI/SoNw0iOmhfk
	6N+nTWMJMGyn7AB+5fwMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=daniellockyer.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797535615; d=daniellockyer.com;
	mf=PGhpQGRhbmllbGxvY2t5ZXIuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:j4GRJMBv37TC9fB8NHaZkhCO+E1t6sU7xH0uS1bnV1Dt7MY
	JztMoROON9IJonPW7D33+l1CqblCGkNkIRw88+fsVts1uzPwSR5tTZyrRGQUL9/L
	c6agl/JTE+9IOgw+aGcofPqywSmoTprV+5bpgArKkoup4uPr7QDcZ8UMPX7MXdUR
	AbfSNooUgmvc1Q+GNwd0E6BXegD5PGQyxzQw9CzrGOXvDc2nj1MAtRdO838SOuuD
	lBB7Pn8pvohHYr7mQrwHZDCzMgMpmThH5zUZSaV5C0R/Z3NtBKOVqdk7CFaEbL1x
	TA9NkkpkBvL6D2r5Z5hVYgbNr5x6AOvq9K15D7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Jy1xFA7uvEG0oLSoXBnprHz6t+DswsVtd0SnFD4FV6s=:Bgqk9eBMWJu/bVnSJ8FLsoaguHZbHjj8U2sZD8bS3Pc=;
X-ME-Sender: <xms:fTcka8nmvXiIpulCEO0oOCWH4HMJld5tlRwoYH3VZvk3POEuTooP_A>
    <xme:fTcka2qtDvFbmzsqE7o2N8caDRwRIqs6em4XipmMHij-grstf7CJuXXhDlYVccWq6
    WybEMUtgPQMzn0WVd63Uk7HBnPTe2daqy8erh3uDktGe_0GwM6mSVTn>
X-ME-Proxy-Cause: dmFkZTFCT19aS9ZY4Rb0f1C45HV/Nb0L1gdG6gTDtDF0wLirH0pS7wa7xO++ZDUHjA9XCF
    qFv0WLw6zc2jdH+9plHP3t0UClokAGMChpSgtx/I1eIdcKXhiDchm8N2FCHleg3MQRciLv
    hAd0KXHOk6sBhPtHY196cN4P+JxgXmjMLfZ3RNJiRTiLALXgQr1f7Eafgr7drh6XdvqGTA
    cxMqZgOy3WhmdZ3ByMgMYNntyrNtDWc1KTSXDp/s9/XDagD9PkMStBJV97bzT6drG1bXkh
    r7pEPNkyH5G50hPpHzd2Jm9Lt2NAKqRoRuiCXqdGFnUCARfQtTdqsmPLPaUEm66lxgpTdV
    gvjP128xQMbLOMKvbzIxkF+pAagRkvXD+UUVBJqQa3n1CAow2zATPBl+qB81QeUguzks1w
    jOJw2R4K4kfB9SJFF0s37gc9S9d6ZUOxlZj8dfDdZ1EUgEEr8q6jQw7+7xZF/rs3C53fN2
    jINd40/jBbmy4ZMUNnjBLhrJ0bZGRt0Hkx0eLMCArF/Qviko+pMZ92hyMVzYduD/kghc5u
    YL+l2YM/sFbiAFVptW/Bvdv2ssyrmxoi5cRu4uAMmutLrZ/UQFXn/SmuH47fe7BsZuJ+pJ
    yP0jtabC+8oiT2PRYJL8JgDMYY3mpSx1ZTryOKZdPLNrndp6yWZEj0BmG5VA
X-ME-Proxy: <xmx:fjckaxgogyAa9d7IwUsRhBG0XyAh2opPV-yzibYJQBX3TZwiCtMYAw>
    <xmx:fjcka9wlyFyD0WyGOR1-a6xsc7m-_5yUey6cxvQjBGVBNUkE-zVjrA>
    <xmx:fjcka0JCbWwasM8LdBYJp1lHASxj5-wNZtKIT119KXuR2REE0iJybw>
    <xmx:fjcka0QDdq-TwToRdPvKAbTc7LWGriAdBR4mmBLqu05BPoa1LnjL2A>
    <xmx:fzckaxcrMrIlzUNTFYnLDz8vbTm0crpoaAvWdeRhkPYEmnoKDAh3OX0I>
Feedback-ID: ifdd14462:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9CD4CF8009C; Thu, 17 Dec 2026 14:26:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArSikj6mG-go
Date: Thu, 17 Dec 2026 20:26:33 +0100
From: "Daniel Lockyer" <hi@daniellockyer.com>
To: "Patrick Steinhardt" <ps@pks.im>,
 "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
Message-Id: <574ce42a-6849-443d-b03e-d83868b69639@slotai13m14>
In-Reply-To: <ayJDRaOOxBMbu3_S@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <b13e7a2bfabe8b31a34ea4d4f8c4e126242bed5f.1797326987.git.gitgitgadget@gmail.com>
 <ayJDRaOOxBMbu3_S@pks.im>
Subject: Re: [PATCH 2/2] diff-delta: extend candidate matches 8 bytes at a time
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 at 08:52, Patrick Steinhardt <ps@pks.im> wrote:
> I feel like this helper is unnecessarily complex for what it does. Can't
> we just take a variant that doesn't use builtins at all, like this one?
>
> static size_t match_length(const unsigned char *src,
> 			   const unsigned char *ref,
> 			   size_t len)
> {
> 	const size_t BLOCKSIZE = 8;
> 	size_t n = 0;
>
> 	while (len - n >= BLOCKSIZE && !memcmp(src + n, ref + n, BLOCKSIZE))
> 		n += BLOCKSIZE;
> 	while (n < len && src[n] == ref[n])
> 		n++;
>
> 	return n;
> }

Ok yeah, that's much cleaner and produces the same result. Let's go with that!

> We can also play around with different blocksizes. If we pick for
> example a block size of 16 instead of 8 then we may use SSE2 on x86_64.

I did some testing and with GCC 15.2 at plain -O2, BLOCKSIZE = 16 beat BLOCKSIZE = 8 on both machines I tested:
- EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%, vs 4.823 s for BLOCKSIZE = 8)
- EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%, vs 8.245 s for BLOCKSIZE = 8)

I'll send a single-patch v2 with your memcmp() helper and BLOCKSIZE = 16 shortly.

Thanks,
Daniel
