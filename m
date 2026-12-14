Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244914;
	b=FIP//xoL6oQwsHZ8N/N+rSr24U0hCiEhwqBfK5/Lhoe2rpW+quBxJedSxgmMvz8ia87m
	 SW+F5huxWcJg2M01VLrNpPTVTlPoHXpyCXaRvD/vQLEVWD6TKF8LzzTxrPVj3dtOPq/Hz
	 UzAl26JdiIwVTuEACVFJYE8fVnTky2kX9BlFuksYYTdX8UvoMaNtCXeGYDreKkNFjbDKI
	 AkpkvQOrocZZ1a+3XZLlg4tjBZza7lXVFIH9dehpny5N34A61bN6iWf06LjvniuQnCwNK
	 DKjMWD3ws6vo6PQ8c4zXSTEDdgMpM4b7HRs68B9gtc556mCAlb8dmMJi+devz+PksgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244914;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IgpR4awwIbgC8aWMyghZaW88kRddLtxZPyaYtn3OBqE=;
	b=x4hriwWzluSpDW7bKpuLUvNQK7oPCLQTV08xPU/woPbKPfonVXy1qARWv3MtbLVJMZbz
	 vF/ZXMkrrUSveWARiFkftyI/ZOpC/tbULNPZVFlcmVQdym9PasKjwPpEgznFvH8oTStnX
	 timPIobgRAC8RJkMAkMhspjhzSCkRPLcFgc/7nc+AaoykzGRJVBZKtDzWtJohSfWd1C2T
	 WySWXVKySGexzSGFeI0mWr5ZE2w8lrYy4vAPNI16mZuTPf0kZXo9Lpr4i7uR43CEZJO/K
	 ZQYklW8mxi+pmBf9pw2UHTH0CFsNzCryrSSj7QVCImY4y2ykGG6W0ZY2xMFUYhQ+T/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=M1ICrAAe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YzAFvsVP;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9324C606A686
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9324C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=M1ICrAAe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YzAFvsVP
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DBC0E14001B5
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:41:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 05:41:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797244912; x=1797331312; bh=IgpR4awwIb
	gC8aWMyghZaW88kRddLtxZPyaYtn3OBqE=; b=M1ICrAAeMhQucZOc6wExaz64v2
	mLUkuitUHmAEa6Iom2E8O8mq0vmeCnqUW0orNKV3Ro79vnRdBVM099hcakjOzUju
	lwTFWD5Ngsn8yT3RbguEKn4gP07Em+Snt1MAH1UF4qsaBhgt5fV3dD6XnCDmL4Q+
	bDvCdk7FH0nlx5IR4TMOvzYwfQtFOS1Aa+7OtZt+gp/5+ZOIdCcA1dNZuo1Had89
	/Jbxfcw/nCGyR60UlMPFtUPT4wz3hNiWkLHa1br8Fcf7s9oeomBvkcKTzDPpJhUj
	aJfqWgjaTYr82kha7tTySq2YXzhmAKnZ6Y0J720XSMKbGx/f5A5Q8KdKhcrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797244912; x=1797331312; bh=IgpR4awwIbgC8aWMyghZaW88kRddLtxZPya
	Ytn3OBqE=; b=YzAFvsVPw4+zMZtdDjEs7a87IuQs3ogfIDwijnJAqrQFYjF+xhp
	SwWtFaA6Oi3eQaydN10EUsK69MGyXOmHTbdg7IO1+etelF+GhwVX1OAhkfGyP4ag
	iibAmfnuIdfQSw8litVgSXznvp9BE81z0Xh2kohZNUbelm7rnk7FoeJ3/pb963Kb
	RIZ/R9gFlpfTd1A8XDi4iLJufSiLbNK7EYHZWY0vFizvqWlgke6mPy+1FqPgeY7Z
	cl5bFoSU0h7eRQxoB0pSJBMQV9kETyLRCCJsQN10o2FkQZE9mKVDx0jTn0pMiPcg
	VdHhpYo4rnGws5ah4USj6nUtVXDdOrxIXxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797244912; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pjUKeGJzQX5L2ojX1Q21Q1arle84XiiXcLO8HUm1Vz+Bk5g
	QxDVMR4ZF1IRPmp0GOfT//6Xf78stC6bvd5BlClDYqNd/o6zUOSvXKMZ/nQ7JcFz
	3T1RcRRvxtTUE1yKTWZovMfXR/+JqRx7w34MX+G4nMP+bu/xKCxefXKn7wCFSH5m
	QLFzW/G8cy150qUBDpdYL9RExoSXZQv54V3T0OPUmwZo6FU85CS+3OzIMb9IIbIZ
	crZxUae7EHOO4m1S25xN7VTxs4ZjPfozvhJ8EcTtw0Byi+aFVMJ8xh69pT/wpDnM
	y3GRUr0G10q2BRYp1EDZqOxiqt4FuZIj1iSDTvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:llh4aGVwwzhyNuPte+yeXWvzfVkq87i7NzbpuCIWWRU=:bN8KTjh2zL1qwkgPlTVYAT6CwIcptDFkJZxZd3oBYLA=;
