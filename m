Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410210;
	b=4Q/vZHgTQ01Nywx2ZsfC1YsYKOTm4Jcss5/zPfnOMxbk35yJ6RJCEEpJXna8zqAbr/Ke
	 b4/laRBnYahbAUVXIFUmLyk51InjNWzdyK+Jvz1w6IDJemAcIMA8Ns1Er3VeJO7J8JvFX
	 cccdCHEBK2j0lsBl58XzrguJXRbBZ+DlAldhH/QAYt7+j0g1xHafc/2tYgyYDp3TLBf1K
	 PoQPOi74dZq91zUH/x5gWdmT+VnYoUpqxH+pMCQFh4GKa7fJhOtIs8cY1h4yJKPWMFBpd
	 /sAWhQVzedQTsYL1StFHrBgMC8yHS4024olvh0pS4FBXWZiS6zk3ySLJYEd+Wb3vBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410210;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SoW+w5AscivhOWmYY+xt3/m9+CPUz9PxqfiTzFArbIo=;
	b=aXl+0UZZDHdvTVzXAKdePVo5Z4qRWlLq8cZVBzqjZwje7ulUta+DbFDVbCrdn7DPEGh+
	 ycaDnBZTEkvp6qNxLCUQ9zPD4ZY7ybxhRztkljBiDVnNtyhuoo5SjOZCTyxvs2h2HJJeX
	 OkbD2T9ZHEUrCKsxzWKp/9jMbVZotY8MACPmNYoNYhQFWyvXvl7Cy4f3BNEXH31jwa9h0
	 zUDL6ZdMuWHbi1+5rI7QdJ41jKeQoOlLv8hsc0QS5InBZ8BuPxtsMxjtEklrIfru8tUH0
	 K8s7kVAP3E2nmZC2ecFee06oy6UzHdYCWNt7pOXfSYfFKZY/u3GhHcrPCJaGSf6MlPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=qPkYqneB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sbG7JtFv;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41B3606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=qPkYqneB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sbG7JtFv
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id E71D8EC0179
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:36:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 16 Dec 2026 03:36:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797410208; x=1797496608; bh=SoW+w5Asci
	vhOWmYY+xt3/m9+CPUz9PxqfiTzFArbIo=; b=qPkYqneBVVmAwyAA4wUr7oY/RW
	d/Em7Yfx4ollE/BnnA3PhTSoeO3vcMB6PqEChLPccbNoJMHJ58WokUQRadf0B4d2
	MrmGU0k0OlXdZGfhAt54eEiOdrnGslBdz7Bz5lnh9qQmT9oXonW2hOYA5Om61S7a
	LAV0K2MJsIv5NvT/UlHgDcd9mt2fAF+U++u78BQC+bX5j+nATqK/iT88iVFKHXv8
	YcfuJIEXLCp3ArACcWbkH/CnVY1taJCKLnXxCursk/3mYFPRp3cs5EK9aGoHEKKV
	gq1wSfUZS7S7slvBaTK56pj8wYAGonlo/NGRT808U9Qaxd6thMyGOdZJ67Tw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797410208; x=1797496608; bh=SoW+w5AscivhOWmYY+xt3/m9+CPUz9Pxqfi
	TzFArbIo=; b=sbG7JtFvndULFMEUn2RlvWl3rOjQ5yg88SzsvxKQGEckk8ZLbMe
	cGBYAwM+mtZLw7e19drJQjqgVnFvDxbX4LPi8++Cb/h3NiH7HI9M15TgelSIHsxz
	ONAcgDY4DKgDxMqvjhm519qhqC7bjlh7DH8LpwgiFCqAU8twtEaG82FAjlH5/QW/
	HS8hAXyNWEL+G1fzN8rZ341ivBqGLTTb47tONysUyrT9eDI+90IYSzPPWrochN8E
	Cr/NgDIvWTSnbjDMbqXmV2OnY822rRtCc/+IbUE0QIR17n46g8hLk3DMy9tuiBOY
	+LqTXRQId0NOObmToTsPW2Jg19yKpkA3LNw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797410208; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EapwjkRGywl+kj8SzvRBua5Pf8Ripm8dr8a7+8j3cNKaGNG
	4ir1kEMe6Tp7aoBrDpaTR+6s76JZAPiLnKgtx/40Nu/ZbWFLJXFHoSIVbg4+A6g8
	I7L1xiqMXkvpUt1RHDVOQxxZNnkfvDzvfK7hkBUFK7bEhEx0JtorMZSl4MH5/K22
	e/dvhbBiOmn4a6NPejfp8glCASLHisDGB1W2pVfFY/LQGmXs9u33fBt8g27OA8cw
	296Yp/C8cwbM7ktTTuaWakwEcPQrDS2IDja7UGt1oLGUynYhRB0w+OkSA4C8+XTm
	q89dSi2ue0ZA3bt9/zyKSR4u4O1ggYdUONhI3QQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:l5iUQjXqTWgZGng3nustBWc4ZX4ptxpYbG/9l1YB4zw=:GFtKmwtg1ob7Q6R8rh/+N7gu9h5y9+w7WclDPcPJii4=;
X-ME-Sender: <xms:oE0ia_P8QusGcCLACmWwysowcCTx0AbezZuDiD6RAxNGGvv3EsoGRw>
    <xme:oE0iaxb9nfZ8jZaKlWZKp_mcsvRq_cpVsDUVr5JQZh1coj6cIwS7jYcSDaBPvTtz3
    go0omJZzbMgsajF-LcDzDLMkzpQZiTP1ipdu8hlhHprG39nIryN7g>
