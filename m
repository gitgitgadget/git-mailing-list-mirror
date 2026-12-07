Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627459;
	b=MM4cizokrntEY+ddvUXTZOsPnMtyrG9THdSgNbkt53OzQXgQzn8UdjgcIyzA1LaX6uWT
	 c7tut5HBxl2TOQRBwQyVK2iL3styedeWwZlAR+XZ+y3xtx3oOYOH1+sR2z66phkriocy9
	 v0pGyIPrYYBdTLXBjgFcktjyY0jXiTjsKKBeSYaj3Okl9icMbX3+VwLuWMrjvD4kPPvzh
	 PmE2lGdJws8m0THNznhVrjk6+wSdGXql8pVqqMsukf2t7m3+odpGrJ+p1OdBy9iofpuQc
	 zIU5srehpp1w7uYLJQD24C9RSpdkwihVmFmcz20W/uSp8DsNgCV3ivSXoOpdK1gnz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627459;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kzCaB7G1lUDffWLHP/07v0rxU7NduNUbMGOssi0/O4M=;
	b=Y23oVHHsGj2nR71euUFQOU6KsGbX+mNehggE/dWHBs7ltYNUa+zBaNkJHmSlG6L3ku+2
	 iJcUV4Qd4koWRJJfVVIeQ741GzOLmH2k180VOu6fMgg07Johqqy7HWsD5TNWwZZ2VzUfx
	 ufZSaoa3JvSv2kuL1ZuINoeE2L1F4v8BTQZDhqtD/VmyH37EQ2UbmTcNgbfAmQIkrPOgC
	 Ihvm083E1McXFiWWuSpG5x3YAtHp4L6KjjAXNmj+G9kiZnz7JLNdUVbo3x1Cq00E3OByR
	 MVS0JZBiIqEh/X6/A8iDkyDFerCU6JfoNZq+N+7B29NyAwxabWPRQ7vq/YJbXLb122w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UpeTb1xa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aWZa0CJm;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E408606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UpeTb1xa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aWZa0CJm
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id C93581D00113
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:10:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 02:10:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796627458; x=1796713858; bh=kzCaB7G1lU
	DffWLHP/07v0rxU7NduNUbMGOssi0/O4M=; b=UpeTb1xai5Prbd5EgetMGxKxes
	ct+drdOFdoJgP9BsZJaeLbKEiFmpO1oCyLm9G/pvdE/4ub3fLwq79DiYENCjadph
	idQUGJO4ljwMrggGnCEmariqkD8WuowurLg6cvRr8gRA8wVNd7y9vKFjgxRhvhvT
	ZiMPt2JXUXpSgEuCjW4SLCt+CsEZIbNZk6RmngeWHICYmqcjM2e5rFrf1kb+wKiM
	Fv8s6cl/j8DrkqzfSya4E3jbfIZTyT8qzRQhTN4J6Dlzw3ugklD/IQAV+1iWXJua
	/EO4xETARnvhHshhdu519QmzO4YGpcUUaAfhPlgND2AfwQgkJHkqUN9ANKQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796627458; x=1796713858; bh=kzCaB7G1lUDffWLHP/07v0rxU7NduNUbMGO
	ssi0/O4M=; b=aWZa0CJmdJ4i3/iCgC9H0jtmZmOcjNVTQdTOyq0xviQzIKEtLvP
	0yvmEjFuiaPKGz1u+Jject0MZIcuLXpPbiqc5ywZ27YBFSyLZ6gJfpZC2DpeItyw
	zacUx89bYQJp9iyMosnU7T0ttWjRQnTnmbZY0lgptW5nqC2fg65rRh/3UpikKirJ
	Q+hrHJBxhvsXYose0KbqjTUV70YwSLxAv1PmIswavuBXATNHifQCHTEvVUi8bVor
	l5hiv0kL79fp878yOvhv/ZHIwACjEYU+wE0W5pbKev2/YG73xBHDtypUct/nKhPv
	Fbr6YtnnhZJKO/141z0BMufaSOvOThqOJsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796627458; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lJ/9AID1ikCsOuckPu0Ro9R+FeY5ilJF4fblw5RQrgUn4/9
	0x77dvtr6VW6LFmAtA4TCSkx0WQBtK9/5nvXzbA7l60UkuUUl1eOFCLG23wvv1gM
	q9EbuFssF+g8tpJ9KWtuyNfMUU4nCpsXZ5rvDA0FNQCrcRh9KRPBk3ujCOo7EGSo
	DySob/rBWyg8xlfxlR5hxscvOTr0OreO90Ajx8C35RqgLwyvX0TDmY7LGU/PVGfC
	xeTW7kOXkblkC+5IZ8qFxodayzEgIUbI7wD18kXiUdl6oLSsUj/hVxKqHtQfiROi
	WIdqRSdPtWBBr0eL+vGXtrlCr5SMFHopfoTjy9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Jh5c/+tzKuE6MmoOR50e+TtgH6ojLQDg8+ovNdULqrM=:AyEkSGfzlq1ovoM8jGdDmC2YBsB2v+FWBBbhOpCBDiI=;
