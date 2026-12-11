Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977113;
	b=UFFKt48/dq+2DYpRYSPT+ZRcmmd/TnQ0YZIajcuFWsIPhqUcmxzdnzG9uHCoaPLhVjv6
	 4IeQDlAOFNpN4oS6VzeoNYF4Dc3XbXEqnTGqrCI//QkFQh1LIt9hpJcq/C8CcdesALBiO
	 UC3r/4cEXFZArKj77s7UNaQuBx2lgoiz1VyuOBtdDdqLg8JlMsK/MRKNsoFV9jeyv1qJA
	 PN72GRim7kCwC3806PiP3OENg5M4OY37Q/CSzcmZMiMybQuZ2euFH6pR6VJZojXrefrsg
	 KPzuwglMB3xOQ9A0qzW5yPW2PxmYF9s5Eg8wl1lE3Ptkd9ODZMCDZsvmwkpX/UuNbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977113;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zMDkrNHDNGHwiohnPLQRiFcr/J2KcvqQfzlsFNOcVFs=;
	b=c4CM6cjC9Awh5qia7KHg3DDptU2HJwKvk746i5lVzamVLPTmTRjc8Hd9Q5BQiYsK6Qwb
	 MK2PmnJovGZYR3Fc2jjxtNOzOz54swOBbAJwVFYuq7thBtPW5mYuRIOJtAaKqv6x4s5pE
	 Vyctm+VbRu/lrU9J+shGJnc9p17tbjyN/kAJPBSuLCjyip3fRT86P6G6lpl0IjQnBmLO1
	 tafK2ier5qxPYiyMbXZ5EPqyB39ZLfmxtD/zD7Ip+vBLZPi/kibimTEMmX7xUhl8YtV5V
	 K84gviFLYs5pmMd1X+rQVOmdLwt1xZ5gB6qmNuP8U2/vwmVq2o4Xd+KuyiFlovmTi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=D0NsjgPv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tG0NOCAh;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD3C606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=D0NsjgPv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tG0NOCAh
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2E937140017E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:18:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 03:18:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796977112; x=1797063512; bh=zMDkrNHDNG
	HwiohnPLQRiFcr/J2KcvqQfzlsFNOcVFs=; b=D0NsjgPvJ5f0yl/geOkLVeswOX
	rJ9GQl18QoVzBcEYX/th5L31MjTQcSje0uIWiH4fvGKUhs+X3SehkTiOv9YO8TOq
	UPhcb6SphUFQztFceFX5zoecO7rJ13YnLsB7FVJF2hFqa7+J7R7QgE0FSzlQGEsb
	dEra1AzwwGsuaxPVR/A06AtyrAftvEX0TonEylVoDk7QJBiA/INSkaaUYSmOvvD3
	/T1auxjQlu7I+TLelv3/rhshPJF7M295yr7N4qo9RQY+gQlKtFVXj7n7dB7h8BSf
	RbTuS6PkupbJ3wPFUsA2Cso/nQPf3TausIhRp9GDvvSLE74+929iZOnV76Rg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796977112; x=1797063512; bh=zMDkrNHDNGHwiohnPLQRiFcr/J2KcvqQfzl
	sFNOcVFs=; b=tG0NOCAhkgohF3L46Jl54EnttM2eHzHTXjkn8DUqNYVFxgEOMDV
	P3aVJa8/JM61MIzUYY8h3rCwrPvDFEZ+S853cXj2s2cFRAiSyOFCU0h9xE2gX1RQ
	JthJdqOP46ALrH7K0eXplywUwgtXbQVSegLCPAffPyk0SMiVPXRi8wOjARq6t9ox
	0Aa5o3u2gjIYQLmz5GlqetOUIlYK5y714Dv1tKd/2Hhq6FyYA6j3RzDS3L1WSyBs
	NecKfvZP+0ap5RZjCK9WOSUWqaB5/sACFw0eK/ulARUXj8TjIbu9RSIwK7uG8c2e
	QoBz2KtFwqbmzss+v10h/0zriVR7dJgkH9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796977112; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MQ7N+XmZTQOPIGJ2jaEQWJExdO446ipzODiKaKL6zlcZDCG
	8d82KU2OKlaPIg6rjqKvxu7IAqsX193YzTkYBKWXXzw5Go0EsNsSpclHFsinCDis
	wDqAB7zUf7nucqaO8tlT3Ig/uU8b6LU5+GbSTcry28lqIw4GX8JbJB3lCp7J8/nq
	arcRkc0lqVvNsZg4VaV/UhB0OJz90Bb91I0gtY0l2tQKcc3m4pL9j0kFtKkI8kIa
	Yu0223zMYzcoUeF0Ck3tUIKCpoh+mi0Z/y+dRXtkfAk3pkWcPm/nYWsP0gI6U2Rg
	VqJltRO0xLmwjMU+dWc6utXgmnty0ecJPgijFEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0auHNPer5rBSZaaqPrcXt8FK1u7EnXXaT8Tub5KpOJc=:zMDkrNHDNGHwiohnPLQRiFcr/J2KcvqQfzlsFNOcVFs=;
