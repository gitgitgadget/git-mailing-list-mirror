Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350811;
	b=QjzS5adlKGOJzX0cnQJsJYzsILr3wj3Cho86oKcTXIniZV+VgQFANMuxuuYgFu+owRpf
	 Ua1pIaqykq2g52la2U0oJYLJc7nclwhglktsWJQDLU2AJy2EoU+2JNQJ8wCpJNQZHauZw
	 FX17rczCPYkDpD+FCpDfc19FnQGOfh4zwpAQDUwEn48b3a/NJ+LPf5N9D0qYCo8P3c6HF
	 0Jb9LVbLd7TUlreyKGmhAUxVbTHOzLTZN+pV/nIiTcDkJKKaD9rF/e023sHp5OO6Z6Ftc
	 RMbQthLHb3G/DJE+x57JSL1KMnwaBiVfHc+gVk77zckzXi+SxCCvukZClhInYGEjERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MNyE2N3HIczIcQs4kFrXzMxpY8Xs8NcOL8Fs2hFaXY4=;
	b=eh62hjS7Jhmb+jNbQDJWPbKj2N42DPHQTRWRvr95jd73efiQ7y6Okh0dsr9nm1hVqRUb
	 WnBkEOVPrtu/fmrrOF4HZ4+DD6sj9J4G+bZry1gOHVo61KOYR24aj8ieq2xf5GI0rDzgC
	 XXIn5oevVb3CMZeo+K6YhXyObpD+HWvzYolVxLmhpx/A/W3lR1haWvFPd2pgT+DI4PUQ6
	 rE2o39+nj/MRPcs+YWFcCW0gYJsLCx7XupdlSVg0Mlw43BsaeYlnmGApXmNWjd5rDvnZB
	 sR8RJuM6BP/LLX5bsL1/Wb7654JvFox1cs6WdHEQgh+mu1F/XbIWrcEjLM5Ebg1xntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fZpjxjQC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="31D/6gxI";
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C726C606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C726C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fZpjxjQC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=31D/6gxI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 1F5771D000B7
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:06:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 11:06:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797350809; x=1797437209; bh=MNyE2N3HIc
	zIcQs4kFrXzMxpY8Xs8NcOL8Fs2hFaXY4=; b=fZpjxjQCnco9CraQdl0LF3pTJ3
	KgzCANhTydmggmwSKilqQPBNHQrcCoSw/HdAUTxkXbMFUndN5qELUws1B4QRFq0Z
	InF8+ePHLdpemonPRb6E9VXjbK8izgnlBjzzOK4rEWMA2+LN94tnzrvUDdvL54kZ
	jvVQRhFflBQA9mNzQN2r2IWROGksvB7XUkToBnQN2akBDPR25DRKTnm/3Tx1Free
	4BX9I/WOXA+qerl20geDP2yCBtOfvyWAJUCv7Vuky5TqXWesB0tktmMaVk1Qfm/Y
	ALn/eSG/ICRFwaKlY+Hf2IWlXA/177YYR1YoY6MvkW5+zPqb62E8lwDCAxyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797350809; x=1797437209; bh=MNyE2N3HIczIcQs4kFrXzMxpY8Xs8NcOL8F
	s2hFaXY4=; b=31D/6gxIhpbi+Ul7M/AhZMNr/0lnDd5Z3PTQty2BepKXk7vau2e
	bjEjQh9GwfkMD76Hf5hMZt/RKllkbLgj3AwLigM4Da4n4m79mWe0U1nhmlGJ9bWz
	MjTDXU9SYCeEtxMIBfxL1mX27AN2v+foI+WhZrphgl5u8zyLO+jfqPhG/b4FsM9V
	sWLS3o/HZ1jgRi/WH38jGHZnHDeYcqDGwPhycn5YEjcOFg/fPSLI/lgn+0kFzqqb
	5sBCvseAz+5TEfCZlWxv85VqvZISSPFre9dNw3r7UJNnm7CXqMRG3/Erjqc1sjCp
	hCRHrJHhiLe8nsPWh19NX8ya58PcqX6fFQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797350809; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TOLMVtdiG4Za/zv7renaD6sTSomQY6b8AVnniQDqXPWEVWJ
	qPVc/TlKfDCkNST4yOS0CnQTG83bmvTtaxyX94Fk4MGoDm/UWS3laBFZmoNvJkvb
	3I2ZnGDnENQLNdbE9ht+tvLlGjVq1lFacSfiZ6fEQ+ir8z8j2azUWAd7Ez0tK585
	+JQiN3Joi7exdkfnEB0WgTDi93+VMdU8aDmc5pS+nJEIOFda2HJ6n3BxvnN3uHHw
	zmWA2VX7yGemYhIpyVA5cHQfwrv1CDR0E8UjhYLHm/vQBmMvwoNizgiRgHjHWQnU
	XhFcPAM2XkchGgRSIJUclD6CFqsnuEahjulZJXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vepdSQcCkiH2GY5yuOuHIfrivdzI0jcIKudToi21wso=:w2Juwn/PkTRxzR35lXNAmhnN8z7aTfi8foMG1XgSnqI=;
