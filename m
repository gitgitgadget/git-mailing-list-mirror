Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514181;
	b=efhU15X/NeUdROETO8E0ZpfZV6mbbk4Ft2efKWFkDLPhQkTqybx144YooDTLD43vkziV
	 4SdgR7tZ7kGgWt2mqMsy9YwapRbL0fuRq6xor4NWPRgBohd0dQanYfVQJvp+GR1ptz7t/
	 /HYlzdes/2ln4NDdjW5NTMBX2e5T+EHsvf0e/VUXmGKtBsSbqwiPmsjqd1scaiUjxkhOr
	 v9N+ToC+7Gas+c+pD/pPfVg5dTa4ks87pE4F9zeAprnlEBoI5W+OB4JxbZ3WJPL6f7j2d
	 xyQTIgjII+35VPc8C4xr2wZ2NkSN6qVwsb7jxv6UFk0eehIQ6ug5U8nlyUyA5PMIB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YgQ14ZB63vkEi+tKNlghT4O1tHzAVTLk7TYJ7yMKroE=;
	b=za/AOMZzf8n63c31kWNZ8skjB38XkFXqSS+QcF638Din6QtIYpNYY3WnDzWGVV+n6IKG
	 Q3dpthmUPmu3fDuerZ1sWuJmUkM6acIVMix2Dh7d8eFZ0tw4SBhGGhuPJuQADw0t5PzoV
	 bC2hg4431lJsoo7LTr3fWYSO1GGrpdiwdjJeFD7/rFj3WoOzdKYyNo4HZU4wxciI4IMGG
	 BMgNbmne1wvJJIGMpgObRW02K3RLiP9bdzXW6oDlfEEWYWCLL3nQxABKa2IsIAmi7mCDE
	 N7RiZONWfufwMTpEMW9DHKKI+I/Q67rfDtV25NYqxNXPp0+Ga5X4Xc8TxwJnN0lpEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=U7i4Bufw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="C6lM/CZE";
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73A6606A323
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 13:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73A6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=U7i4Bufw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C6lM/CZE
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 211FB1D0012F
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:29:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Thu, 17 Dec 2026 08:29:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797514179; x=1797600579; bh=YgQ14ZB63v
	kEi+tKNlghT4O1tHzAVTLk7TYJ7yMKroE=; b=U7i4BufwN3HjZNyTE5i63J0I7s
	RfMv5QEYa18swpK7opHJHq/L/b/CG3fpoE9201aeJHR2iNTG1SsVYXT5YkiGxh2v
	kIF+FWQoK9gS3v5P4jUYRFWRUU9HmQ004OZHTi9EjkDVvAoSpeKtIYNzg6EubTI9
	W3qWjtz+Jx6Ed4o6tGzquPFL4VJHMvyvUu6ofyVAUBHGpGQJ+EyI6Jzo31NhifOm
	GyHVrXz7EAkRPe6UtbD82f2yGJ8KC14Tarj1vYgL/OCwcoMDeuuyctWvS+39XCJN
	VBHpe60Bcm8qRmm9exuxbTtQ6nGvBzYPbcJHqCLKm1VKhOHc2K9FjMqgiKwA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797514179; x=1797600579; bh=YgQ14ZB63vkEi+tKNlghT4O1tHzAVTLk7TY
	J7yMKroE=; b=C6lM/CZEGuk4KeBmODxRPQUyo86QEvz3uA6wJ6F4vfNe0daLh4/
	NcoEjQlMMjNWMf5P6kttmT7XOd/pmn+/jZ1RMEUYixI8/Ah8qHgWgcFDvZ9HsywC
	p0B7VQn/dKTkIhh0TEnMC9K6qh5WdEy3DwYRVpnniBSEtJ8CNPju7evUArS2Zt+m
	FWXd6ULcgbz81+irt7BBnE1cKeJJTXQbBgjjBj2nHw1STHoWdRo9kKfnZ08aze62
	rR4rAJ1k6Vkd+qiP+1V3iBG/bgQKQAQAFOOms7LlBO2TGpBAzvDiCPvUGbhSHylP
	JVtfCagQ6qQH81RG9qThtiONrf9jj8sgLPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797514179; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FsD9VOyxntsmkw2jjk0UW8mbMbCs3tL8LpF/GMlf/zP8MeW
	XTv+7kxrd9pOqmItHKbYK4RBCx2CVA94LDSZvhoh5dEHzL5ZJRcrPkwA5LY/1wxH
	R0r5ydXg7NDUv9CIAlwu8Wx9blTxYjMMeKOCUZFoqgsA96WfuA9Ly/q20HRHJUKg
	wj6jV2gnpl2qmRGcH1dAMDTvWFJG6RK8SrzdWnwBHWCzd/4g1RlF9gLUulOsceev
	M/8w4BAiFSyWuRiaaOJYyjgFWR1pTqDlXrWMihEnQjRoG0oGiotPCwD0Px++A4Uv
	6NeLT1h5omN3ARogANoO0s052l9rqZo4xo6vQWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CYSiDou2pyKkTwHYAaw6zHDszLbOzejD29NLY68hrwg=:PQWq9vlcyhfifCG34o9lpXuRsqYavExVLTfWcH2OuR0=;
