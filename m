Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852489;
	b=pOp0S/34QmgmHbZ+RhpA23KrE5uSZpnepvNU0Y6IdAkrcJVVRP1pyeY9JP0EzuNx0TJ/
	 mm6yRriwIWfIgs29sUcfeYLX5qpObNQwgpjMam1CYTxwB/tozH1cgJh9/Uhm1C5ASeyNr
	 hF5BUMYLsYMvpdc+CBCWAoxsitVfp/GUykmrXn6Mp9gpgwl0j6Q52E8NqWTWgLnYY8H3Q
	 mKnojQlITasDXWuvtG9djxAi6iM8OEu4pav5pYc79DPFqU1h8lKYeUlf3bsGr/kmcppvc
	 XsoGHhdxieGDBUxmZbhdFtPd3Q9E7KfXXnx5ZXgdy9pXl36vewL1vx6SruAZ+ASv7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852489;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=HNC1DIscPyxNnyAhxgaMOlErPdAiC1ZZPOEGVuDBOvg=;
	b=tMPUXBKPZLJZCjf/7sDzIAKkpoSSnRgENyR05dTZ6Xftvz32hFmHOA9XSFTQiRjARm2n
	 gYCsdha2UOJUpUTJkAi7x8m4XAVjLad9FBhsI+cGxLOqnpOXuRup69TI798mVscWeIOxJ
	 Hk5jawgmYdrQV08cemhM/EWwmtICHmfVyDiiHHBqnLIZBqYbG1GR1REkD2zhY+B1/TKs5
	 oLWi+Si65iYJXIJB6mVTUeqeNIo0/Aa7HMfzJFM7NMu7kqI98PCWpZBvW+LgJkz0QbkGZ
	 xHCwMN8dZcXcq/cNreUZoo+Z0oniM8P2iDO9k/Yw8kQG5Y/3h001KqubFbGfx6QNstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="WqHkx/LW";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EHxPC1wx;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDC6606A33C
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDC6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WqHkx/LW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EHxPC1wx
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id CE825EC05DA
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:28:07 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 06:28:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797852487; x=1797938887; bh=HNC1DIscPy
	xNnyAhxgaMOlErPdAiC1ZZPOEGVuDBOvg=; b=WqHkx/LWmwbm664mFe9dANdQNH
	5STmW8HFFzRBvJX0+yDdZCIwvwZTaNTpvESbbzBTsTZ7S+2xjcmvhoTOSKMhtpUA
	2S993e6eKrfVZNsMWoYrfdXapx3RqDePniXtaR5+QY4szbcYEjO/NBaiWPnMA/H0
	guEFi2Jco6LoZ3b7uWNfiuns643N/e6RQ51RLlRn51VjY72Cvhrs+IOVcTTPZBMn
	S28092NTg3O5UCGj8CnJh2OYz/3b30L205JSvYURNvcFU3fRs5+/zmcP20hKWqhb
	FBDcxHqxdiCPljnnKS6sXpdiGlwGdAxhTJ6AqERQIAvLK8H4rAQtsF2OjkxA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797852487; x=1797938887; bh=HNC1DIscPyxNnyAhxgaMOlErPdAiC1ZZPOE
	GVuDBOvg=; b=EHxPC1wx/vr6h7ah+HADDK1xz53skM7X+7OA/4G9lvKr2n1GZzD
	TVwJPnMYeAItuTELGCeubSFFAQxX9dZF3ydJE9+KU2okvaDomRdhxUF+dQhjeUTw
	zRqrYSX0u8tgdheHq35hX8Hn8pJ51rC8QvrOvTcoBbj++MhMwrQyv5/HJFv1Ipgg
	MDMa56iXWyh7uvD5mOGFKrhqQL/7mzM2a8NQpkk5lY9OASQsTqD4oXg3THOflRuH
	2A8TrP9jKiETYBGnBHQqWF1RvS+jU4GJvtiZTjOpAoZW5uwxj5lfmUqB4h1uMqo4
	VGJEdzngRGI7b0LJCUeKZ0BsBuOjv5Ps50Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797852487; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sIkyn2PysvNmGHEzovzwdaYaJmNwZNmn6zxd8f4WIcEBM42
	aOQ39nK3B2LxQs1aTeyL/0jImo5esEHOOip1wlown1MD+4W0MfG2pNUTzdTavdv1
	bqkEibHvv+ZRziBq9d/FXAvO8r/GRugsBmuF6AdiBlhKLy4M5zTdULqREMVt014F
	sCbHsZLDFeoXKVjx/iYC4Byq6cwZEvV7xvxaY57LVFwxgV1X6Ns+F2mkK+wdygc0
	2mmkOVnNammOhBYD0dGUlhI7nkoszmtv930Vq9imCv7scLK+ABNgNKCPWQuWmssE
	ipEqPZgSLLkguNt6xlMSd7z41sX9mhGjnz0uGkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:VVNEwQd2nJubS2G7ypGbHk9dNg63nN5h5EBOxFWTKQ0=:7LGJTUjQCo85Iak9xDimkS6r6nG7d+UTBeuh6EB/AeA=;
