Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900180;
	b=5hxZiEyhqfmgkkTOcx2Jj3YZVtGceSsFZGze+uiW3ECWaJoKYyF7lQdcGG5JrdnLEjU9
	 fKw3ugBhot1d3sdM1uwGq4BdKOZDi51vWtHH+gPiHAOPNJjMfiCrZBk2A5TODB74rCcd7
	 GKz5a2F+mUfn/eVnSPxt5+krUsytKMzgk3yURyPJ0Rm9Yh63BZlM2IAFqNphI9dd75z4z
	 Kc8whN0wq0fjyHUOx57bJ3MZDHebuD7mmlcWIHTi45dWt4zzQ62g1gBIglh9SOA1/7/bV
	 iVYDZbMsP9aMjKawZ8NrwJZ1/qvjV6P56tJrznkrfZLrBYAM22jgtvW1gGrA5KkOf5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900180;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V0rlhJQ1vrgWDmGuWehlbJ4tsSadd2S9X6zo+pQieMw=;
	b=uakMTrI3klgIQLOyBiL4Tk4HroOetzxIS4TFdFr9eRdA6Gl0t8ct5ejK8+yygcd53inF
	 NhWp4zgbfiWZXHKsPAVFCmAKO6oYni0DIK7xqEs89WjYA+u9DGMImt5jRhia1WF75gxur
	 NUIQCRNethieVJq2XCKbEGitXnbFbMjNrMRoA5zH4eh6rOtaIt/PKkZk2UyhW803HAtUf
	 LIOAfHXJ1JvdjxWFb7iqBQuS8lY9Krj3WDWoarKRTesSDM0nPt98XiZWi3jr51hsO7T15
	 Ky/C/l1+FcSxNQLGnwV6ODblQib4trrTGbbWpdr3LsHTUfLqgJe6kf57fEjFiUG4JFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hQFbDaXs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zEnV9sAz;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBAD606A323
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBAD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hQFbDaXs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zEnV9sAz
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id ACAA3EC044B
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 05:56:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796900178; x=1796986578; bh=V0rlhJQ1vr
	gWDmGuWehlbJ4tsSadd2S9X6zo+pQieMw=; b=hQFbDaXsgFm+2updPQh7fUVKQ2
	NGynF7pCB074bsScQEGqLxdC5D2reALbR48P++II6Ow8wcGSHrHByYh2wsOzJCzK
	A3lbBpe/xokXDp70f6u8jvu0Z1IapsZiGMzkkepBdbq4NjZXwD8XpP8XZdLyWZYP
	ZDJ+ejkJouzxlgm0qnzDLJgTlNa7PNlhixL/VXxqJHvlD9RxgjD30fxl6H8xH2QY
	/nV0DjFJLqwaH03qdkR5PwFGDmkdJyBSHhJ6HwkaDIANKQXch/bQLCZCM94VlqF2
	rSbjjTXv52aAXZWyLckAED5L7W7+NpuzYEebAdJI29YmOhzi9nLFwCrBf9fw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796900178; x=1796986578; bh=V0rlhJQ1vrgWDmGuWehlbJ4tsSadd2S9X6z
	o+pQieMw=; b=zEnV9sAznRaQsY3Xvz4q2xZ5609ZM6+tc1/5M0itaWozkRaLL0J
	BQB03QIs5kormFrDPzK7D110z7I5LA74IUu8au50zxdb+ngDDJSiGq/XN/ga/35I
	LEXBA8KufJHBMBZakmRsk9ABFekqn4nZtDqrdqNAOuA5WJQ6FXid/sXMhAYE6FO8
	0FRZAbv1UJpLGK2FmmmFINTHBUwWy3G4cOsVAfJAIzZi6gj0LY4S6nHqBKPRg/bq
	INTKR5Q/GcFneIViMTagk9AT1e2OqhhIBHNSNgb0kgXXumoLSyjAITFQatpXeSzP
	UWaj6Vh6qTgJ7xRt6Wqcxj17x+A161vGufQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900178; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CzrnS/4Wc4FUcLiLtTYi2tz8NvZU9xmfMcxB3OJUu2f/k4J
	Pke8TJEQQx4BEW8i+w8JpLLdGQo33MFQjoSzJl9gmFFE18pTafCMmYFWB7URq8Dh
	zxL1i1dxeHtYrpMpqycy79NnacdgHDzjrfpXqa29Z98mfrJ9Kg24InR07CKVXaSm
	V5+OZSjZxsZ5D0O0c1Lp8fWOa6xtpxalK5oFn9+LN0LRCZQ00z3vwRl+6ctbTRJ3
	CyRK8ar6LMShkr8SR7UntVsFMhTsyOaId6CpgOLWAasD9UcFBw58xxgH/O+rjcsi
	n7Bh5Ra+/xRwcrAcgIVbzrfdU3pHSZWyyLCLg0g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:apqyyRk+eWI1U+vHE1MJ6y3R2dIcxaIhY6pH5K4rBKs=:bEqRy5D3OWZYItA9lZ/eg6A6ZxTaG6mr5Mq88lmwrqw=;
