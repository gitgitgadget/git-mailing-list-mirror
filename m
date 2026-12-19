Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655197;
	b=BgGsSWaSZx8irTyH3khJv803T2Yde7s0r5jvBwp6Y2xDVDP9sbUNcchYeDGh34ByOyZY
	 Jcmi+2hdeQALyF9OeMxU+ZGh2tuA4A+bSQKNqKCyMxIg4lUMdn6DG4904rxTpptWt10Aj
	 SMjjqjW4GARUiDnOPEsoEDQkri+q7x0ZUr5qMqwviu8SWrkH1W5gGYIxVphNZBVnOgGkl
	 LXuJMM7vHTR1I+JuWNX6Z4Tvoa3S1renw/APrmalT9DNMfX4CVjtJ+mjmigLvv1CtHgNx
	 uys5loxbId0kaZAqB/eKLMmWDmK9OC+0bOn73JnCBkCBgOhM0Ojlx9NIoUZhBfaxFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655197;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+y3KPjOHA4FAx2EiSK9pkad8HS51XuiODPp0AFpujck=;
	b=fJZza2mHJoAITxmtbET+WGxgZnSPWjoFfXfw78NwViNYTCElE+Qg73Kmb63Vmq5ngntc
	 6M/jHuzLlAScf2LLXS4JOzRmVBqjDsNiMx271BQs2zLSo5UBk/a8WRVIk/61CCnkrFJbk
	 NUH1HJnK708nLcpnIUNCtsxAg/D+B9XSfZQBaIY2v3H/6z9MJsg0ed14TfYe/Iwk3RiRr
	 YeG+lJdBh/oSKUczE4/ICfnsa0q6MRxfJdb0bnwJkLcvoDipM1GUAOf8aBTri6jnBMvKT
	 kYT1We3IHix4YJ5bGsHvQAV8Odwy81eoV9L0zDLDvoF9EhxpUYr4EnMepguDQ6avnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=A9fPjiN6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=enHUD4cK;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2235C606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 04:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2235C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=A9fPjiN6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=enHUD4cK
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 38D351D000C4
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 23:39:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 23:39:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797655195;
	 x=1797741595; bh=+y3KPjOHA4FAx2EiSK9pkad8HS51XuiODPp0AFpujck=; b=
	A9fPjiN6N/kuKXwVHpMN+IUe6CErcyfogRANR977VSt569dQEKyWfWqKJAqAjthj
	+lPaY6r3iofxVEJNecBixYLoW0G1FfgYSUO4VxniHKQvMcp7jVvCxBv5YHfy9f+T
	TNOOppioF28Vt9ZJ5Bi96OWrEoij2RIQz+a6RPaFm5CQbRaf6nObxykYAvOq8Nw4
	zf1K4OoBySQC0oVa7B5nx6znEk4yxz7tRg8NU9KH4HIxz1bvEjQbuPxC5CxzwWS/
	01Ql5iwDXr8tCyfRKXFk6Z3UeT70xEC2Hc7IqMZ2T9yTMtTn/BixNGzCdvkHT286
	fbjL3JCQWiU1weCK7Edpag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797655195; x=
	1797741595; bh=+y3KPjOHA4FAx2EiSK9pkad8HS51XuiODPp0AFpujck=; b=e
	nHUD4cKvhytXQsnHMfR4YUeFQsLShnWhnI4dWLrlfmuC0JHJ78TG8Bsy4DhQ8xUa
	ZZEv8Ag0n1FvaYshZJUbxelBf2qLE3D5OiRJZOpAx3s9FxWjV5ThsWeVqR63HpbO
	aS28vhQ5MkvJi2BNzZaJPB82Q4CP/7s/tVAi7Qp0+SKYX2ZnJ29ARcPnJTTLkNRa
	9D7yHkG8kvE/ACW95NVfkyzYgITJHMwh+x97EzKkj+ALGkSPDoZ6rjPlPTela1d+
	CqjWqdKw4+slHJajvFPxAHDBzfMp38YMI7RAc1/4vjTrnfwOhofYAopxoZo9Sma4
	Vn8vNkMM39fjUrsMBhswQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797655195; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:q887BgdtXegaW5ZsMhSttCj2AvwrcsL7G0R9zNuX5qW9b+B
	Wy49h836CB056zfiazzLi2BmmBzQI54/FksM2Ye2klSGlQyQbYIuWv+SmIwNrll7
	30GYpYkAHsqzws9RBA6PpBXGZzOS5VjlNmnOyZJcC4x2n+JnroROO7wVB7Gjb5kx
	QMpUpblfWVh9DNy4z5e/1VFLb3VAd6FyXy9ndBtQIsaaY3m//i3Ml4YqICZ0oBZm
	5Uu5jV8pw6kJ85hb2tQUHfN10zltwhgjAXHr8AIvuDjJHrpDGOS679I5K3aqyBXG
	kK+iZJ9T+W5ebaIRmK6Vea/3SrWINN9coaGpMDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:5JaZDRl+y8O19nWVxY0+xkWIxyBdEHTmwLBc35xBoR8=:nRRWtcLocvBfgVnnJEImgeEBPBCPJ2IKwAWkKb4giik=;