X-ME-Sender: <xms:17EbaxN9Xa6yGF7Kb8FqHrrJJUFTuOL29Qm9YADWpFrCDpIQdwAT_Q>
    <xme:17Eba6053h5EdCaALlpvz8rqMg4NgGWukuHvWf2Zb_FR5RopAiYO79mTcDqRJHl6J
    tCdQ1AYouRI5B6Vlf8rlqWs2cpq83--UFGAG5LbNmn2BpfczF7Sfw>
X-ME-Received: <xmr:17Eba4mP_qB5M9PLP8YaePItjBEbp_KDnAflCiVbw14uuTWgr-UEeg>
X-ME-Proxy-Cause: dmFkZTFMiuychEHV6MlMJhxGn/gz5RZGR6+ODwBuFZ5LJzekiOMcgK8PKXgFACGLCjs7Ik
    b9/6a0GC6wfSzxAtmewtKIvG8Q15T++406wE5Ii53UPm+aOIiw1/2e82c7fJVW3W1e4MD4
    RoDH2R+2WfaXFFl/HhMBWO6JOOz9oiRGXJcapS1Jz8idDPOHQoiHe48dONSKmscXarlxoD
    RdFOTO2QS3CwPLRt8VICDybIRt7QDcyk5UEBiubgdQJ13hLEm0USPqFRH9vUhiSqKZoZia
    uaw01zmPazWZLNCLRmRSanIfGIru3f+78FDelZzHnjWFvGAuELNRA+hrrT6uGDb9ldRuZo
    NSsSIEbYxUEohCxPVDJEzFGV6FpORloEkCO3BFj3kNV4uO9Hiq8fOAtOl9ju27KEcNB7eu
    ljW3fG5YnspKnVRmHr+KbubMaD/HbCC6py8bkqBWhrMvIZvbc/gpNSGhbpn5Dm0OL9KW2/
    J11Qy8kR3F6RfRqXoNPXz+J6iLgKucy3Ypxl6TMKLrDVbLdsCTHWN4srFjulXT2wS8LHe0
    jkU9Ei/Sl9KY4+r251rlGPjKz8TcT33jLb54+4Pp8PxHzJh1C9MrsnHyHcdbyRXem0PxhG
    vW4qmcFZ/EXrC2uNEHBYosexImNDN81PrlwBrQYV3hnO59tRGrv/EMbGWvwA
X-ME-Proxy: <xmx:17Eba5VdRed1CT2CwSmAsrDDEiIU6x1MyyAMwXbDF3NAwyIQyCpyNQ>
    <xmx:17Eba2tzDnt0DAhCRlJIi1dCkd6hirJvoqe1rDW1aprw1djfN21Cgw>
    <xmx:17Eba0ageZUnF1NUs0tj7a50mz1jt3L-jg6rTjQXWUF-rHsrVp8VcA>
    <xmx:17Eba9VpibXx2opcDmuwlo_rSB-TDbs87IzM8q6C_zXo5PdBBp62bw>
    <xmx:2LEba5zLgaPs7uJjnCGbXwF9XKHqkjs81NmWHihmFTfXuN62gs4gHVju>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 03:18:30 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 37fd9e96 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 08:18:29 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:18:23 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>,
	Jeff King <peff@peff.net>, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 0/4] meson: fix a few platform-specific build issues
Message-ID: <axuxzyIIu6FsKW-6@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <cover.1796971361.git.gitter.spiros@gmail.com>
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
In-Reply-To: <cover.1796971361.git.gitter.spiros@gmail.com>

On Fri, Dec 11, 2026 at 07:43:34AM +0100, Elia Pinto wrote:
> Thanks to Patrick for reviewing v1.

Please remember our rule: do not only post a new version as a reply to
review feedback. We want to encourage discussions and human interaction
on the mailing list, so it's good manner to reply to review feedback you
receive directly before you send out the next version.

Patrick
