Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886687;
	b=2K8hxoXD/Qb9eo03RV2IgWqYbC00jyn9azLKD8qAH+pu/Siz6zNfvKFpbCErR3jM2ef1
	 joMhrhNrxApip6PtwV7EE4X61XGyKlTQOgxzvBEj7CwY899OVd7wVFnxLVbXm32pmFeKH
	 046TQfIGWXVBq8zT6BUra1j8HHO6M0YALaCKqY/0e8oC5yQsgDeOTpzgZ01buz4Ua9afS
	 m3gNtB4TyfdOQyRG2JcKn8/10Eh7H3pXJNoAKjlq6/WmAq54M9tjW5u/s00Qdvy8ZwsRZ
	 SOjX5PXzwsLZCNldhL/IwBti6NxUNE65igPaIO3f5Oxmm7gV1qnWwlA3yJSSPMtRu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=9LLfAVAwjyUnV4ltyecRiVNm1IdUli5doJJqLhB8CLw=;
	b=ollUE98vf/zmUI8Xy1lbXxdtwR0JdOAEg2kelLfbl/W4apIChw3kxM8M4IjOA/LN3k8r
	 Mi8LzjYZt8Q2qmQEbpqc090cyoqqxsu3gmH5ZQn634br/1AlvQLDPIeFxxIi2SNdrOcEr
	 So7rjmGbc0vMwrh89xa6QP1icUlpu2nK+f9g8/Bv4Vg5Ity31+vqnvThj0w6AuiOAUr9t
	 CF2VShcCBK05LgWzbs+rhvYNwl6vZwIyAjSavFCU9U/+98iSA19YxchQS2O9XlBMA1Obn
	 XnRF7iKStnSaUsw7oOMkvnOlF2/2Fi5z3t57UIU/bFlzUHGIVlN1R2cP2MktiZweS7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nFakYbp9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WV7MVX6w;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C366E606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 20:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C366E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nFakYbp9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WV7MVX6w
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 149251D001A0
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:58:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 15:58:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797886685; x=1797973085; bh=9LLfAVAwjy
	UnV4ltyecRiVNm1IdUli5doJJqLhB8CLw=; b=nFakYbp9kxxPuh4bXwVwHQdWWU
	dafFopW1HwYNUc2sbfq3A2Oo0d6aUwGsKIPsJyADTW5zCP9q8PF17rRpeU2Qt9ZT
	wodywh84GiLNnQ2gtU8uBMwUSJY60n9q5WCDfG2AmVbqN2ONrVl6XFqm2Tjj9nom
	jpsHcfTjfukSJzW62wmz/Pz77IpSayMEUYD0bRLMchILy0eZKyUh39aKaS4CTtzJ
	AWZX1F7URGo/spgEzHYorR3AG2gfxs8zjnWqtRMSWBWX/ISOm3dJguuAV6AXGmyl
	30TB5hipU9DTIpPPqdMm4Fl5cUjM5mOWN/3CtJq07uCGbF8fL6/Oh6gbrV8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797886685; x=1797973085; bh=9LLfAVAwjyUnV4ltyecRiVNm1IdUli5doJJ
	qLhB8CLw=; b=WV7MVX6wO9K9OKQgYOL7j2lO9j3rRNn3o5ijuV1ho1vxpv9T/GX
	xr86NuHGuXka+A1Nb/KsbKAnLqmaLh1l0RU8PRWWcq6wfPvpOvm8lYoE6ol0GCFX
	tv/U9FzBke7VggOPZ0ZWifqFNy9GGfmeMOOuhqnKyWJ4mdtZgKaplxT+fB7+8/po
	zso7LsBGi7nY/eHdl8uE4TytKFgCuIel4YjXvaaCcYr3BLuALuRbAlRNLjm0Jncl
	/RmNq1O5MrbrAX6B6dcADfVL9G8AyW/yMBUCl16iOSkYYy4qAswaVXlWimW3p3C7
	nJWbgwy5g2t9ZLVWhvVie9jXwdL3pT7+QaQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797886685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WQdDBnh3xfeZFmAGdQC5E6g1T5PQCg3zaJgQ3JbpcsIc/2t
	2rJ8jQnHHuFxHLKGW9OLoG4cE8U9fviHOIZcInNEU4IwVTToTSGDSn9jEshnW84N
	K1ab94wMAv6blOCcCz8bEGsfrl29vShWQHYKgFJ3hfRuXjiY1y6h1/Am+8Wfqy2t
	RJuo4VMUKg24ixn5KW4azlL8m/MbwW9RR5EX9yzyNpYk1mQe1B+TYCE8II6a5oHd
	AYdooGObZb4Gi/nKj6MpS9/civ3VfCPoNt0IJOgDaE2eQKPKW/HVosnrwRw9J0jM
	y63pP5oRgpBoxJg0zFz0PVqJw9dBq4LNBm3j0Vg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bhKczVbBrUWBrwViZV3n7QaX+bdKNY1B3R28CGkG1SE=:P07cKFOVaEoo4Y1xo5Z1bfaCn07avdr6LhA1LOhsxwM=;