X-ME-Received: <xmr:oE0ia7qObIutKvM8eGN4BmcVHK2iSxYvhF_F-zOlwYjyBtXhV6cZyAAKTpPfWQpVbtbcqOQ>
X-ME-Proxy-Cause: dmFkZTEeQFER9yGIaNPkkGoCqW5oCuZBrWJRlfDWjyVpTKhjvsQowY0oH/oZj+Pd57pZEF
    4H1xTZEm5wzHvCTAN182arZJVLT3+dqAR9eidsq17R5dztWCE63D+KqKUhEZJ61Xzr8Mby
    rQRurcAdA+qYA122psIKPDsDNPLcD7T9ryTYUC1CozvUtvY+6SWk8U57yQBpkNWiLK6PvW
    lpOudJBQYozX3+IISuz/m7xeuppQ4WETS8FNp5Y0xVeQOmAsoW1cM7uUlT1onF3Dif/mfh
    AFcU0jmX9TmT1WxIaGx5V5Bl7St7LyLHyvt6qOQyHuH0RXbjQqwI7JC193xlFEFwy+3jPx
    js193fZmU4kvyd9EjcdzYdHzqY8K+vbS3VGF5YqJ1NrtNlErDEtyS8R58xlPy/w38WeOJx
    /LnzUu6SKrpBkJeYnJIyYc/5fFhTI5KNAhCqc39iEix0EUsKKZ56/Lq7GvmOn8wtpctifc
    Hnxe3Zf5GlzxlDg20CUvFh5CeJgV6JK0R5lD9GLGTM/AZmRam3oa97I34O2xKrb408xgin
    qxIYGaNwjhX54JdrAv5zM+sFq9ptOtAQUQ+zAr1I9nE84Eomx8bKTrNXr22RYYpxDYB2nz
    ljIpCmW0cWEVtDeCTiTJJ/5Bi5HPXD+pApyBlc+YGHXHYbDxQfYcyJ+FActw
X-ME-Proxy: <xmx:oE0ia9Zktq3dpaqekT7MWf47QGoW19IQtkKzXbfAtMVVMlBtKjjiCQ>
    <xmx:oE0ia7Su6sigAdmcO9aOnK__DpfvMV8iNs5t5rAATiM1zEqfUy36_Q>
    <xmx:oE0ia86bY5XBfNpQ61YgQAeH5QErVJGXTAEOape1SHM7OJvpQube8Q>
    <xmx:oE0ia4x0H83s9FMnIsTk4Z7RK1sHGzckl_tOBWx2EzpsKpoDGgIDgQ>
    <xmx:oE0ia3BnAFMh1k-SyY20g2BJ4S67C4YXTze4uW2YRyPOTxp05ZQQGHuG>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:36:47 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 4a69a2b8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:36:46 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:36:41 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Hesse <list@eworm.de>
Cc: Git Mailing List <git@vger.kernel.org>, Christian Hesse <mail@eworm.de>
Subject: Re: [PATCH 1/1] imap-send: update for openssl 4.x
Message-ID: <ayJNmZ6m67Vm9WVh@pks.im>
References: <20261215154057.157561-1-list@eworm.de>
 <ayIxVhJw0Emy2naH@pks.im>
 <20261216091737.619bbacd@leda.eworm.net>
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
In-Reply-To: <20261216091737.619bbacd@leda.eworm.net>

On Wed, Dec 16, 2026 at 09:17:37AM +0100, Christian Hesse wrote:
> Patrick Steinhardt <ps@pks.im> on Wed, 2026/12/16 07:36:
> > > diff --git a/imap-send.c b/imap-send.c
> > > index 392c6516d1..e771b2260c 100644
> > > --- a/imap-send.c
> > > +++ b/imap-send.c
> > > @@ -228,7 +228,7 @@ static int host_matches(const char *host, const
> > > ASN1_STRING *asn1_str) const char *pattern = (const char
> > > *)ASN1_STRING_get0_data(asn1_str); 
> > >  	/* embedded NUL characters may open a security hole */
> > > -	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
> > > +	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
> > >  	    return 0;
> > >  
> > >  	if (pattern[0] == '*' && pattern[1] == '.') {
> > >   
> > 
> > According to [3], the new function is only available starting with
> > OpenSSL 4.1, so this patch would break compatibility with older
> > versions.
> 
> Ups, I was sure the new function did exist for some time already... Turns out
> it did not, and I did not double-check, my bad.
> 
> How about adding something like this as compatibility code?
> 
> /* Introduced in OpenSSL 4.1.0 */
> #if OPENSSL_VERSION_NUMBER < 0x40100000
> #define ASN1_STRING_get_length (size_t)ASN1_STRING_length

Curious that the old function used to return an int. Anyway, should this
rather be:

#if OPENSSL_VERSION_NUMBER < 0x40100000
# define ASN1_STRING_get_length(x) ((size_t)ASN1_STRING_length((x)))
#endif

instead (also note the space before `define`)? The cast makes me
otherwise a bit uneasy, as it may also cast the function pointer itself
to `size_t` in case it was used without arguments. I know, that won't
ever happen, but it's easy enough to avoid.

> #endif
> 
> Where should it go?

We only have a single callsite of this function, so I'd just put it
right above `host_matches()`.

> > The other threads also replaced `SSLv23_method()` with `TLS_method()`
> > and `SSL_set1_host()` with `SSL_set1_dnsname()`. Is there any specific
> > reason why you chose just this one deprecated function? I'm fine with it
> > so that we can finally land _something_, as we can still fix the
> > remaining parts in subsequent patch series. But it made me wonder.
> 
> The one above was the only that popped up in warnings.
> 
> I agree that we should replace these calls as well, but looks like they are
> not officially deprecated in header files.

Okay. In that case let's just focus on `ASN1_STRING_length()` for now so
that we can finally merge something :)

Patrick
