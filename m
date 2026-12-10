Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918877;
	b=0HZ+F+I4yhvbQW3bZPHEUl8PHAq/7Dh/mQehXOG57APgR3rX4uZMclk4QOc4mVZYE1MH
	 YbVh5afj1dWWFSI5EEszwgAoN5P/UXmWjnutEskpn0PJG+3rQwd8Bi4Vd9MOhDWkgL88H
	 Y/nMg0Oih7tc8Bp2RtJZ4Mm8YuRI8BGsPf94Faer273Qrg6Jh+od4ArMY+OhRs1I0sEQm
	 OhhHbTUebg7w9gyIYuebe/76yU+jFLhC2WYBnMdsPMMKMGOSHRTFkW7os8ZqMTAXVkFgl
	 Vtus5OivpU4DVE14EyhiqTGZGHlva0dARSathbkGqgpAfdUuJEqLZhj33HWd2+EArdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918877;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XG5UeFxF7owG5oeHJ7xo6gxK99+R8w6sMFcoDrN/rRE=;
	b=YPYazZafK+gTs0qp9PeCi8CZGN2Zz9qV9y4aH+3xW2+iJv3dkcW3i6WK5oYQmkfGj+vJ
	 8brcvnItjK92+1BmoUmrnouCipjRp7kWLM4EQwJkAp5c19QlNdngFvKG9CCgJ3MgYWF1w
	 /FUF3BLeMh4MTiVRWXHYbn50HQgK95Kr+zk3KN01+ASxzOOAgpsefqD6bhRTdZYc7FBLC
	 eSLH/7ItJF+9F9XYEeGlifkBSKgLssQLO5mu+Pvzy9xGgaRYGX2sAo8YydwU0EuQnkNfw
	 or98xc4ajsFtXmxkK0v8CPFYskD25bH5mwwiPcPkg0iZJmyxnC5txbt2y4ugZB0PoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=mKuWp6sN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Uy334VhT;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1CD606A330
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=mKuWp6sN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Uy334VhT
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 29925140019E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:07:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 11:07:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796918876; x=1797005276; bh=XG5UeFxF7o
	wG5oeHJ7xo6gxK99+R8w6sMFcoDrN/rRE=; b=mKuWp6sNsJ1sJWE5jAgSVDGWsm
	7csMjYTtHEbfHUhIDtYqtkg3NVU/7YI8hHMu3bt76kiJdnrJ9E+VY/XAah4je7SK
	E/W2Bey80HsuKoc4JFjv7w7XMx5LOYZq4YJZfbz4el0br7Mp26EJNUWMLi/b2+E0
	TMWjZsTLq+7pmy75QdicYzkbmG+4esO68WWI0+VxKJjzFLKczbL9v0WVrppmW/uY
	pxJMme7zgGiyRKAQrz4dNzL+a9oymQGv5PgrDRO3M75xNCqxd32NiwDIRbysnwCw
	eUQYHYNWPqcAnN1KD+7Ey3vo0pkAYi5gOtJC4JDswyB9E/VFXJghF4FnXyog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796918876; x=1797005276; bh=XG5UeFxF7owG5oeHJ7xo6gxK99+R8w6sMFc
	oDrN/rRE=; b=Uy334VhTsqKaHBigkYymZYGjSUevBmAFt/Ew/FTnOUHv2P6yN+m
	iUPtmnvor8FQWEcLDXJvsP4hQzJaXC8PNA87MDLdtRBO9JHE0Zj14gapnVflwlOa
	zIL5jotAUjld1nrW9X2lu85rJMueqLKnUP9rqWG+TUtA97b1T9Oa6hVtNCDFXCKA
	o6WL5gbv3Vl/sJird1ctbfjnukg87ubri7pFVbIL+xbei3pYbsU2IPEHfoz+KDR/
	Xq4RgbFwwHi1dQHvwESXiIwau9HI2Cm8yxFdFiBpMcwyvGeiCtMNjNMf0sANzoO8
	KV09gczwhJx5pWEaFrxVX1Ic2OeGmSfaopw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918876; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H1GueqkugdT+/C/oL54zOhG1CPyp+jYSNxIHimCzfEkQaQW
	C4c+Wy8kpT6oPeV+XH5zcGX0UOxavS2dl9GdJKF64WYgyUrf+/mdpla1Z4iK8Ek0
	dQfSfGPCHW3bZmPTzwUGUchV0i6eQmPRrI2l9WJr00hDaomlZb7N/OBRjNo8WEEY
	jqerEwzqQHcSY2GiZY9U7TeAXD5qE9jMBXCOOm451Bb07XBNR2u98SA1vNrmeMw0
	1vOlTmzaZIXvO7wvRDoPr+Y1QM6PdEbGco+8QR4d5jLP7sfr8EtdsLTGJuHb6H6O
	ihf9XsdPasZcMUrCI0P0jf84+y7BIxYBFIRD7MA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:S6pVEdEKsdWvvME7aMB7mMZJ+Wy+K71wZ29R0T7skjw=:XG5UeFxF7owG5oeHJ7xo6gxK99+R8w6sMFcoDrN/rRE=;
