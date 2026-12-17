Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514584;
	b=yDAI0q4mdUKoJLvV97NfQBlpt4mcjg04dKJG+ffqD17TiCmPbkep0bkFdfB2UFP1g+5E
	 VrpNP8E2O56hhEPtaKQBe0i1CQhQU6N+P5xQcz2k5+T/WZo3pNxZrKgiicJCzGPwGISS5
	 w1eWVy+jszKO34bv/sH9Jg0V0Ee/bVbv5hCJSdNFGYVDqsxBU7LvtrCX1P/5JbORTiU/7
	 8lw5SquB7byxqcGMlRAkVjrH91nk/mIUnxIoc3TAfEEGCY3BE0MNXIf48bgLLI+sI+/CS
	 9INiQRsa80pueuMUVVvU3jFS6owAn82wLlYNH/62qqk2zj8OLh0HW0E6DHWL3Yjl2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514584;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lV4chQwEGJxjh0qyBCaVL7nt0O9bLn+3TQcZ21HQp+M=;
	b=siPt1tuwHAo7lYWik0d0mImAYFH2Q/2r4kDC1TIL7ZAKaIJYA4uDKBklqcwzHOkjQIz9
	 YoeA2u4gOmRHB5YlwW6RkRfyW1CSYLXwlpqRt8Ti50/x1Powm9XmC/uISV9WCElRZVJFZ
	 n3axmA5+zr8S54O/uPZgmTgVNBoKmsNMIUm5BGpjsFQNDPEJt0ADzMoQEcXXdUOGkdchB
	 v99TVblisPTJ62kyfuRrOWLQi5RSpKwCWTKBKdCSpslX/alsl4X10CMKoLqoIcr7ekzZQ
	 +Mo60tlY1x+hChYWsbKdVXaTRjb2pt8t438h8LsKlIfoE26BOuzBDikp3zypmZFgGfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Whh5Lgr2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cClOcu9q;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F3F606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 13:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Whh5Lgr2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cClOcu9q
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BD79B7A0142
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:36:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 08:36:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797514583; x=1797600983; bh=lV4chQwEGJ
	xjh0qyBCaVL7nt0O9bLn+3TQcZ21HQp+M=; b=Whh5Lgr2ta6wz+FeGQGXXSN9AU
	eFYQlivyJWarEnY5fKNxauIxeJ76mAS2KOQ7VXXP/Hc5IQA/EAWhVxT7LisPQQIF
	xRwe2d1SZrPmi4kmkCgWSi890KIXm2prNADH//nEXNIoJFwB56KTM+Iq+o64Mw34
	vzW9wI/QRSGborRt4MByPjmNldnCPvrZQZ2ZuHB0/mP1tIyUpz0ZddapMu7SiWm/
	r0+rBFZNpJrL4rUNXzj43JkZXZ+4oZjZQuNLHqgr2vAP/oC0BMhvhMUTO71tOuO0
	psGBOHYp7YmMMrnCZT4obJKhaZnufkrNY6rCCM0QZeBobiHZA7jkHPFEk02w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797514583; x=1797600983; bh=lV4chQwEGJxjh0qyBCaVL7nt0O9bLn+3TQc
	Z21HQp+M=; b=cClOcu9qKsxT527EHuJtKZYch/zTPKUdugG8TZolnrm+Zl3Y9E9
	BQmyODgMxg7tn7FHL+1Okax28ja+FNEG0onPM6Y6qY0++8w3DBMEMOx7UHbe/4qg
	SsVeVOSqp0Zm9jQZtWmFyY0Og5EepaCiuqizDmVZ74hRZOlDbukoAE/g0d2lYZyT
	At9Zo+MJDG8j3nkYEgTUH0tf2n7nSmXh+5DlkzwIsbp3X/SS+6gvQkwrgdEtbRKW
	CXFQBU3AM9OmOFcyOI0dhsFNU9FLlehZT9bwa+F/96VN4lw3qU/070XjQUAxj0RZ
	YManAkdc9pdVSNWMM9yi/UrSNUs/I0QIXIg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797514583; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TTI7W2/wIfvw2XF14v7uFqu3Xxmw1Kf+zysaVRafMqOd30R
	y+IaL7tM150/IBIvcYGcVAzZ0EPGoG6Xh67t1UbklzTkSjcXqGcJPNltfkipI39J
	31YmW1j7oAI+d0qDoAr8Qzfh+56tpm+Q04k8X0lm7gQDCVq2QFceI1XUyAcxA1gz
	XgQ5OUVWXGD1cf3pVnshCxT250+bkhYDd9lGmLZMa6U6vYjNj0/PUrIxJ/H91Yhf
	bQupD0+y3WKUtyzZs20ppWvw6ljcETpnrepTOylXGNDdvUR1u6iZGMxvRFF6CoQY
	3N+uI/lMKYiIDJWSQwnh16FD+R+w1+mXYCGXa6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ry8J1Kt2i+xj9S8h2viv4q3f7/4W8lofWXhIlRigMok=:N+bipw3llvJqtcJMAuY/NFzzRBfBNlDuDRRIjpm8F10=;
