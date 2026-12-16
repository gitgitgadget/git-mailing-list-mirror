Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411408;
	b=gZ7by9fBirXKPFS1OushBC/Yx4AXZrT1+0ada3/BA/RMqqzd5xqkwjhSDH2Qa9SbwLzz
	 lcOSIzqXW3SXM+m17GqeBetOsrn0r/uBC0TfP8I6gvwLYlKo/CUje6XHnuVYD3q/SZQlx
	 ohzVd4nVEX9MUJLOdiNg3EGOvSlTJiMmbnEIgq+okegip9mmPP0uTj1rt9kWQDDormjbL
	 w0aIrFumceFapaXKDwsj84TZglSCQB2/Ts8R53f099vqq+LVB9AUicbNE1MYl9JzyPl4j
	 rAyhpHQFnV0vWMRVWr23AHnbE+ksKQRF+bwGsq4MobiArXB21KdF4O7OGD4ijRwHsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411408;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8z3JHsgYTNwQSl1nTuNzyF8qzaR3TiQrF8KSNDZA5us=;
	b=CWmwyyZ2/slYEAAT6UWAZ/w/f53rWf73FkIlC2jPUdLPi5mpdZqNJiNrz94EJbGtlyYU
	 BsiVlIo5fxAyuJiu0RH84hTY7S7Ay4CtRDmYWwRJAl01BDN7qo0kV87nTSBV88Aqjumfe
	 ucNOmmgRuG3VbMzPgt3DrLhx3MuP0VlZq+p/ZXXYy381VcUzH1DzhGB2Wd7WScfI1t9a+
	 hX2YFwj57ipt6THV8tlSAIeT4R8fqW+bogHUkqGK/0d0d6K20ZQhY1V6LoQU3wh8pEwBw
	 RvrtzvPgXSaIsxhZRrBat6nYOJzM6+NH9Dh3QZwDap4R3DqHNssy/JT8Ch0WZw3xP4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hv7dE3AV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o3TDeAIF;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF087606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF087606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hv7dE3AV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o3TDeAIF
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 49D9DEC0208
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:56:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 03:56:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797411407;
	 x=1797497807; bh=8z3JHsgYTNwQSl1nTuNzyF8qzaR3TiQrF8KSNDZA5us=; b=
	hv7dE3AVTD8EUnKlW6lKWyD07UIAdM178BTOPHV8Y1hTbD3EvcfDfRurwq1/BC1Z
	5qQrFd3ysv4VWDPp11013iLLRoq/7BCtDOCmpPppMEEsH6DhYBGQ9Kdbzwz/UtdU
	3JS7vH6OXLzZT5Qa3CnvsI/3VaNR8QUBblk60CR1M9nTrzOV0+5tvYIlgRMvJNSr
	TeFuI/zPEQycBUhuJZh3sf/U2lM4vWXwgiOEdNk3ubZuBpY22MoehTK3/lwlp7IY
	53DqKs8Oy5BQ69iKSf+fwDEI8ZGnnIyjoOOoZJn9FftJSzWPEHmwjzZP+6b6MNLu
	fyLsN5L2LOBbaMFPAtjBGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797411407; x=
	1797497807; bh=8z3JHsgYTNwQSl1nTuNzyF8qzaR3TiQrF8KSNDZA5us=; b=o
	3TDeAIF5n9LkyA88Nql0KYwrSXcTGCkTITSgTwYnrPijM/RJJAn8IXN7I2ozk1sM
	XDxYqM2/M+PDDifhU1+eozDVuVysK1FBMjFBisu65IIDRB1+UfwPilfrO+n+jl4o
	n7hnVqRektd7/pdfRbyiPfgPqAGSbYeNcOXQ9TVrKWg0IKpw8Y190nubYT9EMlSP
	pB4X59rfws5csUyKjrz7q+lgGBoLc3QT0Mu5OJRSrhJEgpzgDbmoaxRSqNSydrYK
	JEBv/dBBz5GX5eJwRsx4jfxQY215FpUR8Y4z/Y7A6zEVsOkXpaBwwxNM9FB92oZg
	OQYe6XuIKmv2TqJu/s8jA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797411407; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iNtGvPkfdzCYhzNMxfvbVfLoql0u9Fw45IAH8XBgG1fEuZL
	IjIxKFSMd9GML5UlyhDr2LICnM0tEW5E/AqXCkWLSOJquFxNk0vzMi7jGXz7Lcw6
	53oHd+Z4PtG2HkRORl6jlb4JqD9NFnphTGLuFCxWzeuK+mI7/HnWZ9VA0SNxj9xj
	i+N9NB4z5Ir2WfT1FTUZm4RGpuH6I0yjwbpN/dwOwrjJFK3qRCmumOLar4ymEM6z
	rUuziBJnJqpEJ11fOuwBNvu1Uv8eZ503f1XgTJUtEM7A/JmKX+cFcV+kwAw+99TW
	wQIA4x9O/8eukmhAuy2a7KHbS/ab6ZtaM6uVH7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MPCJXiqTU0oaHSL16z0TL9jH61bswNV+A5E+9OgFGdA=:gMizOgoeEq8zl1Ztmjp2pUV+/K0xyxetcufLVh1nXP4=;
