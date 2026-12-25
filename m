Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210018;
	b=x3YhtJOV1Jty1863c9740Pla91+NbaO6fmtcmWThnISyTqpNuDLAZKvo3YEi6D/kzG4e
	 5bF8zpZqUC7Ay/K63KtjMw8UWco1qzypoW/NBLK+7GoI8zV31vPOGwaianEAbbc7RB6ZT
	 oF43pDQfbQINWCfmAi5HU68mVzaV8lC5172Jk2W+OhbLIfG5c+UTe2pliycLqe1H1Uh/F
	 00dGv3Teo+OwMRP5Lx4I7m0Y3CtUcY1sf9x6MF0WaQvQXYOAhpUd+bFlhrggZFH2L49V4
	 1uFxqg7PVI3u/YqrQ1TzpbdZzVAI5uzwhp0PkufMvLbg233ljs5n1GSVloBq8Bz+UeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gUZoYZO8cV2mT6UJISN6rIzidqI5WuBgnN3gnzc9pKc=;
	b=cbA5dSehFZGCVhaxjnENWy2h7mmZ47ajU6wckmxEaqU9IpEQ50gffk8FRTkuj901CNSN
	 UBMsv9r+jyatFNJz36zxsnFidSWJsnqAkyTcukXUVtHiO/I4SZWHURRx8CD2xqzmHX1ae
	 G7OW+b0R7IIfOaNBfon+OfRZhVkW6qqlwo9ofKQFsW3Q+c7rma0l2ZX5RgqdoDN2i95as
	 SigLkWb4rvSZukyoYkue6YQ7junD1izzddg2N5vf+/yUpMEPYKu7lRJukMIKg8JJkwOjS
	 dkyVUalS68zH7+gEsEydCW0wK0D5XbqrDWyUAWx3mRCFw7ecjP7t0RgcKslPzalCdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNDk7G3V;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3A4606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNDk7G3V
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so27596301fa.2
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210017; x=1798814817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUZoYZO8cV2mT6UJISN6rIzidqI5WuBgnN3gnzc9pKc=;
        b=GNDk7G3Vqpi9TDY3hIZ7Pn0AQNGB+Zvin1S7YP6RpCBjcLYNgwyUmR524bihOFXdjG
         ZkgBJc+lvyIACxB56WVjqsuab1iVAISqfhOmebEMKeUbmSAI6gFNLYVs+ZnpKFbcq+rR
         +KH7K+2F7NXN1LWCzWzMi6wI9l203mqU9xFta3VPoFH+E97szCTT+MBwvcIHbkK5NAc4
         PN2p3zYTmzUPqSwKIc8d5lUZG1yrDgryX+uuUTMGs+J8J4T+GwW8pfMDOgHNL3IRUxgw
         YRhts8YtLstKqOvA+xKjn6qonJCPXq/UDr7aW+pqFsTAA5X1Rrwr9Z1GYih2FOu1twuN
         FG8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210017; x=1798814817;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUZoYZO8cV2mT6UJISN6rIzidqI5WuBgnN3gnzc9pKc=;
        b=fHLyJF9kAM0s5BudbaemYDRkqKozvnXMJc8c/WHYxzT7aovgZ+UconvnYiZY67tPWv
         hwjRx5FvAKp5o0El844X/a0JiiK0nBW9p2PTg5riVs7kY8NUT1j607exbduZXWudGMY/
         /kr0T2mgelbJL8Jk5Pbp6Cang0L7IPuWacW+ABssGYzQochu1LB89FOTTMLt+NErB+uO
         lQTMe9QFBMqFutnGx2U+9lUV5Bhlo/UKFtqh2XmMGPMZokww5319HNtmQroRicam86mp
         xW0lYRiScJ7sjsIs8lRZjYbt8cZVwlyYhIw42yKpGXnm2hN3kbUOpEAOzPzXqMIViwV0
         XNsw==
