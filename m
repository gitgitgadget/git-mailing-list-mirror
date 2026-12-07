Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644976;
	b=451SwnGEC+X2pz5qtX7nZyO7011bI2XGrueyZjvf+WAmJkHvsJZ1+AczpMm7g7oTCcuK
	 ziDMOctvRmByb7Gdle7BOqTEsp5vq/LW7QJmwB3DHUai0WlHhWmEGu4kfRPbkL19EafQF
	 0zSmcvtJ2fmFoWnUhOi+yqfTkUe7wxzci5+LU5p8mA6zZjwujmuLEquGrwUeVc/TvB3CL
	 tQ0A6ziNDqEgNt+oPwGKMfqnY9DZ34zYoVKUpXIgnrzEA6moFP/7HaA3MEkDiHT72b6SC
	 1nQQOj6bkNroIcTju0/JMI3ZpFJO+J94xnbiC9InciZS8eO0L7euLblVAhlYStavufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644976;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Wxg2bnaZuGgfDm+KZefd79t3GvvCJcQLOPi+2+0TOAo=;
	b=L0Kpf+YwXybKX1WASiYJIRYBKOJh54sMr0qZAOGC+k5ox1LvlDw0u3dfuonafFEAkd4C
	 RchS6iGXFdlqsxqQlLqZqeM28/tr2dy8AU5oJnyqXOb4QlYGgSm6eNp5N5+Q4EJm352MK
	 tBdyH2/gfoImBcbLqoIFVprV7zvAkf6YTIzajxSvLCoNVDLkdBqg2AUFa8wzDEa7BcmdV
	 3m6P9OJhFShImTLj1R997EahXFARJf4mO6W1uk9dGWq/fKbPqBTQdsh/8Af7Wq0IzQgak
	 pAJih164mFbZNsQGMFbMH1NjDCZPVgHSLohI4UTi6iQpDw/AIEaXSPlRMEI26jt3kVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RdKiOHko;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aRBjF6GY;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2A5606A322
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RdKiOHko;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aRBjF6GY
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D3B6714000F4
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:02:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 07:02:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796644974;
	 x=1796731374; bh=Wxg2bnaZuGgfDm+KZefd79t3GvvCJcQLOPi+2+0TOAo=; b=
	RdKiOHkoyYSaBYmsTPcBGvmij9jkSBECCkn0Ixp/0bJyUdYuu1eYxQrsr/QPJCPf
	8FeLrdGfXiym72Sr7Kjoy1ph07BRtiPeaOXZdHuz5RBzZIOAxc8JVVB9+9g2KTfU
	dUMOwCmISayQmWGXyM0SOgQM20uJAgxlaqJYGJbL4ihQI99Zn5ZgY+uYDt/kyElD
	vKNf7CqAmAn8HGc7GUQd8kckUU5VRGg73iK4fJhuXklOoGiP9KafcwX1kRUTwmAg
	Ep078yfLFkz+K3rWPT1R/zSvhOGuy6nQ/HdhchTFwVSigNedrr7i7x13macongqd
	XsqqlubwuT2cnTg5fyp2Xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796644974; x=
	1796731374; bh=Wxg2bnaZuGgfDm+KZefd79t3GvvCJcQLOPi+2+0TOAo=; b=a
	RBjF6GYSsWfRyY861i+Tc3RoQnNjIm0cckig+xyrLIlRYK3ApH47JsrSDi0PI6Fq
	gYWZMdTdVMflDQyJlaqF+v+p41KKDE9NCCe95tDF8Pnry3cxz9wBxC34PN9tXMWz
	eHV0LzYwX46xAJ481JYEdUAvV7/eiVy9vX2bq1oWyU0DSZ40n2E0WKbuB21mXlvf
	//aNBl+WdWRVgU4bG4RRc8JobBK99f6LhhaqpaQSIme33kU1BgzA3jj2E8y6Fwo/
	cpPnH21f8XueLP/ZS4f2weBw05cWApOVawawUa7M5U3pJx5EQQUaHxfIS5TNQoPa
	0ThZmFvXwchUV2yF0e9bA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796644974; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fW/3G2rps5wxa9dtHl9LCdFWnajgoaYOnzn3d6+lnP2ZaNh
	uCfZw0ceJ6C8BAGI0Z+2Z7HWDzKw2szdwzhCbJqK0kGyeP6cYfD29aE21hS+jfZT
	LrEqnrnCz97oJ5Z9EYJqBbFq7Lw0o3MEsZv7LFDx9gcyPbzumlcfEy0q9+CPulkS
	dsjdV1Y6CYNAenwM/LdmcF3Z1OJs83YBWl8OI7Wx/PPPK55gZTryvrkvgSXDqRer
	4xtJED1PN/hGFTeLbb1lI4rhSzfQnOfnHqt2a3EQLSRpr8kIpyW5egyB6lg2p55p
	faH8jgnRa44ErE2BalUtLGeLCkWqi97MOhp9PTQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/imG3EGgs3QRrEf5Gjbj2blSqQht6yp+FSxdaFN+Xm8=:Avq1+yi5qzskaCVf3pg001j5eNMDfJ4lIlzC1hjMpoU=;
