Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251132;
	b=MvHydcrqOj/cIxjW/eIk/QR7udutBPd6UUw4brdnhk3N5gV+k3rL2RDjtvTEGJVSb/TM
	 JQe85Q0QUgWWGuhbMwKxkOHEuUMeHAeNnVysBnoJqykbsMBXLtnt0k3FwW+R1zdqZJyoY
	 8TgXhx3XRpUQoaqx6qpYU4RNp4OywIUVRoASSuo+KHWVaijMAwRAQR6q2pxpqUfD9iEEd
	 efplxtkWTFDzSvOBg7OMQMsEV/HVFZuEXCGe8Z6KA6OBYL+MHMTpRIHmsdSRL2jYBtRn2
	 /nBrcknSblpZMm/K7AbShhXmTyvI9DttPksE6rOvO+YAFABKvkHRE2un9p6f3VTIqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251132;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JOrpn25A4ok+30MRKRWAXxm10Jhbc59Y/YLME9tCpkQ=;
	b=LT8nwg2NbKLZOMArIx0WnRkBIEAlcv4ega0O+3lZG/1pwrOLRkMAiKcdG7m08x9WN8UT
	 xT0l7J1N47BZoN4ar03TeLLUBlKVJ1yaF7HqGndub9lN/rF9fVRyq5I/HWuoOiMtyg6d1
	 R2rBoD97yoiKdKlV0N8fgt2z7buif0JeZuascZcCAFq9soNn85aUHhTVqhHCqTFyChoz/
	 M6A1uCNUHcQl6UyfYnfjwZ3oTqXuXcPojVdUUC1EzPEK+gFsj6FrtJ//Fyk5oLNFInrj6
	 5thVjDZDHCzcu4sMhdEzDoJTH6BFLNpitbX3EA+2DaDw8xgOOtOzWCj0n14sV//cmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CztlmROJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UBlouBAJ;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409A6606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CztlmROJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UBlouBAJ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 6EBC9EC0295
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 07:25:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 07:25:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797251131; x=1797337531; bh=JOrpn25A4o
	k+30MRKRWAXxm10Jhbc59Y/YLME9tCpkQ=; b=CztlmROJnE8Jwbn7nKXXXQjyOu
	V1A9hKbbfXDd9d2iBebgjN4rGw8oAymhizKN1FIbaQv4jKMdDK6/nHEKRGEseWXU
	XihSKC9SEvasaLnrII6m43adTGXqhSndLfFmcIuqlGAWsgtwbUNwo83WBOJohset
	P/eNbeqD176nWL0VHqbRmfCjvILdOBLRWqhqGkvdMIU+C6kkmSfuM9xHdGV3cIRG
	yWUCEcl4OVNzyJ0cnpoVT0zAKRk33eadsBMhOXWc7Wf5KtdcT6Qf0KzCG3+78w+O
	wI4FqgAqkYYU8KLMgoIIgUOwpHwjYmTYjUeWQbVbTQ/+81MShwseeuS3ZQKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797251131; x=1797337531; bh=JOrpn25A4ok+30MRKRWAXxm10Jhbc59Y/YL
	ME9tCpkQ=; b=UBlouBAJbZ4sbvtyDGMrQ4CIAKUWxoIGvdmKk+DpyU8zVX8EyeN
	9gax5VsPb6CJDimOZuFKzqbTugMLgSWMl5ct+AfsfchUFnOfrmurRcqj6ALwK7E4
	IsA+wWHcvfrpH8Oyo2UuvF8oPY+VVilLpjvTgzuJADzeRz+uwKtFwN+dFG6TsaG9
	eKOCDN5oiUelQLKsaCG4keXsparesFESXYsk24siJUCFAeBm+KFl4VBVDDWB93io
	VBED1k8OwrVdd/kMgbQK/YACVG2Ze6vDP8Mr8IAHwAtNSRqFDzj1i4IMMALnyY5Q
	lCqeobbDpVKP2il3p5aluUfpCzJosg2qZ0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797251131; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nNqBs6fXEzYSUIvkRP1XQKb/KX/weSZcaJvOxS1CQjkYJkN
	h17FAnGhZpkFc95TfBUQmzogLAgs2IKkG9tm1V/QYJlzhEkQtSISY8FerLyGCrVy
	JYAlgoG3xLyw1eV8AcgT4hD1ULaAVX4rRIEPdNmfJWLaV3cge0pFkfCeBUH3uTKD
	fRkLurHaEEh3XMQxuJ2sGWB9JBYGdJbPi3IiMP78sPI8CmZbPO9M1AlFVDZkclsq
	Xwf0epV1lLni0mdlPS6aV0pp2IflFQNtLwlPpH5jf6IIdJi/yrM0cvNWkKpdVLjI
	hVkHfJXcpMl1lvVwRAo4XEyyefXPZW+by+JfBBw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XNw1U2MXI9wUJvzrTeEzxzVjyH0VpbCZd4eypPUIY44=:TOn+dtJXcAqDWiTSNHmrhp+oc+Pu6aZmQKeLBIfA1t8=;
