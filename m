Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977301;
	b=wPgBDIIJXz/UMd4JWsPE3PatqCCWXWZZyEGZUtO/5PT7HykdUFLkVlJqKHVHjh7EaJYp
	 +dztKB8zIYHhmS8Q210kHWsfMtPTVEXQHdFzqqwPao6MEguGh4GMIG8G+YlBIDUkJljED
	 CYJ0qh9U0D3mwNkvNGvECsKR0/THp63xWlTmHRN8bwSfwVJd4Ys+Dyx03HYdpSqDgOLsr
	 Je0B/u4XrMD3sy+0lPJXota5TT8aOM+2F/e33kOEcHm/mg9PSFnR1Pm+dyQ4nbh1x/bI/
	 RZHmk6gSesA1YRl8h9BEVxYMUAV+Q9gCTjjlvJJsoLDXMux/Rkap5Q5c6DEiT9bAgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977301;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KhDubOG4cgLVDrCcYacnJEaGhl4CmReru3tM7evuATs=;
	b=VnvJFluaaL0tWVLCBw8niu04fyt2HXkGthdFzHrDu53I3Ec6KBkJ4CKGCksRNAUtDPkO
	 DATPabTAALz8cPwKxZcpKsPMHt40nhMPhRlk3iRLfV9ktAQD1bcJJ+UB0EoDyPSFMJn/b
	 FXb/+6pOG+/Rxy1vCKa9Ybqubb8csHxvSfl8kGVj4mDRV9IYQJRizHZWwytJDo8c2smVL
	 UnkFv5Y9z0JQ4BAeB4pr9Sn4stIV6NhIoXWjdBavW+oMY2w36r+F/X/cEPksV7YvFXZmB
	 i8kMPGHxFTaCkLEXkg9Q1qTepiV1XjeRZL8vXuyIi8KjVqE2X+RmX2lRuGrVt9RIIxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n8+H+n79;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WjRbCsrq;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9005F606A33B
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9005F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n8+H+n79;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WjRbCsrq
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 25F91EC011A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:21:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 03:21:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796977295; x=1797063695; bh=KhDubOG4cg
	LVDrCcYacnJEaGhl4CmReru3tM7evuATs=; b=n8+H+n79noK0MkObvtBNkLqDye
	LYo6pE1qL2Es9sUJRoRNudPBliH3JXUYOiVOQvddSDCwig/fmERuKA3nEmpHoo4d
	N7YtmAMZqwtGrX/fqxPGnwQPz/7A8QZlBDbUkVFFcid2y2pnTkpxsW5T57lM2Wl0
	bk5eFspE8tllkoMi8yLo87EdTHw6iM1pidMaNqvp5siFmRoUygrl/e7md/Ps7uNe
	UD/tGz7Uoek0Bf+dzeJS0D+dUfou4bDvIJe3fk7y3dge+8PxVd2tzmSe2lbibw72
	NN7M1Di0Ds14ESXDXGuuqy3Fv9Jp7AlihEA4eVOClnX/j0129mkeZvJwwgzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796977295; x=1797063695; bh=KhDubOG4cgLVDrCcYacnJEaGhl4CmReru3t
	M7evuATs=; b=WjRbCsrqIRcdbTPUSrYPTQ0W1jgE4A3v8dsBW4hR/+M8H8Ky2U/
	vCBY9LbNhGRXFvWwrybVLQOQN8PcUq/Rl9kbjOc7us0+Irb7Egx4KWF/Di9H6lzT
	1UfkniKkx9MtZ4q8saPBY8FzGsvUQ72A1+sKADb5hSvi/2mpyfU6aTNjPn+NppT3
	9ZHlkWtigvR6kjtS9UcYB8R4cmdbvVgZ9UrQI73Qe9ZjlQ7UEdQHLH9zdH16qkM7
	Zpvln5fW4EgxCmRpscpsg5lnjJNuj/grG41yr3LsWDcGELH0st43eO2gYHPC27fe
	h/+utX3LcDzK3kcozKHwHEREZ9O5jcXABXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796977295; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XGU2Uyg2D/a37qEd7OTALvivp3lFubcN4HYJ3wmdFiZq3OD
	wrR4Y0Fm8nRwWE6Z5RyIt8EHPSMpeZa+6FSzpxm4SbnfgLTYAlZgKCOi1x8qwLp/
	mMegeq4/egnARL81dzGBvcEc/Fc8HaOd/y8aKkanA/nWGcWY/9aimIAeIb4kdD1w
	ixy3QcDOPA/JBdrqoG5SyuPnL1Ki6+202fa/+AY5Ctblir3Q8wQLUh0/fCdXI0iZ
	50EqUzY3MR6V7ULbU3WyeGfeh+NoXlqF5wNhAu3t04G1Sq3kwVP2to2071eoWSS/
	pboLUnbo3Wz6lnNRmpUmD4RlZt6nRlaOPMZZfCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Iek58s+AezVMYdDEhaxP/U41f/alPYKtEMRCCHgiozI=:gWyY/4FiCAyUlaynLyUg7m/GCeOkGpk+HWgI0Ib4w8E=;
X-ME-Sender: <xms:jrIba1LUrIMDamNodAOzS6L9r8c4aVyC6Vdvj1mc7cemCUq7mgdXnw>
    <xme:jrIba4LTHpJKXQlMeSsbeFYegjGafazcHF_yUpAGp3KPsRSCUug2LSao2EWnZfKNN
    FFAI16uEw4wZHCFhOW18M4XIQwV_eIGWTdWwhL8Yiyja4ORdWJygRE>