X-ME-Sender: <xms:AlwWa83qyjR1MJ8mVZshXGQee0aw9jaOIVyEnrzxvCaUFdwOcgLk5Q>
    <xme:AlwWa-HnhGcONxFZAPPq_AvLRVJIfbb8c85orOSru84NQGtqA3XIRKyHlKN7_UG8F
    Y_PaflvZbwOUIk3W2jsc_wFtQuKGEUOUN50SlsfVQyUqvlkAR2Y2A>
X-ME-Received: <xmr:AlwWa57uQMtdJzeO6jjL7xuHyMHGqauBtYmzUPb-PmppTz1NlxRK04cyYV6GI4jqAcvdSc0>
X-ME-Proxy-Cause: dmFkZTE6Vg0UaZmCygP1hyPSiQjWAT4kEcJu1+bxSGX5bzIHaDsrILgh5anZcFWTXHzYK7
    WGuNY9Y/RSrr+bKAsC59V1aPqZjwI5JnGtVOVqW4V2Yi6+kpHWlZwxTmxaCvYlDsfMW1YX
    Xo5dVnaGl+hfVIjZCADYmPo+3JrDRpAXs/4WGmUxSh4IN0V9Zoddt3rZyE8i09OSP/95WW
    GnUksOd9ciKQXq3AQoldot/d2Z4qKUZcRd3+C78IhHlq0JbgwdBWeneQ8+eb7uOkyNHyJr
    oOyTGHwviGr9TQ+sAU2GNPu9xTIETMqnFohBCQMqNaSSti9oUVb+mghfDTQKYc5wSitmm9
    6BlgEMTUnehPDyxjPXudmO0V61pWaJO5GxmWQK+svrS2LbbNAVA706YPaUfViDii22lnfj
    LNjxvCs8yriPkTQmGUIHdaJxJaUfQtQIB+kG7t1xJVK+cTFjFebnce6n5GqC/3X+/5qmoS
    C3j7rqMQaHjnIQZTfR8BBRcuHY4mvdye7sYMaLn9Msg/UW+yLlZrrPiv3dKXRfG4K6A59l
    ikHgIMgdyeaDcgzRu6K66LuiEA091JSOZuC8Z5Ad7XgRZbKVF9We79ZvB5k8ZGN6yNDDKl
    lqDjGChnC2jieVBLp63yGUVBDwP01dvIFV29Ymo0+C3j9MWu1CKTV1QNeeTQ
X-ME-Proxy: <xmx:AlwWa0ubz7dQnAZydZHQHxs08q0wDc7ieU35z1EWFNko3-Tqc5kpzw>
    <xmx:AlwWa662T6nWrbDW-ll8ePFBg-1L5Qhyw5zxVgGvi5RRVFTuKgCaCA>
    <xmx:AlwWa_VpD1CiGvNKOmHgMBjhLBQFYUby2I9aHMsRbPsIRJ7zIxuHdg>
    <xmx:AlwWa89OiZsgdIDURwLxGZ2jF3SxcO2upyJYPrkgBVE_ml66XFtOsg>
    <xmx:AlwWa1ZGh9keEJdLXA6AEvr2qEnpppWnZgx9quDNQ095ZoAD2zIvPggF>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:10:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0bb000ec (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:10:56 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:10:51 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v7 0/3] bundle-uri: do not die on unresolvable relative
 URIs
Message-ID: <axZb-yuCfcFKILQ9@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261202204608.97770-1-aniketgupta3001@gmail.com>
 <20261206200044.98397-1-aniketgupta3001@gmail.com>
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
In-Reply-To: <20261206200044.98397-1-aniketgupta3001@gmail.com>

On Mon, Dec 07, 2026 at 01:30:41AM +0530, Aniket Gupta wrote:
> Range-diff against v6:
> 1:  0f15f6c89c = 1:  0f15f6c89c remote: add relative_url_gently()
> 2:  bcec8bf453 = 2:  bcec8bf453 remote: name the original URL when relative_url() fails
> 3:  16e6441992 ! 3:  1d3af9cd8d bundle-uri: do not die on unresolvable relative URIs
>     @@ bundle-uri.c: void print_bundle_list(FILE *fp, struct bundle_list *list)
>       	for_all_bundles_in_list(list, summarize_bundle, fp);
>       }
>       
>     -+/*
>     -+ * Remove a bundle from the list when its URI cannot be used, so that the
>     -+ * list does not keep an entry without a URI.
>     -+ */
>      +static int drop_bundle(struct bundle_list *list,
>      +		       struct remote_bundle_info *bundle)
>      +{

Yup, this version looks good to me. Thanks!

Patrick
