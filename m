Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590284;
	b=hTKBFK8oMPAXH9qPdraM+MTzw0VY3XUIGBYZ6aDEel44yC8Bm84GXWQVEmMJT2Ndfww2
	 BMhXvDYJYdQs6bp7NscRutcBdS+VagTaK29LuTa9K64eJcBNWBuyE7hBiEvvBtYH+rQ/v
	 s7YWYbE0MCu6qb9GbAmrHc+2Q53sKV30c0DKEpttA3ufQFiUMmVd8R87JMdNeNd+ayKqH
	 B7kJlAmxiRAvbtxvbDbzMQQG+ow01RQhGLAMMhxEzZapL6pmpjdPAkqoODiBJ5bM7z8Pu
	 b+lCCfuFHqF5ew7FXIsQPRe1kqyYnhPMC6erEHaB4XljC9oWUMShCW2RONB/ii2eASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJcwwvB2Mk4kKbFJD6BCWRMF5/jHpjuGktNpnF+eWCM=;
	b=pMXzhzX03y5+HvOdqafNnBDGIryUdMCwvXLCg3J6mD/Og2g8h3ZHoW7Lp3ZAPZvoXUI1
	 0/xODFIsIvd1v8W6qhxGd7pTFWA60AN0J/B+htJkCkzzQjKNi3R8tHUIsul6RXmn8QfOP
	 nueh7hhBerRXznn1zFaeiokXUZgU4xgAlWc+5i7lR0gHdZ1C7kf411oh3eghQFbRKPKwP
	 GpuGRl7OO9X7Rg5ZQy+di8bu1j53x5AqwENaa04nCUKehokhMMfg26Oyj4Gi+5tEtsRNC
	 1SSZXEIThhIn8GxN+1Xo+CMMe43RyYkMRdAqbOwnPJdUwcYpI/YZQ8iPgZQPKQ6iEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfwA6w9h;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05627606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05627606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfwA6w9h
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so3315275eec.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590283; x=1797195083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJcwwvB2Mk4kKbFJD6BCWRMF5/jHpjuGktNpnF+eWCM=;
        b=mfwA6w9hVdPz4IVvhtWXTbuaa1K+Zt2dWCQjaAeEQapWxGrBBc5p+fFjyXFkHhn24C
         Z6rekPiVbEUWzGEPgqfSwrjWcGnxag4RymwWLC4EIIm7kJ8cnT6OFwI7VlbbDmnAh5yR
         9ef2Om5VrhxdwgB8lRezvgbQJvTOy29hrTvyUGayB/4jhLoKY/K/o0StrrwRfS7+Ls8e
         2VFYBbdGviREPbMkoc2aTN8IE2P4EAYDRcy3Mv2PrZyzgW9PcGQv4udagXz7dpfXey59
         FNqJGLQtcglcIhvcgXZh2aSVu9jb5xRlA37go0xOYr625gCzfxlFpo1hzX3CbKK9HKck
         bC6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590283; x=1797195083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJcwwvB2Mk4kKbFJD6BCWRMF5/jHpjuGktNpnF+eWCM=;
        b=wpuYCO4yaBF88aA4NAMpIR3FxcSpXhE3xxgntVLCxZDAOi409n00iAIsnaxV2fH1dv
         19ih/AVWa3BGYa1JFomsQF0DCSrZkhr9d2whX1TkGt07mHEjwWE5QCG/C182UKOUP0xO
         JdiluutCuWzzJrSss6GpTYodgbJy0kje5PfvzBfqHsnr83m4v05R4aSY1ZGQMBv2VKRH
         HNY5pUA1HwpT2UJWekI4gDqGov/LNWrbZQh84lFPGlyflEXvWa4JIVeL2UqzMixZIiJ2
         e957hXBmfYfNnSp76nNweGeNzutKSBl8rVUxZGwObhlWgC3+0eRBCe+ktzWjAwIt/cfY
         x72g==
