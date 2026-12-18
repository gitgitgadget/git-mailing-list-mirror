Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552949;
	b=tLNkkwHcPqOKjORA0ezLSaKYPZ4R0ekMLhXB0NTCqvP66UP5IcMEW63ncS+SQvkkJUyh
	 nyWXDXlFiAhEtvkjMVCUqkO8NWun5b0EQm3q30Jnb4WLd8jPjlmEhYj0GXrDyQGzJXSGN
	 V8IaDv6qQRnlj1idtX0i2ufy9Z916h6X5F69V7h8JWqGTQWjN1hdptQlrH3dJjpHueuNq
	 wRkUdXrE+er3Zsq/wy8UDYo4p9u+4TGGMIvaQvcSzMEFEIwqbgRkXIHU3alRQMa2yxuMh
	 RfgzK114QkWO51wQs9GRLtzv2p9oDLC8rnDinlBjRnlcXEBJlm0yLfP9OrNE044byZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552949;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=K4WcD8DCJeyEapYbEZSr4GURBtj6k5ZGtXuAiAqUf8I=;
	b=4DxZernmcK/VNzR8O+YdJjgjHbg8wERPSpq9amXycZ6M3BnZDJGtwEUsithnS1jsdebA
	 l3n76TqXeyITvDtzcrYzFLOrnPK5ZmfvwZE/KFN2Q/6K1z8xenf7fIei4RL1NDa52gSDj
	 Xcq4zCPfuT0KLBUu2D2wFlB9YcgblwHgWVca3olU2NX7XO2QaoZl6seAMd2pRPP8KTA+2
	 fC1GeC5P7TVAEXk8+fXfRlJQ4nVrSCIYXPnpOcvTWU438+H+D/J7mYZx3p1ltVB02F6G6
	 VTX3THMwxjKhVmkd8QJr/BV1oUpcthAx0gbmdaDCxXKfaVYIRVVfZNhUK0RHVYD0cBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fVDukK+R;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BIIO/TuC";
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250A7606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fVDukK+R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BIIO/TuC
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 48DBCEC0265
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 19:15:48 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Thu, 17 Dec 2026 19:15:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797552948; x=1797639348; bh=K4WcD8DCJe
	yEapYbEZSr4GURBtj6k5ZGtXuAiAqUf8I=; b=fVDukK+RqbCZauC5V2ueZUy2Ty
	rykrcv4XSqkPOyEdiuvJKDxtx4Tzss8BYQYep/uWQ3CbgR9kxE5pHxaFk6//w7+T
	+wiRZ8RvvubdIn5pqrKalrxR1jLLAiTg4ozDRCrcMhYtobLGuu9PNkJhVcHxk55z
	lUc8cCNMtu9+sbT+mq7/cLz/U3KrG0np9lYjzdlsFRwCRJvvcQ3N8CEBX8g1zCuj
	fkXv3CvewWbtiUFqhn2HXTd7scokAzyNUm/3SV8hgu+O3zydEftN2BBbGwLAqhvo
	4LnKgV2hwAZVuH95mVXtxuSSKEhGeRAsZNf2qVyB6nvozLH97Qx9VS/WmueQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797552948; x=1797639348; bh=K4WcD8DCJeyEapYbEZSr4GURBtj6k5ZGtXu
	AiAqUf8I=; b=BIIO/TuCnZFRizZiimlRHJQuJ/76PbTpgdDkEgHeshfXrMUh1Wg
	t9tOP4JobJqLVWvoEjlu7imzpaib/SMOUSvQxMbGYt8arIfz6PuR7G8S7kVAArpW
	zUZWSwYyg47ypc6P0kYA/pGglb7HDFkZO7ZFfgurHQbVzqtY6dUd0andQGXCY4ld
	3BwL73xEu1A2YVyjOGZoJrrkVQ6TCWS0oQcSj6aaeKkXGFpVK9GwEz7QVeliWqFx
	AxLKYe+O829TMengVdt9gAnR5CaMBDLrkhsiJB5eGG53tXfLXHFHuQfS1OC1HNwQ
	M5jJJn5Oq0xwRAiwk9dYuxzajSt9HRQv4Fg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797552948; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XspoM/dzk/dQyjSOMdBPkSPONBOt3tbu8phjNVZW5J6TmFA
	twkeqrpZxhKHQUujHZNMPhlX+pAyxGFIGLY6OnIbf/cp4CcU/Owcb4L91qK99ERp
	beMoRgeqlboPd/L4uKKh4U8ysFJS2x47GxSrn4XKdNzTrj2iUjFuD/qLEBGFrp5U
	7RxZieNOzLNPpsqxUgiytZsJ8pzK4H9oyptP0A5eKsL0obpxYQXxaHIp6qpAkgLa
	gR0MrNnHrLnJJjnb+4uDp7RkzutzaRf8morr972grhNjkSM2+9rhv7/hIu1/bsf5
	be0/xReOOgzl5adkifIuOjq5W4P6WBEGXZd8/xA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:aDRVCoBUlXlfuptIZ2rY5ROi6aMCUMS5DbLajZi2pv8=:K4WcD8DCJeyEapYbEZSr4GURBtj6k5ZGtXuAiAqUf8I=;
