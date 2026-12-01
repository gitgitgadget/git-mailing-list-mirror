Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109791;
	b=QUZFZoDxBSegJMgCaN4akbI5XVAYDbhJ/Gy8B1HtkPmwtfOCQ9TMqKF6uL3PypsaauUt
	 A3znqRU6/PbddTohciTnuZicCfdcZZXAYnmtgHTn9y8I3uX+dYO8qZDNsUqeoICQNbGXh
	 e15CR3/dDzFScsdQfQWf2thQ5AWsFD6vmPItQq/KLhrZ5J1SkzUQQtI8y22aBguN27MGk
	 Fraxus3hLQe4OXmQ1awIl4j3w7g7N84VSTd7V01jRsSGr+M1TojpNTbuOeEsvRtz21A15
	 280OBABRfjxYKhDqLMvjHLSJhcvT4G10cwOfN9QpswhNWlu/6t4DaaHZKEwcp7uRqUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109791;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ql9AhymkbiHtHl9rkxamQN08KIiOueFcion1wFqX6sE=;
	b=iJqmULnNpXjvbTslAHIk8BhWYqEHyMl8QJg7VLIt/a8fUv+XblJvGdfcVM5KNdlMhQP0
	 opKUZbLZX4WJvRcDzG83ErzKVKrtjl+Z9tqz++q8aRRELPeQuzUH7JT0IHX7QeCbBObDt
	 SEuvCYUsXR56g8W8OC/SaqbsgsN4io9rtvImM/YYXzmKK/wjrLELkv+jBtEj7n6d31PN+
	 kK6PbK8FZP8odkmW1jNmt27gIhLhtzI8fjYiwJX0EHHFqUsMWsTGtUJ+xyi1W7LGiLrug
	 eBEmQKVtiUpGcPtE0aHWJnzoem23vsQ97UHECYGoN0+z5xy4siztZ1UnK9ZPI9M5KUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=KFiqiN32;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MMMhJklR;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4B5606A68D
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4B5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=KFiqiN32;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MMMhJklR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 672EA1D0059D
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 02:23:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 02:23:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796109790; x=1796196190; bh=Ql9Ahymkbi
	HtHl9rkxamQN08KIiOueFcion1wFqX6sE=; b=KFiqiN32LWX6I3ty/P3/+20na8
	zM4NQXs0Z03Mqi9gSkJOTM12UqxlmidaH03ND8NnmQK3F8EXoZgYtRxbfUX60xfg
	f/aZbKANRkzuquq3gIOtOxBHodE9an9JOWVGpjIvKi6wFMwmpIB56ePdwIJZ7+V5
	HOEPclA0Tp1nHNuKF/54jMWTm++H+aCSAK4A1yp67U5yrXOUun9OFcw5/k40in+g
	2471Bw6WA1uKdRORFmOG/BVBUrcMlgSE40J8o6CZqq5JguWceGGWAy+6tNAsL4IJ
	FdP+7VJuQHJ08x8mGSkWOD4qCDKg6+07xhU4MmUAzkgCJBO8RSTBHPqBV7Jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796109790; x=1796196190; bh=Ql9AhymkbiHtHl9rkxamQN08KIiOueFcion
	1wFqX6sE=; b=MMMhJklRBs71Ad+NyRuruS3sKIp4TJ9JyacKApTzw38M8f4Xv6+
	0guqso4sB0cIxa94X+ED94Cqaee49l7C+v5svGBZAn4TZgUkt2jcpTb9zzuo6Rtz
	8dW4Pdy63RN5O/fhyF74DZ0n+2VPlWpQaJANQQGUlINE0nIy/fiUnteb8rryG70L
	FV15vgUStUvRCcT6smNX1/X5Li/6NqNLvPCoo+8CR63VfxYaFgDP53dqdZ/2UGOe
	Vt9NPS5d6PCEasoF5j7Otz2dWxWnx+/m/PGYq9KZ/t9cnqBb2i2O7Vhvk3V6OgON
	LcSbeII4smhDVxOFhfmFShsvrJ1/tVK9Lxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796109790; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kv2MW9oZR74apoc49yg3yg9kDprVc47yLW0h7DJlOLvQgNi
	hPSpZ0d66Ky+UcU4bG0xOYzxMqSmQANudvpOBqU8TNj0z2ZzRHa5HnN41hsu/LAs
	DI9bof08Vq8TvGfR5C7u9D2Kl/1grnVWXjwwoRIPyyDcYuBzcgBhCK8NPd4crzTt
	LZfHSrsue9PXFPWd0+P0eK7j6YMBXpU7tlbMDzLTMjLbBG1lVb4Ln4XPLtn8/P6o
	sq4zNtHcUUQ+3jM3Ngjif3dxYPGMMzoQNhot9jVDlGrabm8oCfDRpdpYJcKoiPY8
	fAMbTzgaZFYggqUd6V5BnAsb+sTQG3jUEHs8/OQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EzoSV5u8I0nOLBroz4ZVJlZJSSRmJxnpLzf4p0AsFfA=:WF/Ag5FIigm8CnjSAe+f6+ogn9GbjXE7UNp+NFwMzeg=;
