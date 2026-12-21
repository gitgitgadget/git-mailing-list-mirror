Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842146;
	b=pEqvShyGcRYv9cd0EAQD8Pro+0ALNJByk30su66x/cF6lU/KrjPtZSeKJ0rq2p1g+hRU
	 BroGUz1k8wAWCFkvfImz97Jf4aod22ZOgDZj1gzzT4cZyNKSvtCxDteg0Fm9p/3UsqChP
	 qzd3EFbr2fyf8YiR48C5/d2QCXzrBfhYtP/vB+ElWR37hhWRzffVVkS6qJMnArQJPtbVU
	 ohaq0IF5llvasLLAXhxzLCmwifVv0a+RZjG9O0bypKge8kqLRHFcOmB8C50tGergml1xe
	 oN9LV3D0PXv/w8Ei6TmmZyfith7vHsgXS7V2iwaAp+DVwdYQfhnJhFMItO5GWMwNaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=o19kqcN5QGMyC52CnFBwX8qakPZP2zwVQ5P9vcA5LZk=;
	b=oVyQCCPbEng/K3W5GzSP1/KQCfGS/8zPuKC5o1trQtUcJE3aXLDq56sLTbWG70pdA/C6
	 eZFd1SPzlbDhlHVImHHlNlc+GU9G+U5R58LLJzbIdS+Q6Qv8ue5Zu7Y+/agDZVzh+dAgG
	 l5rUbe3HWPUFJtNDe33OcUNbuLO+iCC3mHk+DwT6XusYMdg4geUkDFoSrxeNa1fhr+Ft1
	 oP2LnO4639Vn/DKo5GinQDLVtUiwWGS88HlyXyP/TxSNNgofBhGW17C6xxG+YV6klIpTg
	 Z03NkVj3yPjCwfQwmPIyzmU7C4D4C89Bn227mUfsX607BbAImphV2udwVmymgtKEAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=C0Z6+T6J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0yxbcLK6;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23768606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23768606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=C0Z6+T6J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0yxbcLK6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 68DF87A0113
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:35:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 03:35:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797842145;
	 x=1797928545; bh=o19kqcN5QGMyC52CnFBwX8qakPZP2zwVQ5P9vcA5LZk=; b=
	C0Z6+T6Jd4GkXHZHmT1XOqjnZpEln6eYJmMF+0h0X2EDmnXEnM+Qmupr1pOwUX95
	V9mPib1XWoRUssUzX/mX6wqEKhMXjIvqKatx9gyKbD1BVmJVmA5A28YmiCrRF3M4
	pEuSTQDxglWHBv+P6d+E6XOZLj7+L75jb9dbnlX4bAB1bxBB3pift/WVStwh2djc
	qYHxGcde7EGuU46k3GsqnPk3wAjjCtiReZdFvjC+Zx+Ps+PqhPkt398kqu/DtwEw
	KHTgNy2ZsMpUGuzqx1fu+qR4/3K8fVZc7FQK1/FH5EmmobH0rFyQUgdw4U4CUCkb
	Wb41QBFjsG1+tONYGQ3K+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797842145; x=
	1797928545; bh=o19kqcN5QGMyC52CnFBwX8qakPZP2zwVQ5P9vcA5LZk=; b=0
	yxbcLK6ApARdegzs9cQ+cc8BkNglbNUJC3sfCe42ZSgLv/pqbz+AXaBITTNdAalC
	SqmmE9XZildkfSaSVYXs3W+k6S/uMjGlgTnm4jReHkwobrCzgJ7ulPBgQmGeEyDM
	OcH0unpfcAQCyP/DOq/cdR8GnEJ/uSF7HL1eRHxH7LvrHMO9i8y9a+m0xL8jhS9J
	SxBRvCTKkfMcQgifdEECtEn2Fr8/UYzdNJUT7vFHsycKuSp7BgfH5xeYPYmHk0uy
	42qEfgn0anX44pBOkG5T9/u+4VpoD/kaWzdEiR+zBliBYGM2se6ZsGnhh++7vuu/
	7iTXaFMmjSOrdM658PgLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797842145; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Hs8Ba3AFedLApXF+tDuY8Ht3pmksLbWG0STNihBxHY9mvPw
	5K9JNg7pf/OMXsuKh5/3lLZN27HYLTHyXS+EuiWj7ssQF8+6qPW+AV+1KOm+txPY
	Fjg4lipsU2K4Etoqii7yFjU+NIBLxJc/vJwvEQWg2mDENsUNCSm/ZoQeNsj/cLnv
	eDj5L4na1ihkHiUbY3Gq71anBwUt4lmg8YAfi71zoGlqV2rtzLHV8D0sk+QJkGgc
	PDPz/W3IUeq+tssF+VUmM/O3Ue2mSLzEcJ3OGY2+cHQL5OyDOlAMVPzOFf7hWQDM
	K/MwY1nHkXl+iGGbLtyP8pnOYOGtItIsHTkkx2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4Pl3TNZgnVu8x1Zc585cJXH50luP7nmaKZ0LFsfUerw=:PJbdF+WCxU1oJN9GnbxD3nwRdHxhpzMpCT2ciHOLn0U=;