X-Gm-Message-State: AB4q+uFNWtP4aSzgdWDOHNnEkh9EAg8cs51k3kYSLp2lf+Kj6CgytFwq
	4XGALJQJltc4S5JLWUBMxxqnjM3b3P3j86WbfRfH7k7Yap+RdQ1FxBKj
X-Gm-Gg: AZFdTZfJqFt5my9gxweQe/EYm9478A2Qb0/cc4ZD3oicYBbE4hugO3XZZquyCTt+SDI
	lC9i9kCatXtCTbz+d7Cuzrx4zIMcr2lEsIDI/XNSvpqqXuSF1jjmMdgu5hMSvg8dQJF4/Pudag3
	yFQRRLQYs1TifOMYcj6v8m3q1k+FOJGKjmq4VKed4FjQdIvXgYQPTEc6ls63ws/bprGDoph1IY/
	cUki2LaCt4SQ93THr3fSQkurX2jMtuOSoSa3HizO6p84zLUQyEawFywvne7Eq/U8zNQTvPLUlir
	67ajZu1HdpMFXT9rEY8Hzk6OsQsfebBF6IzD61Pdt/ZSJxfSB+yXdlinHM7OsNkECMVHOGueLkc
	OpfWHNo8Zxqi23/lgm8A5Rf0PzkAL79MF775uFtLOIrdmR84+AgGfcbmQSY2UDeOY8sFBndV69j
	67KwiNlGW8HtP/4viN4fWab0ivvhpsmuUw8Rio5tlQa9/ONh/CFZyX5rle/qGIgHpZdfWxwmxhd
	FVwH4CqEAIhxyjyKFFG3aA/h+msxuOwYVRIqgaV8/IjeH6tlSmNBk/DWWfVKpuO0sZbxdcYMVaL
	3cEURBVHazyFAyqikeknLEGNT68jJ4ufmCeJYucx4MjtPUtswRzDa/s4WrVT/W2PAPmeQBcSDvS
	QRqgLxZsVQ8UMZH5HLLbgIFU=
X-Received: by 2002:a05:651c:b29:b0:3c4:d635:9572 with SMTP id 38308e7fff4ca-3c4d635976bmr13055841fa.20.1798210016475;
        Fri, 25 Dec 2026 06:46:56 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c772acea14sm306581fa.17.2026.12.25.06.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:46:55 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Ben Knoble <ben.knoble@gmail.com>
Cc: git@vger.kernel.org,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Jasper Mayone <me@jaspermayone.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v13 00/13] branch, worktree: delete integrated branches and their worktrees
Date: Fri, 25 Dec 2026 15:46:53 +0100
Message-ID: <20261225144653.45258-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <2CF7F795-9209-45C2-B025-894BF1B6E0A5@gmail.com>
References: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com> <2CF7F795-9209-45C2-B025-894BF1B6E0A5@gmail.com>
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

Ben Knoble <ben.knoble@gmail.com> writes:

> Fwiw, I rather read Junio’s comments about force as wondering whether
> it was the appropriate name here, since it might need to signal multiple
> things.

Thanks for the comments. The two things there were the branch and the
worktree, where one --force for both would be too coarse. In this series
--force only says something about the worktree. The pattern options
never pick a branch that has not landed, and with --delete-branch an
unmerged branch is kept even with --force.

> The 2 styles I see most frequently are the one here (-f, -ff, etc., like
> ripgrep’s -u option) and semantic names, like --allow-dirty or --allow-locked
> (I struggled with the verb: allow felt better than ignore, and remove felt
> too repetitious…).
>
> The difficulty (I think) with the « repeat for stronger meaning » version
> is helping users learn the hierarchy of meaning. When there is
> a natural progression in the command’s domain, it is easier to
> internalize what each level of option means. In this case, I’m worried that’s
> not so evident. With git-clean as prior art, I have to look at the manual
> to know what’s what.
>
> What do you think?

The two levels are the ones "git worktree remove <path>" already has.
--force removes a worktree with modified or untracked files, and --force
twice also a locked one. "add" and "move" take --force twice for a
locked worktree as well. The pattern options do the same removal for
each worktree they find, so --force means for each of them what it means
for one path.
