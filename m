Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920905;
	b=Ol9IgyQxGtkrQ2U2JWQ+ikjnVYpDHuMSmYUNOqdoyEefQMThrdVhQ3MxDBwfXjgzC0FY
	 VCdjk6USdAQTtTinBvNnJjXz+slCT9XTp+7h0s2FPuliC3kDkRbrSy/79rzP84I/dmzSa
	 yfOghnXN6184IuN2TJqzwLTrcRtHPlH2yUuYa1GG2gll36s4VGalLoycdRvnG7SANQLT3
	 WnoBvEBDJ/21If33fjupDzRjG07iRnAzndWxJ08+49dLXHGahWEqJ8QYw6mP36xuZh1h2
	 VvGxmYg8psqjrSWLRvLkFf8fhtqTR0o4F3RxZXy1BN8lx0q6l6AlnWe0tcUAJIWGJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920905;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=kbwaGx7VZIpTWMUsdJnp+/L4PzNmwGxR5286ceD+oEQ=;
	b=rpccEVpo+6cTbgjwwzzu+JAu8GpVRivo57gKd7gXk0O41v2FBb2nCuSjYVuRKeM+kSJi
	 IO2mpWhntFzKCwwfRZhT6l1QRM9uIUg25WUPaakb3PRV60N7BBkWzImdzh9fqL/9UJ7Cb
	 q2KWkHPWT6iqpBhuoyQaXn7D5ZI3ZM7xnczqiOjzrce7R8zh3Wi59rLB2MLavPFyHPpis
	 nM5wF3szb1evITaX5yZLqyWMe6Zq7wQAANjBjFdKYmuX1rPtHr6jph3nZc7OlUrRx4kGP
	 2zZzprKYLhvNQEUoEYYm97aONQv8vwcrp7nXiz57Dc08tjHzftXFuowRiEZnneq3pVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="aN0/3gwd";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZBVqvVpV;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC80F606A336
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC80F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=aN0/3gwd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZBVqvVpV
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E33E514001A7
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:28:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Tue, 22 Dec 2026 01:28:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797920903; x=1798007303; bh=kbwaGx7VZI
	pTWMUsdJnp+/L4PzNmwGxR5286ceD+oEQ=; b=aN0/3gwdiQ1HaD6n2cT8v4srek
	cbLNmPMnvtpTlaip+gJEzLF3fmelnQt+oc971ItiR3ZjCh1TxRGafLHoIYY0slpK
	WG6JKlIOUjQyhd5ttI4VYHg5YXTuTcGmTqODbLfooj+HC+JO9wAOlblqTiOR8Cex
	ihX70u/msXAzRc8PaLn1g9vGFTeU3bgoxpimuqeeYjGsymbvpSt6L8DMv1TpWx2r
	Iwl420eLDmutXr66nARUIPS4f39sz0j0v7/EJ2NQSclPjXWZR0jQX8u1txmfcW5e
	FtupdAvYIn3oGf0GuViqudh5z3FHbzufUDDsjpWVBZyZF3dUo3DvmWnOv/yg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797920903; x=1798007303; bh=kbwaGx7VZIpTWMUsdJnp+/L4PzNmwGxR528
	6ceD+oEQ=; b=ZBVqvVpV5oJvQF0GqX4WlM8u7f3u85y1MKg6yYwfotemG8cXciV
	g8/6PKVKpVVPzIjdH7hkxelVmHFSMPA2RbCp6xJYQmnC11FkqHdooxg18QJwyCAL
	WF5IiPjAVzZyO9rPRsHKI6YFOWDZ8AhB3q0xQra4zYk1IHBIfckYcnrbVxQtyWHv
	Awg50NEGLkImTeP+eiH28ClFk8B3gb3MYdG8kH9YbbdUVTvF+D63JiH2MTkv+feu
	Z4M7L/KifPh6IxO1kC+7FHxntMgtAK64/s/GD/wxb8KX7VTd3evs9YuTk3VgCXRc
	fMKNwlXSi0DXa++5bSy89Uo3W8cWAdT47Ig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797920903; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jVYSX2SebPBJzy3jQYeVaVYMpDL+luUSeyLKGWigMsPPegM
	W2gFDCwjPuEZti3em2BfakxwuJ2TpKAA5lOmqdKon9LNS5eOiBc4N24nfJUIfIl1
	xTpViWpwTEmmBu1k8vqMG5t7UGKApS3f6x3EUIusL6XaD7dPipbHX9Hadfn5wyO8
	qC9OZJiVvpJpAXwCNHBne6uzyVSThgz75AtOyrAMC4UCE6/D5R0NkbT0Z7U1Jk9X
	aeWZPf+mwFNrKiQwYHUt0gUOduOpROb4lgGhbrHQN8BlshVLiwFYWW8vAorritOJ
	5vjBHHov5FC1Ne/2XR4BYpB9K6xLrgTuo//UbPA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jmBeldCbXCNe8vchPuhjHrDH2TLsftd8Oioe+Sqgdek=:PpDldq4WvnS2OsAiL55aY+s25ZSrHuhNLDg8RNZ488g=;
