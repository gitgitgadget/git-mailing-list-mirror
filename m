Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315967;
	b=Jalnk3cFH2jxLzD5PRUKfVBJaPhGqD5287tWAw+QuojdmT+X4w3EB+4sg6X8fXEt+Zcv
	 hF9nzJVu6JUcuLqj+1DGM/dW0CQHAu+4cMshFgceo6ogxDcFQ0qu6+8F07ceCbK1nHtu9
	 WzjpxRNw2q0S0Ip2++af4se2fDfpTsnzRxnkaXOrZ0/fG0BkeS2rqbwTwTbYE6SqHot6v
	 vuOmUd4EKAyHeZuUHBwHgTyB2ekIWzn/TiWmOscoLXPL7wSWDhETAggWBKfVUJB1X0P98
	 Kz/13Xs0xfS0LWqoAoqD0JC3g/R4nz/AS2kst4QpoO6u7uKhemORBxxxMILE6hBZ4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315967;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Jr+3NOV45Il1HgOlldIAnGdB+iWhIQ1pJ5s3gJXquDc=;
	b=ciRyOHtf+CM4xMmg9XN71HKUKMnDVYN8bG0ONalS4nMbHugov3PLsvF31TBhyYmk2AFr
	 DnTAxh2U665NI2UGPZm2fJ7NS96aIwVrzDiBWZR/v8gq93hzg6NM8qOrIsx+nJZwp1dcs
	 ViWgrunrMRKlQOg42s16B93BKm0PgUDkzCgmlWOGIUIzi8Nje6rbavYI9aYWO8RenIKhe
	 l8dbGnOWehEGV4V56NQ6lc+wG+l/LYlG0vVSqHPCQDeNEuH2T/5Lnm49Us/E48CGDKO1j
	 +v2734XD6qgMtk003BrYe1w/vjgfXEVkL/HznRS44zlo593FBSxYc57ckgkeHlZT09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S5t1NooH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E7ky4QBR;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F59606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S5t1NooH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E7ky4QBR
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 997B014000F7
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:26:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 01:26:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797315965; x=1797402365; bh=Jr+3NOV45I
	l1HgOlldIAnGdB+iWhIQ1pJ5s3gJXquDc=; b=S5t1NooH5tbxq9UUQQxgFaZHfu
	WKBuwWiWFma6BUERY0DD1kt92tdKDuNgsLv4VfZai64RalOPYaxNpqe0A8VmcOSv
	3ebb8IdAEmw5kR5W24NxhEtz62Qf3ve4B92EmGzdhIDt0GFb/36eprubvNGdQrCr
	o4cQsFqlL5oxyiBfBLH3MhaZHf+ahjJHNXF61Ks+UH8UG8nNjxIAL7XjEpxWko81
	gdu9MoxWGs06FaVz6jksOPby1AtfhDFXdHorWzXqeHjMtVIRS0kEIO4tUv/JjCpq
	NW8lXMlk4gJQNdm5pBTYAS54ZurKPO6FXrMZbX/eJZOdU4qRgGCCXd2fssrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797315965; x=1797402365; bh=Jr+3NOV45Il1HgOlldIAnGdB+iWhIQ1pJ5s
	3gJXquDc=; b=E7ky4QBRShgtYH49hRDoIkQFX8Hn4vqhzvq1CTBAe9azEc4MmZ3
	wdKkYXeLhXQqzxwNaKm4XqEOzRus10wLOfBR1E8QLBb1vljEUqq+oqfTh4v43zge
	D9b1Z5TkLJTU9ru0eh2HD5eOw6spTnJfLMEWJlHDejjPMtN5KH5w5ObjaK7BBwgJ
	zvis5ty4zAiCSwtAoXIEOe7UxRTLM2aXOLC9vRM4FzMSsUUyXGueImE92+TXukuZ
	UPCZ70UTYSkUln9aP59hLXKQEiDa8LcsxUC9byhNpWNRacN6xxXKVCMxLwGshgsj
	2tcWeYcIpNkYHHL7ZNZQDdtBKnfXwkqWIbw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797315965; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:h0LruaADIEOKzP6YZ+MMYkX29ClvV9R526ttm73GuapwLc/
	tfT4+IAaCBtVoeFYhgLH2rCyOjd9eoGf6kB8hXilkidcKOo5SQ3JNCO0nGzerPgX
	2pjHBSQekTlyJVnu8RVbm/ewGDcj2/rQzjBownJlhOsi6JXMmD6YlyLmdbIag7fz
	iXrxDGXCuizB5CfQWIoXA+jV9NYo40By1ELHYoNy3duxmNF2fgKri+NmkYWBCnXT
	ST97YAUmnRCsD/SW1c4/58Lxbr4TPwtNkZPQ+B+fG7F9sjjZ5mtsEgKeDMn3BLXr
	9F9nEnrmZXSFLFznJdy8K1ZQBRUCVOrHoJUwuHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6Zb4VqgcsGcC29AsyUTV8bz9jFdy39w2gKUFFuY2pr8=:AmoYC452ku6o7SfDpd/lmNnqPLjMEwlOv3ML7VaL/q4=;
