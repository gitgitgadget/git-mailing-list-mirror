Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603995;
	b=LMjZc+Ke6t/NgKD+PPKA4NyD/MPeL7ko9n55unGTHH5dp/+Nt7pfNr58zmiGqf1P76S6
	 3lamceCr8yzr7m7cYrD5OUXRVig7QEg6YY5c5l4AGEpb3o6YgQmTVOHzmdQCoALM5k/7b
	 JQul0C3RGwucRwF99TorJDcVF/LMn17EjnBL1Yr7o81K0eDRxqq9YC0rrl1/9l7loC4f7
	 FkN7LjJd3jj92HFdvrFEWP4xnnFqhvEChp86bTMXDBZxT0Gk6mEeAEN9a1iUqKRBZ2hb4
	 fW6pjD17Fxeq+IUhmK1AXHPS5hkVUkNC4Mli2m9fkAX5ChyUVcSlHUnuD14Ax+C7vow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603995;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/DEwjQWY8ZoHFtbFiDphT9fQNB5K5KXL4gnQ2/XtZ3U=;
	b=LREb1LvUcSt2orbd5p5s6FrSRlHZp8QJLYyENcNYyfZ+6yKS9NBl+HicvfOwQC/+Hjek
	 ufLM5I8mTE7yt5b/T/bZFg6Fqf0T38Wvry1sheO9pUFmyWNqxxTCR8ZHAfp5YM2onJE0x
	 Wd5ffHU09OQwXUd2rHd1m/MWYxejoWatl9GtfQroCpf115nlsHMWl6OUyjVi+fh/zjBOW
	 HF6alXFDYDEVf6c06ahoeME1xfbD/qtw9oYvG/t53EvAhyLrs3ksyZo8VpIiLVR/2Glpl
	 6o2xFzJ+SlckCIQLoIcdchkc4xas0/WFTHqVhQdIC7QogI4fIHXb5bjS1Pvkdmn05rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EGZD8LAG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XjYpF4pd;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADB2606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADB2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EGZD8LAG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XjYpF4pd
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 608C61400197
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 09:26:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Fri, 18 Dec 2026 09:26:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797603994; x=1797690394; bh=/DEwjQWY8Z
	oHFtbFiDphT9fQNB5K5KXL4gnQ2/XtZ3U=; b=EGZD8LAGcmDGrxBZewWi6j6TrP
	5I0qmpwV9jGTmGhuLxjU8JJLL/9cn/UL+AMgWm1Cv4OKXzLx1zAOXdkjPWwVdBT1
	W++C/10NCnTmvzTlaRv8F/OplvLK+0n1StAuyKLReVhmbelCZLKyeoq9VZsVfLdi
	n4aFbsQKl1ydpW5qWRI7yx7hNstVuKC8i4+5VHNQuIpHr6kHdDHqDqNdGpusS8rK
	KMS42EBBJ3tgd2Tuk3FdbC8h5OWglg8iL/qYDOMzPZgIdw+IBQlH0CEjinhYul4Y
	ReidDnYwfi+jXyDXY2Wb95PgCWA6xuwi07/eow0nXNC+4tbaGvILp6SCDWHA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797603994; x=1797690394; bh=/DEwjQWY8ZoHFtbFiDphT9fQNB5K5KXL4gn
	Q2/XtZ3U=; b=XjYpF4pdMixo8nrTY5guyG7lSVr6AzwFbrlRya4OkL0Iq/9iWX7
	ToGUJJZVzqcCFz3K3OHqXqwmouQGg7u2JmUsq0gsSB6C5hsB7p10/G027hq016GU
	+t43TUrTgoM8ZNGg4I4aQBhCbBedSbEMubBKBuZOi4FPFJ3+dOXhXcJh17k57kdB
	gABk15+Wz2OHt15knqGn6AREvtisDg/c4Cfo4W1g+CEW6WVf7KFHBlaJCtU7I34F
	/Tj13184QIKDwaqVVRJgchOUEukMqWsDiXkzhZ9oPg5CTtbUs0QOr2Kk2hm9dT8V
	gmVi1VzErWwC1vuGQ39U7iCCX5lWoFPWOdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797603994; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:c/j+E9hW3uhQms3TbXBEQ36o8ynqgMRvI8ejoDRYx5IO9Nb
	7z/WTVYz18LC7r/kiYYBkRbt4RyGq+p/AZF3+qBRJ1YoK4LypoB1JMZzHjEzv4UI
	unDc0OXDLDUExjt34kyzq9/qH8IukRduzXlAPDvDUEfQzn5X3XnFdhnQcbXqital
	jQIgCqcfGF2bZsFT4490Twv799yktSWa0sO8oNORdbEJzbg7NHa0jlPPa6BGJfC6
	gVwuV3oES8e6zEVe/xVr2K4tL1oMwb2uTAOzJT6cIRK3u1EGfzU7ODu1XhaIBOWS
	m0v/U7No0i629dlv0ONwmmUUjP+H1pxAYHEyMRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jpI53p+iW+M7s8efOXLil3UGQabEri6hnTLQG7awyoo=:llTkn/8IBh9yPjjVkKL5ZgieLRIkmb4dZ4JUQI/BX0k=;
