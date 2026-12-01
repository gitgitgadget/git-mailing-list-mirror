Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128501;
	b=q6vTn5gsC3Ott+F9c9KsLZFIn3NjRxTcnKff1LAD2QXzmVHIw/1iBPoGfEfMGEV3Wl4b
	 OuBAjLMn9eAYpEzJH6ALVxZ6M6P5cu4JCQOi0OVRh79FIbctrZtyuhNb01o/bEGQaT27+
	 mbluWgIlej4RcPTXxsDkU92Fhk3JcRSGax3z9kgOYGoUmPZvHQDsB5JCTogRcH6EZQ3fs
	 LaYKRNspKtTd4O8xyLSePOv0iUYvGa/hl9cUiq2Dtb7hc71qJU0K00r+3DCERY0jNGdx4
	 jJJG2cb0trG2fkJSNpXGcqdPOipRXTQDo3DEjvGd7x3WfezmhZAdsrVfieU+hL/0Y9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128501;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M2ZxV8LBmVdWRGpVWCiNoEkOpQufWFZQzoJMqi/ZNlo=;
	b=wmk9s0NVm47y1+Dr3RK11bstseNo0Pl0oFExy7sM09sbYrTlNWlgQ6PngENvLFtpPfLC
	 u85t6VWEMX1FU/oLR6zvhsgC4luIcQ1HkyePLC3xXI3wfVCDUh8pavj+BA7Ezulrn1Ty+
	 1nNPwboNsZrcBal53TGcVHcNYR4REkMFdvTU1Jt/Y9g7TcMDzrfXEoqPmk3WC2NcOkI59
	 nT3zzXQm5fULb2lcYwloYBDuirN679ypBIKC/+bZQyxy02w576GMmQcd0lNKYqjTUdNOK
	 rKKNhkF20wpyBXptVewdlvxqpwCcoLLpKFVcxlN0pBbMD/Qsg0qForPV+tFi3TXVDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=nGlwn239;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1pl9rD7i;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8B8606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 12:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=nGlwn239;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1pl9rD7i
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 429FA1D005AF
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:35:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 07:35:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796128499; x=1796214899; bh=M2ZxV8LBmV
	dWRGpVWCiNoEkOpQufWFZQzoJMqi/ZNlo=; b=nGlwn239SJgpmW5tvyh36FOAyD
	/uilAOCGajvDgAiIFtwy9SWSkf+o8JWiNGQgVoIz9czuOd5w8tWJe2/HFBUrScl1
	X1LI01FWZqtqD4gp4364A9Iqq72uR8EGSGB/E6lD5D7RmwIALYM4HKglV+eKjI+1
	sNxeFC9GIL37c3Hy0Jugkm1EA4KFLDewUgXzzo+kg+fC8/hoSzE4drxuxFVjY4rw
	7r+LItWUdVn2UKHBCxQNOtFyqL8ovv49mzlfnFNdOyjtImqB1t+Te4ouWFQcCZGF
	4dclCgo8Atp1zI0tGxrrLQcJ0hdO88a32BhJ945lWg1MstNcEWAyyGj5iidg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796128499; x=1796214899; bh=M2ZxV8LBmVdWRGpVWCiNoEkOpQufWFZQzoJ
	Mqi/ZNlo=; b=1pl9rD7iBfABgR+NhCMVBoESUp7ZFBaIp3t/MMQ7Rny0SHcCeDt
	DvBoSFlmQkNxObm5l/Rrnqy6IEll3dwIatc1naSyGHfIVpABoIAG5sOoF/boUY3S
	33/FsBHH2YXO+jxUwrj0K2r3Q0k4DdvzequA57R5/2jC1KGPD4BOsF8rKx0Ha2oG
	RhHcvbaJWoiaK6hgCq0dkd49f9WNOJ5cwKRCjTKdXExQJbrZ70bSwopOFVjQCJCf
	oH/SQHOZpFhTVo/dwBw3L3lxS6pysshpaRkrZUK/7T5ed07zp/PgcsstYpnP8rQ/
	gEN8+RBLKsyvFprEDubbPY/1epoWpJDpfhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796128499; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Qx6MGxeH67devwIZ1C0bGgRdTVRd+NHugP4GTgGQvnSUVaA
	l1VflFlNslIpSDXLilKo+IxXhqMtedncKsrBDY1KC5EqzUvYRP5JIZNdb6JY+5iY
	F9oqsCQF8vOn70hRj9LLupwifZYa9/+7X+18ZnqBX4FheG+/TYxLFn9BHMoPuBnv
	ucHmPNDmWj/GAiFpEoNbZ1UE53PGTLzSmv7DH5V1rgwPGjeUbeN1Z9XbKecxW4v4
	nZuUsbvYxvhru7NJcqgpH8pVu2ZpSPVessWN5q3UMmOmXlIrQgXW6yQcVM4XpMRT
	zCKyBOXJkpUcHdrwFI4jRCkl9h31QZxFPwO7aBw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cCiLhGGcoMKh2pYy7935VC7G4BQxSiTCjP+omKOMzzA=:Rwc1R6lwfjV1vq7ZpJW4i3j0wu/VDMVPrEKZAvaD1dQ=;
