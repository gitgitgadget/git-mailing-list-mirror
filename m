Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851793;
	b=tu2aoNPVioDUCnJB/u7SBKwQvhJvjqWByj/FCUqaa+bpF+96EGNuHLIMXFkbkGtop1XD
	 YFif4pK6Qy4ZFzfZJY8veS+n+M+oXIAagbrleMaNz6TC1h2VLqlVJCBqhArputwdP3Wv4
	 uFm9HtDfvWEt4H073DIR6i6YkhQnGBTNRr8FDkM3fsGLlLNMmUJgO0waXmYrgLcmDxyVA
	 Yyb+S0tEdjYU2Tr519OSXIYA0TV9Dnkw7216e3/gn8xFxdhqzSCq+6ObHQNyDTzMWLGKE
	 4tyU9Ws/HkYjQ7L686xCp8sAmViWi6v4jXHzuD7g8M4/zwcErA4nbWBNxT+CQQbrhqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851793;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S17uCMzMqZALiO6za3zD1zFOcnur4wWVIohFcYur00E=;
	b=Rqqlw97fNGJGEIbgO8Hb7p/GJxtV6HBd0+S35N06mwVAHc7KFqskE4Gn8aq7oSk182lp
	 Q1svMSwM8TsMRWmzR+ZRSgrPECIXW4PCIyylntgqEu7ocxlWUSW4J5i+AsC8ctVHicCS+
	 XwDm66YehgqleNnpp6CVJc+sE0run6Yx9xE//1JvRi+Jv0JgJ+c1QKukO048e/FDPviOa
	 njVymvnPy9p216LUJ7hSV5z2WNcXVSJVHF9ERCXdig+9uwNrqfZAU7JrsidyBQfZNWHo+
	 l1c9d9/CyAlst64AczERwcjCeOTiS2QPcl6lCRDFfyvb79ixmCLvBNnzDqN2NbckbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aaWbErO8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lpVBR0KC;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C55606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aaWbErO8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lpVBR0KC
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id A195B1D00128
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:16:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 06:16:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797851792; x=1797938192; bh=S17uCMzMqZ
	ALiO6za3zD1zFOcnur4wWVIohFcYur00E=; b=aaWbErO8Bg4K56jtkrg/3s4UAv
	iouwH52aNH3Uo5DWQtE40hqCRbJXtTPSac/hpnyOBHELaIQ7cWoK8LN90qRHSxui
	6gOvGaGY9Jk364zQCnt2qt/VBUuzUoQsiGujNQf3vDzlYsQNkHUH83edsZGvuFK/
	zagV+XqdwDlf/u64b1gR0tiSA2Q15AvPq9Phuk3gPnWELgHJswjXS1+8oItxBtsN
	GS4D3LXmeMezlfo0dK3K/KTcF6GGZsERU/2BcjiAQcLFDzowqfpfynl8i6iYv582
	/CJ8blRcZyRk2MKsSIAk68+zyPF52lEqGZsxuyuoER9dWlQKjECEbDZ8d9ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797851792; x=1797938192; bh=S17uCMzMqZALiO6za3zD1zFOcnur4wWVIoh
	FcYur00E=; b=lpVBR0KCx5vxW9iWEPeUkz0yj0T0jxcQ71wUCK59CikHjKGzL/B
	Eohi+IaJg3HpqU5EivsAcGlL3KgxDfDrw7BgKN7SifQ1u9fyC4mLIiqRIuodDJOG
	FAnXg5ZUVt49Aj5XewNxqrXkB89Nv/SknNTgVKA2CMdlkXxMxZ7sEiPopewDIh92
	J+Uq81P+zelyxsynDG4vl4H1sto86GVsrUVDj9PM4Pf1vi0k1yL1t9tdCZdmn6W9
	5mBTMpThjfC27tfJJF0ZPIKaG/84iYbw32uglmYTiFEtMK1Q2H3KrqeaLDMbsloR
	dSknA9C/9rdmeQbgcG2YgDF7KsB2MUsnrbw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797851792; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nIUsRQYniYmaEINXykTcz6Awk2POieTnuLYKaYl/fN62Py4
	WOC8Nl4FeLlwnTP1n3pPBwRzargDAXOstOAmYp+urkxEs5Y7Tg0RgAahZKNlPWIK
	kZwc4q5iQmW40lkB1T9ym/4/bM9WsCjwvSl8xqNs8NrvvVUEVCHgswu+2WvEGrXl
	RynDC/4bdxCsycUNgFyUJcjc89++KCPndaEtbxLu3Jt0tg+CjpXdlwaNOaAoPjMQ
	Idy+rJqwKrTeDODHMp5tnAb72/Ev0Y9rOAXytNMGtqb6jGyzoWrNaCBXg6y+Pz/W
	duqLUp++piLNWsDszTZuuMmS8AU3yMnTNjNNJHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:E6sCW4ynzvTnLeFS2jOLNFrfhYDI3gkK5z+cXZ3PRAw=:Eyp3x9clGZxCTLRhQGqlOd/TQcpQEeWCkUxLj/iGbOg=;
