Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851286;
	b=b/S3448LAm+mUPJtFtmdBnmy0NUrw3du8f342AOvqOfmNiTME2jl9K5b5nTBN3BbUZgs
	 wl4+ZaQT55BcR3wGtXP6SHC7xoBgsjMHSay4MXOu9jrS7vfPfZrPqY0rlKsxrUQqhaIpW
	 /3p5n+VCzYBXxArnhWJ+9nQ/OcUN8WVFqA9r/Fh8EMILSw7kzDZdb++KIVfJsOGZ0JMRG
	 YbS+QE4ZmRwFfNMaPXbPH2cRH5tAlyj2ucq/hfxrW2FpzuCWJSBrFXq5YVbMmkGYTQ501
	 OQJ9jTSJ8HNJ+GSkgSM2668vUZmHXFIxO9coUvDKZ9AeU0Nq4OEs81hUQqNQmzJOTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=k8BweKn9DQmprXwJ8AE+9rylrhWveHwJK22wJvQZZVs=;
	b=ve8z6AroJnqUfp0LOIPOx2A0rncstcs03ml1fSRN/2rf/61xsby1PjVb3fbNSw9GMzJF
	 4bQZdCFO/Bx43Wh2ulwYfj1KtP1NeycY09OtUCyQaRL+pIgZJM4bW7MIjstePWhgphivT
	 ikmzMZU1wNgCEryMu6XjsYCXehMEprXOHQgiAyhSmJtqnNGGj+CdIFdxIMni0DsSt/pR5
	 ryfFuWkMHxNTLnYMDXbtFFvkUI5mVuzbNw8wY859dqZGZ0ClLM5lfdDZI/S0q6ukKUzyH
	 v0Frr50esWUlF2LWQmrIZu0aObttp4M1RIwuX8FJQhT8fEdi27Nakugwq8lP+OBNzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SLxztWdD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="GOR/dw4r";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B86606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SLxztWdD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GOR/dw4r
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 8D216EC0684
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:08:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Mon, 21 Dec 2026 06:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797851285; x=1797937685; bh=k8BweKn9DQ
	mprXwJ8AE+9rylrhWveHwJK22wJvQZZVs=; b=SLxztWdDeBGDrGnTKyynN647VC
	Wgcr1ELowa+1uVeyHd0IVQEWzVq5Unc2tX/b7/1balez/7C4hpgxO/hXS6Pk3a5r
	CGpNl24tDyI5xqRPj30Mogq+N9vGnXFtklQbrVye+GmRUTuy0UkYI5HO5nlJoDqM
	WOH0Owek/HbUfeGB3542gijXHKoUY2IX7Xhui5EYFgcSc4o5fxut9Xvic9bvJfDA
	9cw0hdDxaWlxYHMbI3CNtkR+xtebXJ5q8kjG/u2UVozLkB1oTxs6+a3M1jgjSSNJ
	k2EVyxxHmBcUFWrjq/ivo62vO6HLjimgUA39/8LwuFRkQLbjIp3Riw1HstHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797851285; x=1797937685; bh=k8BweKn9DQmprXwJ8AE+9rylrhWveHwJK22
	wJvQZZVs=; b=GOR/dw4rHuTmXicmUA0QEeJUPLh4mECBut/GKO6uSd/3n6bmHYm
	ktgcVnnuP97JMHc0Ug2xgO7aJk/2GEo0LIZ7QcRcHpc/07b/zeWoHAZppLuoSsbz
	HL5S9dM1n8u/FkTqR1AJEosyQhE//1FbbFEtsy2b7vBEKOH/uG4I3dlr010oE4Sx
	yb7UZt12G+Lm2QIPVq1DgJ/hbB7TZdq0jx2iLo4nsL85CVlaigZWj7QEjeVM1/lS
	uTtj4Qb/gSufZl+ZS9CoLO8ZuoCOVULr3uqlligS7LPp2UeWNxejxjVi82BGzMS+
	0CAnYhQOr0XMNt7ETh14qIJ8prUFaUH2pgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797851285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HINIy3v6bLkt/XAb5+EKnFOSAyEoxn/Ssz2cqFoafH+qaP8
	UnHaI2+0GY0Nu7BWLrfmmWccmusIeXR8TKMmDVcGOBUXMLaLwJRceUkumNZTnQHr
	KHIBvWBRHqZFjMmDGAEB4KI+ARBna2zHy2VBz8o+MUavAvdkVKX/r/prc7KUAg5Z
	w3E9PwqTGK7a2gOrzbHCCUPKGHZNRGyz++ElIOZLbj/LuPwn3W2XFWu8io3/Zvp5
	rCY1suUdzlLL5x9DFohQpPNL7KSPMPE30MBUMsb2thYntgkidjfSxVMhM9GobAi6
	m143O89ykrZnGpgkXj18VDPuo64PVdEkbc7244Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xVDw+I36P/nmBREhYskBqyDcgD2f5g/N5fy0+8BlLc0=:ER4ijIF5/p8PiVwTjMatGdNTsLp9Az3pqTGrhCZmicQ=;
