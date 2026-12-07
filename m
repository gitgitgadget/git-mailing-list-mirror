Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664736;
	b=kZrZ0eDPz/jtAWH+lveobx6rxzToY+6sKLOqAu3oJLST9r2db35OxZQ1GiTZaGqvxHzA
	 l1kVUruHi9yqOYLOkpnTlIJepV5LQKm40v4XUYNnpoDyvMh2nPL+iE31zUueFN/yYgIhf
	 4JSnyqYjZN7NGQFlw/Bk+HgGSk3Fp1K7mqcRtqVxO8PLxC39ZNgF0qievrLEuF2oI59Ve
	 FxyExxVv4al6srb6iFkSYUmEEqOAFjQkYwtsFAS9h9TH2udJkGoJ+YnypSJOUbChT9vdj
	 0Z9Qw4TaJtunDaykQQOoWw33MOFC6hLopQ1Nxm4lfyl2WvhJ7wGqd4/oHqevFI7qmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ebUZgnO+CwyZihiylWeh45t/kXrNo0pPpU+IZPrePgM=;
	b=2R7qwReGY9zaQGD0L7O7G3rv34XbK7X01sQPP9CSL7Has0BNGFe09+0qqkm3F2ghB74D
	 1Ces3RPZpfh8ikby2i9DbnieLu/DcdhOBgCpnOqmK4AE8XPoORTQ3mFYI+W3zmOSp3LDl
	 E+oHdiLcs6qf/IfO9lDwQ/JIaBOq+KD3rPTyGqWr2PFSZCkhDiO9xButlAFc/nCMbFE9s
	 wuA44NTIbGcXfp6joVNLBmGbn8uD621Kz/AYH+P+nwTXKxfj0bASKkQgDzhacKNVs5r9h
	 zyS22xhuwDrc5NyizDzoI3SINV5cu718FH/5aZIpwxsG0M6MwB3I74YfvBP166CIEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fIceqHZ6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QhWTgDUd;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB842606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 17:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB842606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fIceqHZ6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QhWTgDUd
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id E4D0FEC01F2
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:32:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 12:32:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796664734; x=1796751134; bh=ebUZgnO+Cw
	yZihiylWeh45t/kXrNo0pPpU+IZPrePgM=; b=fIceqHZ6F3gaYairzfS68ZH49K
	xScZKXFJ5SaiXWnMl+tT0eAFDef1SRqj2wGFwkbmmH1DlYErqDxr/U4d4U2MFY5M
	dI3ZGlyFGYym8ffHbM8po1CnROB9wgeRTwbywmo7i0dM9WKBAZnxDdTpodOwNi2C
	RTdxo/OyfqAmc7NsxBVqourAP34hueDMEaJDZaXPrRy95m6mqjRc/bUkaXepUF9a
	5bqNSNov1v+8xBpcD0u6hZ2U9lB/T5QV82uxfZVKsu9u4YmR8my60sFWvJwIBmoP
	aZZHUddtDT6AzjsmHLIjFPGZDZeGWNe01uIuEaY7CXMqlT8Vh6d9SxHHqfDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796664734; x=1796751134; bh=ebUZgnO+CwyZihiylWeh45t/kXrNo0pPpU+
	IZPrePgM=; b=QhWTgDUdUvSYc5eht/bd4LziyFLCM4lS7enyyYmX5Djq619DfTe
	eKjElkF9r8c53PqkE9TFzMWGJm1Qai37u4Uyoe5f1eAFKqtxI5vmrB1b2pV/llLi
	rTnDR5/Qb3Fpg7LwaNfP4hXhA3CrrjFWniD9INcWBn4SyE/zRztbMujRhKTbitNa
	86UDa6GB/mE7jyA2inQUtZv5KM+VxlVm+j2oOD2Wy/j/TaieTIDBaDZQhZSmQPTd
	JpQFFsL94d6BxK0qlbC5DT9zqQjFsDO28b7kpfJ0mmvU/sfpatro5iuFSbLIc7PZ
	xrwAVr8HEu6DWpXgi0mWLBIOwnYuC0awhsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796664734; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FLIakSRZW0aYPO73/FJ2sgisw2PHMYpixyZdMboIyEvOnq/
	+JJ391k6IuNos6iiqaom4+fYKYNcWQ6bIBwuWm8y7Wdzttl+DeDHqhupA78tAZf3
	8ifNTnDiaYsdCH80RwMqzxbvmPPPL5SPIilhVDWk2GyeWmSDPzznUB5RCANF69JZ
	PQLTwt7w+UzBlpnmsdvo+7eSVpJdwQL53V3apsRDNxVMDCFacmAOe1tKvI91qMF+
	PdY9XtK5TLloBktL/CPyen0TUQMaqG5ABLRhSMcbSkQXxrqj30XeiRsnsvbAN0ZD
	t/EELKP/pq8kI7pBUZMhOPvakcnuqpj+LqPaKhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8MUCSagaSIPf3s4nc98JsybwI5XkstjQ2xG2Go1yecg=:dGr77WEWmc9I6zRcjnVvoAy3BSCDis9bJt6BtjIAVtU=;