X-ME-Sender: <xms:3ZIpa21Zzot177QaTTfbu6f5rkWH1SILvLY0vDyUT3PnMMNrQHvBVQ>
    <xme:3ZIpawHC3kS79RB9aq3rygpkyQOO9QiRNL9XOxvxG8wXB20Gn8HuDwI4-KBFMlwX-
    _JGVeoJ1elxb5ZbkOaviSSo9bF5cN20q4SeTrTzYcOR4UUjyP8JOx0>
X-ME-Received: <xmr:3ZIpaz6O-5n5zWZf70O8RVkBZMwGE6O49dDRRLXSSoWXpvMEwrWacubnmZYJP7Z3k4lKbMieGaG6wZEsa2e_VQrZt6g1Ww9-rA>
X-ME-Proxy-Cause: dmFkZTEjxID+JmKSvbJgPYjWVqrvVn4kO2Y2le3M+QcjUscBj6yuvVO2pCR5ZJuy/FDSYi
    fC6Pgox7UOggt+8Nasl9PUbWp9yT5lUFDoqm8Ne7+cOZ98G5yyaUgPgB+xBvB9IbCk2LwL
    F5eGcgju4pncYQOPQcOs1Rz+s0CU+GYw3aPqGY81meMl+UJiOL0KQGiV00maHo1viCIOyl
    PYoENWqSr7bmIM6f0fOV56yt4itQSEWBVaXjHpRWOIarsIHkRdCYLx28K5tDHHgx6tm2Nc
    dufH7ztZx4xKc6OWr0XNf0+94g1FCzj/J3UhdjOZA6zh1CTItRwbln0GKjNzeaPD+Qg+ZB
    7nKMMqlq+HagSJ//Q2DYuLGUimd9wT2yqyWFlWCBKYWKaaeoLovTOPfDatn4Iqab1jKQo9
    aojh2r7oCdKBTnvoFi57W4OPq6o8rCUargUv30TH+D7v95dbrDu2oyzTKY3A7P1qIuMTvB
    OCXHVq1T3V0Gj9wyPdTtYTvilIYKzaQ8jPeNA6QRMFfm16Ki0fVr2NFTH+Dlb7TK24eazu
    KtASrhmUxKW+hSUiGF9Gke3f1b7MUf/f4JSUEEdivLMZlRsPc1RtiOpm8j/kbPSc4Xb7pt
    P5zaZa71O77h+i0mOWMxF9hfvOzZc0OPGAJzycd9ttOopibVV1UrydZCVQcA
X-ME-Proxy: <xmx:3ZIpa2tSL1AKFOtPMVEFwesuC1ITlBIGXbzOg22gpwokplOGyJDsEw>
    <xmx:3ZIpa05vFxpT47TIwBQ_7YGDGzoKzQVqo819HXRE2t4HVrVQgtqNvg>
    <xmx:3ZIpaxXGeLggGGmbOwJlrxcHe7hDi91LWbqvrP9CJuhatybWHRE-qg>
    <xmx:3ZIpa29IqmZv9h9Qr0ysyApoAS0GaQXaKeEWHrafl5Xhz5Ofog0btQ>
    <xmx:3ZIpa72od7woC2UW3PjCV99BONQlyS117wYGN93MuNGFewfyqrOiboOB>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 15:58:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jeff King <peff@peff.net>
Cc: Vansham Bhatia <vanshambhatia66@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH 2/2] diff: refuse --no-ignore-matching-lines
In-Reply-To: <20261220181416.GB2782574@coredump.intra.peff.net> (Jeff King's
	message of "Sun, 20 Dec 2026 13:14:16 -0500")
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
	<20261220163930.666956-3-vanshambhatia66@gmail.com>
	<20261220181416.GB2782574@coredump.intra.peff.net>
Date: Tue, 22 Dec 2026 05:58:03 +0900
Message-ID: <xmqq1p7a9wro.fsf@gitster.g>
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

Jeff King <peff@peff.net> writes:

> We _could_ use it to reset a previous --ignore-matching-lines option,
> but if nobody is asking for it it probably doesn't matter much. And we
> could always move there later without breaking compatibility.

> We _could_ use it to reset a previous --ignore-matching-lines option,
> but if nobody is asking for it it probably doesn't matter much. And we
> could always move there later without breaking compatibility.

Yes.  Users may want to use this one and 'git apply --no-whitespace' to
say "Earlier I said ... but I want to override it".  It would be nice to
be able to undo configured apply.whitespace with '--no-whitespace', but
people can already do '--whitespace=warn' to restore the default, and as
a way to go back to 'warn', which is the default, '--no-whitespace'
looks like a wrong way to spell it.  It looks like asking to use
'nowarn'.

'diff -(I|--ignore-matching-lines=)<regex>' accumulates, so it
definitely is a good idea to let people clear the accumulated regexes
and start over, or make sure no ignore pattern is used.
'--no-ignore-matching-lines' would be a good way to say that.

And forbidding these first would not stop us from going there.

Thanks.