X-ME-Sender: <xms:lQgpa7JoXTkA2cGCSOjRFzjxMV2VQ_qKDn5aKOxoC_H-WltCA-HyVQ>
    <xme:lQgpa6_qHvbixAfoQDDooywTuCaopRATx5RG4tRUSrggHVofcAEgQz-fxrKA8m4uR
    LBW8J66aKDTvQhC0SFtM0PZRyC_qLd8D_s8czfSy6Rj9oo-yVZV>
X-ME-Received: <xmr:lQgpa_FfqHXwiAawKyBu52nZDXY1d3C913nBPCLKkAGguScMdMFuGNEsmwyTPWmszWbNlh3GbzmlXA65xisTZ3ETUcxV-v3pmw>
X-ME-Proxy-Cause: dmFkZTEiFNUctKmQbnxDCof+TgbgIY/yc8mH2LKN4t2NxMF39gj9Ww9UlXGbOsJDRPhgiw
    gna5KBNbJsTZQ+iIQQ9Dgn0Ce12lYAG982LS/LCR30UQBJAGvluCd0UOj7d1jq8csnAl84
    DMOPBNALcNfQ89dDcuLjt9Nc19HlIF83i5e5Lx2D5BIV3gnhpYtaRYDpnPp/RXQVSaqu+c
    fHl/T6t6nSpoXwB/veq1vJWgoeAooPEgYEqjj5tfoZG6FHNHsLeBmJl7qxhAv+BUErT8Zy
    sIsOPNXzgaNEl3CN449AJRzeHYvYLZY84uiLJlJmvt7t4MQ00ZqhXdwkWHXprV+kfAP7BW
    jpqP/hQ/sV/PTXDmoQIj6tQcyf6sAtfBupOo4oKzpwKHGeu5lLWolC8NRZSUEDBZnsiR58
    rUoj8y2rxYI7MmlmvNvxVxv3ECUD8dcXOb603QpxF5yd7hoMM11mmT5UXdGo3oz0ApwZ6X
    vNcb2LaxtxDSFYVUvOZgfgn61wFmYzh9CnOrrb6UETVHnBtKaxZl2uQZUGh5OzLE6PgPvY
    vx7bD3j4zWeA6NeiVmOb940k7CMcrJwTVD/Bgkj2TA3tBYAzkKStIdab6uf1Iu3hJmZ3yb
    +RTOeeNsXucBSYN2qMJGwRQv+KzBeDYsf1cEdcrGQA4EJ5IRpSIYvHuQJ2Ng