X-ME-Sender: <xms:3nUOa1NHtyPQdTfxytC31xuT0jEJQeYO5isx1vr0w3RiVgT_Zyi_EA>
    <xme:3nUOa--w0PxxU7YoACo0lgty2YW9tIhk_bA4I4sF2qVjkeDT6KvKTbYP1z28IVKLV
    7QN_hvpdld_T5jGBXCEnLZe0rc8gESDCp1ozdhPXwrKLnEc4WOR_HY>
X-ME-Received: <xmr:3nUOa5QdEPAW-hsPqNJwrPrG1_SkLfW8PdrLP-Si7OIKDgR6GPVQyDkyC-q_G1PbtA6mJQ>
X-ME-Proxy-Cause: dmFkZTFmdSh7eOnt/Ynb4hMQ1pBLqV+ds5RMPRXXi0LxpBKhk+5hwNsKUQUnfuzExbTe21
    OxiAmwhzOU2Nq+bI8FkCVUx0uGgxe446xlYeeAPanP3lESH+cuZBAetaRVllHeiQ4dhVp5
    P4WEK8qPn/zfB9THIxZJI9HYdAfZiZjx6z051sC3Ker2erq9n1p0mdQNN/6FWRM+igO6+N
    So+1C7ZzliqSL5iT9jHUAJkeEcCj+q0V06TxjwgeysUO9qp5GnrK/U2YTwjZjiVOgwGPou
    Zba4edOn8MUkgdRvlXmwknpPebsxj3o5uIvb9FHBcc06mcZL2gGKoxHX+QE3XlQhV1GJna
    nWeZkx0QAzlZLpNAcnt6wXH6z12die7kHxa9tbSRVpJkAsJNSWkarwF2esxSRcdkVy71p9
    zHU/scBchk3G9NVI063fvXnvw4LckVKWGMwz6gknUM7gVRD7o7KtgqnG36ojmouCUygS64
    Wes3ZtUThr9Vqwu66US2EAkH6O2FEwCNVv/0jpyT11F8o8yG+U1C9siaGk/mmg+ztvW9q8
    E3pT7cKBm7rocoprF8VcYbCODSaCvo3NPCtQetWXC2vkHeEeIIUYHve6YmAFLs/CSjrtNn
    aq5aflkvEX3FYITnNNra/dafRY5tPoItbu1QUKnCvO5l7yQB/3Kzxc6p7ncQ
X-ME-Proxy: <xmx:3nUOawme_ybAl_SeQA4x6NFC-fMP9bi9Kt-gnZyXtbDpj2yQUjAbMg>
    <xmx:3nUOa5SVX267r8-Fxiefu0BdTt3Wj8ygwExWrVNBSnVGc3z-ScjIgg>
    <xmx:3nUOa-P1G2pmsdDK7xbD4znxr57WWPnmYfDReb9gJv0CciEa3A47Ww>
    <xmx:3nUOayW3AFzu2Ii6ViRA6lFaDPwiQpUdE6x61KxMy-9R2tBqDq-f2Q>
    <xmx:3nUOa8yE1LIR9wyRstXE7BGE_L5dPUThL6MU-tGeq7gxxg4H6k3Et2TU>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 02:23:09 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e39fe7e0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 07:23:08 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:23:04 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,
	Harald Nordgren <haraldnordgren@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v4 2/2] t0000: test taking over and releasing the
 EXPENSIVE lock
Message-ID: <aw512E8H5qZFNcCW@pks.im>
References: <20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com>
 <20261128-ks-ci-long-test-hang-fix-v4-2-f117badd2e13@gmail.com>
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
In-Reply-To: <20261128-ks-ci-long-test-hang-fix-v4-2-f117badd2e13@gmail.com>

On Sat, Nov 28, 2026 at 08:28:00PM +0530, Kaartic Sivaraam wrote:
> The previous commit serializes EXPENSIVE tests with a lock that a
> waiter takes over when its holder was killed, and that the EXIT trap
> releases when a script dies while holding it.
> 
> Add subtests checking that:
> 
>   - a lock left by a dead process is taken over, held while the test
>     runs, and released afterwards;
> 
>   - a lock carrying the script's own PID, which can only be left by a
>     dead holder whose PID was reused, is taken over;
> 
>   - a script exiting in the middle of an EXPENSIVE test does not leave
>     the lock behind.
> 
> None of them has to wait, as a stale lock is cleared without polling.

I would have folded this into the preceding commit, so that it's easier
for the reader to connect expected behaviour with the new logic that
you're adding.

No strong blocker though from my side.

Patrick