X-ME-Sender: <xms:kAopazp95WXeEcb3vzNdekBIs_4tALFcowphaIbyDoUJJwrKOpYhaA>
    <xme:kAopazoNRCcj5spSbTIueA2iCK72DZ0an2i7JGbykJxImOigbX8VpnZC1rd9RV3NV
    W4wL5NjB9RLEAZBIHyIYwEfjPgbOg6_rUoA1Riyj29p5OtfqMmJGw>
X-ME-Received: <xmr:kAopa92znI0jqxD3LOBGVFETRpqLve5Jew8YtvT3fORLUM4pmV-gFA>
X-ME-Proxy-Cause: dmFkZTGkbDY/L2rlaQ4V2KzB/6fdH1Rzxtd+HPiVZEhrTit0YX/JkfKWIuEqBp0LJ+kAE8
    NPcIjpeZG0UUyn7PE55GfmaxXEwyj0cl5Bwu4meCIgeUizCpC66+mDZQwWYcmkDKoZMloB
    NvvgyfPIJLbdFKcLs/wDLz5YDBMOiZGsmoDnLJOktNlBOmJkMNScy9ODhnf3NUnpX+Ntes
    J0397+YH1fqcOUzOqE5Zh0Wl7svPCqZ5smG0I9ghD1AU0czZmGHZfuwl3DmG1gNKo5FVNu
    y16oIyzXFrr5RxfjwHb1FYEGDNlHXop/c0Vd+fSDQWLC0MAA8tvutL9KzbMyux7edmcHU5
    VBckWU7eNrffQ9PzSSWNCMw+lftIpeHZudiaW1q9latK+lPX3AHVOXO2ePmc8bKdeXCTov
    Y5yT3myFr6uJ544ZAUnxDrJ8MKKYxf+4jytAFTXaiKtUEvlXd139hOsO+s4JXVzUHH2bBT
    IjYZxpDah3HIl8AJ38qk2mHt5NwdZuvAe9BoRTAqWJg2WP08/yTDyjUQXIkOfqfU8ynhsy
    cCCuvb+Hz57lXlLtUz2pzwOeyRLtHna7/IDBbigcKHZ9qZh+3qIuLLBE53FNm++744jWPK
    9Cq5Xc5kkwjbMfkizhkpeQ8mY9VKfuP+SO/s4HeWnuZhS8KLgm2USbBFfHHg
X-ME-Proxy: <xmx:kAopayBs57K3xLfgrzL4ogOj86tDx8Svho6bxgB8NpAnm0JQ3HJDfA>
    <xmx:kAopa1dH9G4AwvZfqTm2y_bWZiWUGKK-mex0LQ1Y6DLLKfHT1-ucuA>
    <xmx:kAopa3h15olpWhfMLx3O5zytRrCnBXNs59ku5knO7n0wc9co6pn6Tw>
    <xmx:kAopa9qG3vpom07tkff5VV3jl1qmbFIcDZg6jBvSoh-rtB3-LXCEjA>
    <xmx:kAopaxvHWwcAGVXgjPjWnqym1pkcPa8KElJKnstTSNDB4lCbc3sVj9nx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:16:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id efbb5c82 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 11:16:28 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:16:24 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Theodore Tso <tytso@mit.edu>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
Message-ID: <aykKiEGJg9B3LQ7y@pks.im>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <ayVr0njYSN8fzM9-@mit.edu>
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
In-Reply-To: <ayVr0njYSN8fzM9-@mit.edu>

On Fri, Dec 18, 2026 at 12:32:36PM -0500, Theodore Tso wrote:
> On Thu, Dec 17, 2026 at 05:28:38PM -0500, Patrick Steinhardt wrote:
> >   - While the code quality is often okay, the human-facing prose like
> >     commit messages, cover letters and messages on the mailing list are
> >     very much not.
> > 
> > ...
> >   - We ask agents to not write prose for the contributor, as the results
> >     that we have observed on the mailing list are simply atrocious.
> 
> I think we're all still figuring out how to get the agent to write
> commit messages that are sane.  Sasha has proposed the following for
> the kernel:
> 
>    https://patch.msgid.link/20261020161642.3713052-6-sashal@kernel.org
> 
> I'm still trying to come up with instructions myself, but after
> getting tired of hand-editing 50 commit descriptions significantly, I
> cleaned up one, and asked it to rewrite all of the commit descriptions
> to that level of granularity, and then also admonished it with some
> very concrete requests.  After the nightly memory "dreaming", the AI
> put the following in my personal memory/preferences.md automatically:
> 
>   * Keep commit descriptions concise and omit implementation details
>     easily inferred by reading the code; put explanations in code
>     comments where needed to understand the source code rather than
>     duplicating them in commit messages.  #direct #time:2026-12-15
>     #conv:52ea8da8-4d05-4280-a526-159729f52893
> 
>    * When amending existing commits, start from the existing commit
>      description and edit it only where there are inaccuracies or
>      changes needed to reflect the code changes. #direct
>      #time:2026-12-15 #conv:52ea8da8-4d05-4280-a526-159729f52893

These read sensible to me. But I'm hesitant to pick up guidance like
this before the Git community has come to an agreement on where we want
to land with the use of agents. It feels like adding something similar
to the above would encourage developers to use them, which is not in
line with our current guidance.

Thanks!

Patrick
