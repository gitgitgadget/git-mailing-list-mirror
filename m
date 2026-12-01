Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127677;
	b=dQW7TjzPgThZpgFCzCxZN0dm/39vy77zOe2YL/hVncr0ghRs/gBbZM/2Q5Rtl0EVRLDE
	 RNOtCbtzpRPDH+Y7Uei7k4L/oIISE+eaIyJGk6ME3l2TD6XtD63JX5ZSNJg5CvNyxpbMm
	 y1BXCDszaNsOG17aCoDVXO1AfQd5WKHfm958goSuZLrCBQGzr8nV35wLvsfrg7aY4dXyQ
	 FRoMpVzDfQlTt/8MzuBF0Zss/snMX/wURgPN6EArgJFMF5KprqDTxwXya8leUXMRO4yt/
	 78VPx1qNy5h0NItXyugxDRj2b63VayyY7AX7TccuYEQgGuisQgI2wZVhUE5kZwp92Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127677;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0Od5NZftmgN4V+T6QU8Pt/OnUvnG8QtisKs6tLlPXnE=;
	b=bKx8pf0ocvOB3RFM8nYL6ojmoJ3wTp8pvN2J5IVawICNihojXoLHU+a+spxO7Lq7xouq
	 PrBtZmJIcS8HR4/reA193iHhLXDmMYgDvoB4kFsl3Bs8LOVtldLi5jflFsFpLBf2ZGMRZ
	 /ju6V4n9Mhv1Sy5NIffmMu8djD9+ainFRrwxjJNRMEjDh53CLSbVqmnNEnbIWxJC6IaqS
	 4v0WtpF5mIWkbzV0xB90O1KeobdSwcBAiv3Hse/v73Uxm3Uk09PflEvYDnx6nUY1Itkjl
	 vxi9rqYJtMbe3hSriL0tT5wmDfDdVmcDgtz2D5AqYftXtIHhZ6LW4HFzieGknpQjJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=x50pp8Ec;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GwhB7mjZ;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42913606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 12:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42913606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=x50pp8Ec;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GwhB7mjZ
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7A1107A074A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:21:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 07:21:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796127676;
	 x=1796214076; bh=0Od5NZftmgN4V+T6QU8Pt/OnUvnG8QtisKs6tLlPXnE=; b=
	x50pp8EcsHPPHESy5d471eT21nTR8VFXD0ilbxNzAoAlkH6XhSnUp+EDtbO5ToeL
	SawHKYWZ0aJsomDVaLXCSt6R65/H+5c7gfeFPHBD68HGLrdZmhM27tF5UGDDVulG
	ubnoRXi17CK+F72lidAlxt1UEzwfSYPX/iESrSTEqZhS+D6nvEQ8ySh7MPksFUYm
	MqBMSd0upJKv757bti/vt+QRV+f4euIlNc/zGlWr0zXBGeoqDBHqBkSKOJEsdxBZ
	Oh/FFub4W+wV04w0VPfZ22nPOyguy31hzaf/3yb+SHhdpOgDeG1yrd0R+2Jmf8nE
	fvWySS15KxMqqcAbHOwBuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796127676; x=
	1796214076; bh=0Od5NZftmgN4V+T6QU8Pt/OnUvnG8QtisKs6tLlPXnE=; b=G
	whB7mjZqrnFthFWsTOu5DItz6EBYYgTfOMoCW0gIa6ytImLTxqTa1dGbgaYMMzU8
	BwGsdelQ/pphRcx0dvjlIk1RG3uDqTLNHmMp0BCIecAm4DF1A1vOssZcp4e9MCdm
	OhpuEVJJQnwgmg4lJ0RYM8+Wpr3gtLfQCUeFX2qUfl4a/qxF1YjjljxR9Nhu1m2p
	2wEjzBBaCImmbvY0vlVEiqLxtUEXWhZjsZ7PJQNRgf04zLM2B2zGpjM8DVl1vXq7
	ro6eLnPW/Qxppxp2VsXHsQ0caYpNhNwq2EtHXM8qA6YyL1BgHSADSpGdYS3W8HOs
	bPvjO5p6OUkdGy4CflrbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796127676; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sDcKnqWF70slacAXC+1GhG6lVr8M3tFTdje8QYzenlnGmzM
	arUpXmXjMWRNhaH5lZ4uwvh0Wa9uG1EuKcVGJRpmz9Fgb619PzKmcfZLwBsZJsg+
	gppDx9q2CKzThngKwJWgPinf70v6vIdWLiKPrxnwMCOgHSsUXzZm6Jz36slDT7W3
	InI5mIq36rccd6r5NzWmqFsNUxyfehGnZtXIFCE1k+WQL/Ij/jc3OS6Z7FeJby7U
	Iyft9+q5j494TIat2MqUhSCwc2/ng0SYNj0cY03Do1WIq2VbIa7NNnbihI2nKiob
	+hv8wtDX6rcRwDWXxbfE7dDDeym120oqMr0iP8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vTOtfstDoFU26UE+V/IKJ/KMLEbND20T63x17NEQc5M=:tXS5pwbO9lxFreBZ7BCXuRi9GQdE6fbO4Ut5ybMld8U=;
X-ME-Sender: <xms:u7sOayZYfXuVlgtRxCOXZ80wdIJiLmd0H_Wx5fuuApPpP8dK0gR0oA>
    <xme:u7sOa8Zsx8tBvJW2WSOIIzGx8X4BbDilj_gc3nU2uzWpY2702au3rK8FoEjG-UL9k
    PY18gBNKygFf8kxpTQQZWBJhP9pTLxstF3MPFRtpjXyUELEJvhYSEQ>
