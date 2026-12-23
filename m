Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021906;
	b=A5J0R8g2p5yuDDhm2nbB1H2jhhB2NwPR9fFGPR6IfooiHwsted3hrHh9juEM37kaf0iI
	 lZXpm3ZthcSVuQxsjPnuZn67s+t/LIK8dHhwiAwVyGzut+lir6yt1QU8lMiUmGO0d3Fzi
	 KiC+jU+XZzLK6LDhMTB7XxpARCpuCBE2GKP8AvmH+yrsv9M0LdZa+TaxhfHZGQ2aLDhAZ
	 P4BHz1UnMkGFzIzBE5yBKOveFa2lWlB0UXjYYqwbMLy5MVeLHBFjRRWkUB/J3zI5gvf3j
	 +Q4yW6+lJWPB6AxekzS1o58DyOqNg35W2Btaco9WbQ7Qvy4UTxT4vecelkbcDPDlTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EbbRvun/5vl7vvtLCjZLyPJAwrQatfTWJcaUv5d+0ec=;
	b=cxCoKJNeA2iHzycelyDZ25qpEliY4WZd91sF+TkqRSUlIrsCFD5z70koTI6FgH8n9BDL
	 3igeE6tddFnX9qvhX2SSXLnnAv+UFJEFR1yKDcOMgmO+ma1OogNmy+XPVtgzrqmnaHzKO
	 NY/LiDnG1sXy6aLHMQsyinS8Pav3Zvni+SGSfvWWO6XJvSdg1bhDIt6QER8hITvr4e5KR
	 gWkomnIjBgqHTi9ML9qqI9bLSpn/p4t8KLkJImnQizO6o4ZbNQpMu+8l7top3dXMuGdMF
	 wp+Nn+bdB3B/yTfq8xK/Z3E3J5Cjia1QZZcbDgJFhkGOJnRlLHwoO4iG0RpycLAcAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O39fr8H4;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F40F606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F40F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O39fr8H4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2250424a12.0
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021905; x=1798626705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbbRvun/5vl7vvtLCjZLyPJAwrQatfTWJcaUv5d+0ec=;
        b=O39fr8H4xXao3PP/kUwurZgXV3/OerLZxp2Bmkp1Dc+AvKV3OnE3BWW48vN4ciJXsK
         gSRGLnJHvI+10QPA7Pf09sSWRfpkrsrfnbxZD1ZFgCBa5qQIlm9Zc/fb3aLnWUdzqtZP
         baiEi5gedF5IfdSv7JPFLKNwmNKwNm1gIH4XNLdQusiCl68PkooqXWsfOmeD3uJpns21
         dGVMBhO5LU9o0WUnj9WYAAhbME8pvZU/rGAmDNOK5tzjBtBlZxz1NSzYVfJ9ZLxt7Mkg
         p2NhF/W9Bfv0kgzv2kKAG2TJG8hs+bgJSxuabu8tKqQXm+MjMKHE+Yx1Y9Mb0fnAIItv
         jYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021905; x=1798626705;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbbRvun/5vl7vvtLCjZLyPJAwrQatfTWJcaUv5d+0ec=;
        b=VadO8Mseo+GzHjg8nsV9PU/hhAVUBqI9P7BBVSPHzmQIYEb+0mrdUzVUOoLMFxrjsZ
         O5z7mVlelVAjtIz+dVAS0tpXh5vCKrEewfjrXtXIEq3UR0pj/JgEo8s1fdUtm7Uyu2mE
         DyHWodwBGNVgozq4MU7785OEQizpxsV2IuEX67aHnriaqVM9ZqoeLzkDaUsLMFsRd6d5
         79ETlAHBw4Wxvt+vMysD7QkIY56AmB/EcD/7I8R9qHz6zB1K7lNPSHdyBmhGWlFKqbii
         D5stL2bZWCrXwyb4pru1THdfPUGyj96wMXmG3jkIR+06A0gPmt4EXOnVltUYtfeVXR/S
         L1aA==
X-Forwarded-Encrypted: i=1; AL+hErEYLLeXMbDmRwBxU0M4E77qYMgmJ3v5nJ30kWs/LBF5I0boEtnqVNXEq9KPrjuslTwP70s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbNEtCfR/1zd9RQmDJdDmG6n0WHcD5N975+wmxaoIvSzMPO/Oe
	R/hl45SYj+f1AJzfFl339KkvrMweOxttydwHo2SmaK+Z1p5Ete73+drU
X-Gm-Gg: AZFdTZdLxvnOxvJQxOvtYhs7V91HvSzhJJWt/zQ4P7TXuUOUPxXrBAYh/vR50gZ9mRH
	3xDvA9tf86DwevYtS/K7TM014Kr1LeXYcUKaCK/RaeJxFr0Ir1IhxOXF/EGUKsxDa58OyPaVsjn
	X0W7GQONYDXPJOtTmiNG7t51FNrk0dT71uYcPoJikn6BIBd04xgUNIAc+Pmm32s31f50T7U2HB9
	8jpOCd8kq/t187tbImY7EjwEZKDrhHLgCamq+vSZLGYYauf0neu9zwKYVQIemjU0+OPPEFBCXnY
	Z/sEAEZfdXOtQyg9j1IWtZR6c/ViHI5D6qOxnTWco9x0CFCdcfL9paaNwcIxmMNe6ibiMZUKxTU
	yrfN33/pirso+Z8BZCMG+SFumrOQoo2zpytlB78HnxSqH6Ot3TDrYK2xdEcSTLsW+AShFX4b17P
	MRPf+DFa3Ubm0WhfhXXLiVjdWwcfO+20HNKIhP8zq0rSUuxJEXdv8GOfB3750B7OouQQdLfwbIT
	TGYAVwxfCpYIcEEvOrWTgWnZgMZpXbTCHSnNrIdpQZ3pIJAQ29ZWK97pjCULpoLVhsG/K8XbOXw
	S2F8nK9QHywzqe9r3tnBYz3ciMqF+xVBBZXFnKfae+7BID0j+qJ4/y3k5VDrV2VHI1QSNTXJAms
	USVeRjNjp2txZq8Y0wAAjL44=
X-Received: by 2002:a17:907:2d08:b0:c4c:c997:8711 with SMTP id a640c23a62f3a-c59ea931b0emr347784866b.38.1798021904674;
        Wed, 23 Dec 2026 02:31:44 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm316412466b.29.2026.12.23.02.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:31:44 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v2 7/7] push: suggest a force push after a clean rebase
Date: Wed, 23 Dec 2026 11:31:40 +0100
Message-ID: <20261223103140.86689-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.13.g892ba88f26
In-Reply-To: <xmqqa4lwfiru.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <0f16e8e8ad5e2ad51c584054b693659b39a1ab0e.1797980313.git.gitgitgadget@gmail.com> <xmqqa4lwfiru.fsf@gitster.g>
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

> Is it necessary to create and fetch the other24 branch for the purpose
> of keeping origin/feature24 stale?  Since "git fetch origin main" alone
> updates origin/main without touching origin/feature24, it feels a bit
> pointless.

It is there to make the new tip of feature24 known locally. Without it
the push is rejected with "fetch first" and never gets to the new
hints. I can add a comment to the test that says so.


Harald