X-ME-Sender: <xms:mWUhax1NekxVrD3IwEL2ykZmgUJL4iKwU7NVCqJb8-VWXe1uPlslYQ>
    <xme:mWUha_GjRRG7yJDnINtFuvfuY0ymhGkTYJcBAONrv24sQpdWBYi3ffAK3h4gW_Fr0
    Ypj4ZOmYQtJ0VXDqb3sJi0ah7JSTwXfYqfjIwlSZr5mR57UIhABfxQ>
X-ME-Received: <xmr:mWUha25hB3pImbX7RYTU3NEupyDeLmIJLG2OFKmImz9en1s0ypGExhDbNoqITey0mPtpsA>
X-ME-Proxy-Cause: dmFkZTEKEbi4BAEd0NoP8uA8LxPlLs5NPP0zhD3q9G+iyU3dlakhs/n3s+2T4h4rixs516
    rAJp3LxByH9tUeEMm7WvSwwa27Gd5ZP0FL1BgccGhBzzmDjHRIqowYUpUulNVQ5PNPFrg6
    hSH5hUh5QuT2udszgDBY4alHpTyf96wBvGszdXUy5goe0jAbNmQITqAOqyki7fL6uI78WZ
    BILvpKecbidhnOm4cQxKSKic0HVM2bbopQW8DW+hvrXznYKKW1GqdFWy4CL4Fit+tDIKea
    tYNL/qkgVKkrOm5FXNEMUmUqq8CkuHCVMj7g06cDl/CgfGIiPksNeRNo/4MQW4ordLPbIS
    Yulf/pwnTN1E1cqgucU230JNLa666BG3i4mkAjlu4SbfERnLO8h3Usvigj3i1aTRUUfAA7
    f31Fp+a5jedROKszO4Lg75D6cxZ71vkvDMhW6P8ODVbqt2nO1pnPyH/XchqT1AVKgzGfm8
    cOhjNy/ZP9PZl3Vi7/spRCdIYRgY05g5u06/YEW0W+vszTwh2lHbxQ9vjmqgYmUzYmx1B+
    FpAm8hWvduaTQqISRjMZtmHRX0unILXYZdhOmOpuQfQBodnCQmgJaAcCFQUVIvPL5iONWh
    uZ4DDq0oR8GlZdzKuSF65LwAwDoqWmNiREDyoHyzVGH5HBT6nWn5Rs2kjXoA
X-ME-Proxy: <xmx:mWUha9tdNaXxajntKkuA005l_TA3O3FAGvj-6hlatM0oz-aUlQ-FxQ>
    <xmx:mWUha_7tMGcTFLeq4crRpbgTSMtGgKtk0w2t4VPmFOom6O0ZFIo6Fw>
    <xmx:mWUhawXXZd4oBjDE4Urg_sias5uiXiIFuGurmS1hmsSo50uSzjzSZw>
    <xmx:mWUha58eEkfw8uRiye8VZ1anpo_cjuoqBlusDxIAV2jkwtT4XN21aA>
    <xmx:mWUha0JC0byi4k5dPpCZWKV12Lp1gjfxldjejIpVjwGn0fst6c2mNZDX>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:06:48 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ba0f0f64 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 16:06:45 +0000 (UTC)
Date: Tue, 15 Dec 2026 17:06:39 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 2/7] packfile: rename lifecycle functions
Message-ID: <ayFlj6ziB__7rvr7@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-2-bb8be4aa552d@pks.im>
 <87cxr2r2sx.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87cxr2r2sx.fsf@dev.null.iotcl.com.invalid>

On Tue, Dec 15, 2026 at 04:17:34PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/packfile.h b/packfile.h
> > index bab9931d00e..95e91e48864 100644
> > --- a/packfile.h
> > +++ b/packfile.h
> > @@ -180,7 +180,7 @@ const char *pack_basename(struct packed_git *p);
> >   * You probably don't want to use this function! It skips most of the normal
> >   * sanity checks (including whether we even have the matching .pack file),
> >   * and does not add the resulting packed_git struct to the internal list of
> > - * packs. You probably want add_packed_git() instead.
> > + * packs. You probably want packfile_from_idx() instead.
> 
> Well, upon reading it again I was wondering if this can be read a bit
> dubiously? I mean if you say "does not add ... to the list" and
> "probably want X() instead", would that imply X() *does* add it to the
> list?
> 
> This is probably too much of a nitpick to warrant a reroll on it's own.

Oh, yes, it certainly does sound dubious. But given that this is
preexisting I'd prefer to keep this as-is.

Patrick