X-ME-Sender: <xms:mkIlaxzV406wNp0qmxMhaKIB85uKVZ6D7THRNUph3reBl8AakX_aAw>
    <xme:mkIla3SE3N55me6xMAJaLC4HaHU95mXhCnqf6jjLlcGbDFSgP9Ml5DsEfPGhl5aYF
    EHz97qtgK7LwfwJ1AufKUwlApRYmrKaRyX613grv4Pd2irsauJSUhA>
X-ME-Received: <xmr:mkIla4-THequM81Piyc-vTVGfL_gjvYzw52aPxA1qVPJRGYKGkhVhtjLbeHeEtlNmwLlgg>
X-ME-Proxy-Cause: dmFkZTFjEti00C6Cc9rJV69kQSFBKa59wEKUAWFTmsbEad4JXfylewBa4zI9FaxcevlfPf
    K9M8aqZdI+yRFLhg3JcDRKbIwkAWYTurTKp+o36L/J1V1M9nzAYnAQKqZpMF+DPeB3+ZBl
    PI5W2UaorKZKYoZRmhju3Km3jC97TNX2MWp+ZN2iv0KmkEBfw703pUECY4KDEMC4ZIEFA+
    f/+6m61UchKD9N/w/eA8pWHb2R47o3EV76o+dgx8XBDgKwKFX7CoEM+eTDMBWvBBgfTSoJ
    +fS14la1scC3rnQp9Q/xGSzMwpNSDHxGiScSiy1q4FVucQqhcwNcEkRQf4BBWFeQxWifBr
    1V1I334PhaCuPEzCKvOnuI5JuyxQU4iTCAJ0uF+5ybUYS11RIQGJf204feHbZ3Uw7kVf2x
    Zhxskkxmw6+JlQzqg556yPMrIW09OGQI17MpFJfuCTd1B8wHJWArgzkExKt9lnyqWsH+HM
    jeUkG5oP+dMSHeEVrnX/sHujJZ54IByyS+3ggPn0azCQP4n0uUeP2yxUKWfK+TXBcdcJXf
    MScbJSdRts30CGGz5hvkoPEmdhSI4dab7QTvgM1VMI3XTnMwoS3x2f5R9WjUPVLgNK9hHB
    ndoMvPSn7vXt5dWqdSRkgHXhMAy28/rnX1yTeJf6O+4SsXPLxQ7PV1eco1uQ
