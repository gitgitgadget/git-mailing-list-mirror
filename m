Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913703;
	b=chEcQYt0dFgMMRHfsihHhjmf+mXu/6d4l0B8Hyqx9cG9kp5G9GxtKbX80W0HYGMdnYdf
	 SvD/Ztxm+3TTGMatDabHN+6u+OFadzTjvMASEc/4IYdU5JZ4h5Sk4Beeo3U02uorMz7+C
	 4IFPh2Rj+NZuWSqEBhmgKdYFwK13nfiSqM++QQ8FBcidmmnr2hY+Did3kPlkWrfYSDPZC
	 LnBKYwSxi1TBGv5OJrmoMWpeE45K/byMhsi9q9yg70O8kHuU2Xw3Q2ZkpMdJMKuzaRAUJ
	 EZfdLRjhqhG98KgdlH5hQ8samdo9981LC8iTof1QtiEFNB5VqdO0flOckWI82FJalcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ebZvfxRdedIoJlfR/Kt9r/cKBEUVB85if6dBSpIAxto=;
	b=4S5rbkE7mRjQU9eyflSddyBcg1bAxyffdbbHXbDaJSnBeRIHn67THGOhDeLtZ40yVDap
	 jd4+Uh8bYV3FTKIUvsivPiaBMqBOe58kFHKJDS3smXWAInR/UfiTkqGTwqSvwop7kfT88
	 tCbtduwcyFiSYYhc+HI5f1M7utzKw34Yq7kyCrdbBB3kKYpmeh91jTRZM010wcP7pNQNq
	 Ep7DNkwW2FBLy4vIry08TJfW7k04O5RgJw85yEuiwKUl77AxNw0QNsK/JMXC6Z6l12VdN
	 mW6cLb0Nwj1zvmmNyrSeNBxQB0ziI3ZnUTzxjlA1t55oCFvGe73YoQh27Boq+No32RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Er8IIysY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B3HTqPbg;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B01C606A33B
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B01C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Er8IIysY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B3HTqPbg
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B1E2D7A00C9
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:28:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 23:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797913701; x=1798000101; bh=ebZvfxRded
	IoJlfR/Kt9r/cKBEUVB85if6dBSpIAxto=; b=Er8IIysYfMGUOHY5P4uioWgKgf
	3CMfTps0GFBvQJfjUp+wGWrZtiFaZ13TUVJS7Rf+R4OjK1ytdpoX9hqkYGlwFK2Z
	XG1e8OwNgU4Udk4aRBoFvFPF4jI2aSgg2Wa5P524xJnrcRRw3GoIbkPVNMWQ5jQl
	xJD9vyrBgnrV32DM4AAESmMoLwq8N6f88cttzQrKt9YOrypJENAVBJWf6+LXXDpe
	zDFk6LdQ7ZZFvQ6F1EW9w2oLsldiO3BQT/pbPjd/Afns9P3JU40yKGHLLSsjS0Cv
	dWMccC+f27yjS5tQyVr02Tivl1DYBLI10cP8wIAL5HF0hdlRorlndSU/crnw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797913701; x=1798000101; bh=ebZvfxRdedIoJlfR/Kt9r/cKBEUVB85if6d
	BSpIAxto=; b=B3HTqPbgxaIwzOo0ySFZRi7zC2YzKoELSPhIe1xL7GA8SeOovbk
	e4cxchqZJSLTtHxWEtfIZKGE0CuMthRKRUZcu2fJMM8E45x1jtsoMJAB1PnzXDy7
	x219y9Mddsd+rseHTkeCWL32Dr7GKGpd80XMsBbHMeuM7fq2LJQ1dn5s46FjBs5V
	1EPGuA9LLrTeRgitegsnUfVHDIeOrYmc5UhJkE2opEZjRrb+HcnU44DA8pVOEqWd
	BwVSqjc+WNz2nm8tciT2ggAlyvolxhxzKTwvOYmOrULqP0lr/wps6Yk8rObJy+7D
	dhrCfPSXro+Ojpn1rZ6iDJzCoJF2DhwSD/g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797913701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Elom/GJN5L8yW0YEMzv/muoz+terUsHoVdoGQe0HbG2zNbm
	BwKlUy5gBFKsHJpCNYlz5iQ16Uprr+7Qq6+a+jC7CeU5BSBkV9uxXI3IgtLe9Se0
	zEX19FI9sQ5pj/4L6NiGhUBn6jF/blPDlBv0KSgbNnfqsA81y/u9a7+apDVu5GQL
	bVzdmso98q26BvgrO6C1Ee+LCSSoL2QmD4DSq2UWbSWimihwf6MDLSN7fRbh4KvE
	qx/ai07EPfqH+Ls5MxN4lbTtHvYKtCDmTBuM+Pj/whyyZPytbUoO4I/+fYwh2PH6
	IBkQCNT3Ld12zxqj14aZPXzJQd3ZlgnaxqYupmg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F/2vQ9KXY0s4qDdhXN3ZWQnzVAlc+I70CpYfzPe0Gus=:9MzrhkDuhxCYG4Z4T3sRqK7FxI4mCAVYkB4a8fw9hU8=;
