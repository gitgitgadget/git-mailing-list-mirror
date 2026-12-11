Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976984;
	b=nvQAqfXk0aHCfBrGY16cvtWS20Fw8zoEa7BYV3D9Cbj3Tui3Nf6/QtFSnEyWicVpSVyw
	 sLKuIsBjAB/6u9VsLIVcbw+rXVxwujAn2syUvkn5uoS5Jc/h7+RTBP/KwUJHlRJxgIybS
	 Qk8LuCsmXFlAAOIr1ef5dsgNmgWwLhh3nh1ywSJQ/GvC4rs0Qp/BqWky/BtaDYWGjuuRD
	 FH92CgHRTIwQ5JzjXiFTZKPB0k8LM9guehBvyna/QEs5uGFZRKwx7yz8r+JfZ3zc5fwsk
	 I2CcFIPA0jNDR9Lluwg60fqmFSdKMV3wFlz6yJh0gQSE/DO1TALNOw1LV0d8gT1CT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976984;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2nbdyp36rR9T2iG5GBeTtIXEac4yrJlh2BBaPD2b8xw=;
	b=5GyR9fQ6BMzqyhSYFT3ML8xBOr2Qm201BLcqERi0Ny2Smbe1f/j72DCTro6cgRuOXjiG
	 9bnMTZhXFvzTYDfSbmOID+vrHAT3IXo6Or3yR+HKSU1lLZ5tJ+ZXyCO1PhxFOQxCcNaeE
	 chId6dXmwrjUdgRAbTBaDyMiXYWoAUzWbPrYE3tjG8nowWK/+/Gl5kQaczhUhoUGU1+GH
	 WBuHs6/dbWF16dtfyFiMLkbmjrC0q1heAuRRwsmAGrlw1o3N2zutgIXhUhXj3cen+dwlk
	 5Xv/UNarcL8Lq2SU+4VY9J3KWCJ4qo8+BfdVg2v34ya8be6Y+cRgfuyENTeZuleQFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=c0WW5wLq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1sHLb7Ku;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE0A606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=c0WW5wLq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1sHLb7Ku
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id CC528EC0B89
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:16:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 03:16:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796976982; x=1797063382; bh=2nbdyp36rR
	9T2iG5GBeTtIXEac4yrJlh2BBaPD2b8xw=; b=c0WW5wLqYv3uFOGnb1qkcK+kXL
	3AXNTivPRYDn1PHp0eWt92Qnja2oJFUZ0XTHKb98Ljq23+q6ox3DRgLpN3COvIZB
	cibntDIECaJLEYdFALczgNelTthzjUuNaY9H2YKb8F3Ag8iIuZ+Xu1SUtGiSs4Mv
	2dzB/0n+GnbiE+zZ2EsQPvAF90SBRUNHx1YtDVHN7c8YO+03Bj+LqVthcYEAmBea
	tBN+71BIMJM8IS8kbnHpq4Sf0Scw+DMKshN3iWA5Q5xviDAuC9x58mNQ+Ovy5/r4
	dKdSXPIkXcUj7FhZ+72IVkmAc0Co2/vz2Nhm7QnMs3hXisglHGyVYCVVYpGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796976982; x=1797063382; bh=2nbdyp36rR9T2iG5GBeTtIXEac4yrJlh2BB
	aPD2b8xw=; b=1sHLb7KuXWh52Rzv1VWKM/Ydu681RzBPanbCdLg0NobyYAMH+kH
	8bK0TetqwXN+Pld0/aSmNCxhdVeLxJYK3714QF95g1YBQczpAuobTGKCLgmggj7W
	zzo92imT+SKbDpizIwUZIAlxl8a25ZMC35c2wxvrq1Qh+XCekV83g9CHFiafXBM4
	ZH66JrT448QQk6b/TG0gKnR8XKwMXn7MvFCUKJZOZ6e8qbv0C9RwmYG2B052F1fs
	3GSYciHwnIS3WfOMhqOwsnca34VllGqgOgUCYFSQ6S01B2a6bj4zFX0Di9va43tF
	fboifIVsBsjQR6Fl7P1Nmu6sWu9udj/LxFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796976982; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jneDBrfuUZ5B6W8lUkb34LN11QgeY73ao+aRrMnF7aeAtcs
	CtbAjw/gZ5r1f8u/OOLWNAjs02eCEUHl+1Er2B9nVgZRN/7iFRCjo/h5jgBsRNAa
	B15MyFVYBLcROIT4GP+9vwW5vmNO/v2BN+0oPJ9o/gzenc1UvlRW5sWkwl0bExFW
	8XgpxDKy9pe6bZyHBZGL/HV4fD3lyuSVdg85VZ0Z7JrgLMJBQvZGhMeLCnqeoXmz
	7sgCw11dEe+p7T8BmmaGCJjIDMumgSOoJyQCiPDK2UvJmbkW3NvB99td51+5sG2m
	h0xdBZTbyY0sxMSH9jN0avsOe1pS5EtyRbnAvhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kpHcxrW37UHzjnQ75KBut4jE6mU8vBZUtJK/qUCYH10=:Y9y/B6qdzLWcrk12BMEX24re/RvB1uGHiKxgyj+dwrs=;
