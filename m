Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244907;
	b=yYpssO8o4xaEceQJKix5ZRDQbge0Lzl0q/eBwP8AYqiJGAVucY0Tbm6bfHF4okYAzrgE
	 uNRztV47+7RW7kjpvWpHGjUJ+cFoynG64v79/rScDtAw5C/1qs3hfN8i90OUBGdu0eE3F
	 oNtgCOT/PIgOzAM71Bjtsq7Bi5wh+VYjK/el56v+vUvIvdtZsRKjXpEkGLwkD+RDsEidL
	 BIl7266OP6MEpqYA25w2Gs/xQLhywQG4UjcCyVnF5512/uzZKYy93XvqVmQhag6C6opZH
	 cPNbiPt1HlNnVrlFBg9bLds0v8icRFEnBj5QC+sPG+41GaEILJB6hq/6DZKVzbS9yog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244907;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7nOaHwBQfYFrJsJXcObGKV3F0WtUIVbqjT6HJwhIjMM=;
	b=CKjsy9sZJPdAIOAlau6NxriYV6SemThlepM/lQKt7xeuS5lauVZcTvH3grGJkZDBUY1j
	 C7trWaquqLNAbKNHZG5bsbML1rupVSX3HwZ4F/zzVPQpbZflq8inpiEZbAj8YwJRKxR4h
	 X0unlyK5Y38MHXpBc2GaWb1dKRKJwQVojyEkoFNWXJhnTpJL4XpG3vyMfageMJWlPcRLT
	 UasvMTrs+hGuv1K4rXKRuAvc8pqfWuAJsEfffdo8x2j1ShJ1R6aBEAw5WERnjkhDlnkzH
	 A5WP0vUUX6FtHHZ8NUd/5XFdN+KCReDsC22jdNJTzQOqOCH6ANht8z1LxeyN7hef/tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IIdqOzJD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gW50HGoC;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF81C606A336
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF81C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IIdqOzJD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gW50HGoC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id EEF3D14001B3
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:41:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 05:41:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797244905; x=1797331305; bh=7nOaHwBQfY
	FrJsJXcObGKV3F0WtUIVbqjT6HJwhIjMM=; b=IIdqOzJDZ7IrWHgfwEbIrmTIuM
	71zWJWJijogqf+i/cWgjxCBEI9Qi4+Y4bZp+e86tgs6VZlDfHhXeBwx3mwcbzo/2
	Wqmho46MOpqJu5v3gOuedZfpn2bsyvv58QZhhh1pcETPYLKrcd9WdF0ThI0F+awy
	japXynyGf0/O4eNSunlsAwclakl0RtitM2/tL7qis2hZJ2KTHgZvmlWTPKSi6INh
	nHVVj8MT65OCtckUbYzMcnUob1tIXHmw5Wi0mlgRRfitf7yCxJgBQwKl8ejDrKGX
	ND/J+AL6DYeydyu4glK7pdomOJSyFnP71wgO9a/aBF4BaatWwD1o3BnCtDhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797244905; x=1797331305; bh=7nOaHwBQfYFrJsJXcObGKV3F0WtUIVbqjT6
	HJwhIjMM=; b=gW50HGoCk1xvjYzaCLqSOd8GICaBxnlyeW7Ano9Jar5mYH/yhH0
	8KXY593K5A0aaNRL9vSiVIUixwh5vaF79GPSgd42lSnsw9/1nAOeeS2wi1nqSlDg
	ZfjnuimW8I67mo8/FDJAUudB62h4DsNY4egTzpAcx/rlKk+ToX1spIti6aMcOdcw
	uBwNGA9MCkD0XxJTIvxhbMnaq6eGJIB+w081SoZn7zkgW6JM+i1vg4dQ0uugg3yZ
	vLdhv75OZHqmPVM9wg0O8rbasEJMW6VH0JHj8C1yfl3+l35bSXqqPeekjk3xflj5
	yLhJlBaaF1G3wa4OHQkoH2+qqG8/gqrqehA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797244905; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BrIDPdb2rS+XqeHSMXB8WHHHQHTUnhDjLaTg34kHNTGPQCK
	IJHGedNUQVQ4rif7rjURxN/BG+FzJekjIGvQ4AVVXvMtAO6+epUtL6+ae+6/gcb6
	IwQLJfyoN4GWzrCmxyIPRkfIHSwZzfmu+Y+n66QI9QmP7foddpvnWTAx2CMq6wCJ
	ISNc5uAXcJp45ys2uaVgJcBFwrmUq8CRTA0iQptaP6E7n+iUKzpfkjj48Ht2fgnI
	4yKCYC3HN5F1Okxe0J2akFbvkhk2cJ+P8ng/IdHENdnwPihBEXJOkdDqyc2oLq6i
	Lj0mjDiw6DUNUgyBZdCHv7IvIOY0h9PwYGa3Osw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:x9bQMitdj4Mjfv+IJ09besBq/fkUdHuKxQX2GTgIAW8=:M120rCOPdixg+JcJiDfI6q+4Giff5ttPvM4+WJlO3EY=;
