Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918854;
	b=g2H44go0Mtae6cLNGgyiuyXFefGce5u8wdcrDcEozgILp0s+3p7e/+rYQH5BkfVBS7JF
	 fzfoN9ZUobOsF2rniSN8h2+Ry+gEhi05lbFhpkGH0MIj8r+NJjRPP6rlAZEBmoHLx1l18
	 uFL1BPisE22G6mh4oL6hBLGxhYWWIXD3lJC6LuzisExCZx3EnpvUN2HkD1a2FExIf3bud
	 18jOMVraepa6jHZwM5V1F0dYjFWnf9Lo7qOCd9p2XLsPBx7dcFRnhnYBRX4wc9GQ4fOTE
	 d2feThIDT9mTA/slpo+3PO9nD44eE2fC3DD3eLCQX7LA+0FGyTm3GbZKHVhJ5xDyN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918854;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dFyff1msRH3+IkO+RjOHHrHhghtkkiyuLgu6pUsuFRc=;
	b=P3KyebJFxI3K4W2+4TkinIm2RIK+B34sobbHXY25Opn/BwlYHguXHOxvGaa8UGWrUaSA
	 ZFcSq3tAigz/Ha8y8sXhUcd/6uveHIxeKdhet5xe92puvfHQp1wdijt5C5Is6396ugGX8
	 u8JVv0x8bkgS1PVq5iVbErv4BaYZib5WYuFcB0+8qHHZJElc/uA6qZZJeGq6JaIZhe8Nv
	 pNwEajZ/R2xlsKfNSYFDx9N1iyCdKeYo2zfnxkJHoKsuCOQjZroaj0RJd5xiIPecTWa4T
	 FFq0oGO7VtXJ6NoJD/i+RrpoH/LtCXGRcA+Sho7a7esW/wGcF1D9qpnI5bxCG1lsdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XXUff3l9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3XY23Bqs;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31718606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31718606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XXUff3l9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3XY23Bqs
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 529F4EC02E6
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:07:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 11:07:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796918853; x=1797005253; bh=dFyff1msRH
	3+IkO+RjOHHrHhghtkkiyuLgu6pUsuFRc=; b=XXUff3l9qvXJaoEkBqwx5sPVwG
	/NWt6uqtvY2z7F8DZ+1CGnFtUWV0WnFhE32z5/rTr+pIwvMdixvCHMCt7h2rCLX5
	M+SI7VbBRu1QAJwCQmsvfCSYaJ6S+lTtAViZt1Wh+j6hT26qrAHKmqrV8Ae/ReLg
	dhiRdAyqfPp2P4qB3wSTx0T35CGRd2n/+K/SWeqdW2q+1UdOI6P0IyXvcvCGs1D4
	EteWCwm2nU8rjw8/g/AQh3Sjn+XVBpG7Mxl+x8lI1FH2ZeGXQBIT0ShxzmES9Nd/
	dzAWQSST8fWgR16mV5l06+9y8/UD3P3Vzs1wolsUlfKT7oXyZwXmKcUt4t4Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796918853; x=1797005253; bh=dFyff1msRH3+IkO+RjOHHrHhghtkkiyuLgu
	6pUsuFRc=; b=3XY23Bqs+FPlY6jYrja9OTD/LJiAJUcg361soiRoiydJQF+QA+V
	shbUGjkcfwaxmq0LMmJsMwizHLR7mqMg/2LbfoMOom2izZOBFKnUhmR5iby0J2aX
	e5GBAyBas1SIVAzriQNRp1UQsXPNBwfJF05v58AYjfb0FUkkci/2Ndhqpt6VSxRp
	kIw6Ul1vtJ3JxKLGbHgbOimH8ISys3mzHd8HpDSg8Jn6FGWCoodadR7V4Uodb30H
	Q+ePYwVjYkIsjbnU5ynKkTh64yfTxdLzuSW7ALXGr9ctBRkmqpEADf01XyxRIdl0
	2jG72IPeUciD3v6watLZw8UyxaRfrWrQ8hg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918853; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iOONmwn3VqjgDAp44m0ogqbOP50egGDUvYNB2b455p7U1JB
	YStGNKwXeEE1mcoobQqsJYvsSzZ4SnV4jGO2newgPdR0OeAJvcXkXzHPvI6rTtyV
	07TIao0FG1p4ZSONZP4Z+ANEMREKQKJ2LyJRax5me5bvrkp1a1mDgdjW5N6sHcuZ
	/BQ9s81vL7effuwCur+NUKstrhCfG1Glwc3Z6MjaBkXIM+wDcEvv/tXucTfWcS9Q
	+EhpL1Dej0xf4Q3AEDm6HwuUMFzmrYbqbY5iCsfsdcIKP0muzAPTA+LOw5+U654I
	ltLs5V1hOCQfE6ZO8X18mRVewbx6jD5oDeXkG9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dUxxYyUpCgEP4r2fwUZVsdh2WM/mSItg07AnLDaeFtE=:E9ZhWCmz7DHlrWnwDuBRv90PcJ9lOJpedf/yMzKPdFA=;
