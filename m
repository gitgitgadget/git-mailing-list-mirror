Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807916;
	b=QO4uqSjhUG6cSnc+VuoDUQ7pR0GebE0T676PO0lFn2+pVbrJnutNBUNHznrmn7C9btA9
	 qYHxcbOZO4wBqkSLg7dR2P4Dx7B1WWuWZ4oOAN0qN7ghNR+g/D7/vlPnUy/7TlWyIl5y3
	 UYmAmeBY/0ox+GMTWXTocK749+mWYoePzYbmaA/ua88VTYXsNqd7u636J4SqszVFcysuV
	 lc7/p+B9pidATZUCybsfjxs3Sr6Eoym8rtdBiKVnQBPFQUJa6cRsN+UKapDCaZBHuKQh5
	 3Znyr/JvnLQQJrp1JTZtDKe9yinOsqSqimXvRtt3n0BpAI7C/tPHJ8SW/KTXxunpB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5xc/9QtKYQuPhgg662TwT8BgPDTTg5WWfntz2FE+bpg=;
	b=rLL7jVhA1+v6C9A8uWDBpElAoDMzm0qdlUHhG/0jkCLJvSBVPv9nHPOMH5HsbEq+V87U
	 HNAqK9+/XqPOUBGW6E21KNp/23WqLGase5A/Gv8D8cJbZCHzy+XP1IMK50rF9Cz61pKzo
	 DXPO31c3xjSgekrqpmpJ4aBN7QO1QKO7pLFt3WdeXIr28Wt6OgtaY8gkuP7gOsMbKEllw
	 TVo5VGOVBsukDtMtDI/LwI8s2LwNZ7Yqu4SBbfa8Uc4m0Y0gJ2zhJ4pHG1MFo7JMlJKYI
	 WylcsUnPkyljGRDOAWOP3jDqCnzMgexKGlQLzGqSCcXFSjS+88JR/lwcAxGhYcxkntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b="DH/pnpM0";
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEFD606A334
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=DH/pnpM0
Received: (qmail 9791 invoked by uid 106); 20 Dec 2026 23:05:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=t8BxmIDFgE9rZ0Z1f/sw6goEywg9JSUnwVjpMfpCsX8=; b=DH/pnpM0z8XcES+/ALD6DXHZE08/R21f21YUD7GKGLKj7spS1/Yjuu4A6NjBNcfn74L9B9SJgFhoXxxDbhOfME7qrT/0US3Zt8zyORToE1GDUfQmDorfdTMWiu5jQD/MuNrAEEt86lAoFXUwTEJ+vRMpTHVoLB10jJY29U1P3BP13m5lEKiquiWoAj/ApHz5HAhXzK/Svtu+lQXEKNiS3uTek3tLa+ktyhaG088Rvm8RJIMiiXWqP/7Y3PyVCY5qRmarWd2US++BTyvzTsgeE8/FL/14qkaXW9jJrj6ENgUSD7ziSDqW2XIRacyRkMncBlH4T88UcRAcww6jIfYWeg==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sun, 20 Dec 2026 23:05:13 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 93406 invoked by uid 103); 20 Dec 2026 23:05:13 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sun, 20 Dec 2026 18:05:13 -0500
Authentication-Results: peff.net; auth=none
Date: Sun, 20 Dec 2026 18:05:13 -0500
From: Jeff King <peff@peff.net>
To: unlinkedbyte <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3] credential-cache: do not return expired credentials
Message-ID: <20261220230513.GA2789069@coredump.intra.peff.net>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
 <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>
 <20261220183146.GD2782574@coredump.intra.peff.net>
 <VZbmlyXP0ixQqYwEB6re7A8CIRJmLH_0b1HE9ZQ9NwkfpXiD-DDOy0jaVEvn_reiN0CxnHjLDWUjIey1IKlo_4VC4x4EwSbYJNxOFerr11g=@protonmail.com>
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
In-Reply-To: <VZbmlyXP0ixQqYwEB6re7A8CIRJmLH_0b1HE9ZQ9NwkfpXiD-DDOy0jaVEvn_reiN0CxnHjLDWUjIey1IKlo_4VC4x4EwSbYJNxOFerr11g=@protonmail.com>

On Sun, Dec 20, 2026 at 08:28:05PM +0000, unlinkedbyte wrote:

> Jeff King <peff@peff.net> writes:
> 
> > Interesting. I think this is an indication that poll() is the wrong
> > alarm mechanism to use for our expirations (which are wall-clock based).
> > But it is probably not worth the effort to try to have a separate timer.
> > If we avoid returning an expired entry (as this patch does), the worst
> > case is holding it in memory a little longer than expected across a
> > suspend/resume.
> 
> Agreed! The memory side was on my mind too. I ran some tests over the
> summer, when I first found this, and again before sending the patch
> (with a 300-second --timeout and about 50 minutes of suspend, strace
> showed the daemon still sitting in the same poll() after resume, so
> the expired entries stayed in memory until that wait ran out or the
> next request had been served).
> 
> When I reported it to the git-security list, I also mentioned that
> the credentials are freed without being wiped first. That may not be
> needed, but if you think it is worth it, I could look into it as a
> separate hardening change.

No, I think it is OK as-is. Yes, we may hold the credential in memory a
bit longer than the user expects. But that is somewhat unavoidable in a
suspend/resume situation.

The worst case is something like: you have a 300-second expiration, but
at second 299 the machine suspends for 12 hours. You expected the
credential to be long gone, but it's there for another 12 hours, and
there's nothing we can do! Even if we woke up and expired as soon as the
resume happens, an adversary that can examine memory could win a race.

So shortening that window from "12 hours plus one second" to just "12
hours" is not really meaningful. Nor is shortening "12 hours plus 299
seconds". If you want to be careful, the right thing is to expire all
credentials _before_ suspending. But I doubt that's something we can
portably hook into. You are probably better off teaching the suspend
code to issue "git credential-cache exit" before going to sleep.

> > I think that will give the correct behavior, but my first impulse was:
> > should we just check expirations before serving the credentials (after
> > waking up)?
> 
> I had also thought about calling check_expirations(), but from
> inside lookup_credential() instead. Since check_expirations() also
> takes care of the daemon's own state, I was a bit wary of doing that,
> so I decided to leave the cleanup to the main loop. We can go with
> your version if you think it's better.

Even though my gut feeling is that I would have written it the other
way, I can't really think of a strong reason to prefer one way over the
other. So since since you presumably tested what you have here, and it
looks correct to me, we should probably just go with it.

-Peff
