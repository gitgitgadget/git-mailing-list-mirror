Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409603;
	b=ZIjn1y0DMAx5CKMmLVlE/lfCPM5OhPLzV2zlOhsssVOT6kdmH55oX9UCfdvxVMFrFLR5
	 7CGp32cvja6bBdXLSXeVU0sKBbTTg8UPyXJzybr2+SbrR7nXhwADV8B+5wQkzYS5qoGDZ
	 N8Gq1oDEVj9VoMs/CN8PxfPL3cbKsNmI7EBf56Webalmg9+OkgywgUB2zLlmoMVSTV2Zf
	 GnImIe1sGG/oJNh5wwxGo9p7vAqc6k2QyuGVpMR03W6Otm4kqy/AYBNwnOlC0eoZ4rawm
	 R44BI4vB2D5+E5AyzGiscnKt19qG6pSRrxlabqRFEcZgDSppqBYrNMDL75wY6Ln9zpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409603;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LAEBTK/lT4YuGWt2KqLf8M8mQMflguOdVsAJt5G8dYQ=;
	b=qa5LbTu2fd+C9THpzCRnz6PnnlCWCcTtRdoKLSi+CiddNH1+B/hJX+4BD5LR5WLsBoNY
	 /4EcJwzlrDVf8+aPVI9bY4mu15dPaRuZVTl4lwpBzIXNQGL/uOT2r5wtprDEpSRCKBTou
	 vGyggElq6p+CZ3tN1biId/JtPijxaQ7eHXR4vOfzxThA6xsl/aU7zb9JgmYxG1i+UjomW
	 yP5CStfvPXxFtCEh+Hh9wE6v/ciV8yXD0gOiu3FIH+iBQ5cKWGlcfpgtd8RWNsP1ZVRSZ
	 62JerevyhGOuIWDWT/ERGwb8X4EPxOkQLVwBLo/jl3bY8tP4k3lNSBFgI/0ak3DJ8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ph1v1ovT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uEIpnKXB;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7BC606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ph1v1ovT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uEIpnKXB
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E337A140008F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:26:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 03:26:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797409601; x=1797496001; bh=LAEBTK/lT4
	YuGWt2KqLf8M8mQMflguOdVsAJt5G8dYQ=; b=Ph1v1ovT+ei0QXdrtGuXYgUNeg
	V5+g9h0vE2EZPXNUh+vABprQyOiSPCE+7mPatSzriM8LMkgpj9oKjO8+j2b0yjPe
	ywMhrrhuAP3dLRiPl5fHFroJvaTrFsUTwTbs8cm5qnsh1+w0LTpSY9MDSDuW2ElP
	LkpI/XJYBeF/pFMo5+jVy4YVjQfSMR+/6k3oSZi6ty9are+Wvll0DZoBqHjbuefh
	SjzXJylWEmgfv+W691mZE2nacfA1MxmqLwTW1J6NSA+/yuVknx00i1Ikluk32HMb
	fuFoTRA7/uk8Ac8QRsD323Z/vBusS6/flEuD02sRVkwnVkycQC/bOoWPHP3A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797409601; x=1797496001; bh=LAEBTK/lT4YuGWt2KqLf8M8mQMflguOdVsA
	Jt5G8dYQ=; b=uEIpnKXBaq9oyzvggkEwU0yM/hq9iplrJLbt6zAgIxF4KgsYxtG
	AEbqnEOaKqePWSXGSvLAQprufZPrecJmkZpkdpcmSSMg+wvFbbiHzS8N2g8VSAOo
	mXz3sBqIzQAvS+Ae/4uKiL4NoeVe979H9nL0c7sD4Hjves+R68NCGYpLyYHsXHmx
	9iftYcIEYiamH2UdcYMTLMr6PXVP8sdESooW4ynUCzp9lWAWGfHTclRZ+IY/Nx5l
	ijTkQOxqLWiHUnr5QxE4stzXNWOFP3PTsYz75vj6vI/9Kfn+eQtZlayO3ev66vyu
	xe433g8b7eNwWMxrTSSkX1KZECSPW+jL4xA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797409601; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jS+BB5Q0i2pFapzDyi13HG5DjRP34K1inYdmAsSW1i2AXme
	JEEX/zQGCbHFGWaR3n+V1bxyKz2bsc9uwn6v55fttmF6WT9VmDY1IC49VsahQgRz
	2ftWYy+HeIM0CfPuQ5MgsjvpOGR2RggSn2NwoDVVPqUflv+bpCd9id+E2VrnsJcY
	S9pl6DNC25rDgu7X7aJqBd8OIAscBV65TjaZ4Fo5cdOayIbJCxTk9qgnVnMh6zUL
	IarvEBQonhS9bXhVSg1fpZHrY35TSiCg1MWFyByA++TmFzAmseN8EY07emfQMZTJ
	3O8hfqVq1b0IrMIAraQsAIuspiiUjURGofql3kg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PWr5YeE4n7+PDChGvB70rRcIXlNST4/Hck4SMtVdfNw=:YEY48S23GoRnluts+yjrCnQzwlBfK+xoy2rtWPfDOJE=;
