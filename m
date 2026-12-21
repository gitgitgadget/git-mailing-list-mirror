Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863088;
	b=oxQ0uc4biSC//RUGgwohcjx7aUmXNfcxaCOB6Iv9BwnR34UuSZuFTRYcSxP119xxIDLY
	 aFqshSo45C7kF27caXNlUTGAyZnN3N6oP97eBQHWxwQC8Pq2iJoYf6udW/A9mqUHzSeQk
	 qvokZAPK0kpGAdSkjI4B6+gFd8100JS1uWASNXkRIB0g6rvvkHneoZYnZYl1Cjl7jC+Tm
	 9p0/TrAA3zz4OTg9rsmRCfh4j1++1n2iXjWKLLUiWNNHOTkaWloHt/ceJW+5ZPhMuQUiu
	 IspjIZBaiLd/a4fWSTUX3VV2dOcIHTpzxMUBCGS6EqNqp6/Kt2iGEN1mGQxQqAkKLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9QP1ObsbmHzMUqVGX8QUV1yY6kv3W5XGFusRpWDSNtA=;
	b=VG48X65H/pRmH6igCeOPS3lUyPI29LHlaDi9396NDJKi+FBjNWXmXmKbrwxX9/3m0PVe
	 ytH7nEt05ocnaAdRu1ZSLjPvmwfB1hVzEobbSI5of1i8OaZWeSYxFEuQ9/qWhANkWRr4Q
	 8j5fhmOSoWKAP0RGTNQ6GW1Q29X6/TBOxKKC9HawphMV6485EYpzqBjvpoxiTL7A6YOWt
	 7VvALBawBcmP2g907cbsBaZW5Hiay5kg501nSpJg+oB0IJhXJnLPRN8vhy+le3w4KeRuU
	 TRx0VnMXPBGtTYJvXxZxKffBSH/N1/HwiYryDzECZP9pVCnarUXOrjKv9mqnC2ewGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYFmcHYH;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4C9606A337
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 14:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4C9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYFmcHYH
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so6409563a12.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863087; x=1798467887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9QP1ObsbmHzMUqVGX8QUV1yY6kv3W5XGFusRpWDSNtA=;
        b=OYFmcHYH4XNARGF8tvQgoVIXvSQVSxDsKvvqPKSJbcK3eVizJv7dbDFn0JifylvsS9
         LGAdPBXGNvY6IF5HVcY9O/DqXzsWd/FtYAbHfnN0xvxfVLyvjAOMVIvz6GYDBJJvHYah
         8TJogXig1R8tcmGChmsL3US3sn2IefgLOykC7OjObybEt+9J/WWBw7vK4baz3Z0r1j7x
         SaR+6naSPUjKh6R7eoCvGmIgolLiBC4diKDTvLKsVIIKOq0xsNT45E0mq+R1qdnBmsrL
         zeT83ii3kQaP4WDKhDYOgKvyOL88gR5QxOdyHKqF6jJ6yhUJPNA3YhLmtFF1v00EeDwK
         apgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863087; x=1798467887;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9QP1ObsbmHzMUqVGX8QUV1yY6kv3W5XGFusRpWDSNtA=;
        b=vvK+5ivbmENYgcU6/j5hZKAC9PK2rwQ8epUZlxYxcVqobX+AzFwxJ9pnLZaIM+mk4d
         wWhduTniZGk2382hPFC0IZHgWFEst7psUeh2sBKiv/HDBfjQSFbw2Xd8BWK+xdv4rjg+
         GxQcjg1xM4KR3t/+4KNhLYwe0ZCAXpEdKA9YcYlCCEHUOYRx4JsPK1cc3847VVF9Edh6
         O09pv0Gu7dlbV7GZQ1mxzZmCQV456SHMlcJdGAmAAZZXVVv7Cg6q/Q/1TsuNMShXpbYG
         Td5WlPY/h3dUQf1s/pwI5eklQqDiDEklnv1Db+BvGo68nVkbSSwmdlj9ObQzBSpqT8m6
         GNyQ==
X-Forwarded-Encrypted: i=1; AL+hErHVLg0kQZjtuXHI35GlhhFarS8ybkshZxpNB/4Up+qPcfcmqPUyeiDnHdEoT103O6F91J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeOK0hnw/R0iYVQ1phsUQTUwt95XnjmrlGTcBy9H8wv3Yj6npe
	uRFveIP8ERPtxdvaUqwIiFkYZdhajzxSQcWtVGxTT5W0XOf1cBgBDy67
