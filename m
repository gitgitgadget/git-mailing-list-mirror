Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598333;
	b=y68eHmCgxNos8IGklGt0wLh9vMH6An78KDhk8xhAV468R5MX6SOdfo3bHHve74aObkro
	 hg/VS7irRweTPgvLZ95NkT7W3dJzA/IAEFGNXfw4xWfwrFik1bMQYhtJyc2BdEQBz+gJ+
	 yKw5wl/MejzXtFwz1+8LxOpEToe78Ob+cuiEQuDuFah4gL5PTvJrt+R1hep3aDa0+P060
	 +iv3NgOQIP007/IYXrPVukt0AA5suHsYqk1Yku/pZO9vKuMtkH3G2nXwTF/tFG/BIxs8C
	 Swn+KrzOwhBnHR6ZiTfpgRZsRcsoresjyHqmVJfHC2DPtVXI+c+U5wEWihcDe1cjeAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=DVHbU5E6pOhlPkkQpnIGfm7RswaU5xDtbI1VxZ3E1pQ=;
	b=4aGWRlfxSUZYcm7rcZlEDZ6rf+bmaU6+6mtJdvahgrzbET43t0rKj0dvhNQKTtnhx+bl
	 NO7ccQgwUKP85JO4csmt3f0YaYYBKxt3J9ABDh+HTLFjTGjZ3uarMdO3zRcx6strMhBGO
	 xBnqJHAhJwMIKrJGlQIhPGn2NGnRykDAUv0hEsgGZ8TOOVfMzShqwmut1Jpp6kfn2w/FE
	 G1S5URtStOeQifOBmdoO19N7BFeblb9xt2CElmKF9oFZLPnYRQXcee4ynFKLDskmufP1F
	 ocu91BiitpTGluFKcWE+vCB0+0bTNL0XLMIn1QV5GaMKuYkJKf3BOSgiArHPL5pnRtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UZTJESJK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="ws+HhO4/";
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC9B606A683
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC9B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UZTJESJK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ws+HhO4/
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D32E014000E9
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:31 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sun, 06 Dec 2026 18:05:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598331; x=1796684731; bh=DVHbU5E6pO
	hlPkkQpnIGfm7RswaU5xDtbI1VxZ3E1pQ=; b=UZTJESJKTFVsGdKrhgrNTd6nGP
	leQr6Ciq8RL6KDtCnimlINw6w3ToAmQfOFuE0eO/qD+qg8zdvqobw1eafCi4V5LO
	FwQuY2CIcynvsVmA7f6F79ObaYDRyfYR3lqjkJVB3UUYB2ny9G7UcqIGtTc/326V
	4p4T5gj9OxMtD6QWg9C8b4m9UTfkE9uVz+Agvh9bVxtXVI/TeDzVZUcJdC+8Sc9T
	GVSceGHT6k9Vkv9HmQsdjEFP3JwCm6FkPvYG2dXHYiS3CjkOrCvHaliue2tbQBYa
	jdro/kEsKLs3t6SXa58JScsLV4hirbOFWx1mQXvfInFYNsSvZ8yV8ELR7tAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598331; x=1796684731; bh=DVHbU5E6pOhlPkkQpnIGfm7RswaU5xDtbI1
	VxZ3E1pQ=; b=ws+HhO4/FNqXmupPWBU0RiEDQbASZ3Khd0gnNUD/Cc78lqyftq9
	BNO2gihPvId2QDxHBLlzXHUd5ExOwFNwSgFX1JXBfhhHhQp+aUDwwq50NqFqvQCp
	Ky8KZXyGJNJJdHVFGd4O9Q5vRqe4Xu9inRgNSVJKaCKNtKW7+lrSe+kORDMw5Ow9
	AL/5WrE3LVHVkMNX1DED/k1XLtXwZAAqLG9a5AZZP9sT5UoBDi4rP1gvG6ufdylg
	fxYniVcDPm+fosxb0qOaNI+hytIwoPDHpc6e23VCZwSijVWNebitzUr+/5N2LPDQ
	o4fNrFhXr2K+E2m4GZWGx1Gj65yKRcLDmvA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598331; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZQ+0BAfCPeVA1F9PAJzE1aKzsk66SCXweG6Ncyb3IwXhGNH
	aEoG3wxsnHPV6+FPaO6Hvef4V7Gn5rsH4oyKtXPBa3lYVtV6gObjZ5bqITQz3BFE
	1jFTyfF9dVk1Kq23Zq84DNYU8Dzd0ZGn0zBVy40ma+s/pj1HvR76FKRPE+Ze/S+5
	MptgZx/Qq0gDlP9N+JHxTJuhRSptsnpq4echeBkPfyfkBgc9NXQ8cAnRZBShVp0s
	hwYFOBdOG4Nrx0ujYPaXBKG+/eT8xzYpTaM+AbBMXk38TP65Mgw4hHNtiNIe4tPR
	pEKjVr8jtyU3JIcwa0IvRy5lagbrLGL2nFBMaEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0PpwgBd8sQB6dYn4t3X8iZWGMAYLHorGjHouectql60=:v+p58keaoEHU2w8pQRNuTFgLxIuxQCd9anZvdUF19C4=;
