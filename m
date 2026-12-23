Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798019248;
	b=JURAfCsOGqj9Doy9w2Quo76yPd89Y7Djsx2yRPQ0UrqfclU2qgjlBHLK+U3Bkyjvok/I
	 leGAvC6EQe+um4iATPLdSPiRwyX0C9PqpXhH2oiM+AAsup6ZRqC8pFfYwu/xxIC5U/jPT
	 6x6px7vJHyb6eRsPgLWLwyZ4FTF2lYMZvEDwBY3FxLLULOKPvpUJl3sdxLM7BN34KeHWP
	 /eZDKqvJCKmlD9CHeHQNaMWTrF3RPSySqkyCWARl5KKdM5YUsbX1fNRiRND+dIZ7qU3O8
	 ciuvFRu2aIugZhdwvlbpdxcXVeKtlEWs/MrlJ7OQJREfp917kG/2916HuxL9RjVbq7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BVD39fwGkJYitZQEbq/87uOHrUFet9cY9V/wHdM98Ek=;
	b=qOUNOSFW8lNsDQMYsNFzytVzOxtcWm867aqBHMY32bf3xVMYBPbMahT8AmvISRZBk9MF
	 hFgUhkW8EUAhvCS3Ew6g+iSMtE9hQJVVBvce5xOJqmvyWrlHUuJWtopuWPhwzEaIW3c/i
	 7U/0+LQKylF1ZT89I8l/3Jg+WZNYQeSn152HOnxftyWYl9bLscUqrm9qie/4/4u/tt1xb
	 xeZO5imcxXwbBpMDbZUXVXddHsOwgR8gc+WXv8EdH4Ac7YdGm4OOCDgxMKmUOL/RPaS4S
	 KcGUqRWeYFuQKjEuh3aR4qeBkDR5+iXBHKijbZM4JjdZaHzHaS79AF8KJyi9MDD9rBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHtDrnzM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2713E606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2713E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHtDrnzM
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56b64846dbso315105166b.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:47:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798019246; cv=none;
        d=google.com; s=arc-20260327;
        b=DUgfoOS8KaypmTsISqmXH3Wqs9S8XjG9tdzNfPpsyvlyn1MDiGJTbGHret1h1U8icX
         yj8h+POBh+8yqAJOlCX3ZMZ9rpwNmPmr42DE9sD5f6WIBnfe7AC0g0R3ub77wGC+c9Ac
         SVdjJuxkPxN3GtqiJ2ULJLjHrspI3b7chFANdzNUWqIABXs+mNLS4Ud1kXPf1lh166/C
         hkFIC9faBd+5D451aLNEougWl50FQTCEo0HzTwJ5TQoAhN37XeeawZg/2ZkJjltd63o7
         pOQh6To1Ie1kmt42BDC5pt//J3/NlByADV1hDevbBWpzYjJdNUIGtUTKQYlA3PBtcr5a
         p/Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BVD39fwGkJYitZQEbq/87uOHrUFet9cY9V/wHdM98Ek=;
        fh=k9IjSLN9h4+elCnlJJMsfGOwP+pj4jiPIXx5BHrfAEs=;
        b=ly7yi1ag7iXidVWMWSDl7u9H5F/4MiVQaWTpg+91r9lyVAeMZqFRUNE2si+fnNyFej
         gNqkgAM/k2VG4KfXzzqseJtI03XomALASt24jPFsoiW5/YEdPJ+ApfdbpC1K+byYUSl+
         6p4HUBCT0br6t3GEIieIFZlF47PBOSAK07tgqoUn6PLyoL+DeMCvzcQS6orzCqvZ/Cml
         fyawEaw0hoVanjTOZ07U5w1r9l3H+xEtm7P7GgB0fHGybOaGQpqrdvyuzBKgTWYfGVpg
         jJ0x3ttfFRPgUdTX0rzetV6Vf3qym5Dv6B+1sDcuSFo0ENEPWqnZVVhC9WsTAQ7BNVbC
         fofw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019246; x=1798624046; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVD39fwGkJYitZQEbq/87uOHrUFet9cY9V/wHdM98Ek=;
        b=oHtDrnzMmQcc3/hGyloWg9toQjWe4mM0OpssgoJTzrG8+15PfQtxkLxSONWbYbFlyk
         M4HcwZ1/YndzSkDGJxR4tlafVUqgEqF6nJEp705O1V74Rqfh2s304I8uTtAm1opk9Isx
         l2DjdsFYxHOOLx7hB6GkwgWvoc/QViezjsOQlrOXMb0RevLvHGwKa1szBHc8XDhl148h
         ug1/MB4g1HcR1/ze+Zh8600uuOQncenwJVxqqCABn6IhqtQKHQUgsKjNYbd2msdfWx68
         8b2JDujNuehc+aFL8wJQIDa2gXifNUITYPXZJK+yyHGmme610zUpuYaoxpcZShZtxAq+
         KtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019246; x=1798624046;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVD39fwGkJYitZQEbq/87uOHrUFet9cY9V/wHdM98Ek=;
        b=U37P4LjDt4yQ3drffeLLj9YTXCbBUTMDX82bFxXR5zXKPynBX1gUmIg8xIYQKY9eX9
         FMUTbxTEr+rHO4nvN9BLeYE3OZfPOk63UQuLrHDKomM/uhfJgIqhGrN2aGpw3xKRyHDw
         jKdENdsB6GHt++OB0JRY2RNpdEUW61hDCfU6oTknc8aruVaZRGJRGzL6ioaLLsMB+S48
         WtcJT55D8v6W+SX4B1sxJW2tD6h3q9UJSdm8N/6m0xjpKqrgsO3GCSCHuyqEJuDYwfgo
         ZMKEo1PfTKwmsfaQ2E0glB73VVVZZbOTG42HEmdWLgMcKeDsec6gZLFXtFjeZo38LHBn
         dJgw==