X-Forwarded-Encrypted: i=1; AL+hErErAo+MyGFozy1rxU9Ul/l4jtUHlZdVkeDXhB6vXgbNPceevYjVEg/WWKqROav5hdNjy9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLDa1CutVMQaKmoDtuHsHEVFEaCdEFfx6AAla6tmDbDWJIHjjp
	cUbvQzbTUFxffPec9IDmM4RN9NhXSriPr0N9Z9NMwhQtrQtWKNMbDaqmabNz1Q==
X-Gm-Gg: AZFdTZdGtEJsPn98DzpoMIFhuXy3FTn4yhm4jUHk8J9/2z3PlDPV2jh+BZcBl/NHkic
	CI9u+czueQyBAJ+lXkCH93/GS+ycKwgxcPTzTOt9GIAzOsCDhq2a3McudOoRwsrO8uWBRaja+AL
	7yRC/bgNUjbUel4CLymG9/E89xJ8MDRIzO+wJAUnQQLTClrEyospdj9X6xn+zVjoeGjV4YtalKn
	FGg/GRzRiBOZpatn8JD4vvzVP0yPCSUviaMVmMpNMxzSpBVN8s1+I38RcmurBjs1QQx9jucIbQv
	kl66BDIg4FM5/z0ik5EChwZshocgPz3h2gEuVl4sjvm5fGIGJlh8vTEX0g37k6Ys8kJ6/ElTy/1
	f8a7PR1vzWxJMuYmSMEMLCqanTcO9o7iSsOrV1OIYYlHhIORBzGwvoqhJAWsGmIHIR2v1tYxhXh
	ixEe9r7rEr7Whf2TsiWDyrc0Wzn8EY4UWM4lb6bi8edNIeNg/1tJPzQqo+3nPcUpGWJ/3p7ivY/
	UCgryAmM8CBB1oyM+S6Zt5es9+Uy914vRRfkuHR6XWdWAaMdxnNxuiWyh+VE6JZm17FKTqlqNK/
	lPmwDW/UmdOOozHRqnQ7/Zq/MVHWlHWyjsVSQg8bvdzQ0WKbt8wBo/Yhnw5EdPovtOn5nFaGx6R
	pmSqNKvQcWFS9wp0w6akt1g==
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id 5a478bee46e88-3875220f8ebmr8290948eec.36.1796590282907;
        Sun, 06 Dec 2026 12:51:22 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm32493601eec.6.2026.12.06.12.51.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:51:22 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: phillip.wood@dunelm.org.uk,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Nikita Bobko <nikita@nbobko.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] history: refuse to rewrite branches used by other worktrees
Date: Mon,  7 Dec 2026 02:21:15 +0530
Message-ID: <20261206205115.72822-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw__FFq_lbwE9iTB@pks.im>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <aw7I-t56lb5S1Z49@pks.im> <3d2e9653-87ce-48f4-a154-2b5a1a31a84c@gmail.com> <aw-5UoMbP0WOg25l@pks.im> <e526719d-7442-4641-bd1e-10529108efd0@gmail.com> <aw__FFq_lbwE9iTB@pks.im>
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

> I think the second version is superior because we validate what we
> actually end up writing to the ref store, while still retaining most of
> the pre-flight checks. It can thus be done in a (depending on the ref
> backend) race-free way and is more thorough overall.

With the current patch, the refs we check and the refs that we write
come from the same list that gets loaded before the editor opens.
However, when I created, moved or deleted branches from the editor, a
new branch gets left alone, and moving a branch that is being rewritten
made the ref update fail with "cannot lock ref ... but expected ...",
with nothing changed. That means that the only thing I found that can
change after the early check is which worktree uses a branch.

I dont think that the ref transaction can see that, also not with
reftable. I held a prepared transaction on a branch with "git update-ref
--stdin" (start, prepare, wait) on both backends, and "git checkout" of
that branch still worked in another worktree. After the transaction was
committed, that worktree started showing the change as staged files.

This doesnt happen only with the editor. With "git history drop -S" and
a slow signing program, a worktree that I added meanwhile ended up the
same way.

I think that an early check alone leaves a window as long as the editor
or the signing program takes. This is better than no check at all, so I
would keep this patch as it is. Maybe a check right before the write
could come later on top? What do you think?
