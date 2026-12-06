Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517504;
	b=cYO/1hCspLKQQ8QIRvs+HnVhfLzmumbrJG4EEafb6KHsZbP1S7/kq4V1lfG9UVwbzO7A
	 eA4Qy4a8YQGgrk5SvD97oH9b2MNGpqeJbb+TaC4Ple07vri3nSbIUja098t+i2gw/Ht8s
	 W6XLwIGf0F595jD1azVCwdoLbTPpQcPB7CVPGNcsE6Oec1V6G55H42IUrpqU9wXKxSAUf
	 m7LbIlcSuJaJyapqd85bkMJNA0dVLdZTzM0jivmsTy++dgQP2js94j6wTBoqK8tZXvYpq
	 9M3ONoaB8IJfw7R6YIYuvW2mKCica7H/bKlRMBzRIv7+ctCydKnDV6SjRI1CKzW+HzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517504;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=s9tQakd6L7gMWlP7At0IFc+fAqORwaNb8frlC03QIQE=;
	b=UyR5lJAUOe4U7s99wi/0bjBQQxzrCUZWFMZQ76QbGU7KJYnFNdlIDp0CjwuJHJpC/f+Q
	 LJGArT3UzhVBVmAmZi9jZPbkY5axyEYNRStfjkNmCcxp+zWPHnZ0WOjLYx95pHZ9VNfkc
	 NMmTwVCMIr/EXN1wOFCVdY46QUldQNVVbzJy0hN4qeyrkohrqoU10I8DMc+iIo0jeUBzt
	 /8r8m5qG7KAmrlLNuc0Nww+uy3sjNoH4me31osctzU63cSyqg5QTU3urLVem86U9FgYzp
	 OO/ylYpYDXSNvEcHzm/3yi0SaACP4PeXvlOhzDKbk/iqhJtSb9++znJyP9CHKFblGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JZ45Ynla;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lax1QvB4;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744D3606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 00:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JZ45Ynla;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lax1QvB4
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id CB0141D00105
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 19:38:23 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 19:38:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796517503; x=1796603903; bh=s9tQakd6L7
	gMWlP7At0IFc+fAqORwaNb8frlC03QIQE=; b=JZ45YnlauOhG/KUsCzjvh2K1tt
	2CGQ7fsF/ODq0hfltTPecBhgrMZ2OJqHcq89smyb/AXE5JHsP/zYkH9GwIRIEvxO
	TQDvNgWjfXn+EIOQHVxSOUAjXsWodHmG1bFekwPVxxKc9LGAtMUeXVz05hqVgJPG
	RWyQ5w3MVR7FalOG0SXmg/i2NaPc1vR6RPYmajZDiVFkVyydXdGiLiixZrCl6DUK
	CxFSYe1eYPm7+/AHoPkWpn/K10ZQV9sp85CGpOFg03O1fY8DUX3jm6jAnkzmymGB
	1M4tL6UL5B3fGoX3Ct7NVFtuKcTXqA9hv2Flj6JRt8IBYJ+YcyMKJogWYqrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796517503; x=1796603903; bh=s9tQakd6L7gMWlP7At0IFc+fAqORwaNb8fr
	lC03QIQE=; b=Lax1QvB4TgzB34cQIo/U7S14peBXa4gznt9y39ccVFNnEpfUBpQ
	AD+9OPBjosLqUif66f4MqV46OcJ3Ere8JYphL60n77Wo4RrbOG6XFDpnLlR+2N6M
	5XPcNWeFNA7kcDWEvDPDt/9ZweVmZ+Oy8BJ6hINskoXe+MZ/IEtelkthdFixYeJd
	lt8pInnQwDQBuyjIEE2kxZTao3Sl1WVsk6xetbpMJYGDW88KhtH98KB8wJ274W7Q
	PbMr79qDgw0SDC3v0ocQXWsNZTEZJk9T7h0jmhYHvkcSn0dOPM/peEmK6lS3VPK3
	pll9Z1C4rC+99t7Nvb2521aQDLq9YPNRrbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796517503; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mucIzi/qugfaqnX+cvQ+C04o2q2TmC36+sRGwbRL1P5xP9g
	gPATlE8iWfO44zeEMulvLhxf7SQccN9OMEuQ0DOgk9x7a1Ls0uD9OtXzpdKyfWKQ
	MIgQPdfsqXxSJV+wNQJo4Butvw0ns5xF9sRnxGIdJQUU2Kzgjen/7ZS4lgKbuWM3
	Ra3UTBzY1sOc7jFJoCB3BWfCoxGuGKxGpbALQ2w7y0YqK22TKKNDDBNemRXnADER
	DNPlsX6OpKVXsfapBh4+xMfOdfk1Zio/FnGLmSjWmbRQTg1SsVFGWErytdT1/SVV
	JKzFpghzdDqMavrc/ghjR10RjGL9L+3PUhwL9nQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FFKax8EGSWYyeo3VzS2tFKBjDsxisUP+oDBQzb6wBXI=:xARzHqOqg2NsJ0L2jpKKn2VVbU7WRQ1ShKJkHP2tRjM=;
