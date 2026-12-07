Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652224;
	b=jVPVLKr10IeFoPh1SIAs3tf/GBq08tkXhBl28iodtZmKLEVfAVUvJHAGxjCC/wytwpcu
	 UbMEhq4rAyqdPJAkoDhtFdLD8vhPlfhsq/Nl1IhZmuds2zay2e6g8Z9RaldXiq8uwWMKb
	 asj34NhmGYSOZjI+nUPLzRFkWeTpRjU33G1s6Yt91RXT2SMFx/tjQxARKVvQRWgLIySGD
	 fDtPEIc2QhkWtq/KoYexXJV4GkjaJEHwkhjf5eTNkZHe8cAiyYgUP9uBBcwSbj34EswrJ
	 KDKL8+qk+HQB1XtEXpQ2ZB0Wr6lJRZY4f8c5vSHVIUM0s3Od8tc14laCdJOMSvKVjBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652224;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yegatLbkooEnWmPNvXkf11f6TEpPJfbRnvRWTA6O1zo=;
	b=ghLSRpvL163Q0/WsKtO7TF2IK+ixWMGbTRAGbwmcJuB//MO/gqXbaOF5zHETBwVruzN4
	 GkstdyGogjC82n4AbnuGdGHaBA9tZ3Qt1d61KjEMKswrxbmAe6vLnQJSgyG6DOffjz5gB
	 bb8kBaY37/gILkvtWUMnLKDx34fzLG8ig37xk7mf7kX7NGjd5EGLpp7UnZkaBw2S+Isn7
	 bvw9i2ky35T7t4ZKwxiFcFwKSgtRiiCA2JXJ8sKReJOhRh65Zr+BROEYxqAZAB5twN3xW
	 BQ6tNlRQ6a0g4WwPlCzXpS0rsM8N0MoNaCR+n5ZAr1Jf8elOJ7V7DnPHc2Vd4HcIHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=F3s0R2bt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XKoRD2Df;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F665606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F665606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=F3s0R2bt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XKoRD2Df
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 4E95CEC0300
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:03:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 09:03:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796652223;
	 x=1796738623; bh=yegatLbkooEnWmPNvXkf11f6TEpPJfbRnvRWTA6O1zo=; b=
	F3s0R2btC4dHTa6vK7gbcZaUaHXdVhpZ2EbO6N7Qn0vRe2aIwKfoNjYywWznSbYe
	1p5Ha0n/HMiR9y6KZZA4kxnmTl2SyOwBI55ZlbENMMJ7ErRTyba7lFdjcbcPFxaK
	upwhlCooIlUgu3tMoiHBvp7cUPWLaWD6Pfd8zj3WvUnAZi6zDt3uF9DkwkKpLZov
	heTQPpL6C0u7GmLBrKbfCneLIciyNkwR2NOb15DHc61lGlaVComBg3/c+pEazLyh
	qGzoimKbDtPXBsXGU9JQB5ZBFfbYh+mtpioewlA++lXm/PquNkYsoX2pC/LoDAbV
	FuABI0orLjEVhwIzYzW+xA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796652223; x=
	1796738623; bh=yegatLbkooEnWmPNvXkf11f6TEpPJfbRnvRWTA6O1zo=; b=X
	KoRD2DfBjeOCf9l0CibqfuosPA7nQx8b9VaEHSCvH8/zdBRlH94CO1dkMWYdnMMj
	E8MHYf0NjQXEEvOy9sebCTow5uJL3asDi3gQ+TUMvwiNzTp2ucXvNfJdVxnGdRsT
	CszBs2FxDQceqf+JOInJf4wEPiA9+ysalDZSum4Geo2GLo/nrQO1lPy+NztTG+Om
	eLZqPaYhIDcXMfRPkwc+FAkD2khS2FBlu3ypvu7aMviD2xjD2w1RTCt6bHvpFll1
	og9x9z1vKvU3EdLehW6LJ/QmTWPto6rcpCMY8l0aWfY+IjYbMqTyKfctEochLJSB
	ch8/PfJHIxc0Qy486b4rg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796652223; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hezarf3e51L99aOrHBqsSqQBwT8d9yLaZTbItg3ZCJ8RkT0
	iD2lCWQXdWC6E1aw2DUjOwcCNcYZWz4qw1TUJzu5fBS34hBmKdzZ0fmd/zXnss1x
	bwduq6+yNa6B1vBu2NPPlAcrbsrEBByI5IiSdcmWRc9uOdB3Eu5s/21WrM+malDc
	7OTCU72wtcer1ccDVzuftzb8CpYEoxmXafS87MHNjcOCQxYsm+nRkIv01ZVtGY48
	z5R9gdTvLHHsnr4ypYDv3EvMrPneyJdtEfdsCCZ+jF1CXa3pPAsNpFb9N1GMjbjb
	ANslnBUkoNm2XVP/qVMP+fT0j11SsWZ2p03rhPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pkOqvP+bU+ooF3G3Tb9WbknCtQzZ3Z92mxFOaaXM9KU=:DtZFRVfsttL45rXnP6IJPWsW2MtJNU4KFDJUXAA1gsY=;
