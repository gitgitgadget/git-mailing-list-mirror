Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897579;
	b=InRL1RNH76ZYocmwP5adflKwwss5pvJLg8ZLhRtzCMtR93hWPDRDzqAYhftO3fUigAIj
	 tP7wPrqCSptMfD3SG94wTs8lHPtkk5j+Tr837q6jN2eYkE7zhe3Tsc6D73iH3sED/RJpO
	 fF7nmUAwK3uTi16bd/EMq1inUwPRZsGDeZJFyYUwkXAD7jVruIhGxOn9H6ZE3lxt3lC6n
	 n+AbmPT91L0rreUFFUUb/ZOMEbcTZCbJQwcnuXLcUzhD5sRS3yNlzjgND53W5ib4/T4Og
	 2mQ2O8o39c72lcBxE58woxZ7miIr2fEAh4dg1fCLOo9oTm/KcL0D3YV9zC4G+RiiTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897579;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0IGeIrkypQuVeFhk1Ar9KNQDltLRBqgXdTZTAnapKos=;
	b=dwBl2uiRBfeBwjQPkKTTClLXIOUQ3fJKnyM6D9LXCLxlnod6z27+PT+kasHumj1jS42I
	 Je3leSkeRRB/sHKKXFCHGnDOWFF0aEGkpqpyBgOCN9j9KPekaNhXk/5T+EmOnow/k7GBx
	 3l7KtXEyTq9NjgleFhsPQWRCFp+hb8lKqk6OCVyR1ipfN6YcjSUNqZTz6EfdsZnw/fCza
	 c2VA1CMYtMMPWw4fHsZl/sQqxGY0LuF78LXVYQ5nWS6uDvdsE0U8y6WrIL/Q72P2Dr9pc
	 0wtoOw7Ow0+3Zkxo/bQ6RtHF07+F4zUw57tlh+PWz5pKWZl3SikM2PeN6lV8/aaDvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bERClhQy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="2lxp+Ja/";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153C5606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bERClhQy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2lxp+Ja/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 683477A01DA
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:59:38 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 18:59:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797897577; x=1797983977; bh=0IGeIrkypQ
	uVeFhk1Ar9KNQDltLRBqgXdTZTAnapKos=; b=bERClhQyA9sRkcNWvYrQ2RGs4Q
	v1rjBk1vpHTvFj8uJkAuyofqfH7txeUDWZF9qeuyylfONM/BN+fpT0DcWGitEi8E
	CThI7UmZxLh/hSsK2Z/fqlSITTpbrjGq5v7bkCkq+cnhL6KjC8jdLWMWpoCUYwu1
	pMKogLgme3ZibxagsuJpgs9LYkat0/O9bRkaIvclnAPuBr15vDfnIBv/0R8+6ZYq
	PQ9so9ySkUoXds9Lk2Ly40+/1I6+DBcBrcuqYBIghU0zzSMltwJtq8MtuWic051E
	ZRGhStsVzGNBNn1m/ez6wxK0SgnqBewuARghx3fdV7J5iJlUEhI1RiWdakLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797897577; x=1797983977; bh=0IGeIrkypQuVeFhk1Ar9KNQDltLRBqgXdTZ
	TAnapKos=; b=2lxp+Ja/YLzrsxED6O+q/V+srkBkufLv5FFiuU1/Y85iUh4EIB/
	4qfKWf2wDg4hxs631h5fB7bZOZC1UI5hq/x6QJlklfZmkx4f877v3v5yA2KFZfd4
	jflhubWdA/icvbRHV3I2+FGxiw7tcvGMYV0CZel2qSc0aoWjgDyU6nAZIfGUfbW9
	7+HQ5pwGi9V3AQeuhyBi6Gy3rSliaTAIHlhGrbMwtp7ArIKzx8FchY81Zi8qBVq3
	coZkP98IYWp8G4ciKwx4JovzDdO/PNPlMRM3TJ9bhw7T1b/lqcmXqhAiyNbZZBhH
	9A0xnxMXrYUihIvBS1wV3p+3Fpip2B/YRGg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797897577; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Y3aIpn8Y4Mu1kJqj4tVcPff91AcKPbwMOJQcE+ccKOhKBZD
	VdjpYsPn8SA6/6fwiWo8BFY+IDh5BQ5cT4NglbB1C1lONVsCUUovRp7enjEy1KbD
	yvo4SOM1/MURxfy2BxkUHZJL8advukO9yG1R9CtkkTK/jlMZscprH6xrAYY6aHaU
	InkuMrUsow05YvnXeKkKeQYmhQoILQw7nuJWdUBlbVpkF3C97IsNyIk6uWUm2Ogt
	lxe7ZsYsWMXQw6ZMcSqNIUnWAVxgHGeqn5IXTgECju663gtqJu6gOQA13XCpO5W8
	1N+LUUeh4q7PIEYNJq7Y1xJlZuDSP2qB4Lc5u1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:RhdlIsjuRU+j0V81Eq/C1eiiBapQmewwkGUhkAMFqLw=:+j0dvVeh4xg9DdFO4KXaTf6erwZE3Q1AQifY8+h45IA=;
