Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648203;
	b=wLa73J9KPIhJJ4FL1L71nYfAvb3qwJtd2oOQ2Bn/ps8xZLIA7wixBxSt1bvhiquc/j7b
	 B9YW75Rxzz4oAO2+NmKp2a7qPY/s8PgYl5UUhYKnkbJyCGIxPSsfUrHdhVG+22MurFfnr
	 vdUx3S9uU2hvAXdF8Phmu4LgWkAzHiI/sIHHqmNsPVoWJlwWdyuNUVOK9cNQo5Xouzvvt
	 DW+fecXd9DHdSNf76c2a1Wg6SKgdpT5AAHHJG2Nrpx/ZFPy9Ij/atKaVdAZbkxRaYd0PH
	 kCoW7T9uc1vekOW10gIfEUOvxMmHGHiVQ1z+/ndm0f4msQMLYEUNRAp1QxKPP2dzN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648203;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MezwSkvOeqb3YRZH07ZXAlYyBNXY1cpcnxNEw5Ham/I=;
	b=tSYrJiQAFJr/atNewGDcYPUEbcNxOWcn6zfFLMwL6P6HmW+wkS2/2ubOiLqDQ+TNV8vf
	 9f+7FWigTOSkA7lz5ADtx6CV/BQLAO9gjl9vK0MpT4j04p4UbARM2Lvs0eDrqdVJlZezi
	 Ip3jGTEg/Fb5oQB23GNV5m9/hW+4oLsXMAWjAfKxSCEzteXQTNmKd1GAW8vZFTTnFQ0xX
	 jqhsF3VWkt/bLkv+9RX+B2bOvHPIs7ZqbhN9aQ7aDB3VskJiOxVGOK1/3r0XD5hhwy6+V
	 U28bW5GByUrZBCmVRvB5kNlqEx9zarSioFTS6aSufOd72n3EulT8txl6dsg34IZIFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="dWAU5/pH";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DebpWcsd;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3079C606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3079C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=dWAU5/pH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DebpWcsd
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6365114000F7
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:56:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 07:56:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648202; x=1796734602; bh=MezwSkvOeq
	b3YRZH07ZXAlYyBNXY1cpcnxNEw5Ham/I=; b=dWAU5/pHNkEpOrD99o0VrtHH8H
	uPLU9JLFT1z99zkWUBmsFloi9DVORHjmppRdDFsV8fsuAm4uvOqAjYBdcLb7Ocs/
	CiIaGBaJhmadrSLtcpsQuNGZlIBxTpZOBpv0RodDxnmfTwCDF50pBqvRNxFlEQlJ
	aeF0JfNyPe8sbRrczt6SKbnmIvTg1eECQnYtEVPfMRMawsX8pUcyxVUCTw0tnOKI
	0TfXq8j2cHG+i0cG46mMso8v/GruXNXDYOY0niUR/bLfs/ffj5KyTWDNjc4wJf9F
	aOyCgza75iH4YajiI+mOY/lygJMGD6PbwOMd+aXx0J6XiuRkxy+XPjYw381Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648202; x=1796734602; bh=MezwSkvOeqb3YRZH07ZXAlYyBNXY1cpcnxN
	Ew5Ham/I=; b=DebpWcsdPw++wcd8P1E5FXmD0wTBSvNgPR1mCYEQvGwDI2/maxt
	aH/BHZ37jn5CSMj7P9+6hm/UT02uwZFY9/E2qWvAWqzkFRiEETov3Fwt8KXNmz2w
	ymDqu83mWR9gHHJV/EVR1l0Lf9YWLOgmWN/FtmAQd/MDb55AN+SF26kp6i/rIJs/
	1WB7WF81mVQJaXcNHl1FIqHn69CDinYzN94B/c5pPc1QAvz4mJtVG4dCRVgyRbvg
	P/ysNxj8DBW8pb7VI3VMS6zivVOiHqBMtStalym0JqwIlRspRp8ufRgt1zUShzr6
	YuXroDwD+gvpWqStLHiKgq/EsmwEaAYygdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648202; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bAXB+76rmtUi9lDA2bHV13wpooHNsqmAehZahFxFd0AcTwz
	9sV+qCFs2NaZaHgRiW476SrRWHBxIvbU+YT0lX1YvLd3r2kvkHXQTH2qJRC+mrSB
	0nKnlhYmfKuNb1xnfU+7+h19lzMY6ICnkI8WmLgFIEl+Cui4HA1NlzU9T7C/J8ye
	gu2+k2lEX0svW5tilNeWcpnUZqznu5JC4AhLvzEOnyRU/Ka/Mq+jAy4uK8UHUTPp
	2W0qiIVC+NT4YOPc4jcIvHomUCI7Dv4V10WzqQ3WdDyIBL7xGrYajzkzIMqRGiem
	61vQeN8mn9eTVFeL5lPw+cm6JwtjwmXn16Bm4iA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QPt5SJ+bdShdp60e0NgR2Eh7Am9olENBrSyhzYhFNu0=:5YiXsFtBIQnl0PjEOJGuho/L9cs7MlWpjqzPSZlhie8=;