X-ME-Sender: <xms:v7wWa1EU3bK7QKLrEOvj3qSxlUnGhWydTk3K0AgE_yy0sD3ddkPuoA>
    <xme:v7wWaxxk4HJjpIrVwyqiPJJDRPkGjjlg0HYcyY-Jqc_qhzcL6Vp5E8IpcWoHfg1WQ
    xDY2FriyzuZ031jU0ohkZapIkdQtbRuecbec7v355hoa5wZUFD7HsM>
X-ME-Received: <xmr:v7wWa0jQyUnplMXUgTuB9aNdTXF9-ad-W8cuPDKB50g-CBdDW7W2gg>
X-ME-Proxy-Cause: dmFkZTFmmlN3l+vBbY1NSYX5JxbxUTtmupEEcvpRib289lAuCutuzwiC8rjR4nbexn1DbW
    IZa5ReJjKe1x6Hy/QQDryGDfrJw/xJYC6yE0p+1v3K4AfNlWYXhFMePs7LHXYHApFGyUGv
    Aqcb3ZXZryX7XXut+YtBugitG00gsGVQEs4cIa6aTFSImoCBOTgZDhz3BQK6taBATR9FPB
    6VM7g9Ffljc3CoDBUJfv9EExy2JZAjUlSmfdp4Xn1wiSTkVLD/Skivhp6GQdbBD+Qb65FA
    f8/m6TnrNfor01u63k1ARzAs7NjlBXJTGAnScGQ2X0QU+5CTExA3arOi7+xRlvmax6PyER
    gC3VUBstCeJS8EJy1iZssmJWae35NHPMyF3VOUG9uJlo0XlsV4/adlnN5LVB+jMmat+XyE
    UhuIgI9tU2D88zD8aYydcV0GswIfBL0943ifDxwgfrPfGiNW/vPoGlOIw1cmvXTh+ERnji
    JTdy2B3UyIAj5gLxEX4YijP7i3pS4La2TMoneodzVn6zQMLBMTDNDndT331h/cESuOIwCX
    j13sWww8OSRRkgPkGcJzyYj00hvArEw7I6SgxQxc2w8N59ZeiaWYkO3gpsRS21kE7DNT5j
    /zTrq0JESLHGuIpg7POljNBCe9/xL3lsRE9Np+RusSAtwDByN57SpJ/YkqHw
X-ME-Proxy: <xmx:v7wWa0ziOBftLlcM_hPD9NW0hlRND4bUOi5_YB4cACqnxXL1N22pPA>
    <xmx:v7wWa_Id-u4hskYeWClJHRqtQPRwZlncgX5tZh8PGKQIAIdoQHlHOA>
    <xmx:v7wWazStD_k2dUx_kzNUsZgbmw1-c1XC9JXLAguiQrRZFkqcQvyeYw>
    <xmx:v7wWa_qADFOKnphX4tEeT0KQ9kROql1iBHFWElKbFKc1kqjBexM1CA>
    <xmx:v7wWayMeQFlp_PxvhrTEkhvY8lVbuyps0vlBuMGQB9tJnDSlpEI6Ewni>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:03:42 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 357d5cf0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 14:03:40 +0000 (UTC)
Date: Mon, 7 Dec 2026 15:03:34 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axa8tpQuG4HCM8lJ@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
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
In-Reply-To: <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>

On Mon, Dec 07, 2026 at 02:40:54PM +0100, Onur Gündüz wrote:
> > If there is a language barrier, maybe try writing the message in
> > your native tongue ...
> 
> I find the tone of the feedback unnecessarily personal. I would
> appreciate constructive feedback focused on the patch instead of
> speculating about a language barrier.

A language barrier is something that most contributors have, because to
many folks English is not the native language, including myself. So it
is not intended to be personal, it's simply a matter of fact that many
folks use AI to help them with the translation. Hence I pointed that out
specifically as one of the cases where it _does_ make sense to use AI to
help with writing them.

Patrick
