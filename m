Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422641;
	b=323KxW+ugKr3g+Cdtva868fLwiP4oCuWFkr2FYiefm5ESPS7p9K1LuYS+cLlgPWsx3KY
	 rAy9llFw+69M1sCUw0tphRhyDTcJPpGoFFEmUQ2GoONq3GYjkHPbYjq9TSVhryUj0MDP8
	 DBc47AMZekaozO8oXgc+W8KeUuRxICYqIK0iFauhbDV98vfA0WjzxmELQ4H98BfSJRDUU
	 TCIzzqei0Tlltz4IgKd4H+l+66lCQmaMPJS1SPkBsliqWJb971YFXotB1PNpJLjqSUYCS
	 o0ukvSPNz6X+hnJV1IdO714AHdS6s9xmFlVvs5V2PKNBXnYfW7gCTPM8P0TlbH9HYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422641;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wduMbElz0MOqYyhEy3t8hmYyYAffqUdXllKbIM1ro1c=;
	b=pm1qZidE1m37pIYkU0LO82fRs0fjmpRjx3jujqUYNXgTQcgHXI6AI3g4KKJLkNZ/7z8D
	 5yWdipezJqg8up0l/STWl0ElErjTskdi4x3aZ69EjQJ9guVGD/hYrH63hht7mHn59VnQ4
	 PcaMbsBoQ1H2Mw1KiQ7jRiQbYabMUbWu6sc6l7CZSc1kliYWqQiptORcPZ9rKsuvL7sqU
	 WRCvJcFFZ1z7TVigDeHhNOEN3LAqB4URkk0DD03cmTJNbfWYLFQ8kG6Ya3haIXlilAz2d
	 x3f4QQBpUrSqv9NA8/jP0u16elb0+AQDRdDaF8e9jMNGDBVrv1CgzTPwipR/WRrO57g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=J35X9rmw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cwHHe1H2;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17DD606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 12:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=J35X9rmw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cwHHe1H2
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 0BCC51D0015F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:03:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 07:04:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797422639; x=1797509039; bh=wduMbElz0M
	OqYyhEy3t8hmYyYAffqUdXllKbIM1ro1c=; b=J35X9rmwmeH/izZdMo9tbzB+Mc
	FezjEV4tojw6QaZun5JZg574bAFslwu4mhofMZOfZEwsn11qB45WQIQMOiblGSf1
	A0LqLCuGJem7S4WLeA97BMPcU/eM92C2p8HedimrjajDm3Wgb4Tr0LNW3oDKUJDC
	v6pZVCLDG6Xe+0CJbktCxWqtOwDxm9zxWKZcVymVqA4Rjrs09+pfqA6Az1nZAhkg
	ThjCCDJGWPV4j1LwHuVUbwxOKNL2uh7uSg+s7zoa34tQ+PZoa/6ODa5m5xp0Psp/
	7ngQuU6zviO++C9lBBQ08/t9FbXqv4OLLpAlBupbP41204XfBcK1Bqanb3zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797422639; x=1797509039; bh=wduMbElz0MOqYyhEy3t8hmYyYAffqUdXllK
	bIM1ro1c=; b=cwHHe1H2dzo0gu/ZMWV8PEFfEkUEpnpoRvoMKEXsOequ3Xlzk2s
	IfNNvgfj48Y073eFyqwrbb+rEGDu/Gq44BZz7aEQr03S+iAcbrtQe6DeYVpcCEs1
	L8PBY5ocbwa4KloSXYd4+4slVpm6DEZgUvOc2RN1qB8yi4bx7dAK+/KiYYRjNSWO
	9OO+mEq+2o3qRQH/2+ArQA285TW2/LEu7QxDSmPKlx5ZnB+JullrJo6l//zBeNiR
	GLlSCt5XysZxdsyXWGvGaWp/reMrMoia2L4uJB9DbuunSLhAwcnfHxNbbuQT4NZj
	gaaJUJf8gaVTeZO/xXqa6fLeFpcui8141HQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797422639; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:V/2eWDNESys8Qs28w+YgQWKzCbOd9/nj2WLiFwrubcexZbj
	MEVLjUQdnFpPpJnyXVeveJl8hGKFP907PFHe+f6B+YjAhUGo0RA9eJL5Ip+HqznT
	ZXBW53Bfnf4/PrhJpglHazRhQ1POdzt1DXc+XxFhEJxIOMYcsX5GAMhxt84eZ0uc
	gVrPXqUI7FyabwtOH7qSQXybhSRHOYcFg1id8yPBL3sltfUoBYtjIBKxFXECDWNJ
	JneZWWGENkNSD2fY7YS+s4nPchJ41RWERitwnmHjxd8RHqeArYs3GCrNgEyypxlJ
	3MkmtCEdJaucdDcVxRNIhYp5QOX0jbIjG2CULUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0FzQ1plW18cZsjvIztJ4Zuv0RXrFHL0+RakwL7APfeo=:HV7h5YUWF2BBkriEiqSLme4CC2gGWY971O6QSWeqUhs=;
