Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408895;
	b=1UC2nytwoj/WabaCn9DuxnHYyh1Hf3vJ8i62W87J/gnAsACsStEbXJoMBTJSb10VumOv
	 p3MuDgJ6ajpcZ6gF31uVNEwg7RMHDX+ojeXsljypzHdb4FRYYofUMUGMeM8rqwun+jUr5
	 CVR12Dvrr6bTdo+zeWnHG1qfWxwV2XpKgoWJfYibViAyihz3q2YBXziBx5q9ZlGpaRaPh
	 qC7DW2zhiNzqHpYJBweomM01B38Yo30atyRsmajEe2ewbZy0AcxXwvz0himHjfOB3tiM6
	 0Yp+qm8ZzydYqqDXmwCQdpicFYLapp9zu7sbdxRMWdNf7L5N3xukzvKnKes4yt+cp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408895;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0BUjqewQXEEWdst4ajQJ13RC75hzYVd6UWXa5HFUg8k=;
	b=onAbVO2hYub37jxuCRpNs7JKvBBGqj7t+IrHkYyPhoHoZijrhB3bSAuV4nW/aQAhvmu2
	 /PwQCvBIgnDdKNX1XgGCgGgsVOw965ZrMSI8p87rCP9BVZTz3/1YGCI6UBGbUD7wboCcx
	 /irFgWX/h3KRF8Um4yo9XKx7Xv08Zt28tHYAld2/8jKdjwoVzVj6DlBFnFjRZwZn8Tjse
	 pJYhhZ6fG+VneF39EgZ7Cw8AfHyREAdzhqi+pMqwJwfVadJrkMqJnXNNE3zgbdkHolb97
	 2EXl9zUQxe877AIfu8L5DE3yA+7QUACR4hCFN+oZ3pAZaFlc7E3Cq/YgXtpkpFi9lrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pozxJIqy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2v0qWrQ;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042D8606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pozxJIqy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2v0qWrQ
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 22BC514000D8
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:14:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 16 Dec 2026 03:14:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797408894; x=1797495294; bh=0BUjqewQXE
	EWdst4ajQJ13RC75hzYVd6UWXa5HFUg8k=; b=pozxJIqyuMd8VWNhb3XLzwdSjy
	r5xGyhqXXJXJtdEWApz5cLX8wyN38/Xz9Cq6f+0R9oph7EslIQ7SC66CWGXpToD+
	GdYUR68qneOPjMkjjSzZ1YdcbyjIaMMEMSKorFHCrFDObpcUtXsTjKAk7ihlisda
	iw4To5cbiBQ3c/v3TCYTLGhJiBbv1Zlw2vRUPExeZi+pZrAYbZKdnPX40Gb5zX9d
	cUDYn1F2p5IVJjsqKk/QsiivR0lZaBTamgHTFptUO/nL2+FNnSsYCUvrcHGKhHzf
	kwbgPN5adELLXDaDZeWndyDxDTQEX84Ifa8hrSZtNpIZ+dohddzKAkSjLJsg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797408894; x=1797495294; bh=0BUjqewQXEEWdst4ajQJ13RC75hzYVd6UWX
	a5HFUg8k=; b=V2v0qWrQ4WD6Ecis7SoE/ZTaJ5ZtwzlWnAQnNJMdocNtg1jMe9u
	qZ92I1m9W7Cz/ZB9TmmnevtUdGnybVt74Dyg8y/7WwcUg9jYAg1k0PbvzJAUrggg
	gNl8X4cWN9TXr/kFPvN+1N1anwcvxz26RwQve2Mmp7q+eCIAxwcSsBCi9k+UBRZ5
	pdi74Uff0DV28hfRRIH8sYffqbXzViatpErAZIveO6hSbQgx1kcc9zJosxLYNliE
	CMtEOYEy5yn3Okfyo+6VQPPV9WyciXD9vWeTjUBnFegkX+SxuG5o/AtlGaqhkee+
	e345hOKP8ZpUzzscMqmNKjco4L+yBmuj6dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797408894; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BLI1KoC/NFXZXCrqdo8R3spIrNKAnrp8wGKltA4sGttfTjI
	9li/gZOMMSrUtu9CUKOw5QlV1pB/E6EEXV9k7+lCKDblyhNFYSiHxydi/XHU9SFs
	ZEp5gDResGy4lo9DECkqBb8AT6mShnrijpTy+ZUIIT4sqjW++t1PfnoOqry9jzx3
	zKOzAVU+/n+5cq+di3kC+bocpb+8zNj+9QaCM92IyKaMQU5780Vs5XmScdq157/9
	W8wPQaNWBlbzQXGbhCvbodQuJ/8Wi2aD/QlDcpDhDwz4shtRVJ6XZeIqp+g4gMNq
	TtYlIe9AT9zOGls0p+agz/E8ig7B/2jWdFWVvRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qzSVeKmy1kY55mbg9n3IY9DWq1VDmznTVi799nlY1JY=:Vk+7Z7KTTw4VFlLqmf5kRmHK3nnBMHFkfrug9FUnMC8=;
X-ME-Sender: <xms:fkgiayOfiKEGmtIIYLfFSQjvPdczs_kJULUxeiaIhpU1Zr_t4FwNWQ>
    <xme:fkgia4YrO0aFT7nuRhyL_shFKScfvDL-0yEi1rrdZx3FFIUO94n_LDQ5nSK7mA_7j
    qHRMWKB4mgpt7SCVekEzC_Li0GJXhA_kQMYNo7a53-bHmy6yZNDNC8>