X-Forwarded-Encrypted: i=1; AL+hErGMV2QBqbMzGzI4bxGXNhwfOp49AKGhR/qnR8s69z0KxTeDpaeUyQxW/oRaK/XRoM+3N5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9TPB3QLUn0+gIQhiT+HHjI5HwHrz9oN9P2GOZzhd9SpEj/H8D
	NXUxxYe0zn8Npcgkmi0XMYFu6R0Q1bjKAsATFZfYk/RDgsHnhJBPP4EAWaF8GvhG3ZLofDR30Dz
	e9lFbHo7IA+Yd4xxu0+ldANdNR9iCyMQ=
X-Gm-Gg: AZFdTZf0aWFEOQ/wQiAgxmjRR0LeJ9WTMV9YTEUX5g4mKs/5TRKsaJ1wxR75CZMHaqH
	qRPUsk1u8WUkMSnuLwptCxF/TjNNfVJ5ydJKPqlifgMeRRL4WEjNOs4h84DXC5EsRfpdRtqMM7l
	CipTgIz+67paqTGtR8yVq1kcx/4fN7d8TuIkefq2AO2cnjyrshHF0EIgskqo8bEoO+R1kgahi+q
	PDXgxS5rzki5eLDznNHkNXdPCP/JPOv8NOKmq6f3V4ac0MOFyST15yfblWZavR5m53hG1zGivBc
	fcaLQgirznz19JMnc6ardEmo7re/ogveZ8UqrK1QP2nlQQQK5+mcSdLk417F6aEbRe/VWVzHAXr
	69VWfZD4lO5dziTJD2r7UNsZo+vzMrmVKmNhv2VF6eqjbm2VAL1RIDKe5hA==
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id
 a640c23a62f3a-c59ea7f83cbmr372659266b.11.1798019246251; Wed, 23 Dec 2026
 01:47:26 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
 <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <xmqqecb8firw.fsf@gitster.g>
In-Reply-To: <xmqqecb8firw.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 23 Dec 2026 10:46:48 +0100
X-Gm-Features: Aa3M54qyErQ2sATy_Lwf_W2sCxgFKSUHMWr-Qb0GzoRINgiQk50tctz4sI3VBHw
Message-ID: <CAHwyqnX=waO8j0ogdm7_0pz8faOAQ0mpGXnsS2PztktoYxvizA@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] status, push: handle a push branch rebased onto a
 newer upstream
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Aniket Gupta <aniketgupta3001@gmail.com>
Content-Type: text/plain; charset="UTF-8"

> The v2 reroll addresses all of the edge cases raised in the v1 review
> cleanly, and the split into 7 patches (with the new fixup for pushing
> another branch to the name of the current branch separated out) makes
> the progression easy to follow.
>
> Looking good, but you may want to wait until hn/fetch-refmap is merged
> to 'next' and adjust for what it does.

Makes sense, hn/fetch-refmap is more important to get out first.


Harald
