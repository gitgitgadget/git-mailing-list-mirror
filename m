Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798545391;
	b=gYXrAUz81Qryz76Eu3zlcB6Kygs9cXPVlUa6bl2yrjPmkGTXn2315DuI0LUO15FeaKdc
	 DnnPUIv5agWUy4+5S2GdHGXsBQfafw8gjkWAfXrF9bZ3V6u2RHhSoxofxYn+cOcN858RX
	 KuHXeQKq6UzPiZEvFvy7cZbYniS13rFnVTBaFUEBYU4HOufP2L3VMQpaFiZUXJijUQ//T
	 aTiGm6ezvyYG5l1RnFEA9rVuv3jaatzBXBF8D5kUZmTtg6zvmxpekp+IqYDb+mDtMFNEZ
	 3dSKHruTcKqR6QqERHP0fGeJ63G1MuPwh3qh8dMBZ6jpwlX3EMenoCszNr04sXRfvtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wYj7kpp0u0WJXcV3pL4slALb9ZWtG/OfQl4Fgbh+xf4=;
	b=FVcqZP9QWaZXK7WcnRJJJ7fjrrTjh75I/FEs+nvZCa1MbgU5kTzm2ywmDGjNZ0LATJL+
	 SFN8b9DKDyklpb44luBfjyldIP064MGp9Y757NhBIqvfvY7DEcj/2Mqi+H3SncCwIy8WE
	 5ZLD0/msNPFwHzqDB6heAsDT+MhDuZx4KXHqT93IczDT1pOGnbYtpnrLVx0TNnrkXtsor
	 E973rJHBww+U4QEK80HN79P0hAAp8K7FnQdv57dDTxJW29ZTEO6F5tyEoeCvvtsX9k/8Q
	 xi5EUy4GR2YUrKs2qzhD0b6ZOcTflDvQ/JPpK5GEYE+CYg8HVmeBoVn5J6+WFkvZcaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIAv+XkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F19606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 11:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIAv+XkZ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so8129661eec.1
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 03:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798545390; cv=none;
        d=google.com; s=arc-20260327;
        b=PvqVxJYAnQEgUasx/Q4QsWvSH0H3jMx9IYOkDddUIGjTWPQjgxmnmwbDK0bIHvGavk
         uDi+lNrGqb+frYWdDibDVPXISEfkrvjM3as4tNtfNVyumndTxT+KRyt77U6fXn3GzOaU
         lEekTj76AzExsqUiAynkcGrkr+K5yyrCbFJks719KvhNFFxQJC2xWDyJ0B7Le2brvge9
         y8rZdLqLlQa+hMUPelhPuHH3IIhuIjME8eGe3JL34cV+PubijTahEOP039/y2tjn7/92
         UsFS3/nU4vLhqA6txs7JA916aWbGqv2orzCtXKnATO5u0vWp1mgQXPexFn72QzxYk6vh
         4V+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wYj7kpp0u0WJXcV3pL4slALb9ZWtG/OfQl4Fgbh+xf4=;
        fh=kM6odkf5PU6Sb3fXTdWgXzuuHpI3LyYqUOdWFiayVsI=;
        b=pjerUjit7I9k1rmPxXReXakW70CeeiIjoO0ay40+VgCsMN6KQ05RVugIaPpZRzy4u6
         quGfnbrSosLFOt0akL7jhLvoM9be6LkZnr/GjKVUeN1n5qoGyvkHUUmAHpBYYvyLctHQ
         +XVvgmgYjnxZ+0bIMslR7lB3QohKB6B+fjPMyUbTUgBr+5iA9fuRuOQW66SQ6B6oRwof
         u6zLq7lr9zIsl9NMkAfgs9y/MwMCbBjtL4BNuOoua3kkM3haP1Ybn1Uxuir5j7njVI/i
         YUp2MnOxSJi+1zWeoXPMQrvNEOffGDvaBorJJbHFxU196gq+qZ6E+Bx3SktxRAnxMwbM
         wY1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545390; x=1799150190; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYj7kpp0u0WJXcV3pL4slALb9ZWtG/OfQl4Fgbh+xf4=;
        b=NIAv+XkZppzKVx987m9McgfbcQNAY7fEsfW5i69JXKU2jukSwMei7Gv84FFFOkxaux
         nnU4DcLaY2U33zukTMtUuTlH/FVd1Cd02Uo5biKCo//mQe1NMDEvICqhER+Hf3U9hexV
         JXrqDtbzuQ4ghEGz/NGkvSTwijk0lLoct160kJ98ZsqhQhbNphrUPwmkqc1OdcmxKyu4
         7IDS4zNH3wThAP+WKS48m0Su+rIpFdSGjUSbTq8a7rzxATnsEY1hHyNsJUS/tUmvl6mu
         zZKRDy8anDngBd7NyXfHqzIYqAHpBQ72EhPZvjetR8BJiIqfUOhNjj7SMSW7UR0N9/Ju
         heXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545390; x=1799150190;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wYj7kpp0u0WJXcV3pL4slALb9ZWtG/OfQl4Fgbh+xf4=;
        b=N8HH3PYzRpsnsE0lizAj2oCixdLdcGSjR56Ik+sY78RRJGIGbXzPatPNHukFQJJrAd
         4NukVP8gkZAw86seINsSz+amBevuY1sguvE8O08QYKVMW5LQ/3gWTc5fHwUBMOxY6JQx
         TsV4zAJmGAyxADuBpRhfIm9XY//zMsOBduYSfv0UFO3Oop42dsZwCXAl+HyHS72HOZoa
         CX8pmNGaNaT58IKZmbwAaUmL7BWNHF8eNbNpvt7x3M3EvvPcFmgEdQx+78Z1ZabdjaN/
         +4YV/BGsHEcYzh8GRXxfXmU/W3ghf5XGOw38FPvKIgg8q3EL/JYfP5H6nbXyF+gxPkAk
         jmaw==