X-ME-Received: <xmr:u7sOax9CFVghxY9d9F8IY6i0-q2ZbhBP-0yEFXsrTrpcKY1PBc75qwXMIF89yVMf1skjww>
X-ME-Proxy-Cause: dmFkZTEPhxiKWeKTk9hsjPR8jbfhvSZHurS3bET7d2SpqtDkmKGkPRqv/gaHSbLWtPSGla
    WUyVbzqgDLLOpI8XYHdv9hegDj7WKAu4GTgeBhQQ7n/w9w32XZDQv/jZXsijJ5J9ujK5JD
    iD7bWvWa/24sq8zTWBwAlYGve00mFt4t+HelpUsykCgQIcovzd7hAz7iVdUUE/ugHARI6H
    byk0HpkMPUAte/72gGubkZ0z4S7D2NACN473+ZcNigHhJDmGEQbpn5XBORPP0RO6+7qdpR
    7BMkcyf1TCYYXX6Tz/T760D4KXk6/QvIqQIxNkv1X6ZDRkTXWW1+LhhGVojTvA/lV6Oebi
    w+kG3KXZZA6MuwGtx4RYRAhWBJARZvpya2KSAQZQpi7C8FFwQIHtkYUhntm5ba+25HYkxX
    V7uPCJLC0EPm+oRus11pUKVg4G2TIEz/HyI8wzuJjaTLklZCXibFGRLKDxHEgrr2SyB0zm
    jibgwB65T0J6u5DZB9FVoVOiw4EIOGg6/g6TxbMj70tRnlqcggzQpmtvCIVegmO4NZjog3
    otaGfSE/vQhy15AvqtsdEuWNotXfkgkRHRpnX5gAPoRNWH2xENy1B/muR8yI/qrOxqSIJ5
    cYsOuIAHDmXWVmWn8DxN9XHSRSpedLL96TKxyCnlFjzv9T4NPHITH1hhEQkw
X-ME-Proxy: <xmx:u7sOazgPKUrtQEXD2Ze5h6Gye3U1uQczfpoTDUTktE1RhQa5LmrvDQ>
    <xmx:u7sOa5cACbxuimkKZlKthS0HmrP746V-mSiEkELHoxr5d0nP50oCEA>
    <xmx:u7sOayo4J_KSgU8d0kp4MiXTsqPkcr1ddRgdgf6ahV8HZrCTLKNHOg>
    <xmx:u7sOa2C5yxEN-vV1f94FTcJT4Z4KsbZFeEAS1T3o0GF8_34Yv9uDAA>
    <xmx:vLsOaxellTUx9P4t8m3wTgL7n2GYbNFHlvIZiuH4_TCYkwdYGI_vMaYB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 07:21:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f1327f6a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 12:21:13 +0000 (UTC)
Date: Tue, 1 Dec 2026 13:21:10 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Cc: Junio C Hamano <gitster@pobox.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [PATCH v2 0/5] doc: move BreakingChanges to a manpage
Message-ID: <aw67tiqwsRxPVqpF@pks.im>
References: <CV_gitbrchanges7_please.d1c@m5gid.xyz>
 <V2_CV_gitbrchanges7_please.dc4@m5gid.xyz>
 <612b6065-9043-425c-83a7-2cfdbe140c4a@app.fastmail.com>
 <CALnO6CBuKKF=nCObFCK0coCDqbK=OJTWEshEtj6NaVV6XpWGuw@mail.gmail.com>
 <xmqq5wyvq9p8.fsf@gitster.g>
 <ab05a3c1-9da7-498a-a9bc-d586414ad0ec@app.fastmail.com>
 <xmqqy0bqlqez.fsf@gitster.g>
 <a219a76c-faf5-4c50-9560-bf48f65167e4@app.fastmail.com>
 <xmqq5wytitcj.fsf@gitster.g>
 <babe9844-2dc7-4fa4-8678-beb4de802858@app.fastmail.com>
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
In-Reply-To: <babe9844-2dc7-4fa4-8678-beb4de802858@app.fastmail.com>

On Fri, Nov 20, 2026 at 03:38:40PM +0100, Kristoffer Haugsbakk wrote:
> On Thu, Oct 22, 2026, at 18:38, Junio C Hamano wrote:
> > "Kristoffer Haugsbakk" <kristofferhaugsbakk@fastmail.com> writes:
> >>[snip]
> >>
> >> As an alternative you could keep just the previous breaking change
> >> discussion like mentioned in <ar0cjf3rdrp6NAba@pks.im>. Like, when
> >> you’re approaching Git 5.0 there will just be Git 5.0 and Git 4.0
> >> discussions left in the doc.
> >
> > OK.  I was merely expressing my worry that it might be awkward post
> > the transition, but if the manpages (where? in section 7 perhaps) is
> > the easiest to arrange and will not be awkward to have after the
> > transition, then let's do that.
> 
> Back to my question of “Is there any interest in continuing this
> series?” This topic never got included in `seen`/What’s Cooking and
> there isn’t any actionable feedback on my latest round. What’s next?

Personally I'm still in favor of having this in Git, ideally already
with the Git 2.98 release so that we can actually point users to what's
changing in Git 3.0. And from my point of view, the current v2 is
already in a good enough shape to be included.

Thanks!

Patrick
