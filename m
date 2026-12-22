Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901265;
	b=Id9OrkvfBNMilMR/pXdT7vbVcMxGkOZDP/qOru1UYz/O1eYtSNJ/cCdmKoWZeXQd03Xr
	 h281lIwy3VeOMCiLA7/6F/ke5LdZ+3x/dw3NUa5zEXMf5sgpubBx+gDiOGMWgr0Romv+6
	 Y6Yd5U5IUl0zLcfQByO/lmLLlMz38JGnZMUWKlOiDc7NCwFUdXA2yQGOXToEummNxjd93
	 ohd3sJv4KTUCzCQWs4BaUapQUX9vba28RVQSgWrbfCzuiovVCkgjBoIpQVsk2M6rUXr+x
	 053P54H1Ae9OmCo5f+BHfHD+1V5HiBq6TncFax3eUxxwoIgwdx7L7KxLOVuOgOIT2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hjyPLTq9qyGPitl9VsZfWUAN1t0WruGQCo7rU/B9YWs=;
	b=QBJErGglX+Rrupt49KxN5tqXuNgtAr19euOeVbd1KmHQ3x89BdpNZkZZtoDsni9N9aJg
	 WsTfdzpUQSzQd7QlH4y7EZif2FSMyEYxGfMPbocouVQR5alqnLqKoQHo/i2LtPSs1ObXT
	 uPnr3qdzWVx14J6N0pdCeMs+f55BWfrTEnOkMcTgh99TsGbQjj3s2C2TBgensGQBjtjGp
	 8AMryEoputwqrvmxnaMtqVtwlBaWDpeAVRbvNL27tPEOjKpY+/z8yGPqRm5EH4XtOHrE2
	 cg8kL7e8ki5zd9OySThkf7xGKg5j3fO4y63Ds+Bhe+JD/8pNE/SGo0SmBPRg70odUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbVcUhDx;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC64606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC64606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbVcUhDx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso192985a12.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901254; x=1798506054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hjyPLTq9qyGPitl9VsZfWUAN1t0WruGQCo7rU/B9YWs=;
        b=UbVcUhDxu2J7bhFfWy4kWW8Jg6Px63kD0OfeWOHuod7IMIUN7EHAQQ+W4wpsNiXH8W
         gKLIitcmnMCBYQK0Gzv74m+QjxsvKKbPJk+haPOlXn3HkyiWsrMM3KtzXfwEesueFVRg
         Q9c1QPgU7vG6EVJs3hDHxmKgCEn3LEMltTxqNzWcGZP8MJiS24UJbPg+53ZApY6ezMXo
         kuy+mDKutpYUJO3KKZofC+LFRdF1GwdDUsBZngAVXChQA9ddgBvkGarz0vSBjy1E760V
         qVzQfhU2bb5b9LIce5R45L7vKLSU5G5bSgSCq0RNZ8UKHE4Cp4NdvoOyzYs6e8nDea+z
         FWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901254; x=1798506054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hjyPLTq9qyGPitl9VsZfWUAN1t0WruGQCo7rU/B9YWs=;
        b=Yslq1DGYzQx9kWn+aLmnPgCHbBFPzC4LMO300jc89fJYA/v1+oLVOQwj79K/XKL4mt
         G9ZK2Z25UDR2r7SGFz/k8BbYfSkqXHpE1J1fQnqwjuOMuq2BKbs/WzYMfbqv68tDGU1i
         j23bFMqeUbzSQyrk4TSs+FFsqG0LKdgyQkDXfZkZqTmSx+hUUyB1/4Q6APT6OedvvC/H
         NYNH5KPIYlfWbdQAyootSMFKSXVzisXUzp59uULCdjgtwu3kSU4gfGwBUb+Lrek+M65q
         OO4mArhGP4wFO3/zd+i8BAvn4ySHcrNnfEk/Col8icpuZ8lgZMntE1UyLIo2/0DA+lM9
         a4Hg==