X-ME-Received: <xmr:jrIbayvo6A7rQ1fMzcTMaKHakkWKyJ7jYwKw9yK3R0rGpZBOdz8Ijg>
X-ME-Proxy-Cause: dmFkZTEIwcvitopjnxLWQOB5rItgaKizWlv6EQpHXH/1O/wxrVK4+6G86yz6kNjMWTgJ6e
    gALs5YpTTSWmM+98kTDOu/0HMTduvKzGz921iXrb37+7DgLKMu4rpv8ed1ZZymJlu8B2ee
    BMT95jT0ZsWIWMQ1FtLSMFP0Fd43KYsIQVrdzpLU1tDdhNGGhYFg6JZyQOTqr1MrdAxb9s
    8ca9BExGoyQd8AcfnRmiQBX77qWomvcp5/aYmejZUVNyODiI8cgWOFzTwOkFgl0tuUSHxS
    qDXYuzwuSsXy04eoAR+FJsm9PGKBw7WCWk7V9hTy2MYEu1Gj0CScfWzvMtyVk14v+5LDkK
    Q3R79w2cxcGqU3Mq0McPN7pfyB8Jg6sA1xw+h86CEBWTSrGheRTUkNVRoB7+hT+2dmGCfG
    K7Do7QxZC7Sh20Msh/tLmW59NiPsD14CYpontQn5n+bVQEaexmOlj0Vy/aIWM4kfpC+Mlx
    7YHAL0PxLf6zCg6teXfwbJVnQmZZzOfnwIQNwdD99ukcay0algkxV5NgMJ1/AABd/X3xSL
    IcqQ5qdeBddfKC0VsVSIKglIGr1wQm1n0ggNTCBf1WwKu6MhZ1qFX7f4S5Yo1pL9zGc9QS
    qfyhA5RAd3zSZhJTuO1yXGe2Ci9MJfpq6cjmDTgcQcZGAcYcAubkbFNK3Pcw
X-ME-Proxy: <xmx:jrIba1SKhcTNDCevhO0KMqi2AaWsQbOB_LiSXpwpwDvWTxWFpcXN5g>
    <xmx:jrIba4OT1LGFL0K3bCbn6GQNRYulaxLbAk9_eMND4pizKUzHpvOWgA>
    <xmx:jrIba6bOZJnJgaKsofaRmkh59P7GTmh-6z6oGRnIz21-G0OmBs8ABg>
    <xmx:jrIbayw0iN5gCGif1DPlNC9sz8AYDa3OxrPl9Yr02OMewlHRp39K7w>
    <xmx:j7Iba4cZpo_blbBKqbFhoEwwCoy2XOP4rie8aRJsj7hgVl95zpUE4Dvb>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 03:21:33 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e6cf9737 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 08:21:32 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:21:26 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 1/2] setup: follow last value of "feature.experimental"
Message-ID: <axuyhiYaj_zTlHCe@pks.im>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
 <20261207-toon-init-experimental-sha256-v3-1-7be0a386bf91@iotcl.com>
 <axazhbtWHAzsWvKC@pks.im>
 <878q1ws50t.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <878q1ws50t.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 07:30:42AM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > On Mon, Dec 07, 2026 at 11:35:55AM +0100, Toon Claes wrote:
> >> diff --git a/setup.c b/setup.c
> >> index b4862369bc..1e33ffcc00 100644
> >> --- a/setup.c
> >> +++ b/setup.c
> >> @@ -2889,6 +2884,16 @@ static void repository_format_configure(struct repository_format *repo_fmt,
> >>  
> >>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
> >>  
> >> +	/*
> >> +	 * Enable the reftable format when "feature.experimental" is enabled.
> >> +	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> >> +	 * This is only applied after all config has been read, so that the
> >> +	 * last value of "feature.experimental" wins.
> >> +	 */
> >> +	if (cfg.experimental &&
> >> +	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> >> +		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> >> +
> >>  	/*
> >>  	 * If the user specified a hash algorithm on the command line, then use
> >>  	 * that.  Otherwise, if the repository exists, use that algorithm; if
> >
> > Hmm. This raises an interesting question, given the following ordering:
> >
> >   [init]
> >   defaultRefStorageFormat = files
> >   [feature]
> >   experimental = true
> >
> > Do we expect "feature.experimental" to override
> > "init.defaultRefStorageFormat"?
> 
> No, setting "init.defaultRefStorageFormat" directly has higher
> precedence than "feature.experimental".
> 
> > If it was the other way round we would
> > obviously expect that the default ref storage format is "files" now, but
> > as config keys are usually order-dependent it's not that obvious here.
> 
> Personally I never considered the gitconfig to be order-dependent. I
> guess in many cases there aren't many settings that affect the same
> thing.
> 
> But we have for example `fetch.fsckObjects` and `transfer.fsckObjects`.
> Here also the `fetch.*` has higher precendence then `transfer.*`

It sometimes is.

> > In the end I think that it would only cause more confusion if we were to
> > treat this setting as order-dependent.
> 
> Agreed. But I don't think I was doing that?

No, you didn't, but I was asking whether you should. Not that I think
the answer should be "yes", I just think it's worth documenting this and
maybe add a test for it explicitly because it feels like a part that can
break very easily.

Patrick
