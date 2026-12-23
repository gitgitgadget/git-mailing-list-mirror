Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041765;
	b=lSmlbbDNxXUKHj6mVkKg9Mnab1kLxeGEKuGJRnHKr3+Mw4KaLZhzB2RmIRaZZG5+rHp3
	 bHjWvZfGwggSdUFr5ro6E6uE4LthpqgAPw/iv6DkflymbT3eOP5/x4QLLcZXDDpzZdUHd
	 Rwmp92CTgM2gAU0RCS4FLu9z7fIyP/CToDhKc8xqqWVULhEwwDk1SqUmf54pSc2jjlooF
	 sEscevtDeTySM5qIG4wQhOAMqhRMCGXPodeK7psqX2cponh7vvPdJU70mnXb93ld1TCyA
	 CB/WvT5Ng8U+Ol52t25uUBFzhdIrPIdxqHs1R5M4yVFdrtU8TA9HgjRiG/mhLi6auJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7KXAWoY56bR6wVN9F0MLcvyDNHMqVlcp+fKDzEhzRzw=;
	b=5dTp4/UK5ywB6aT6xilf+H2zejd4DeC3lyXeK7QGOoxDSZ/qJ9l7+GZUOuxtHau4Se6g
	 /z8rtS2apEOdcAs1iXDix6Ux57Vk3AfjwerfCE995saGhRO7QMB9sthRn7x4UR9vvwbii
	 j8uTJP3CtWizjykMiCnXiRMxoHSk7qqdst3c/BkaA5HqMuLQ0kHUmXXPEFz4smSYj6FIw
	 UtoifhpgHXkVSR+m+9H6Fd5OI30l0PpZbkjuk2LQSRg4oEHaUoMqYhNfegTa0j07OJ2Cp
	 4ylCL4ED0/b3CHyBKDIvVvgOpkr7h1Ibes8Fs3CDirpHjhre1RziKetaD0VaJIlqbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaspermayone.com;
	spf=pass smtp.mailfrom=singlefeather.com;
	dkim=pass header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=Z2XxQvR8;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A72D606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A72D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaspermayone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=singlefeather.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=Z2XxQvR8
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608e3fb864so21730811cf.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jaspermayone.com; s=google; t=1798041764; x=1798646564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KXAWoY56bR6wVN9F0MLcvyDNHMqVlcp+fKDzEhzRzw=;
        b=Z2XxQvR8jcFZHPfTHeLIvn9Zl94MGPu8o/NX7fQ1U6yfnT/VW5KDy4DgvbhkunVm5V
         g/aLvpWWNs8JeaHpKkK/UxkDiFnJaGzHXfldmyWH7bjkulSZi60eq99+BmcnuKEyND6b
         nxI2mIJn+MUR4xOqOQ95LeffpNsaKFED5+xMxLpDGnOyEFgFuWnKMqNDqgnRwwNwnsLC
         7xemmA+PFqpkx5XqdEImtjo5XnPU2JZaqXOqUdMv8TGPnd7fLKir7G2gzA4Ez6fygFtZ
         kYrXTKULeYbAYdFIXpXlLztqL1Ew7xNd3gMP9zTEOJYUzqLcZu6b8kPlr4gE4r43UuYR
         CP2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041764; x=1798646564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KXAWoY56bR6wVN9F0MLcvyDNHMqVlcp+fKDzEhzRzw=;
        b=VCZNQWQg2Npcb9438o8pfAMIBFI80aSw8XkpB6012HVLDY+UK+Yqs61F6f2lZOz7JB
         v0xvOqqAvJjDUwDO78+VHrl72C+63YDE7Yw9yyILPrYwKplUZlN8bf0SaHAPewjj6KDG
         0P/nM8DSOpXgAwlgsMxUbc8LqK1hHDA7AlvDYXjn9yG9HrlMsZ4cw87OU8/63ak0Zk+0
         t8w6dKxOOi1DXIDhXmHfZGu1KQdhwI10JYRo3GEWRPIRe4OMCmEElFeMz6yvKUGzkYlA
         sRRWFBnjM2FCiNU0NATtw0mBW9AIXrVPfspNWg5+8Pbk2llvMs3wwDBrDMfYYUZasJqJ
         PnmA==
X-Gm-Message-State: AB4q+uHLDCrjuVgRASptdUuk9ew9e6TdzWlq5R4eKF4MrcrXW4VO/fBk
	gtGAOvf5j2Xohll2Z2UqKIjK0rg3TajBuJwOKRCRA39XpPI9HpJtY6COPkBcfc968PhBU1q35Ra
	NilpV8GeHsWZJ2bfMxpqscZHVYkV98I46uVaNjsq6xxzBoq4onqVZSm2Jan5T+dUBOw9oEbmiLJ
	7R2pM8YHnV81WpogPWoJNAwHr4jqhbYM12XouF69VWwTLFwtPM6DMlKQwEhAR++aptLA==
