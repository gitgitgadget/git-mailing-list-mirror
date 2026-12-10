Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885736;
	b=cJkz3P2tsDajd8uDgOBvjfEChzPwmZMCAKeIQji+y+tEgE+zD6jUEYRfdA/N7RPdoBC4
	 SDERElhj6ud86SpgziPAjaZSlRwPhaIn8sE1AVCv5g5orBQHv3wsENmd11YrpZpAc0lOT
	 Yv5bQtPgNq5tqSxgoV5gd3H9Yg8MmMw3vSJEUTQDsCRoPKpUh7BlCewGocSLgHTVEDu3n
	 C+Kut70vWTvqywSBN872QCQ7S6+hI2L3TN5ltkGtdQEVtBFJ6oERNa6D0bJ1t+ckW6Rp/
	 CD2mvPnJGfaoXtOUagt9AEZVgvtB5rzmHVDhRoOlxGL6wTGZafkBV5m11sUpS3w/jkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=76wldKz8EqNcWsAFSybmMzj88SxL/OHVjm/IEqjnfqQ=;
	b=DYUp0d1omOm2r9rrepLA9IPr3Lx2TlFexAosYMRPe38Bl/zaFGu8WbDW7H9PQlKEfH+o
	 ONqlLq4QJRumx/oiCRjk4769d492yS8KVVB79sL4D1HknQ4NzbVeHagqa4Ld3pP/YIBY3
	 KTL2om8Utr3fP8ZVnBoEpS5bxGpxura4iTxB9NVSYXpSqDpiF9ZHcQdAEjoU9FgRHjkxC
	 GqljQsywD6lhEmlb+5KoPcinF8GRb/zIlPsuVWTNlBFJtDPT9H9QmrxJ1chOo8tHgRvxw
	 S6LokcJ4Tcy986Q15EowhWJKCtom5K6LwpmWnlIWWthsI6WXUrS1IQv78ZyQIL5NrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CDcODvMW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zDazUaeX;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB801606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB801606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CDcODvMW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zDazUaeX
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D27A714000FC
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:55:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 01:55:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796885734; x=1796972134; bh=76wldKz8Eq
	NcWsAFSybmMzj88SxL/OHVjm/IEqjnfqQ=; b=CDcODvMWtwYbGyGrN3MANhuJlV
	tAkTnqSPH6pYqlsGpnyYz8rfiY8nSTk/ns36o46o7k1rK2AMF8cUBPtly8SFwtHx
	YZMZeyZ9c0hJVc78OYGERkpi/O6Sc3V0ClUbsAH3sAT9kxUUi/3M2/DQAdmqoeLH
	gji+M8+diKkXw6Jzjc1nOnV3Qm1vl+WB8wA31W6nZHuoF+aSHOP3uyBFtMJd6xkB
	YO9wkNPvesTnPS5hxpi4c4HRWY7P9j6mpeyVJskdt72BE7rgM4yxueCOeyfAtiY8
	IXKuvKVPm9l0fgiagtliS54vl8lxBn3KfJtSAuRngWK52W5uzbm1yi5m/HmA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796885734; x=1796972134; bh=76wldKz8EqNcWsAFSybmMzj88SxL/OHVjm/
	IEqjnfqQ=; b=zDazUaeXmNiWBgIO8SSx4Va4UxFKl9l+5SY3DbPWUrxfmZ5QULt
	953c0RijGwPnEUWEd3OMplRY54b5eES5OtlYbM1nY00Qk9RgZaNakkL8oOudWZOo
	/C3YD+RuulugkJTbR6yNJ/eXTq5Gta40txnMaYpf3DtHiMM/U+q3CwS3f3rLm1gN
	sUIzLMzp1N//bDijM22Ic2yEHGbnaaQo6VFBg+p29xX6UNU5RJRWPexe0UxOZ9C2
	CTdx2WBC8YR0PI1xwOhbkGnu4eruqtpsR7D1Fv2nLvX7itsuptbCpMU1+FYsUoue
	kthOm2cqKqGEswTkDp7imwM0pMCIv0vpFnA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796885734; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VWNJt9ANndgTBLwz/z3QGMosFzOrc6GywoMa6KJ1AHsqd9C
	HCrW+lE5kClU4g7y4eceBAkk0TSUkd3v6cNzYIRLmJ8orGXE1KPBrxxcGZ7gOgxA
	oo16b+y0MoZWzQwyD/YCrZbFJldbTEIAI9NP6uE7zGLBvUav2LbGF+F75gHfgy5m
	rve5rPudnVq4/fxEodU/QybJYgKWkrZG1vTStgIweMQjRrCRFyjepJCV3DGkAWrI
	hlc7Dh0Wg4PDbvLyO7915i+arbp3NzqP24hZYthEkntrB18AX5PMBswaDjcYBYkM
	TAKwAkbyQjLkxx3iELef824YYVDyhIZHe5gXPfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mFIaFK0P9jL2EDi6kA3ER5wiWbQJ+KwMY3+rnJASRKs=:o+kYTHyhn4qI1xAaePgvNjtqKdeEnlKRU+Bdb/KEt2g=;