X-Gm-Gg: AZFdTZddbtf1Yqj5lZEn61FxMt7fBKva9aKBno5Xyn9taCtec/aE7q06bSssyePkKFK
	h0/7raHPJhh0QcKzbyh1RqmSo58KJYuRNOF/hB2BH0yov+2gnDIVGzXbw1IBtP6QNHOxGaM6lvp
	qXBFFDBc1j8dmUX3A4V94i5NMIsrPzTlIV0UXLr0+aYePn+71Z7NE8HFLqivjthXMn+pdCPP/r5
	M+OV+i7vREwx8ysydIxNZfsn/VnHNFOvukBZM4RcX1ZySzUNPeliWazDLmM2I2mBiiQznHpKAgr
	HpLqJY+OvA2lUQE9MkowHZtKER5XUuoNE4305txUIfrIaD7Kykz7eXEfR1dRY2v2XsbXu8Z7WrT
	zVLQbTyNR77qJ4QzQ1hOQWEtSQxJpivtkk9j6L0QuGzZOgWaTdbcSHrtmjIK2MMZu0QQGEqa0nG
	/fZEKxgB9SmW4Rk2HxGiLKDyF8D7xXU/5gRmuoSERAG4Ii1O1yAdsWY6Dfm5oq0Ek5JMBd7jQnT
	rx+g7etMMFzgaptIwpiR9uxpwaTTFjkO0XntTiyTcSx66N7EU8VelZuzRJ+paPfJoR4Hj4qAVBM
	qWeLxPvI5qfzsRYm6szeyMAKuiLMP0V2VzFZIWhnfddG3tjXCGnzGotaXGo6tVlhwWcVmJbgG2k
	rv1OT/1S46XDC1NVeWnhoawDuzecU
X-Received: by 2002:a05:6402:1e8c:b0:6d1:8777:4e95 with SMTP id 4fb4d7f45d1cf-6d187775748mr1144696a12.27.1797863086363;
        Mon, 21 Dec 2026 06:24:46 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb319fdsm1588646a12.3.2026.12.21.06.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:24:45 -0800 (PST)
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
Date: Mon, 21 Dec 2026 15:24:43 +0100
Message-ID: <20261221142443.73517-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqa4lzdn8k.fsf@gitster.g>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com> <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com> <xmqqjylhmyie.fsf@gitster.g> <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com> <CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com> <xmqqa4lzdn8k.fsf@gitster.g>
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

> Yes, assuming that this feature, which presumably is a fairly common
> thing users of the "one worktree per branch" workflow would want, should
> be supported natively in Git, such a refactoring is a good first step to
> get there.
>
> I do not know which one gives us better UI between 'git branch' growing
> an option to also create a worktree when a new branch is created, and
> 'git worktree' learning to remove the worktrees dedicated to single
> branches that outlived their usefulness because their branches no longer
> need to be upstreamed.  I do not particularly care, except that I do not
> think we want creation done in one command and deletion done in another.
>
> Would it make sense to outline the desirable UI first?  If we do not
> come up with a useful way to surface the feature, building internal
> machinery would not be so useful after all.

Let's do both in "git worktree" then. Creating the pair stays as it is:

    git worktree add -b topic ../topic origin/main

Removing one pair is the reverse of that, and keeps both if the branch
is not merged:

    git worktree remove --delete-branch ../topic

Removing all pairs whose branch has landed:

    git worktree remove --delete-merged origin
    git worktree remove --delete-integrated origin

These two pick the same branches as the "git branch" options with the
same names, but only the ones that are checked out in a linked worktree.
"git branch" does not touch worktrees at all, so --remove-worktrees goes
away.

I also thought about leaving out "remove":

    git worktree --delete-integrated origin

That is shorter and looks just like the "git branch" option. But
everything else "git worktree" does is a subcommand, and without
"remove" it is easy to miss that the worktree directories are deleted
too. So I would keep "remove", but we can change that if you prefer the
short form.

The code that finds and deletes the branches would move to branch.c at
the start of the series, so that both commands can use it.

Does that look like a good direction?


Harald
