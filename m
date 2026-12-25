Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195756;
	b=NVBmCjqKGbdnQ81aEuPRYBzabnuT+hyhcXxr5/4WjR5hlY5wh/9NB0RCdGMNT/JQvmIc
	 AKejkz087KWaJDLpdMDhf7hYXr2ZNzU/VzBxJFO+TQFGmSho74c1nJEDNB0Scdt/7sQy4
	 DlA+IYWjwebxTXwHe01/9QY+7V0hNmLALRVJFwBKcuBBy49/+AhoLI5QlnEoF+Jdb/RQd
	 kfwbPnRd75QWn1wi4Zd5EsQnXU8Zv83KpOc/oDFyxl8cEPeMmmAygPyoJfZRS8v2KSfC9
	 hvKnX4aQRobulmr2zE/SUM+wI4O2gl7rkdX+qXV62rUbxWWxvT0LzAkPFWTLTnw9Iaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=94E2irTChNfTrgNmKnULKjJwtsDx/uTFT575yaJ5+Rw=;
	b=27+bLP0Ao7x4kbYTcm50sz18bppgU898DktRyw5MnukHMABniD9mj1PPg163MyM7lZbK
	 ycF9ghqo3N2BFqQbrL4VshLqluzoyFK7HxwiIjF1r7VA5Un6d2KD4XERwNCqYkCJ4y+s0
	 6W9vM6H9ZXdz5C0Vfv97cjiWb/Hi6qZIJGJHNzfqiMSSRQzI7RyNx3oetPaK/U9OCXRTx
	 oEs0JE71LMGoI+M3tMtxcZTyACK7b7btHwsf/CkZU/2/a/Pn9BYEEVluz1IMn2TQN/kqg
	 QZWx1yqBePz37pra3JikPDP3j5JtmkkfQTneNKrTJxbga6nBQvN3glVZPtDXfs8Uw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxMH79Bl;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A47606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 10:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxMH79Bl
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598afac7ebso457463466b.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195755; x=1798800555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=94E2irTChNfTrgNmKnULKjJwtsDx/uTFT575yaJ5+Rw=;
        b=mxMH79BlTKMSaBiSXQhm35Yf11UlrNKLtldNBVSjCrdyrR++B5Z1Kd9uHaF8AzTdNa
         xkThWj+mCpdJ1dwpQe4lfBlPDThHw9DlkwHVi3qQzeC9VQKG2RZZYD2Ek7NfS88NCePF
         3jl3VoUFpdBPeNq2otSWPQ/qygLlrF/6N4j0X/gMFJwXMY4VJg/lrP8flQfxsgvSBZPN
         U+0ZRIgmUgQygtQsUKXMK6eMXZ7/vNp3MOxAcFgsutLqX6j0XxmTnO+gy28szLSxSZXw
         yPl9rhplfdiOeV80luXCi245cnoKdfw6fnuYpJOU5Z4V28FeGQvU4CgfkoXqvkvt7whQ
         UFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195755; x=1798800555;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94E2irTChNfTrgNmKnULKjJwtsDx/uTFT575yaJ5+Rw=;
        b=i3xcaYHebdFlCrIDONYNTvLHQTQcLMrfeVrh1h/T/A4krI56Pd4tzrefKeaRZy+NJi
         DPLrM4hGhqKd6qycjctLhLrt5A7RV8zuHTWQSXtgtLHsLzqUL8PvmnC0ANN22JVma6So
         dKGgjsoUY+GXvpfUeSQX+i/Cc4hMO5TZ7BBbuqHW56tDqxwNw3KBNzcs2nDe6Wz7OeHv
         PdWbOjDoixoWzh+6wcb3SCj19U8mMCJymVtaZ6FKHixAtOp5b0AE+qwY2P/AbhhAPv2B
         DQuECipFdshjLls2dHPWONqf19CjFWFLJOKQfJwgznj52vhmDDAzmhCVvn4U4G1Qy4rl
         5snQ==
X-Forwarded-Encrypted: i=1; AL+hErEU62NL9NzuspZC12ito33KkbW921cQLpAFfX+/XDJCawp1/TsGrfthppLUtH57zZPy7Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlDHA/lSM8dvItfkGzDjuwcLJ/MBw4fOkBquH2p8QJ3MCSrtKe
	S6/RGWLkThroPNN/g4M7uyeb1PB+eEjNnoPpxU6cKCTsFSaSEzxW3Zxj
X-Gm-Gg: AZFdTZcqAfJwfqqG8evx10hUjFbRKeXQC9PKsaKi+CZHq+UQNNeq8YMJM8G8xCirsNF
	KEepL1mAYT481bt8+6amQ9k54CxrXwV7fnkdS7KOLhjxIS21RC+pS2OOIXpDKTXi4OBYxJ6D1cM
	rfEe8C7UOcOYGE01qh33LDYyAt5nML4iZ0aBe5/Sncsx0DFmOOsfkb3AYKjNyaw1R+e1iba6J3S
	aF9l4QAEet4ltip2AEIb6T8upJg6Q19IEDQw4X2y7nji8bFIBaxk/9eFFODJceEKkDJMAAxf0VD
	mABEPW6wSd27ma9mc57wOlCkj41LKyTY+DPql3YI+8h+cXZygp6ftuqA5/TwXnE68pk6pgzjHhQ
	gGwgKInCEWnswKtLenk/Clw80BRWqn8/iEvWzy6Hn5c2YynI2fP+se8i6TCc9zXKdfUENSV3H7R
	GOiQfvFdLj4ipIeM+zZan1+PPNSy+cWIiMLxtKk7fes8xWTGQGwhszAQsrHNqnQ6h14ZHtaCs5w
	PHoYMHRtvEDEKkAIw02JKahA2tSjELQKVz7r+abXesud8e5clgMz1IY0w8w/PKp/fv5wsIcTmgM
	xhbsHZxFDQPrxrxGG29Ij9w5fKf5Ilwa6ysKnMdsvPo2Y1kf/XnbfJVIUfc+M8D9GbezpxxGR8s
	7AwlO/3Ci3CmoIRurIxSLupiz4vhct1MJWGhKpg1jKMJo
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr753188366b.22.1798195754762;
        Fri, 25 Dec 2026 02:49:14 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm528589166b.28.2026.12.25.02.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:49:14 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Jasper Mayone <me@jaspermayone.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v13 00/13] branch, worktree: delete integrated branches and their worktrees
Date: Fri, 25 Dec 2026 11:49:12 +0100
Message-ID: <20261225104912.33312-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <xmqqld5e2c9k.fsf@gitster.g>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com> <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com> <xmqqld5e2c9k.fsf@gitster.g>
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

> I think the smoothest way forward would be to wait for the other two
> topics to be merged to 'master' while collecting more feedback and
> polishing the topic, and then send a new iteration that is based on the
> then-current 'master' plus hn/fetch-refmap (and nothing else) merged in
> as a synthetic base.  I do not want to resolve conflicts with three
> other topics myself, so I'll skip queuing this round and drop it from
> 'seen' for now.

OK. Both worktree topics are in master now, so I can rebase onto it. I
will hold the next round until hn/fetch-refmap is in master too and send
it on top of that, so that it needs no synthetic base.