X-ME-Sender: <xms:UoUaa3Yid1qUZVamZv0Z1oY5N0SGM1Ac2Udtgo-elDtxa1Se067fGQ>
    <xme:UoUaa8ZPC38aAD5Mcv626XG0YVtv2xOYbLKBmAum-itIsFWsG8F05a1zVfjXjIxyP
    B8K6_QPdhhl-61QuYscu4SoPdZHK8ViGEkYOxsGs38z1b3OC7mtrjY>
X-ME-Received: <xmr:UoUaa3nRTbRHWolj8apiDhuZ4xUvKGo0lVgkUnnOjd0u-U4n4GQp7uZsghR01bSuoNNwMQ>
X-ME-Proxy-Cause: dmFkZTGV7rV/NAx9RpVccdu0Rn70pHOqQy7kfAjbZ0zCKgQhxFP4ACZgkvgfUJss5ptTrN
    8vFjWScID9ni+xcdIwvm/vJ/cfCCGID0Bzgdbkz4M37cZ+CfrVsU0vndnCgbU4QojZgX/M
    lZo+8NGf1WWpaFILfEE/+EyY6JUk3aH5NM3Xv2C8Qx1FYSo4/MnW8QSayT6g9rNpjSyCvX
    MgWE2Zqj+0wp2tiYqVCk7Ls6Pn0bNhYicjYVXMaedxwM3XcOHcRPcwwO4bERyao+UaUo22
    kdzcv/3bioOm43grpYwD6UirmfDrdTbKFlHfICRXTGdx/9zHLrXeSJS6knMgbaeciDf8H+
    g8m+760E8XtwffQBR6wGq7OU57rYuKPmPAe1D+UOXEC+7/PjtVNitRgk09Ifz4R5fkQysz
    bIkWztHV7GxDLZHvv19U/aYT/FPnWTjyFYYa6zhjccubKjKPMigCPT5YUsV0VQ/3s1F/8f
    JpjfqSg10KnLAGzhgm5BZVIw73wvT+qiGcKBVfzB6tE1O2gQ8o5IpPXaGbZcGEVPcB5SDv
    I2u4q93vDZw7OvIjriLg/MfQaFhqOXQJuMmO3tc9PxbBhRUGFh7V8f05KPXzCnWZ5O4wMw
    1LO5qmin8kh4AQXmYSRjb8qyXy8zBFxPV+h0v2oU0aGEv+xU9feZkX0ePT8Q
X-ME-Proxy: <xmx:UoUaa4wvu-Bzy27M7dex1MCysIqaffz6DKr3tObTTpL0vYRCP2K6Zw>
    <xmx:UoUaa1OEQQNz7SwpPt_4rYZGLuQuhvhDK2G__sX0OZm-vG4cfAr-NQ>
    <xmx:UoUaa8TU49NJF96jl42Nd_-OQN8b9XVhpE-UHCOeKJoPCq4pQNK7Fw>
    <xmx:UoUaazZibuFTnUlGU5xX5afpXEIvIkc1gACX5yGTtB83whKai8Te5A>
    <xmx:UoUaa_rofP_EKbgfIQpdPClqLxXjoNyFUQA8wSaGN5chqTE6X3MsamUW>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 29d2db9b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:14 +0000 (UTC)
