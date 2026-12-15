Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326281;
	b=rAuzvC1T1T4BONybvqf3v8tNovBWKW4XMxJSvjvErC92iU/xV6C9wh1a22D4kgSnYusq
	 EaoEZTLHc0XUPZ0863O2zHhZMYpLxbapVTHUa9YCrwgCQnczaAcbN39UByGfO+FJx2bS5
	 phaQnqqzZfuck+uOKUHQG4d2/s1OuMaPHNWjcqGOFTT9GwaqU6PCJ2SElTVaphy1Y0/sc
	 +r30ODKIUfTtlJcTb+TsZI3iGghuC9SOEdnWi2TgbVZwRYDiH0rDe41IYh8ZqFpBpwwly
	 pMWso9lTNCxr12igvaTHt3rEEFUkSWKJsRglBjuwWnAaSbcfTbBCmwNRKD0SRJmovYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326281;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Gjq1h4/0MZFdvCVIoVVI4PoRFMGorQNEaZeQNA4pwAA=;
	b=VQsjH1ednPZJGbfd1Qyar05MQ0mMrSzlIt0gZZYyZbY0HB8nmH1u7zT2UFb2+LBsFqUN
	 +OJQ/shgVJVSIP3AFe10fzPo/QNFsaV+L24tCTXUlJNVgrtLn85q/ukY1eF2x8Czns93P
	 Mg2LJHEbAEX43ekL/pkK4Z/0WU91rSh+tzudIcLTjCMtKkCo4qFeQI7w+XrjvMT3T+XNY
	 K8/rGUjKTnED5OJv8iYEGgAkM5//ZZRZKlTbh5Hx3YMkEMmLkVzXMXElCgdESwqgkteaY
	 JGN5q/rHybyZGJ4YilPtW13Ytvo9xvPG8yiaXJDbotIgC7CZOHyo6Kb7hQwwBx7xHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Clujy5dc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ncjJRnZy;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FC4606A33D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FC4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Clujy5dc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ncjJRnZy
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B1108140014E
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:17:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 04:17:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797326279;
	 x=1797412679; bh=Gjq1h4/0MZFdvCVIoVVI4PoRFMGorQNEaZeQNA4pwAA=; b=
	Clujy5dcuYxeNNAGqiaEudxVTcdIkimLrqdgcjl86wbzicQ5uIsQOFPorNDz5o4r
	HurHW1q/xY3BdTiunf7U3uGUqZ8UguN2g3VwMCwTsRZY5GvN4FbJqHf12mO0Sd+E
	rwMtRCjZXBJ6WLgc/5CgaDCn5Y3jHsoh7knvCsXQm0ncvJ7fFKyFrYSZhdv0mOP+
	ANtBma6sYeZJkiGIeD+hQkQZh1wXGbmuqE0ceTe2pYYP4P0/74DK/guOHCm7pZAG
	yETlox0Sf0gJ16jpjfsheDRD+JTPrgt/S0uv8KH3nSbE+0LLdUU1h0vLQ8/UnZgV
	LcaGkya4qogCJVRJVe1fTQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797326279; x=
	1797412679; bh=Gjq1h4/0MZFdvCVIoVVI4PoRFMGorQNEaZeQNA4pwAA=; b=n
	cjJRnZywDSm/t5P9gG6RzUPyiTTkcBFwYJSLG9X9quxOwj9M9WQd9j38EUaqzsM/
	V5rnOLRbGAjYqnZF1tNGQaIScHmGtkupBxnLT26yyspdOQX4kDcRWt7I/wlTZ1ic
	ZUBYACXfg8KXJgNq3k40VPpjgwzydRM53AQJ9A5bFudZqwlSt2qixfvbjR6eUmnh
	Gs5RO++AeAZjPZ8hSnnevfupsEa13DGRC0uLEWfJw7zv2g4XlQLrhm6FwGdm2W2X
	0+vfvUheUhdeBE3eoyReJ0R+zz4ZB+bTcu9bPOKWLXv7cBlAhpDzkKWUWVgGaIZd
	LOx0fNZ8ZHaEA39W/lblQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797326279; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LVpdrmm9cw1u5Q9l1SMWuGT8CseY9cdlIsbsRc3fvwBabk0
	Z9xo/R0PdNcsirf9U7xoparE5zS5T0L8ox2tcM/1A9075Ohgj+28etE3IIYDR5o5
	ix4MRYGAJPHx34soN6cct8kExig4dQM7FNUYmfMy0QtPMzck7PaOttDdRumasgWp
	kHi0NLC/yosRpSWRUxERLwy+nfzOr0/v9Rv2p5q6DaDjbqp5YIbToNRTCqxTyhra
	+G/ngnUpbTHIuN3dA/CByi6O9sUcSBAgl/eYIX/L2C50TtTybzOFk6NKlzPqrz1f
	mVE9Us5g7RTTOs/Wcsu/TM8hPVy5tuxkRaSC4eA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n3eLsghWa9/YkHKnC7om8/6G1n4BgxElQM7E895eAC4=:Ln+RxSGW3FkQQBsldfGFnzCJGHhJR3VIkvguzVU0wfU=;
X-ME-Sender: <xms:xwUhaygB41Tw9wp8_UQT-HdgLTeF8W8BlWyBTpNO5f1uPAuFSxcjJA>
    <xme:xwUha2uvAtBjzjTb5QnbHzbmcreFCBE72TI9FtdDYSn8U2bTkclOjgpZFjh0zJLLd
    Iz_cicZI_L5-H28QpB35tUkBAY3lhEkaJ4BZcr_xPIHAaJQJTvMPHo>