X-ME-Sender: <xms:wuMja_oYzc7qTBn2SeQ6XtMX9Y2GYTVRK7KfNDWDDsp_iWq2sB-NSA>
    <xme:wuMja3dMXP0rxpJvP5y-tZOZ3BDQm_x5Zljz3z_Jzwzcg0i9Co_zLZZUHOsZfSQZ7
    Xg7TbCO7rvHS8nr1Nh91eMCw3Lt47zSkhILGOnkO64jZ0s8npbtqA>
X-ME-Received: <xmr:wuMja2qu9CnUkGSpSXslSj6yU3g3CUlHQsWUfnU7Gt28iai1CKC4fwQ52p646XYuiqfa87Y>
X-ME-Proxy-Cause: dmFkZTFjgaEEyTFE99QD0bM95Mp/jvj50i1mRcAPpfBYCQtJJzrwp3Q+YhoIaPcWHiHyXZ
    s1qFYBKP11e/DiSDAz4EjgyKfSQ/GjhXDuOxdRa/E/Prqpuk+D5wmANaOUlJuUDNDmN6qx
    CN3OTxDm9gkySrq0Z2G+qx2RUA/Q/mO7dVMFYzeEegbl6UOrJ7zU9+pX1WsvVQdrl241Iz
    /HbuyF2wSkHBmYlgacC4EgY80JIb58/cGjIi0iSHc//FU9M58FzsTSya1kvv34KkHppGhY
    v0LM8jgFrU6ZR0JzKX3HrzGOwvASyVJeyp3lH8mlCvavZJWKaOuPUzcUgrl0/PPClkaskT
    v/dhi61yJHB+IDOQz19JzZYdwYvpUsUTcetga8kpDv83IX/+2U51uX2XJhY65UW6sLrrtT
    DKiO2PRleEM5eEs5ymiO/dSiQvQ2AxaDnS0rT4lWkrE1r7GUryGjgzbnS5CMVTYAX4zph6
    t2BIr8EdoP0xbLyW4jQQjVFKOIxlVg+VKVtErj4PRy8qiFwnoCtxYiFhVvONPJujwXStHX
    UmYRM5CCYYhA88DeSA2Afm5zFZArh6xG/D9aGQ+moqOraCQkt7HIQOH+aOQ7nAGaQ+uGrL
    nHbtnqPI4kxJd325xaPc+uhKOVJf8ghx7eqfNwsWLjA31QBAC7Qijl3AGlYQ
X-ME-Proxy: <xmx:wuMjawHNL7a0f636s48FKi980b2ZlzHPpccnco4yAPAN7GjZP-AHUA>
    <xmx:wuMja-tCYOd8pz9U0KJeBe8__IjCSKkmYP5PS3U20zZaKtNsVvkejg>
    <xmx:wuMja6WG7JUezVw0tHiCgX6ztNEvbeqhl9GMR2GGV6Ve4hVomcr5gw>
    <xmx:wuMjayEl3C9b3XEOoFX1efiqQRcJCcgVtY_xES4kcuTqAbiQdH2B5A>
    <xmx:w-Mja5lIr7MRR6k9VDXN4cnDJVHIg9yF_CIbeFCuuRwzDPfbKaBolYsB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:29:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 67ed01f5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 13:29:36 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:29:32 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren <haraldnordgren@gmail.com>, git@vger.kernel.org,
	Phillip Wood <phillip.wood@dunelm.org.uk>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
Message-ID: <ayPjsodTr1U1yBEJ@pks.im>
References: <xmqqv74v7ntm.fsf@gitster.g>
 <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
 <xmqqa4m60ysw.fsf@gitster.g>
 <CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
 <xmqq1p7hz7n2.fsf@gitster.g>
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
In-Reply-To: <xmqq1p7hz7n2.fsf@gitster.g>

