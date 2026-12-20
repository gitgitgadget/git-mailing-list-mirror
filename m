Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790874;
	b=WQIUQRV6PVKE+/4dX2HLC8pQ8zEVAYLb19q5osVdryiwwIgqXjGeJahW95EEZTWatqjS
	 flgg9hDcMacm9D04sLzCIoRM4ZMwop4IJuhR8qtaMafoogpgzZKmHYyjPlAs5pgcImSz/
	 V0dB7bnBuf+/ZwHpH/0OC3i/QDBZDAyZzLG0nFCbzLE06bJdP9iQSACTf+sVtBOdIJP9W
	 GQkvgEOQG8VfLMUwnizVHrQaZwsjLYg+F6SoRJyAWHQoXr+hE7yF+rfstj4vQD0I8EHwg
	 zK8vjsrM1wfFI50YRZvKsGLVouDiH8xpVFBXL4aD3A0zQ1V4322Tuvi5POieAdWtTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xQ6wjygH1B1+S3f9sbDjcKQONhWkyEBR72FPV6RVN2Q=;
	b=UKz6SR1gUq+LlegRHgVQ4f9onHbAz66DwVT/uazdct0ri8boTpYlb8OgW37BLfF7sQXf
	 yn2bEJe2hcEwnp+tH4iHi6s9ccbsLh+D32SXb53P+83KU821rGTN7Y8qAfIvT/jFp5JaH
	 nbWhdTU0MeafQZ6dGK1kO+X/GquohpvgbcEhDB8aSCgk+Dm4Z6br4QmIYaJl1pEeVol3I
	 VovlRP3gHAka1M4sbDJ+Cv56xn/f8OZWeW3Fq8oqlLhReTsvpiNE1CgoUCZyDPcglBX0y
	 xixbnILYfB/ARq3V7xIHPJxfrQjU0NwBc2pIBpnuGczNwPYubCZb3221WVnnFz8HqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=bZjOY8hQ;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B799E606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B799E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=bZjOY8hQ
Received: (qmail 9553 invoked by uid 106); 20 Dec 2026 18:21:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=whD7XdcVG4aXMK6VVhvjOyFZuLjbwoX5jOgi53vEz/o=; b=bZjOY8hQF2sweHpevHikoD84lRhTnMJsqGe+so1wZeahH0rngIguCrQxgkwQjADuuIMNXThdBbkF3NPtgdo2FnODDtOLnfFm03+8NEFKO67H5UELrVTSXyLDm2c7vb1q9XsYKCeUWTW/+wkcB43He2KrPomgozgxRoi8Ms7gLPu6Zg2tj1SugGUra/hdNKCHuFBk+nNPLA8RuKC0LkYUTVFRskHqA/Q0f9ACjZzU5CxgYhCCAP6buh0yuQjIEUffQJAqYpQlSisInVaKzM/E1Fb1dt+J2rZd311XwmMIpGHcUmgrKKDgioixas1cTLXuGsjONgjhLXLAlGGWVBLN5g==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sun, 20 Dec 2026 18:21:12 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 90311 invoked by uid 103); 20 Dec 2026 18:21:11 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sun, 20 Dec 2026 13:21:11 -0500
Authentication-Results: peff.net; auth=none
Date: Sun, 20 Dec 2026 13:21:11 -0500
From: Jeff King <peff@peff.net>
To: Vansham Bhatia <vanshambhatia66@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 0/2] refuse --no- forms that crash
Message-ID: <20261220182111.GC2782574@coredump.intra.peff.net>
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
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
In-Reply-To: <20261220163930.666956-1-vanshambhatia66@gmail.com>

On Sun, Dec 20, 2026 at 04:39:28PM +0000, Vansham Bhatia wrote:

> "git apply --no-directory", "git apply --no-whitespace" and
> "git diff --no-ignore-matching-lines" all crash with:
> 
>     BUG: option callback does not expect negation
> 
> The code behind these options cannot handle the "--no-" form, but
> the option parser still accepts it, because the options are not
> marked with PARSE_OPT_NONEG.
> 
> This series adds PARSE_OPT_NONEG to all three, so the "--no-" form
> is now refused with a normal error and never reaches that code.

These both look fine to me. The idea of 517fe807d6 was to catch these
cases more explicitly rather than segfaulting, but it required manual
work to make sure that the callbacks and their flags were in sync. So
thank you for doing that manual work. :)

> If supporting "--no-" for any of these options would be useful, I
> am happy to discuss that as well.

I left some comments on what the negated forms _could_ do in the
individual patches. But given that nobody is asking for it, I'm also
happy to just turn the BUG() into a regular error. We can always loosen
it later if somebody cares enough to decide on the right semantics.

-Peff