X-ME-Sender: <xms:mwoma3hg1fsQttrihdmTOnioFlTklWWKdNP7yudNzSZ9JabQum5HZQ>
    <xme:mwomazHejnucApC6IcpDCsztLK6WzZLuaK1QyONHgMQhq0BhOiprGq44qjWiJsFCz
    bQll2kRR0N7ym2iyj4ckDNDW8Iw3XPsahLyF-rKfQuQ-v-v-tCpso7v>
X-ME-Received: <xmr:mwoma9ReLd6Nw5-IZq1c8o8LNkuRSb_VSNYBKX-f-L0w8i1JnQJuXQZiaOmsTy5ngZygpAtuU2-_z6EN93Y1893gTFuSTttdnw>
X-ME-Proxy-Cause: dmFkZTGEM5h81QhrKZXanXRZayQJa+Hb0CcBjsjhl73NyKWBZ9ZjwPEt1t5fRE1z6h6xRq
    sZi0EgUPTS9FRbcn1AMcFQCRMSZm+WycVUtSJPfFDGaC1q1utTCIBrL39qw8+T//3e+K34
    hCAD6jvgbeanTbrefUhKSvy8nGREkIx95UMM8hXubbCKqGDzjZ2uAv3+yu41ZBejBCcsGZ
    W6romgxKUz2yy+tN1DGZ4dY/vB5gVroYvG3//80Z5Ydgq5jvD4E73nDW1j2zeFH0/O34Dd
    vNH6I1Vc/MakwF6AIp/alSLJ4n/mfz1SNEYrkOYLJAnEpyzXvtJlNF0yxtbynDoSiVpqYp
    qNAXbXYGwFj9fRGgrUq9KCFlj+insC/8vGfcAIRcGlUziwgqTj85HbgVdWtLEsXE7YajN6
    55IZJ5Isji65qmIgf1Qb210rc078Ef/EjlByqTnjtLB2NfRt6gKkQu6j5IPF8yTpirk2SU
    sqQD2Y+6guHQ65u6wNFN8WcLbwUusA370NjHpr2V7tf43BOvw+GVTnhVFMqzZMMiB4GXGS
    sfeqJOgReeejRmXZNrx3CpdsbBGP1KsW8fqHvbIpuTpaB4/NfNhGkGpjcR2CTrQCfD2/Md
    GZtvIcjxQofaxHQSMiBhMvJMrZjewZfPB8ipp6VJsAp/ZzQrzTCqXnOfUuNQ
X-ME-Proxy: <xmx:mwomawz23BShWHCdyWZLyTV3JC6A0VbN5F9GTI4-U1ciuRYTMK2q-w>
    <xmx:mwoma5cZcso2D7XWDm8RX9EJiBK3WLBYfSeGU5TX6S1PYmepbAPcJA>
    <xmx:mwomazONfh8O4bsUbNA9sRYhwQTcQ5dbX7qa4PjcOz_oiygCkPxTfw>
    <xmx:mwoma0tBhQOh4zCJIgHDnkqTsNYcMZhzT2eAqQnBw9WDOrSNFyWnrg>
    <xmx:mwomazE8Gj5jNz9cKHPWyATvVKEcZl1Y8BqVCyWoKUNaJq9uXgT2UIxX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:39:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Derrick Stolee <stolee@gmail.com>,  Elijah Newren
 <newren@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor Blau
 <me@ttaylorr.com>,  Patrick =?utf-8?Q?L=C3=BChne?= <patrick@luehne.de>
Subject: Re: [PATCH v2 1/2] commit-graph: die instead of BUG() on a missing
 parent
In-Reply-To: <95bb56b425eed4ba249e79d584da066ce4cc4a1f.1797623296.git.gitgitgadget@gmail.com>
	("Patrick =?utf-8?Q?L=C3=BChne?= via GitGitGadget"'s message of "Fri, 18
 Dec 2026
	19:48:15 +0000")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
	<95bb56b425eed4ba249e79d584da066ce4cc4a1f.1797623296.git.gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 13:39:54 +0900
Message-ID: <xmqqpkuxlw85.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Patrick Lühne via GitGitGadget" <gitgitgadget@gmail.com> writes:

> However, we’re actually observing such missing parents at GitHub. The
> evidence I collected points to a race condition when a repository is
> copied to another server. If a commit graph write is triggered on the
> target server after the commit graphs have arrived but while pack
> indexes are still being transferred, some commits in these commit graph
> layers cannot be looked up yet. This may cause merge_commit_graph() to
> drop a commit. Depending on the layers involved, the write then either
> cannot find the parent of its children and runs into this BUG()
> (addressed in this commit) or records an incorrect parent edge, which
> results in crashes and wrong results in later Git operations (addressed
> in the next commit).
> ...
> This is in line with a prior discussion on the mailing list in 2020,
> which reproduced this condition by simulating a missing commit [1] and
> suggested calling die() instead of BUG() [2].
>
> [1] https://lore.kernel.org/git/20200322060434.GC578498@coredump.intra.peff.net/
> [2] https://lore.kernel.org/git/20200327084248.GA607390@coredump.intra.peff.net/
>
> Signed-off-by: Patrick Lühne <patrick@luehne.de>
> ---
>  commit-graph.c                |  6 ++---
>  t/t5324-split-commit-graph.sh | 42 +++++++++++++++++++++++++++++++++++
>  2 files changed, 45 insertions(+), 3 deletions(-)

Nothing unexpected here as this is unchanged except for a few words in
the proposed log message.  Looking good.
