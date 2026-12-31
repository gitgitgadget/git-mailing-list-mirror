Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.231.85.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742136;
	b=1y3uj5Xl4vCPjTcXaSMsHNScWkgcvPv7pAKigEf5xCkId6y3L72ek1Z0bps2brOYhqpC
	 R4M+wgOuipR8flt+g4w4lbaxYciKLZQSqdx+M+KLJ2xBtrxeHUNhX8GPXFvcdDpBR5/PN
	 D0wSh3VFa44Hrt2Gk9+MAdwIxHLdY5kn7UigV96V82Mh9xkUO3vXTCLmbN+4kepzgg/fM
	 q3jjp5vO2grDXi761YH0D3R9cTymqyZ3xkXzwGRRyKD4J/rTWErWJho5u4dgTaPJ/Ndr7
	 +RBg4iSVFZHcB0lrErURFTTHp/tHnk+xWjvlc9iAbJESmRNCRt2cPZ7Vt17IIUuiH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742136;
	h=DMARC-Filter:Date:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Bar;
	bh=nyBvzsvjUM4HpaxBAMILybWyn3RACy/7IO/PkCbIL3s=;
	b=KeZybz6Me38eSt8SNlPkxgiB6RsBU5VWrfUxV2tEJAAr0rK+29hRTBn+37KvxbHLz/tA
	 gnI3IschxplZHTW+rcid6bKVRSZpFLzcXcAwB91x2hstprzcxupMpJf9mMQkB+rnBS2If
	 scNPDB2TIoNrzM4xUz3YBc2ObPr931HkiPEI+z/AEybs57d5bNO3SIbQcOxIayXYqUM8R
	 YVT6796n2slMfDq92NJy9fTMiAcTkDVvnvnEWNlIyjS8uSeIp8kNBjQrBxuYt3mBTlhDO
	 LctJ7dkan3PNo5CX6GUrqtMQzbLO1Yxix14VXRiQPoggvhbu4M/116umIzI7OTVCnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delayed.space;
	spf=pass smtp.mailfrom=delayed.space;
	dkim=pass header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=VBESq5sR;
	arc=none smtp.remote-ip=195.231.85.169
Received: from mail.delayed.space (delayed.space [195.231.85.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8764606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 18:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8764606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delayed.space
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delayed.space
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=VBESq5sR
Date: Thu, 31 Dec 2026 19:35:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delayed.space;
	s=dkim; t=1798742133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nyBvzsvjUM4HpaxBAMILybWyn3RACy/7IO/PkCbIL3s=;
	b=VBESq5sRDZGKaKuqOmrpJT4ihEY0ZX/4r1KBWAouziuhLejNqdosQv5sLmB5MJVn0kLcGI
	eBaOwlrZ9oKx9nije8oM555btYEn5eqle+lOAHcUbt6Y1tuybm/JLMuwRnknFhTefC9ok6
	MsDTebqKUsfSb8hvduaSefO/vb4aIPPYwqpCeFnDGBvRDFBNvqIeO9k5YJhPgStDQNvXm0
	4b/i0w9TVWeVfH8WfaPKUQ3znFUhR2RHobihJBYzSu49D7zrel1QfH0VO3uvTDGvb1gU4t
	+vpyGQSNMMvWUMQbAXp+td56hdnWNsEIZZXVdjtiP1BUwcVNIHCo1zGYfoed2Q==
Authentication-Results: mail.delayed.space;
	auth=pass smtp.mailfrom=mroik@delayed.space
From: Mirko Faina <mroik@delayed.space>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] builtin/fetch.c: add the --skip option
Message-ID: <azaeO7AQudQj0uko@exploit>
References: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
 <xmqqpkuh76n9.fsf@gitster.g>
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
In-Reply-To: <xmqqpkuh76n9.fsf@gitster.g>
X-Spamd-Bar: --

On Thu, Dec 31, 2026 at 08:32:26AM -0800, Junio C Hamano wrote:
> Mirko Faina <mroik@delayed.space> writes:
> 
> > +`--skip=<ref>`::
> > +	When multiple remotes are fetched, the user can specify which ones to
> > +	skip with this option.
> > +	This option can be specified multiple times.
> 
> What would 'git fetch --all --skip=refs/heads/next' even mean?
> 
> If you are iterating over a list of <remote>s and marking a few as
> exceptions to be skipped, then it does not make any sense to call its
> value a <ref>.

You're right, the placeholder could've been named better.

> In any case, this new feature, the existing remote.<name>.skipFetchAll
> that inspired it, and the misfeature "--all" that caused them to be
> proposed to begin with, are severely misdesigned, I would have to say.
> Why not let people give a glob pattern or something that can be negated,
> e.g.,
> 
>  * 'git fetch --all' would be equivalent to 'git fetch --remotes=*'
> 
>  * 'git fetch --all --skip origin' would be equivalent to
>    'git fetch --remotes=* --remotes=!origin'
> 
> or something?  A remote whose name matches any one of the positive
> patterns and matches none of the negative patterns are fetched from.

This is a lot more flexible yes. I'll go with your suggestion.

> Anyway, a happy new year.  I'll be back online next week.

Happy new year to you too! I read from the last "What's cooking" that
you were going offline. On this note, what's the etiquette for patches?
Is it ok to send them and just let them sit in the inbox (this is what
I'd expect due to the asynchronous nature of email) or should I hold
off?

Thanks, and enjoy your time off!