On Wed, Dec 16, 2026 at 10:18:09PM +0900, Junio C Hamano wrote:
> Harald Nordgren <haraldnordgren@gmail.com> writes:
> 
> > To me it's a bit of a mystery why we are reviewing before it's decided
> > if the feature is worth having. Reasons I could think of why:
> 
> Thanks.  That is a very good way to frame the problem.
> 
> > - It's fun to review?

With the onslaught of AI this is certainly not a reason anymore. It's
becoming a huge energy drain and it's gotten extremely frustrating, up
to a point where I just start to ignore anything that looks like AI
generated to me. I don't even feel like pushing back on those topics
anymore as I don't like having to be this negative all the time.

It also doesn't feel sustainable to teach everyone who is now sending
vibecoded stuff. That was feasible in the past, because there was only a
handful of drive-by contributions. But there's simply too many people
coming to the mailing list now, and for most of them it's very clear
that they don't want to invest more time than giving their agents a
prompt or two.

I have an "AGENTS.md" file that I want to send to the mailing list soon
for discussion, where I hope that it'll help a bit to contain the damage
that AI is doing to our community.

> > - It itches to point out something sub-optimal someone is doing?

That's never been a reason for me.

> > - Fear that it might later get merged in its current state?
> 
> For me, it mostly used to be the last one, and still is to some degree.
> Many topics on the list have much lower design quality than in the past,
> yet look passable.

Yeah, true. That's part of the problem: it often _looks_ reasonable on
the surface, but when digging deeper it very often isn't.

> Seeing so many patches numbs the reader's mind, and I fear overlooking
> rare good ones or something obvious to others about why a patch is a
> good idea.

Agreed. The frustrating part here is also that I feel like I invest a
ton of time into reviewing patch series from other folks, but I don't
get the same kind of attention for my own patch series. So I'm having a
hard time making progress myself, which is of course creating problems
with my GitLab hat on.

The problem here is essentially that we got a ton of new people writing
stuff (well, "generating stuff" is probably the better way to put it),
but the pool of reviewers has not grown at all. So the reviewing
capacity that we had before is now spread even thinner, and as a result
advancing individual patch series is becoming slower.

  Side note: I know that it is not a problem of the Git project if we
  have a hard time landing stuff, because GitLab is only a small part of
  the community. But my reality is that I need to be able to make this
  work, otherwise I'll have a hard time arguing why we should keep on
  working on Git upstream.

  At GitLab we can of course try to solve it by redistributing review
  capacity internally so that we put an even higher priority towards
  reviewing each other's series. But that's not how we tried to operate
  historically, because we want to be a good citizen and help the larger
  community.

> > For me it's implicit that reviewing something is the indicator that
> > the reviewer sees value and wants to help drive it across the finish
> > line. But I have learned over time that this is not the case here.
> >
> > We are saying that reviews are the scarce resource, and yet it gets
> > spent on topics that the reviewer sees no value in. And that
> > contributes to the aforementioned scarcity.
> 
> I as a reviewer often do not see value at all (yet) when I send a review
> message.  What I see is a possibility of missing a potentially valuable
> topic, and I am merely trying to gauge if it is worth helping.  Reviewer
> resource is spent already by doing so, and in many cases wasted before I
> start to help move it forward.

It's not always easy to figure out whether a patch series makes sense at
all without actually digging into it. Quite often, one only realizes
that an idea is fundamentally flawed after having spent quite a bunch of
time reading through the proposed code already. And the way that I
review code is that I start writing down my thoughts right away, and as
I've already written it I can just as well send it out.

The problem for me is also that I don't see (and don't want to see) my
own opinion as authoritative. I've got a bunch of context in a handful
of subsystems of Git because I spent a ton of time in them, and here I'm
often quite confident in saying that something doesn't make sense. But
for many other subsystems all I can do is ask questions to figure out
what I'm missing, because I don't want to be too dismissive there when I
don't have sufficient knowledge to properly evaluate an idea.

It's tough. With the current volume of patches I have to pick my
battles, so I'm trying to invest my time where I feel it makes the most
sense. And when authors don't listen to feedback or churn through lots
of iterations than I have to stop reviewing that series because it
becomes just too time consuming -- so you can essentially DoS me, and I
guess it's the same for many others.

I have no idea how to fix that though. Should I say "Sorry, I'll stop
bothering now" on every such series? Should I say "This looks like AI
slop to me, I'll ignore this series" on every such patch out there where
I feel like that? Should we require people to review at least one patch
series not authored by themselves before we review theirs? How do we
track that, and what is a review from a newcomer worth if it's very
likely AI generated anyway?

The more I think about this the more questions I have that don't have an
obvious answer for. It really is quite sad, I have to say.

Patrick
