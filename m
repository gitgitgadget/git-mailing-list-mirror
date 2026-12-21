Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853086;
	b=LKAIw2EfrB4UtcKBbxxe/gHqZTpjI4pglFnoJXnjKNx2MKgneHID3TBtC1HQSmXAUOz0
	 hZKu4zi8z2y6rY+SDJLOdZ2wJEH4dQy0L+tsEVXBKmrgT+kwzODC3ByLBEZfuI1xp1k+r
	 qPAv5/5W6zuok53KBXW/uDVwQzZ5tPyM3EnlJFgQSplVkiAgQHaLIpxNo2Yjo5Tw5GiWs
	 fKurPhIxm9h1KiCtncn9AOODaInH3CjDT+shT8GNasOvTlgpwtYixEY8DZ2dhcv75Mkf0
	 /IjfhC0XOqpWS/A22sCTAJpSfDNFFZHG+lFY28Y7vIzi8JGbrWGhX1T1DeB4OXzrlZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZkxCeg5Hqk9n1oHoNsmMvt3ClP7IMsLWnIXxWbKoiHI=;
	b=fuIGGUuCDXXivIzTxYWXw58Ij2og1ozZjDWN6HxMK/Tigi/KGFoTP1M5cC/hjMIsiBnM
	 BnLt9GFea/Z+x/UTPj3OxFMcy45HkvhOnGHyEqlbWp7A18Ljndlprf4kXn87NfC2xU7Yh
	 ubvVwaoZmjlrgCa0viSPSqicdzOFKoKJIjQyuGQIsmgObt0qwNxvhdg0FxBGPzojWFnGY
	 D20ab13N1yeRDbe9L7aSfn+TMupGYSkkVKWKwtn8yP+T5P+r/UBydsrXqI9hnX/w9HXv0
	 pD92I7dNi9z4zh79jkktcx2fw/m7oJ/GNIFTt0IAUaSw51Mt+kkjNi+k6Qx3c9wCHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=H6c058He;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBOl0C3L;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467D6606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=H6c058He;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBOl0C3L
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7BE53140044E
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:38:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 06:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797853085; x=1797939485; bh=ZkxCeg5Hqk
	9n1oHoNsmMvt3ClP7IMsLWnIXxWbKoiHI=; b=H6c058HeUg/ALVrjtvW1MIAkp7
	7cDddXMWwDdBusfyHKPthTskTfn9UXkVq7oeCybGYxki72pPMNCrSkamfcmPY+8b
	isbgEq8oAVqsD+7ui2uMWAZPZLPxA906zvFhprjHvi+Q+w/Ji1tILayIL2/7+tcg
	gGIfSgK0yE7Fe17nvLp5fsePlJlrTIqdKf4eYUBkfIk4w6eGjiqLeJyegTHkeF8L
	vGSi9zIDvFrM25K53+MhRaKhFAEm2g6C6mZpwMoTkqJDnCPFWoZ2HvXKoRTrZJ/Q
	mK2WBve51zgvRrwm2AG5UF6BIhDQCc9ph+daz0oIs/LR56QG9tQuyHMhDk/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797853085; x=1797939485; bh=ZkxCeg5Hqk9n1oHoNsmMvt3ClP7IMsLWnIX
	xWbKoiHI=; b=OBOl0C3LYgh6MkCHhHZUj0djFNB8IIVF0DnAw4B36wGubQsusn6
	RyXbUttkKbxAbPV6wttDkqvcaXItk5OFqyOFSrJhE0+Qh3Z3IgIAlyTJsUhYBPaF
	mMmUyX+sLDb/J627b5IENZerZq8Qlf6QO4GjjjnivkfzCBzl1zt2MXU46VW3CAGQ
	H/GsY1W/oPvJIs1P1Jota/eumj35Eew9NXfnZaHg8bVQLQSEfXHVvU/imV+JdGqR
	cvxgzK5fwsQ0JFEPGE0NG5GOqSoZUwSTrbdqHZYby94m2jJFO7QVydkS9KUGccau
	u/eIV8uxPXevE74VM0Y3RS8UYafhdGxlNKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797853085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f+nm+W9xWt0LBheg8W+N+PuAgoohYIzShwFdU5l6dESNNic
	GLbAbsSmnSOrv8abkWE36qHjDhSnokTv/B5xwSsWXxVdFfPFJqp4shvwRTNNlDm8
	B3I05F/Xb4kgd0XZyKttNzdr4ksqP3LhKJR2h56B/ZiL5iSU3ueqV3y1R6ckqQck
	ZlztIATFRocMxBwTwUdE/P3QRUrIJlg4icZqIbA3kPHZt6QHzmBs8w85NjH8zb2c
	dwfZm0I35Wp/HLzqoEBc6a/Tnb5pKTvEMhNCXUZrPOp5cqNQyN9HWZOOVdmXzQlk
	fGg05m5Vb6GkygexxotV7XBqWQSGhfrSc8sVv4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IoloqV/U1LKyZj/PqKr98kKtVYQ9ijz7I2i6IIPGYVE=:5APeoWFQ4ggJzP3qPtzjLGBt4v4PDLvl7oqi1kiBqHM=;