X-ME-Sender: <xms:V-Uja0hsV3fjpWgHAGBf306fbPOoXr8Nbkv5ucBxLH1PcuM36MyyhQ>
    <xme:V-Uja0fCs08CEhd1jhJ2qHzO_y98HxSL3UInLy9Jh_nHo9q1ZBqdrbzdhpmy28IEY
    Wqs7-9mext3GC9ZzaHFZDHseSIrMAcP7tMLyNZrC-FICH5Nm03tHg>
X-ME-Received: <xmr:V-Uja5eKB1CyOpyuzc6fOjB2T1bUx4TpCuPVAeHxetsv4SYMOekXNZqbQzEdvSZEa8y8l6U>
X-ME-Proxy-Cause: dmFkZTEJkhfoZ8qxIlG/oTWKpZ/aLFcNDvHv9kzptAq4QY0qzEeSX9jbPW25Y4QEsh+boi
    pKwKL9azScuRaeZqUKVKFZzrwxx7cqrJIhXatf4lSi4yNKxsol2KcYPGNnoqLYJvwZL9Nr
    TYvOsVEW+/fwG8GOqhSzLD2P1C6zCDtBf1LOvFKeconmkk/UO9CN8Z5Exu6FFf+3zdk9DL
    qUPutrEt5liTRBJvI25zN3Gw1QuXKKB3r+M/n5IaMBb64+hjsX3G/1fuI4Vns2PG/Rv3fg
    Eg6XznPvMqxaVZailgQFv1Gct0JfT8ybQsTmTLZH/Ab3CaCYDYjME9O+WC3Qmd6jrh37iY
    yVdySBmdaTH/A7yxKI2wYR6mTIR8b8Z1j7Y8YuiEq/N9A2MObupkNJuPnwxy6JIOTpWcGv
    q0CWRPCfQrFvzxaBTqoy/kmInTJ5Ng9QMm/+6eqqAPhoJrfDQLtPDurBoLVRCIgiE1M4Ae
    nM6VW91HJuPHt7BykkF98H+U/gmiXNK+Pmwthb98gtfFo/pLVBPQZZSGIHMzIxlmbf2oAQ
    zQNBUefeYU9YxHJNgC69UxAY4wDIP4RtqMznyAcUBb/yxnG8qVVVrzjPsQtV76oHAaQn4H
    84Pj5RIOyfFAsJIKMCl2iKKm7tfeu3mm2XAGK3B+1JLWa0v76VnrYTNOkAHQ
X-ME-Proxy: <xmx:V-Uja-8vuHfdlEMG0B8WCt8dip8LU2IIMHzxYzwxh3sdhNckYQUclw>
    <xmx:V-Uja1meMlEO24-_b8kDidajBDSVPJp5Mo_y4vhA3gNC0p2U1TJ0ng>
    <xmx:V-Ujaw_jbj_lU3znbizknPyU06-QSkFoM5caMjsFET-PgbMP8BTGrg>
    <xmx:V-Ujazkx3WPGnifh_7SiqsvwXYwjdrW99FZh64_UaR8uDRxmBBg3CQ>
    <xmx:V-Uja0drqQI1wzRfmIRyziSZtnr6rIvtoHnGA1_1Rbw4CpOd2xKUkwDt>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:36:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6b4bcbb3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 13:36:20 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:36:16 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Lockyer <hi@daniellockyer.com>
Cc: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 1/2] diff-delta: skip candidates that cannot improve best
 match
Message-ID: <ayPlUCYGjLzdT9Lj@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>
 <ayJDJ5b88rbuTmni@pks.im>
 <b9333dbc-4501-4c16-a31d-9758fe926bf3@slotai13m14>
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
In-Reply-To: <b9333dbc-4501-4c16-a31d-9758fe926bf3@slotai13m14>

On Thu, Dec 17, 2026 at 11:56:54AM +0100, Daniel Lockyer wrote:
> On Wed, 16 Dec 2026 at 08:52, Patrick Steinhardt <ps@pks.im> wrote:
> > Hmm, I can't reproduce this result. The proposed change _is_ faster, but only marginably so:
> 
> Great catch!
> 
> I checked again and I could reproduce it, but I did some digging and
> discovered it's because of my local version of GCC (13.3, default in
> Ubuntu 24.04). If I update to v15.2 (latest major), I don't see the
> original performance issue and therefore we don't need this patch
> 
> I don't know if there are specific requirements around GCC here, but
> I'll drop this first patch in the upcoming revision
> 
> I'll also improve my local testing setup to test on an array of OS and
> compiler versions

Benchmarking is hard :) There's just too many variables: repo state, the
exact version of all tools involved, the CPU scheduler, the time of day,
the temperature in the room, whether you look funny at your computer or
not...

In any case, I'm also in favor of dropping this patch, thanks!

Patrick
