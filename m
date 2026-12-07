Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657971;
	b=I+9rS0KtVKJ+0e+2G7f5iIvNGS3Lg0b5264GfgTMGSxy7Khly0Vslf8zNMddDU6O4y6m
	 RaNOMLKJ6gmENOM9HMh7tzvTuChiT3eWNMpdZY+V9PNjUjYYGwIyMnTyUETieECcciz8v
	 96rfmpcWbZiopfI04W16y9RU3ti/Lhm3lpAXaPakLy9nrermervXK2eDfhci3uHaun8yM
	 qQtj3QSORxiJKI5hHGve/camykLBDhGZovJ+MpGIsaBDnKVt5hCXrNpKcY/hd5XhtWRAq
	 9gXNqKijXc/c6Z3N2qxUdXMujWDlz0mImOM8n/UmSQ5VoXDeMR8eZezZtK445Xfd70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657971;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YCFbs0g8SJOoyEObbiUsirTcFDs8G5+cfAF5Ps8p5ps=;
	b=hubBjygJ3lMaDvK4qKuVqVjt5yLrvs+ueY6tfg8+wCaQHB17ZcbOrL0R0Ov/ttv93nZG
	 i2SL4/u0YO8eB7T+sFpEaG+e76AcwachmRb7GANOCKj43DsTbbt07ZWPkU3a6YMnhH+V6
	 JarpF1evcIs3MPtTGmTc0IUza6ZJEy/yn4hhxPWZQnqkaO2o5jgCZa86nPrIg/eS58y35
	 lBNa5W2EnKgn7/PeX8NgVe609KrGyvxulEP7Im4sVtFeUlezbCr8malooT9PPVRPBNByt
	 vg/MdQAskkKEGjkJ6pI+Fe3eWRzZcOWMtXiZVzexbeJM9vj5nQA096XK1KpeHu/aruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="BQcS1P/V";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nydf8H4+;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C062606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BQcS1P/V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nydf8H4+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 6EB1CEC0408
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:39:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:39:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796657970;
	 x=1796744370; bh=YCFbs0g8SJOoyEObbiUsirTcFDs8G5+cfAF5Ps8p5ps=; b=
	BQcS1P/V9ivpqI8p8v9j4BGTrpIjFksVWDAk6dduuufemyla9JymDZ5PZWcDSqhy
	IyFg8aZEJc2w46vml0WHz+q7QteFdgASVyJWv1VIVpYZ+4bTh5J56Ccw3Uqmb9Mi
	qoVNZ1RJHDRxOKBEYWDpw/22uH0u2THCs8vJ7KgQORh7biQ8nOgvkb4yp6dgC5Rr
	uHJTrhexu1cvMSqvsRUEFKdygRVb1k2R6Q0hrNs8l28Ivc345a/Dx6XATzxJ0ho9
	tPv4SOXJmRRKGLNnbK1ljM4LAIFNbfXh58YLbIueklqF+su2KCCTK5adm8EXteNo
	rdYBeWt6oyHdlYsGCJk6Gw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796657970; x=
	1796744370; bh=YCFbs0g8SJOoyEObbiUsirTcFDs8G5+cfAF5Ps8p5ps=; b=N
	ydf8H4+iKXO9vF5woBSnNw6qyQBlq3yD+R2nrJD33mXYZZt7gtITIcYKT5+1QjR2
	4+fy+/xgcRJxFVQYIQI9pBjY3KtD6P+w5qtTqCZ85D7vKaigjXiuhS5sfoPgmygY
	wLkM/amYVK2NV2dNBss8AymmyvHT1CZKBVJ2cGU+G0dltl7nUIbGYRig2ggXOQ2y
	70xFGkrcAPrkJT80b9F/50wWV7JdXGfsQJJ+axKWF2DXMJ3pch05H4DJhXs1EvHV
	IxdZqv/f+Ru5U9g79bfrjfkwKcATpMfJ64tmphTO3NuHq7nzHjZOu65P2aPBoi4H
	kA+7xG31EU386zWi/GTCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796657970; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rK4t6ms+Xpm9XiQNViht5JgFGrdyLD7l+bt7lRTyTdTXL58
	z+fDUqvQyOPZUsuobaEnTs86soBfyTMVxCZkqbxZgwIBUMvMxFmfNahGt+qeDnms
	Tbrhcj2M7f2fK/DIkDV3G+BfH2BQOBUmyG0LIW9Ass79nRXCun027GlTre54n4hS
	TXXOM2ACBEPc9LJuEXw/fRb3DG58OG+SIcCzL+n3/khe9T/ODpQHhccqevI3xFiw
	rOBMTcjA8ixv1Wd0Ixc0P+RqLmHBQH7+tIa2JHlBQgglbImo5Bckj5N+BlWhouoc
	7y0zPegAmeEpCvdEvQyUgFM3dqs9rnZOt9snRJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jDcUrUFyALqib7QE5aYq0uHpPTAFNQmJBDpr0e09KWM=:PYCFQ5I7E23tFwg55iDfS9Kqjlwtn4ywPc4EkytZRho=;