X-ME-Sender: <xms:VrEba-tXAls0Nff-TI2NtXPwqFCnA3AABUeVyM6cBFAOCbxOigqimQ>
    <xme:VrEba66IcmMO_tnWIeJFHmvHjF_kB99lYAOkbocq_Z3ds9jOqAajCscCVijQFAnek
    R9bg-HUxh7wrgSkAWq_sIZLfMdCPwh5GO3InXrkMNPUA7taHQjNSiA>
X-ME-Received: <xmr:VrEba3KOdlc1s7p0cRojA4jv9DVEOSAcWHlOTP1ORhLYlKn8GG98jA>
X-ME-Proxy-Cause: dmFkZTFQIu+ZTJvovuWuKBtP3sG7/6OcawuUBplADcCa3vc2vajH7OG0TRNX5GkxyPrc1e
    gf5aQhV5k44ACl/6W1xz92x4fxtXVmVDnmw6ATOFN5ymC3tLCfgixB9P9GPDCzBWiKORcE
    Vgg7nTNhRu/GKpvCWU1w+cfMP6/MTGjLDT82RkDhVmdAZcoIidRO9DdnztLJZrJixV6fwd
    Dx79J7sjnkVpNVLBpPJzUhLznS0yRQk2Uo1Gvt91YwUIOsq6BbxD3fzrUKRWktKYvoePZF
    dfSJMxr7wiS36msugeEneKAwY8P2VbxRuSqAITJoYlO4DXzNk21vectNgPcrD8dSjTyUNr
    27xkLFzwVVgfu+MraYdM2PejR9K4QRws+z1lLszpbwE2yPufg+uJmn8pJ/AUFMR2Ml947R
    VXicxteYGevvKc2EYgipbABX8aygxy7iZfTDT5h6auUCQLKzCWQRdDBz9idwvIRpsOLIqK
    Ur0Ns9wqtfNxtl3Ihi3JbLZsekLJThjd2YLyoRjKXAn2Sd3qPS0byhCfGcFzmFKcnna77G
    VNvga2WBRIGfTxVirobyQym6pNBE2e0qBI7V9/72NFbEVEEnJ4BeGs4dFCaYMFT4eWQDe4
    /3mRYhd9lZ+lHuLhJ3pgh6dZOeqrgLzZOn3K5N4sT9wGpsyiy9pEJN4x6m1Q
X-ME-Proxy: <xmx:VrEbay6WV9fk63jdt6jimbfMtjswVe_XFJ2UKdO6xjLC3_h0cN7IDw>
    <xmx:VrEbayzBASJ_4hFrzIrQbI5fWBR7LmFUEeAWqRSqMrn8eltCM4LXRA>
    <xmx:VrEba-ZIblW92wqc9Bu4IeWyxgILZDo77us0tFde9lfjV7V65GCqtg>
    <xmx:VrEba8S3TotYUFjzRMFLKgXpn8_EadLvHge2h6ajktPlb0YLoksTXw>
    <xmx:VrEba26YcnkEqJXzyga3aD-_PB-6BqsBVikGfCfPZhUXaluF3gqaOorP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 03:16:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id caca9f95 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 08:16:19 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:16:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v2 4/7] fetch-pack: de-globalize handling of fsck config
Message-ID: <axuxPYU0qnt26mAV@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
 <20261210-pks-fetch-pack-honor-fsck-v2-4-d6e98cb12fbb@pks.im>
 <xmqqmrqchcu0.fsf@gitster.g>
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
In-Reply-To: <xmqqmrqchcu0.fsf@gitster.g>

On Fri, Dec 11, 2026 at 09:37:27AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > -int fetch_pack_fsck_objects(void)
> > +bool fetch_pack_fsck_objects(struct repository *repo,
> > +			     struct strbuf *msg_types)
> >  {
> > -	strbuf_reset(&fsck_msg_types);
> > +	int fetch_fsck_objects = -1;
> > +	int transfer_fsck_objects = -1;
> >  
> > -	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
> > -	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
> > -	repo_config(the_repository, fetch_pack_fsck_config, &fsck_msg_types);
> > +	repo_config_get_bool(repo, "fetch.fsckobjects", &fetch_fsck_objects);
> > +	repo_config_get_bool(repo, "transfer.fsckobjects", &transfer_fsck_objects);
> > +	repo_config(repo, fetch_pack_fsck_config, msg_types);
> >  
> >  	if (fetch_fsck_objects >= 0)
> >  		return fetch_fsck_objects;
> 
> Making the three fsck state variables local removes the subtle
> cross-call lifecycle from fetch-pack.c, and all callers (get_pack(),
> fetch_refs_from_bundle(), and unbundle_from_file()) pass a freshly
> initialized strbuf and release it afterwards.
> 
> The final "return 0;" at the bottom of fetch_pack_fsck_objects() may
> better be "return false;" as the return type is now bool.

Ah, true indeed. Will fix.

Patrick
