Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410313;
	b=lhODm/TzyiMvlkEJkpif/jDfp0iw2blZmQxWj6g1JSy36Eduobhf4XIQEbcy2m/nKaWo
	 EGMgF9V22NVJbQhGU0tnFYjsHFuq5BX5ItUmTqBC8xPI+z1QOULEJZ/NQjjUWy4iAHe/p
	 CywNGvncEnBL79eJNtd1+IlK+K4altyFS76xAXhkZirInYcvEjypLW1/LUt/EJsP81+I3
	 4y2cLp7NRWo39LAZkLy2Gdq2hDN+E5V60Sqw1lRVzQ1z9s9Tsvwf0SAeg9opv8egvR9vx
	 fpwgDo1gSx0D7JiapRTvIwJCpI2Pb6qX37Dp2rdD6pb/oGA3CGMtkQxN4Kig7XZu1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XskMWNwvqlN2QFSpq3ocTwFkTujbVvK/PWXAPZUmRxE=;
	b=d1ba3SPa42IjkfpFMoSqRb8XZLa27nq0I6KEtKH7K+6Z3LgUq2OIL2BK9LUzde+zly3z
	 79SDuxkK+turdaZaWCsGz5hM+b+lnjpgld6CydUpvU5u3C/PuFZf2U1Z4CVb9c/jovcff
	 QmDARdtEiX32l8jTxcHZmrQCjjwS30XO0Q9cNw97yYHQHiQaT33o1FXsZl1DqCGJdniJS
	 q/lKBYX3QhzByJ5ebj1cp0GlaMfCTPlXW07MvyY7ErXKG3W2CmCmeKM92qOwlG4eTSlUk
	 rRJ/b8JJ9VXqoE60s42+S6PYg+DQbqMsKI9UDuuuqpJms0TOaqwrrmDh8bc+MN4Sd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsBJWC7D;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0F8606A31F
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 22:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsBJWC7D
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59f95a796eso541997566b.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 14:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410311; x=1799015111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XskMWNwvqlN2QFSpq3ocTwFkTujbVvK/PWXAPZUmRxE=;
        b=zsBJWC7D1vDkc8IsytaSukqDZB9hZRkTwPmzRevasjV/MiuwCpwUih4vSzepbEZmAU
         UwbINj33V3+EjtoFvm4H+g4VfKVRK443nOtstMyrZSFHDLslnelTmMSFnbgaMt1rg4wZ
         TLf2xIstL6eZNrPGjOpzdP+FLm5FxW/+AnBdNIhBqRYjM3rwz9wV+ZuWclrY7isT/Ger
         3QJqI9qYRApS+o5DE4/iD5eWvivAHwjkv6D6y8wOjiy6lgQI6zYndEk/gMj5LWIJ0Nuq
         oslZFx2RX4PK5z2Kx7TbsmBzgQp2+atR0aRrBllHz7cA5tLh1D8lxCyWziaOuof4L6pJ
         JzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410311; x=1799015111;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XskMWNwvqlN2QFSpq3ocTwFkTujbVvK/PWXAPZUmRxE=;
        b=g6n2ZKeJCwboP/ZfCP8/7nfqJqj9eScPu15ZSqqeuOBrxHhJEu1+XwGVe5rlVJMIGK
         t00GrPCsQEReuqEgoLkil+KG+Kn9ya7iklVvjcCmxzGY/fKuePz/n70oMEjt7paV9zcx
         919cKlhO7DFxs/tZLHooFj2d8sZWxIqGDegK3W/1kp/Okf6wSmkmehNRZ7apIMZmTsDL
         v3mq181mU1uho8B5Uc3/F5qK8xYXEecxMme+Y5bXqPGUy6AuS88xq2jk3/iyZFAGedGD
         BPkFm+laJeD7w+Lc6++1PU+/aHAcJZHAf7+ek4UTINOeNgca4Jh3msZRmUHyIskzB2QN
         aq7w==
X-Forwarded-Encrypted: i=1; AL+hErFkaoVkiGTHZr1KqE7nN/kbRLE7xX8kUQfzHOm+nSYRe2PPDQBllI9S2WPOs4uVtVgvAQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuPeMZ72BdaPCCATCsrGSbI0WcNvLQ4OdaI0TIznz4HmHhd/SP
	q4Rsk3jpkHrZZTkb2grb5FT+H3oGFfzi6dwDEAKZ+C6g1rnlNNKmNZ8X