X-ME-Sender: <xms:4eQoa7xyry0MO29wp81h1nw9paXtbd33eMWtfLHS8BSPyDF-gZ_0jQ>
    <xme:4eQoa5RhrLpPgKXtsyKC_vK1PuW6p9ZudKbKZLzSa180Cv1q9pfteWNNGkegbplkN
    r72L3TqkpiOOabvviaoEUIaSPSUnKdC-JFPXkaWmXdGyCMk5b-djw>
X-ME-Received: <xmr:4eQoay96ydv2x3ZITrG3NRyllz9f0PHOqU2G1l3YVH-PrqsX1pr8BA>
X-ME-Proxy-Cause: dmFkZTGSxoobONzRseXqrx5+zTX2JvGwBIMGDqlEcvkYU3pr1olNKtLxS7BWYnayVqzXoC
    2U+Fgp3mMIc/jgvY5vnlfbXSkxM8ImZ0Zo05Srczzzom7GnGXOYs470W6rzXCCdlPiJhUt
    Y1kdgNkLVv1lvu00+V7EJGt/rSXCvYIglSSAbmpBMRApFIMUWVJqwR6CH9TIiFbANCFtb9
    ZFU44gsWc8w+bBTV8iDLuFcrNJYSBRnWAb8ljmGLfZ3npk8u2PxlJjsUtKqI78n3/fD8BQ
    uw/wcTCORIdAEFXZqHmc/E02x4xpmS84VkdNvM5gILib6flEIBWvlnZ2nNmKiDGcOK2LfS
    ZZatb39mDRZxcZu4Aa2PYY6rhKkj9tNJAvLQnR9BbNYWjzq9AYjidh4ubEy4xPpZ/RNlNj
    naroWYtkAjKp6DxL8YFsykRs2TNklh8cz9NExDug5ttFIM12gjcYf9kGmvFhWtzjX8Npaf
    QbtW36OqPP4eyAVcMeeWnawrlykBkapODBbB4h3kIhVrf6b//Yde7prVphDnU4JWeZN32M
    0sHbGYc/QcbVGNzZKd5eIoqg9D7x9CwC8pIHpAu7CbsoNXzbskJIJTfdvUckd8TXAIztEh
    5E8XE+ZdqWGELa3L3Dntpw9jtYwEfAVBj8QJpA3CFQqcqTN+1vSArwXyN2XA
X-ME-Proxy: <xmx:4eQoawqJvSXS4a7gXdnApmaqSPP8CQjgKkjA4E1ELghqLfZBynOx9Q>
    <xmx:4eQoa_nS0EVs5t4Y4R13wgWs-CATbgoLckF9TwG4adnv5yOmRjBwKw>
    <xmx:4eQoa3J1mWChQ90mKPgNRVdqdysHeppifLAu7AHQhMdR6k_dZy5IFw>
    <xmx:4eQoa0wgiP1zE4axruOvO06llUQtqA0rnUBGAFYeUvQPkyygXiyizA>
    <xmx:4eQoa_KOwPDAYuFmMFcD2tjmgI_bolD8ljS7qhTDLSqblPEHYmyjs3WG>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:35:44 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e6238316 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 08:35:43 +0000 (UTC)
