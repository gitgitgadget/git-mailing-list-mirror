Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686973;
	b=BSOyniZ4PFP+3mxRV2CRAhDFBSx9gSgsYuGyx3WcuJp736p9DDpgCVwdUqtt++QbYGMh
	 iFQnAYJQ+S2RfJlVCTo1MsSjWLbYoNDpIODITgwyFPULRs+l7s6YrL0M9gV6Ze0AOExi0
	 skl5rEookOEotnT4q7/lUbzt/RJoD0CQTzYiObn3EZCBllpVhweUg++tUvwvSfH5CQJeu
	 e6v7LNTVt067WpgovNjq6/lgF5WxrdR+2d+3jPYQitsvhpvTNy1q0KpXDc39oi39gWtbC
	 Eosk1JbsCcdqVTwPSqpXy3+SphR7S3/SjbNrArASP+40wwdUeoXBxSY+gddJxwFHAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686973;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jGzNTeLDpylHuReQjjNJnbgJ5DuQWFwRZaSU0BcA7tY=;
	b=fzfonJ8b/j1CV+wMiaMebLCkYEDS6i/VO2c7d50FNci3byDeCgBmIgWuzW8GyA/oIT5x
	 YVRrEJ1XE8xjBfjyCq+NUK13rBxvTzXctFXlWYYlnSBE4BJ/08NaKWCLy/ZOzBcDXieDo
	 rihwHyYtGmvSGQlfhB9hHefGVsM4y5KW2fJqTz2diWet8+Z4UHlnwniWmXa5FI+qVW2xD
	 RK8QPefKwWcSCzC68mqMly6/G3eCmmiUcZMYd7Iu7wrgPg7mBbQDVx7rnfKWHGKjehV4a
	 zQ6jzVCEtyJZoOy2VsuZVGbfGVuzaVLQOON7l1WEDwwQURkWyAeC8SHmatTmIcuUCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FH0PLvxM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JjujeDF7;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F20606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 23:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FH0PLvxM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JjujeDF7
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D20961400057
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:42:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 18:42:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796686971; x=1796773371; bh=jGzNTeLDpy
	lHuReQjjNJnbgJ5DuQWFwRZaSU0BcA7tY=; b=FH0PLvxMLGMqksPAqxdcu0PyS8
	CECOO7N5GH3HJ79CTXczTsKydDWM5pAfex3qtwhZ3z292xSJrRWk8AQw8ygny7N8
	w+IxVw768KM1zuYGO9iKEHBvUlu5kQKcgBQN73YWOBh2wtpi9CyVoZoeF8qVC6xF
	dGlSKIrgqRVY5ASEhAowhCba05OH+lgkYQUrRQtsP/H1RQRp6NsQXRS0JcSPeRey
	NeXjwp7GGTBfxpPtR8VykEw71vyXEH/MfLDl5kFOLNazWbvoBf9+0I98KTrakXT1
	r2tySgqfZu4bY3AgBcLl67n50rGNZAGPd1HscEi8gBmJ7yLloW0+QbIxRrXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796686971; x=1796773371; bh=jGzNTeLDpylHuReQjjNJnbgJ5DuQWFwRZaS
	U0BcA7tY=; b=JjujeDF76nQxSfpZUCx4URhjMD/l4427bG2zHaDastkQUl+JFMb
	3g5GlCQsfBbAvLY7eQ40F8vWlGJyCHB1H9JMdwOC4DOqLdoU//vIZJo7B77wGTfW
	/6UGeMl1HU3Xa8m2YraAOiOOQ9H/TiQKH0ZAScJPBdelNY/XI/w6yGnnpJqWAl3p
	IOqWxMz1JjyjA81PLWjBCws1ePi2TEbSs3nLEq78Z2e5gG2+EURTmXEsbhY4sH/C
	xk62IPgpb2D3lumVg489ihQj5DeSt16vz/WFSXXN2c+FrkfFgau33XFM9svY64ld
	p477Mwhuxp5vIGf7Mw1JvaRSWY5N4V9TurQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796686971; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Hy1zOvsGl/jzrdqWh8H8RXxyMu2cEE1AH630L+xqF65EGiE
	LEDEpeA+1p2kPza2a2sFqhgEi5PTyBzrMyamdwR+bNx4uw+krVzAGCgcVHFdFO2S
	v7g3vD5pQYCz+ELlsNXtu1LFo5s6nLH1P621ub6HAoHvDn2MlzxIvRj2YYhrGg9e
	aekOf6zSpNs/CsjcDTsVG+ozIbrqPHhMHm0OSsOhG4ns4Qu2wozBrTvn1ujPqcY0
	ddrIK26I6mL8wIUQEzk0UhgwdUGiL39+wVivir1LCO4GbFpqKdGRZ7s/XktIR/0l
	NRHtIjGsABAG63xRyxLule9JDKO3IPGL13xBylQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YvJVEhsHnHB0TgjnyTrjB4460TTueGfKchBs8MSYnrE=:I9tWl+p06OuiLG+jsiNB7TOl671lOtiy1QMM6f/bdBw=;