X-ME-Sender: <xms:8Mcfa4vVG6Ela-zQl8hwRup2hqGA7ONts1_SiV1Q79fJfK0rgVUCVw>
    <xme:8Mcfa7dtbNmMlhwmEn97XGCfAl0mXAh3Ni79FbnMtvoJ1CvVJL_phQbsRdxaUAdA4
    HvyzYCyZrCPoLNW0JcPt4dqrmggBG6sZTKg9KDGq24PxqOPz_gTGKE>
X-ME-Received: <xmr:8McfaxYXuggotcuf9dvRaHevz7NZxhzhR7BvyOTBejdx6WQKcmRItg>
X-ME-Proxy-Cause: dmFkZTGYhgJ2YG4UHRYKwi7SWd7nm7/XbDfRo9RFRgVInyimIanE5ZGfg+cUnWbNA5O9fg
    OREMa8okjFFo7dfVML2GbtUjn1O3AnQlVuW+z6HgBFSkGG0Bwm+WgBV0xgqyD/zVc0uOAn
    vB6GAO23bUjR/HXjkYIz3VFUMjazR4MZn+MYJE4SVVx+pouFPmX1i0jssr0OE7ygwr/hLK
    65W+22jfCJF8ifU9j/rLELLOhb04Dfg73eTcN1Kx+gpug58YJf+8KM8seWDyafcLPmCLWY
    2za1in4WpZo3eZvRHuACUYmkohBwgmgp0xgEpDefhf/Y2qolPEYQkxK4/vIaJJuFM21ZM0
    PrFzSdCuOjUlERn4Dk3HqLc03OXc6VSXSAKgZXd/g9U0mAix+CdD83MtQRpHpdpwl0LTLe
    QH1xlM7kRZ+hHqUvX+EuyH61mb0J2Ulnrfux/ehRm58GXWBt7X3clvEqw3W5ABWsd9NTXi
    gRhiY6ouJZeTPJxPaQG9yeqd5uKxqhvQZRA16fk5Y/+94eAUXUt2ETiJ/vli+rqhJ1tlAw
    yQtXFdDVwWYR6j5Wl8D69uylKi57eUjOrqhL4vqDimVBJiHvYYMjWOkFt4l+NuVZsmVN+f
    L2TiftRtPhDZbwUdDZj3l+mTKKCMgvGbDzbn0uLPRYAXqeqB3RUxc2basPUA
X-ME-Proxy: <xmx:8Mcfa2XhG2wKMVEWnTfdHhLyWJFCWkUi2B7jzLiRpmTlnewYMf_TQg>
    <xmx:8Mcfa7gzQl0Y0rHZ_OBoG-6OjLD6loM6M0THzoRfoQjP1gOcE8uWlA>
    <xmx:8Mcfa8VA3wr10f-HiWdEnclYlCCgvVMLhPijc0wXON_j7VirkR0w1g>
    <xmx:8Mcfa6NEcJyV3qE6RzS2KQQeG3e-Qj9EBRb2wdot4avp0qO1iTIACQ>
    <xmx:8Mcfa0GFuWFHbYo7p5um6rLbD0p2B81fTQKg-9xO80X4XDpUdgV9t0rI>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:41:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8f382bfd (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:41:51 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:41:47 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 7/8] builtin/objects: introduce "optimize" subcommand
Message-ID: <ax_H66ERRaGzorr_@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-7-155ec19bdbae@pks.im>
 <87o6arrg1r.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87o6arrg1r.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 04:30:08PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
> > index 2795cb960c8..d35bbe87d9f 100644
> > --- a/Documentation/git-objects.adoc
> > +++ b/Documentation/git-objects.adoc
> > @@ -54,6 +60,32 @@ It is up to the backend to decide how the unpacked objects are stored.
> >  OPTIONS
> >  -------
> >  
> > +The following options are understood by the `optimize` subcommand:
> > +
> > +`--strategy=(gc|geometric)`::
> > +	The strategy used to optimize objects. How the strategy is interpreted
> > +	depends on the object database backend and may change in the future.
> > +	Defaults to `geometric`.
> > ++
> > +--
> > +`gc`;;
> > +	Perform the optimization as git-gc(1) would. This strategy typically
> > +	yields to regular full repacks and is thus generally not recommended.
> > +`geometric`;;
> > +	Perform the optimization by maintaining a geometric sequence. This
> > +	strategy leads to less frequent full repacks while still maintaining a
> > +	well-optimized database. It is generally recommended over `gc`.
> > +--
> > +
> > +`--auto`::
> > +	Let the object database backend decide whether and to what extent
> > +	objects need to be optimized based on the current state. The backend
> > +	may optimize fewer objects than it would without this option, or not
> > +	optimize any objects at all.
> > +
> > +`--progress`::
> > +	Report progress on standard error. By default, no progress is reported.
> 
> Why is the default here "no progress" while the default for 'pack' is
> 'standard'?

Good question. Let's be consistent and also default to writing a
progress meter.

Patrick
