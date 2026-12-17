Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488276;
	b=coUCY/VRDiTXhXOxHLsBcmegSk3iBFJUZ98e0reNHUyZniLoTvUtM6Pj1mAe7AuCdDIK
	 c4+QA18iaK/QSGCCQrbbMfKVwufyFMG6RuBOsNytbGYg1ktzgOiat3AouYMvw0USBLRDm
	 IIsNzlfa42oS5/wK6MVZgcFumghZy39OTzWMtlVEUNUAJOogiXBBe9mWkcPFe6IelphP0
	 yPpraO0SxDa4iFCxXNYVqsZIVAvuTMp8pZkt5yGFMquRuvktfBBsUNE/h2DxwmjCSRyrA
	 1huLq6/BDCvpw5jt9dxavFdIMs2zcbFei6rKQqcR+nlQFWUQn/rINs4a+H7yQ3N4VGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488276;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jFGQ5RnZdaY3owpt3bEqmJIPl0VqNj2EMATj1jvjL24=;
	b=ye5OJydhqDVYBkwttqM77a7AyUOMwVEOuR0/3jMCk8gP1RvgdcE9/JdONFpAZ6EMTPjb
	 RhUKt+9z6/hNZB0wnPY5XmtmPSSDP5ixq3MPlhUKbeqTShO0pScnAmE/l0A8bw3VwYXUN
	 Kg7F3RRHCWvP48siDu3A3IzQ0Zfj7XmojbfBmeMFo9ehinOuKUoZYeL2boY3wJ4EbFnTL
	 WCK2CSsE8WCw+Fv6zQkHaf0wGGVIIR288oGsAJZJUWg/u4GcgahatM8xULDnJPtpNbjAT
	 qxWoqU2eIYjjdNieYqzNfobc6JcGTiBx2kJRNnqhNzqc7YvD5QwPCEnzF5Ak6f3xn4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AEjpfhkQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WxlpyUFD;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2217606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AEjpfhkQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WxlpyUFD
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 059E71400197
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 01:17:55 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 01:17:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797488275; x=1797574675; bh=jFGQ5RnZda
	Y3owpt3bEqmJIPl0VqNj2EMATj1jvjL24=; b=AEjpfhkQ+LCiQEKiXvO6GWPz1o
	14/b9KKY2EiwHsHhIP1t90yUgEEMuDm+hqEQxSFSi3AaTk8f0PKGvN560CXpvux3
	0UV6VPheFdYc1VeoYeo//k/SkdWZaONVxqqc8Yx5zRoA4aDszkkjp7zxB4YVjEk9
	bnkxc0FEwuLCtT3dr6vXgw1q52lKfrElGfhLQM9F6tGARSsG8OAjR5fN5p7Sn+w8
	NMBLmz+WQ1w0A183P3aSyI36VFSP41FRNBE+i6ncDUhRUG3oDrWkgdYZqt1bxkoJ
	GCw3I2zlYIiX3eJ/TWWxJOoZijN5RuWAN5S5oytVRRRHASe+9bYm4a+611KA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797488275; x=1797574675; bh=jFGQ5RnZdaY3owpt3bEqmJIPl0VqNj2EMAT
	j1jvjL24=; b=WxlpyUFDtqxzF4aXVrLIRy28QnZHiOrFAlyU38GB3usJInCSeBe
	7+3LPXJXxB044Yd7oGLpLqMT9kHRD3RzOdrcV8y+z41/lnRotXBy0wi7ccIADeHE
	69beCuzWjBcxXXRR/n5L8ZOvMHOVaBnqzD75/cNtl5mRsJCpbrawCJ/M0BcUIDJw
	JSv7SKEnoPy1UKXffK9Q8u00uxVmBe69/AY6odTtpi1GJb1sW8OoaOXggZoG9L3n
	pAQAKk7BLSBBWms3yExeJp6GOiT4gO/GBkOqhqw9WFEOavf9/pZtW06JqrOsmoGw
	d+Ekt+LroE+ioyUDyTeVh6FROTa9/MyW0Bg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797488275; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XP3Jgs4NNTGsrWTqnEC5oWrmslUhxSfHGvjE8eDH4kzFTDh
	00v4VbGbidcKXvVbBJXlKeEEQAvj001VbLzetgceyaVFbKC0YW79YiU3a+2P2RDz
	fEhCZbjdNOGHRtJPqRYow+x0qXIUtZM9taTSih0t7zmUwimeVgYi2x8+7J03jY+y
	RekigWmYbcd54sGRkfnRxtaJDFuzeONbvU4TLip9tTt5emqle+igwa1Rs6tDiDcQ
	GuRrbZ+yuue7oxTJRkdo1wLi2+WvGJDosAb3hAqA71Vp52oreKoUTwR11RREJv5b
	BSasYDJ//seteBZSvz+prFY6UnnuA3nhnFAO4Jw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:QAaYXbNOTtOgwV8w4C69mOSNcS6lqIHb9PIgWh9lCYA=:4SPshUQgZuG9ajmkFSxyPRAkFTi3m7uM1ratvB9oeiI=;