X-ME-Sender: <xms:MtMWa0yqc11D8o-9XKrV58fJ2A1WDWDsbmCTtuT04AO5-BaJUSEgyA>
    <xme:MtMWa_vBIU0qlAiu2v0UXsLNt77GNnQh2CoMt728sSBLjVYsJQoEAnexjiG_aqine
    XNpsd0K4V7Td8hyCrW7kcmz9Dy6yNvUVQt-9qeJX7W8Msgro7lueTQ2>
X-ME-Received: <xmr:MtMWazsiid2MFRaePvjQmq2fMpf3pjMJztOcp_0ESTHJ4J0L2KJiOw>
X-ME-Proxy-Cause: dmFkZTF62+w7/yOvS99IwHGEVQMPPD3lLeiBR5HJf5BCxkJ/pPStHYw9wLC36quFKRuC21
    /JQuseEKV7NyztxBUcUmDdgqMwAKTNviriJtdmAFCFlxcjHGS0hefSVN8RQjh6s87SIdSs
    8T5mxFbOh6eKcpOzZc97QDbe6Ke9Zg6u6s2bxi1SBnvdZG2nGQlLUSHR8o//snBp9sjXgM
    R6VD03U3ua5+Ey/SICwfNP3qfXl+UvXoaer3mdIYtFyDoOJs/Os9t95p2s8Oh2Lk6Zyet0
    UQRzRzUJhJDr1vpL9JN+H4rbvC2AF4/+u5k4iVsIjrIvmsADE64TxxgrXo3JgyoRE2M3tm
    G7hpTyZwN3Y2/m2UVbVyjwHls/qNsgoIAr/XXlKbUN1rTonJ/NTIV4sxO/3iLPnNBMY+oD
    WIJG4Y5O+t9yUs46sN7OLGNK6Rt6KPhHUxMb7SBZ/mo8mcaZrVmoNrvloXaZO6uYbN+kci
    CSRe4h0a7vRaVq4cFLeKyrgMDnMnFEJxa+E+qv0r59QMO3hNSy7M86KR7X7lF3zHjN+G42
    7gDlsM3AFxuo5mNNTjclfw2XopNqa6zwkcTTxVSkYwYIrnjHdQFXtYoPJVD2VYum87E7/w
    ds72DW1t0twFMrJJEDJjf2PjrXNK4PcvHDopuohg7aGLUqe91YtzscDu8//Q
X-ME-Proxy: <xmx:MtMWa8MYUyn6lRx4B8AFeRuk-qmkZYR_u6vjXkQ5W8zUaYEnzjCh9w>
    <xmx:MtMWa504xphEC2UUejICHx9veMw0bCCgvSooOQTzO4kp6XW4Xph3sA>
    <xmx:MtMWawOqkIR3iHsd2Sboghya2uTOW8IpXLJDCPkz00-IK_6L_iOSKw>
    <xmx:MtMWax0f7iyukEWCJVhOko-DMf8uiwXAyNgW8C8AQf5QpdbX8VvcjA>
    <xmx:MtMWa_IBVG5Aq1_8hBcM4K2sf2ve5f6_HSZH7rOpCvkSeb-ngmYMY5dO>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 10:39:29 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 17325264 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 15:39:26 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:39:22 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axbTKo8ZLYA80rtD@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
 <axa8tpQuG4HCM8lJ@pks.im>
 <CAPT+Zcp-OW5Hpdz7iUKX85Cy=cRDoFvMurR5B8nNT_aGtZBfJQ@mail.gmail.com>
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
In-Reply-To: <CAPT+Zcp-OW5Hpdz7iUKX85Cy=cRDoFvMurR5B8nNT_aGtZBfJQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 04:24:37PM +0100, Onur Gündüz wrote:
> > So it is not intended to be personal ...
> 
> Thanks for clarifying, and thanks again for your help. It's of course
> completely understandable to ask contributors to write clearer commit
> messages. My concern was with the tone rather than the suggestion
> itself. I've updated both the commit message and the comment, and I'm
> happy to address any remaining concerns.

Sorry if it came across as harsh.

All the AI generated stuff on the mailing list is burning me out, and
there is no hope that this will get better anytime soon. Rather the
opposite, it feels like it gets worse every week. So I feel forced to
push back more, but that of course does not mean that it's okay to get
personal or anything like that.

The other option I have is to simply just ignore any patches that feel
AI generated to not get frustrated. But I feel like that then pushes the
burden onto Junio, which isn't great, either.

Patrick