X-ME-Sender: <xms:O-oVawkBzXM5oaoj2qCIX1JhZ83vI0PqcQkypsW6x1WmYYHBBRajag>
    <xme:O-oVazjI9DaNtJ4uJAYaXtl9r7KoNfLuieLfYCGb3lAVb2IeTXOrvcdZf87HKkkXY
    nJO11WVsHHvcPT8ZTeZFt5mtzChuHZMNe-ygGhh7wDyOM7h40hdluY>
X-ME-Received: <xmr:O-oVa4fqfr4u__FIYf1EX1uWt9NTHQcdZZ9EtJXOXP9VKlYmGUoIVRk1nGVxpAs_uY03KxVq_z4iWqPuoHrPV-H4I2Tb_sPMLkxH>
X-ME-Proxy-Cause: dmFkZTGj/LqbjboOh6ln9USdp4bf5TsK4GFCZKSPqQQR0DgmzmnK/yCzwYC4axQxOc80ni
    ggsmKH5wRE4Fmw8Lu4p5GgMMWM+Qg+NROhbOEtAsaGWnvlIq/vTtE5By8wCVrIOeStjZVT
    X1LdzjLhuvqw1J0F8g2r4dSxZsu64jKUOcEH3cLOHpZp1483zsPZpXPGDkVpqvRt1U5OIL
    3Hj3D0Huh48zIwwjWrGN0YoaOynnI9xjCgEROQwnZRhOonAXmPim7UWipwb/Jw7TwOeeY8
    5OqsNOqMe4nfltloByn5jeEll9yrCwE7HqIUwriXEayqkie2uTn5/MigCFWdmJRKVfYooS
    on0o+iFGdcq434qRay08ca95v4CFc/CrIZmjx/w4dllDpwStYwiAlOP0KU1iL8je0jMdTR
    LYVmz1PmGnEJjjHE9CaXDgLrQK1qKz/7I4gxLNx/yJ7n2hqKC4l+oWNhJKLm+9uFmvcqGx
    CHKDeq5rHuNpB8fqQI4Z+ukRIATG02E3KwZMj1+459pENPaxyHpgzWB39OO0ZeOrkRWoTA
    M3WYM9lVemCEn+ubo+7/xMVJoT3Z+dRMT6FxrbOFaTKvUDxfIsmQhQzTltaJ/oC/2duyhQ
    8ZTb1xjLdEhGocQtPQ+GH8Fu5/6HXr9TYQ5rs86P6bT9o6qGcPecCm6IPMNg
X-ME-Proxy: <xmx:O-oVaziVIE3B0fGin-Sr4O2dX_R7c6_AKubo4cv8CANIH0i6OV8j2A>
    <xmx:O-oVawyoBaOiMPwzqMDcZVgszw2D25Rv_GJPtN_EvSwbfWg5pKkjnw>
    <xmx:O-oVa_Nzo2BrHOGHj-By8GaqaWsXxH731DTlrFAzXEGTI_sZ4Nuz_w>
    <xmx:O-oVaxUn0asMf7oSGfjNj_YX3KrvPsAb8vedA0B2mKgqsN8xn4md_Q>
    <xmx:O-oVa8xhyyn4-h2BP1GBybnTQoUuVgf5NFrRhQDaz_GA71ZueamY7mSW>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:31 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elvis Pranskevichus via B4 Relay <devnull+el.prans.net@kernel.org>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Elijah Newren
 <newren@gmail.com>,  Elvis Pranskevichus <el@prans.net>