X-ME-Proxy: <xmx:mkIla-qW2HKpnORR7dqrHqlb4CT1aeoSVL97fl4tn0qNmqiuhL8uHw>
    <xmx:mkIla1n7THMHKZqImuuVZbF2272g8poK4EJ0AmNHWKxUO1zNMMd3ew>
    <xmx:mkIla1LmPMOLtYYpbKghRbw6Ji4y9diHNMJ1UWT25KJQPsWCsA7ZZg>
    <xmx:mkIla6xvCCNBSh88sz0Z14THU2lOOhbpHyUW1__afEyrprxFfHVY8w>
    <xmx:mkIla1KhtZbcazZUM8i31bsw-z2wYZckg4QGD5JhC3BZFhGOcgFpkNVP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:26:33 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2fea55e7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 14:26:31 +0000 (UTC)
Date: Fri, 18 Dec 2026 15:26:25 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: What's cooking in git.git (Dec 2026, #04)
Message-ID: <ayVCkaQ-cbucwK86@pks.im>
References: <xmqqecbfq7j1.fsf@gitster.g>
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
In-Reply-To: <xmqqecbfq7j1.fsf@gitster.g>

On Fri, Dec 18, 2026 at 06:09:54PM +0900, Junio C Hamano wrote:
> * og/blame-suspects-cleanup (2026-12-11) 1 commit
> * dl/pack-bitmap-partial-reuse (2026-12-15) 1 commit
> * wf/doc-maintenance-auto-gc-fallback (2026-12-15) 1 commit
> * aa/opt-jobs (2026-12-15) 4 commits
> * dm/filter-branch-state-map-validation (2026-12-16) 1 commit
> * ag/mktree-bisect-remote-default-config (2026-12-14) 1 commit
> 
>  Will merge to 'next'?

Yup, all of those look good to me.

> * vb/t6407-avoid-pipes (2026-12-13) 1 commit
>  - t6407: avoid suppressing git's exit code
> 
>  A test script ('t6407') has been updated to avoid piping the output of
>  'git ls-files' into 'sed', which would hide the exit code of 'git'.
> 
>  Will merge to 'next'?
>  cf. <xmqqse00fq5u.fsf@gitster.g>
>  source: <20261213214408.605485-1-vanshambhatia66@gmail.com>

Ah, I missed this patch because it was posted as a reply to a thread
first. In any case this one looks good to me.

> * jk/fast-import-disallow-unsafe-option (2026-12-14) 1 commit
>  - fast-import: drop support for "option git allow-unsafe-features"
> 
>  Support for the 'allow-unsafe-features' option in 'git fast-import'
>  input streams has been dropped, as command-line parsing now uses
>  parse_options() and no longer needs the stub in parse_one_option().
> 
>  Needs review.
>  source: <20261215023247.GA1531991@coredump.intra.peff.net>

And I missed this one, too, because it was hidden in another mail. In
any case, this one looks good to me, too.

> * ps/odb-pluggable-commit-graphs (2026-12-09) 9 commits
>  - commit-graph: derive layer info from the passed-in chain
>  - commit-graph: introduce common exit for `write_commit_graph_file()`
>  - commit-graph: decide mergeable and chainable layers by depth
>  - commit-graph: expose function to finalize a commit graph chain
>  - commit-graph: simplify reading a single commit graph
>  - commit-graph: simplify linking commit graph chains
>  - commit-graph: verify all trailer hashes against the chain file
>  - t/helper: report number of layers in "read-graph"
>  - t: deduplicate `graph_read_expect()` implementations
>  - Merge branch 'ps/commit-graph-write-refactor' into ps/odb-pluggable-commit-graphs
> 
>  Trailer hash verification for split commit-graph chains has been fixed
>  to check every layer upon load, and commit-graph reading, linking,
>  validation, and writing interfaces have been refactored in preparation
>  for pluggable object database backends.
> 
>  Needs review.
>  cf. <8a28a9d9-deba-414b-b451-dca1e4734088@gmail.com>
>  cf. <axnXbeuzPYno3OZj@denethor>
>  cf. <dd265fb2-86d1-4604-bb8c-ed47c494ff85@gmail.com>
>  cf. <8f2bb91e-2c6e-471b-bb93-5ac74d2b5cb0@gmail.com>
>  source: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>

This version has received multiple favorable reviews from Justin and
Kaartic, so I'd consider it ready to go.

Patrick