X-ME-Sender: <xms:Cq0Wa31mX6TLutbRQ9deu-uA4zyRlwid7vANgW0M0ymESEDLc_6hww>
    <xme:Cq0Wa4X1vJLH2_JeBGUgwa85Im5oVRpBrBht9pJZXqM-zfbR70mIPCbVerDZqOCoG
    2fLbfa36Ge4unL0SViEbTGuFrIXm75SNyR_O9hJ2lG5_Iq6R_Yy8A>
X-ME-Received: <xmr:Cq0Wa6Lj6da_7Ke5LW_JZFyO_WmpNuXbFTyiyeRKSmlXoGdXA1D6iQ>
X-ME-Proxy-Cause: dmFkZTF4FRN/a41JzYKhktDxeOYRVDBrML+Z4mbJdioJnFKWVBuvL7DqXgIankiZAQbgZs
    Jv5QV2CYW0cVN4ZL+9b5XKkLKZmNKL5pC/Hogth8APjQivhgM4LSmddfQ+gzdfXD+Fw7BN
    xxW12GdHdCGWyrly9snn9LyF4uJDWmhsBVHK1F6y7PIsJfzQ4jwdwMAfXq+Z7cCZUP/Y7F
    A0YU0tMZWqT4599pv3/dzqfhDCC1DZyv4ydioT2qN/v2pEvXiA/aFzMnLGYU++i6+qbVu3
    aUaCaTAQEFDRMdTJP1YOOT9ufy6t4kpGHIIIHMFEyw3Ysg60CuLPnLV14zjFOJNI3gaKTT
    XjM6CU0xMZpOfY53oy9iI6igc2srYYfuE+bZPvocRVGQ7WIfWQRIng2OspD8zC8johUCao
    WvvJZma6pPAbjStL4m8S37ApzGNzE9q7ZuJ3Z4Ph45VZ71yMU6zRElcfqDjVLF87/Xog/L
    EJeV1MOSwnlfQV242Abp8rLixiPfowtMdNUn3oRafTLdsmPABboiTrAmEEinQFSPcpzWwu
    5EIzJYTI7ZbUhRHtNdvkS96SZHl0XE3k2/zPL9JdFXjtEnqBUM0AjksD4A434nDnhKyRz3
    00VawRlL0hzua02LZRonDVjGW8OcNJs+EgiBpgoM1B/V5zltEV8T9l+IFF9A
X-ME-Proxy: <xmx:Cq0Way3mIIgYYMBbtp34DZl-ORfsfAvlUBjzQwFZED4_Z8hlPXBJFA>
    <xmx:Cq0Wa45D_wMmDShdbryklrrmAJPbcn0NxzUoPTLBZItzd3Zr-yjnBA>
    <xmx:Cq0Waz-3lseJ1PkAGejGgmAIMEk5jfVYu0iy0Ejr80K_2cGkGl79ew>
    <xmx:Cq0Wa3X7vGfwFDHxAggjHZ9jsfZ-xjt44JREEijG4NE6ZW_-gSiR5g>
    <xmx:Cq0Wa2CoRpQc7SIbh0mo6OPgI5N9slBXCL1cQlHH8Xp54wzIL0YuHY_E>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:56:41 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1f0048a4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:56:39 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:56:33 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 00/13] SHA-1/SHA-256 interoperability, part 3: pack
 index v3
Message-ID: <axatAdGryUS7attp@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-1-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:45AM +0200, Christian Couder wrote:
> This series is the next part of brian m. carlson's SHA-1/SHA-256
> interoperability work.
> 
> It adds support for reading and writing pack index v3, which stores
> object IDs in both the main and the compatibility hash
> algorithms. Interoperability needs it so that packed objects can be
> mapped between algorithms, the same way the loose object map already
> does for loose objects.

One suggestion from my side: this patch series is rather large and adds
a lot of intricate logic. Would it maybe make sense to split it up into
two parts:

  - The first part would essentially wire up all the logic to allow
    reading mapped object hashes on the ODB layer. It would only
    refactor and wire up the loose object map and skip the logic to read
    and write the new packfile index format.

  - The second part would then wire up the new packfile index format.

That might facilitate more review feedback, as it now becomes a lot
easier to review this patch series.

Thanks!

Patrick
