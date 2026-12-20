Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790459;
	b=ZwIR/17yIfwCCS6tmOGdPkxNT00X8Meq7Rgh0Xr+nXcRVF4ozw2DGTJaG84BCoa5ot4e
	 /vpMxd9tba8Ij4lBLdsIcn4MvwmW739FotzKFAQaChW64keLy8fI6oEkAgnynrcvmjQSl
	 PvTBA8HZ21V1C3pyuyYdZSJJGWnHRsMk1JQ5CXE+6toPwYpyzGQ7p0EW+TvkiDkUIxmt3
	 P4r7KwRH/aKOSe5Ya/AHU4wSxArjODuxQox/GRfInE4vCQ6OdvWtj6wLVSeQbmLQarSsP
	 jR/KhJ5oCo/7657ZDAwG6ufM039nvxK2GPzdosF0GdI92YOU4e2Kd9zg4xa3Kfz5Aqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=baS9VBCcIyICDm9V1M3d4vUNzGgCn8RIp/qImsDdr2Q=;
	b=Lk1rS+BP7tK8AXEtHoTD7Fqz+rgOKDBoUsjWp+4a3w6Pj5qJvphGyiz3Wa3T4x9JdhdO
	 4p6+Kepmckx1C+9ApVfnf6gWLpnAoTN8yuyWkSiKpAq+pzdrxTPwO4f6Cz3CpsIQ3ztzc
	 OW1KAjIMKvfKLXunLuVE7BTrLSH8Y4l6rv3nPUo7FM7nl+TEDgtF2pTBj/m18MqBHIBDo
	 7HlyZYsjiE8ZYbddW5iuFEBclYgOfdfK0Lz9MeC/w63Ym+vl6sr0FJ79zfbVkLtDCpeNu
	 LnsWD+5WLdZqMtD/OQKBk9dhZIVEcfuBFfnt+A/P9zH2NJkkGqh2lHcLzeAdqW+sT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=OvbvEfPe;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8585A606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8585A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=OvbvEfPe
Received: (qmail 9530 invoked by uid 106); 20 Dec 2026 18:14:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=baS9VBCcIyICDm9V1M3d4vUNzGgCn8RIp/qImsDdr2Q=; b=OvbvEfPe4TV2h+3xW/T88oX2haAXu/EH0n0R6vvfi4zxxnVy79DTCLGHB0CltcLfmVnrS9mZ9889rSD4tebOxKlQVVSa0Z3AA/YHQZTMWj1hMspo21TsJKZQ2Jqad47duecbIQFkVb7sJlrmGw5IQS6zBIWA3j20NiMipQHCCXJ1sq1DM1iHcyCJksPHp3oTMgPZCWzh5NZBc4/qPOSg4rDfEo0A35NKHryKbau2cpAY5kAKyTZ0z50xJIHpng20iAjWtuoD8yxsOHKXaIHndOQey89/KqvvgB3qVzGeYDHmSxKKEyOXUeOYQRKhGUliLrMtodSPjGfuEUCA3ln1+g==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sun, 20 Dec 2026 18:14:17 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 90220 invoked by uid 103); 20 Dec 2026 18:14:17 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sun, 20 Dec 2026 13:14:17 -0500
Authentication-Results: peff.net; auth=none
Date: Sun, 20 Dec 2026 13:14:16 -0500
From: Jeff King <peff@peff.net>
To: Vansham Bhatia <vanshambhatia66@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/2] diff: refuse --no-ignore-matching-lines
Message-ID: <20261220181416.GB2782574@coredump.intra.peff.net>
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
 <20261220163930.666956-3-vanshambhatia66@gmail.com>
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
In-Reply-To: <20261220163930.666956-3-vanshambhatia66@gmail.com>

On Sun, Dec 20, 2026 at 04:39:30PM +0000, Vansham Bhatia wrote:

> "git diff --no-ignore-matching-lines" crashes with "BUG: option
> callback does not expect negation". The code behind this option cannot
> handle the "--no-" form, but the option was not marked with
> PARSE_OPT_NONEG when it was added in 296d4a94e7 (diff: add -I<regex>
> that ignores matching changes, 2020-10-20). Mark it, so that the user
> gets a normal error instead of a crash.

I think this one is similar to --no-directory from patch 1. The BUG()
was obviously better than a segfault, but a real error message from the
option parser is better still.

We _could_ use it to reset a previous --ignore-matching-lines option,
but if nobody is asking for it it probably doesn't matter much. And we
could always move there later without breaking compatibility.

-Peff