X-ME-Sender: <xms:Rw0pa2MKTvTz9otG40B-vr9aS-9cto9XT0TcWHJLEYQ8UU7bg-MJuQ>
    <xme:Rw0pa0BZPB4e2ueNL8dMyo9H5f7eBPZ3QedXd0lo2Ko4W60EdAWEch7P1x3-xgFNA
    Xyu3DwWQF5l8hfYWMrdmaUn7wtxT9lUMTCinRn3URjlV3DF2B_2mw>
X-ME-Received: <xmr:Rw0pazc-bnLC3pkkOzffdby55SD2OorkW1zkyyWtd4bzQMid8VTjS2bq6iG7No2MgPsFL2JaoDg7C7lFb9DQHe1nenjjY-SFiQ>
X-ME-Proxy-Cause: dmFkZTGXS0G5+Qz9bSqWk2lTVau5S9IWMobXqfWGoPyRpxWeGWwHZACpxxdvlxPCc1AZ7i
    AA+g1W1sVnZrg2tWHCW4ckC6oTCIiefV4OFocPSnt5jk5LgpdzWzXqxqcHjk4XZ83b841P
    pPhzuNLw92odR0YTtOO0MotyzEUno/32B9x8KpRQX5c/0Onkcp9v7DrpEIdmLWZ9yTLC2v
    4O/YlflyPKOciWyDeVKZBg5N9DObRBeV+cOGLnWcnnyPvV3JO7FPclPsxxmEIMNPZq8cjE
    EYg0c3QMgJPJrt0XPcvC+6H0eZXl4vi8o0TMGeuEjvO+K3gTNuocI991N+Ph25Ti5a/pEh
    Qt/ZQ4BaVXKKleoP88rf7Wo177ulOg1iOfnSlRhiFpgFHO+jouBdJZxalG5qBUOFZP1qbE
    589/ZIWFoJwIvQEXUPAf7ktiZR8UB/kSmz+uW0jWmlU+Wzwj0mGs9HT92NNlDIQmZoaRPh
    WfdzX0ioLy5RGRxxG5GhpsOsF7++PVStBYlWNxTjHcxMCBzzY9Os6l6CraUDEXkFjKn7wz
    6SS5nwLtUoDCKnmzRDaORu4JFM8l+7Xa1MJK2B1/A4xb89zFU8YACJ5oxLp7TS93rva9Fy
    eNlYVz4DKKj7WTJqvD73qzcN+AqQBk4cQSfB+IuC/3BDDPcl5/meE2MXHVig
X-ME-Proxy: <xmx:Rw0pazMFc0aas6LF8a3fgdYvhIjB1jQWFowIi8DtV5KRvClQcpRbZw>
    <xmx:Rw0pazKX54IiyZCKSmrLx5_3Hj07lT4LpwlTzoiz2uE7eeWeFRJFDw>
    <xmx:Rw0pazJKQm3ZXsXmsp3VgCTfUgmM-RuuHJge6s2seJ0QbT1Sd8s-FQ>
    <xmx:Rw0pa97TvVhCibJKnqUD1Xh8rAfwoPTEUMSJXXI5VKtq4C6BE2tNyg>
    <xmx:Rw0pa4AX8rb92kAWPC89rY0h27cPtF6jMVGstBOCnpOPI4DHA0GYLS0J>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:28:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH v2 0/7] repack: harden --drop-filtered and support
 --filter=blob:none
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com> (Ravi Mistry
	via GitGitGadget's message of "Fri, 11 Dec 2026 18:37:24 +0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 20:28:06 +0900
Message-ID: <xmqqfqvqdgah.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> This series fixes several safety and usability issues in "git repack
> --drop-filtered" and adds support for --filter=blob:none so partial clones
> can evict previously fetched promisor blobs.
>
> Patches 1-3 make --drop-filtered safe against data loss and conflicting
> options, Patches 4-5 make it usable in non-bare repositories while
> preserving HEAD and checked-out files, and Patches 6-7 speed up pack
> scanning and enable --filter=blob:none on top of that foundation:
>
>  * Patch 1/7 stops filtering the non-promisor pack so locally created blobs
>    matching the filter are not permanently deleted.
>  * Patch 2/7 rejects repack options that conflict with --drop-filtered.
>  * Patch 3/7 honors kept packs, --local, and preciousObjects consistently,
>    and aborts if promisor pack iteration fails.
>  * Patch 4/7 adds a read-only index loader flag so callers can inspect
>    sparse indices without expanding them or modifying disk state.
>  * Patch 5/7 checks all worktrees for in-progress operations, disables lazy
>    fetches during pack and worktree inspection, and preserves HEAD and
>    worktree index blobs instead of aborting.
>  * Patch 6/7 iterates promisor packs in pack order, reading object types
>    directly from pack entries and failing fast on iteration errors.
>  * Patch 7/7 adds --filter=blob:none support and collects matching promisor
>    blobs in a single pass.
>
> Combining --drop-filtered with --geometric repacks or automatic
> git-maintenance runs is left for follow-up work.

Overall the patches look good.  Let me mark the topic as ready for
'next'.

