Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810486;
	b=jae4eg3tjsEOe2ny8W43McMJ2DFvEAe89ZHXAdCM/S7ekdEvtUHmdongJ5xFDLQSNUwt
	 IJyvg5kXKlzEDMro+2tWOhXW4yrAeKyUJhG5AZZ/w4OYo1DYBxntVjSkWxUOsmtx+O536
	 ZSpVpaBSPjKgczLUpb6FxcLqjP1A8GYE/wKGpCqmhBL1J6lFY7mUBq4Mpbj6pddSyEirc
	 mgC1AlSsh0PqLbWE4XYcztDJL51tLYIWb/E5fdgRdlkYohi7Pv0mumHtEDb2sfrsCj3On
	 9I7hDNizFH6imec6oFeO9/oSqQOKhuEX5N+yp8ZxZWS5xOPym204vA1Jx5aahC1JtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vcPy63YCzPfZEohzeSYU7Ckc2Pww+bxJEG6bV3lFFlI=;
	b=OuEAgjXsenMGH9Yau46AcK7PvSEolvYDAYR40GSub7K2541TiYIeRPNN32xXs9f4xQn/
	 0mHFwbyGEfYniu4D4CmHSXzeIltq4nRFErk/iqkhxXwvMVopr4mRusHr//ccpcjmeZ7pc
	 AU2AnvE0/EZwYgO3UsjN2Fc8tDIG/4ox7gSjjJHgnnTq8nNca3nyWtLDgVUiHWA8sUZcA
	 rkjtAB1VptCcF/LKrOspPdHuCpsusR92eY2Gldf/iDhgpDgckILJ3p+1KqdOFOP28o1QV
	 I3bDbkHId9wnb56ogRUIxhL2jCEztOIR9XxDO8kbTvAEarHBKg7egtTdhey23okOagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=n0u00Bi4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m29MCQ40;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54061606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54061606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=n0u00Bi4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m29MCQ40
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8E7A37A00E8
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:48:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 18:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797810485; x=1797896885; bh=vcPy63YCzP
	fZEohzeSYU7Ckc2Pww+bxJEG6bV3lFFlI=; b=n0u00Bi4lKpXqt+6PUwfwgkCnZ
	m1AN0kvq5rxmnWTvCui/+7q7tEAdjPpei3wW9J9HbHiNJ//PjLRR46KBin8gsgW6
	ZWh78XH+PfPZi2DXkaSAzM0kEatGKb/aO8CiOStxzl6NL45zZvQGK7yH6pE9cleg
	QRtm6Al7iGyPSaNJFwPTZz2CkFCl5sLE5Kbz0Ur3TvMYMI/uSXnUnHCQEANNjFnP
	sxM8Wt9UnX7pvu8u5FW7qU8VI4IJeVTBuzFpzDo/z+cmjL31Yo8hkAQCnnS20qNT
	V1ChYocIX5UgrYM5+rhcicwlkQ4sAaMEN2C3q+QtUPmr+tkDyb1j5zrOs7qw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797810485; x=1797896885; bh=vcPy63YCzPfZEohzeSYU7Ckc2Pww+bxJEG6
	bV3lFFlI=; b=m29MCQ40N/yfwz+GG/zvlHl5oF4GtDfLTfAIt5c4FvVrutBxPN5
	BWNHwF/ydHMrF2lEoSdGlHXRDl7X5hAjWeV+VptwjN0L2BSlCDHASd/b4PzueHT4
	xthoM4h0gIx+1ye/rUr6tzWpeMWcp4mde7nICnxrcJSs4tCmXp8BaEUuix1DtY/y
	l3/13ZqjHiqNli2BKhyLnpRrZJXa0uASgd1XYG/mUZorABUs5+OqUboKZVV3W83u
	aBOv4/5RbHqUOpw3j50ffNGlwVzFNW8hQjHYYeSaqcHJkcZRHBqBzyq70ksTtbLI
	Ke5FufEQBBXJtGcpdPXlv1yg+N/Ei4/bP7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797810485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZWOZcl9T1K5/txZdsOKNJjZVPqCoIbiQtgCVS9zz6ELjIav
	qWQ182oEk8flbF6tHruLUDwfMRR7oBC0tNOLtSHY+2s7oXGAQSnFoHSnBJpeuScU
	oPVlhHzQ+UHaEEclCHsTUqjb/+zCgtRlHkz1C2bkjZaUMNPRvJ5JbScrzMR+1jcr
	2+E58+tvrtz9Jt+gyUxqw956DxEXPD78K1+Gv+94eR7Yw4LUOB2jAE9oaqOqDfQz
	Fxx4dNTTINeSaBp2qlpscrWb4qFTNSi1hHvaAG3VTfAoECLqNx9R30qyTdZqfRyf
	PpwJ3v9w3lbOVSsfNliACHBBcgm7+6jdZvh3sbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:wV9R8aTXBxueReoprj5Sz67YEP/owkn2v+KTIdUyo4c=:X6j8U+TULsKMY/tXNiAtnBkxMvKpC6fbVeMaM6u5x0w=;
