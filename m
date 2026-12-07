Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685738;
	b=I3cPHVjKi4wlv2YWviAQjnfDcHTQqP4Q+tSvUYPEB4mPhBfqSsW+wyjuxX5T+ZOhgcwv
	 ZaEMrobewtdB9kq1IFGXzksZSlS/PgWJJ78UT5tcrftJRf2DNKocARH22SYztEjGqNjpn
	 /eBPyZa50nPEvHo4NpKiUTT+tXtJa+ZX+vyXPF8fB+wlAuTukg0t0T7BN/C0bnu5G811r
	 GT3EXdbObHQkKmQcQKQIeAakCi1wzUlmtuasN6gHzAzsTMmwlDAJ957aSF1NDqTuajCAN
	 N3++VzhmoUr50+drTFREJbKmNIVL/B//fFkrP43MOEq7QJtezNbN8QS5f+uNUXTRcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685738;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=cyWSHwBsiFRWbDEksZdubBShDmYkX1dyA0lcmouhRso=;
	b=hvr5sixp8Bnho1eV00oFc3Os31VEXnpj7ujSjvKQGzZ78TjkYqGe6WCzY1kFe8k63szF
	 DjPKDgeIX9ncUeyyCXU5ZTrss7c1CfmHZQiyrVmAhrm4nOBRBzbYfjyLGoK7OX1kZsWeq
	 m0kisW9toHEQ6vGdsFpn7TOXyBz3dlbOYvXEHtkTqxITmUaj7mDEvWzsZREwqtqeXSzrl
	 db9UKK3qBdzOfauu8H6RK4sR9t34exS0z0b9wqYLusl6Y8vPv2l36cSrw4C9emnc2T4I4
	 OHK3+z9yG0vhx42BeaAr0pADOtSPp7BK5VGd7x++ZWSaYhg7IXJVg82ufLz35OikVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=py0TNer3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=baKOojFR;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED684606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 23:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED684606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=py0TNer3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=baKOojFR
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2CD8D1400076
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:22:17 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 18:22:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796685737; x=1796772137; bh=cyWSHwBsiF
	RWbDEksZdubBShDmYkX1dyA0lcmouhRso=; b=py0TNer3dXUfQ4UhZhCPrSza4D
	2KHC61NQ12xlMKxVZGw4n/T6wU0F64DodlvjnFoVXN66Do3ZbcBYqrjgh+e3sGzx
	iIk0AtCQ4RcgoxzwyoJp4NbK4P2SI680GFtpZkIMwwehIcWr74n3iWrqYNnLMCKE
	HPudufs0O2y1cd8FtZPZXo+qNup00FjslE5nMjIrt2Ky70B/LfOdkbojV3eOl3IP
	8lApNe2VEdukhJ36zGvffzn39xemBPgh2FDH9tQ4+gg4t2O6RN4SwpB99104UvVE
	RozHe63H0svEvtDLQDSFv+8Mnt71unwU9Cs5aFs+/QLXA/5wVXigTM/KotSw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796685737; x=1796772137; bh=cyWSHwBsiFRWbDEksZdubBShDmYkX1dyA0l
	cmouhRso=; b=baKOojFRj80sEBuYmo1Du0fkCHkjx7IRruddRfYH38/twnIsgWx
	nXUWsQ3a2sbKfVhmWvvIAqZ9XK/FfyhSew95YuCstYBO+cLp1I4FUUNGj5SRk+1q
	7VY4XzhY9qDmX/bJ6IAJR3UMSDpqJ0Dnjyoeno35e5IIW3WkkwUpplZ3KH/qqsi8
	Fl1jZS4+PFRfr/X7CoikL5p9y9lbklu30NOdsh8iUzjs+aLpKNo/Jpa+Skitu12N
	vL+naBr5MgPp/Nb1IxKvdLMr4MAy456Xi6lm+ExRqpAo2pIHb3A+MnwsSJbCggNa
	kgSh8LTxvQQgkWsxF6ayl/yKKqurwuSu0rQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796685737; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cURhy3hEdkXDQy1PeVk5ssLPe0N6NEJOIss2NT9wNPKzSCN
	ZMJxX1pksNxBwheRBTp+31GPgld9vC2EEE/fq7g3oCKrSvYXU6zAIEfuOM/jhe+R
	IDhvkeWYGw/XM7iP/r6KELB0762G+Aibg5aKGkSYWb4t5ffsIitUZIfQ5d3l9idr
	BclmjyUXxtYtvIbnt2m3vJRkz4iuzuEiiw2f9Hbj4ODiEde997tXD6Gz+3NMKYHp
	VVSlhTzs5hhCGK9WwcHNQQJHsSLkLCzwxDbHT6+/9uLJUO0HHSvIvWF++5rsvCKK
	ETTG0fdrIpPABCSVmvcruSLGeUZNq1IMWb1dLoQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:cfsvbWDX83cvjTRfjAdmF4MMelTwZEuZ0ZAkiybyBws=:Jwg54+sJWiySG45MfGgH0PeO2uWzxwcylMtWbLrDOdk=;
X-ME-Sender: <xms:qD8XaylM7HlRn26X0DiQ6-mN0px9bPqSnfB3fjTjxZJDEmlGXELZOw>
    <xme:qD8Xa9iERvFYjfph3uUVrOip9Pda8l470opowK02i8P-y8cmM5QHm5w825hpurqAy
    qR79kt1N5FSttQ9kAiFw88u57HTSR4Zb90aYyDgVbT_lsfg1L84gg4>