X-ME-Sender: <xms:fd0ga11J8kr1ByJRa2M-Lf3DHpUBT8yPqt_J4WnBPrMxVXgYuc1RMg>
    <xme:fd0gayFqYreW0OWm6NItxpJU85IHYFASl16ukb9iUfUf11cWqe06JpnmpLsVDyrfX
    HrJnwtxcY9rJ3tk90k4zJly4YW1TsI5f8jCm4cpS_Yo_E2AmiSA-W4>
X-ME-Received: <xmr:fd0gazjM9Sg6caUBNhoiVmX5NLyZYnyVikuF8rikn1z3ULmy3IUAtWpv_w9pQouuDa_GgUw>
X-ME-Proxy-Cause: dmFkZTF6eUdh2dsCUGWtLqMYb3nqynPhtTijCeRpzE+7ApM2eWycOuAx9KrxbW9Wropn8t
    n6+SPs+oH4vZ8ZOiGeU4fYXSCuZJ50YcGh3wOlLRTOaV6l7GcnVCal7wizk8nrrPB/VRiV
    IlUVOAUhWjtStU3J8mpvKLUflX6qJDeRGoFT9oiEdH1cMqQj27kRZkvuoRTOabKtCAid0I
    Oxo18EpnTh9BD8jxOtM0AolNodbbbtN8bITJj2gyc3qUtTXz8o3CC7ELiLVZmkRhjjLs9P
    +MKdjroEwv+A9m5HoNN3T/FrmBZzYp5ruyGs9Y4X4rcHyuM2FzBquLUNAmalSWN7BJHbY4
    oYDpC1V1VySHdq272Hx8fivmJ5F3Ck3fto+kF4V/SM0JwgQWLgRnzdruW/6wuXSDHKZbnO
    gAKHjKi6FrcLamuFncOq/eEDBlfhSJ0b5YxF9eY7btX0dwJ9kcxedP9BQfHscMy1BfsIip
    TbmMBKPPXimcTn/zTbTjHYunDEHNFoR1Dqp0+m7AmBz9jOxoxuRaEvJwiYcEh2GjPHQoVM
    8UZ2pNhlbExDhw8iaWrs7k+YZxkIUGWhRT/ZJcognmIe/1dyVfrhpvatGywVpUaspc/P+z
    Y/Nk0gzG5lpmnCkT1WF9hc6dtYeKSk+Trr+Kz5BOHKo3sDpDn+AHcFFVZXgA
X-ME-Proxy: <xmx:fd0ga9-MnEHMbOg3kUCIHTdNQRkxiu76Y9qdlq1Oap6Ts34kOjyqiw>
    <xmx:fd0ga6rSkr85Ux_3Fx9tcjsALy2L_g9kXYJyiT4QCX_ieHttG43WEw>
    <xmx:fd0ga89ZGLlAy4mp7hbf5Lmo8q3ENjO_vuNJCkxmZC_337o7SJOvzg>
    <xmx:fd0ga-XpdtimY1HWb1J_ocHnICk7iVsxRB6PM8jQvxfIxjQNfqj3ng>
    <xmx:fd0ga6iDdV4MiSNLWHd2D2iL9C4gFnn9SJrfDdpaTrkAQudIXfC1QJJZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 01:26:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 73ac591c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 06:26:01 +0000 (UTC)
Date: Tue, 15 Dec 2026 07:25:56 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Matt Hunter <m@lfurio.us>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] t/lib-httpd: disable auto-detaching maintenance in CGI
 processes
Message-ID: <ayDddGzAXwV_YtJ2@pks.im>
References: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>
 <DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us>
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
In-Reply-To: <DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us>

On Mon, Dec 14, 2026 at 03:42:19PM -0500, Matt Hunter wrote:
> Hi Patrick, just one quick comment at the top here.
> 
> On Fri Dec 11, 2026 at 8:35 AM EST, Patrick Steinhardt wrote:
> > Starting with 09505b11153 (t: fix races caused by background
> > maintenance, 2026-02-24) we set set `GIT_TEST_MAINT_AUTO_DETACH=false`
> 
> Repeated word "set"

Ah, right. Fixed locally, but I'll refrain from sending out a new
version just to fix this one typo.

[snip]
> > I hit this issue several times today when writing a bunch of tests, so I
> > thought I'd just send this standalone test fix to plug this potential
> > race.
> >
> > I was briefly wondering whether we should extend this to always pass
> > `GIT_TEST_*` so that our other test variables propagate as expected,
> > too. But as far as I can see, Apache does not allow globbing here, so I
> > didn't pursue this any further.
> 
> I spent a little time looking into this too, and came to the same
> conclusion.

Thanks for your review!

Patrick