X-ME-Sender: <xms:nu0Wa6EUGavi_SFdEShKpDWsY5wFUH0oCnciX42n_sB11I-bOxzHbA>
    <xme:nu0WayxmdLaa4CNXgNc5kP6suSgERj4OQtlsXqQ2IBQQ44k0CZUSvBrPF0TlD15K_
    5g0UQmKrKK6JTcbIJmpig5XvAbzDtXpdRXWhqRjry7K8S-0OCb9tY5N>
X-ME-Received: <xmr:nu0WaxgRadCBhKH-InxPDLgIBEKMTn-qAa4iEmzycM7sr0yMusMCeg>
X-ME-Proxy-Cause: dmFkZTGpS5VLH5vIP29nejQhwGqoUqhZlElzlNaMa78uRYuGNxNG6Un/At+RZIy+oJl0RP
    oFJHzSqrStbDLCQL0gdcZB2oAvLT9KKZNIUxJl96QqDd2I5aDhSKkSH8x6hbhnGfYBbG0v
    0c9RVUPVUj8dqyohOfwDOYKxhqTy5WoNDmHZmNcWfA1u4NnahR8gYzoMAFBy284KMVXAw7
    w+SKoE3zyxPThTTsGJcbUxZdBNTjK6X38ldtiTLEskHBsDHZfovHdpuWQa59uuuP2GpRwU
    AfQEoEOqv1C8n/SX61bv6Mm41NFIqs4YPj6grQiYxu0BOOJdoggZaxH0V/kakB9yDojIfQ
    J0D+g2oak2N6NJ0XUi2Q4Lbhxjucbar+NQU//0ivr+8Ylle5Ev7KIPJwktK1FSyI+37c4h
    u4wDlZK27q0jVrfg0rK99X9Dr4AGj+kf+1qfGe5VDZeXQaNSAhHJhdm7XOVzBB/JHQlIMF
    4rflQ6+kXaeafwfeNputYTfZbYSzFBNlFd496wBW/KxwzM8GXmEwIXPXhZpQmyyaKKYOGG
    CcIe+9i0UkXMdpZQXHUH8b2pbhALd6YzfXJ96WZbt7eGJqQkWOzsvMiPDOI48Fmkm2tb5O
    lcMCenH/jprVoHSdo5mAX0tbZ41++s19FUZPDyv5vrt/Mc/56xt1gIONQepw
X-ME-Proxy: <xmx:nu0Wa9xaAp3vToQuh6FfIBwEURA6R3ubyKq2ZmSME9FVrgmrmmGMMw>
    <xmx:nu0Wa0LT0-y1A7PGgJ1iZ1Z2Jn-Ggh8IH6kGpS0f8CmUg1f2AeGkUg>
    <xmx:nu0Wa0TAZy2l46aeJs3xsWxjGABiWpVT53ZFfHtdGyn1hwcxb3k0Xw>
    <xmx:nu0Wa8r-bDCpTazVcDBvoGvT_yvcDzIcFc69piIS7_IIORg0Xx_-iw>
    <xmx:nu0Wa2z_ImZBg5zM7whbd9j38yCu7mkJvhh60gre7vfjBYNYC7GtuAT1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:32:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 752b6e0f (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 17:32:11 +0000 (UTC)
Date: Mon, 7 Dec 2026 18:32:10 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
Message-ID: <axbtmhmq5trGJFXC@pks.im>
References: <axZeantrke0miwF5@pks.im>
 <20261207171804.16302-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261207171804.16302-1-amanganapathy@gmail.com>

On Mon, Dec 07, 2026 at 09:18:04AM -0800, Aman Ganapathy wrote:
> On Mon, Dec 07, 2026 at 08:21:14AM +0100, Patrick Steinhardt wrote:
> > On Mon, Dec 07, 2026 at 08:04:41AM +0900, Junio C Hamano wrote:
> > > Hmph, I wonder where one-day difference came from.
> > >
> > >     $ git log -1 --pretty=reference 29c83fc23f
> > >     29c83fc23f (interpret-trailers: load default config, 2019-06-18)
> > >
> > > Is it timezone dependent or something?
> >
> > My best guess: it's from an LLM that just generated some garbage.
> 
> I think I mentioned this in the other thread but the real answer is more
> prosaic unfortunately, I just used the committer date!

Heh :) There's the "--format=reference" flag that you can pass to e.g.
git-log(1) to generate the correct format. No need to do this manually.

Patrick