X-ME-Received: <xmr:xwUhaz4tJsSEQsz0p0tB-5S5CesDlXl23PE0b89PeUmtrkcNoO13IUUqsbZBhpMoZz8nYg>
X-ME-Proxy-Cause: dmFkZTGRe8mCDnnLa9AP2wiFCTtUafwOXeCpkMnDoEjE3CtSKkW1LuQYf3EX8A58j17Tli
    UFXeH3mtld6/4c8I0wY2iVlhswtuCNXOFvSiTZY+eFZbkwA9crjvgHOFyIELQ9sjRh+pYl
    3WY+zNm3zXjbWNOBLsueIjKIh15KDvej0a/YM+cTbqBjMshUpnyS8ZJcXyWUh9repJbZr0
    D3I/7Gz6h18w18hcXUQJNH+rRZwEjaV0psZjW6x+4LPJnuNSW7FNdKWyjd/TQqCjjytZBd
    3PZi3IH+x+XHWXpln0lOMooKe3DdLWYyONgmoKRVD93duBPjAq8uz34kt9iLnlX3S1oFQ8
    BzJLMazzDEYI9qnD7cOeLFOEOw0Xy/x5ZOI/dig/xeLCkupxVliVtElQx/bG0oqbzuO8Lf
    +Af/SqnvHiKIJIhSBxOh65w0wcdcVmwS0Ymi+i37G4mH+T4M0zbLfMZu0X+03ajoAJ+GVo
    4CuimSTCVQe0cq55qrfrky3AzNkv48KMXtI9stWt931fbI9XC8biUPGR+gticrc6xc6sfg
    DtWQAt2m0MUrs58/kHqO9p8zkrqEfSFYpfRiM7bk6v0VRmt5p17TCd632XcPC2zEaJuNBV
    s7socjpIN2sxnuTUm2RGl7VoGaDmYJ8s8U2F8I4r23cziN7kQuOk44yoVVig
X-ME-Proxy: <xmx:xwUhayNn_C26f1QWZ26NpRKhdV1jfnu-oTGVuHQ7jE5T6yfihafuQw>
    <xmx:xwUhaxsr2y2TX2-11fUfTDsSCIcwQJyB_lUu75FcS-aurpiJV9Peaw>
    <xmx:xwUha1a7HyUXY_ZQqEBOIkILhyCHrdc3zST1oISPHqamU8pY8ujHsA>
    <xmx:xwUhazx-IqbB7QYEOu51tH3sKJSd3ofFxYRLb4rvqvJdTq65ao3-Ww>
    <xmx:xwUha0WtQsN6PvJP27B03zyxdAuyzRmDhfdsBC3DEL4vl7ayH6l_UgUF>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:17:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 08584921 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 09:17:56 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:17:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
Message-ID: <ayEFwNmbhxNDbbS0@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>

On Mon, Dec 14, 2026 at 04:14:26PM +0000, Patrick Lühne via GitGitGadget wrote:
> From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>
> 
> When git commit-graph write --split merges a layer that lists a commit

Nit: using backticks to quote the whole command would make this a tiny
bit easier to read.

> whose object cannot be found and retains the base layers below it, the
> write might succeed but silently record a child with an incorrect parent
> in the new layer. git commit-graph verify would then report
> 
>   commit-graph parent for <child> is <other commit> != <parent>
> 
> Later writes reuse the incorrect parent edge, meaning that the mistake
> is carried forward and the new commit graph is broken as well.

You say that it records an incorrect parent, but you don't mention which
parent that would be. Is that deterministic or do we just record random
garbage?

> Such a situation was discussed on the mailing list in 2020 [1], but the
> assumption was that the write would fail either way. However, if the
> merge keeps existing base layers, Git resolves the cached commit graph
> position of a commit in the existing chain against the new chain, where
> it generally points to a completely different commit. In this case, the
> merge does not fail but silently continues and writes a wrong parent
> edge.

Okay, you explain that here, good.

> We observed this issue at GitHub several times, presumably triggered by
> the race condition described in the previous commit. The wrong parent
> edges sometimes formed cycles, which later crashed the multi-pack-index
> bitmap writer. Wrong parent edges that don’t form a cycle can silently
> give wrong answers to queries such as git branch --contains.

Heh, fun.

> Add three variants of a test that demonstrates the issue and mark them
> as known breakages, which the next commit fixes.

This pattern is nowadays discouraged. It's easy enough to just partially
revert a commit, so we tend to introduce tests and the bug fix in the
same commit. This also saves you from having to re-state the problem
twice.

> diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
> index ac0b0de667..dc0e8f6945 100755
> --- a/t/t5324-split-commit-graph.sh
> +++ b/t/t5324-split-commit-graph.sh
> @@ -766,17 +766,23 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
>  '
>  
>  # Create commit X and its child Y and write them as a new commit-graph
> -# layer to trigger the problematic layer merges below. The merge must
> -# reach X before Y because reading Y first would cause X to be loaded as
> -# well and not dropped. To ensure that, separate Y from the new commits
> -# by a child Z, avoid tags, and generate X and Y until the object ID of
> -# X sorts before that of Y.
> +# layer to trigger the problematic layer merges below. Any commits passed
> +# as arguments are added as parents of Y before X, making Y a merge
> +# commit. The layer merge must reach X before Y because reading Y first
> +# would cause X to be loaded as well and not dropped. To ensure that,
> +# separate Y from the new commits by a child Z, avoid tags, and generate
> +# X and Y until the object ID of X sorts before that of Y.

You only just introduced the helper in the preceding commits, so it's a
bit funny that you have to rewrite/reflow most of its documentation now
already.

Patrick