X-ME-Sender: <xms:kn4ja2UvLTEP2gwwPwJ-kO0Fq9IA1FKOspHkEKr0yVtnk47H_lkc9w>
    <xme:kn4ja5msHDN8kcgXo3lRoUNqCg3O2q-M28otwgl9NKBHhykkwM4FaMz59vyviUaEK
    GWvePPMHj0wvamuPUpdLUYs0SKgzoSYsUow4bs6c4C_MezeFwLQqhs>
X-ME-Received: <xmr:kn4ja_YAPb91gSJYxTiZnL6oUTTJmdTYzDZwrC6meVo2s0SbAS_jhAsf8RjOeiaP_PxDjglrSdNtaWe69CT_jsKo4ZKFe9WH9Q>
X-ME-Proxy-Cause: dmFkZTF43VkfuhVwpvrezTWQfP06AqomU7U2Jep29nJ7Jsdg0EBd+5OKevLj1A0Q/XSEql
    q++AoaB91tIIvwyN/fc29y22A/JtdnfukGBceyQoMH8ZhsUatrPlEw7bu3s/fLFIR4jBZJ
    kGXKRf7qw52DA7WONk2gZ0y7bfXNdxogyBUSPF11Zmhpvg408sMrB0uBlYJwHPubOMrDq5
    jzZFDJI/hFja0vm4Wz4XgVGf8wcC0dpia8DeuQbueXqVm91Jb5014A6coNR+PUWvkck+WN
    rMM1z4jKu9WRmNeNn4diUPIk5zm5vYtICqdhgX2UvWS+4B2DHEfO5fHk0ltuzoQiJRMMTs
    ImmyjpoCKPntUgCKydkphHF6SfuqjlO/zYpZ7YAeqAPesIV6VpSfFpzhp7+elJXVv4HkFc
    LGwVYKGngeJdr+RSSGcywrisZV2vFd9EogTmbYgaWuXs30JOmBBptrNt4fQ3H+KhRhaoJS
    7sveNG2lVZ3KVjZdMWgVPMZIxXqCpdiy/BWbZq/AliDe8vL4XwTiayRNX9ko7vvw8brpdc
    tjPSB3+mgJREs8HnBmYlj3y0Kiofj8x9UTwrhzfflC6JyDufcILS9iYJyATAAVOtH0SpEs
    DawSZF3w9CVR3IOhJ6xUFBSqo6phh495b5oMVrL3L/iDV65rBg+O3HewN6DA
X-ME-Proxy: <xmx:kn4ja8N6vksR4rKZvxCVPuPwGGxFUkjM1ECO06SbaA491IPfe_Cw7Q>
    <xmx:kn4ja8asalUoc5Ttv2TDZNmB7qi_ty8gBoIIvBjJDK4LfzSmyAv9qg>
    <xmx:kn4jay3Cw37iIo0_mK17b9BeudWKk_hfX7JRMnkB9s9wVcai6YxjTw>
    <xmx:kn4ja6cuNWn854lrw1Xkxa8BkqK1eyZTpR2rAMGpAidjVPoUJROhhg>
    <xmx:k34ja02aRpRP4k9vMwIH0yvGMU27iN7dp5Cuty6zVqLBfEb56by12Z60>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 01:17:54 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ophir Bleicher via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ophir Bleicher <ophirble@gmail.com>
