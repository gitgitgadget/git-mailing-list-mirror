Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713976;
	b=E2BtFpTU5pqkdAvcOHlWWu2QvqSgiF966wzBL5UyK6KVcm/X/ThwhW8888mV4VORfjuq
	 raJF8w2w9hzJVMEhD9zidpAwUMoHS3kuiX4+1PHblc8Pcf6vm8jb9MEWYi0zLqKP4QiXs
	 ISomFMl7PVgZJX/aJs6BpIB+/PJG1JfOirzSxiff+rgdA8iSXMygZjjgn7avEyqsb1qjK
	 44jmIc2MWiuYgsjga2o/8AV/K0ri95B6mULz3bGC4CC7IlWemucLcviLOB4qI3vbGZVai
	 FQ6eqgE7otHO53UzusgCZ9wrzzVAxmol0VI1a6WuJB3GLZlx17/7rQT488ppoloKHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713976;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xN0e79q+yHcpVBI6f8dYMpqtOg3yYvUmtHUBnODr9po=;
	b=hHoRwZhkMriO0otf9tHVSvhS/1BBHSIYdHJwr/kOBtMba59MZjoRQ1JvYUiqx5PeEXv/
	 bl4RtBMe8MQTtOORv4ImwFnSxAjJvf4/Fpb15AvrRinY5zEzyV2/uNEUqBrwpj91HDBJY
	 w5SPB1VqYzIUsVyeHR/9kfk3ZSBuz4iGglstgJD03bOrecs6l1y74DYwPQAKOhiXz6oDw
	 Ef7gaLSp40Zs6GENl/9TrF5T4rRW+fGA1tKL+Bv0REufEKb/lZqJ0oZM0pycKKenRDpNr
	 PsXj+4MDSdd7x8MbaR8jxf0sZD0nTq35SQvU1j1vAgCqb7Oo7NQHTybcXVxCSiTe+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PqxVRZbY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FJstH1lL;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A6B606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PqxVRZbY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FJstH1lL
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id E80721D00184
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:12:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 02:12:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796713975; x=1796800375; bh=xN0e79q+yH
	cpVBI6f8dYMpqtOg3yYvUmtHUBnODr9po=; b=PqxVRZbYaQP/mRV9vPWNyoP8l0
	48tgIftTu80V5DvkoQimtWrsUr316CZSXuPdIwVnbDqXVQndrkDcdaPUxAMi4wx1
	+c46MIBIlIaUdM96j9A1pwr9MXMqUMGMsZW3r39gRY6h4pDMjPnNdBZ22lmvxjOW
	JdwvR8NOokbsHUpppPgT5b4pJ4AzVTyHlZW3MoAlrD+Uv7Qu8kZkZjuhU2uhBHFm
	9jv8KGjbhMSUdVH9TnwuxfQB5dKUz71okfeLCcfzWJ94Zafg4WGwkC5AiSjmWJVt
	m9c9sTkXv4E1d9wk75xViEwdFV+RYPHThN7e6UcSAYSMT4Wre4Xy0WGJLJ7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796713975; x=1796800375; bh=xN0e79q+yHcpVBI6f8dYMpqtOg3yYvUmtHU
	BnODr9po=; b=FJstH1lLVLAG128kM4RWc3vfmTCbssc5ORxxKsP66lrRGplRC6F
	ebw3toibeTzxXTC0dLJfck+Qe2niXr4kcXvVMpJ98frtCuU+xOixF550pF/u4l8J
	BZvWEoJKY6nbooebbeR1GrSEB52ihrbHEQEQ3MKdGQCX2r4RkNfpvie+oJfrT6g7
	jFYeO8fs5+GKAuzcaODDUz0gNKMDsFk3hy/Yo8Rv6vbND8d7FPXJsQKYJIhcxplQ
	cuRRu5k+DEwDoIoSArgcT8SyGsaZJVJ5Gx2e/edV97DRYYq5af0W9lwb2EVqoAW6
	0CUA/bLfDSp3wmK+v/q/7uHLVlF3MXvaeOA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796713975; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pEMegXGAiZFsMmO10RhuS4LvItJFDd1esE7bkjdZcpga4mX
	QbrkaWHqoM+38gEYpOdlazoSPgYnnymdtujvuovma/i4JbvlEbU6qysZlVvQUg3S
	ChEFKb3mllkT+0SBjkbNLLeer9NCPXyVfqWszwoVNz8Rcl10P81zQIKe+9Gql6zZ
	912qnc8qPF5+ERRvzPBK3u6hV1Pvbz8v13xdinYdKHPnegfGChpHth9Ovp5haAlv
	NEB9WrvVDKPMc1evhFBzg/O5IPKRkjr2KJecGJAauB5okyHlBmDmvreVsXSHdFCf
	6qFgQvt7uPMaKRIO5EDWMUgv3vGXq2UNw3Prziw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/22UH1/KjCc+STER909qae7s5dkZTZJa7WVu5nmQ/NQ=:Ws8W9NCCy/7xg6PE5cnDpuEznCVOSR1yhMWsyhdcwJA=;
