Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854694;
	b=Z8uieSoURPKqNXuegOaVV+i0Lo7Ty8Jjzvnalx3z6Mjk/+Bevfj4leOooxo8ioHZkTZD
	 AVu3q970xyZ9Bg1+6794uLs/rNa5FlWerarsz+wFLsOYjLJquGoJ9cytIKxMTuNSEX+hw
	 kBjBmaCpmhXh9QQwChC6UFo0OHWeW6l7quRJfxZJ5TmmRhqsAMzupuYS9dE/LhWLqKgdi
	 YVgtWOON2Rwm/3n4FO96W/zW427m48K2YE3JHy+A/UQ0J1C5kxmvbaY16woxrfVMe01ur
	 wKz36LUZH24yfFpTKsEd+05qSfDFu2sEEG/5rhGtXH90owtIVDkOE2eT8thiXTCHOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854694;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1A94M5rkRCer1AI1Vsaxv/oltW3AoEBvjF31zQTm94s=;
	b=u0Mj4V7SzbDaoCDOTRGMhA/F+8S4jA2X8Q1Lglsk7zKd1m2jKQ5oAYvSBLsNJSH5TK8Z
	 8u7sO+D/o0cXQyfL4muhiDP0Mxf4KAFMdm336E7IvPX5hszkCFR2qsiYjXqx5+6Hy+4i4
	 tw6Q+oz06XAFaPPXWDGdZzU25LAUsay0MFgOavb5+cTK3cKwiKasDO4U6lPl5GEytETW1
	 ldrMKgmA1xlW2yJsk5pJ+Jm7BD3c85uHCjo92MBWOK13EnF/N06VWXn7o5EnnBW1IsyAf
	 450cPjr+FLAVgd4JWUVS1fKjlY+TTiYcqst0i1RwDn3qJMYT5PGFWt46ADLNtDj9eFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ETubrk4T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kU4+ZuVn;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E606A606A33E
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E606A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ETubrk4T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kU4+ZuVn
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 503511D0012F
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:04:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 07:04:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797854693;
	 x=1797941093; bh=1A94M5rkRCer1AI1Vsaxv/oltW3AoEBvjF31zQTm94s=; b=
	ETubrk4T1BY+FODEP5gPSLKKp21d3zOAlZTZ6hoK3sGD9idvfFR2RXfknT3VvS0E
	Yvf6+oaTcH0hSMKxFZNbPn/6AIxjSrIxAfSIx1wdS/8tONhNBfQ3wV1WBpHT2wLe
	s1DFbGOvOX9Kiv8ax1Z1LsNOnSX++cU29kT8sfRTOqT/eFrJhg7cFaw/IC1c6bCc
	s+bkoGZHKBqoRWGKN8O+fZPvBgvHaHb/rwIoX12pNoOv9PzyDkycLwJBYWgDRioa
	xaB07uJQwCoXg4mS+fZYuU9BvhMOqtC3IiVtKDU19ktMdsGYH+mJzVir6wooXm5p
	lEv+QH+rlO12qxW3oc57Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797854693; x=
	1797941093; bh=1A94M5rkRCer1AI1Vsaxv/oltW3AoEBvjF31zQTm94s=; b=k
	U4+ZuVnxkxPKSPcu61Suuy1uFF41cTSysfOg+bs/9aGWfk5FcIb9KMgDjwvpB5S3
	uwg8LDUypYz/WfLlS/ResKpYiNmQEdTg1tXPl4RFXSLW0ka1cfnZHHYwgJoISHdD
	aPx8eIAuy9cUBt32OkY4U7WAjJ4P00vCDpZYURf/aVMbmeIZiszVJvFU9vQTRO9T
	Bjp9+DHCLzgEizRmXAPCfYOmqtckRxmMEbj6Qh2Ih7FXUh7lVBiCuYtWXH8nrHvS
	3D0NR2NNfgFJFXxMnX1slxDqpZx0A2tH5opWRe+XA6dULbfs/yJOHvD1ZKenW5iA
	RdiEB4lWXnB8qhynqD6iA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797854693; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cudTGVqcnNhzYSSscS4A+Yvr7BsQ0BglvmyG7S5ST8ApziN
	S8bMBl/+wAA2dMv5tGRMrgZvI++NM3jDr9rtEtP88TextWjauc/ijFyHdAyfswaF
	StK9Ny9YSy0/1CDuewFcaU0rQPBv2BMo1DYPI0b+wieZoY04TdD26Y1SAKi5ptcE
	annlpqCcxo5XQd7L3r1QnGOYnbBXC4YbjeLc7A/+mQNK+lPZ5TC6mCvB7kP34Yc6
	BIwqhgHxseUbGY44QSTdEZbnm6PHJlPAQoTd+zgejUGXFgu7l4P5OxmLBY9hRj7b
	YnIpwE2grTXNmiZcc7ed1dVI8pA4/uKw4AHqUIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3Yc4wK0dC1V8w6UsuhAQV0BCHw6PV7RDHnUIoCDUB+8=:c40TzmY12eKqR0K1A2cmROvVAZPBoCJtXOQAnlRyIAY=;
