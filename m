Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648160;
	b=yzyib4aDxfBTxZaW9hHT6l1TTG0uGtwymLoBF+m5u7DT3EJnXhi6QAxJMOn2l/sVfKcS
	 LI1HKSG1sQF5fjOLs7lqHmwFFmrGA75Co8rJ82mz7uwYIW5xwCLsBfVk2bH3Rds0BrUcF
	 0Lw9U3HkK0JceGCnUlX0tqjmn5DywUIGJCAgKa8VB6rhvoHgq1JdjkQlb5RKH8ORuHf4q
	 gJhgUC3LzXH3KbMt4kkMj+MdoKOJzplTUSIpVO0QnCCZN/No4hqXUk0IYe5pUBfQMLGnW
	 B7TXfnghd5WXc1HsCVbFvefr1DhKKjF3miJzogPCifGEHZn9T10dAf4ZAGTQ/qSuTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648160;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f5vVClOuUh9k0BlpWE0thdsOv+eo1tolmjWFiYbZkHw=;
	b=wdAUgTMXH4SyuENFA5urmu84JUCdDtMApe01WfCTlH2xScH8AO+wAr8tV1OagmpUwPrX
	 UmfFu5l1xntG2Jguhb8nUkV+LaZjbRAalX1nnOtUtrW+rNdixC29d1pYuKAV37TLdM/Y9
	 s5uvQI2ifHDNDM7noc5brEOv5beo08bLLQe7tk5H9dojsUyy4fEKNH2BgjlydF2Kesb7+
	 zY9uH7XH3nsnkvrF8sLhWZnx0aRBNsCeG+FeGFQvBPPZNfZkxXhvtMjzA1SZKQ6f7XrQB
	 L+MKxg++tjRnjdvxTLJ69Ph+n9rCdfHDSrJZggPkwzzeAaO5eLeFA0awhdiI9OMF02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pzLXOqIh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XdVai7UD;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDF6606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=pzLXOqIh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XdVai7UD
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 59D85EC0360
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:55:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 07:55:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648159; x=1796734559; bh=f5vVClOuUh
	9k0BlpWE0thdsOv+eo1tolmjWFiYbZkHw=; b=pzLXOqIhnbACSiPor3OwYPu3ol
	EDVcgm5069esUCuNvt+Uk/WXeRqWg2UVEjygEJDQEgrC2qBdlc/DAt5sThEh0zPH
	9w3rMrIbKZBUM6Rp90h8oVz0Yp/8990r55nrZVInbNeNMnlyDMXbCkpwvJt6tRiu
	LOv23KWV3w3dQIiRhRCtOBwBpqqiBVb752rMAzRTsgb1BjTnhQB03+gNlM2KsZRI
	FHOFeZtUCIbds/ncPQ/94I8GquPQAQ1a+ygQWVDkPRV0qdJwNUvq6P+lZGf7b7Fl
	EBdR3AO8WsavP4lboJdDknOlkMk08dvAWdu14ulz++rjU4aEbBV0apGVwPHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648159; x=1796734559; bh=f5vVClOuUh9k0BlpWE0thdsOv+eo1tolmjW
	FiYbZkHw=; b=XdVai7UDug5RNwN8MgGf7ZxL7fA3pngdmgDPAQebOmIwrlO15ue
	jFhSYy09mTeWLIjFOCLWvO2M3h4vs3EFRIxnjqJgA/mCrBausjULHywdyDDU8hlD
	F5gOlZNn87V64gz0ftlxKiYICcJ+044EZBnl0tNw9TK3MDFoBG/1wEhg+50IlLAy
	eKAKeFSZ9EMMyUsaIPpchmTyO4og94lMB58TdxJcZGUO4HEv1X6R1X6BEWD2l3og
	ibrl/c/IW7oGK9vDtdRxWuZ0+IZnT3EtmEDdZbU72T8oyqLtg+MucgF09r2k9VJV
	hOvMaW6Mx6Va0kN6acE1lxNyFGLrckZlt7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648159; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DiYTE54r3nnPfSlK485P0VYQR5BH83SnI+9vz5LlX20RGqD
	wBirPHlUzoSG3670cvBIdbtkx0BWBbgGTaULEh4vuW7zQBEfdeIt/O5TVfwkNNkb
	Na2WNdFTYm+uzXPYDwrlNaVC9uYt80FI3thipOopb5euYCuNpIL+oMjh7sc4GyCH
	sX9624y/BfG//VtsUQN1cXhtnFbXMvvrX6ZUw888uNjxIxju8mj3nVPHCWN/9TjX
	niRaUdiM1GHjizdaGlildnQ+Jve5qW6M/XSh9vf2EArVZIm4LJgBzz4ZG7915Qzq
	zRx6jU4tRIhktTH133EhnnWb2A+CM4TjH6fG2VA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UgRBp/EcaDoDkeBpsfjRzUALqUDiJFaVo0sW0oQDbDA=:qeCqo9QBgXtttzmR/TNpF4Bz6pKRxRgftYPQDxCWFXk=;