X-ME-Sender: <xms:bqAWa2eICJ1QCyFZp0Qp22Lxph2Wzz6gfmpIVVGnm5dEaoxHzsWJQw>
    <xme:bqAWa3qV9Ekpm8_DR3mYreOdOv0cJLZytXVqsoynvkvKNOyEz7AIexO39L4ek4vd8
    wWKL9zUNZB9glWMvMIkra610JEHcIF0742DmFBEzqZsn9q8RrkT68c0>
X-ME-Received: <xmr:bqAWa05JZQj03a3QSogqxjYZffiBvipNsQrX0zd53gceJTKc_K2HUw>
X-ME-Proxy-Cause: dmFkZTGLrE0KwlyBS0U/3VApK0sG/QGKDdMrulhTcKCyqnAM9Oga+VWWnOhIfbACuGGNra
    UD8VRu2AJdacPFhZ2kFXC+hQGndpIVHtCl0ChzVbt3zB9WPT3RHsJAK6A3+C+tz7X9lFaF
    Kri0O+C0pey+80+BLfOCvymET03hycJSShioIzJx61t4S2bYPmFkbceUtc1NKKGQmGsx5e
    B+TdlCfRldVNYT/8IM2bla/oxW3dEXZs5W1g5G0eO66/R0A9MzWmaOW3Xo0sP305rXoLtT
    PV8SkQAJlZf4JsF6c+3ExvuHrCmQqk3pF8Z1SNluNI8so+Avh2MgHKzfhSsJurKokrj+AV
    WEpFfK8BMp27z6wGXWxUe9ebN9VSnSr5Yyt3N40Z1y5ndPuk3zQDHLBfnx7SLWzaD25EC2
    vJwRpiS3OX0C+qjem6lMIELo0CtmRX3Rqy6cstdJcbnA4bx1NnPXifBY+H34LbnEO8iO5T
    2EE5+4iyIXeCvqpQ1adwBqwgJGp1lOOWAaN4v/o3VNMrl48YjhZDn3HMNXJ0+WeZ0jaK5S
    OskBkYEEf/iac60hPuSXJJ84NnQnhHqAghMUq8C2kA/z4lTeplkFzUF7fRANJ8VLTrfdia
    0Ft6nXII6nvul8shapx7maEzDdaNfiRUj3prJzECarGfjClnZx32ZkyUbxQg
X-ME-Proxy: <xmx:bqAWa9rNrrPHmgYdxq0LT5ja4TPd3mGo0nfGWy5OVqUqysUZbYZvQw>
    <xmx:bqAWa2j9uMlo8sHnQxm6mnWXi7Q29JkjPd4UyU57S3GDVZ2iEs-1vQ>
    <xmx:bqAWa3LW4O2fx1fGVkutiU3Uw-SF4SOtHiPk_Oj3Bg6MO0SX55-T3A>
    <xmx:bqAWa2DEUESQskiVfffStLlU_0wZ1WDm_iV0sfiC16Qg-CdFwL_EAA>
    <xmx:bqAWa2G1f0y7HsOwHSILt9KjoyK0WQ4EJxTUgdeHqf26S-2vc1udgF3K>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:02:54 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 72a80904 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:02:52 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:02:46 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH] blame: free the suspects slab at scoreboard teardown
Message-ID: <axagZtoMOF9q1vHM@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <aw7qu97ncV5Gifmh@pks.im>
 <CAPT+ZcozA6FNTY8BOYtX28TRROZreOe=1Ai4uy6yvf=_8XLf=w@mail.gmail.com>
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
In-Reply-To: <CAPT+ZcozA6FNTY8BOYtX28TRROZreOe=1Ai4uy6yvf=_8XLf=w@mail.gmail.com>

On Mon, Dec 07, 2026 at 11:37:56AM +0100, Onur Gündüz wrote:
> Thanks for the review, Patrick!

Please don't top-post.

> Indeed, the current caller sets up only one scoreboard per invocation,
> so this is primarily a lifecycle issue for potential future callers.
> 
> I agree that moving the suspects slab into the scoreboard would be
> cleaner. I've kept the smaller, symmetric cleanup for now and updated
> the comment to make the handling of global state explicit.

That's fine.

> The origins previously remained reachable through the global suspects
> slab because the final blame entries' references were not released.
> The slab itself does not hold a counted reference.
> 
> I couldn't find an existing plumbing command that exercises this
> lifecycle multiple times in one process, so I've dropped the dedicated
> test helper and regression test as suggested.

And that's fine, too.

Patrick