X-ME-Sender: <xms:5BUpa8WlQeOVPtuBZl41LXMEJLgPUUPHieZjMx15vUxJFPbIhVUQpg>
    <xme:5BUpa0TU71wyYm8KAdngBy3bM5Ojb6SQqaevSH7hEmxJc0FFzd1-J2QMKhEmj18P7
    -EycQvsSgLyBW_DYrhVTg8b-IrKmhCqwGUpWQbgPOajSl52WYImXf0>
X-ME-Received: <xmr:5BUpa6PTRfr3G1ZZRbu2UuvPWkMlibjuhrFTecXmbw_9IffyOkKuYg>
X-ME-Proxy-Cause: dmFkZTGjtiyAmFxT8760fkAlrW//4s4pYtzYqJ2GJU2//4eZr7+8kgqtW2n/oHIxqyjWvA
    Lwn5EbpO8G2khvO9MsoGT90Ph82uneACdsETuOpZ6u/mrAk2PkIoKuAZEBTMFCvm60gKf2
    /yR9k7IAKBxqV7MkhtsxIHHaHiwMXK/aHwgY5PXdlnDgTQC2anNt4xniHslTpiyuO3/LiV
    6FX+UnwFm763fcMC88b1D/DzQKtYq6n/aaATWbcIWE24jj4ifzTSnjhZXMhlcgmT8faGR4
    9Q5Qv1QgIbjmmR7lbEhkBgkQk35aIDYj86ks/w+yq5MhEx5fFc+mFk1bUShRIrk6QDYhCX
    3daWFYFLIxs9X1+3J/SuFkxVt0LnSNtFqTZdP/cbl83e9HTgfgoQsIlUW7js7lnYK4lzDw
    aOQmR+5Ir2N22nUY8AXCKFuTwRlzAfJWOpbITu6AnbfcBGUQUyuLckP9SBrcj2ee6X3L1u
    /9VZ0iY2MLh/nA7GhErEFefvAagzH77J2Qs5DrHmLUK62+BMlDi/6uBUG5B4cA6KepjgtQ
    FF2MhAzdTJj7+JFDyXJgFPhe6FeBwSt+zhdK1b2FmIzMnGYQZHBE3U644pNkxqXFCDUxsy
    ClXJ8B6W2diYX6FRGBnNS5juvu9y57xYCsQfo8f9YwTfiUG7BJmAecJ/yVsg
