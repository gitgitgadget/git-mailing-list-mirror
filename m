Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895089;
	b=GQIkeqL57FA4/ph5q6KcqAzwSZ2EYbSVA9pCqG7acotnbqPLzbfa6fy9oYt8jt1Jzah0
	 30iyQAJrPB0aGdcnO4RzXkL934cjxrts0Sq6uauwKwLK9xgI/K5OJZdXEsYXWycUuUvok
	 uKgWH03vQSAGNWxKte4zWkaEP3WNX/tPZUDXJ3qX2D0VaIVBKCId+5RUb9izzkjDXvfqr
	 Lg7hJ7RNF3V50BDi7sXfl7Q3FHNoShqTGTw+jjqYZY2eDjTQo7xvMjYCUrdZN3jeLA5Pm
	 GmrbsrMQDJa963JLrW1bUYmvghv3r4Yg9U+zFfSafWOxzYKvXpKDaQq6npDyj0tqXvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895089;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=f3+qfi+5N6qfuXSzbzQS4mowH9CK8NWR48LOMO8Vu9I=;
	b=IYRAPnX8WihSKf5fzdVNVnmxkROCLFFKdMfwCfSbAgDDpzEDtwEySmWnem4K0p85hr5e
	 G04y1xtlkugH7KRztR7IfctGsKFgTfujAab8nWs0Hb2XHuOXrvRKj4/a0LsGXktCg/VPP
	 IexIN97Jw/az61vkSgbnDniDPc6hU4mdoejI/J1FX5BOq5Ib3XIUrSL4ImMdcAH8bGNwl
	 Dzhura68inAwW+J4pJ6CsrgAAg0Huf6cWekP6LkdKSg63f0CRRIiaOk+3tVrhxeMdw6HS
	 menh6noZI2uzY+uty+XQMD2u0Z52N8AEwR6FrhjmojBUsu7tIBbZjMZy7A1VMmz4XTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rZy7zWPP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nIYbGIgS;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FDB606A33F
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FDB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rZy7zWPP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nIYbGIgS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 042367A0252
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:18:07 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 18:18:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797895087; x=1797981487; bh=f3+qfi+5N6
	qfuXSzbzQS4mowH9CK8NWR48LOMO8Vu9I=; b=rZy7zWPPSrFv9i9Nb5S0Ka+35o
	b7WmY5iFQJrGh2Tev7IHjSfTsocVAEcRrEgqU0B6/J9YSN9TggZy7PfT4DcKfofU
	c8ZaB2CoYLMxGRp8kg4ODEuoznqFs6rs7LNRlbhIWJ01gGuAYplwwhc3qhTFsyVi
	TJGx01BIqQeVxRsSrpJsJWAGOo3UaAOeg/Q0FVGmVgub78FsjPFla7YAMdxch8s6
	RAhyw06FiLrjdHKseIVQsL+972fR+MqaRYop16/vkCefF0oBSVMiz7seo92compN
	h6riNGCbjVXuC8jFFsdGel8b7rDgKoKax6PKk1E7vc5yAQAEft2l9SDTIKFQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797895087; x=1797981487; bh=f3+qfi+5N6qfuXSzbzQS4mowH9CK8NWR48L
	OMO8Vu9I=; b=nIYbGIgSI7NGxVIEHda+3bOtrwJkwNbwmcU/hfbElYh1TPT2udB
	s/WWvjDW+lV2CCOyCung3pd12qf460jBu97D/6aJeGbMrySjfu2al2vGXywz5TRo
	OnUAhYO2aex7gYan4JyymDBhhg5+/x49Yk9DkDGS3gg8H3ismCItLuEXGG9tuoER
	S5JFPtOud4Z/yPFjR0h3E/SyXMvXQVt+zcsrLO73Fh7lYQ9ZpDSTe+9ZfkDidp/F
	w7qRk+vpoAv71vZh8v/Addl8eO4QY2IbJ06iQHHn6weOgxOaWd79jNVuJ1uVPFiN
	00ZnXg4fbG+t6EZ7FUTfyfA8aCoSdQjo6MQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797895087; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:G8pPc1NDjIMg1UFN9I9xOLk+1WwCwjQ2Fmq+IQH/gOM+gEI
	COJkjlmN9i2ZaKjSTFG8AupFWkqGJlxhGt3dalvMDm9KlVxsJ5+Ej7rKGAs7g0yM
	nEz12TlDHdBbtwLZsG1t0yl/6BqCoux6H3URbYZ8uIzF9rmcegw3ew9jKT1TZw2W
	1vHo6P7zhZe6gHsx1QbgbUjd1eZ52HhsK00/Vgq0w6oMcT691E4Z4psoQOjKZ/3/
	6IErONC6lilM0QKSxyfHpPUOTcRqd5wRmZovySuVDLzJuHFxCeETQrQHoNiKwXbF
	Jtn4q7DNuLs4Xd6hebgV7r3MECg32r4FSK2qCjg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:nsJa610YiBmVX32pnjpabAUa74oA/BaM6VAiNdaXngE=:wji8bEwL9rtFg5FwtFLmqIlAuaDHlc7CJIsCEXr2hzg=;