X-ME-Sender: <xms:fq4Ua-1Yqxwbgk0tDg5TA67YzIVX4Tk62lxpXf1UBp5mGIzo7Zet0Q>
    <xme:fq4Ua0wMx57lxwnSxe_teTEIwOcypDIKA2vgILIPHShp6WT7bDAtiPhZUCnpW-yZq
    n0LN-L6TuZ9BRMHonuLsuc2rIyPoEYCG6SlJFDYs8x2OSVXbmsNwQ>
X-ME-Received: <xmr:fq4Uawvfn_akUfBm5EDEILuiTY6ySoPvSbzPSjgoB58W_EiskhBqUfPvU6afm_vLqgkFcaPCC_aVFja8M7g0uaQ5PDBjPu8jtw>
X-ME-Proxy-Cause: dmFkZTFvJkuNAv8SWk0nmGl2iFVKg9Op1HZzDNAZvdKQsLVdk8UaWsGP0kAhGDEs20pgX4
    wmNrGLIjvP1hkvFDOvQHDqDTBtyCkJQNM4P5S/TRUxkWUJ/DzSmuVgEKqCRtc2ZVmbv44F
    GQD+WavE1e7seH4gVvkg6WVsmTAok+F4a6gPLOsywle+qkgxQXOn8W3LNV28+vkKIKsVOH
    2iGdKKp4/SfPCF2Fc/+VEZVy/5RuV5OSVUyTZzUhgW+kZz7inRZXt7UZJcneyCo2kb01w6
    QbZCfXCIRG76O+5REdCLNyDa0DFs8WP2ImpLR/7v/GlSKnPPh1K9eNFJZxHmmJ1kNPRTg9
    YzBvWgXACS97BFffM7Sp3dik2yB9CIMUeoy6/8j4tTNNQGT9wJUAfInNj4xti2pXzA/pvu
    FWTBTdoBbyk9nXachChau6VXmgnJhegw22UYmOyrVM9TkNpmBZhyghAWu/EjZdXUiDkSR1
    e1IXXRRalA8Nt4vy1nrLanWGCfCoAHsi1fVGYe/uMzcMxzIqAoSw6/n68ls2gZuGbOkv3V
    dnY4SoONAlvtUpyyZbiQ20rh/eeF80eKy0ODx4U/EeGDpHtczYkTiGHgNUkfcceEyhw9Rn
    +ad3MtFo0KLjyOVhfz6zzP53RXcDwbG9Ne3xrtojXztbXMl4cj9ONXmovEUg
X-ME-Proxy: <xmx:fq4Ua2xJh7DB1awmrK-6DltTsfDBC6xGfN3-O62TKVh9NbsLnsRIMQ>
    <xmx:fq4UazAal3M4Cg3YLj_L39z9SJddUzdUeRtxVbJjnkwYwIa0Nf4PEw>
    <xmx:fq4Ua0dlTUzxFe_4JBB9Osf4LKllDbaLKVEqmww1wTf9tRQzJTw_wA>
    <xmx:fq4Ua9lfbgMPDoneCGAdycAjmYSjeIaQ4G9aGemTJDOOyCEf1WNpkA>
    <xmx:f64UaysiUqxa7dCx1XYgWFat7ENEe3LlDZb8qG-0wHqNGdIKx8PzZeMd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 19:38:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Adrian Ratiu <adrian.ratiu@collabora.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  "Eric W .
 Biederman" <ebiederm@xmission.com>,  "brian m . carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 0/4] compatObjectFormat: fix a BUG(), wrong ID and
 unknown headers
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com> (Adrian Ratiu's
	message of "Mon, 30 Nov 2026 15:43:21 +0200")
References: <cover.1794932695.git.adrian.ratiu@collabora.com>
	<cover.1795455594.git.adrian.ratiu@collabora.com>
Date: Sun, 06 Dec 2026 09:38:21 +0900
Message-ID: <xmqq8q23i6pu.fsf@gitster.g>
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

Adrian Ratiu <adrian.ratiu@collabora.com> writes:

> Changes in v3:
>  * Split the "<" to "<=" change for the "tree ", "parent " and "mergetag "
>    headers into its own patch (3/4). (Junio)
>  * Reword the note in patch 2 on which rev-parse arguments are covered. (Junio)
>  * Simplify building the commit in the "empty mergetag line" test. (Junio)

Splitting the key-matching fix into its own preparatory patch and
rewording the rev-parse scope note makes v3 much easier to follow.
Everything in the series looks cleanly done.

Thanks.
