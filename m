Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302000;
	b=IoML2gzmqZlXJlWXNtPlnRR91smPQrxlMs3OyrrXRQmsaHyNzbF4AzNk8N1+AQZlMdrC
	 nbouBE7os/3U3WDPj8T+WotWaC3d6Mfk6Jg5ZRQBiTWxhvY4BUgTg8M7yxezbaDsLNzqo
	 cMl6xopxUgUpvlkjlJY5DjH5YMS6Wem+siWi3YEpdZ1pgDZK/w02FpTCTTs4dN5jacEdz
	 o2m8D1e2po6Yg8C70QWHibIfomXPdd+HOJJN15LjBwcADhfqDTOSzvxvHWGQUrNN/wPKD
	 vovc9c30BBNaXsW7tkAdKYpH0fYS04S33SJI6XwH32YVVts5tbGOY40oEbCLbPJSN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wX7QIn5csMQtzYf3CmnlWVmx3M2qL3Z2bL2+jk5s0Ac=;
	b=uSU5foU/Z40QyWQ9VuOYiPD2+jgWNaHE1sAjLgnKRDIEmgDwawFgsTSOLauGXWRkDwfF
	 Xjhe+BDh1pqhEan+OejUqcC+tHJqMXTlYd84EQHP5x1bIdlB2fo6fCcxJD842lcvxgpNC
	 z7i42Uax5jL/ZD7gjkYEayRIISnNEowUZpA8Xbw1PEe61hgbP1fw7s2iFVzhj1eRdcCld
	 RRIJgvlU8c2pYAGH286aSXBm9mG+vYJv9Nh+Nd7QwZWQAUmKt4iZtJwpG/G8E/WfM+ICM
	 LSLzN2zdGSlZXAKJgMBTBsdXdUQ+wBeiMHf9ez6Srq/2eoHzXdn418wjO89g8Pm3MAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=bW8JkaNq;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A32606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=bW8JkaNq
Received: (qmail 88157 invoked by uid 106); 15 Dec 2026 02:33:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=ShbyvtPLPxa5ymo1ahWkRubvZ1mJtmzi6npVKRIIBWQ=; b=bW8JkaNqdRXS2Ev8Qvv1msJBe8n5TwuD/Ns59rNp1VMTQ4ZGH3hAe+OMX4LI2Lcn5kkdu+WPR0rxRcMpWBehm/OW626ZddNgKowrfaFvpjQEIMLHarTc6D1CF1UbcGbN3o3lYac83QWQESMQINwGzoIublrmebfd+uQzqh5OSpB0n+LVvsqWbKp4bphPogo5tbxAFBBjMIIDOfq/0FqJVrWtMapkJhH8c8UKsFF4W1VYIVETGUxlSEshSQByhqirz27ifXKewMQ8jgi1LSz7siQMbcIsSLKxXa4ig7c2bB6tgWc365rnXa8BaTI2K6/V6HKVYvRqiGlk351RB2uLcw==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Tue, 15 Dec 2026 02:33:18 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 110375 invoked by uid 103); 15 Dec 2026 02:33:18 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Mon, 14 Dec 2026 21:33:18 -0500
Authentication-Results: peff.net; auth=none
Date: Mon, 14 Dec 2026 21:33:18 -0500
From: Jeff King <peff@peff.net>
To: Patrick Steinhardt <ps@pks.im>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH] fast-import: explicitly disallow "option git
 allow-unsafe-features"
Message-ID: <20261215023318.GB1531991@coredump.intra.peff.net>
References: <20261211182001.GA179983@coredump.intra.peff.net>
 <xmqqjylchboa.fsf@gitster.g>
 <ax_gNP-t_3_rzQII@pks.im>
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
In-Reply-To: <ax_gNP-t_3_rzQII@pks.im>

On Mon, Dec 14, 2026 at 01:25:24PM +0100, Patrick Steinhardt wrote:

> > I guess we want to silently ignore "option git allow-unsafe" in a
> > malicious input stream, rather than erroring out with "no, that option
> > is not supported"?  Other options like 'import-marks' are explicitly
> > rejected with die(), instead of being silently ignored, thanks to not
> > being listed in parse_one_option() here, and a slight inconsistency in
> > the behavior is a bit annoying, but at least this way we won't break
> > existing streams that have malicious "option git allow-unsafe", which we
> > can argue is a merit?  I dunno.
> 
> I was wondering about that, too. From my perspective though, there is
> no reason why a benign user would ever want to pass this option via the
> input stream: it must not do anything without "--allow-unsafe-features",
> and it's a no-op with "--allow-unsafe-features". So with that in mind
> I'd much rather want to die and alert the user that whatever they are
> processing looks very fishy. But I think we should die regardless of
> whether or not the user has passed "--allow-unsafe-features", as the
> option doesn't even make sense there, does it?

Yeah, agreed. The v2 I sent behaves as you suggest.

-Peff
