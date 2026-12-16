Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402977;
	b=ZzB24TKtVQxCOMThawislV1kR+CTpAVQSnwjSjdy8XT+IQkm1ZbGE9njJVbMSd1vlRxm
	 AP3FEIpce+kC/OYEMyKUlf6tvw+aEP2WSHDIy4zMlJM8rWCah+QbJbWid2QVxZw95MhNg
	 9pzYVFxwFQ0hG1B8YV1hFi3oQj0pj15ZJFlHAfu/2qcDbI5pud2DZp4kAmadKakRSByiy
	 B1v53SIyucupNznzXHRInIfjJXFj/e9iQqKbPL7+sZ8hdVKWGk2rSVpyz/V0snZjdgl2A
	 6IEU+zMIulM5/oclzf8pRl959oZ4hF+J2VIJa/Tjp7JQqCPI3Y4MmhY9VyqLWhWtUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402977;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M2GFj86+6+skPgNkbYsIW3pH12eVVEkuAyOwK3XKjlE=;
	b=rGhKF53joGAOCQAXZY9FqQY7MJQV0WL8zHCzgqVSEO4rPrr2gwRHHfswa4TEAoUG8i2s
	 OPXfK9nYIoR/ppRAsIX172h7no046a4CjO9CvD+5IdjjimU+RAfNOc5ATszfcB5i233dH
	 8FIMl/MYZnkTt8iCQ/WVaLqXUQoEICbbhr+bR0TWwD8HylmDI2DTzSNKsvlpd519G3wyg
	 IKCnwnIwlflr4uDgeaU/qfpHTQ2f1FixeuTJhmd5pdXpxNpK2ioqnOqIFejsHw8O9/J04
	 wdYqSt3xW1ZT7Mss1cINK8GwDQMcYw3rKqrKYSmztO1+rr05m/+7NM12759/4zN1bvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UHJuQ1fl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xKFZYtcw;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64290606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64290606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UHJuQ1fl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xKFZYtcw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 942B1EC024C
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 01:36:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 01:36:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797402975; x=1797489375; bh=M2GFj86+6+
	skPgNkbYsIW3pH12eVVEkuAyOwK3XKjlE=; b=UHJuQ1flEdpa36axXWcjRoGdfa
	oYctHLK9k4gj8jvUzgdJ5q0+fmVJ6s/8WZtvZqQr4fXHMoOhmXOF9c3QOnTYIiKT
	ejwfxfPXzz/gVam7+lA6KEB3QoR0uSbgvrahW8CB/xM3/thHufRTnR7LapstmT7M
	XbAZGYsGW73912gUraJP0xJNqtf1j1BDD9FjAPf9beMygm+Zt1n1TameXToOrqRy
	02VAFsPGhw1bxRpFqC0NguHAhrj2bIsWRekrPKnkAQ1/HjWngSMx8AvEWnKqz9G0
	N62q8WT967vzpwCIKrPJfMo0bvtFROx1UzX10FFNYLByNZ733EyRqkJYvb+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797402975; x=1797489375; bh=M2GFj86+6+skPgNkbYsIW3pH12eVVEkuAyO
	wK3XKjlE=; b=xKFZYtcwUEjDcVoVUF3wu6W9jAIr/GTjrINgjLUK9sXlBkRwNV6
	eZAUXYBk1KgNFhTBBRrCWkY3wiAI1MfYxfUfV4lCjsbGimvPrUk60gZNDNGkGeAo
	KbsUtDfLdo6CgkjvGPHy2xoe9joAp5BPWeTiDU9vq7jM4445/005hvSFZscLYSDp
	jyXq7zu8Ag7LyfpzMgaqzNrVCsUhZ3kjAoUCoMw7C4Y7VgpWimo0QT/XPlp/qLbN
	SISvwhojz0HOnMez7VuClLNsJK051mzz7rVQj0h4bh+O1asMYw1WFTj2jjGLiq7C
	3j1dtbmZd46zBFUaC2kKLea6bOvzFPwPa+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797402975; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:V/8t7ugtz0Uks/qj5uFifw53QuNaL1EbcRkT9g8vtpWoOCx
	8jHRLDzrDqYYgyJZ+ikn+1ii4kdWYpDOxFcQfqFd9V08PJtMuwYAQ85YzWQeI/kD
	QH+5L5rt/xEVzmGpR5lTmxrfNEpevQhPqpIqSWH88E/HxVVFGZ0LRNoGbXwVlhSG
	ROjzQUdYBBT60mDqBMU/sgkOiTYp9ui47O6ENx/YZkK3HdvTQg0st57T63anHNKs
	fKe82eCPgRR0IdYncmhb2/96+L4dOyzDOWiHx+RCTpnlPX2FxbqFN3gH0pI2S6Ek
	i7yt9VxC23GqbFKG39UlxJ5OJZNzNCsJy+ZAFjQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ig3ABs2xoLFQG6dXDNr6KCcUWolKmt/ru4DoZVWXcBA=:xVflfncPbLy6hkWH1LGpCRQqbrDYpXFvgWfWyNq1el8=;
