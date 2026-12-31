Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.231.85.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742668;
	b=pudTPVACI/zcPsPnQ3BgrBwUm+SkpMqdKYDL7i1BCKgNHepCh0utPms9DLBVkPTCpSQo
	 ZNDzqTeVqSFbmlPYXMs8CtDYOymFj7l+pyS06Y+Amm2nb/jcQ/G8VGEeUiL333r7mvZ4u
	 agX5awa2cNPI01MOLKN+/C8qos3fTBD60AzrjrCAKAQflTpBWmexPDFpTFkHGrku3bRa8
	 HK1JDTgI4fz8f8nv6w1MNFVs9fucvMxhI8F1RgFQ+oO19ZkiTAA4jM9JEB7qK5sqAGjaD
	 RBew3JedHXUMvHDE73N6z3CiB4qfnArk8dvoOVrqUd52lPBExSYbjZrb5jBclpsZc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742668;
	h=DMARC-Filter:Date:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Bar;
	bh=0gfOOPbjlJJIiQnjwia8LNHC0ru5DLhplCA3qeDFJ8s=;
	b=VnpgRVTUaTXSx9UpR1TS78IiC8ZkGVisjTe/XS6mp0/GSU5d1eSitZTnUBIoDzx3JZAI
	 kwPm1c4GT6lHM4DOQfk438hRaItYAAJF6lCrdaAqXWNcNK7riiwNkzQ8INwYMUMT+78F8
	 mp7CMoeAJMZ0ephlTWy2mwPPz7m+DggylJLC+LksM04bfAQe3pEq6UXyVLI6Nk8lkem73
	 Wyt9GYvSAEeFOkydviPSBW8jG28drOP9qiiTtuyrge0b5FcYWcRuvkFYbqeztNUxlW53o
	 MUDecWitlWRr5kGzEUcjxIeDouF+nQA9Nj7DDeMGPIU+jin60zga5C1fw0C9A2f4PNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delayed.space;
	spf=pass smtp.mailfrom=delayed.space;
	dkim=pass header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=Sxes52hs;
	arc=none smtp.remote-ip=195.231.85.169
Received: from mail.delayed.space (delayed.space [195.231.85.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2753E606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 18:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2753E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delayed.space
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delayed.space
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=Sxes52hs
Date: Thu, 31 Dec 2026 19:44:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delayed.space;
	s=dkim; t=1798742665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0gfOOPbjlJJIiQnjwia8LNHC0ru5DLhplCA3qeDFJ8s=;
	b=Sxes52hsVT50ZzI8GjCVc3qa8YouWAeo4x8BEi/W5Pcvev2PSJJwxF6PIq31o6Htkkp6Ug
	MKs0QupOSsfHpdWr9uXQ1oCFXeD94s5GS4U2gHNqliRIWJcA1uZa3v2hiLaOFsbkpwPpMp
	qeZR5fxfe0DRghWv2YCClYJPOpBm2eXiL9hDw9SwkZok5sDkgf7xjsaR33D6ZlgbPSqpWm
	h/kQOs3SuBqOsqCSKkEpjOg6H0ImwBA1n7irY878MVR+LKhPgFa2e2vbAcPluMlx0ANf7o
	QhTvF4SI2vA+owK20xsRlngPNMDmYEYGtSiHJtdYxsUkp6VCgrxkbIADDqNYzA==
Authentication-Results: mail.delayed.space;
	auth=pass smtp.mailfrom=mroik@delayed.space
From: Mirko Faina <mroik@delayed.space>
To: Andy Koppe <andy.koppe@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH] builtin/fetch.c: add the --skip option
Message-ID: <azaghoZI-D2eKnHF@exploit>
References: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
 <20261231175936.1423996-1-andy.koppe@gmail.com>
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
In-Reply-To: <20261231175936.1423996-1-andy.koppe@gmail.com>
X-Spamd-Bar: --

On Thu, Dec 31, 2026 at 05:59:36PM +0000, Andy Koppe wrote:
> Mirko Faina <mroik@delayed.space> writes:
> 
> > But sometimes the user might want to occasionally skip a remote without
> > having to go and change the configuration file for the repository e.g.
> > when we know a remote is currently offline.
> 
> You can already do that by overriding the config for a single command:
> 
>   git -c remote.foo.skipFetchAll=true fetch --all
> 
> It's a bit of a mouthful, but can be wrapped in a shell function if
> needed often.

This seems a bit of a stretch. We could just:

    git -c user.name=Mroik commit -m "stuff"

yet we do have --author. It's an ergonomy thing I guess.

> And if it's usually the same subset of remotes you want, a remote group
> might do the job:
> 
>   git config remotes.online "one three"
>   git fetch online
> 
> Neither is as flexible as the negatable patterns Junio suggested, but
> perhaps they're good enough for your use case?

This was specifically for those times that we want to occasionally skip
remotes (some remotes when the service is down take a long time to
timeout so the command just hangs for a while) which we don't know about
in advance, so grouping is not all that helpful here.

But yes, the option suggested by Junio is very nice, I'll go in that
direction.

Thank you for reviewing even when (I'm assuming it's most people's) time
off!