X-ME-Sender: <xms:ab0pa9P5IiiU0qWJUjBiFWX-I65jBQylIkYVQSJg5EQNSj3gCqFdgQ>
    <xme:ab0payjRj_6eIkLncWnmdqfUNJRbO6M1MFN0sjH28DNGHQ0dCUUEfz4r4kLGYIglz
    Ym1A5apNjFu--NCwY26MiiDwaStzLXyFwCW0LxwtBfszSYp2tWXGQc>
X-ME-Received: <xmr:ab0pa_7SI6GIMI_e857vqTuOUPn2prU8Ho6OliA4CeDPfQ_L39Zp4auFgM8XYJ744xy-aoBBoRkCyOLBmf1mZ4RDpDFsulFzGA>
X-ME-Proxy-Cause: dmFkZTEuyNuuhaUDIFVxojn80H4+de8wvktGOgYikfrfOOwPjgYSRNC3vYibqeL2bdCAdh
    YbY/jMbAIN/yd30/PJnxrGJ4FsM68YS5SAjdw7qcdxfFRBG5fCe4K9AVB0THymfCsRC2Xz
    OhomO2YRMri3FZ2QL6MjqepAdgoqqnVhDHCRcQ/FZ1NPFDMVyy2Mf2zOjHku8Uo9jvQtpn
    14xHM0CAe5wZHCX5lo2QD7GYY4obZ0OH0mMfQkZtciXQhuHbBsPFJe+YH6xVur84ugmoIQ
    d8/aZS7lwbQeUVOrHbcmuoX0vUlj64eJtxtWV6ikdxd19+0oEDP3vZ7HD61c6Ewu9Bt7s/
    YIIuuDBlXQFAwaxxwlyuT4cHKdQut0ZzThfJxQHa1o/ojpUr52EzHVZrVl+Cy5gJVBxtUq
    ie948/0qgW/bd66Oy3zP/4tDbl0gNGeqXhlcbyRyLHb9LxD8XyLtFEEoOs8Z0UMoku5T1m
    3RFh5fH1WCrfarVc5NVUCEK6hvv4d8fjziU7XnvdcAI5/bTtBw8VsBr8wJ7F1YgsPtvYlA
    HDEtl3UtjTaOnEeyu2j3DTL3vOOMOo2Fkb+0MLIgU6qaiXhGrEAUHwcPl+PnP8mcrzFixw
    MruXzTFedTdBa6WZkx1n6DXBd8kyjOUDXtAP6FcqCRFzNffjkvC+pXVTA0Jw
X-ME-Proxy: <xmx:ab0pa52_hZ-zCrPadlLBrYJSpVjHwwQ53FK-BX-ptH5W7txiOEhx6w>
    <xmx:ab0pa6vTVWJW84988DscA30Qk8GACy7kywpcTwKtqvjUlet_8ye4jQ>
    <xmx:ab0pa_53_HcqHbUWNU0qvFdqHQBhvBwYHRh6uLEJixBpbnlXVoZmqg>
    <xmx:ab0pa2dHfJVCM6_LoR-8xLqK0MPRpQj1VbU5IKyRBUX6ti6A6qKx3w>
    <xmx:ab0pa8UwpnPqRhDQFQU9N50sV5PnJHAIJ6-pjL3pkxCBFafSvTQfX2FW>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 18:59:37 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Jasper
 Mayone <me@jaspermayone.com>,  Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the
 worktrees of merged branches
In-Reply-To: <20261221142443.73517-1-haraldnordgren@gmail.com> (Harald
	Nordgren's message of "Mon, 21 Dec 2026 15:24:43 +0100")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
	<58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
	<xmqqjylhmyie.fsf@gitster.g>
	<CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
	<CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com>
	<xmqqa4lzdn8k.fsf@gitster.g>
	<20261221142443.73517-1-haraldnordgren@gmail.com>
Date: Tue, 22 Dec 2026 08:59:35 +0900
Message-ID: <xmqqfqvq6v88.fsf@gitster.g>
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

Harald Nordgren <haraldnordgren@gmail.com> writes:

> Let's do both in "git worktree" then. Creating the pair stays as it is:
>
>     git worktree add -b topic ../topic origin/main
>
> Removing one pair is the reverse of that, and keeps both if the branch
> is not merged:
>
>     git worktree remove --delete-branch ../topic

OK, just like "git branch -d", we protect the branch being worked on in
the worktree "topic" next door.  We also protect the worktree the usual
way, never to lose uncommitted changes etc.

> Removing all pairs whose branch has landed:
>
>     git worktree remove --delete-merged origin
>     git worktree remove --delete-integrated origin

Ditto, except that "git branch -d" in the above example is replaced by a
more intelligent variant.

In all three cases, we may want to allow "forcing" removal.  It feels a
bit too coarse and knob as there are two sources of "not safe to
continue" involved.  A situation that would block deleting a branch, yet
the worktree that checks out the branch has nothing worth saving, or its
reverse, if existed, would be hard to explain.

I cannot offhand find a case that is too ambiguous to get us into
trouble.  "This branch is done, but a bisection is in progress" is not it.

By the way if we added the feature to "git branch --delete-merged" with
a new "--delete-worktree-too", the story about potential ambiguity would
not change, as the difference between the UIs is only at the surface, but
the "we have two things that may give us trouble carrying out, is it
suffice to have just a single --force to override the safety?" is at the
level of the data model.

So, I do not immediately see an issue in the design.  When others start
thinking about this more seriously, they may find holes, though.