X-ME-Sender: <xms:960Xa7TurbtvPlTeFFdcjqwd247T1-XSwy73v-cVTgHQDovYkXq0rw>
    <xme:960Xa0NSRgUZFrrrGOWsZlKXltWvGzmzI8gHUgFpn2DSuWDAhJcMNIf_SbVoNTNjc
    McRKFvTVOT0oCJOYmfD6yArZGD-3ZJcAheicYp0o-qe09T3jOWXvQ>
X-ME-Received: <xmr:960Xa-NAG5FnTCu6qPSKu-DBLzsZqolywTHG3SmD18W1iM0bnvIPnw>
X-ME-Proxy-Cause: dmFkZTGh/PyMKiP4sLNPefUDPq7RuWaq/KyQo9rDxdhJLIZqjfLZPfhsyJxTY/Ll+h9ibV
    p8CLaG8Vca/93dMfqyKpfRhi9hRCk4lScvij5JGPAOp/m3AUZzYHtoXGYwyZeOp55RoBpe
    ZG7uzu/indJepwpLzctderkRji5ck+N9dmjWBPxZfMbQ+fLdktG6f/128zltWKjBSGqn0h
    hglHirPnM51c8QbDQmBVObxpIIPVDzu7UmIu8Lw//LIHkNBoZ04/Z0kmuiB3RQtlsf99+Y
    EUZ97Yc51wKOxTjEs0TcqC+bsPzjh25KGyI8ingt7RdS97AK+/3bA6Kl2m2xEa4biAZ2Wz
    XV/Usia9seFft4pG1HcfGl+blbJeLe1bmBICZuvMwSBL3wCwlgR7ZouMRLmsIhWdnHR70e
    P3UgY8CKXAn74uSCiXMBEus3a9ydpAp32xY/bae/FpMlN7mzdRFCGie2G5aKtc8DWavdmk
    egT2f2tApvGzZKQCjAd0NHKT5/XhxOv97cSt8fg0GSrgyQYhUDQCXuA0Kgnr/iXatMJ2zd
    Eveqt7yi/zHjlK6YutskJLoE3s25SxtuqakMit+BY1nYYvneFynMeLhy32yPlEGHpDe2io
    jMKtZqyHZpJEws4G+RnneNvTg0gmzrrptNA4cBUu+7Dx2+vUv/IDy7bNXEWw
X-ME-Proxy: <xmx:960Xa0sW9di6-Dhyhvx4ZOVqL1lTq0GmKl2amNcZyHSWVqGoZGeJuw>
    <xmx:960Xa4Vb55MngAv_b7Ofhl7OkmTFoMrkTDhXZ7bCfLQq2bAqFzVsZQ>
    <xmx:960Xa8v26JS7KNYx757mxMtNlw5uH4Em90SGGvNO83hZYLfWfzTYKA>
    <xmx:960Xa0WA4q_J8QLUCAtnSLa2K5hhv5T--d3CvgIWU1-NpXVYg930MQ>
    <xmx:960Xa0NOlW28RjK3pS_6K5BAjPpimMPidcXvOc244ndM6AqsMWKXOiS->
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 02:12:54 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 15aa01ec (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 07:12:52 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:12:49 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH v2] mktree, bisect, remote: load the default config
Message-ID: <axet8WvW_OgqDgT5@pks.im>
References: <xmqqwlpkzizq.fsf@gitster.g>
 <20261208010926.57977-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261208010926.57977-1-amanganapathy@gmail.com>

On Mon, Dec 07, 2026 at 05:09:26PM -0800, Aman Ganapathy wrote:
> On Tue, Dec 08, 2026 at 09:58:01AM +0900, Junio C Hamano wrote:
> > Hmph.  I have a mild preference for the approach to match "count:[1-9]"
> > to ensure that we do perform a hard-flush (or more) regardless of the
> > ref backend, over the approach taken by this patch to completely ignore
> > if we fail to hard-flush while using the reftable backend.
> >
> > We do have the REFFILES prerequisite on one existing test, but what it
> > checks (i.e. origin/HEAD.lock) is fundamentally tied to the reffiles
> > backend, whereas the new test primarily cares about fixing the total
> > lack of hard-flushes due to not reading the configuration files.  Unless
> > we really want to ensure that the hard-flush is done once and only once,
> > the exact "count:1" check feels brittle, even if we limit ourselves to
> > the reffiles backend.
> 
> Yeah I see your point here. I'd rather do this the right way, so I'll
> send a v3 that matches "count":[1-9] and drops the REFFILES
> prerequisite, if that's ok! It might take me a day or so to get to it,
> but I'm happy to learn how to do these better!

An alternative could be that you prepare a repository, copy it and then
perform the operation twice: once with ref syncing enabled and once with
it disabled. You'd then essentially just verify that there's at least
one more hardware flush compared to before. That should work regardless
of the backend while also ruling out that the additional flush is caused
e.g. by us flushing objects to disk.

But even that is somewhat flawed, as you still don't know _what_ was
flushed to disk. So that additional complexity may not be worth it over
disabling all non-ref flushes and then checking for a non-zero number of
flushes.

Patrick