X-ME-Sender: <xms:874OazuqtywHYQTkGVNyXeE6tWKscmNQ81THDfJACEl8UYRrUbcG_Q>
    <xme:874Oa7c9t4jbBLJWOlGd37mSA4OFJDNXZ7PI4usMttLrlamjLuyzNbjKrKMJmF8lD
    DgpL9Lx-P3oFxqeer0NvlGi3ShZqXtYvun-MLB7Z4nnAcht_GaAS4I>
X-ME-Received: <xmr:874Oa7y-FdxchLVZVEDKJDC4rLGkaOaFMkvCwPaE6LXYAtlZtORDf0MVwRMEkyqv-GWNUQ>
X-ME-Proxy-Cause: dmFkZTGAQv1/S4VaH7pZw86De89upKB/XW5AKEtwUXC7qlINN2G1QLvsOj2uWZgusqgP6s
    Aap/+I7e8gYzPqMdjnD+QozCWNsIgfRvQVWx6uRe7MVyQjlXnyzdSXXzpc6RaMJdzSwT7D
    WzXJexy+oIpDAyziTczotc5TaYcoP2V4uLBmyghnbxcK9QuRlyVCm1DCs3rkbU/06qZyYs
    X+mIorxjL/B8lzyTtgqHR4JUaB8ji4z5czXxDSJ/puIgxRKsrI/nLFuJVY0dfLLRrrn71R
    ku0nPsvHyAVZ6p7ZcT41/NWWzIfyEYUAPVlzEUKmDZj/Q9I98DORw/7d2QvSSlhP/LlzP8
    1//KpA3W00Q90Y8KKE3Bo7Uo35frfrGP4MOTxzrZSfSbl+n0DXp33YhLIBzgbwMmvblqCo
    0eVyeynux7y6kHEcRA3T9Uz2NJfTw66vVP9eLH6lwKB+MCe0EUEZJ1z9gulBoRspydeqib
    tL0U4mFwS6kFX3wW7yaB1twiW9ZWJmccK/Mq4GS/2VyiVwLiT4eNUjIs4d5rsKaWAkaIAi
    0zigW/phWokM3aztwM+bwFRsJo3IDyum5rk3K0uPZvh/7TiYQnq8ERvI1i0lCB8OTNsle5
    IkGtmVqO4OSG0xLAFGXqaGrG601vGKXfHJfjeYqg0JdPk1nqdPQIMUnCxcbw
X-ME-Proxy: <xmx:874OaxEsD_VqUHxU0id14SQCIz7hl1nDGmnURP51fMq3iYVuBfhpOg>
    <xmx:874Oa_w--gMZk4mHGemlwYz9xJHlkkCRggtR5XQNAnYL0wKu0vsMAA>
    <xmx:874OayuHCW20dtazw80CDeDxipnRao27koqVxAV0Mq7tBlPtiRAh7g>
    <xmx:874Oa81CDmpVL0sO_QQraBUE4oCsaafPPCxhTJXy7uLZXPnNsuoRhg>
    <xmx:874Oa_QnmBfhUP-IxLYY6meOpQqbwiZIhMV2c6gXn5L9BBE2NIgrXXca>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 07:34:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 70a624ae (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 12:34:57 +0000 (UTC)
Date: Tue, 1 Dec 2026 13:34:54 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v5 0/3] bundle-uri: do not die on unresolvable relative
 URIs
Message-ID: <aw6-7tJO2kOwKL7U@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-1-aniketgupta3001@gmail.com>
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
In-Reply-To: <20261126115803.30015-1-aniketgupta3001@gmail.com>

On Thu, Nov 26, 2026 at 05:28:00PM +0530, Aniket Gupta wrote:
> A bundle list can contain a relative URI that cannot be resolved and
> one such entry can result in the entire clone dying. This series lets
> the bundle code report it and the clone carry on.
> 
> Changes in v5:
> 
>  * Patch 3: drop the bundle from the list when its URI cannot be
>    resolved. A list that a server advertises no longer reports that
>    bundle a second time as having no uri (Junio). Added a clone test
>    for it.

It would help if you could also include a range-diff between the
versions so that reviewers know what they need to focus on. Tools like
b4 help greatly with this, as they manage most of that bookkeeping for
you.

Thanks!

Patrick