X-ME-Sender: <xms:O-Afa5ZcflrVK6MWsgCU7N7mqs1r6AeFAjZM5agLi4WqQ5EKVOW4mg>
    <xme:O-Afa30nFi8n3Pd4-r3kQYjQKQpnAxq9HjTx6abYbTZOBbiwD_Kc11bAgCCfNCCQN
    RlUkF09NY8EIO4i-ZuMhZtTIpq7gYZYUTceOg48zzlL0QeNW1iEWOE>
X-ME-Received: <xmr:O-Afa5Umo_VyoQCscBFpLpZVyy8vfZ3pMx_vo7pVjYxAwrwL2hQacQ>
X-ME-Proxy-Cause: dmFkZTENOBMPDVTVFUbq+P2LiCf9vLzTpektRLCMx2wcVSU2AjyHIphokmqnyFl2S/I4j/
    9JmneE5+RrQ6dbbC3pNhJy5uGgJhYRktRe80ugiODRaQ4IhpITAXxbhZx3Ltm4PxLVPEiw
    baQxYMHm4+uRKfMyccOlvPmUFiltHKNNeV8zFjSKs4e12vSgzUlWHv+P5DVBj7obL3j1bP
    k/lCvNIZzid1abM/29nwEna1XsIUeY4ipcvadBMjfDLljoOe7NVHiHQvFFac2W0jTv+Stj
    nUoTg4/hFBEZq0iG8fP/1TdgtsmN20EM+ZatSuh9PqSpMescBgnekPqCf4zSbiGV1GyUHJ
    Nd5V1tbbRNp1IzamEUuXioPHaYJJQW1aIAxPoA2nz9vcwB45FQ9QyiYGsNyyklrfT4WVnV
    0QbiWQIR0oMjFG7cZnmUykA5m1ZANqVy+Le2sHphwVmstESHCsc//r56kM9e5o69+vGcy5
    etawDv5L6pHrDoWfZNgK83aWjDmYXzOcvghsoUj6ju3OTx0IKeUaTDbMOlx3ToKJjU3eMy
    FtZ6IDMNp0hzAe4tHmj9zHVpbVy0WzCwtdkzdNh6k318uyTPd++qA9/dVK+7seWg0AG0YJ
    NbGcUV2K5hFYwS31W+1t76GxDDvMizlRU/hNTGtH5O1zCb+AwwuHnM7NjYHg
X-ME-Proxy: <xmx:O-AfaxXPR9vqKKk5dOteCNn0Z3P3MX6D6eG7WBa0KRzGD0s-b3pr6g>
    <xmx:O-Afa4eFXWlhj2dz443pHz99umNZ4zjosl3TsdNPhB355uH_dMZ81Q>
    <xmx:O-Afa6WlzhcJ11CWXBsn5Xjg382rDJQ2jNMm_6mQW3WnVjAR7_tkOg>
    <xmx:O-AfaxfPvQOZzpxZI6WOF_dErdNOGS13SPXExeHIVsZIzx6RKMd3uA>
    <xmx:O-Afa-nMKevxU8mCPgeE7CK6Ck1cPDkCxv3hCX28WAFOZ6LpCTMN5VtD>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 07:25:30 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7a0bc072 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 12:25:29 +0000 (UTC)
Date: Mon, 14 Dec 2026 13:25:24 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Jeff King <peff@peff.net>, git@vger.kernel.org
Subject: Re: [PATCH] fast-import: explicitly disallow "option git
 allow-unsafe-features"
Message-ID: <ax_gNP-t_3_rzQII@pks.im>
References: <20261211182001.GA179983@coredump.intra.peff.net>
 <xmqqjylchboa.fsf@gitster.g>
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
In-Reply-To: <xmqqjylchboa.fsf@gitster.g>

On Mon, Dec 14, 2026 at 10:51:33AM +0900, Junio C Hamano wrote:
> Jeff King <peff@peff.net> writes:
> > diff --git a/builtin/fast-import.c b/builtin/fast-import.c
> > index ab5d2a2344..b0bfb529a7 100644
> > --- a/builtin/fast-import.c
> > +++ b/builtin/fast-import.c
> > @@ -3888,6 +3888,7 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
> >  	} else if (!strcmp(option, "stats")) {
> >  		show_stats = 1;
> >  	} else if (!strcmp(option, "allow-unsafe-features")) {
> > +		check_unsafe_option(state, "allow-unsafe-features");
> >  		; /* already handled during early option parsing */
> >  	} else {
> >  		return 0;
> 
> If this is not called from parse_argv() anymore, do we still need this
> stub?
> 
> I guess we want to silently ignore "option git allow-unsafe" in a
> malicious input stream, rather than erroring out with "no, that option
> is not supported"?  Other options like 'import-marks' are explicitly
> rejected with die(), instead of being silently ignored, thanks to not
> being listed in parse_one_option() here, and a slight inconsistency in
> the behavior is a bit annoying, but at least this way we won't break
> existing streams that have malicious "option git allow-unsafe", which we
> can argue is a merit?  I dunno.

I was wondering about that, too. From my perspective though, there is
no reason why a benign user would ever want to pass this option via the
input stream: it must not do anything without "--allow-unsafe-features",
and it's a no-op with "--allow-unsafe-features". So with that in mind
I'd much rather want to die and alert the user that whatever they are
processing looks very fishy. But I think we should die regardless of
whether or not the user has passed "--allow-unsafe-features", as the
option doesn't even make sense there, does it?

Patrick