Date: Thu, 10 Dec 2026 11:56:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/2] fetch-pack: respect fsck config for deferred checks
 with packfile URIs
Message-ID: <axqFSZzRra9Swd_7@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
 <20261209-pks-fetch-pack-honor-fsck-v1-2-9d88085ccf7a@pks.im>
 <axnNgQGJp3oE8VU2@denethor>
 <axpM3Siiq2LCxZU0@pks.im>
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
In-Reply-To: <axpM3Siiq2LCxZU0@pks.im>

On Thu, Dec 10, 2026 at 07:55:25AM +0100, Patrick Steinhardt wrote:
> On Wed, Dec 09, 2026 at 04:28:11PM -0600, Justin Tobler wrote:
> > On 26/12/09 10:59AM, Patrick Steinhardt wrote:
> > > diff --git a/fetch-pack.c b/fetch-pack.c
> > > index a91fafb85c7..993db850469 100644
> > > --- a/fetch-pack.c
> > > +++ b/fetch-pack.c
> > > @@ -1130,6 +1130,23 @@ static int cmp_ref_by_name(const void *a_, const void *b_)
> > >  	return strcmp(a->name, b->name);
> > >  }
> > >  
> > > +static void fetch_pack_init_fsck_options(struct fsck_options *options)
> > > +{
> > > +	fsck_options_init(options, the_repository,
> > > +			  FSCK_OPTIONS_MISSING_GITMODULES);
> > > +
> > > +	/*
> > > +	 * The message types are formatted so that they can be appended to
> > > +	 * "--strict" and "--fsck-objects" and thus have a leading "=" that we
> > > +	 * need to skip.
> > > +	 */
> > > +	if (fetch_pack_fsck_objects() && fsck_msg_types.len) {
> > > +		if (fsck_msg_types.buf[0] != '=')
> > > +			BUG("expected that fsck_msg_types starts with a '='");
> > > +		fsck_set_msg_types(options, fsck_msg_types.buf + 1);
> > > +	}
> > > +}
> > 
> > IMO, it feels a bit awkward here to parse `fsck_msg_types` into a
> > `struct fsck_options`. Part of me wonders if it would be better to have
> > `fetch_pack_fsck_config()` parse the configuration directly into a
> > `struct fsck_options` and the `fsck_msg_types` be set from that.
> > 
> > I'm not sure that would really be much better in practice though, so
> > this may be fine as-is.
> 
> Yeah, I fully agree with you. Fixing that is a bit more involved, but
> maybe that's worth it. I'll have a look.

So I'm seven commits into this refactoring by now, and I'm not really
sure I like the result to be honest. Ideally, we'd refactor the code so
that it's:

  - Not using global state all the time. This part is kind of trivial,
    even though it requires a bunch of moving stuff around.

  - Parses its state into `struct fsck_options`, and we then use that
    structure as source of truth.

The second thing is what I'm struggling with, because there simply is no
trivial way to turn a `struct fsck_options` into a string that can then
be passed to "--strict=" or "--fsck-objects=". If we only had to worry
about the message types it would be okay, because in that case we could
just iterate through all of the configured message types and append
their string representation to a buffer. But we also have to worry about
"largePathname" and "skiplist", so this is getting messy real fast.

So I'll not do that second step, but I'll include the patches that
de-globalize the state. In fact, this surfaced another bug where we
ignore "fetch.fsck." when unbundling packfile URIs. I'll also fix that
bug.

Of course, as ever so often, this quite significantly grows the scope of
this patch series. But I don't mind that much, I'm always happy to leave
the codebase in a better shape than I found it.

Patrick
