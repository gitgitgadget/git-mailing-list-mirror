Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250546;
	b=iTLyfBn6sMQmMuSbbG0256WdO1ni3RKGJZMy1px36FCsQ/p+xYSvZ0kfex7JaH5FE68k
	 qzAVYsLGrhcMe2E/1BAFm4ms3WmAaPRgDg4UvSYjr/5njX6LvcIIk01pDOSNL99Lo7SFh
	 Appy4d8aR0wIhjKicog74aBgduOCr5mqcGkqh3mL/f+/jKSND8AZUbA9bn7aKLeK5Ze9h
	 7bUKmPidhrJyS4XSm2FsTzpUXjEW6SmqZ/ila7MB2xAXRe7P/Z5kOUDx461WDhmRh5b/A
	 TGXJ0/9vNpeA8IPaR6A5CPS1F2svxPkyWJsGHrArzlF9iCTqBsCaQkgwBLat8lqKigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250546;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=c0OAEekFSf66YOjBhPfxmjd5sH/n2yu47cLjmqtzokw=;
	b=3/drNPlEjVLuGk2dFEG09l3cK8xyh1bP4iLNDi1fgUYpPT4CNNBNk3zEY3ep6dJEKPqe
	 3hg7hhEUq8afFokEedfDbxAg5LTA2XjGKt9qa3FrVNOvN6YkBGrgbBa9UzQO6h69kYPna
	 N1olL++SAYOcgbD0FE93RkH2fuujgcz19/TFxNH40N8PTRW0P7Ie8uyuUJ6a8Txl+LDlW
	 35DGBZZ6Afh4yFFoWFt5fL/pI6eus086+Eg7l64PwUbH7isykF6SVofJmtfUCdcC+vLlP
	 MhjjWvV1kB/Iy6BQswX1pILYjRsI8jiigiQtMeH/zpywtzeqpQ5vfXPUF/i//0k/0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gReElELd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tamt62ig;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8834C606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8834C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gReElELd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tamt62ig
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9A96114001A9
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 07:15:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 07:15:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797250544;
	 x=1797336944; bh=c0OAEekFSf66YOjBhPfxmjd5sH/n2yu47cLjmqtzokw=; b=
	gReElELdKdQ90AaMZtiy754SLyeeRGFg+nlZzU7iOGSFeunmuB1SJmifUHQV8Z+8
	FI9xYtat61VoaMMHH/OXbE5sMK/z3gBDYadXwoQV3d5JbQkaHWjeww0MwFfWxDq3
	qhOk8eTy2kYTPSt44JEpk0bS8lKdKS8gkbaO3j4o9/iQobFemIzTPHIwFoj7fK2i
	mFlL0WtZ/LJ3t4Dgtr4uQBHSJgsbtK8uMejj4NpEjWXpgYpKnH24BoAYfeWHsMCA
	cXHD98vr6tGKcs/BansJrQBFMgdvrskTIJGIdePLyCNXfg/roXTsOvfb9AQ/5rdF
	BeGKWlvj/Iw61dic0NtX2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797250544; x=
	1797336944; bh=c0OAEekFSf66YOjBhPfxmjd5sH/n2yu47cLjmqtzokw=; b=t
	amt62igx2omPFH0oTUncUv+GLHxGN5de/cqg/gOkeuVleK+V4aFxfve4NyYYPHoE
	7pdytnxULVMK444Vm8CDv0+mRPIYr7LizPn6P5+O0tIZGhEmLaxVij7MvHLj4Fpb
	abW1zFHEhmNFWHcREqFiCt0tZatjddsgV6CBAtbOY+C71N7Nx31Iyp9wNgqPTFHZ
	9EsZgmBHNz2MzJEtgCI2YgD6m7QUca3ZWpG10gi1ROh6hf8LrvO/zreyv/ifu8o2
	bcYokVr0iI6TFqSTEEPKrdktq6A2FLkYZF3UMQCvSfQffn5C1h4WJyn80+5hhiSy
	AVZxrIiCQlIQBCjH5AXlA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797250544; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PIowNAg48NAWUSzvsSSh3636oxe1RAkIAPnn4RoDkHIeQkZ
	YyMBmn93iI2WyDgJgsdUqAxVv642bi0Opg1UNewOHYWbt6Z5JCJ5BorGmY2aDi00
	nJ+raeV0u9H2bqBSqOfFwq9orU7bzS+IFIReGHfckKmu3O1Gs9dl0gJ2ltfXnI/+
	WHqnpp3T5rk7ai0WJJ1zBh9gEcjYuMOIR1NfYgp0HvPzkLvwjF74Arhmvn2NM9tj
	4veZvzkNo/EcPY9XOJ2tLR1dH9I8+qMrQ2KrXyIb8ZhkQ5I6IqkaE+8AxB7MpcIU
	68/9Y1aTMRHELOHCQKXCXTCt8ecXBTiJQZVmo4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MPiLDzBiuAxlF7m1wyTuedr9Ym0x/tlgD+8JQhqRL24=:ZTHUZpges2C1o6Cya/1qxfsJUenXHBrrHrMdbDgHikA=;