X-Gm-Gg: AZFdTZeqhMsgV0xqvX78GA6tyyxgTjiWo+LtqJM/BQ9Z8UseGwpTY3azUNThPQodCMb
	l+foM0uRO4/aj/LzoJWoJUUcT0qY5zPpHfk8df7H36jjMYNXjbbY/RhqKuO5ZhNqyBuP5pIaQl2
	tp4ruOgFDUNKJYms82jqkzp7v0VkSwYxBSDQEWjSh8OSZCZ1Q0FmndV3a1m9iHg21kJBpmOtYZ2
	zQt9ig3xXxSIVIzSHaIk+w7GEK620kfNXnXS2AYzRieIkdF36F7owOHbpVt9l5nmamP4sMS9QUz
	62tcnbkdsKdtkYieOeN4HrvJwPVxFEmuqF39BmvEh1ZaMLiNB2RwQkmyfsqtrRbreC+xNlsN0Mn
	/4D8BNPvC2VykQWwppiPLehBBq4n3FKBXwz3d5hHs9rAV8jWH+FgDq3lJ1GUOpXBvjQJPraLrvU
	aL7nOldqVc8nl8TqYRlELReG121/D+uWqBHx8DOYajbqKOBJEa9a8tlL8TCulFdiIyNKueHoCAc
	ZeyPLswPKaV4dMhAjtMPE3ZBuWxCzM/cbCYIIbHVT8XIvF2zgSQ12QiU2a/B2OSbh9aWp726jaP
	p/CCn9tQ9F1XYfwtCpokoBjpYybinvsmDESiPD6ebjNC9F18MWgqqcsvPyYlQO76JXc3uYpXUxa
	JiTnOwv9FatY5lRNLoZNUExMOFsJ7rq48RTrhpf0n63+c
X-Received: by 2002:a17:907:86a1:b0:c44:9a32:b27 with SMTP id a640c23a62f3a-c59ea812d1amr1122977566b.25.1798410310766;
        Sun, 27 Dec 2026 14:25:10 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm711593066b.27.2026.12.27.14.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:25:10 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 2/7] status: say when the push branch was rebased cleanly
Date: Sun, 27 Dec 2026 23:25:08 +0100
Message-ID: <20261227222508.23282-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <dff58c24-7c86-4c81-a15a-4265007dc410@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com> <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com> <20261227161115.24235-1-haraldnordgren@gmail.com> <dff58c24-7c86-4c81-a15a-4265007dc410@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, but we should also be suggesting a force push when the local
> branch has been rewriten, or there were conflicts when rebasing, so I
> don't think tying the advice to a clean rebase is a good idea.

Agreed. With the reflog check the hint covers any rewrite and no longer
depends on a clean rebase.

> If we wanted to detect a clean rebase, I think we could use range-diff,
> but as I said above I don't think it is helpful to do so.

I would still like status to tell a clean rebase apart. After a clean
rebase there are no changes of my own to push, only a new base, and
after an amend there are. Without the wording both read "1 and 1 not in
'upstream/main'". We can make the check as strict as range-diff, so
that the commits have to match one by one, in the same order, with the
same changes, messages and authors.

> No, it uses the value of the remote tracking ref when push is run which
> may, or may not, be the same as C. An unqualified "--force-with-lease"
> does not prevent remote changes being overwritten.

Good point, I can fix that. The hint can spell out
--force-with-lease=<remote-ref>:C as you suggest.

> So long as there is a formulation of "git pull" that does the same as
> the rebase command that's fine. However, in a triangular workflow, if
> there are remote changes and the local branch has been rewritten then
> "git pull" is likely to create a mess; so I'm not sure we're doing users
> any favors by suggesting it. I that case I don't think there is an easy
> alternative to inspecting the changes and rebasing manually.

I had that wrong. For a diverged branch, status only suggests "git pull"
against the upstream. For a push branch that is not the upstream it
prints the counts with no hint, and that can stay.


Harald