Subject: Re: [PATCH] diff: honor --no-optional-locks when refreshing the index
In-Reply-To: <20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net> (Elvis
	Pranskevichus via's message of "Thu, 03 Dec 2026 11:32:57 -0800")
References: <20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net>
Date: Mon, 07 Dec 2026 08:05:30 +0900
Message-ID: <xmqqmrqif1s5.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Elvis Pranskevichus via B4 Relay <devnull+el.prans.net@kernel.org>
writes:

> From: Elvis Pranskevichus <el@prans.net>
>
> When "git diff" compares the work tree with the index and finds paths
> whose stat information changed but whose contents did not, it takes the
> index lock and writes the refreshed stat information back.  27344d6a6c
> (git: add --no-optional-locks option, 2017-09-27) taught "git status" to
> skip this opportunistic write, so that tools running in the background
> do not hold index.lock while the user runs a command, but "git diff"
> still takes the lock and ignores --no-optional-locks.  Fix this.

My knee-jerk reaction was "Whoa, isn't this solving a good problem at
the wrong layer?  Surely diff would not be the only command that might
benefit from being able to decline the opportunistic lock", but of
course this simply builds on top of the work by Peff quite a while ago
that solved it at the right layer (i.e., a new command line argument for
the "git" potty, and not as a command line argument for an individual
subcommand).

> diff --git a/Documentation/config/diff.adoc b/Documentation/config/diff.adoc
> index 1135a62a0a..9a8fae2f3b 100644
> --- a/Documentation/config/diff.adoc
> +++ b/Documentation/config/diff.adoc
> @@ -6,7 +6,8 @@
>  	contents in the work tree match the contents in the
>  	index.  This option defaults to `true`.  Note that this
>  	affects only `git diff` Porcelain, and not lower level
> -	`diff` commands such as `git diff-files`.
> +	`diff` commands such as `git diff-files`.  The refresh is an
> +	optional operation, so `--no-optional-locks` skips it.
>  
>  `diff.dirstat`::
>  ifdef::git-diff[]

Looking at 27344d6a6c (git: add --no-optional-locks option, 2017-09-27)
you cited, we notice that it did not add such a comment to the
documentation for any of the individual subcommands.  I do like the idea
of describing it by adding words to the "git" documentation (below), but
I am not sure we need to add anything to the "git diff" documentation.

> diff --git a/Documentation/git.adoc b/Documentation/git.adoc
> index 1aa0608bae..82ceb8771a 100644
> --- a/Documentation/git.adoc
> +++ b/Documentation/git.adoc
> @@ -1042,8 +1042,8 @@ be in the future).
>  `GIT_OPTIONAL_LOCKS`::
>  	If this Boolean environment variable is set to false, Git will complete any requested operation without
>  	performing any optional sub-operations that require taking a lock.
> -	For example, this will prevent `git status` from refreshing the
> -	index as a side effect. This is useful for processes running in
> +	For example, this will prevent `git status` and `git diff` from
> +	refreshing the index as a side effect. This is useful for processes running in
>  	the background which do not want to cause lock contention with
>  	other operations on the repository.  Defaults to `1`.

The description of --no-optional-locks is deliberately left sketchy and
is designed to redirect readers to this section, so adding 'git diff' to
'git status' that is already mentioned here should be very much in line
with the spirit of the original commit that added the opt-out mechanism.

I can see you tried to keep the changes to the existing lines as small
as possible, but ended up with an overly long line.  Perhaps
distributing the words on these two lines across three without affecting
the subsequent lines would still achieve your goal without introducing a
line much longer than the recommended ~70-column limit?

> diff --git a/t/meson.build b/t/meson.build
> index 1cf1d95f70..88ba38b027 100644
> --- a/t/meson.build
> +++ b/t/meson.build
> @@ -527,6 +527,7 @@ integration_tests = [
>    't4072-diff-max-depth.sh',
>    't4073-diff-stat-name-width.sh',
>    't4074-diff-shifted-matched-group.sh',
> +  't4075-diff-optional-locks.sh',
>    't4100-apply-stat.sh',
>    't4101-apply-nonl.sh',
>    't4102-apply-rename.sh',

Test numbers are a limited resource, so I'd rather not use a new one
just to house two additional tests.  It seems that the original one
added to an existing test file.  Can we do the same?

Thanks.