X-ME-Sender: <xms:XzEiazvY8UC5foi65Euktn8XKMNRDq0kWCSJ-w5WbWuuz2n5MyeaIA>
    <xme:XzEia74KdCE7FY8v4gN9t8MUaqCgr3BInjM9NKvb8FKRe3XX8SlJWjWp7yeHd2VCL
    Uom_AAeO9DmWO2G6DwWJweDSZgfurjXYRVvBfJnVT1VSFtsDRUu65_7>
X-ME-Received: <xmr:XzEia0JPtV_ytW9b3J9xgtox3sUCfttTOEEaYe7_kNYZwOC7z7KuDV0Om1FZJXkbnb5Kw6w>
X-ME-Proxy-Cause: dmFkZTEogmifTVif5jUOew1xwvp6BiRvL5/6wTcTjND8vLjQC94hM3SezHG1MNuxLOcrjC
    az9R9B9qFexCqFRMUjgowftpA8KNoV6F1OmJSTc0i/K/CYklNX5xMgiwB85LFFKbAFy8Tj
    hq5jvBMm5NXz1opqq6MNJf12t1oey5/Qq1jTchHbLoHAVCrUWd2uN4UN46oZW+wNH97hu+
    mBc0GlDkDKdTHLuWKk3WurnrIsQNuL/WhJ8WAf6aLtagXM7ezk5q21iDoQ4bb4X0Jl6Dfw
    XD07csaysAsnZJjaoVL+L1CHVBoYfwuxut0XC0dFwNtWTPDOsrkp875F1kSQy/0yd+8LSD
    dcnpY56CFazW7BsVYDXCsKeluZ5HRS60DOdkRpJJcwELNSmsTGgACIP+iyxadaHtGUWutU
    8ZJZjtGUKbWP1TPtKh+m5JNd9iD4EPkwRiGSkh9ie31A/2K7p2cUrFEgYzU4OmSSAjO7AG
    o05TwN4bmJvN21x+1rpCXogDou27QjDPP4lLpKcQE7asulKmRhFX8ckq2JLch8U24EhTrT
    l2ZoKf3biUdJFcZJnsozUoclfXzO/r6RHKnRlKGZlMhjy46xAZCCRqIY5xPg+fylgHrVJl
    QK8W1/iLr2NyaNSxDpRIYz9JPsIZ6OIu3+5dLO56lPmyqPxJznJ3bSpfNWxw
X-ME-Proxy: <xmx:XzEia76OCtujuUkKXmXV78jJfKAnZffP0A6midt9TnJdDkctUYsT9A>
    <xmx:XzEia3z2RoVb251UQslsMI3rxRMomaKO2BNzxKb0vpCk2sbm0h0R5w>
    <xmx:XzEia_bbi02GhGPb41W9D9UTBgmooIKiZitg1o0gVJuE-xIQNqpexg>
    <xmx:XzEia5S1xjTDRxWEnqrkCaNr0ru4gOhiMni7gtzZ-Agha10gHApymg>
    <xmx:XzEia1hwpgOnkdxO7Ru1MJIApxDzOrdAYc0ZkBXZzKALIKEn_htQ14d_>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 01:36:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e760f78a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 06:36:11 +0000 (UTC)
Date: Wed, 16 Dec 2026 07:36:06 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Hesse <list@eworm.de>
Cc: Git Mailing List <git@vger.kernel.org>, Christian Hesse <mail@eworm.de>
Subject: Re: [PATCH 1/1] imap-send: update for openssl 4.x
Message-ID: <ayIxVhJw0Emy2naH@pks.im>
References: <20261215154057.157561-1-list@eworm.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215154057.157561-1-list@eworm.de>

On Tue, Dec 15, 2026 at 04:40:57PM +0100, Christian Hesse wrote:
> From: Christian Hesse <mail@eworm.de>
> 
> Replace deprecated function ASN1_STRING_length() with
> ASN1_STRING_get_length().

This rings a bell -- there was already a patch in [1] that aimed to fix
this. That patch got superseded by [2] seemingly, but that series never
landed, either.

Given that the other efforts were seemingly abandoned I think it's fine
to give this another try.

> diff --git a/imap-send.c b/imap-send.c
> index 392c6516d1..e771b2260c 100644
> --- a/imap-send.c
> +++ b/imap-send.c
> @@ -228,7 +228,7 @@ static int host_matches(const char *host, const ASN1_STRING *asn1_str)
>  	const char *pattern = (const char *)ASN1_STRING_get0_data(asn1_str);
>  
>  	/* embedded NUL characters may open a security hole */
> -	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
> +	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
>  	    return 0;
>  
>  	if (pattern[0] == '*' && pattern[1] == '.') {
> 

According to [3], the new function is only available starting with
OpenSSL 4.1, so this patch would break compatibility with older
versions.

The other threads also replaced `SSLv23_method()` with `TLS_method()`
and `SSL_set1_host()` with `SSL_set1_dnsname()`. Is there any specific
reason why you chose just this one deprecated function? I'm fine with it
so that we can finally land _something_, as we can still fix the
remaining parts in subsequent patch series. But it made me wonder.

Thanks!

Patrick

[1]: <20261011210928.3900020-1-xfding@google.com>
[2]: <20260907211210.2621693-1-dev+git@drbeat.li>
[3]: https://docs.openssl.org/master/man3/ASN1_STRING_length