X-ME-Sender: <xms:5kwaa-1SM8mHeP-AcTf-DcCPnzIKetqrgHw4r_ePldQZv_J4H-s-GQ>
    <xme:5kwaa3HcapgIv5wAwq8j3aBM8ko7awRJJvyplNdwWDGAB5KTc-_Q9zlMkfbWI_0Ix
    oIbVLBpOzoGlbS7kaeDX7_svIeWrh4k6KER222ln6rUbL-AoUPFLg>
X-ME-Received: <xmr:5kwaa0hYAlJwVGleqfmksb4mFrAmVkrr7GiQalC1K8BkO9Mn6QyL_kb3W36XodGXG-TY8g>
X-ME-Proxy-Cause: dmFkZTFsG99OcOpssgWQsN2E2LyMCU/GH2AIJP5WhNT083Oy0TVJo5AV5C5bmllaWjsIbU
    rYRVnQQv1qp+VsyfsuRny5plxZuOSspu4ofcc5d1zJAXnjdxBcQ2VicqCbUqnlcNxV+lvI
    ErtsL3+rAvZMqQwZVkyeC/f9t+uP8p8mOsmKjYmYxSl7UmpgSNhFAjrS2g8QZ27fTjGK1b
    CySnrcxo6EHyQirvoWHgPDzvXGHMENWdG5PFj7QOjfagN+k81pukKFC7y7VLl6ljEmNWX/
    qf+z08WnKAyb2NhlWn29aEKce0Glru2hKTiKS659VtmDYvgIT3OSVpWghw+w7vyWPnTaF4
    ETVacihzKKRn+zPu/MZ/dRsSEFtp9BEeVHKIVZPHHtnGLIz0mlkOxxqNFT1hr8R6IhueLN
    0O4WsLLbCECJgsB5fVM4IXggd2xV2HqvyHxz3VdDRc3GkQuAP6rr5ea7APCSvjc9QA10h9
    N7l0sljeaz0GR4Hs2UW3aBkPheoKU/ICPB/1y0fNIrOlA8j+n4TyDNtpPCW7D6mBeK2m0K
    gGCW6517lDYGFZAu2Wux9BT0Xnx/ffLCldD6220DJD+dc4baHKCVNmsFbE0mWlSQ2HmgOA
    6V6qB9R5XUvutmRGS8taV+MvCmJBIDPZ+oPgyLMtfi3d6/kJxBYcEdsqKehQ
X-ME-Proxy: <xmx:5kwaa6-PigDAAw2Tvhr0ZzFzUrdgYzESxi732BxgKoZsXHOPQbWwwg>
    <xmx:5kwaazrlMNm62uivv9OcgpJhDds4qhknM64-r14QexVZRrNxRrva5g>
    <xmx:5kwaax-h06Jjj83PLkkq1Fn99VjldeiJyMVrgnyAwsEGTbNbhL6DwQ>
    <xmx:5kwaa_UmBr17qD7dwOkI9UVLd19yNxlXKu4oqI3Rj8lstvfitvbuDg>
    <xmx:5kwaa7n06Nn_M-7V5qRFdH2vuKDzKLJL0TMYu6b5TsB38R5fDLcuog8t>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 01:55:34 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e1bc9a1a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 06:55:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 07:55:25 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/2] fetch-pack: respect fsck config for deferred checks
 with packfile URIs
Message-ID: <axpM3Siiq2LCxZU0@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
 <20261209-pks-fetch-pack-honor-fsck-v1-2-9d88085ccf7a@pks.im>
 <axnNgQGJp3oE8VU2@denethor>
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
In-Reply-To: <axnNgQGJp3oE8VU2@denethor>

On Wed, Dec 09, 2026 at 04:28:11PM -0600, Justin Tobler wrote:
> On 26/12/09 10:59AM, Patrick Steinhardt wrote:
> > diff --git a/fetch-pack.c b/fetch-pack.c
> > index a91fafb85c7..993db850469 100644
> > --- a/fetch-pack.c
> > +++ b/fetch-pack.c
> > @@ -1130,6 +1130,23 @@ static int cmp_ref_by_name(const void *a_, const void *b_)
> >  	return strcmp(a->name, b->name);
> >  }
> >  
> > +static void fetch_pack_init_fsck_options(struct fsck_options *options)
> > +{
> > +	fsck_options_init(options, the_repository,
> > +			  FSCK_OPTIONS_MISSING_GITMODULES);
> > +
> > +	/*
> > +	 * The message types are formatted so that they can be appended to
> > +	 * "--strict" and "--fsck-objects" and thus have a leading "=" that we
> > +	 * need to skip.
> > +	 */
> > +	if (fetch_pack_fsck_objects() && fsck_msg_types.len) {
> > +		if (fsck_msg_types.buf[0] != '=')
> > +			BUG("expected that fsck_msg_types starts with a '='");
> > +		fsck_set_msg_types(options, fsck_msg_types.buf + 1);
> > +	}
> > +}
> 
> IMO, it feels a bit awkward here to parse `fsck_msg_types` into a
> `struct fsck_options`. Part of me wonders if it would be better to have
> `fetch_pack_fsck_config()` parse the configuration directly into a
> `struct fsck_options` and the `fsck_msg_types` be set from that.
> 
> I'm not sure that would really be much better in practice though, so
> this may be fine as-is.

Yeah, I fully agree with you. Fixing that is a bit more involved, but
maybe that's worth it. I'll have a look.

Patrick