X-ME-Sender: <xms:L34ia5iG3g227rxMD7xNnrHWvK2Uk7DH_v3MhsWLMm9ltVkkKJRbIA>
    <xme:L34ia1fWnWqzJPqZc3NalnJHZaz_alWaAsEnsnzrdyk0ukiBFmD8SOF0JdhaGaRgw
    nyppqbBAZc0JTpdUcXU9iolZGbsTflcczhxmSSHGz63dJCZMBgPzeI>
X-ME-Received: <xmr:L34ia2d1eHJunjG0I7eRhdRGx1koIZxVM0-g79nztfTeoc50I63vDPE_bT220iyhScEjRLU>
X-ME-Proxy-Cause: dmFkZTEekTZiDLwVEoOort2JrRp3kjKxAa7uZjT8vi0PuU5l8VPN/ovs1NSRvCxW/Gf3Ne
    7X8mQ5nqD02PcqWrWpnBM+K9Xv4IdHwLYDhaWWrk6Pr3Dk7noldrmPW0knxjlWrDZMAJdM
    ieGBbQsWz5dI6jvdZLfGVKo3EqGyTmh18jk9Njtvq4o/uVOjn/rMR3J11789T/TOPCBwl4
    K7ZTRJTyILfvneZbwt8GWbX9nHM398XmoCsYq0g+ljs6ZNitPLyUp7ceweC4Bwl6cS0gIu
    yE8YCLmEb9hp4IdVMIwxEveKyEFIQ3WPCiaVAiLOLLv4r/iP1Ur0PUogjHRzEjGgA8vsdm
    X3/iYvxngG3dUOX/nVUjEoHjmezbkk/7tXi/0n67vNypM3Kq4Agq+uaXQU2v4vxRPdZere
    /SXsS2ZO2wccFjatpnXp0UYhn+rUmIb3DsTOX4bh33bZsUYuHCCnlxHosDAbrB0G+vmvWE
    1UD56Qtopc67bhBqobkw0ppaX9odSHopHZT/q5NEv+VF3/CyrsOu9S21F6WZlMX3jp0GUE
    rSN7SjAn2+dEuIdtiXMcVhaWwgdlrsI+sdwA3GJ2ZUHZ2mhLA+f+rtNN7tbgj4wsJ5yC7f
    frcWhJK2d+i1A4G53xH4fA/jAXbYWQl4oi85O3XuPl6XaxRWaN5zQhLUcIDg
X-ME-Proxy: <xmx:L34ia38Kg2zPey-MKjHWmA8EnrQZfjd7MnKrhjgyBu1qsDC4mw-bQw>
    <xmx:L34ia6kNryhuXQBgVB5E-2bZIBfr9uL1EdE-gIdheQn_UiZBZ1YKOw>
    <xmx:L34iax8oLMkEycr25mUgBb22Nnr3oS2I27IlNRlkx-seZvRLbttoYg>
    <xmx:L34iawn5P6BIUPvnLIUaZGWsk_f2SyqzsvUZX39TZv-O2fjhr40Z0w>
    <xmx:L34ia3m9_q58ZTrWYgiT3GKsQV_FNr_OBxdKSJDkF0iAC7WiUe0v_hUt>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 07:03:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ac991db9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 12:03:56 +0000 (UTC)
Date: Wed, 16 Dec 2026 13:03:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Hesse <list@eworm.de>
Cc: Git Mailing List <git@vger.kernel.org>, Christian Hesse <mail@eworm.de>
Subject: Re: [PATCH v2 1/1] imap-send: update for openssl 4.x
Message-ID: <ayJ-KK7QlCB8UYFg@pks.im>
References: <ayJNmZ6m67Vm9WVh@pks.im>
 <20261216114407.134036-1-list@eworm.de>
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
In-Reply-To: <20261216114407.134036-1-list@eworm.de>

On Wed, Dec 16, 2026 at 12:43:59PM +0100, Christian Hesse wrote:
> From: Christian Hesse <mail@eworm.de>
> 
> Replace deprecated function ASN1_STRING_length() with
> ASN1_STRING_get_length().
> 
> As the old one is gone already we add a define for compatibility.

The commit message could have been a tiny bit more detailed, but okay.

> diff --git a/imap-send.c b/imap-send.c
> index 392c6516d1..05623ca7bb 100644
> --- a/imap-send.c
> +++ b/imap-send.c
> @@ -223,12 +223,16 @@ static int ssl_socket_connect(struct imap_socket *sock UNUSED,
>  
>  #else
>  
> +#if OPENSSL_VERSION_NUMBER < 0x40100000
> +# define ASN1_STRING_get_length(x) ((size_t)ASN1_STRING_length((x)))
> +#endif

I noticed that elsewhere we use `#if (OPENSSL_VERSION_NUMBER < 0x40100000)`
with braces. I guess it would have been nice to follow that pattern for
the sake of consistency, but I don't think it's required in any way.

>  static int host_matches(const char *host, const ASN1_STRING *asn1_str)
>  {
>  	const char *pattern = (const char *)ASN1_STRING_get0_data(asn1_str);
>  
>  	/* embedded NUL characters may open a security hole */
> -	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
> +	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
>  	    return 0;
>  
>  	if (pattern[0] == '*' && pattern[1] == '.') {

The diff looks good to me. I don't necessarily think that the nits need
to be addressed, so from my perspective this is good enough.

Thanks!

Patrick
