Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796488334;
	b=SHOZB7eZJ+2SH5a6cbdcP4RfoA8peF2iag87isGiXntFEK4Igf4I1azltJjDppNUgNV9
	 KGti7iDmXglL2jANbTJIMdYLqYvCKF024DLeYw377PC23ic/ihkKxHE4Q/4145FYSLHlr
	 UtA2SQhh1XCyn3Usc/fkfwbqevGAVNUvydvpoI9QvsdpEPR56BT1q6Od1E4f7Zi0dmk3t
	 ZxeKWXsVG3Kl8ksWdie63QcujqbMrC2/WKPdSHOZeD4aia4UNA7dpwsNyU7996Q4OAh4+
	 noDEIZh33Wlhe4swaTndoDz/Hh+o4r0VmFKHssbJFzD5+ioRa6Tq5xczrpPvsjf3vtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BXG9zbyL0cOW4gWz5GT7atGP6TecT4hOlqmqdfGkBVU=;
	b=qGWX70VZg8fVzfm2m/niUw+NttD/wcjBvIPO5mc5UzLQ4G0tWyxAkZWK6e5jDy2pas5f
	 EP49sH6Bt4i6C/07bhTdRgdsUbFGe8kOjHJ3iUk8xge2+5l7GVUgoP74TjzlK2C7RpASh
	 tCkumt7ouHWGHAJNpBgR8HivMxqWiTM/LX7PvcNWnUOm8roEJr9ajYm1ausA9wX5C9b2l
	 huSH8DwOoRe4NMuFegrUoKd2C6Q2vPrcerXtr/t6En5Od/Qqb8oDqtQ6KZiEOJMaYDtir
	 1+2Y54M2MDzfo2a1oZsj1+PE2IqQ+RdgzEUnNTr05KjlGjJyOMmkSyIfTM1/DIgGFIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpa5otEh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F9B606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 16:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpa5otEh
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so1956803a12.2
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 08:32:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796488332; cv=none;
        d=google.com; s=arc-20260327;
        b=IrY3+CHBA01X17QBndKuc7IcwpCiGOAwKDRuqKkYIYjM/7f+1UYAjkBN/hxgcTUk4Z
         0oGx8YrO+YHBHWnZZ9KQmu6Zl/WtRLXlaC2Dhq3J1j61bOO4HXRublELX61RFFHNyLey
         6tRb48x+Edf5VjcW3TW/yXkwDumbLevNhwQtxcj3oFPlOLip0gWm8H4wBHQ3eMFTcphC
         /eZKQzI4WNXrnqlJIv4uTafFTq8eL9jrk6ukH9o1UoDIa7BjwFZAkg6HZFSaTDEiwDbx
         SyHRIQIu+5fZcebsFbJqOKqQAadxpiln8EGvBEq50JnOTdHNPO3A5yiZiWDz3W5L7UTE
         sAEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=BXG9zbyL0cOW4gWz5GT7atGP6TecT4hOlqmqdfGkBVU=;
        fh=TbTnTnw6HRxwkPvzlWWnNQoUYWzIxHA5yn5xbgWBKR0=;
        b=RwZUEE7aznE+EAhVcaGie8JHZuVQM7qe3Fpjc786MyDAG7l7v/AvsuifvSNcq2dJJs
         gtyw+aut8WAQYMiLz7TUD3fVQ03M3FZ9faQzi6VoIXKG8/tttFywH2hJaTFOnJrXhuRI
         ytM4SldAEPWph8I1r+EazjP7mBRKp2iQxpWwXHH+Bh7yWDhfrHifuDaDAX7Xrz0z/OzM
         cVWo4HLk11k39qr5vzgXrYzBZsqNbndHiDXL567cu/fZ5qZ1ik4V2GUiI1L582UPHVcw
         RkZaZ0QEoq9UiZR2LmigM9VEIwleDqIgP70ikte4+JM8sdv58EhdCKNpH6kGXgnlD9OM
         P1Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488332; x=1797093132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BXG9zbyL0cOW4gWz5GT7atGP6TecT4hOlqmqdfGkBVU=;
        b=Rpa5otEh+SlXthqirIK009D5S2Acj7LdOV8iQpmNe8Y8aPJn05dg5gDCJDTBmTY3ed
         suUMTBtrbl7N88/f56LkOOMhJl+YaPsaGX8mE+SEbq3X2GicF75aWGjnvtuO/9aMqQBk
         5nBf9lWWiV5iVqWXUdA81L7kmBbKJkR12h5n3xtQiS0AYtVZWQ4oyxuMSq2yDoOjecmV
         63DS3xHFMhF7HWscuQ7HqrnMSsS+50+34NFotSiu/gSm/i7pMYS94HXfhf3Z2Ll23IxN
         rQF75pO/lFxSm1KNWFjUWHdzgWm6FeSyFEIpWhGZvxP0Grsc5vSMmlkm2HJ90HW0czxZ
         NzRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488332; x=1797093132;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BXG9zbyL0cOW4gWz5GT7atGP6TecT4hOlqmqdfGkBVU=;
        b=pRUQNrGnDwOBfy5+8ZdzCNQ1fqwQj3tx2F6zRJRtLhfE7bS5ukVBcgYNohFfEmSirb
         b0SvXouTbWLzaJ1W6OhKkHmnUIRjmZ0fZt/5uLlsJDhlcR9U5DALUxPw5CMcE/PKlcOn
         BXeTe26aqa/fpDTDhf2tg+a3s07OoHd/iOFzJ+nH/QLAjo9xVybyPEfWvNhVFQJ4TPpc
         KiImWf5RdTv/Axn66Crl3ICOy02DdhHFAXxZkWQlIaTaHhARZ4DFHGXTCtIKD8sezlcW
         bGR5Mae8vveNaODHu9KGBrZmSHtKVixaG3pY+eBbGFWjiNDWNMgFGdz85BRnxUWNbdQp
         M9rA==
