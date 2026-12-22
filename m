Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917975;
	b=wILzjykj467D0MmBXYBnjL0HSMsd/Ii01uSjRvw/V+WoaCX1G/vVHv63V2BGAMeIHlQn
	 RihySAguTMkupRFpsdQj6anaVlZUeo9p/mhHlMiT5aV1TeucKjxDyeuJO+wQ4r5GbEaY5
	 JGisqIZfDN/z81PmICapqMUGSOcEtfQcWnO+BIsk3r1M9u9wP2424qfbioLyvKBYQz+LS
	 GMFVPFuqSCbbhVqtBYNAEJIXDhFhkGP5axAuBY+pok/iq68R9sHobD/FrcCvz7g4KhI6M
	 XtGjQxOy829gU+x7k7Xl1cMr3lfLB5d2D/IjSLOSja+qcPD36LNY5oR4/173b5rGOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+vXbDTkRVVbJ+tE7osCnBFDPyn3KcwgJVPg3zwsnWdI=;
	b=Ik54OydP2ckS+xM3lQrZ3LCaGhdEP/9UxGaoNYmD6FbtLqR8sA3O4eO1G81wc+ZHhbSS
	 dlPKLxt/2hEYYLU13nGAJQxT42SNLI32M4jsaOG3hHLKwFGIXGhUzOWMUqUSSqlhsHq5O
	 7k1FVEk8rCSl4GpvZrxIeKvQtlIVrtesNQ87LTgoxDx2RBtM5plRCuKA8vHm6WNbLeRSd
	 pEZH2TXf5JjWDGwLTjUmgUyx2/GOUyOwaZ/M8QerBdvmA8YTTWoP2T7Us5toU4YZz5ho/
	 iPtw0crxGCIA0WM5loEbblnakYPKpNE6B4Okzx3VYqzKAdpLmobxr/P5ewooIrudZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=p1BMJ2kM;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E56606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=p1BMJ2kM
Received: from macsyma.thunk.org (pool-173-48-113-227.bstnma.fios.verizon.net [173.48.113.227])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BM5dQRp000887
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:39:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797917970; bh=+vXbDTkRVVbJ+tE7osCnBFDPyn3KcwgJVPg3zwsnWdI=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=p1BMJ2kM1o0BwkkKZxnjPtv/Xnt2Z3IZC4YekPx9VTh5G7HtF9UK57cGNdnIA9IqL
	 rCmCmiUW4k2w/2cjiYIRktOhCMgVTQfR+Fu164m18UsB3UhUUX7a/NTrCLWVLGoGDr
	 tsmjj+IXzUaIMvoclw/uW+feAq4OmuH8+2x01RGpwt74rE4A5X7QKKQr7KlhCRk7tm
	 Z1wEsW+Wq3cTiadvHROcMKa9d4zQcLtqzPBy7kG0cMiuStOQuVHqFiFyNJ7SgMtgMV
	 IONXNoObT0v5lWGGsxmextb0d8OprNVZfTNQOOsO2k+AL1MSzosXudEelF7pX8cCYy
	 D/WMx4JWwHPsw==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 945CF2EB4723; Tue, 22 Dec 2026 00:39:26 -0500 (EST)
Date: Tue, 22 Dec 2026 00:39:26 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
Message-ID: <ayoLAxUmXeaYsXz2@mit.edu>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <ayVr0njYSN8fzM9-@mit.edu>
 <aykKiEGJg9B3LQ7y@pks.im>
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
In-Reply-To: <aykKiEGJg9B3LQ7y@pks.im>

On Mon, Dec 21, 2026 at 12:16:24PM -0500, Patrick Steinhardt wrote:
> These read sensible to me. But I'm hesitant to pick up guidance like
> this before the Git community has come to an agreement on where we want
> to land with the use of agents. It feels like adding something similar
> to the above would encourage developers to use them, which is not in
> line with our current guidance.

It's not in line with your patch, to be sure.  I would encourage the
git developer commnunity to consider that if we believe that AI is a
tool, then it should be possible to ask reviewers to use the tool
responsibly.

My practice is that I have the LLM create commits, along with the
patch description --- for example, in the process of adding KUnit
tests, it found a few dozen bugs, and then after I sent the Kunit
tests and the bug fixes through Sashiko, the AI review process found
another ten or 11 pre-existing conditions, which I had the AI fix.
The net result was that I had 60+ commits, 15 of which were the KUnit
tests, and 45 were bug fixes.  Having the LLM not create any commit
descriptions... would not be a reasonable workflow.

So the commits came with commit descriptions, but without the
Signed-off-by.  I would then review the code and edit the commit
description, and once I had edited the commit description, only *then*
would I add the signed-off-by, indicating that the human had in fact
reviewed both the code and the commit descriptions.

The instructions that I gave to the LLM were a variant of the ones
where I told it, "no no, please rebase all 60 or so commits, revising
the commit descriptions so they are closer to what I want, so it would
reduce my effort in editing the commit descriptions --- which I still
do.

As a maintainer, I've had to deal with badly written commit
descriptions, from contributors whose native language was not English,
and I would just quietly edit them to make them better because telling
human beings, "your commit descriptions aren't good.  Do better",
isn't constructive.  The difference is that with an LLM, it *is*
possible to ask them to do better.

Isn't that a better approach than just trying to instruct the LLM's to
utterly refuse to write commit descriptions?

						- Ted