X-ME-Sender: <xms:hxgqa5XWxMqHy7Y1nXLO6ocAlB7C7h0BsD8LNmQlTcGwhZ6x-B8mpQ>
    <xme:hxgqawciIlH4d01FZOfimd3zpKeXiY6a15rVyfW45VBolgS3aSe0-bplhp3LnMehG
    F22iOzu1jkffd8uhFJErCTgddY1Xu3sLS1PcllvoL2koluAj4_5q7g>
X-ME-Received: <xmr:hxgqa9tZoUkBeJZqE2sj4ae-PhJUeuWhrjxxjByxyEkZfuJUrdTdtBc7EJhwFiWp66av1fxncVfyDoKoS-s-jrsHWzNmuX0tNg>
X-ME-Proxy-Cause: dmFkZTFu7S0kmtJ6AaUkqynPCxDtbIQZNP6gdbVD+O//55RDK5hkzr659PfuSPedoxYlci
    N3G4mQzns+t1fn8+RGru8aGjRNqB+GYwdHSRxrU0Tzl0APn7TXP4ARUmnPsVMTzuj/IpLn
    9BWdupaxGPfEb4+cgQva2pjKoGjoJbXNaWatff1LCkJHJKczUMWQZGS95jKniZbMrArVcX
    cmMlGEMLXtyCureQrUqX0GgKXkXzUuRBhKsHtcj1PTs4J4nq+8tYduLMp/3GNlYjSz77br
    I0b0AEUcPyuoqpMVt9KC8DnmFwHAiggu2IOCNLWNZpDgW1d5KCrPW+zpxUSeFa773LNBGy
    TVt3rO9QaoxL4ddBnT/LeFoSYisMEyP00tcnsmpLakEbKxOu+41BSxPNgSRp5JW/cRTEuv
    ITWyRhklJYktksEYk9yU9bbzGn8qadV0i+nT3WV+L5xCvNKIKCL4Zi75yp+BnjZ04NOZrj
    zXMmL3TrVN6YX7DtBQyVcq1UuT2dg8btH49BaU4a/1cGycMGDGpQZnoMLvxAScYVUPm7g+
    G0vMW9RsG5FLMRwe/St47rOTxEc8j1ZWuTDdcv+QYYTWBxpua12QzDUkL4T3ebueu+5y2p
    VEM/yqPVHEfAifAehS3pX5pW9gNZ9ZsXhhbazauZ4pv0FJmA4FaUCD84dsHg
X-ME-Proxy: <xmx:hxgqa38u85UAJwDixrtEjscX2tTRkSitYozLc8x0xkXp2lamvhlvPA>
    <xmx:hxgqaw2jeoiq_UgHTChoiXfoHKG6p5J_6FNQQOmOz4hlEgBc9ei9fg>
    <xmx:hxgqa0B0reTdBThZvjliN_fEIbMAopMTyBuA8fOg3sGxX-YpQfpOUg>
    <xmx:hxgqa0dHhTXhNTNCGbYx5FCFUGhStPbTiR179CbnwGGYTzaqz6wL7Q>
    <xmx:hxgqa_ArOfN8VRZ5ciIenH_76o8wr_kx_9dTrNEF-Zp7otzOFT4B10Ws>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 01:28:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>,  Theodore Tso
 <tytso@mit.edu>