Subject: Re: [PATCH v2] difftool: handle invalid paths without crashing
In-Reply-To: <pull.2503.v2.git.git.1797428047672.gitgitgadget@gmail.com>
	(Ophir Bleicher via GitGitGadget's message of "Wed, 16 Dec 2026
	13:34:07 +0000")
References: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
	<pull.2503.v2.git.git.1797428047672.gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:17:53 +0900
Message-ID: <xmqqmrq4sa5q.fsf@gitster.g>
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

"Ophir Bleicher via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Ophir Bleicher <ophirble@gmail.com>
>
> An invalid path can cause make_transient_cache_entry() in
> builtin/difftool.c to dereference a NULL pointer, resulting in a
> segmentation fault:
>
> $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
> $ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
> $ commit=$(git commit-tree -m BADCOMMIT "$tree")
> $ git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD

What is hidden in the script is that this creates a tree with an entry
".git" that holds a blob, and that tree is recoded in the commit.

I _think_ you do not need to create $commit and instead run the difftool
to compare $tree and HEAD directly, to simplify the example by one step.
Am I mistaken?

> error: invalid path '.git'
> Segmentation fault (core dumped) git difftool ...
>
> Check the cache entry returned by make_transient_cache_entry() in
> builtin/difftool.c.

What is probably missing at the end of the above description is

    ... before trying to use it to check out the path.  A failing
    make_transient_cache_entry() has already emitted "invalid path '%s'"
    when it returns a NULL to the caller, so all we need to do is to
    return -1 to our caller to abort the command.

or something like that, I presume?  Note that I didn't actually trace
how -1 you are returning is consumed and by whom, so there may be some
other steps that leads to end-user visible behaviour that you may want
to describe.

> Signed-off-by: Ophir Bleicher <ophirble@gmail.com>
> ---
>  builtin/difftool.c  | 2 ++
>  t/t7800-difftool.sh | 9 +++++++++
>  2 files changed, 11 insertions(+)
>
> diff --git a/builtin/difftool.c b/builtin/difftool.c
> index bc7b2ea443..8208ade472 100644
> --- a/builtin/difftool.c
> +++ b/builtin/difftool.c
> @@ -336,6 +336,8 @@ static int checkout_path(unsigned mode, struct object_id *oid,
>  	int ret;
>  
>  	ce = make_transient_cache_entry(mode, oid, path, 0, NULL);
> +	if (!ce)
> +		return -1;
>  	ret = checkout_entry(ce, state, NULL, NULL);
>  
>  	discard_cache_entry(ce);
> diff --git a/t/t7800-difftool.sh b/t/t7800-difftool.sh
> index 0079aa9da4..156ea46c47 100755
> --- a/t/t7800-difftool.sh
> +++ b/t/t7800-difftool.sh
> @@ -929,4 +929,13 @@ test_expect_success 'difftool --rotate/skip-to error condition' '
>  	test_must_fail git difftool --no-prompt --extcmd=cat --rotate-to="3" HEAD^ &&
>  	test_must_fail git difftool --no-prompt --extcmd=cat --skip-to="3" HEAD^
>  '
> +
> +test_expect_success 'difftool handles invalid .git path' '
> +	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
> +	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
> +	commit=$(git commit-tree -m BADCOMMIT "$tree") &&
> +	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD 2>err &&
> +	test_grep "invalid path" err
> +'
> +
>  test_done

As you showed in the proposed log message, crashing difftool without
this patch says 'invalid path', so while it does not hurt, it by itself
does not help detect breakage.  Expecting a controlled error exit with
test_expect_code does differentiate a difftool with this fix from an
unfixed one that would segfault.


Now, in builtin/difftool.c, checkout_path() is called from exactly two
places, and upon receiving a failure, these callers give identical error
message, "could not write '.git'".  So the users will see double error
messages, e.g.,

    error: invalid path '.git'
    error: could not write '.git'

or something like that.  I wonder if that is what we truly want, but I
am sure that it is better than crashing ;-).