Date: Mon, 21 Dec 2026 09:35:39 +0100
From: Patrick Steinhardt <ps@pks.im>
To: =?utf-8?B?UmVuw6k=?= Scharfe <l.s.r@web.de>
Cc: Git List <git@vger.kernel.org>
Subject: Re: [PATCH] archive: separate --no-add-file and --no-add-virtual-file
Message-ID: <ayjk2y1uWQkp4zB8@pks.im>
References: <25761d5e-b8ac-404b-9c50-763595c17522@web.de>
 <ayP-UZy8JfErKHVb@pks.im>
 <3f607ebc-1097-487b-be8e-39e4833feeee@web.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3f607ebc-1097-487b-be8e-39e4833feeee@web.de>

On Sat, Dec 19, 2026 at 06:22:28PM +0100, René Scharfe wrote:
> On 12/17/26 4:22 PM, Patrick Steinhardt wrote:
> > On Sun, Nov 22, 2026 at 12:59:40PM +0100, René Scharfe wrote:
> >> The options --add-file and --add-virtual-file of git archive add
> >> different types of files.
> > 
> > Right. I had to look this up because the commit message didn't mention
> > it, but it seems like "--add-file=" adds an untracked file that exists
> > in the filesystem, whereas "--add-virtual-file=" adds a file at a
> > specific path with the provided string.
> > 
> >> They register them in the same string-list
> >> variable though.  Their negative forms clear the whole shared list,
> >> which is surprising.  Make them remove only the entries added by their
> >> respective positive form instead.
> > 
> > So the issue is that "git archive --add-virtual-file=foo:bar
> > --add-file=baz --no-add-file" would also clear "foo:bar"? That's indeed
> > not the most straight-forward behaviour.
> > 
> > Taking a step back though, isn't it already surprising that
> > "--no-add-file" and "--no-add-virtual-file" even work at all? That
> > behaviour certainly doesn't seem to be documented anywhere, so maybe a
> > simpler fix would be to disallow the negative form altogether?
> > > We do have a handful of tests exercising the current behaviour, but that
> > may not be good enough of a reason by itself.
> 
> Taking away the negative forms would be very simple indeed.  Most long
> options of builtins have a negative form, though, documented in their
> usage:
> 
>    $ for cmd in $(git --list-cmds=builtins); do git $cmd -h 2>&1; done |
>      awk '
>         /^    (-., )?--/ {long++}
>         /^    (-., )?--(no-|\[no-])/ {negative++}
>         END {print negative / long}'
>      0.745321
> 
> Are the negative forms of these particular options useful?  People who
> don't want to add files could simply remove --add-file from their
> command instead of appending --no-add-file.  It would be harder for
> aliases, but who'd build an alias of git archive that includes a
> boilerplate file which the person then sometimes wants to omit?

Yeah, my guess is that nobody ever used this.

> Still, I'd rather keep the negative forms for broader consistency and
> to keep supporting admittedly odd and probably unreal use cases.

If we had to add a ton of complexity to support this use case I'd have a
different opinion. But that's not really the case, so this is fine with
me.

> >> diff --git a/string-list.h b/string-list.h
> >> index b86ee7c099..b08282b78f 100644
> >> --- a/string-list.h
> >> +++ b/string-list.h
> >> @@ -134,6 +134,16 @@ typedef void (*string_list_clear_func_t)(void *p, const char *str);
> >>  /** Call a custom clear function on each util pointer */
> >>  void string_list_clear_func(struct string_list *list, string_list_clear_func_t clearfunc);
> >>  
> >> +/**
> >> + * Apply `want` to each item in `list`, retaining only the ones for which
> >> + * the function returns true.  Call `clearfunc` on the util members of
> >> + * any items that have to be deleted.  Preserve the order of the items
> >> + * that are retained.
> >> + */
> >> +void filter_string_list_func(struct string_list *list,
> >> +			     string_list_clear_func_t clearfunc,
> >> +			     string_list_each_func_t want, void *cb_data);
> >> +
> > 
> > Given our naming best practices, this should probably be called
> > `string_list_filter_func()` instead. I know that the other function that
> > doesn't take a function is misnamed, too. But I think we should not make
> > the situation worse.
> OK.  Then filter_string_list() should be renamed as well.

That would indeed be a welcome change on top of what you already have.

Thanks!

Patrick