X-ME-Sender: <xms:W84aa4PxS2lQdQAqGKEdSCrAsnYGbpmP_eIYxxlU9mg1kltiKe_crQ>
    <xme:W84aa2Z-5wC76qUx9kgzQpEdV3xkZ9OMjvUEpcFXCuKWKRec8qo0OAFSQ9iddRLyd
    wdtAiXfhOfI_vwk47IgR2pFo5oZ9sjJpr_yM1e7_1l1Ha-HpMRBzr_M>
X-ME-Received: <xmr:W84aa8p9poxC0dAZMktosLxkcSonEH3epw_8952gaslMS464Uwc79rCoEqN6V3wcNlfkbA>
X-ME-Proxy-Cause: dmFkZTF3Lv5feEVMwQxFsFwUNpLhYg1nulCftEJtKS3gOyeng053+piX3kM0ndKYx8f7CK
    E9225dJqnRxNXY+dHrhVdAxDJc7kca2lAT9+a/0apihYPdV4Dh1+PQ+hH+q+egfRQ7KAr+
    yl0OVVLCpeikrCvwOv9ZGy6oG/F7oKJ27gYNCbUkpEKa9YciaWbuQSUh7CeXR6vLjHvYrk
    PB4EHeJmUXsQGNniU/sKHOdJTW7ydlU/pOdzH6kpDcvzIHRoJieHFhcYB5xu+1qKd9+Db2
    K6rQ43ii63jTnd194s/WMH3O9Z+pavB8RxeNXstWhjjUcxqkNR/CPTlkBVhDS27B2SvvnO
    dsyDLDo7U4Sw8AN7vzSufQXXFfpyhVvcxbb2TFFaBEf/HFLF6y0rKVpxN7PwMsAmv6mulj
    Efoc4nmECaDL5oKyzWUjlAWVoUEuOr5cpRjapwAh5uiMZYgfklPRlKeI2oeUK6T6QYKaR6
    4J/EJa3+ULFav1qCx7ss6F4W06a0MwIMIWENcDqJjVwvCJXx2faxjnsO1spc3709V+8DgP
    WXLTf7EpLCBG4xhnGDsuhGAUamwri0HSTzEU5p8R5Elvxp+4WRpj2ePnm+1ivI5sWj0411
    hnlDiZf6DAM8nDbwq5LK5Lc9dBqAlclNuxjLmXAfp655mSNvHfUv3QykuBdw
X-ME-Proxy: <xmx:W84aa6aO6YIm9HOOhcbUs3Kri5x9yIou1yLnOT_pzx79htjc-2AR7g>
    <xmx:XM4aa0RcBHOJZNLi5Wg9y7At5niDzChq6HOtsajEdt2X21J_AYiF_Q>
    <xmx:XM4aax7iAfXwvE42dXPyq6CkrglebuVp6WtUUpIl_RK-Mwl0W7s3yA>
    <xmx:XM4aa5xEb-hHCZWUydCeL0hlXydS53RGFnIzamBCo0E2CvV3CMQiIA>
    <xmx:XM4aaybk1qWfjcjyCupBy6nVeYermiVLGCUVjoovdjx4Z2P0JC8s3bii>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:07:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6583f8f1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:07:53 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:07:47 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 4/5] meson: add an option to build without threads
Message-ID: <axrOU9IsvFpp4yHw@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <aefb315ae0bb346353b04a829e9f0fcc9dd7e3bc.1796815302.git.gitter.spiros@gmail.com>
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
In-Reply-To: <aefb315ae0bb346353b04a829e9f0fcc9dd7e3bc.1796815302.git.gitter.spiros@gmail.com>

On Wed, Dec 09, 2026 at 12:25:53PM +0100, Elia Pinto wrote:
> meson.build looks up threads with "required: false" and has no option
> to skip them, so a build always uses threads when they are available.
> Passing -DNO_PTHREADS in c_args is not enough, as the threads
> dependency is still linked and the tests still see threads as
> available. Yet on some platforms Git is built without threads on
> purpose, even though they exist. config.mak.uname sets NO_PTHREADS for
> older AIX, NonStop and QNX, and configure has --disable-pthreads.

Hmm. Do you have an example for why specifically one may want to disable
threads? I'm not against adding an option if there are use cases for it,
but I'm against adding options just for the sake of having options.

Patrick