X-ME-Received: <xmr:qD8Xa6f6QyY4UTl5Eg--iRyegR-iQZYvPjOqlhDIw8zxuhpx2O_u2hTA4v_d1B4nNpRb2hDdtdk2jzmuxNI-FkvhIuscz6G6PuDK>
X-ME-Proxy-Cause: dmFkZTGs7a9uk+AcWt97kvwVAZhkq1JKgh8VIpfCzfg2wmaxVmIar4TrFjefyUqKHMNiuW
    9C1xIfkMedhyV0dXgTrpT7Y4rItPyQZWxWtFFF+ZQgKF4qJKxamos7tXErXnNInHL28Y9f
    m0RL9+RPtZ72d1fA9A72o5klEXxK/iyOEN5tUr+zx83L9fGYj8LAszLiayQTrmp1NXjv9n
    re/SG1MB1tZSWV1S57ap2cS0wepBDQFFzyHr3kvw9zpsIqoxyAAXae271JeXUIQoxR3CTx
    dws8Fe/u2PG8I6k91LGqG0VX175Ukn12Ta83VJRsra/3508+Rn0itIuJygQNPxOnvlJeJn
    BXBxH3JBElgdSqMyfHqXIhW0fkOtD+9Cctir5ZhBM1Ya5XzJTwOtMAd1Bnn4ZypxfP8dnw
    1cJUWeMGmAsVeU7L+DmdfjH6s19kPNbRwlus0ntX9Wiccxva/r5F6Quz3mskB3aDDJuZz0
    CDDkE+24MBblhMMZVk+MCBU84eGL7pIayIpoOb7DWiE4Zhb3krHedewFZx+ju3wLFynYh4
    Tg7sk6GEZUGYcrxg4mEKvqGaVoIMgpYuf7pxCqkcPgWJ65Vh4wPeSIQjM9kiCFUw2ZKnzH
    XaHsCx47IJkIfZ75DTu5vr4cokgW9iA/jNTsaLJHxyaQ+F+btMo6Kh9r3jlA
X-ME-Proxy: <xmx:qD8Xa9gyBSYMS6vFkXpHoGlDwSCDajv4RBtb4SPpt8S_unmlPJrodA>
    <xmx:qT8XayyFenGx0pYV-xX3evvJ03pn2ScUdmkB0V9PnbJZgvhsMmbVDA>
    <xmx:qT8Xa5NakOCn-LU5V4vrXeIIFwUi6BAykJ1voplWHEts1CkoQs5gMg>
    <xmx:qT8XazUZY1YHaZfXSYXQXj8rtWCfIVG-UxYMOJ4hXnP-9tnXTYwXqw>
    <xmx:qT8Xayj406sZVu3Q86wQisY4CYt-GHHna8bq_avFzBLXFI-Od-novOno>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:22:16 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jacob Keller
 <jacob.keller@gmail.com>,  Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH 1/2] clone: reject a negative --jobs before cloning
In-Reply-To: <20261207154909.23346-1-agab0323@gmail.com> (Abhishek Agarwal's
	message of "Mon, 7 Dec 2026 21:19:09 +0530")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261202171328.805150-2-agab0323@gmail.com> <axE8s0A8snwyvyX9@pks.im>
	<xmqq8q22gget.fsf@gitster.g>
	<20261207154909.23346-1-agab0323@gmail.com>
Date: Tue, 08 Dec 2026 08:22:15 +0900
Message-ID: <xmqqpkvc1xso.fsf@gitster.g>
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

Abhishek Agarwal <agab0323@gmail.com> writes:

> So I was thinking of OPT_JOBS() storing into an int: the callback
> accepts 0 up to INT_MAX, rejects negative values, and "--no-jobs" sets
> it to 0. Then clone and fetch can keep -1 as "not given", and
> "submodule update --jobs", which still uses OPT_INTEGER() with a check
> after parsing, could use it as well.
>
> Would that be OK, or would you prefer an unsigned int with UINT_MAX as
> "not given", as Patrick suggested?

Unless we have a strong desire to be able to specify more than INT_MAX
but fewer than UINT_MAX jobs (and the purist in me would take the uint
approach in a brand new codebase exactly for that reason), there
wouldn't be practical differences between the two approaches, would
there?

In a specialized environment, there might be use cases where being able
to say "use 200 jobs" matters, and if we are on an 8-bit system where
our int/uint count up to 127 and 254 in the positive direction, the
distinction may make a practical difference.  On a 16-bit system, "use
60000 jobs" cannot be expressed with "store it in int, -1 is sentinel"
but can with "count in uint, UINT_MAX is sentinel", and that might still
be (remotely) practical.

But on a 32-bit or larger system, we probably do not care if we can or
cannot tell the system to use 3 billion jobs.  If many code paths in the
current system use int to store the specified number of jobs to be used,
they all have to be converted if we choose the uint version for a wider
range.  How many of them are we talking about?  If the answer is "not
too many", and if you are interested in the challenge, then the uint
approach may be worth taking and I wouldn't object, but if not, then I
think "count in int, negative is 'unspecified', but the parser rejects
negative input (there is an explicit way to say 'use the default' and it
does not have to be '--jobs=-1')" would be sufficient.
