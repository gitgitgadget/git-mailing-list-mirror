Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960446;
	b=PDklUSdSQ8VZlbpXou8kMIvIsrlkwLjnGZZ5vJYcsQN1QHw83To6NGHZ3wB84M/6USIo
	 bdXq9oYa8dn4EfJUbEM/W/xO3ysUYHdRna3r6belMWgECgg6vBK+BoGlwnCNlJ4zH6MEl
	 vrWzteW9auHHR34ZM1u+UP/oGYc/gseHCyXo9yan+lY464LtWbXkaFku5P9SWxOCaHO8z
	 MeYXCUOSKb/zY5V7pNoWawN1cFY1u2qZjNMVxg2TS+3/7hSj+bFqsyuNIPB9YVMPbPqCm
	 Ym3n8Zppgs0jmjTpfrkMbIgClF4xuKdG5KFMnOeQzfNS33ESKC/JXHLIuwXB+eEO63Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960446;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=V7sXHMfnNj7qPjgVFT2J6ehChzXRL2jUqAVS3oXM/lw=;
	b=LeZMZBh577K9A25d8cRTI7Y5Y4fpyRaqm/HKatoFuxtaBfYr7bd2ApHwBfGc2xuJDEw7
	 tb8Xazmkbw75kEFuKbeEmk9CuJhp2IosToe0X+wnvR4/qga9ItXeut1Q+knyZO0VzWiND
	 2dhR1fyEVJjKOByjl2Y4kQNBn8LExQlN9eE0bGscQ9918HQhkjsKJ7rEp/39waeb/8Yfc
	 tYlBQGkQdZrwApbcV0ZUvd6oeTNpliTi67DpCgXg6reLugwPV5bZUW48ZJgdvNv4ZdOeJ
	 aurCII6wxDeMH7zu1SNJGcBFBohrqlX4yI0/vyHhUf91JMw8mjbdxJhlST6oTNUMAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LHTDzJgR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mntAjxUz;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B04606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LHTDzJgR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mntAjxUz
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id E4F55EC2B15
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:40:44 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 22:40:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796960444; x=1797046844; bh=V7sXHMfnNj
	7qPjgVFT2J6ehChzXRL2jUqAVS3oXM/lw=; b=LHTDzJgRTmTk4Ox99dthbIgdSf
	mMwPRPvgDggPD2SUeFlOlS3YHg32QkZJd3btyOm6WqC1/CJ/aK/HsmVp/F+b4WLi
	jPWMmFLBiGQ+fAhH7AAZxI+R1plLRJ2MgJRcFcpxmGhZLYghTM3wlMXKKpsjuutl
	7LIZwLu2whR/V+rvB4v4Dkx6m5/o8BpfykOXBV82XCZ05eL5TetET4g+RC7enkb7
	WeL4ezToWPMIZVyKuGkxGPZseIr2CrttLyuPy65Tp7OCNaB1+qtbkdT39xB6sOZc
	BkDQBn3mpJcknE/7x3B7Jgu6t9Qgq4SHJNPUH31JG7ExZTFbkeSFSKbV4xFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796960444; x=1797046844; bh=V7sXHMfnNj7qPjgVFT2J6ehChzXRL2jUqAV
	S3oXM/lw=; b=mntAjxUzXFSOfli2x0BE1QsTES5VsrwZeIYuhNe8zX1ELlKUzZy
	pASjgMTFLWLH6x4Qn2ghIVKnQqo0KP/IRplSKrqeqDyLFUaWSpcMvs/59tPLaU1h
	O629vDBaB8exolnsJDIqhMp2MU5219081M9Wyb51Z35S67OQC9MJOXXW2g6DbGZc
	mHwYwM3qN82XQpZxIt7UPrdbjW8w7y5Egy2jWzu5gUpKyBaDpoEP9d4OQoWdRr4D
	WRL2Wu8JZhHDr1gubnLz6orUgSiWZ2X8rGQ06sRIY2YKCTIobtTI/fFlhh8ox5E+
	zNrEig1cePtLDMJl5xRJgSEp3tmosd5dymA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796960444; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kjKJw5PhRVDDJ6xLH3DJ7m3ggAZ6qOB8VZjAi00bTdECaqa
	Ol685hc8GOXNfMwrhuP8aUxqTPP0gX1gkwVfwgx4xW7nVndNGwIMD+DlDtU2hYJP
	WZQych25ls8n8rzqZ9Te2+ekDeBN+Q8dPSnvdWnT/Dv1BRI6AuOyPtnMDUpnQTVx
	WlOrBMVgzLfZO+9cLd/Js59m2tz1ZBNd1i6Ch6XM+UIeQoT9busPXmV4w5/GrT2N
	dfRWKFC66vDeVYjiumufZcs6oPPRSKPXYx+F/4N829E/5X4hYqMkQxDjLqlGagw4
	UKgYaZiH6UnpC5oX6RjxZG7JJAgDZlLcfkhavyw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:O78MkcnlM9gyPNAENq3ehPRD5JH/RvKo5OEingGVVKs=:7BVQUMbGCQVeozp+CXjsTY3GpufHmbVimvKdG0c8Hp4=;