X-ME-Proxy: <xmx:lQgpa96cvQH5BngZwbzDlN5Ux--ENWDZ-tEz4hbSI3tX3Zo0TbHCoA>
    <xmx:lQgpawbV3X_1_QzfTWiLlGNhFzUZtvuzZAnEgA67AfyldcqMWzqYRA>
    <xmx:lQgpazjpXX-4eCnZyuQJnKOulgmlAwDbmCoxsvPVyEUpO895LOqJiA>
    <xmx:lQgpa6eqvfOu2Z95Ym8wE1bR9Cdltu46a4_q5jRb3WFvnX4whEpxhw>
    <xmx:lQgpa1ctz78nKJiByeeMm_jEsNeQaOvHTk7N9UXX2HpYdtHlsVirU401>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Taylor Blau <ttaylorr@openai.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Patrick Steinhardt
 <ps@pks.im>,  Elijah Newren <newren@gmail.com>,  Jonathan Tan
 <jonathantanmy@fastmail.com>,  =?utf-8?Q?Ren=C3=A9?= Scharfe
 <l.s.r@web.de>,  Derrick
 Stolee <stolee@gmail.com>,  Ted Nyman <tnyman@openai.com>,  Daniel Reynaud
 <dreynaud@openai.com>,  Aaron Friel <friel@openai.com>
Subject: Re: [PATCH v3 1/2] negotiator/default.c: mark commits seen only
 after parsing
In-Reply-To: <5a6af9166354f0c0d0c229f0ed57b495af24090c.1793058562.git.ttaylorr@openai.com>
	(Taylor Blau's message of "Mon, 26 Oct 2026 18:49:37 -0500")
References: <dc3dfa3647c42da9170bf3289f4e8a4a8a55c8e2.1792441003.git.me@ttaylorr.com>
	<cover.1793058562.git.ttaylorr@openai.com>
	<5a6af9166354f0c0d0c229f0ed57b495af24090c.1793058562.git.ttaylorr@openai.com>
Date: Mon, 21 Dec 2026 20:08:03 +0900
Message-ID: <xmqqo6aedh7w.fsf@gitster.g>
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

Taylor Blau <ttaylorr@openai.com> writes:

> rev_list_push() sets SEEN before parsing a commit, but leaves the commit
> out of the queue if parsing fails. This makes SEEN describe an attempted
> insertion rather than a commit that was actually queued.
>
> mark_common() relies on SEEN and POPPED to decide whether a newly common
> commit contributes to non_common_revs. If a missing parent is marked SEEN
> and later reached while acknowledging one of its children, mark_common()
> subtracts it even though rev_list_push() never incremented the counter.
> This can stop negotiation while other non-common commits remain queued.
>
> Set the requested flags only after parsing succeeds. Successful
> insertions are unchanged, and a failed parse no longer marks the commit
> as queued. This also lets the skipping negotiator follow the same order
> when it starts parsing commits in rev_list_push().
>
> Add a negotiation-only fetch test that fills the first batch with commits
> above a missing parent, leaving an older, unrelated tip queued. The ACK
> for the first branch must not stop negotiation before the second tip is
> sent and acknowledged. Before this fix, the second tip is omitted and
> the negotiation-only fetch fails.
>
> Signed-off-by: Taylor Blau <ttaylorr@openai.com>
> ---
>  negotiator/default.c   |  3 +--
>  t/t5702-protocol-v2.sh | 31 +++++++++++++++++++++++++++++++
>  2 files changed, 32 insertions(+), 2 deletions(-)
>
> diff --git a/negotiator/default.c b/negotiator/default.c
> index 19cdf3808cf..32cba7ed8d9 100644
> --- a/negotiator/default.c
> +++ b/negotiator/default.c
> @@ -26,11 +26,10 @@ static void rev_list_push(struct negotiation_state *ns,
>  			  struct commit *commit, int mark)
>  {
>  	if (!(commit->object.flags & mark)) {
> -		commit->object.flags |= mark;
> -
>  		if (repo_parse_commit(the_repository, commit))
>  			return;
>  
> +		commit->object.flags |= mark;
>  		prio_queue_put(&ns->rev_list, commit);
>  
>  		if (!(commit->object.flags & COMMON))

It is an obvious and straightforward fix to defer the bit assignment
(SEEN and other flags) until after repo_parse_commit() succeeds.

The test in t/t5702-protocol-v2.sh correctly exercises the failure mode
using a negotiation-only fetch with a missing ancestor, successfully
verifying that negotiation continues correctly after the fix. 

Looking good.