X-ME-Sender: <xms:r7Mpa9WKlEwrUQBq3bmVLOa9xVxIFvga0oAWjasY_a_H8hXHOxPQeQ>
    <xme:r7Mpa0k7hSUv8PFqckKIdpgWITN0OKOsMt-UdB0SIhaD8ilpdy5XOT8ASYZQ1Etm7
    LAzeri4OY3nD1cWKjbt1llUr6Z5RWw7bntAA4M_RXiClWuydHS7eb0>
X-ME-Received: <xmr:r7Mpa-bhMxC-aeSOQL-_eegBe-lR0Iv1jc7tk59VXM_eWvy45lR0wACb6pMuXnZ3H0XPxfIyxfHR5kQT4EtoyCMoYHT8YdWo2w>
X-ME-Proxy-Cause: dmFkZTGL5BKd4zxhVqNdgch9KKAbkHxGzG3By/ZDK/e/h3NsPi3/9tr6E5otlN6cFVLRiB
    KKwU8KGvG+r1rouIy7q+ymYT0q1H+voZu+tebZ3lAkUwhYXcrzwibHQkoK0SL6vkeh1lY7
    QSxKAfnVo8lJC9RYYQdSidJOrLh8wP5zwVKilDeYodfYQSCYHRVaXI/7amC3tyeXKmoisJ
    3NlaDDifnpbZaOG8tYPTsIijb7eXDhN35XziuUlVUm0J7f/+SGoRFHp0symfnsgn1AgUd+
    89O6RZBXm+m6ZbXeoQ1hpIeYsVBloCKTYFWEsjT6As8DhiT7nYe2zAm8GPmqTRhSY3inNs
    IrxG7/MAzvVj3PMW6RSRYcGegVB4WZUYpKtmF3CmqSCnypz/V3h3cBHBbOpYy7KQ7Up97D
    2S5MQbY2Xmp/z11/2Nq2PQy+X2WDR1vCBZWVOFaUsvr3Y1kMCFxOTAacaoZlaDGEsA8QY9
    oAMBc7b4F+xSjG15MFb/BbMQadbX9ghSkVAJDIaDL1S+Iep+6v+SgJyQvy32T7YQqwM33L
    KOZL3YYJs3TWoki/yTyS5B2MxZ7EfpXQskKXCW7/9XGY/Hl3TGlMbSTjjUFHsBrmJA9nPQ
    NlR9e02rC6fojtAcdKfqoL8h+a5r3YobJz6V/wC38paYibtkw69GaPIZCcZg
X-ME-Proxy: <xmx:r7Mpa_PgMxDBM0qLkKRrtOiK0xgwtz2AD1PgiHmkD151TSNozsAdPg>
    <xmx:r7MpazZPdklFaMgGN2QGUN9IXHrrhRxNoyDd8FPNxUjB6NXbmAl1RQ>
    <xmx:r7Mpa92L6Lpwz_pb1M94dYrXboo89zhowQtuTb6QLBxH1eCUiv827A>
    <xmx:r7Mpa5cuU6BNEE07o39RiQWd8DNJSnMCq5gMwWvvmm9aYGVZ1_jmGA>
    <xmx:r7Mpa2UrgCB4Kz3qqAKhLOfxrL6AzbM1VrnSRxY2vcLIlvYGdFxuGi5_>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 18:18:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Jeff King <peff@peff.net>
Subject: Re: [PATCH v2 3/3] test-lib: use test_declared_prereq to spot
 EXPENSIVE tests
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-3-1884aa0b429e@gmail.com>
	(Kaartic Sivaraam's message of "Mon, 21 Dec 2026 16:17:05 +0530")
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
	<20261221-ks-expensive-lock-setup-test-v2-3-1884aa0b429e@gmail.com>
Date: Tue, 22 Dec 2026 08:18:06 +0900
Message-ID: <xmqqtsk66x5d.fsf@gitster.g>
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

Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:

> diff --git a/t/test-lib.sh b/t/test-lib.sh
> index 96b0498272..337d59e720 100644
> --- a/t/test-lib.sh
> +++ b/t/test-lib.sh
> @@ -1195,11 +1195,10 @@ test_run_ () {
>  		fi
>  	fi
>  
> -	case ",$test_prereq," in
> -	*,EXPENSIVE,*)
> +	if test_declared_prereq EXPENSIVE
> +	then
>  		acquire_expensive_lock_
> -		;;
> -	esac
> +	fi

This is unchanged from the previous one and looks good.