X-ME-Sender: <xms:NWkoa-34WMG6MCnjG7A2W52tKfCgNMv2oNV-9jhNkBSX9A2AnMxTOQ>
    <xme:NWkoawLma9EYREFerFqTI4BJ4gzcjiYdw5Zac26Fb1Q-9kqMbQ2mjAZMxPGss9URn
    lj7cSQwJRY1hL_aw-3yvE3tJ0zvwnVdF0L5pLxHAfdlJ7zn7zTcyA>
X-ME-Received: <xmr:NWkoa9F4-3SZpb9EAJBP2oOqr0fE7kzX45DN20G-UNUM9b0GNN7auDlIRF71V-7ziRghhaKVAP8mLBrW-AfoIvGypfFtIrWu4A>
X-ME-Proxy-Cause: dmFkZTFjWSSggTwn+i6Cyo7Ub3/n1JmhnRJqjhyznZV+p8NyE08cyV/o/tlp4HC1Dj4FgS
    S4ILGykLG/zmCR6ci6MGv19IxGkwBZDDX6FtxPKRedOkrlvj/Fct8kaK7XyIEC/zil0uXk
    iEDwNN42nL1OGnf7RhAS51dL+BXO+IaDdL7WRrhcxa4OTLfoZXzxgcy1apiiC50g2jpJa3
    0vr8cBOIDDUpqv/9RRQQDjcxQymAECCu5JIczhdf/buyWJUWUsK0S4MBKZotDqOspUvtY5
    69kDuGM51cyc/aGLbHpuIwNpFdJ1mtXee/r2i7QOmRgJybIKfkiVJofI7lMaN+5kFtrorj
    1/w/bZoyXGIWCBOfsgfMyR+DV87xaLcNfF2xzw8GcWxMQ4Y9rS0t02/pZ3IT0r/YWibZO/
    UNYcgV6c2chdmXsNClBgX0v7gOF7BElBNL+f006ThVUv45lffftiYQxMYLS2FU2maILV7z
    +b03Rod2+aiOSLFB+w6592oc0d9CD+hNqtUW9PppY1VLYmltBVljqPzj/NfrGeFp7fcq2w
    WSMZxna09YFiS5vHxuBTTDzDNB1eA8oOZGCnQUy2ZcxWinFaHlfPwp1INGn2+nx8DEh8Ek
    RMt6vrT57BXlxcKqZU2NI8YhmnXeH76P8cGEI+hwiKINmh+bix6OV0IaDM6w
X-ME-Proxy: <xmx:NWkoa8VUM9Gj3alibOw3mrmiI1Hq-EpDSQmjTLidsMrBjQEI9wc7rQ>
    <xmx:NWkoa1yk3lRhUcH_hdXN9OqYxaCTWusJ0dOj4V4-OXLjQU1RGIGO9g>
    <xmx:NWkoaxSh_leB7QzPZmGE6u3MZsdXrW0o2MKP40GeAOvmEoiEW6fASA>
    <xmx:NWkoaxjeVZW75BjVw7NDNLBm5B1s5GNXmbVw69ciXHRV08O40yLN2A>
    <xmx:NWkoa3h92El1yju5cn1OkYfb3meH9yniPPuYfXpdbuq9QQLi5xUb8s-a>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 18:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v17 0/7] fetch: avoid fetching every branch of a new
 remote in a shallow repo
In-Reply-To: <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Mon, 30 Nov 2026 13:46:09
	+0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 08:48:03 +0900
Message-ID: <xmqqpkuvv7ik.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> What to fetch and where to store it are separate settings.
> remote.<name>.fetchUpstreams says what to fetch, and
> remote.<name>.fetchRefmap says where it is stored. --limited-fetch sets
> both:

Separating remote.<name>.fetchUpstreams from remote.<name>.fetchRefmap
cleanly answers the earlier concern about overloading a single
configuration variable to decide both what is fetched and where it is
stored, and the concrete design notes on tag following, --prefetch,
and --prune match the patches cleanly.

> Changes in v17:
>
>  * A refmap entry without a destination, such as --refmap=refs/heads/main or
>    --refmap=refs/heads/main:, no longer makes the fetch follow tags. Such
>    entries are skipped, and the test now covers them together with
>    --refmap="".
>  * --prefetch no longer drops an empty --refmap or an empty fetchRefmap, so
>    git fetch --prefetch --refmap= <remote> stores nothing again.
>  * A fetch for a remote without a refmap no longer copies its unmapped refs
>    for nothing.

All three changes listed here are reflected in patches 2/7 and 3/7.

While reading through the series, however, I noticed two gaps on remotes
that use remote.<name>.fetchRefmap without remote.<name>.fetch: "git
remote rename" does not update remote.<name>.fetchRefmap or rename its
remote-tracking refs (3/7), and "git push --force-with-lease" fails to
find the tracking ref (5/7).

