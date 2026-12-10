Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904183;
	b=IpJ0X1HPYFJepsTOyGXkxRJnLOtVDtbznMSaTv2CkZcoHhv3NviRC9QwTwA9WVZ3x8LW
	 +izr5k+KtKWaGgo9FXjzIezl0I9mOqwA9AAbp6LVvdWB63WcnrdJDeYC4KUfyulwJKBh4
	 ojyvrS3NcipU8NvXxZQAwnVzygR0GrfCGgmXp+HzpVZFu3hzxCZ+Xh+ZGQ4DvA6e4+xIe
	 H4F7jegh5Hh2gReCPywHS/C9PaguLuutAw9sGQUY0ApYdNeeMLmL1lG09IsO6TZH/TlC1
	 wPIjTHeOlYi1shrnuzVGFRSWjO20QgWaMz46JlbjO9QER5d9bRoA1V1YUmpJTUQzf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904183;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KcHBpjJ8aWPbKJgObbTjvS+U93nQzi7WxbiVuu8AuMg=;
	b=KsRlc43KFCH0xLsNas5/rhW2CZxkJQeZRLkONk+q8gfgfMLawPUYeRyTbucHft8Lotjn
	 9Bcq79qMjlP38Far1050P64ASTicn6SkC6zaRjENMuojpgqTZXmgKkBwbp2wlVj91RHUR
	 4XOK0ZPbvytwLqRbiLHmqbKcxaWbq4xAPus8PTZp7kqd3Z2dXgQW0HpGiVIXdmOckgoW0
	 Pau56dR/L4GwwZga/clTH0loVr86spfaUzN/Bp/MODEVOccS3U6D7HbhtUZLphjUsLaXW
	 aQnuWi0eOF1PLKNbJIjWKgwBdj77EJVnULF9iMxXXKN7eQKlyvjLBN8t1Z7bQJ0AEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Kvag3Dz9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tGh5XsAz;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF067606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF067606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Kvag3Dz9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tGh5XsAz
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E5EEC140021E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:03:01 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 07:03:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796904181; x=1796990581; bh=KcHBpjJ8aW
	PbKJgObbTjvS+U93nQzi7WxbiVuu8AuMg=; b=Kvag3Dz9dNWFgrw1l2jLT9vlS9
	9mwpfQp5qxpfxifr3laQlx5RiOoSXrCBMq6r5CSZhlN52+kgwu8PMTF0QhsDDgU4
	Ox0VpvnfHQNeGuDQacaE9ffcswH2cvylfKkrc9YixDAl1Q/XKMLMuXtBBph+uZ00
	kLK3YifRpCTqD8HjSVgETiaYZWL3J2xQVwJ7BDAOSf4IOiFKYrCpj4j50Qt2Ht1J
	EwjwyizqcSYed/B1i7hCvlJ9iMo9G/czgO83gd26LiF3NxbFf73pDKNMQRk6dm50
	e0GgqK9Sidhv+ByhvmKR3YfepMWYGdLgWdzTRpiyLBK3tAxSZozHl9SMAOKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796904181; x=1796990581; bh=KcHBpjJ8aWPbKJgObbTjvS+U93nQzi7Wxbi
	Vuu8AuMg=; b=tGh5XsAzbFjZpoL2NgXoZZtdb9+XOYHX0Ig8SzHEPOsZfAzLrWm
	yCsOife7WPKrtcDmBXaZFJCnWdfucLQEuXT4FashD3gWGelN3BRPEc6S3BVtlsgY
	rcIkKXsYAFRTuPZO3Tq2PDE1SEIDn64XFdSxVxfrUFVtx4fOEZfol7BCga0WgXV8
	8CfLBaWxGaNs+H2J/bJOKxIf+7yxQES/eXvVJb7q2mideX6YEl2cJ+d3zr+RBXFr
	iadcQoPXpYDwWaIYmwL84WYgoxpCKZs0Fn+Gl831Sqo+BNfqmsNhQGsSt/MGeMOp
	jzX8tm8iTv7Owye9S2ZW4dB2IiMC+Op7Iaw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796904181; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bgxJQusBgUhcpq4qXAh3uiD63u+jdX1g9dnNL/k5NSNUvZD
	c3qYXLIo1ag2+Gokmrcx1scQL/f35sR7Cj2fI0eDu6ED9aCXDOlS29CNy5PPWkV5
	0hroPKGuhrBFPTlpfuSn83AqC2iFVykFOJXK+89OmRqa3leaVzzcmaxMmmCrFY/X
	ZUP4wv+7bS7lGE9SRlnhVs131v8jFduJo/ibatBwdfQxR5vuVg6pp7NwubnlAs1j
	VCXuEgyuuNnxD/PSCSB8XnEe049XEgmpMFHmae0z7ydEYk30xxUvKq6V+XE0n0Ug
	d5QYmJq1NnHuFonIfWx0Pc+ub0MW8Uotuoq6Rxw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:NxpiHJnjiP4D7fSZLninYhTahuADdYYFd1D4Onpch20=:MdYeBIaNB9bVNp6rui5HqvoqXNBk5r1BVOgYpJsOwYI=;
