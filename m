Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853033;
	b=gLkE/rFF6byB45l9pKbmz4iJ0Ku8oY0ap6cCA/K4BHcFz8ZQhaeU8+D8nKnUv3CSXE2I
	 u/qV4oNy/cygfEirL3PGWqsk6gAzgnjxZtCXaufotT/Hs64g9RqZjYKpUPQNXzkXjqK/5
	 9hTpgbmOEkWkGin1K1S4rveUBy/F0DVWr/9qRwdpQy329p4x3sdgFfyHooYIdebYq9muO
	 4C01uTBIMGCKBs8vYhpyPqrtK6OTz0vvlmfLrLF6qIm2F7uw7ICQOGZZTbEGimqwr6Ujs
	 0RbDEprfc4q1V5nRHtp2qS6hfolqmcviuNgM+RvkMhB4nyMAtlXJr8GSSlOlzHzwglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LHT88ZQLkjVjWbU+/YNilUJQ6O41PMLMEnffBkXdwxw=;
	b=VG3pyF5XpwXbgHB34Wp3NAbdQ0UTDKGgxTFHVNxs4np4DKZBHo4eSWDptEfNEvaZRABz
	 c/vSNmS+LtQDTSkC+d+MwDzM8sIwBgxVz2u/RQdUuZ3qir6ZGkF8yYaS4NJsRbEm+upcx
	 lJ3056GIRgdnMxrHMnQEc7mZKj1K+l2DVGnabd/uoJXMFCLzrB7KWGmB0d04GRhSEU8xT
	 RFKA6DeTpfH3yAaEKVAsiF/tGJS0TPtz2QTCIYXdbchgZHC99K8GweRS/7AVE9ed0iOy9
	 S11xA1vN+Rr3VhlSezaocWwvXYwiLRb7C20As/Nr8EaSx37LsYvlqFab+a2dN5iKJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="e/EGWQcQ";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vNd6qtNx;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22192606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=e/EGWQcQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vNd6qtNx
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id 747141D000F9
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:37:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 06:37:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797853032; x=1797939432; bh=LHT88ZQLkj
	VjWbU+/YNilUJQ6O41PMLMEnffBkXdwxw=; b=e/EGWQcQR/j2Wdui+z2LDqcfBZ
	PLaycsxVvc+SJ8yxj6mXO3QO5BlpnWyl0zTNpfJfvSUu0YHZuCrO0wsmKnyu7vUA
	1FCHBiI11kD9zKQ0wN9f28LVHfgyR9TcMSRQ6B0NWX8LJWaSOgGsLjUU6kxpCASU
	JjXXGsn63G9fU930zMf0BlMy/dP1BAMMyfr+52xVuGFJqWoQz7lf5jFbyy5zbTA6
	b/5e482HmdWlKuTHaxKOzsb0t2ySIsOekpqfZnMmk3lTQ7m+spqQWB6ICpgxo7ld
	PrmmDHdN5i1mnKp8t7yCVdv1SErKov6vJkF5bCl50HJXQOk3IoI1dNkUdgkw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797853032; x=1797939432; bh=LHT88ZQLkjVjWbU+/YNilUJQ6O41PMLMEnf
	fBkXdwxw=; b=vNd6qtNxhbLUHUc46LQJTBzLkEvrFmoN2ea59uKL73AGIXRs5qp
	jYnXz1OWg7BRnEpIGOuRWv21/qiiL978BWR1VHUzyZGhxBQI/ffoc3HZ+IXJmTmA
	8T6UpXZ68QnT6t6UQvo2xodvGrLnPYTXM+m5MZB5BvzU7T4z89uSlOk6BrAEsRpT
	omTSf2d+o2EwX/92Xy7tcuF7dJcZfxi2PNELe0++u+zyOUj4e7+ZWScdKk7e/qQp
	Iib1H82dYxV8VYzL+0zaeDxfhVI2m8vaijgvFaLTTUxeX4FZBBF6DaeX+untzb1M
	QSceBUkH+6dkd/nAQyimatBpMdVA+6C5B3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797853032; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TMLwqzZ9bK/ED3YwbKM6jHn/uXE7zS92wNdEGkAgEg5tu2X
	v7Y2pXpbZa0ivq5kwmN3+9zgYoRK/90Z3SPnNfsKi2IHEO18XSjCLbopPZU1LRVO
	pHAvvPhOCDrS2Mp9Rvf2wqHVgoqntzCxlpWNGwAuU9jaGIsFPKCV5Id4/E6xHGZv
	Hr+bU/mX10soP1O+HOXRlKBTvWDW+IQf5BeoGwwwughxv/ySd/oh0V3NSbh9k6SA
	ZXKOKD5wtKGrzzKrf8Ps7qF6unMfGTOcIkc08bZql/4C/DPKDIhimA5tMUEeXMsu
	1Bbr0Qm4yrc+3avnJdfdPdaUMyH61DEvLhyjPVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7cIDRFmQacmlFMH+c/t4qvfvgJv0REMm0uf8H2UWliA=:ogSEtac2CGZpT4MuNk9NJ9uKaVPPRI6V0G0VtycAldg=;