X-Gm-Gg: AZFdTZdM2wAo5y8/Mj4a1mZk3C6V5PP2dyt43fcQsocC7gE59E4SQ5xGoalRRrUv6Up
	oWaSXVaA4VByEMYa42CdI+9aDUbA7hTDz65KktJdxRnu+xkqwLSCYAmiwVwKHvcdTaoQfYSpQKL
	lTuU0Rqe5wBULAG+ewq7HHdieKSEjIenMoJgqSYIxJT4vC0UJlbOwye7vFh9b9MH1XCw5cy2EUY
	Dv5IUR4Mzo7CrSVpH85+HAgO1aP939R5GJVtpF0FbaP+PkRK18fPLdjwxbZx13Zeq/dTanDh0y0
	+lbqjvbkwNLFrqkKZ0Za/qBWqPc4pd/eFQt1aRdvWkmg66v0xVXekG7zBjtLLTaaSxdloLjj1N6
	t/d504O5tBTaR4MHXjjf9/JvB9ikyfvulk1rHxlty+VwBvhuzSEUn3JGIV2pUoPAuvtjJorX8Mu
	A5EtADOLNkuH3K7xP/+lkAfR618v64bC2KfeWS5bVVTiKdTDWWYjs4QmX1cHgDMEQW+vPWijL+J
	MPByUv4AeJMXt4tsLfaLyBmJbwAPRRm71qb5ypbXFMFH+hY5sSyww/THW3L5XQgWCJ56Ct/FqU3
	tyjtJL1u0Cpy9R5J0wdI9BGQTxFcoa2b2aYJX1o8fqlXUpqDL2BM2eHMEJrZWN+mWjtgZvvkijR
	ELe/ErmAhd1dsiMTATalveQB4KsIYpmAw2BzK1iyYr91r2bUQP2Paoovo+PnnVgTC36VMK1HBWp
	1CLo+Hsf2wBSEY6lyYSpWghWjDQ40AzTQrKOkQeRyO2SaqllnLicF6/EAZeZrLLMLhVlo1omdwh
	yRWzJ736zUSpn6hyhkh/a3Unrd4w/Beg8Oo97ySzzEJPsB/NnxnHFHS553bUGKkKQmqd7pvYgn7
	mPUgzzEfiZynj7frcgYnpqYO2Hs8yhRw
X-Received: by 2002:ac8:5fd5:0:b0:560:8740:3985 with SMTP id d75a77b69052e-5608f4b920fmr98944051cf.77.1798041764440;
        Wed, 23 Dec 2026 08:02:44 -0800 (PST)
Received: from remus.wildebeest-stargazer.ts.net ([2606:1440:221:a602:20b2:5b36:4ac0:b8b0])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm122770811cf.27.2026.12.23.08.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:02:44 -0800 (PST)
From: Jasper Mayone <me@jaspermayone.com>
To: haraldnordgren@gmail.com
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	kristofferhaugsbakk@fastmail.com,
	ben.knoble@gmail.com,
	phillip.wood123@gmail.com,
	taahol@utu.fi,
	Jasper Mayone <me@jaspermayone.com>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees of merged branches
Date: Wed, 23 Dec 2026 11:02:41 -0500
Message-ID: <20261223160241.87169-1-me@jaspermayone.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221142443.73517-1-haraldnordgren@gmail.com>
References: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com> <xmqqa4lzdn8k.fsf@gitster.g> <20261221142443.73517-1-haraldnordgren@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 02:24:43PM +0000, Harald Nordgren wrote:
> Removing one pair is the reverse of that, and keeps both if the branch
> is not merged:
>
>     git worktree remove --delete-branch ../topic
>
> Removing all pairs whose branch has landed:
>
>     git worktree remove --delete-merged origin
>     git worktree remove --delete-integrated origin

I keep one worktree for every PR I have open, so this is the cleanup I
would run every week, and this shape works for me. Making and removing
the pair with the same command is also easier to explain than having
it split across "git worktree" and "git branch".

One thing from my own repos that might matter here. In my biggest one,
64 of 66 branches have no upstream configured, and --delete-merged
skips a branch without one, so neither option finds anything there.
Would <upstream> only match branches whose configured upstream fits
the pattern, like it does for "git branch" now? If so, it might be
worth saying in the docs, since worktree branches are often made
without tracking.

Also, I did test v12 8/8 on Dec 9, but my reply ended up outside this
thread because of a bad In-Reply-To on my side, sorry about that [1].
Short version: no warnings, t3200, t2403 and t3203 pass, and on a repo
with 19 worktrees the dry run listed the right 6, two of which a real
run would keep because they had untracked files. Happy to test the
"git worktree remove" version the same way when it is ready.

[1] https://lore.kernel.org/git/20261209174729.56732-1-me@jaspermayone.com/