X-ME-Sender: <xms:e0QXa-_SeIe8Aor7FMGp_peQzQraQ6UBPzj8N0pZ7ZpPhFq5VNKrJw>
    <xme:e0QXa1lwdQ2QFFYhfsJCPGDLDuYL6OvYOFoyh9lRb1OOEtlvnENcZiboIB-fZIbd3
    6GSEe3mfTMQGEMbOt7bBmJwG49eoQYOg5-m3PTEo1mcQhY7d1v6Lj4>
X-ME-Received: <xmr:e0QXa8VeD6GeGSKtxCtpPvIMmvzmgIR9qRyZLEBLWFojMH3zZdivaWiz_zUgGVlaSlrT0Pm1KWY9DXYp2M1sjFa0IM7DnZY1789n>
X-ME-Proxy-Cause: dmFkZTGxjL9kXp1IyPTKgqaLYKcZXJfx0RgsirNqVv2q8CyGA+QRgbpuhB8fZjZK96xiOx
    gteYxhkM+409qjAAKb2KG+j+CsLxuhzv6SdyUJzpBRqqneDNzE2Ma+t4vwIr48UfG9ORbl
    qtIz1kM7xeuCSjzw2Bb88M5UxVDH3/Kv7rCMeJ+hkkgO9y7KbX+WnxvuXN7J8cR1T0+F8S
    z7bejk6bXVVYVIkE97caHc/Yh7X943zt8VdBlQ3phbO8ZzEA9nPvwyqPNrrvFvSSb/3wRC
    VLSSbRt4ZSBZ0yO1nNlVINIZb+zC6PVA1RBpe04PQnUcGWmjFcLt2HLpLVBlc/QwksClO/
    fEWjTjpkS+oybt+XAUzktGsIA1M/86SgLvL8utBTF85q4e+UKpNjeQXiC4OoPI42PYOp1t
    ZeWAvNgcaB+x4ezssAsFdTtIrrXo9Sgikw5PMmTqH7GP+ZimAllTl70ElmwKIkgFZAuthb
    VFz4+nOTE3RUUkWK5qaEfG7QEf0sZtuxfSIF9KQqbDo5haod7SiyzjXbkyCqwWx68OpjHa
    BD25MEiwAA+vBtbvOfK2547At6PrFJnsfD3d2dikU7xmAWcWKwsGpPaxCCnxWkqXuHfQaZ
    dFsauj24UEiu+HLExKI9w3bBSv/STnV/sSDpd8CrzssV49iSEpThcibLpefw
X-ME-Proxy: <xmx:e0QXayGC7RuDrNttNUkeMqJxsEq4tM0hvuWRqjsua078NJYGbKurBA>
    <xmx:e0QXawfLixC_GYnvQjA03l3j4DOw-NVddTKb6wutGiUQJk_RbEa2Yw>
    <xmx:e0QXa7IVXuQf3QE4z9N_dJIFQPLnqblN3F72mXE-D1hgpQncNA_Sxw>
    <xmx:e0QXa9Fw3nW4ruGpNcJYgf-Gh8TdlpQYiy3wmWkBxGPiPwRmmMoShA>
    <xmx:e0QXa5V3dn2_OT0D651yrlAmbihnHbk4AbZPUpvSijx-t1udm7FlWWwK>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:42:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>,  Onur
 =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget
 <gitgitgadget@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
In-Reply-To: <axboVt8jK6aDNoNE@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 18:09:42 +0100")
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
	<pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
	<axafjZuL5afOfrhv@pks.im>
	<CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
	<axa8tpQuG4HCM8lJ@pks.im> <xmqqfqw92m11.fsf@gitster.g>
	<CAPT+ZcpBzaph-PjNPR3gYe0e261B1i-gZHcspinKeFVVpF8Qag@mail.gmail.com>
	<axboVt8jK6aDNoNE@pks.im>
Date: Tue, 08 Dec 2026 08:42:49 +0900
Message-ID: <xmqqfqw81wue.fsf@gitster.g>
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

> I have mixed feelings about introducing an AGENTS.md file. On the one
> hand I would hope that it indeed helps us, as it can ask the agent to
> review our contributing guidelines and threat model, which might help to
> improve to reduce the noise and improve the quality. On the other hand
> though it may feel like we're encouraging the use of AI, which I think
> doesn't quite align with the project's stance, and it may invite _more_
> people to contribute using an agent.

The above matches my feeling more or less, except that I would change
"contribute using an agent" with something like "throw more crap at us"
;-).

> The file you linked to feels quite sensible as a potential starting
> point though, as it certainly doesn't encourage the irresponsible use of
> AI and rather expects the user to invest their own time. And that would
> certainly be a good result, if you ask me.

Interesting.

  https://github.com/ml-explore/mlx/blob/HEAD/AGENTS.md

The agent is forbidden from inventing its own solution without explicit
guidance from the user, from writing any non-code material, and from
assembling the final product the user is expected by the community to
produce.  It is not even clear what is allowed there ;-).