X-ME-Sender: <xms:vHAba6DZIsDKjtXKHoKV5PNakL798utFN-qCCQr5kcJrR6W5xEPDUw>
    <xme:vHAba7ZPCZn19lcZenrt2bEBXFqbt7DreyYXn1XYhCRm2B9IqGGpEhM0O8zsQAItG
    BFxYOC7-QExfCO5NMFrkypixUgKtekCfk5wpR1daJLu_ALbN33g7g>
X-ME-Received: <xmr:vHAba14Hb3kWn0IRNo1eP1SmN6r_RfZ6fNAj9mmDKtQEuS9ZOB01CIQ5f2GuCPoTo36Jnbd_eOB8QlIC8anngejOZw-E6jzHiXZb>
X-ME-Proxy-Cause: dmFkZTGWKAJvpNKzi7SNQpArHzrstLBXOO1s1wsF5iLXV01lQSSWXtzksZTPg+bORtS/kq
    XmaWuIN8jgfbvqrQrJJ6PtjAv3no/Hubrv5AFtMxlSZNrwNE8yjyLF5Q8TB/LCW7eUWmFQ
    D9HQSKWA8uCpVPGhr9gQ//g2OqeBRUa5yz+6Yn5+qSYqd7BZRVlQqXI38qHoFw0czg6luh
    peJp2QSPoyD8Pn+D+hdaga4T+JzMhnHgh3oF2YELoEjJo4utDZB8FqxO0PQNa7tlXvDoAW
    RzF4Gy4yFJUkCDsVcOhHklQjQi3IyA6SX9Tp9kar9OPAdaoWEYryUrYrfFGnC6WLdr+fCr
    8EDBvQegAcJEQxnD9k3soIqFJ6fdJv7KDvU6Tt9g5+twt5DI3oPZ9s2cFXcLMsPyttKFFE
    3hWlRDatUL5+Rwa6RKsOad4hqdW58MWcV1rJiV6fx6ajlvaOOIY/ZLT/fOQySomGGM01ob
    Bg6P6mcKEeOLnI6Z2To0Sry//mNb/7WNe4BKRGg+ndwq6GdL+X9esKNtiRkAklkaeaMGU1
    NJIhm7wSeUY92Tujiyl6QO+OUKwfihHmjw0gBf1sXTJ5zdsP2y8y9QDM6D/t81b+fZ9HFY
    oPMQ7OkZODgAfcXa8zaYatMJTDNk8uZBuToQHU4DgxDG/ll22mlwwI4L0Ebw
X-ME-Proxy: <xmx:vHAba0bBLUlMTSycMQbiRBosA1rrBQqmbyfQD6N7OMnNUt2ERvsZyw>
    <xmx:vHAba8jrvVk2gI-9WU_xGx5CJ3EqKNbsLBoVpxD1B1g7WQdxnJzHqw>
    <xmx:vHAba99tD6hNAaWey1xx_ttPA_76gPL1tb6i9rVQNN0SS5lIL-XPMA>
    <xmx:vHAba_ppFW1G4LVfWNhz20umnaKgqdtlUkmDlrjPMW30JyrBeaRmjA>
    <xmx:vHAba_o2isVPELmsFUKlX8zwxrbq9QDfKuYXYB9t8oXnZKAamP4Q1Ac8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 22:40:44 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Yoichi
 NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v2 2/2] submodule add: reject "." as submodule name
In-Reply-To: <57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Thu, 10 Dec 2026
	21:51:51 +0000")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
	<57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 12:40:43 +0900
Message-ID: <xmqqpkv8fps4.fsf@gitster.g>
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

"Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>
> Specifying "." as the submodule name for 'git submodule add' causes
> the command to fail with a confusing error:
>     fatal: not a git repository: '.git/modules/.'

Hmph, that does not immediately mean that we should forbid "." from
being used as a name of a submodule, does it?

> Additionally, when `extensions.submodulePathConfig` is set to true,
> a `submodule...gitdir` entry is written to the configuration.

And why is that a problem?

    $ git config set foo...bar baz
    $ tail -f .git/config
    [foo "."]
	bar = baz

As a three-level configuration variable name can have almost anything in
the middle level, including a lone ".", it should not be a problem at
the syntactic level to have a submodule whose name is ".", like ...

    [submodule "."]
	path = baz
	url = ...

... no?

> Reject "." as a submodule name early in 'git submodule add' to avoid
> these problems.

Based on the above two observations, I have to wonder if 'git submodule
add' that errors out when told to use "." as the submodule name is what
should be fixed.  Do we understand the mechanics of how naming a
submodule, say, "," (a comma) works OK whereas it would fail if you used
"." (a dot) instead of the comma?

Thanks.