X-ME-Sender: <xms:nQ8pa6gcyjNd8kzY_fp8pc2lSPJ0Rvwrrdw-HYRo8KzoBNXNSGyqiw>
    <xme:nQ8pa22O3npDskTKkkEoAfGosHyf9Nhin_w7l0C6U1AbvdvtiyjC7YctKukzvHCq6
    D0P6OaN7FvNRpG0rGPliduGaQUKZ0YXqtjOzNQXoBOG7yfNHlMF5g>
X-ME-Received: <xmr:nQ8pa9fLhd9xfaYgocVlbS1J_Ehqsw7HIwc_z_cRlKwXzZm48uCXxnf_VlPOKh0utikgArR9PolWRLikPKfdRpAXAG9WhG3zUg>
X-ME-Proxy-Cause: dmFkZTFEeBSsQ02xKLisJ7sCSo3tqkSweggM7ELZnFi5Rx0SwfzCODD6lJLfPmwpvOjyja
    GSazEcLro7ePhkQFvLtyTWFOIklOG5rIqvT4Enc+6Nx7FYcOHtTM0KpXmxiThnMQwrNbnm
    1pqDOhMjjYYht000Vq6wlR2lJ5aIsELyq0qCVmpT1fpFIXHnnL5SlyUg+QoMOqkNRepBOZ
    efEw6N7x91t1Iv6g3xmtXa3RUbUWpYTI8q7cBzXRju/buSQ1gD4nojO9zYieLk5VT13Af7
    TwXo3VghPPYEGtAbiaxMqxHcohdwtJtLpArmkDDDJlnZiRe01oawJEk/lVZ2XMw+3SrjhF
    ObGEU04gs4Kf7jeSjWesrWroPFZKM7+eimj5BOGdM+cRSxVitOI2Q6j2JCIlmBJt48+623
    kV4RJGi4lr+A8ZZDDGJlmOzDW4svsE3Rmdshg6viod+D/DiawtB9TJdXRzOdwWhYSKGo5u
    UgkvJ2eowPkVmfgXevfHL4hGPquRK/d8AbpRaKEYlv5DPVFiuUSqDby6xqBP+bA8VcJcML
    V79LA+pgSzhpmELvCGChF9NDyZXqbeynmuFIuMfZ/cyDAQmKMAs0m8vqs2ZOpbqcpHmTLj
    ZVYn3Yv8/sjkLLDQ2hr4328EsTjgxFoqHKBJ+uD6Jn34FBIL3ze2Ky+BlSlQ
X-ME-Proxy: <xmx:nQ8pa8wx_e-5SvprvZ2Fwo_hinz9sP-lkmhBSEm9TaMzsXRs_SLgtg>
    <xmx:nQ8pa1wSJsC0bAXkeZfvH-pxXuzC6QMaXmuCD1FWE874oCLjxtmsMA>
    <xmx:nQ8pa9ZKg-Q5ZK8bxw1PE7GOk7qt2ut0vGuxEAHRoZzAvIjXm6Ls3g>
    <xmx:nQ8pa-0uBJxsE8uphbn9a66kNkWohe00evI4F7qvP4GroULmeDvdRA>
    <xmx:nQ8pazX2Bi0oEDrW-_GR74hm3h_96YawxSayhfbWMl5VbwlMXROM_wpt>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Taylor Blau <ttaylorr@openai.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Patrick Steinhardt
 <ps@pks.im>,  Elijah Newren <newren@gmail.com>,  Jonathan Tan
 <jonathantanmy@fastmail.com>,  =?utf-8?Q?Ren=C3=A9?= Scharfe
 <l.s.r@web.de>,  Derrick
 Stolee <stolee@gmail.com>,  Ted Nyman <tnyman@openai.com>,  Daniel Reynaud
 <dreynaud@openai.com>,  Aaron Friel <friel@openai.com>
Subject: Re: [PATCH v3 0/2] negotiator: parse commits before queueing
In-Reply-To: <cover.1793058562.git.ttaylorr@openai.com> (Taylor Blau's message
	of "Mon, 26 Oct 2026 18:49:28 -0500")
References: <dc3dfa3647c42da9170bf3289f4e8a4a8a55c8e2.1792441003.git.me@ttaylorr.com>
	<cover.1793058562.git.ttaylorr@openai.com>
Date: Mon, 21 Dec 2026 20:38:03 +0900
Message-ID: <xmqqbj6edftw.fsf@gitster.g>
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

> This is a reroll of my patches to fix a pair of bugs in the default and
> skipping negotiators.
> ...
> Thanks to Junio and Patrick for their review. The range-diff against v2
> is below.
>
> Thanks in advance for your review!

It seems that I dropped the ball on this one (I was scanning "What's
cooking" for topics that can be kicked out and noticed that this was
hanging without getting a review).  I just took a look and found these
two patches reasonable.

Thanks.