X-ME-Sender: <xms:6ccfa_xhCv0P0x5r4L7WoRvym18UuWDyc7D_KKr3QooYluGmwUMe9Q>
    <xme:6ccfa9S_V8YXuCMHVViwxrJep0CbTW0nrGb04rO0GvKpxS07opGjoaPauE0WclGuQ
    NJyU5_zDrr004JeXm2cPx8H68ztrlnjgyhM2rP6aqTNzoFw1PCvDQI>
X-ME-Received: <xmr:6ccfa28bbi0khNMDUooNBCm05wT07iprcMM3bAnqfRR5ZZ5TC411Eg>
X-ME-Proxy-Cause: dmFkZTGYhgJ2YG4UHRYKwi7SWd7nm7/XbDfRo9RFRgVInyimIanE5ZGfg+cUnWbNA5O9fg
    OREMa8okjFFo7dfVML2GbtUjn1O3AnQlVuW+z6HgBFSkGG0Bwm+WgBV0xgqyD/zVc0uOAn
    vB6GAO23bUjR/HXjkYIz3VFUMjazR4MZn+MYJE4SVVx+pouFPmX1i0jssr0OE7ygwr/hLK
    65W+22jfCJF8ifU9j/rLELLOhb04Dfg73eTcN1Kx+gpug58YJf+8KM8seWDyafcLPmCLWY
    2za1in4WpZo3eZvRHuACUYmkohBwgmgp0xgEpDefhf/Y2qolPEYQkxK4/vIaJJuFM21ZQ/
    8EwY26pSQ2vS90caEEwHae212hius3sVf7FAY/3x4UxBidf/ftgFZtAiIlyfSY+UVixvdU
    Ct7p/7m+MLl3uFXZ/rbcj94rW+jCWDC54eoH8ujyKsveHz6LUOoxE0HAP//BEJ2a7iNttO
    ti6oYFH79/eGkjtmuoA7XgLC2ZW32NrNms+5fNd+HZubeS0ig2B9afDDVLIJFV/dFyXGc+
    jHFfkzEKLxOp0NFpI0TExLQrBoIVjTxxYCPMeNGxcrktWQjvtl1TLyQcF15oTRbUMIq9iz
    nUERZuqwY7Zsqyj1pCSotVleCgY5iui1JRRxssioMAM/VegERc2VIckItItQ
X-ME-Proxy: <xmx:6ccfa0qxtfjKFaMLaYBqpi7NbRdTsvzWaFPhugVu-1xlD42GXLotxw>
    <xmx:6ccfazl2o6jc-YyvM0yrzo6mqiINewt6-fgRmnRIacGjImXx0zBVgw>
    <xmx:6ccfa7J39LHMZdPMjWeeTNuoIHS1ejzghNtUtX4cXm65wR-uCdXPJQ>
    <xmx:6ccfa4yVTfifoyLfn2UvbYDqjcb2ONFp2nzU8JmL4IZ37dyblXTPyw>
    <xmx:6ccfazIehIZAd4rf3QzmnzZP0uf2bStRWhbkqK2ymIRpTVuj3zB5aa0g>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:41:45 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 03fc1572 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:41:44 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:41:40 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 5/8] builtin/objects: introduce command to unpack objects
Message-ID: <ax_H5DkJp6sYwRRt@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-5-155ec19bdbae@pks.im>
 <87mrqbrg1g.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87mrqbrg1g.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 04:30:19PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
> > index 32569627055..2795cb960c8 100644
> > --- a/Documentation/git-objects.adoc
> > +++ b/Documentation/git-objects.adoc
> > @@ -97,6 +109,28 @@ self-contained property.
> >  	contains exactly those objects that the given revisions resolve to.
> >  	Defaults to `--walk`.
> >  
> > +The following options are understood by the `unpack` subcommand:
> > +
> > +`--verify`::
> > +	Verify that the objects contained in the packfile are well-formed and
> > +	that all objects they refer to exist, either in the packfile itself or
> > +	in the object database. If any of the objects is found to be malformed
> > +	or refers to a missing object the command fails and none of the objects
> > +	are written. By default, objects are not verified.
> > +
> > +`-n`::
> > +`--dry-run`::
> > +	Check the packfile without making any of its objects available in the
> > +	object database. The packfile is processed in the same way as it would
> > +	be without this option, including any checks requested via `--verify`,
> > +	so the command fails in the same situations. The backend may
> > +	temporarily store the objects while processing the packfile.
> > +
> > +`--max-input-size=<size>`::
> > +	Fail if the packfile is larger than _<size>_ bytes. The size may be
> > +	given with a `k`, `m` or `g` suffix. A value of `0`, which is the
> > +	default, means that there is no limit.
> 
> In contrary to some other subcommands, this one doesn't have a
> `--progress` option. Is that on purpose?

Yes, mostly because the interfaces we have here don't support that yet.
I was a bit torn myself whether I should add another preparatory commit
to add such an option, but then decided against it to keep the patch
series focussed. We can still add it at a later point as needed.

Patrick