X-ME-Sender: <xms:aA8pazhu-Sgxx7enf9fUN3hAZ0bribaAbpAuJHnNaDlubeSGVxIlow>
    <xme:aA8pa3c1rGisXXJ88fuAH7lCcIdB0e0cZK2m8VNlnFy3WaWCtHgjdOU8_37UKBqdl
    GpR-UnyHPVE970z8LYvBA0-gpNjiJtGJfYhsznkZ-frrSKmRge2yxY>
X-ME-Received: <xmr:aA8pawe2jfkGp0iIWyj0mYGKMzII7vpjUZAlu33iUM_l5h7WeAkHag>
X-ME-Proxy-Cause: dmFkZTGzZkog6O7rDwrHUoHwQEMAWCZCUp61frgtEqH0gQwP/YawjGviAHCxjb6ErpDYKM
    +VW3XSHycgYbeW4J/K2CC5eiRH3oEJ1z8sgPzsctpsF+H+QFTg9VsM02xfFqwDzVlXKUp/
    2ym+3OzfJZ5AbjeYUWln++Ee1MpeYVb0v1NXSGuOP1ORWLe0Uh4T000AC7cT1csKHDVe6C
    hmn6XZujxF5az1hLZoC1axqiCpY3gemIpH2C5oFOn1RL7NFVAdcLkU0fzjq0mdywEybf5j
    Kq3i4UMhEfWif2pudFeR0wKi4ZnEWOSXJ/2L/JQ8icA0oHDCiCKsmcXhsLjGSSQ1ReLIs3
    diDFQFTpWGCIFAoEhCFIBhU7dHk9LissIlNnLG0b9fpFa500jmTZfD6Aucp566szzAA0lM
    Efh5YcBcA/eAU+7JlSJUvQGbWDUbJsW513P5j7DTOEEO5CTaL+q8Xx9YWT+1RKvhTh/4CG
    RUYPHTwEt1pQZP6H8iHgpAZ9C+vAkYkhQxJHEIsFEUBc7oatZ/uivjCH0BoTkt+xb9w06E
    iR28wPWLmA3oZAnp6olSYO8MJywfg7LC3puKG+pcIv/iwWy2p19mj2mMvue6N1zcCzd3Wn
    kSI0giMXbvOzYc0NNx+wEZ3BxryJADfX70X1cY7lxEUfNYyWqZoOP/w4+mRQ
X-ME-Proxy: <xmx:aA8pa59OH1yyQjSaMHe0q0SVMhoRuEu3DyLcog9caj2Lht91A-F-vA>
    <xmx:aA8pa0nP7CBzgtJbt_vMw690rrcg277Z36ccIUZ5odVKHAywbL2rAA>
    <xmx:aA8paz9Z7TaWK4T1CbLooUYT1q_6ZpYjv0__aFqK_Iiv-HJOcf025A>
    <xmx:aA8pa6mjJPcNwUe_jl4KLisenFipy5OsZUo7wUa20JipcZZ5W7s_HA>
    <xmx:aA8payHBmLpht4htMCUGKbIPjXkKbdJBU_c88F1sWGtvLwUccXmw1NaE>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:37:11 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ccb5fe9a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 11:37:10 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:37:07 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 3/9] odb: add ability to pack individual objects
Message-ID: <aykPYzFKyWs8Wp3w@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
 <20261215-pks-objects-builtin-v2-3-c5b31a759bc2@pks.im>
 <xmqq5wwpi1l9.fsf@gitster.g>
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
In-Reply-To: <xmqq5wwpi1l9.fsf@gitster.g>

On Sun, Dec 20, 2026 at 03:09:54AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/odb/source-files.c b/odb/source-files.c
> > index 8b1df3e559f..d0947a08e10 100644
> > --- a/odb/source-files.c
> > +++ b/odb/source-files.c
> > @@ -1124,6 +1124,18 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
> >  	struct child_process *cp;
> >  	FILE *in;
> >  
> > +	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
> > +		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
> > +			return error(_("cannot generate thin or shallow packs "
> > +				       "without an object walk"));
> > +		if (opts->haves.nr || opts->shallows.nr)
> > +			return error(_("cannot limit the packed objects "
> > +				       "without an object walk"));
> > +		if (opts->filter_spec)
> > +			return error(_("cannot filter objects "
> > +				       "without an object walk"));
> > +	}
> 
> Don't these flag invariant checks belong to odb_generate_pack() in odb.c
> instead of odb_source_files_generate_pack()?  Putting them at the
> generic ODB layer would keep future backends from having to duplicate
> the same validation, wouldn't it?

Yeah, that's a very good point indeed. Will adapt.

Patrick