X-ME-Sender: <xms:NHska1iXUnh0AGEhp5WxziXjqdJdghvR_P-mYACy3lwQWh5dYEki3g>
    <xme:NHska9vBtDtpKm5x6QwWoNoivctl8OMMucUEoJU1lzzqsy8cA63GCSIj3AtljHSQk
    RbaxT0omjYqIXlMghCaj0IGNwb-IyqDHJR8KPt9j-fPvHVlV7_GTNY>
X-ME-Received: <xmr:NHska-6myLrvTxqRB5zFhG8akW-C8RqKv5cbHlgs3A2_YeVYpxpRWKgRgKf-lon9zZzNNi_-71U_9pRNzBMwmCgHn4zHrIddvg>
X-ME-Proxy-Cause: dmFkZTFzMhgyw2eTSmwqKC7DCdD4jJpb23SS1482M9BIGh/UnPLgg9YTTnZoVwELtgTUAg
    QSgyLdhMIkGHr7YY0mElQuqVlrJ08e5Ry9ppWgd7RTDuY4oAJCuaDFwey22k8Nz0SVF+PE
    nSlr6VlHAayiCekfYo5UB3b2WAqbbe2B5V1o4yahJyCPokcEqCoxMEEVJqxshBn98c6YTI
    3TMn4Clksh1VApRMK+3b/a6xQT7o2vqFrSCer1BNecTN/WUuYU6b6x+TCZZGXNNlD2t7aS
    CU5EJHg2VaILdiJ4L+KrbEvbudmndWGYFQRrTIbFcRU6Z0oj27P+5S/ZJHrEZj+QY7eDTw
    +Z2UPrr+mhkrcp0M6MKAWOLitACPXr4+65ATc+rWGtz1wFndGWcXGjZgykaznZfifSI/wM
    aQ5QDF1klrr0ZwlvBHiV13pvSSYdQDsXyAleBnxnmzXudFsHbBhBjss5ZZwjSqSdpqsXmK
    /hfFDJfj3cmyYe34MNauxBi1TnNMH31cLblSlPjRMT6135pdbZvE220UtP5a3cl7TqWA5U
    wRlCWfAF+kXHYsePuUbEdcUad2TfTWC0SJscbmTINHLVWzjMUpW6yA15hYIAptHdReNi4m
    3JoMi1JW4KTABk/+O0Xn9qiuYLeHPfSK3FdSznE8xWOYNN1+5Y+d/0p9IOJQ
X-ME-Proxy: <xmx:NHskaxNXvvgUa33La26dqguKSwBYzmB5mVVYJuJ77IH9N5JZQxidzQ>
    <xmx:NHska0v0PxEygZPvAlgY2pN171sMqHmA30HT29Ui7-pB5Fs3Z9pMlg>
    <xmx:NHska8aECpxRw2HkUfOCv0qHNSolkTQM7tJbCY6iEBzXeXIk_VoRyg>
    <xmx:NHska-ziVAyaBpUU5Cyab3T4CYy63d1nAv6zVF6nWX7ZX0vBOEPXXw>
    <xmx:NHskayNWow4u5p8_Q7_NFxvBuA1aVYmSulurYT6Ujh8vvoKvqMuxbN5Y>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 19:15:47 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Miklos Vajna <vmiklos@collabora.com>
Cc: szeder.dev@gmail.com,  ps@pks.im,  git@vger.kernel.org,  peff@peff.net
Subject: Re: [PATCH] log: fix -m --follow=merges losing the history of later
 parents
In-Reply-To: <ayP1MMD5Guz5NMXS@collabora.com> (Miklos Vajna's message of "Thu,
	17 Dec 2026 15:44:00 +0100")
References: <axqDHI6KRQs7Qqm_@collabora.com> <ayP1MMD5Guz5NMXS@collabora.com>
Date: Fri, 18 Dec 2026 09:15:46 +0900
Message-ID: <xmqq33rvqw99.fsf@gitster.g>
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

Miklos Vajna <vmiklos@collabora.com> writes:

> On Thu, Dec 10, 2026 at 11:46:58AM +0100, Miklos Vajna <vmiklos@collabora.com> wrote:
>> This was 3/5 in the v5 series of 'log: speed up --follow following
>> renames for non-linear history' at
>> <https://lore.kernel.org/git/cover.1794078554.git.vmiklos@collabora.com/>,
>> now on top of the --follow=merges opt-in. I suggest this as a separate,
>> small topic as it's a bugfix.
>
> CC Jeff as well, in case he would have the time to review this
> (hopefully reasonably straightforward) fix.
>
> Thanks,
>
> Miklos

Thanks for a ping.