X-ME-Received: <xmr:fkgia2r0UZjyugkWBsy8zrn82UNE8q-j97lVPtIVfQtwASNKJlQe0OjF_EV9sbe9T1MYK5Y>
X-ME-Proxy-Cause: dmFkZTFotnv9h1QHCRJxtW/XSrbtTTHaVSIf0hX8jB/J7yIHnAiX81n6ShfsVKEMyNKfWG
    su8cvndm/3sivN/PBgMF4l1oDY6KJWJIrWbmGK40oEwCa2/Q911b/CREv2I1js9UTlpYMk
    466y1LmEGkJ17qGhaIMy+/zb9cPmq8LPSKQzk5q8sUANAPHkaBm5/HKN0E6F8xMZ57w1se
    Gmti/LX01jpS9KPvBvyp0j88ugkmvi8SukQNBNCDQ50np0zApH5Ee/s0He7KvOpltIG0FF
    1QTUtL9PYP0AMo/Rdzo3SsDlr4rpUs6tbx21rSXZuNrBpjgvliVkDx7mbbBQZ/d5LBedUq
    IKAr+HuPJKds8zx4RuYzynZ3FQYYpt8UGTuNnGI5wbNj1UKizI0vBvuiiro2ghKT/v41tj
    vn3Kz+fGNFNbBbWA4KDyoFTcd3oooAcKPQgKz41ZJgq16cFmnFk3Jmz3AXlzTocYg1FCdb
    M31+/IFB2eY04Z6BW7OBDaIw3MgnqRXUe25QNNnZMVleMo9WsJfMVmXBfL3Vi3nfoOOxb/
    T1JloeYsfBfRPpoCrH5vEzB60pyzK/R5Av2g/9lqDXolwxCJ6LDbDW8O/lng3UO1c5XgU2
    hMigKPWTVMamYGEWt1e1VDsZhZ1G9FsiQWnnYs6zkADPyJXtS3ef52DRWF5A
X-ME-Proxy: <xmx:fkgia8bQ_qLwg6vi57kxVMH976tPYr_ZdbyDHg5nONkO80BvHOiNug>
    <xmx:fkgia-RD-up4pO3cSxi6tG-hwt8yFmLyZdVnNX4l-qPzS5nuRvaf_g>
    <xmx:fkgiaz5BTz77s7iC-KAvRa1AQX2uY39bHr83RSO3piTgLz85zSqSqQ>
    <xmx:fkgiazyFVxOURvEEYoV4SXVQMFS6b2jS1tlAAdz4USV6wHxtSqNXZw>
    <xmx:fkgiay3MIwepgPNCjOr_TztsUKZt9c1bv9yx3R9b4RyBjp2LM1gCV3RV>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:14:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2b9b3048 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:14:51 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:14:45 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Ophir Bleicher via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Ophir Bleicher <ophirble@gmail.com>
Subject: Re: [PATCH] difftool: handle invalid paths without crashing
Message-ID: <ayJIZS3gIx2buK54@pks.im>
References: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>

On Sun, Nov 22, 2026 at 01:39:25PM +0000, Ophir Bleicher via GitGitGadget wrote:
> From: Ophir Bleicher <ophirble@gmail.com>
> 
> Check the cache entry returned by make_transient_cache_entry() in
> builtin/difftool.c. An invalid path can cause the function to
> dereference a NULL pointer, resulting in a segmentation fault:

Our commit messages are typically written in a way that we first
describe the problem before we describe how that problem is fixed.

> $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
> $ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
> $ commit=$(git commit-tree -m BADCOMMIT "$tree")
> $ git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
> error: invalid path '.git'
> Segmentation fault (core dumped) git difftool ...
> 
> Add a regression test in t/t7800-difftool.sh for a tree containing
> an invalid .git path to ensure git difftool --dir-diff exits
> correctly.

This paragraph here is somewhat unnecessary as it's trivially obvious
from the diff itself.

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

`make_transient_cache_entry()` already writes an error message in case
the path doesn't verify, so we don't have to write any ourselves here,
and both callers of `checkout_path()` are already prepared to handle
errors Good.

> diff --git a/t/t7800-difftool.sh b/t/t7800-difftool.sh
> index 0079aa9da4..9c79b2dec0 100755
> --- a/t/t7800-difftool.sh
> +++ b/t/t7800-difftool.sh
> @@ -929,4 +929,12 @@ test_expect_success 'difftool --rotate/skip-to error condition' '
>  	test_must_fail git difftool --no-prompt --extcmd=cat --rotate-to="3" HEAD^ &&
>  	test_must_fail git difftool --no-prompt --extcmd=cat --skip-to="3" HEAD^
>  '
> +
> +test_expect_success 'difftool handles invalid .git path' '
> +	blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin) &&

This could simply be "echo DEADBLOB".

> +	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
> +	commit=$(git commit-tree -m BADCOMMIT "$tree") &&
> +	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
> +'

It may make sense to verify that we're indeed failing the way we expect
to fail. You can do that by redirecting stderr and then doing e.g.
`test_grep "invalid path" err`.

Thanks!

Patrick