X-ME-Sender: <xms:8N0fa8VrhOvUHBpvk8NdjnvkB_Wv_mFZ3YMqX5eS48HLlXUP96ddiQ>
    <xme:8N0fa4DYoiEOl09rzplavfWYt0OxdPaifNQnwP-1TaO4W14JIvphzd0Mdv15Gpulg
    PfaNuT1fg6jnJ5KINuigeaRhHrBewD1_IzGU1kHJ3xati-PsPGe2gU>
X-ME-Received: <xmr:8N0fa9w2V2sBUWFRUP9qyKXvaxlj7l5eI8ge70BTZ0Wxf9hZHhA3TA>
X-ME-Proxy-Cause: dmFkZTFPCIZwr3rE8VEnUwgwTwgo2Wg5c9500/NOycCAw602/PFD12Gb6+DNH2qH9v1m4q
    Uw3asIjiEFItcZsE9MmUIxhN/0vuVvkjEZypMiD5JbWSkFoWzeLaS8z2p/Btn3ToEp3O7i
    B/KgwqNwJUIdCRV5M5jAefPknCxloc5f0HOYe9kzWZ15Y1sns0EXkNZbz1hcA3I4hJP38w
    krzFJc/6DYIvmwFQmSSVY+pM/p3zkZggLakfFCXSMxo4t9k2k29T9FbdQ0zvKUAZuJkxRT
    +gm2Azu5CX3aX0Z+wZ7L9A0VFXhF00ir0H3wJhRNrL4XzAHXt+y6dhh+u8+AFIds6CdXFh
    Y8ou4AB4Evm0Q8d7btkFcN5ccCM6Me8IAuk50sb3SEVsk+t8x0P+t7y9JKAnv7pigrxf4a
    PMnFm4rG24y/BJrJ6ZECK4940VctvSHhYjMGF3icMvW60MNpHScE4SEdMv8jJNW9+I3D23
    8AkRgDAUyiZL0YX5z4IjyWaWhpWnkDjF2+6vU4az6tKzWuNHmIsGivNBcdkcDVBkZpIKE6
    jtZuoMqQG6QYele01Ec30WCXY9/L/jTNIl1jxVLHR15/L/rtFhGuTOHS4fdj8291PgMmTY
    i5R40QBMaRn67mgK0uoYRtWQmXkzfMgBF7EWF6yAOy+2B1TsKr/L8Youn4Xw
X-ME-Proxy: <xmx:8N0fa1CHBlOtVsym1fyg1ypBQcMUyB-R1jMF2DNdnNzYBwax_EBuKA>
    <xmx:8N0fa6b4er-Xp-UaRks_YWC9tYh5nqwBh4yS3Tsdsq-7MKEKNgTGcQ>
    <xmx:8N0fa9iDWjqDziOiZAHTy_lp_hFt86I6fhKS2-fuzHZzFDeiALvWXA>
    <xmx:8N0fa8488XN7Pc8J2rqnU9EfMOdN3_qpa1fCWNN6rl_oFwS7fhBh1A>
    <xmx:8N0fa8c4TKG-2Pbas0APpjzs9ZHdQYOpX1gFj981WeBDLA83JlqEqh3O>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 07:15:43 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0ba8d68c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 12:15:41 +0000 (UTC)
Date: Mon, 14 Dec 2026 13:15:36 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Jeq via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Jeq <wenjieq2013@gmail.com>
Subject: Re: [PATCH 0/3] xfile: add large-file exchange between authorized
 devices
Message-ID: <ax_d6ORtjDmGOkKv@pks.im>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>

On Sun, Dec 13, 2026 at 12:45:19PM +0000, Jeq via GitGitGadget wrote:
> XFile lets individually authorized devices exchange selected working-tree
> files without putting file contents in Git objects. Git remotes can carry
> encrypted announcements and grants. File data travels directly between peers
> or through a configured relay.
> 
> This series supersedes #2520 and contains three signed-off patches:
> 
>  1. Add XFile commands, working-tree protections, documentation, and native
>     tests.
>  2. Isolate first-use test state and explicitly initialize XFile pthread
>     mutexes and condition variables.
>  3. Temporarily backport Alessio Attilio’s long tree-entry path fixes from
>     https://github.com/git/git/pull/2514 so this base passes t1600.13–15.
>     This independent patch can be dropped once the upstream fix is available
>     in the base.
> 
> The series is based on effcdde351a5f37d13f21ce6d2af9c61f156cfe6. The latest
> GitHub CI run passed on Linux, macOS, and Windows, including win test (5):
[snip]
>  76 files changed, 21913 insertions(+), 39 deletions(-)

Sorry, but I think for this huge patch series that cover letter is not
nearly sufficient to give readers context around what you're even aiming
to do -- at least it's the first time I hear about this thing. And even
if it had enough context, I doubt that anybody on this list is willing
to review a code drop that includes 22,000 lines of code.

Note that I'm not saying that the idea itself doesn't make sense. It may
or may not make sense, but in the current form I'd expect that you will
not have success getting any traction with reviewers.

Patrick
