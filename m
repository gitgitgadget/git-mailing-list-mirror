Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850933;
	b=rbdMrYq9bqW48rW9F09/pItE62Oe6CTy6yyQIIS4WsMjeyjZEplnZRg+QuOXe1I3ONsF
	 TjSq4sKMHmwE1/GCb6v6Cp95cOw2Wdg/m6viV6bxzwehA8fe6Xm3y93q4TzjriMt21JyY
	 4c5PeVNsie+lawH3O816T4LkNvyPk5ah/A7oKFzna7xlLDhM2JgSxxeVdLCTh+K6NjxGD
	 hi4wC05MXFJqunkhZI1rDVEapl3YnjjO5f/uZpGAH9eDmwBCr15ANSkI85pWBbnaDknOC
	 xkGjnIaO5+dLnEk2yptfsdpR94eHvOP+RAqWz3iSp+gOxnJxabe4xzgECMAWqKp/HdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tYV7uGCyHK1tx5tYHkxvo60Xe+nqkTj2Y9QYzQoel4E=;
	b=t2464ZtVTxfy/yQIrWmAlzrYWEkpJCMg3hM9TazIHYtfHxV6OCppgFRMzasbHBQZxTM7
	 IfS2VIFBGBEqyyRBrfZRN4LJCfGh/JOSWRlDjuUUPGkbnSmR9UzmYFHEdGTkZs7Oy4KzE
	 ZeMq2LRAxJPsvEfsuXCXbRT6dYLt1X4+AISyw4JThcvpxJa52KW3S/AJrOLRyd3bNMLA0
	 VsamlLa8bmoWcGhOJdny4aYTHLqEr6HA8EYdpwIkoETbthGTXx/ri4fR3DsUOcnRekvzY
	 uZYExutJaikHZRkV86bT2Ht5jQSPQu3fqRPpY7AK2ZoXnKcLnkqg/t2zA7Wxn96t6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxmdgWVj;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C810C606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C810C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxmdgWVj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59a1620ef2so270149366b.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850931; x=1798455731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYV7uGCyHK1tx5tYHkxvo60Xe+nqkTj2Y9QYzQoel4E=;
        b=gxmdgWVj/d9rk3eTuuWt+91r/88J/MWxHf3KVV62N0pmZd1iCZgqLsONQhrYjsGqFj
         miiJMOrBNKqPmKMCj59q5ED3oOKDbjJRpnxMkR6bMYojTDT9KuBEX/W78N4mQn8Pjpwh
         lJZNn0gniT8IRTtL8YmFwLbhZ8YJQBTMwq5H7aKfzjYDF0JIyKAoLBHdLZm2TYlRJRbe
         UBk7tcVSVVnRmNtpUWuUDwLAJTHaN4x3Doktfq7a/MXCxwMFwfZ1NCw0MzMmj5aew2h2
         dLLl4HZf+UqzKbGxgPv7Jc3oKzVcA9DDWczEsiQV84chH5DM9Eu1AwSiH5x+n/AG6D2x
         y7oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850931; x=1798455731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYV7uGCyHK1tx5tYHkxvo60Xe+nqkTj2Y9QYzQoel4E=;
        b=mUaBrswW09U5OjUUbwD77sYNShCgadleIXK3XhKLAWh0aGsFhF8fBVp2EyIksMbOaX
         H/7T2yWiCKuNlxO134sB5PYFXRZBsT5ItJcYujhMXVUJV9ejQ7wgfslSNqrD37lRqoM9
         pp3veMfUJUsmdmhZaDIrfU68tL9pcZolNM1o22j9WPvfR4zQ398vMKTBRTCQyXY9xDzd
         w/+o7jIkey4ZMol9z7Rs3elMsnxlwMip1GhUPFZDNvaXeCjOa1kSvitrQ9gV6oo05uFR
         8+bRDhF2nNO+EJZ6IxDaldVVYTfOOmGdIcQ1Jr5FdvfAdf8RGQfbuNt2JL+1iwJ4DfqY
         n9uA==