X-ME-Sender: <xms:Rc4aa-fSDXJzHXaNMG58TEAs5HMUKZ9uEgHQuYCOH7OKOyM8wU9f8w>
    <xme:Rc4aa_MWgR38m3P5Gx5EesJB-hFLgcvxoiKa8aAXTF5aA0MHbvamGE7FXY0VeiVc_
    C1iUpAtKewKdOXHKYq41f5tH_EIauc6KvUAFRQs_1ZgSSfJG-eUY2c>
X-ME-Received: <xmr:Rc4aa0glg9oFlWTauAAURYLr2C84X76CC_so9GwJ5E81zNASa6WueYypeZ3tatAo7T_SmA>
X-ME-Proxy-Cause: dmFkZTEoeZMUtVylldN80N/TBnGm9ufTuQrwFmwqveQAFO86nenoL7K1tu4Wc7kMg9dXGr
    oEtIa/Qd4lJ7TLna/vP4s2YIrf/ZKiTH8P6c+SXRyPrrdu2yS8swuDcYfukNZ+8tXg621U
    y0EiGWjhynUQ/OWg93pRyKFWR3tAJQgWgQf2D/uKJTfJPYTy0oikJaybYozAe+Xsp/sESi
    6TQHbOfbifH9j0AJd1p+x/If9jpQuXLQniRjuW6IFbCotNO+HMN+hV4Y+AljScFSo5DMtL
    ab8pc97otCuVPdRog/o97kr167dVNzveSN+i1dP7YZo+C1CDt6DkBjXDjvhMJ0gsGqo6KU
    Olfu21gRS8DXUy3rcSv2qVGufQzuBONkquahoy8U6jMlZnjdFP6bbgcXf+qKMZbKCiBlF5
    eiINIC2cy00ZJldwfzT+q5Hjh5Zg7dyesOROTJlzFwxA1JOjwh5W/0EJt2JEB5OA6/1Kjg
    vQYlksY51Pur3TvE4I3xjvtCDdkYjZFblhO7I93VcC4DJURH+Z8uCrV/QhF3I0i0CMlnjR
    XuKer0t6QCvzxqYNHk2thHWCBbFn5RVyKaFDSTFWNKEV3Oo+FtxVgVo1TQKmPQFiVLwy/k
    6dUKDKQPSF+jx6qOd/hFWEhFiO3cvVa4gBIN2Lu1Jt9D9elNNz7UKRjBs1fA
X-ME-Proxy: <xmx:Rc4aa62d1YS0HBLgyRvMZEnP4AimT_o_Jwt2ULyLsR1oTdebF0ID7w>
    <xmx:Rc4aa2jGWokWWKFsciTVVETMyJ5nww1D3L60EWiRAE4Fbd3iQU8lRw>
    <xmx:Rc4aayc4XnBwdo8dZx-2IdhI1A5hwMFyAr5TuP7hAmGQ6cUCKm7tTA>
    <xmx:Rc4aaxkGcJwJbz6g_pTjEQsocgykSNocLOE0RluZZQ4lc1aC_2woSA>
    <xmx:Rc4aa8iaiuEiW5S99BPoYy5_p0AeggBvbow7usEPGKm8Orb3NfhGuT-k>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:07:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b113a166 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:07:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:07:27 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 1/5] meson: require threads and Unix sockets for
 simple-ipc
Message-ID: <axrOMVKjN0yShb6f@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <fc7f943eb5aabb78e1074a94bf92406bf0972fa3.1796815302.git.gitter.spiros@gmail.com>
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
In-Reply-To: <fc7f943eb5aabb78e1074a94bf92406bf0972fa3.1796815302.git.gitter.spiros@gmail.com>

On Wed, Dec 09, 2026 at 12:25:50PM +0100, Elia Pinto wrote:
> Outside Windows, meson always defines SUPPORTS_SIMPLE_IPC and builds
> ipc-unix-socket.c, and on macOS it enables the fsmonitor without any
> check. On a system without Unix domain sockets the build then fails to
> link with "undefined reference to unix_stream_connect".
> 
> Simple IPC needs both threads and Unix domain sockets there, as the
> "ifndef NO_PTHREADS" block in the Makefile already says.

Which is this one:

        ifndef NO_PTHREADS
        ifndef NO_UNIX_SOCKETS
                BASIC_CFLAGS += -DSUPPORTS_SIMPLE_IPC
                LIB_OBJS += compat/simple-ipc/ipc-shared.o
                LIB_OBJS += compat/simple-ipc/ipc-unix-socket.o
        endif
        endif

So yeah, makes sense.

> diff --git a/meson.build b/meson.build
> index b5ac4403c8..5ca6bb30a4 100644
> --- a/meson.build
> +++ b/meson.build

The diff looks obviously correct to me.

Patrick
