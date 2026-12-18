Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614750;
	b=dNTdvYSV5ZqBqqsBNuZIfwT3FsD3Mk/DCI1IrnXkEmC+PagAgEmb6XYVLkzDRF5kG7Hw
	 DyqkLk0+gPfT6eGYkeK+ESbmx/Nql/6aojBB95WqHxPVx5F6WMH9HHAnfzgFRIgGaeyv4
	 8sacfpbcylt3nuTKRUjLt3zmfi4sxpBoBX5M0uFIsrJ33q0u7OiF5kKCiWJA8exkv8At+
	 0GoNuofxgLe3k/i0l89AXucZXlVlPkamMMJTmmBwjBYhWiOKY6k0ggfBLj68822ArgHjf
	 LQyQHxq41+IL0v+N6mc69kJwb+vjPIN3KxnhX0qEURNzprs9IpQCq1iDFmtMtaRvgmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614750;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=dDzuTmHy80pKdesvRqoVt2mm0ACk3sC6Hzp3GhgCMLY=;
	b=yewMUj62BdGRzPG7IE0PwDllAA2VU9QSx6g5dPHfZXptl3+sa52Lq83tUUccVWkuSDgz
	 /GmSWAtGd+C0S9+AR1eQqJuF9h9kBvMEtPPNX81l+cjEE0TShktvOFL4k32UT4jfAIJMw
	 L0uBQWBBvyrpw/alKBvPshfp/6skDZ663NOQhGvT3Fdzc4XypnumAND8ufQbwrmMMn6Q3
	 RyVBgsI0lV3g+Iwc1pV4YQoIcPQovb6Av88yKy5ZIiIDuW+lVj7zrpfj+wt2AGOSH/hZY
	 eTyZaejA2dV/Cy5qkb+u0hT+ISZM3OyMRoOle0JgZQqoI3VLv4IBqKPFbXX+UjdYPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nAB9NEje;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CBC606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CBC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nAB9NEje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797614736; x=1797873936;
	bh=dDzuTmHy80pKdesvRqoVt2mm0ACk3sC6Hzp3GhgCMLY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nAB9NEjedAIpz7tQJf8fFPONYAN9rYfXQZYPfIxun2S9vCQJsgBNWh3yAFw1POWpB
	 BbodYHp79aLd5Z6zcsruBs5yDb2Gav3pjzBlCE8wCWKN3c2tDonozIrIiP9mLYH/w4
	 ixyAIEvkjrhUEOhDKAuemxscjSpRHhkeW3eLI6Bix3ryr63npaSMAm0h9NbFGfkcjw
	 MootrVvx7TkXSzZndtLrDJTKYxeASh+U24rMBQa5kXO9VioMdg8RHpCftWvIGuVvZT
	 PVVyjvnLe9VZa1LdVSS8zvYr58odSIU5d9W1RnyvfC0IPfXx7epcQHyNPZEPVII5R5
	 v53V1NHlj2Xhg==
Date: Fri, 18 Dec 2026 17:25:28 +0000
To: Junio C Hamano <gitster@pobox.com>
From: ygm <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>
Subject: Re: [PATCH] credential-cache: do not return expired credentials
Message-ID: <2j_1Ic6m08MFJn5FbrxrnH7Ky7sN0N6obz_ETQZ2RMaIaRVHZGcUEOj6uaVCvHGkno5miguP5NerYQ3YWGBMz0VvzP6snPw1zh_uawUi1cE=@protonmail.com>
In-Reply-To: <xmqqh5gcttfe.fsf@gitster.g>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com> <xmqqh5gcttfe.fsf@gitster.g>
Feedback-ID: 177953386:user:proton
X-Pm-Message-ID: 4afa45de647b029f64fa852c210f07238f1ae9a1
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

Junio C Hamano <gitster@pobox.com> writes:

>> git-credential-cache keeps credentials in memory for a limited window
>> and relies on the daemon to forget them once that window passes. Each
>
> The above can be read as if we have a window of a limited number of
> slots and as newly used ones are added the old ones are retired
> automatically, but if that is the case, phrasing like "window with a
> limited number of slots" would make it clear.  Or are you saying that
> each item is remembered "for a limited time duration" and the daemon is
> expected to forget it once the time window closes?
>
> Can we make it more clear what "window" "passing" mechanism this talks
> about?

Yes, by "window" I meant a window of time, since each entry is remembered
for --timeout seconds after it is stored, and the daemon is expected to
forget it once that time has passed. I'll reword it in v2 as:

    git-credential-cache keeps each credential in memory for a limited
    window of time and relies on the daemon to forget it once that time
    has passed.

> Hmph, it somehow feels wasteful when we notice there is such a clock
> discrepanthy that comes from hibernation, we just passibly skip these
> stale entries we found, without expiring all of them for real.  After
> this loop in lookup_credential() runs, those skipped entries whose
> expiration timestamp is in the past are still kept in entries[] array,
> instead of getting removed, right?

Right. They stay in entries[] until the next iteration of
serve_cache_loop(), where check_expirations() removes them, as you
worked out further down. I'll mention that in the commit message too.

>>     gitster@pobox.com
>
> Hmph, I have nothing to do this patch ;-).

Sorry about that! git-contacts suggested you and M Hickford, and I
split the Cc: line in the PR description, so your address ended up in
the notes instead of in the Cc: header.

Thanks for the review. I'll send a v2 with the reworded commit message.