X-ME-Sender: <xms:9ZQaa8hioDLr9NzuMtIJEgb0MP8kSLIYHigo3ORj8SaX_xLt9qnnwg>
    <xme:9ZQaa8B_mIqorDqJwdqdO5v5hFN2Xw3Pduozx9sxlq1W85OpoTUBwYKOSONH5xsfO
    j8d53ndL62OGYIEqUjwK20WwxE5afGVpf24sACAPNa-y4fHhgIVw7o>
X-ME-Received: <xmr:9ZQaa5Hynrj0KYC9DPnWcR25kceyaJC59gfJD8mI9iZJkgGHWe2D_53JReFxRtZhZI9NhEojn43LCAaYWNDKesfo5CYDFliqNswe>
X-ME-Proxy-Cause: dmFkZTEWFMZYOtu4I2TxhiklVLPNT+LRsD2Qlhzse+zqvvFCsrNcoj+g21mBPRrynyI7+N
    uCT0FECv1b5Xp79SMbFsW1+hKyRDgFJ0vdymCrfib9DZkV/Ut0WF79Hc1LrbXp6KUokc6l
    i9Jy0xkWFB48CZQ5GaCJAho7AuEtoHd/6GbzqfAyP/DhFud6wiLlJP9HnkixeYEdWr7Gzw
    Swj1gADPh6MMvTq0VgSVwiux72NU7Vr1w2SzQZE/UFXyj0nJx8sZb+Sjx2Uq1jHdIeWpeJ
    O21r9VS6Giv0xtd/sUymHgu+ZUNTSA2j6LwwXP6JTCq4H+dHo+TfHI4nWOvDVEwlmeB9Z3
    Cw+vpilWGOR081OyEgMFZj0OJNjxbvhLw1dC+xmQgRXLPRDIB7yjdauSBPo6M8aYr0hd8F
    mDuIuiYkgbI2hG7iBAo/VQeWrwTd4nujvyVLBDWfwRCe655W/1rtwOJamW5sLuMrKGs3YP
    wRwQn/smrUCOVnmXbjOrlupK0JhdVpV5CBDyNZ5vIqYjXkEPjvzzvW57J65ZeBNltPWYVH
    twWDHYXJ1y/uc/jPZY5ji2231B3qy4NjXCyNTTqqeBwgrIEbEFzQ+jzaegxAQ+S2moPZdk
    M2Z7UbhqctwUT+/yuuviFEBUGxeggSIv/MyTYXlarBbz7VWZ8+I9qXIg9z3Q
X-ME-Proxy: <xmx:9ZQaa8KbZ56rhpHWl4VYIoet-1y2oLgsLiO5Tq1B652gcLycJSwa4A>
    <xmx:9ZQaa1nTJghWZehE74xvzpf1NBifI_G7ZDS3M_zxPZtaPIfloy4O8A>
    <xmx:9ZQaa8RADK1E7Rtl_Ux-xhnjAkyv-HQUvU9BYxtGu5_Pdrb9A-8rIg>
    <xmx:9ZQaa_K-AuW1LcVsTOq33kvNEpoCAsl7AufYsrJfPEBS987hnfrkbQ>
    <xmx:9ZQaa5BcNW-H73oIZaHx5f-WHyvjBTxb25QLRscbApnjyXIv7ymT8fiG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:03:01 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: ocampeau <ocampeau@proton.me>,  "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
In-Reply-To: <axpthk6CQF14p13H@pks.im> (Patrick Steinhardt's message of "Thu,
	10 Dec 2026 10:14:57 +0100")
References: <20261207185818.55404-1-ocampeau@proton.me>
	<xmqq1p7rui2n.fsf@gitster.g>
	<Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
	<xmqq5wx1oimu.fsf@gitster.g> <axpthk6CQF14p13H@pks.im>
Date: Thu, 10 Dec 2026 21:02:59 +0900
Message-ID: <xmqq33s5mjgs.fsf@gitster.g>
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

> So in the end, as far as I can tell, a client that doesn't have this
> capability does not have any way to learn whether the push was
> successful or not.

OK.  If they just want to do fire-and-forget push, that is their choice.
We can argue that the design that allows such a choice in the first
place may be a stupid one ;-).  But it still is a choice the client
made.

