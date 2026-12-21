Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839286;
	b=r9B1tt/xYP0WOjiNMWvjchfGVlKUPK6i9tXGBA261Mh+atajw3uM3v+h3tWFsbzgNBOI
	 FwBUx8xvxPqsT5e3jlGvRKAedrz7RoauGS8HxszBwjCtgq6C4pFd2je1QOKO+d7izJKTP
	 AetnCACbUPTIXLB4dklJHMqgUk4yZtsdd4wSA0UV1Q3poApWaLlqRRRv4366cg2oBrSec
	 TpYBRDkoE3UZgGSZIFSZiANUeEBQORvRZTUOlPb7/XQ2GaraXV6dFHxkcIVL6qimWqXDq
	 WluVGYKYiYA/TI12EvB3Pe83IlCSz2u9rjdqlbNWwhXgn/teCDC77EAulOeMN6/itCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=mIja4YPqIk1tPZM7YNnMNhUFbmawH/Z0MLyx5DJ/9a0=;
	b=2pQOWNQQEWHg/GeWjG1HNOiH+dl8uhkkTYILoCd4saomhvkpzLP30t85oAVtd8zBCFpn
	 8PcJZaMSwS7KLp5rvFQy21xx1ViFl1txrIHV6TY93ASk+AZslLeQiUq9KhCIDNJuyTxdl
	 ljaJsGBqFlDTyEIkSwjq29CbbAWjVsw1Dkda0tRbuTafjoyt8+Q2NmrnT8R4X4sjJRgKw
	 g33RxCpMvNDBlKo0O7mxlU4QewrNIeXAl6gqUYW4NkQq2K9d1N4sZ8QMlzgjhLC5aYW/p
	 OxZsKGaQ87/haorXhKzqmBSgE5tCqLWgUAWOOOS/vRcWJSDYIJ5sW7E2iEimWlf933Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="G/uf0dd5";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BC1TaUc6;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3B3606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G/uf0dd5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BC1TaUc6
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 919E5EC0667
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:48:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 02:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797839285; x=1797925685; bh=mIja4YPqIk
	1tPZM7YNnMNhUFbmawH/Z0MLyx5DJ/9a0=; b=G/uf0dd5MtldTL79RpjgcYvh9a
	DiAz3Py1ZgAoI4KsBJnQqK1LXEdaPkDbnSadX0cp+mN7czbYaCTwOk5qu2dI7rD+
	43eOuZMG/1klpN54A9B2Gq24v0KFx7LwxOX/0fB0pCqt9m381gEIbU3Uya4TJCne
	j6w/9+cRywWLv+Yqj/czQrOQks49+L0aXXqYR0kEZeq2aUPBZe6VWdc6rIhV+akM
	bTIwb+N7CyhAKQlOIJNOnbwbwTNbzmo3Ch1GNaqe7oC2ZqR7xvNNHtWoqWhB8d9c
	oIlCG7Zb6No+A5YgXgKq6UTe+X3zDEff3Jhssm7L7iztOo5BKaU2aOjMJQFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797839285; x=1797925685; bh=mIja4YPqIk1tPZM7YNnMNhUFbmawH/Z0MLy
	x5DJ/9a0=; b=BC1TaUc6lDyNzF/JxzgCOh4co5zV8mfFFkTjQ/vxwhpKyV/OjvF
	rtv+ir3jEqo1Zd4mVSE3mjfQgxUaOEf2n6K2x2ai+8XUs6W3kNPny0+rB5R7jW5b
	48YBnZuVJhwe+b13iGa6JWc15yMofLxRxsXNR2rgpEbd3vnd+oS5hdzu23I2NosB
	ksnyXHD8qk+S9t8TPx0XD0HmO9Q72pm1LelmY0PbftM1qOEgoaREefMRl7WQ+Lan
	lupFV0CSmw+PXFTdJnim70XO16cJlZBl5VdCd69MUr5EbiUHdujMWZXOELHVVevV
	qJzLlftXEGWVYT+2CesfDRQGsPphD7OPriA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797839285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gtzlYG70ZY5lEvFKswpSnJif99t+mvRu8X9SHWkdukYVXLV
	Hdkg2wAOU+8HJjuLM3dciocq9ysBIi9xHRTPyEUFM8Hh+sR8pRmBmlX/etmO8L+g
	+HCcoRWeA9orYQmD6Cf0hxN7B9PhjeuLct1l1DCUhmJTMyDPORttgs8BjQLFrdDB
	M+WA5hpvuR7mQbiS8a1SQXu2sFQe815y7bCQC6vv3cWvf7tO34uk9ex8M15wZKm5
	k+s/KJVVR+qVL47N3geB0dwUlo8Zns7JUkJ0JssTPljyubXf/GqvpDywDfOaJU5C
	qst9ZfqK8HzUwlehBQtX3jjMDs/RksbKD+AziQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:O2Q5g/5JOS0SCiyapRbYUXOago4UtgS1EDVEBgTgqBI=:v1Jm43HoiTSDUHQ1gCw0YRjM+7hUw7PH4pHsKXryBYg=;