X-Forwarded-Encrypted: i=1; AL+hErF2jNYFqhuTBkb8PkD61CJofDdM++6++BHf5xq6YAHElJc+32XB3IubVDDTzEFO7FVZlsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/kPSGyA9E2xkNvZdL5PEC3UCwTDUOgQ4The+t6YpCC0COey1c
	Ehzx9U50SduKAMHoQhGGy8B3vdCx/V4o9e8mAivWIyt3QOYUCHQ1no4r
X-Gm-Gg: AZFdTZfrPC+7gjdmhHbP231Xdwv8Kp6lu9lV+iVCuNKT/NpzC7XfgjQBcpcHlrOmx+U
	VRNa3xb0zxtLgCF//cuUhUmr9Urd2i35zFYlvLkQeuGZ4a4htMY2mRLpOQwgeWxRusEVyuX+4VI
	PemlTHhwxJrKhoXMEvucRJs4ctdLS1weijVF6INn2iT2kzzmegLdmZ0VU/0vvviHHE0QnOK66on
	rtTexZZxr46UF2/IpDnRABZO0Aa9B0lrt8VRcQ0V9qUka9pfzRyOZwKOK6bql+6KcDntcV8uxtT
	A+THinf1TuOU5S3iYphBbsjx1ea+/s/ErOPz7GylceR94ZQ+sXLhCskW+U9qYqjhzOEMX9Llq+f
	IIbSsScgEjY++LKU72s161F42/dTEu9k179c1OlfUQto0vGsXVychTOqtZmHMytDLt+pbrFO0zd
	RTrg+aG4DIuVVw9zE0gGEWuA3zRZpNVX6JX+ooB2faRw1niftkuL/TpIxKm9l0piGxlnPll9XBB
	/QkSRPxbqtdVKBhIYaIdJvBaUYiUi63xb5DkmqILmXgZYT3GFE76NhwuNr1RECx9R5MzrtyhOej
	KkuuWxpvDZEVaCjoY4mxgpsVPFMbUiK8F40E4HQgaJUMmSIg2M0Xj2/HraLMxmhRnbd2M9Taluj
	Q66MsmF5HCCPCcnW/cO3SZhJ46Uqf
X-Received: by 2002:a05:6402:c6d3:20b0:6d0:761e:1afe with SMTP id 4fb4d7f45d1cf-6d30083c757mr112914a12.41.1797901254218;
        Mon, 21 Dec 2026 17:00:54 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm161802a12.18.2026.12.21.17.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:00:53 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Jasper Mayone <me@jaspermayone.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees of merged branches
Date: Tue, 22 Dec 2026 02:00:51 +0100
Message-ID: <20261222010052.45184-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqfqvq8eyk.fsf@gitster.g>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com> <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com> <xmqqfqvq8eyk.fsf@gitster.g>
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

> However, when
> a linked worktree runs "git bisect start --no-checkout", HEAD stays
> attached to the original branch ('wt->head_ref' still equals 'refname')
> while BISECT_START records that branch.
> [...]
> Checking
> !branch_bisecting(refname) (or is_worktree_being_bisected() and
> is_worktree_being_rebased()) in removable_worktree() would handle that
> consistently.

Good point, I can fix that and add a test for it.

> If wt->path begins with "-", "git worktree remove -foobar" would not
> work.  Add "--" as necessary, perhaps.

wt->path is always an absolute path, so this cannot happen today, but I
can add "--" to be safe.

> If a user runs "git branch -d --remove-worktrees foo foo" with the same
> branch twice, 'worktrees' and branch_checked_out() stay cached across
> iterations, so the second iteration tries to remove the already-removed
> worktree and errors out.  I do not know if we care, or if it falls into
> the "if it hurts, don't do it" category.

That goes away together with --remove-worktrees. "git worktree remove
--delete-branch" takes a single worktree.


Harald