Subject: Re: [PATCH v2 2/2] Introduce guardrails for agents
In-Reply-To: <20261221-pks-agents-file-v2-2-b8ad8c767ff9@pks.im> (Patrick
	Steinhardt's message of "Mon, 21 Dec 2026 13:06:01 +0100")
References: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
	<20261221-pks-agents-file-v2-2-b8ad8c767ff9@pks.im>
Date: Tue, 22 Dec 2026 15:28:22 +0900
Message-ID: <xmqq7bh125ix.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> Our guidance around the use of artificial intelligence asks users to use
> "AI tools carefully and responsibly". Most importantly, we explicitly
> state that we will "reject anything that looks AI generated, that sounds
> overly formal or bloated, that looks like AI slop, that looks good on
> the surface but makes no sense, or that senders don't understand or
> cannot explain".
>
> Despite that guidance though, we have observed that the number of
> patches that are very obviously generated with AI has grown quite
> significantly. Unfortunately, generating those patches with the help of
> AI tends to be a lot cheaper for the contributor than it is for the
> reviewer to assess it and provide feedback. This creates an imbalance

"those patches" is plural, so "assess them" instead of "assess it".

> between contributors and reviewers and further exacerbates a preexisting
> bottleneck in our community.
>
> Based on my own observations, the following issues are the most
> important ones:
>
>   - While the code quality is often okay, the human-facing prose like
>     commit messages, cover letters and messages on the mailing list are
>     very much not.

"the human-facing prose ... is very much not".

>   - There are a lot of patches sent for issues that are of theoretical
>     nature without much thought being put into whether those issues even
>     need fixing.
>
>   - We receive a ton of security reports, many of which are of very low
>     quality.
>
>   - In general, there seems to be a breakdown of communications where
>     contributors just churn through versions of their patches without
>     engaging in any discussions.
>
> I feel that especially the last item is sad, as it undermines the
> foundations of open source communities when there is less and less human
> interaction.
>
> Now we could of course just plain out reject anything that looks like AI
> slop, and we probably even should get more comfortable with doing that.

"plain out reject" is normally "flat out reject" or "outright reject".
Also below, "one shot" as a verb is usually hyphenated "one-shot".

> But I have the feeling that this won't really help us in the long term,
> as reviewers still have to invest the energy to identify and then push
> back on AI-generated patches. And having to reject an ever-increasing
> amount of patches is a rather dreadful task.
>
> Let's try to direct agents by introducing guardrails via an "AGENTS.md"
> file. This file is specifically _not_ designed to let contributors just
> one shot their next patch, and it is _not_ an endorsement by the Git
> project to use agents. Instead, the intent is threefold:
>
>   - We ask agents to push back on contributors to ensure that the
>     contributor knows what they are doing.
>
>   - We ask agents to not write prose for the contributor, as the results
>     that we have observed on the mailing list are simply atrocious.
>
>   - We provide context to the agents by directing them at our coding
>     guidelines, AI contribution policy and documentation of our security
>     boundary.
>
> I have no idea whether having such a document will really make a
> difference, so we will have to wait and observe what happens after it
> has landed and then iterate.

That observation fits the cover letter well (where you already say the
same thing), while in the permanent commit log it feels out of place.
Perhaps drop this closing paragraph from the commit message.

>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  AGENTS.md | 64 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 64 insertions(+)
>
> diff --git a/AGENTS.md b/AGENTS.md
> new file mode 100644
> index 00000000000..4e60afc8098
> --- /dev/null
> +++ b/AGENTS.md
> @@ -0,0 +1,64 @@
> +# Instructions for AI Agents
> +
> +Note that the intent of this file is to strongly _discourage_ blind use of AI
> +agents on this codebase. Its presence does not mean that this project
> +encourages use of systems that pay attention to files named AGENTS.md.

Forgot to say, but we need to ensure how this interacts with po/AGENTS.md


> +When one of these rules keeps you from doing what the user asked for, tell
> +them about the rule and explain that contributors are expected to understand
> +and stand behind everything they send. You should also tell the user that
> +violating the above rules may result in the user's patch series being ignored
> +and is likely to cause reviewers to ignore their patch series going forward.

"violating the above rules" is done by an agent, and as a warning to the
user, we should talk about an act of the user instead, perhaps like:

  You should also tell the user that submissions they do not understand
  or cannot explain are likely to be ignored by reviewers going forward.

or something.

Other than that looks good to me.