X-ME-Sender: <xms:QUsiazJ_9u-LokWnz5DkTX1qOBGRo3lTzpm1pqAaVJKuSJULZ0YWKw>
    <xme:QUsia_luFomeLSBiu2Ef1M_teF5ok7IECDsX-Qv0rQLKM5yr4TrPmU-qp2QaDNHuK
    AjCkyvr37oo71u1UsS5AvJrRrMtbk8LFbzvosbpdCJulfkIdavhUc8>
X-ME-Received: <xmr:QUsia8JluqWUEpazh2UaTpcR8WQcUVTVyvMP907M6XN6DijIZ8XMFpvVQElyd2Qw0BXOyk4>
X-ME-Proxy-Cause: dmFkZTEuuvGdc2kA0H2zOJHIo+ieBSk+iPn7a+IWLZBHHKwZ6WyyPMkgxaSQu+UwimpVxj
    zOpSvrcN0wy7oZ69oTK8+xYKGmy7zwO5IDvjm6xWM0DT1WM11iAkq04B+NpurFqUpAHP2l
    8ikWFlFig3s9jbefSQfplVMR/C4sL55OpWKYxZFCzV8Bte+FxU6a7wE2+TSeX1LoQOOKZT
    zH7iBzTAxTL1H7MZSZF0fv+MhZmqWv2xn/OeCAPWsup5qjmXzTGc+YTgyITwPGOmwOcdzi
    GgBUEMp2CBp9T0AVLkF3QI0WT3GdcnI4yyk2vv8//ByclPEfiK3sivJJsCoCXQPDVCz9IS
    vhWxzGPlhcGMsCgMnSlr6jPzrpnB5i12BXsw6zTA+CVQXGJZrA9AnP5e4b4uEMheXPVBfe
    yKwmVojnPD17IxTgTxlS84oFV2VynMuR9pGhyXFxTeZwaV0I/V0nV2nfI4nz+n19dqdI95
    zo1TwtGMdePE3Fb4G5Lh8fZpGTg0iROGViw1JgTeCRVEjb8VQ0wPcDKhELUvDI1BaLDm9K
    edQFb87HsYvRZ+5OByXHA6d+qVHJMUKxdxLehYioJLm7vAeimeKnd5i/FZbTBYa6+IvUNI
    zpoN84lkN5RfAjJDw+tJllUNleqk3weCI1uc6CZdPNsVxsjSJgk+BkSsOT+Q
X-ME-Proxy: <xmx:QUsia85uF3kHLW3w8OrwXDMPCRwofkbcarRQr9e7I8CScfvRXhJECg>
    <xmx:QUsia41gn_V63EBSQTLjFLU_h9zSH89fIzKzY4haCaGO9ypopUEnsA>
    <xmx:QUsia6dAnxs5A-5HrxRSU9uBNh6O1hCNvLDc672DLrmiJ9HSrACFJg>
    <xmx:QUsia2eVpkFrXJ3hRq1lReUzlc6mmOTaU0-678SDrZ8bl81l7-BCkw>
    <xmx:QUsia7nix1VWBcQd27YCqT2kVmBSo-RKzZDa4KVkQ3jaALj8YVFMW_Nm>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:26:40 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 67d31839 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:26:37 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:26:30 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>, Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v2 2/2] fetch: make --prune-tags clobber changed tags
Message-ID: <ayJLNq7NctzCbeCt@pks.im>
References: <pull.2200.git.git.1771187016.gitgitgadget@gmail.com>
 <20261121214633.1523706-1-orgads@gmail.com>
 <20261121214633.1523706-3-orgads@gmail.com>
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
In-Reply-To: <20261121214633.1523706-3-orgads@gmail.com>

On Sat, Nov 21, 2026 at 09:46:33PM +0000, Orgad Shaneh wrote:
> The docs say --prune-tags will "force-update those tags that differ",
> and the option help says "clobber changed tags", but it doesn't do
> that. When a tag changes on the remote, fetch fails with:

Hmm, it indeed does say that in the PRUNING section. But the
documentation of "--prune-tags" does not mention that at all, and to me
as a user that would be the first thing I read.

>    ! [rejected]        t1         -> t1  (would clobber existing tag)
> 
> When --prune-tags was added in 97716d217c (fetch: add a --prune-tags
> option and fetch.pruneTags config, 2018-02-09), fetch always updated
> changed tags, so the docs were right. Later, 0bc8d71b99 (fetch: stop
> clobbering existing tags without --force, 2018-08-31) required "+" or
> --force for that, and --prune-tags was missed: its refspec
> "refs/tags/*:refs/tags/*" has no "+". That commit doesn't mention
> --prune-tags at all, so I don't think it was intentional.

Hmm. So reading through 0bc8d71b99 doesn't necessarily make me come to
the conclusion that this was an oversight. It feels rather intentional
to not clobber existing tags even with "--prune-tags". Based on the
commit message I would expect that `git fetch --prune-tags --force` is
needed to both prune local tags that have been deleted in the remote and
to update them in case they have diverged. And taking a step back, that
would also match my expectation as a user when reading through the docs
of "--prune-tags".

So maybe it's the PRUNING section that is inaccurate and that should be
fixed to match the status quo?

Patrick