X-Gm-Message-State: AB4q+uF21qSbK3GO3+fmUpY0K+Iqfp3P9/RpdxelXLsKKUgMwSaXQwDO
	DcTNaXuyYoYheqHHsJ17tYQU15TJ1Zg7LzHRVnJKxS4aZ6SDG1NZqzXyCEJNms3qL07Z1HJyxRF
	o69ftjB6TK9JWJSmQW/Bs4tWEqSz/mWs=
X-Gm-Gg: AZFdTZcjOX6A1nPloWmKotB/efoak3stSk4xvtJhi8EgibxrBzhYngCURKyvOfVN02l
	x9y23L+xdjR0Pu88YQKebIV0OstlHQVGkIwESD01gywsR6E5qmehCWRmfPNxcMtsyXZa19J1qa7
	GClQZk/v62cCCUUc3d1wYm0Kjwz6yEizJZw/b0LRxdiXFS86q0AvNRNJfswyKECyhHQV8ruE7fl
	qfi7RljC/kK+1i4FNehNQqyrdcnmwfpJb0yrnis3s0/dFxYCH3o1QFJyjgluxQTeo2Yvm+ib41E
	ssSgztALBxvHrFu9nIF4f8aY38YI/xOx7wu4KK7M0o/IabslAg+fQLeml1Y3C8Iq78BVkTo7EvO
	OF8JpVsbbIkrcdAsO2vxiYE7biEG1NHMHFR15oHsLamWZUCRilQDPi1yMHZ4IKhpaENVmFbbJMa
	CVMDU5L4qGON8MLg==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr33120133eec.32.1798545390092; Tue, 29 Dec 2026
 03:56:30 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com> <pull.2391.v3.git.1798522136132.gitgitgadget@gmail.com>
In-Reply-To: <pull.2391.v3.git.1798522136132.gitgitgadget@gmail.com>
From: Matheus Tavares Bernardino <matheus.tavb@gmail.com>
Date: Tue, 29 Dec 2026 08:56:27 -0300
X-Gm-Features: Aa3M54pe4bybb8Ij-cJ6SZK70JU4GHisZC2j-wO-Lgakp9R-MKscec3FkYz5AzI
Message-ID: <CAGdrTFhH9CxzWGPco8AGcBUEF_hE3Zcc8mDzzPQuZc8drQ8PDA@mail.gmail.com>
Subject: Re: [PATCH v3] parallel-checkout: skip lstat() for files in newly
 created directories
To: Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, 
	Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>, 
	Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Content-Type: text/plain; charset="UTF-8"

Em ter., 29 de dez. de 2026, 02:28, Alexandre Zollinger Chohfi via
GitGitGadget <gitgitgadget@gmail.com> escreveu:
>
> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
>
> Before queuing a file for parallel checkout, checkout_entry_ca() calls
> check_path(), which verifies the leading directories and then calls
> lstat() on the file to check whether something already exists there. A
> directory that Git just created starts out empty, so for the files going
> into it, the lstat() normally fails. For nodejs/node, this means about
> 48,000 unnecessary lookups out of roughly 52,000 files.
>
> Keep track of directories created during checkout and skip the lookup
> when queuing regular files inside them. Before doing so, verify that the
> directory is still a directory and hasn't been replaced by a symlink.
> Forget the tracked directories whenever a directory is removed.
>
> A directory is only tracked when our own mkdir() succeeds, so this
> doesn't depend on the checkout being a fresh one. Directories that
> already exist continue through the original path.
>
> This is safe because workers already use O_EXCL when creating files. If
> a file exists, whether from another checkout entry or an external
> process, the worker reports a collision. The entry is then retried
> sequentially through the existing code, including its lstat() check.
>
> The optimization only applies to files eligible for parallel checkout.
> Symlinks, submodules, checkout-index --no-create, and checkouts using a
> single worker continue through the original path.
>
> For a `git worktree add` of nodejs/node, the results were:
>
> - Windows NTFS with Defender, 8 workers: 17.5s to 14.2s (17% faster).
> - Windows NTFS with Defender, 4 workers: 22.3s to 19.6s (14% faster).
> - Windows Dev Drive: within noise.
> - Linux ext4 under WSL2, 8 workers: 1.71s to 1.64s (about 5% faster).
>   With 4 workers: 2.07s to 2.00s (about 3% faster).
>
> On Linux, strace confirmed that the change eliminates 48,063 failed path
> lookups without changing any other system calls. The single-worker
> control showed no performance difference, as expected.
>
> Add three tests. The first creates two colliding entries in a newly
> created directory, with one written sequentially and the other queued
> for parallel checkout. The second lets a filter create a file that is in
> the way of a queued entry, standing in for an external process. Both
> verify that the worker detects the collision and that the file is
> handled as before.
>
> The third one replaces a newly created directory with a symlink, and
> verifies that the next file for that directory is not written through
> the symlink.
>
> Assisted-by: GitHub Copilot (Claude Opus 5.5, Claude Opus 5.6)
> Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>

Reviewed-by: Matheus Tavares Bernardino <matheus.tavb@gmail.com>