X-ME-Sender: <xms:Zfwpa6QkSdm0zGTQKqY5NiRhgtpGFXqMDWYTX6Rxg7qSgotlZwckPQ>
    <xme:ZfwpazczsTGQAngXQ0WDW5OzUgj-Cr-y_8I51W8i7Aie3rWpxv7WYOu4cDbKmdBfr
    g9_scg9VseodQSckP2kAm4TfcnbVVbHiSPuouV41FlEFe4SK6iO6_Y>
X-ME-Received: <xmr:ZfwpaxqT7Y1LW_NjYdFoBjWwF6q6LQ_QpuQeYMtxnvIcHnoWm_0DLZgXkJT2WSpcjr3RWCIH6-acqlqoWT99fmaDxKEcmHgdIw>
X-ME-Proxy-Cause: dmFkZTEY7fjP7ttB0mwiIg2uyCMUDQBzpGNdM7YnkwDOniF8uGu/x6PDpE319/Jl7Rlwaf
    BiQt8aBDlFdUs7FXhvEaIUporfuY5pjppDLbfjRSnSBQhK1MmDTqs6051m7v6iYUZrwl2Z
    N1DGKTpreCAyHylk5RXanqg+zjTd9gak7xzpGUAl+ecD1WqewhpyGczvmff6sUADv5sMNm
    vO71mSH5nrmYmheA5KBpUbg1gmqZ26omZ55avFXlvTHGCm7KtWjt6Tha7DBngyHLCJwAM4
    j5Afj5m6za402S/Npn4wESoWUdlbYLy1vLePIYMGIroW/YXbyvTTku/K/fpURBAKwXR5Sy
    Mh1XtHITRTzexQ3xetqWKAYTIV1AXIO29b9ywFiMrYXZjmYZZ6DuvTVRhReI3ST2b/YObS
    DsSM1O2cR89SSAqopZS9lz3WiaEBAAWj4puA9j+KeTSm2gR0R4yEVvvZp+JfVd4ePvgYUZ
    eZIbsfCWpUUo44Jn08DIMKbfkdd5txqYspzZGytB7Ggv7OhLyfVmcb5dUrHYiH5Qx9/jJA
    sGPcYVMM/yZUH3dI1xWLwIZVt5fCuUlclL8lrdFKgz7EF1tk3RF8Hq1btGr5xV6es/QuG2
    nUboUNp10UpsjBjLMSD5YrXVd1RDx0z743ndWP19CuIdZ/CPaUxbUMK0b67A
X-ME-Proxy: <xmx:Zfwpa89tNuwGu1oBow9Px_8OMK0pKqPosStcmKUmbTklpozLafNhfw>
    <xmx:Zfwpa1eKHp3KudKAN1XeeIGV0tc7KwYqqsY8r7cd89CRQ6hcoAB_yg>
    <xmx:Zfwpa-Ivr9-S0WjcSRtPOq-OPqs_HeSXqx9Pk9q7o9okpp18s_8Zuw>
    <xmx:Zfwpa9jl_NA5S9qjUVTwHfuw4akIx9mgbUIegbbHHXr4rbc_bxEJ3Q>
    <xmx:Zfwpaz3h5Calg5GG3e7d471_9uvOmI9JYiv_ntGcCmInXjOO1832cgHk>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 23:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Julia Evans via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Patrick
 Steinhardt <ps@pks.im>,  Julia Evans <julia@jvns.ca>
Subject: Re: [PATCH v4] doc: add tutorial on branches for beginners
In-Reply-To: <pull.2307.v4.git.1797867650002.gitgitgadget@gmail.com> (Julia
	Evans via GitGitGadget's message of "Mon, 21 Dec 2026 15:40:49 +0000")
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
	<pull.2307.v4.git.1797867650002.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 13:28:19 +0900
Message-ID: <xmqqqzfa0wik.fsf@gitster.g>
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

"Julia Evans via GitGitGadget" <gitgitgadget@gmail.com> writes:

>     Changes in v4:
>     
>      * Replace the commit message with Junio's suggested message
>      * Various typos and minor wording changes (thanks to Junio)
>      * Use git init --initial-branch=main since we're not assuming the
>        reader has read gittutorial, and explain how to rename the branch if
>        you accidentally ended up with a branch called master (thanks to
>        Junio)
>      * Be more consistent about the commit IDs we use (thanks to Junio)
>      * Mention that git branch -D is the more "dangerous" version of git
>        branch -d (thanks to Junio)
>      * Update the section at the end of gittutorial to point to the branches
>        tutorial. It's no longer true that this tutorial doesn't cover
>        collaboration so update that as well. (thanks to Junio)

All of these look familiar ;-)

>      ++`git branch -D` is a more dangerous command than `git branch -d` which
>      ++we introduced earlier: it will delete the branch even if it hasn't been
>      ++merged. It can be annoying to get those commits back later, though it is
>      ++possible with linkgit:git-reflog[1].

I am not sure if "more dangerous" is the first thing we want to focus
on, but I'll let it go.  From the point of a person who needs to use it,
it certainly isn't.


Everything else I see in this iteration is as expected.  Nicely done.

Thanks.