X-ME-Sender: <xms:36wWa2RWrbaVEJd85IcdopX0sbsER5sguj8C5uDLPneD-iDKKaCM_A>
    <xme:36wWa-Ckad52Erq4GY77P3WtndFw6d7RACIF-XMYzEBGQdiOAprYAL4x8mHFBrPJz
    9ssYk5pP2gyRToqULNhbE1CKjppnwlpKPRWCVzxa3_PEQITf7RKAV4>
X-ME-Received: <xmr:36wWa2FP4MYdPbc9alLjcYlN-KBr4Rq28saZSF7jiea6nEFb2TrZZw>
X-ME-Proxy-Cause: dmFkZTE21ceBn3U6Bd964Av9Pgg6e6tUkBHoVK53ECFuOt1x83jP315W7PBAr7ovajVzDM
    Uv1k3MSmT+m+Gk4WpfY6mhbm9G/VEWs2Ve84A7VmzdJ1PHVUh/Gjtij2g4gM9n5IbkMYvk
    Sns2Kt3XGyWZHnYtkrld7Y9Xmrm7CsK/u6qsICgp+cTuczuPSI3aMcyw26GljK2mQjMYp2
    DDBrc5uRYK77ToPJ6FY+U8N3NV6ONz7Vrkbci8/6LkZq/jgwBEnZSwRpDWXnXLX5yCsejU
    ddMkTp09Xsx+tWzYUG4dRuyabS6L075IFIJS61hJL2hhtYpvZj4utC/yrF5a5xQLuvozM0
    fVojTr5zzLsTJ/WoEVq8/91h1U+7SbFZy5jq5XBPaDfDkUcX8qZBQa9Y6SpXetTnI8IgUv
    UncEQRBdXeaQzIn4nLP8/yMp5VfSIwxYCEKsldOnddhhwp1SMkf8LDQnrDOsZ8BC3d2oPk
    JMzQoqkbGC+X0zGv/o9VmFejHjryXKF/MOXPrLuDE1q+HSGyBzVhpkUSdtJDtHROrVvTor
    VEnTFFNfhHQh01Du1t7FdofDyt+2exDTZfLcrZ+TZEycQ97F9DEiBe0pRopMEgAvWSs1jw
    F58Q0h0eVeWcShbByYFNkQel0RurG+RjIgHMRQl0+GrktO/0M6chKRA2mEGw
X-ME-Proxy: <xmx:36wWa4Bg7g5KL_X8aWrUJ6dUjXktpFMmy1C6-_JNyRQy818Sd2myUA>
    <xmx:36wWa-Xq5sPVvk9wb1uHHf8Br7EyL7rGfE3_YFrBzXvCp6uNdr_gMg>
    <xmx:36wWa0ohxVPaGOeUAZe5dAW768C8AojwqHyDHEsSNqGUd54WUeLiKg>
    <xmx:36wWayQE6hYexUAO5MpAK7vXVhQhzuBsd3z7w6bYkRK7ExCBitc3DQ>
    <xmx:36wWa086ncZW0mcWCFfir4zdqXIqkoZXPZTSI8nwxkdgPoMOwHH0SE-_>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:55:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c1b410ce (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:55:56 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:55:51 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 03/13] loose: add a flag to control whether we write
 mapped OIDs
Message-ID: <axas1zIdXfvuehx5@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-4-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-4-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:48AM +0200, Christian Couder wrote:
> diff --git a/loose.h b/loose.h
> index 6f0c8554ca..19d3be26a3 100644
> --- a/loose.h
> +++ b/loose.h
> @@ -3,6 +3,9 @@
>  
>  #include "khash.h"
>  
> +/* Should we write this object to disk? */
> +#define OBJ_MAP_WRITE            (1 << 6)

Nit: modern best practices are to use an enum for this kind of flags.
So:

        enum loose_object_map_add_flags {
                LOOSE_OBJECT_MAP_WRITE,
        };

> @@ -27,6 +30,7 @@ int source_loose_object_map_oid(struct odb_source_loose *loose,
>  				struct object_id *dest);
>  int source_add_loose_object_map(struct odb_source_loose *loose,
>  				const struct object_id *oid,
> -				const struct object_id *compat_oid);
> +				const struct object_id *compat_oid,
> +				int flags);

And this here would should be adjusted accordingly.

Patrick