X-ME-Proxy: <xmx:5BUpayT-EKSkByD659s1wtdMXNZZP5Id9v3jNifHX-x_R6Tgjk-rhg>
    <xmx:5BUpa4hcNgcQc5yWVQDCslezuvnmNaSF41yAk7VW8eT9fZe-yZCVDQ>
    <xmx:5BUpa7-017X6jHMgIGbu-ucT0UVXRkOGoPHsfcShxYYt1b1mo2iTIw>
    <xmx:5BUpa_EFWIm6DB5lBx67QqIThqILGjGE1lkEnR8zmFOVI0ZMemwNug>
    <xmx:5RUpa7onpFv0CvzlkwihF9QciPiskTQH_bZ0bnviXSBNN0X7FhuF2IEd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:04:51 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 89e537f1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:04:50 +0000 (UTC)
Date: Mon, 21 Dec 2026 13:04:46 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Subject: Re: [PATCH v2 2/2] =?utf-8?Q?commit-graph?= =?utf-8?B?OiBkb27igJl0?=
 write stale parent positions when merging layers
Message-ID: <aykV3gKhOpVog4oa@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
 <54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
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
In-Reply-To: <54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>

On Fri, Dec 18, 2026 at 07:48:16PM +0000, Patrick Lühne via GitGitGadget wrote:
> From: Patrick Lühne <patrick@luehne.de>
> 
> When ‘git commit-graph write --split’ merges a layer that lists a commit
> whose object cannot be found and retains the base layers below it, the
> write might succeed but silently record a child with an incorrect parent
> in the new layer. ‘git commit-graph verify’ would then report
> 
>   commit-graph parent for <child> is <other commit> != <parent>
> 
> Later writes reuse the incorrect parent edge, meaning that the mistake
> is carried forward and the new commit graph is broken as well.
> 
> Such a situation was discussed on the mailing list in 2020 [1], but the
> assumption was that the write would fail either way. However, if the
> merge keeps existing base layers, Git resolves the cached commit graph
> position of a commit in the existing chain against the new chain, where
> it generally points to a completely different commit. In this case, the
> merge does not fail but silently continues and writes a wrong parent
> edge.
> 
> We observed this issue at GitHub several times, presumably triggered by
> the race condition described in the previous commit. The wrong parent
> edges sometimes formed cycles, which later crashed the multi-pack-index
> bitmap writer. Wrong parent edges that don’t form a cycle can silently
> give wrong answers to queries such as ‘git branch --contains’.
> 
> When ‘git commit-graph write --split’ merges layers,
> merge_commit_graph() only keeps the commits it can look up. If a parent
> commit temporarily cannot be looked up, this can cause it to be dropped
> while its children are kept. If this happens, the dropped parent’s
> position is cached by insert_parent_or_die() when handling the children,
> but this position is relative to the existing chain.

Nit, not blocking: the messages of commit 2 and 3 were now concatenated,
but the resulting message seems to have a bit of duplication. I'd
suggest to shrink it down a bit to make it easier to digest.

> diff --git a/commit-graph.c b/commit-graph.c
> index 8089229ac0..995cd6eeb5 100644
> --- a/commit-graph.c
> +++ b/commit-graph.c
> @@ -994,10 +994,17 @@ static int search_commit_pos_in_graph(const struct object_id *id, struct commit_
>  	return 0;
>  }
>  
> +/*
> + * NEEDSWORK: The commit graph data slab is global, so a cached position
> + * is not tied to the commit graph it was read from. Making the slab part
> + * of struct commit_graph would prevent positions from being resolved
> + * against the wrong chain and make the range check below unnecessary.
> + */

Good.

>  static int find_commit_pos_in_graph(struct commit *item, struct commit_graph *g, uint32_t *pos)
>  {
>  	uint32_t graph_pos = commit_graph_position(item);
> -	if (graph_pos != COMMIT_NOT_FROM_GRAPH) {
> +	if (graph_pos != COMMIT_NOT_FROM_GRAPH &&
> +	    graph_pos < g->num_commits + g->num_commits_in_base) {
>  		*pos = graph_pos;
>  		return 1;
>  	} else {

And we now have this check in a central location, which is good, as
well.

I'm happy with this version, except for the commit message which seems a
bit too long for my taste. As mentioned though, I don't think that needs
to block this series.

Thanks!

Patrick
