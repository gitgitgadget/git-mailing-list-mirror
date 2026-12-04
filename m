Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393529;
	b=Jnq6yswHlh4vz7Hov1XjGEWmYC6aWbpmtYZCQl15bYzCNWq8un68/AsFe/xCr5tCTMnb
	 3AALh+MIugnOdrr7a7TwWrZK066rP65Gu2pFCtiZ0xJXzvu9By8MSxowAl4ZkJwQciB2m
	 r7Z4NvrG431GnKb9o1vnb7u2Ig9s8CXu+f43ls6PCfHz54TWL/bTB7BoW9rotZ64+got6
	 z+e2doojtNTTDxdKdvsXQPnfiraTd0DqhQNskLb/qtKVl2Bty63/sbmFnLpQZnvml46xO
	 Z46ndliQOtk3ixA3aNC7g7mVyytAS8nmxqDPoDYX0msgo4JzOORJEXLzIuSCVSWhX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393529;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DamoGXyqvaBaV9jvSuYkP0D6/qfx8mXEWoYigUcGMBs=;
	b=ojIZNpJ8liBNpewJpOiTombiP9/LYc5Sl3V+s/6YxhQoNyrWzzg94bAE8P6F0l4TKcDz
	 iaq052jK4ANHDCRH2ie3cn1HTqwQOQhGK1YwcHQBFX7iu2E9AZDLjcZwv35QiPpsWZDL6
	 nsF2Wymfv8uRFREIxdNJlNEW5Alm5iWgGRaHKn6aXKMtqkSw3w+1UX6yfzIVMvub5ztoM
	 2fFZ98/c6SjJ7XczLHo5IPEPHgOgfVQKlBYpjEJntkEIItXHkTRRCk2I55fHJxBQQSv6q
	 ze00Q2qHseXOPlbowBXAwjB/qwt6wBF/VedYQ8A6JJzrsNoQr9L1GPGY8mh4+24pQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ketS0Gt4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zz3n02zX;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC43C606A330
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC43C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ketS0Gt4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zz3n02zX
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id AAA7AEC037F
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 09:12:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Fri, 04 Dec 2026 09:12:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796393527; x=1796479927; bh=DamoGXyqva
	BaV9jvSuYkP0D6/qfx8mXEWoYigUcGMBs=; b=ketS0Gt4A/cH+u9t8o2DI8Ehkg
	Uw8dt8DlhXDdk+FZtAYRZK/paFJUSa5IMqFp3mIIshWQW35gsfaak5XhjExE3hZp
	qs8dnnskE8bsp3cYE+7PoWRnpaS/Xly9qJ+HLTxvGghP1078O8oP8JVGdjH7qxtz
	3WeYW9KoHBEVNpcABAo6NOneAwA3Wq2+cj+oHYqHT/zCs4+AE7j5kL9NqZTfqqwK
	i0qk9NNHu6Yl/JgCIRHcGOkE4y3EzR7XeEUOjpvIP1ERTWU/gNuxkfytnLli9IY+
	haU59q9KM2jbYGib2NDRgMHG5vGmWqgk2nZKFF0X1hNg+tGHytLmo86JcnTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796393527; x=1796479927; bh=DamoGXyqvaBaV9jvSuYkP0D6/qfx8mXEWoY
	igUcGMBs=; b=Zz3n02zXK0zF2x5sobKYZ9wHi+YJBhhcF/jXEgR/JS3PVoUPrIW
	3+vMLXeSqq6+4dMiedQf+w/KI6dxKtKThCoSigbrtx1xyEeg61r0IvGxSikl/M9p
	55WMk3EdZKkzunGhYYKtDCDHbkArPZrVJotqWKOaakHVgUI2aO0Z0dEezR7EmNp2
	KGvc6joRb1X0gxlfCfkQI+iRR1X1xPl3Iv8iwrLpnbj5+KtVmepGFXbrgQj5jsT/
	M2KYYB0jXDskWiMq8qW0j77eCkG3vUFCkZsw4LATOOudVw1+O6Lb/Rh4femqsA+U
	oJPLq2h/XAptGXEx2XteCyLzxSCCFLfikQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796393527; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:q7KfYl0MEGojZLCGI02kcLUDFE6LrpK/Iv4rV3DD0iX2Z1a
	ZwzUK36KpUKO/DEmv/lEabuQZZXf8XDt7bXEMvMoX2vHmAsgHnlDL+VvUT/hNOvX
	/2vPq6Tqw7CgLg9a9xtkGK2GK8P/BReeHoYJgmalkLgCLas6OBgjm080zCvnL0Ap
	6Y9Qr1vUUzzzW+3skwqsR0G0wqCUB0uGslzGBNKa2zYPXCvCMo21a9b64oZwlmbf
	v6FvUaZ/AUze0CLhDp0x74tZkUVYYG/Fyft/bAZ9uu3LxPtjKQlionReYlSQl+sr
	oeVgyIwmpzGZ60FDAhmSadetuwH9Qbq6OEzZUKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:G8MkrEw2iLQlrIAIZMySR3xXRap6X6/tjQpA4vd1YcU=:0zMkh64YlQO4/kOxTtYD1KjQ+Oi5Xws05gLuG6qbh08=;
