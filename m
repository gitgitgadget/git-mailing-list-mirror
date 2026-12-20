Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798492;
	b=z20wHBsXfzMtlzgBtungAmOAR0ja2Epp4B6xLfUxs1zovbgng+M6D7+Xl65fXlxBZGcL
	 7loStB+5smhJgPAn3IwIncfuBNLiZs1txKFR42UupbE8HK10EYrioYh/7GOtwMRUcdWGX
	 T0X0GEPjaX0fSxxtuD4ZcZmTM8dG7j0nbNdPef7ZvqI7vtlGY9RtRmJiPlHFZYboZtBo5
	 x8k+ewPQlrvbqbKC5HUPYohO2iQ0nFsR3kAaSxRxeGOOjaO10ZmqFFdy6SSZPtc95LeL9
	 CEUgk1rD94I3O0rY+PKW9pxynx6cAf6rpcyioVV1NvO4OrxvEc0O8BO2m769iw0a4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798492;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=astNTsJ+p0YEMJrXAB/bGzAOs3HeJcpkVPgvdTSt1Hg=;
	b=WGRFD0mG4+att3xqVDCplkJKnvZ9mEBGruQXtrXWb4+RSSiIrh1hZC22Ye2lEfb4lUqY
	 AguWQK7h+XkU3w6HbzT6SB2Zvs9ghQpLDgHg6c686Lv6+QocUIBpNPsd5GKKJn5DzhUSl
	 ZwtSul0m2K6kjWqjWMhr/csVIXPcvHG2ETuUO4bKvkg6bWInhtOaudRREetCemo0TaRgQ
	 6RHHgKYYOJA73LVPUr6ZWs0+Ac/U05vOwLMiwMPI/6pA/uMAP9/CNyGtKtCxtFuUQ+HRm
	 DOq8odeWs5zzN6+xTA0WqxJOmRkH8iJ+qBaZCz6QFmNmU6Sfv3BbC3dMEKptA3fyZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DXzkUiu9;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504C7606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DXzkUiu9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797798489; x=1798057689;
	bh=astNTsJ+p0YEMJrXAB/bGzAOs3HeJcpkVPgvdTSt1Hg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DXzkUiu9cBQAV3WItqQFVXqlGVnoQxJMQRKQr3vWs/FY/l256GwbBOE5eZeHWwgTn
	 PAktHgZkK19MN+LbAfDrDrWQ83dXic0TcvyxCFxAcyR2LqSBvH/UKz1BF121/Gu7Z6
	 tn+o/JrOx2wqfTUQX5Uq3ODjHn4soLvuwz9k2OFhOKy9wKCvd9nBglqf0LQvLH6MvL
	 H47b6Teiup4iWFWx79jUg6iDz24D25u888Xi+JIXEPmrPHiMRfiXH5sXbhI92juhBr
	 1PlGF7bVvw8ZvtNFMagjNujBiEJHhVxJHcdT/8DJsmmK+MJY9r/r5u5AIyclQSYjrq
	 /pVJyjBJWL8OQ==
Date: Sun, 20 Dec 2026 20:28:05 +0000
To: Jeff King <peff@peff.net>
From: unlinkedbyte <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3] credential-cache: do not return expired credentials
Message-ID: <VZbmlyXP0ixQqYwEB6re7A8CIRJmLH_0b1HE9ZQ9NwkfpXiD-DDOy0jaVEvn_reiN0CxnHjLDWUjIey1IKlo_4VC4x4EwSbYJNxOFerr11g=@protonmail.com>
In-Reply-To: <20261220183146.GD2782574@coredump.intra.peff.net>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com> <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com> <20261220183146.GD2782574@coredump.intra.peff.net>
Feedback-ID: 177953386:user:proton
X-Pm-Message-ID: 60dbc3509884554ac41abb33dac9919e8b8f366a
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
Content-Transfer-Encoding: quoted-printable

Jeff King <peff@peff.net> writes:

> Interesting. I think this is an indication that poll() is the wrong
> alarm mechanism to use for our expirations (which are wall-clock based).
> But it is probably not worth the effort to try to have a separate timer.
> If we avoid returning an expired entry (as this patch does), the worst
> case is holding it in memory a little longer than expected across a
> suspend/resume.

Agreed! The memory side was on my mind too. I ran some tests over the
summer, when I first found this, and again before sending the patch
(with a 300-second --timeout and about 50 minutes of suspend, strace
showed the daemon still sitting in the same poll() after resume, so
the expired entries stayed in memory until that wait ran out or the
next request had been served).

When I reported it to the git-security list, I also mentioned that
the credentials are freed without being wiped first. That may not be
needed, but if you think it is worth it, I could look into it as a
separate hardening change.

> I think that will give the correct behavior, but my first impulse was:
> should we just check expirations before serving the credentials (after
> waking up)?

I had also thought about calling check_expirations(), but from
inside lookup_credential() instead. Since check_expirations() also
takes care of the daemon's own state, I was a bit wary of doing that,
so I decided to leave the cleanup to the main loop. We can go with
your version if you think it's better.

Thanks for taking a look!