X-Gm-Message-State: AB4q+uEFpBXBq3m+UT3u9GzKL9XMTjCiyb5WA22lMpwczNjPFCGGsIQt
	wbjna0J+jXLSgPGjqWBZ+8iEWl6yS7UTteLPh4Ds4rhzhp9ip/LCE6VINe+vmlgxxYV5ln4PGLX
	oojru7iGeCbKHfZtKxk377FqyTolekYQ=
X-Gm-Gg: AZFdTZeG+BXTsWUb8V1fz1RtMtF4Wo2opyqLBXVYlmdeyYO29rnUwIkMEPGqvwpG08r
	mD4Gfa3yMnnthVuSWhJiW7ji3jk+kbhVe4y6IpkV+W0uNY8jARssUcs74N1LKBSlbMm5b1qhi2O
	EdaV5LuisUEODaAPS39HzJ115ZvTSLD6RQWG7zvH6iFvP+NcEim4s3mW/IvKzQORbRr7q0e09yi
	LS4l66z0u3pg6GZPb86yNjaCxpeqr4mSJPd7EXdrSdBZn7BNL0BcuwNmMNkCayRE2qIXTwYpFtW
	h4uA96jDfncMo+z9XThbSJTei6BDbsrggkrxh36V1QU8T+OJHVW/Fc7M7gBEUeOBvfcl0oNreRa
	ebEBaXaQQgTTyU/+tDZyJ3hYQvRhgGH8iDdQo76fZpt6MaO/OYjLMS5JLXWawJ8LzpYdJfQ==
X-Received: by 2002:a05:6402:c9f2:b0:6b7:d55:87d3 with SMTP id
 4fb4d7f45d1cf-6bcc1d20ab7mr2915698a12.36.1796488331977; Sat, 05 Dec 2026
 08:32:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 08:32:11 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 08:32:01 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 5 Dec 2026 08:31:51 -0800
In-Reply-To: <CALnO6CBiRa4JWCf1mox3qTjPJhUQb4FepdLhATMA0SPz4GsgmQ@mail.gmail.com>
References: <pull.2349.git.1796455144.gitgitgadget@gmail.com> <CALnO6CBiRa4JWCf1mox3qTjPJhUQb4FepdLhATMA0SPz4GsgmQ@mail.gmail.com>
From: Adam <admr0805@gmail.com>
Date: Sat, 5 Dec 2026 08:32:11 -0800
X-Gm-Features: Aa3M54rPlHP5-Naw5j3rCVScB622OBJsKljmdhpcaToBGf4ZmqQT4Q4nIzFLMhY
Message-ID: <CAFsvVTVVkmL4kM9CME0tgvw4hdozrzWSm7Y+14gfV5YtEq9NJg@mail.gmail.com>
Subject: Re: [PATCH 0/2] rm: revisiting --staged and --worktree
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Elijah Newren <newren@gmail.com>, =?UTF-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41jIER1eQ==?= <pclouds@gmail.com>, 
	Adam T via GitGitGadget <gitgitgadget@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:15 AM D. Ben Knoble <ben.knoble@gmail.com> wrote:
> (This must mean "git rm --worktree <submodule> attempts" based on
> [1/2]; better to be clear.)

That's what I meant, seems to be a formatting issue on my end (sorry
about that)

> Small comment on [2/2]: "--worktree-only" in the subject looks like an
> option which doesn't exist, even though it's really a hyphenated
> "--worktree" and "only". Maybe "relax worktree-only restrictions"
> avoids that confusion?

=F0=9F=91=8D

Adam