X-ME-Sender: <xms:T1Iia-TbVdGn_weBE0psFn0BMPLzBND72eBhxgswOK2xnbQIjEL26g>
    <xme:T1Iia3e5vqqOr2xZhEmCZw0YSU8o90rj9ZflAdGoFSmABFoN-Eh7TN8OJJz5WBIPs
    bw359aVY-30HHHd_iDWRAZ9njtBOYGl18lYUzJD3rdgTyVnHRwtn1o>
X-ME-Received: <xmr:T1Iia1o8TYLgavv-KUh6_DiEORhQiesKYerQB1cXADsX07jd2piBme7XWyOze7KM2auTiac>
X-ME-Proxy-Cause: dmFkZTFYkKUKoNpSZ1OTOeb4jXrKK80+NMjvutaOAu3gM2hmNuJXHXSW9CciQFYPC2cVBk
    aUs90q0p37dRK/hsQlSyWLG96Wqh/lZWkEUXjtzDRjELXmJ6fIHuaJZJ+Nmdo/jmk7aFma
    17EU0vrYRPzBSK7C5weuiy8S+LbUVNvnB+O6DrYUF4yzJPbcbJGcRa8gJvNxbPv7Zm1HMj
    2AKXs8olmf2X87LspFma9Kw2kMJH0HVrGMzcQc1ohLZt4ALcNHBFwPcjUl0pf47qPWnxJw
    91OOqSinFyqKGbFr+v3Dewx1ukXeE+gf+YgoBfRtfDi4/rXFUiVxMz7efXiG9iA6M7ILJG
    uXF2rVsJ5ozzgM2Khf3h73ybI24sZ0SE3EBjj4xn65Im9F6P5sgBCz9fKieJHpnovPE4lq
    p56TGaJV2rl8lmm5Wtl4LBR5lO1wd8uag8W+tTlDhL478TNXjJdIUIk47wLgvkLmj2HCZl
    MHFLi54aekUrGOxMzjFRg4B3Kh9h/HVORCmwNYeq0MrVf0SKY86dsA82zh1tO08ch75IVN
    61T/LDTU90UaJtIor/MEqKzxWXHpJBG+GOjU2UBmLA5NOJzOmt5ei5Y7KUQqn8frPrW5su
    RJZT3yap9JQac2HYdhGgxF4p0ltJ7NdpasFsj3sGil4jGopD58Zgh/RSpocw
X-ME-Proxy: <xmx:T1Iiaw_-AHL5CpVme5qPx758yejVFlokZS8jTPi8k1acpHdWuahcmg>
    <xmx:T1Iia5d19wyr4PxpCOksx8iuV8CUOpWdl7Q5hQHheq_4IHxojAYvVQ>
    <xmx:T1IiayLaZsFWdDDAcyBDZ5Wx5q7DDFnaUHoiUx90R4wR3C6nB7HmOw>
    <xmx:T1IiaxjjJWLj3Pq0QDCT8azC7frY27g3ECA6UIwYAJ5jpI8_UN8GqA>
    <xmx:T1Iia-yE5mzWeFCouv84ADOFGCq0PFiLGQTFKMahlQIaAQj5SahHb1tB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:56:46 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id be1fa819 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:56:45 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:56:39 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Subject: Re: [PATCH 3/3] commit-graph: =?utf-8?Q?do?= =?utf-8?B?buKAmXQ=?=
 write stale parent positions when merging layers
Message-ID: <ayJSR4I-D8BMLlGr@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <e835db8482c7dd9527274a1fa9978ce3e98ae3e3.1797264867.git.gitgitgadget@gmail.com>
 <ayEFx6dMADYsmY0f@pks.im>
 <ffcd02a4-35be-4161-be18-c578560988f5@luehne.de>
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
In-Reply-To: <ffcd02a4-35be-4161-be18-c578560988f5@luehne.de>

On Wed, Dec 16, 2026 at 12:42:58AM +0100, Patrick Lühne wrote:
> On 2026-12-15, Patrick Steinhardt wrote:
> > As far as I understand this is only an issue with commits that cannot be
> > looked up via the ODB, right? If so, dying seems like the best action
> > indeed.
> 
> Yes. merge_commit_graph() only drops commits it can’t look up, which
> I’ve seen happen when the commit’s object is temporarily missing.
> 
> > What I find curious though is that `find_commit_pos_in_graph()` itself
> > is not even able to verify whether the commit is actually contained in
> > the commit graph. If the function itself were to verify that condition
> > then we could avoid repeating it at every callsite, and it would make
> > the code more robust.
> >
> > The root cause here is that the commit graph data slab itself is a
> > global variable, so it doesn't belong to any specific commit graph
> > layer. Ideally though, the slab itself would be part of `struct
> > commit_graph`, and if so we'd always look up the position for the
> > correct graph and never have issues with mismatching cache and commit
> > graph.
> >
> > I'd very much prefer fixing this design issue at its root instead of
> > adding those conditions. But I know that de-globalizing this state is
> > not exactly trivial, so you may want to punt on it.
> 
> I agree with your line of thought. Making the data slab specific to each
> commit graph would prevent positions from getting mixed up across chains
> in the first place.
> 
> Until someone tackles that larger refactoring, I think this targeted fix
> still has its place.
> 
> > That being said, shouldn't it be possible to move the condition into
> > `find_commit_pos_in_graph()` itself?
> 
> Absolutely, and I’m not sure why I didn’t think of that! I’ll address
> this in the next version.

Cool. It might be worth it to also add a NEEDSWORK comment while at it
that briefly documents the above.

Patrick
