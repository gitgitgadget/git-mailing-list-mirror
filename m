Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901128;
	b=AaQusSLIOoLoZvwb+f7Y6YGMkHuPG8LkY/RkzHWiF+pN87dDSqHpAXVcDeLkxgxJJbfM
	 MH24fKPtVG2RhN2JxplgtXjFE4TjHTkKcm2cMiju4UMQxHw+zBEUaPes+EHi5NDCFq2Pr
	 uh7Z/oJqR8J8lVBTALQ5DcGO3oOYkwU5NBw1vrqB2GhLDy1aYRfDrDb+f00kiR+LzJ6Vz
	 NYeYXcI7Rv6NOIDAsrPAXfCGvSc7JZPiip7OD6mJD2Kq0xU9pn8I0KkxGxoxMqweqhz9k
	 1AwuzDk7r4OUfscvE/8HcqFvQs64pWFZYEM+rQ67U1y44GGbGXGXgXWuritTpLI4vQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KSsJxJ19hrrbMr9quCQELw9KwldIBwJacRVPgLfm9aA=;
	b=CNfU3TGOIEb+EasDPSrXRFvCXRYRMVhIMG4QJSabIDlSv0ePsa06+KpJP+twC1p10dJC
	 l/pBIPlnt7cb5YmLbZlJdrY0awZ8IjyrPU8dozqP3bhlED5+GO3+2iQWOqp2R/0Uy72CB
	 qCsnrqJz2Uc8JvMZYq7eDnh+lmI6Kgy0x8axc5t+R/MTxDtcRirLd812Wg2EIwnNfYpFo
	 fT3HYo0iX7HMGxR27PO07gxHfJr/rHbpgGSU8Udb0Za1FUsXTnEhd9xyYlG2rBDTDcVpy
	 81wxsfpotDNNKLk+/qV3ZtiKwHVQ3kRcWpX2sclwJZSkhdYPOfG5hNlOZ8ARAxZyvow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnxuUNXF;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B476606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B476606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnxuUNXF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c599178442fso44030766b.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901126; x=1798505926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSsJxJ19hrrbMr9quCQELw9KwldIBwJacRVPgLfm9aA=;
        b=SnxuUNXFrcHmNLm+JZIO9IezHGNw2PenQBbxxdvxbyJS8ANuH7ssw7UFZV8All+Zxv
         i4KUk2mbpItJssDwblUKr2MPU/Qu5FHa0M8Cl8cnr3LjuVNlZiIO8VM4szyMoIbomRTy
         KuQKtvNTrSvEllBnVpFU4T7TFwGtjg0pKxiwCzjr4hBKVYxBbTujc5HivUOhecOfiyWF
         GLmE77wRjfShhVl3lUPsRwHDPBW5cHRQlQfwhcdDZuKUoNi81c2nCv9Z1ojJhAwJ1I/A
         l6PVTvQS9STG33VcPEnlihX35zuB88bIbhxziTQQEawAYWJ770pSFEIjngwzgxHBIqAW
         jMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901126; x=1798505926;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSsJxJ19hrrbMr9quCQELw9KwldIBwJacRVPgLfm9aA=;
        b=BwplWGVS2NSqsRzFm0BMazneS7AvpfA5eRzto15e8hMsLvyZ5gDUaGVUfVOfsML4KV
         x/wEbRViQJWIqKG5+c5Tgw9wCiGzn7AGtToF+ZYqrWUegqafGejBpxV9RQY4Y2/IwOPb
         H7lSzjmAzeQAWs1Eo3lFgH0AbMfglpTnkq2ObHyITUSbsQfgVaEWu+pcZm4jWRTLNEe3
         iu2RA5ppTikqQ2GHSC1ltlE5SkRYnwsQvj/z1z/SKXFfg6Rc6JzogIkpbo4ZISlUDpKL
         dSXAuRLq3gBJ9cHrmI9slc79wV3Ly1GW+4uwSsrikDYMDubHyNz271T6+DxZ4v3oDngZ
         Y7hA==
X-Forwarded-Encrypted: i=1; AL+hErFV4h2cK75XdHT3lyu9sFZYijfwx+Wu6yPTaG2bOK/2keWbk+S5oh2v1nELzS384VH+AzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcwe9Zq8QOZRh6WYKVB5eDgnFfieA2NKdRKAr6McfeKtbLe972
	OVeGXSAH0G55A4dMYWuPXYK+JW9MP/T1eL5/JESuATNqf1lxZH+R408n
X-Gm-Gg: AZFdTZcXwin38yfHDEWDtqHBL4hJ8WZ2Mvt06a1j0ItFhjiWjeYuIPvq846ksfJ3pOz
	YA8vQLCTYmhFtxLHlmA1GjdgJaPsOf+FQmQl/tUx95u3b9fkYCr205tj6IKNOz2TEPpzKrpuT20
	po7pEH7vSDxqGaKo001Wh+V0eP2Rjqnth+a6RsYmqVCtDUOqEcl9gHc8NY4SJ4vagDS0GJddAiI
	DiKYrHF0bzgNAre6pPjyjR6Jw7hCwWFUxCrfukBdUxrqJPXaVBBG/dkVr/k6qlP83hjwk7o+dux
	/MEotQH4abDBmrPcCLiMC1fK9AgjZnqiMhm4ieg/W6SYhMeLwlRkYEVfLjF5swglOAHtv9zKWq4
	wF44PEd5VxbPo+j9Vy46wQShXOmdXXUrBaKckqbdEn0D/MV9lBifnzYn9gnFgQzFzt+nu8fxi4H
	dSBJkAp2lJ54GmLm6UH5aDItkDHwTceM6bC29ORJ4iGCYx4vyH7G7wa6l9AOm8mOQgOnMOGCvFd
	ce8nPuMJwWyctsfSpDWu3520NBfzZkUo1T3G7jsV1tApfucoSTATXmDC3qt8xp4Z0NjqGc7rE0Y
	slRE9RYca+IWHj5FhoywdpAZVPLKI7XPu9DHkLFQFW2keulPalClTs/CF/l3Qt5VxNA9ArdajH7
	hz0zgX6mezCQudB5XlSO6dc0cBxN45w==
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id a640c23a62f3a-c59ea949ec3mr13380466b.41.1797901126558;
        Mon, 21 Dec 2026 16:58:46 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65f07esm203422866b.82.2026.12.21.16.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:58:46 -0800 (PST)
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
Date: Tue, 22 Dec 2026 01:58:43 +0100
Message-ID: <20261222005843.39268-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqfqvq6v88.fsf@gitster.g>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com> <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com> <xmqqjylhmyie.fsf@gitster.g> <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com> <CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com> <xmqqa4lzdn8k.fsf@gitster.g> <20261221142443.73517-1-haraldnordgren@gmail.com> <xmqqfqvq6v88.fsf@gitster.g>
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

> In all three cases, we may want to allow "forcing" removal.  It feels a
> bit too coarse and knob as there are two sources of "not safe to
> continue" involved.

OK, we can allow --force in all three. It only covers the worktree, as
it does for "git worktree remove" today: a worktree with modified or
untracked files is removed too, and a locked one with --force twice. A
branch that is not merged is still kept.

> I cannot offhand find a case that is too ambiguous to get us into
> trouble.  "This branch is done, but a bisection is in progress" is not it.

The one I can think of is an untracked file in a worktree whose branch
has unmerged commits, where forcing past the file would also delete the
commits. So --force leaves the branch alone, and a worktree in the
middle of a bisect is always kept.


Harald