X-Forwarded-Encrypted: i=1; AL+hErEN4s25hCDkDtPgbH4h6CRm9z5M0jAUTyo1Ldg29bZVA7DB/E1uCWyFIByyxK8sMMjkEtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1fzKL0VyB8F2XdbnfVsEoA7zy6ahCMGVvhRAvJW7bcE+toOKR
	flRxiOsQSDRx5V/8NtpW0wVCSV71bemuiAFV6eGq5/sYeXT5H2unR9mvZzufcg==
X-Gm-Gg: AZFdTZcXoMGL/i2FcLb3rGwjhNsIZfbwrO2+3zpYzJvlJdZxoHoPPJoSVeMcnYRxciP
	hERiB7JmT/T+0JzKTQ1xGPrznU32H4IEZnB9OXux5ZMnUpPVwWiWupCOS8AtS96HSAWUpRgW6D/
	N4ZFjL0K8RezAJdcV5NMPbN59iqBa//rI4Jp9PQU5WQe0ULGCl/4BC7xvWPS78uv6oCsv7918uA
	Cc2HzLGPUgIGJ2htUHIwyJq/zCU1T+QjS5rRYTbs6iLpq3knfhi5zRs2g9sbH2vTgfZIDJTkQd1
	CZ6gPCWtSkfxUH1EmR8t+kE3OYtYnEKI64ynyYEkv7h5MHVhTfoJD8r9qVH7g3M+DHx6x2b6RVw
	3tuXYai+IoUyR/X+KI0gGC2iBemLmActZ6k6AFMk0q5dk93X8G1gLYMS2KJ61lWCB2yedkhaysg
	pkepbhwZQJPseQU2mwjV3Y4BNhunFI8JJHefHYOynFROotsIyYo2QIZR9dz7qY+3qxFVc7t/AU5
	ziOusDYRfFigmpX3Eo+AMpozj3kjsIk7zlz53jF4r/3PHpP3tISTnUbjTW+P/cw3Kyjwwe68ZMr
	XtoH8sAJhl/UoSxPxrt3sX2lIXKGFxxbrl8OjyH5coDKeu1UEWMqrp4ckkiqqZMs8xgqbSu5OKG
	QqBCK0bP5EXP9AkbnIyT1pRs=
X-Received: by 2002:a17:907:7ba8:b0:c40:b59:f with SMTP id a640c23a62f3a-c599c79d0f3mr433368666b.47.1797850930610;
        Mon, 21 Dec 2026 03:02:10 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm161683266b.47.2026.12.21.03.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:02:10 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Phillip Wood <phillip.wood123@gmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Matt Hunter <m@lfurio.us>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Subject: Re: [PATCH v17 5/7] fetch: add remote.<name>.fetchUpstreams
Date: Mon, 21 Dec 2026 12:02:08 +0100
Message-ID: <20261221110208.53141-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqq1p7bwo05.fsf@gitster.g>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com> <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com> <a2369c2c56e95d62602bd7d2a17f35c85491f8c9.1796046376.git.gitgitgadget@gmail.com> <xmqq1p7bwo05.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> Unlike remote_find_tracking() in [PATCH 3/7], tracking_for_push_dest()
> does not check refname_matches_negative_refspec_item(refname,
> &remote->fetch) after falling back to '&remote->refmap'.  Doesn't it
> cause remote branches that are unwanted may be fetched?

Nothing more is fetched, the lookup only names the ref. But @{push}
then points at the remote-tracking ref of a branch that a negative
refspec excludes. A push does not update that ref, so it is missing or
stale. We can check the negative refspecs there too.

> There is also a more serious gap nearby in remote.c.  remote_tracking(),
> used by apply_cas_tracking(), reads only remote->fetch and not refmap.
> [...]
> Likewise, builtin/branch.c:branch_pushes_to_upstream() maps the push
> destination only through remote->fetch and not remote->refmap.

I can reproduce both. On a remote added with --limited-fetch, "git push
--force-with-lease" is rejected with "stale info" although the
remote-tracking branch is current, and "git branch --delete-merged"
would delete a branch that pushes to its own upstream. We can make both
use the same lookup as @{push}.