X-ME-Sender: <xms:tdkoazCtkXZOm4ea1lK9YjcMLbVdskGq3Wte_nxWmXv2o6LW-9grLg>
    <xme:tdkoa9MeUZ1931CiRYg_iII_Zwl11Xeiq46kQRshm768nrPf8I-ZKOalZNyQoSeb8
    Hw5gIavbVq3oq8WtB4QdJ7i3NvWr8-jhroo2iP_LQX2zmEeeDj4>
X-ME-Received: <xmr:tdkoa4YMg4rxtuNEYY0XI8556uRvvkrF5_cmzrE59xLw30-OFslNqo7EJqhf0Lk_l2vhxV4fb87_cnGpHglJJSsMizNK9djOqQ>
X-ME-Proxy-Cause: dmFkZTF5SvEFsKgSdeYWPZGgcchkAgbpZykLU5YMYf6vFDiCGAr7JoKEJV28qxX1jdR7hF
    IhQlXF5P64fsAUVDtTt0kdSwy6dFoXShIPfmSiUsqPU7Z5rthpAPKvzJgM/4FgoEL2gIzd
    qZ9QpoOaXGhrQFS9LJRpca9D4qSb2elvRLUV9ki5/5v3ZzFTpIxCAsdPHgLEU8ruCTDOre
    NpRC30tJVBWUIE2SnAwkgxRFuYUyQtx6mOMMWn/8HY0pPw02liIi8DsldWWGCewbMRWRKD
    STvBHuon1M4i/NaK3LwJM2lSrOYCYFJKlDIyti3MxGt2mfxINwYC6321o7ODrZ/Ha3F5qN
    DBVSM6vUvJwNAtd/i6zTxJ9P9+DgCygOJbWQJ2PGlrsFNq4VJ+CuvTBsYXWUsSMtmWga5u
    o217Xmq6aLA6nJGFdrT2ekbOedeXrLtFGghj1seo75iEFDm6zdvaCq9nOLFbDfnNpv3KwO
    XBT7vBOL0ox5PXEjWSn4duV4xhdFIop8kBEHVdGI0il0CvSogNm3PW7CDjzfveA8AqSAZb
    pHpo7heL8Mqd7kXlJbNAk8wvznmH0B0biYdKnHS6sBHpIdyRrKNIaL4enJNS0b5NOJV1uI
    aujgq/jhtyVkVyGt6CI1gkgCRuhs8p99KxeVS+JIq7Gvauc7dwsZdb8WeOYQ
X-ME-Proxy: <xmx:tdkoa8soglolELV44fUvlxp807ZUlxSuuq2B3l1Ug-KRrgC5o0wj1g>
    <xmx:tdkoa6OPq4UhEyOa7lSvolqFf8U-IWPIP9JxwSimtOO6iID_Rwo7NQ>
    <xmx:tdkoaz65jGAC2gWkxDGUY1s0Pzt9lmvuqAVCv8MpqxwIOn2dMXT35A>
    <xmx:tdkoawQKiSGdmY8jHQVqgfYNM2OXfDTc3iTKOBGQaIaAwgO0nin1Tw>
    <xmx:tdkoa3hOMVoRw1BY8EEUaueorsxyJc7LsoydbprQLsUzZKNzfqgUyFnf>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 02:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jim Carreer <jim.carreer@gmail.com>
Cc: git@vger.kernel.org,  johannes.schindelin@gmx.de,  grawity@gmail.com,
  mail@thomasbachem.com
Subject: Re: [PATCH v2 1/2] sideband: use size_t for text lengths
In-Reply-To: <20261219121330.366956-2-jim.carreer@gmail.com> (Jim Carreer's
	message of "Sat, 19 Dec 2026 07:13:28 -0500")
References: <20261213120151.202114-1-jim.carreer@gmail.com>
	<20261219121330.366956-1-jim.carreer@gmail.com>
	<20261219121330.366956-2-jim.carreer@gmail.com>
Date: Mon, 21 Dec 2026 16:48:03 +0900
Message-ID: <xmqq8q1jf51o.fsf@gitster.g>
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

Jim Carreer <jim.carreer@gmail.com> writes:

> The helpers that sanitize sideband text take its length as an int. That
> is fine today, because they never see more than one packet, as the
> comment added in 03bcc93769 (sideband.c: remove redundant 'NEEDSWORK'
> tag, 2023-12-28) says.
>
> The next patch passes them whole lines, which can span any number of
> packets. Use size_t instead.
>
> Assisted-by: Claude Opus 5.5
> Signed-off-by: Jim Carreer <jim.carreer@gmail.com>
> ---
>
> Notes:
>     Without this patch, 2/2 would break lines over 2GiB, which work today:
>     the length wraps and we die with "Out of memory, realloc failed".

OK.  This step matches what I expected after the review discussion for
the previous round.

Thanks.