X-ME-Sender: <xms:N8oSa27x2G7xTENC29KjpfHxTBiTibP6j32TH6_9dyALrYrsXx0_Iw>
    <xme:N8oSa2yG3CvnUbYgNBq_-1-nkFyMvkosToSfYglcN5ae25SeIR2IMcZqI-vvCM3um
    hayioKIpmQnzlyr9KTROxgk8xHGSf4aQ155FInkOPlGRpSY-e4YcZI>
X-ME-Received: <xmr:N8oSa9zWTARP2ydIspgSfT7ONuj5l618MsiXf7RY_bLGAcYrdVu-0s66_GK0MjuVc83E2Q>
X-ME-Proxy-Cause: dmFkZTGMWieiwIQjkVntLb7Kr6MiV4Xsf+S+YpKg9QBaGOAfv/xs6DmEqk3izvrQZyQnCG
    USpEUc/55VGnPDv//2kuAjO13nrrxUX1/A7KmCvYIsokgt/jG9+/IsHM3+nfgsMpZHVPFR
    AY6Wn/7xj0tKK+3XPYYoHs36Kp6RMnX51vD7qf4GdhJM+NavIJvMLXLQXMzYGERj5EeDPf
    IUpe3Ho4m/a1HfQa1q8wE22B9azNXAubbThFtYi5cN3Ej4uBCweKO1jmK8DN5gh9lhEGg1
    QjiZNd0X6fdA+PHK8P+zTiNXy+My9kB96NG+rkUDOlL53wQMjKV8kdx1Lf7R5HzrQBQoUp
    EeLCqO1zJHKIHQOSRIUucCfClCw+as+zSaDW9xEI2jh28zAJSdyWz0QrFkPLqUmhC6gqeo
    6wFKNHSlQbFwlo/ucD3NkqL4DN+CEVfMLmWNe5b+YYlccxDnbunh0WKfUzK7wwXLxHgTb2
    2oEORLH0Ux8dFmXry1pyZilphI/1G33ac5PKq+lHQksnCfCzpqetStuQWHi5uY8pgYUENL
    WjOTeKB3fbWQ3GsU7bLbbJ+cx2GUjOt6+EQ/oMZDK1c0tSc2dKIWjjkSw5yDoQjdy+OhrH
    Ep1ESKfi4rI2zB4MoMzBGfhWl/gfVyQ67cesqImVfMf/cHL29rGbCdraesZg
X-ME-Proxy: <xmx:N8oSa-xNMj6ecQkVCDzInw4NKSqncyF4WsobpENAnvWMAUB8stRm2w>
    <xmx:N8oSa3byEmAedAYchI7SiCA4lasfHDQcO-kSlaaUWEtgwLuyyvgEKQ>
    <xmx:N8oSa_WZq8pPrbm64cJ1LPOR0t41CDyZFlWvx7szRXU69vl5kKtylw>
    <xmx:N8oSa1jzdzGmUUpvXOeo6utll2TANRnv7Gz_c0sUs1NGI5sAIZVPUw>
    <xmx:N8oSa4Lev0GZaC8urlMXyF3h4flyOLRAUFoi7OoS5XSO2us3B2y1bKvy>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 09:12:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d063e897 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 14:12:05 +0000 (UTC)
Date: Fri, 4 Dec 2026 15:12:02 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 0/2] builtin/reflog: expire each reflog only once
Message-ID: <axLKMpPJcxCjiVKl@pks.im>
References: <cover.1795290319.git.laveeshb@laveeshbansal.com>
 <cover.1796138650.git.laveeshb@laveeshbansal.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796138650.git.laveeshb@laveeshbansal.com>

On Tue, Dec 01, 2026 at 07:43:03AM -0800, Laveesh Bansal wrote:
> This series makes "git reflog expire" expire each reflog only once.  1/2
> puts the --all and the named-ref paths in one loop without changing
> behavior.  2/2 skips a reflog that was already expired in this run.
> 
> Changes since v3 after review [1]:
> 
>  - 2/2: I added a NEEDSWORK comment that says the check does not catch
>    names that reach a reflog through a worktree prefix.

Thanks, I'm fine with this version.

Patrick
