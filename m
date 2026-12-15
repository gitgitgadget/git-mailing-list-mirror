Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369204;
	b=CEbt/Xogt9C9xRleP2dwsgEmpLcfi9qNtkl94XV/dsv6BTJdC1UbHtDcuy2IQ4QhWArv
	 afRzqIRaxXG4IxwOk326uc2Sj1bWFpr1B2m2JvuJvAZrEEHcKN7goc5jazpQhpK8gh3nd
	 cZZCUENfoGCfxtbuhKv9L42qow8TE+CJLcVe16b0KbGh8NZra9aqWw3ovqHQ1mN1+1A9J
	 7BSY7nnbXQ/oOQRu/Qj4kmaiXfCHS3XyhXRX9qv/6U5p4JC7ji0wyzx1mNhrfX8ezoig6
	 EcEVWe/q84J88IpJ/9hfO2OANXV0Om1zn7eEclzie0goCUzSwISl9xU4a3gtI3tu+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369204;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dNTzh7NzioPrcA9s2G3w1BkU4gq7mtDqm4M4SWH9yTE=;
	b=WOrVkttGeQVPh/zrwJTbQpN0CJ0L7V1JTj7W/zuPHdKWoeMWlM8m+HrXM6gXv9m10gSD
	 6SCIGR8xRhd4aYMVEZHyfv42+q/JsnsDTTLo73hW+LZl8DckehLTxro2kc8U5dHZLIstC
	 GDc3jHrDC3MBW2IwioIEIYFlVKVisql64k2NbtEax98L7hCTspVnC2pba4oSiCKEkwC+j
	 nmQHAO0K2H7uydjpsWaGMLO/RkJbBcqB2aoSp1CDFTiqoWBV/zBLq7D+DRxCCkDfeibws
	 vw3ZHggiDKxlwvgCQ8uLAx7mphn9FEFAb85ccLy0wpCUj2BofRHF5mczudT34uz2GSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DXVC1JC4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HXLOyLTu;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CF6606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 21:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DXVC1JC4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HXLOyLTu
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 7E074EC05FE
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:13:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 16:13:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797369203; x=1797455603; bh=dNTzh7Nzio
	PrcA9s2G3w1BkU4gq7mtDqm4M4SWH9yTE=; b=DXVC1JC4TtxZS5uUvSWICMhWBe
	t4zEfUSJ45NYfKd38IIjz3wOcOX8Y/U46Gf2WIOkV8HJMeUhKA4r79BD6pCK81Cd
	u/vFzHL2WaTqRB8wpOZjlbAYCvNCCfYh7Ggjgri0fVuu1Ko6MGRGO/5y6uDTM3oW
	+k4uQ8PTcyYQx2Qq9Eaqzj5GLp56oRkexDIcruAMzE3dhKpRsXbC449k/IN2YF/K
	V6pSAATJs4UnBIhKnIF78vWRhon61xHFAi1KBDQHp/lcZ3AVtX6j2PzSOr4tsIiB
	7n5Zg2pV1LtvRAuOnoTdksLaMNbIh2q2JbIx5gtF3xqoMRKpOVZSc/4Z0xqg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797369203; x=1797455603; bh=dNTzh7NzioPrcA9s2G3w1BkU4gq7mtDqm4M
	4SWH9yTE=; b=HXLOyLTuz3hI9jHouagIofJAJ80tbfNmVBmHM5GsYb5EAi1zCS5
	rYpJnqC8Gzvp2V3OmCki5zC5XnlPjPqaI5DHYyzSuR3yy4qzqIazQGn9bINsSaZ4
	t+iSqE+87pgpPOWgEJHeK4oisiRmEzNkb1vAUvXzsHQZCZRqbyqGkDXYsi2YzoW8
	0VD/OjBo6QY6HzLYE9VZpJTOrR0zCtcpv8iYi6T/KInwZXQ4BYXc683dleokkP/b
	pdZkWyT43Ic4ExndRHsbpgJf+0bAAaony2PK3LFOYuDeIijG+SAe9Mua42SC0cOz
	floW2FdMLAWXd44U/ivp9ZOvlOUOo09yPmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797369203; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gd0/7lYkIGflva7T7BAwCGPdHQI8VOLaHh1aj/+Rq2Cv7fs
	LV9aB+iNHe4e7JALodrmhLgKn5BfQ6ylPUrALTS3XFnzf3migzgMFK6Wb5C1/OKt
	5ZyupnE/wQzW3SY63q0CdvlNQYQe7KkeY6EB8dJkz/ScmMtgVb5klkHCAtBZQPTf
	2wT7sviIVWKZ+SpIMy9EmNtJraBmU33OTVBrUvUL1JpMAqOTIMN/VCw405KXVU57
	18eWUh04Oyzyeys8ZbA2dNeL9hUh9d4dq6666TwUCvg0twtOF5/gZiyIR9ltWTAy
	E2bPRjJziWv9KcoN/THIDfCvn4CrSSJxiOp9sxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:q5uD6jm+ILyaDLSJ3GyWs0J8DRv4la1PgawQvPpUykk=:5Oo3EnUZRPkIm9n+5noEU3s91U336XIj16RsoatPpUQ=;
X-ME-Sender: <xms:c60hawfe9uXvgdILeu2Cry6i8cJsy_qs11OIhJRfJ3D9Q_kk7kJQGg>
    <xme:c60ha5OTOdlkyrQN0sFnMCBciIwXjL2wReMeEnqI0wLd3GjrVT52AK0RHlF1r26ei
    JOw6V_4_p6UVeqDK-OBT0zrA9srNBsykr6Hn-CmU_7NBLeMakwHkiw>
X-ME-Received: <xmr:c60ha2j1hytGxFW-jOZu9a7S8wPNSkDLHlfA67kFTgCPaEk9gMNoxKFC9vX2oNA-Rs2CYPF7WEs-IN056P-LhUvsdNY4F0jXvA>
X-ME-Proxy-Cause: dmFkZTElTmmsGElRsfJbvA7GjM9bzRqZuOeiHWbbT4VG7//ExgRAWBWwuy+M5SCe/pkR7+
    L9JpsDax1RJWjshrwSwV4eu8W6RJ/CWQ08n6UrzT/qrLYcLUvq3IoMqJJRbnYWUxVZmp/A
    fAHRo957iSYMYN17bzvPHS4Tmgo5bp3DaknBua7DCXobmpmM5eWIQFjurFpOdecqaHnQD9
    fS+vBYUvMrWyjBekVTObwDyKUX8Ulc0K2tPhKz1mcbD1F3AGPKcW7vewRHQnAzK82fzqjB
    j0T/k/4U42L6FLr8OOHRU2fLp7+mQ6EK6G7LxFZHtQqmmPLFhniWthIR2Eq69924a0O3oB
    yTA4hgRxCVut9BNrUqwHJR5gtPhgzZgUa+BBmxj5GgjM+qasYyYEBIiGU1ewGH4nJmxjzF
    8w1w01g6P4dyaDaAFUIHfrztC5RNCAdD/DriDM3ECpbAGd+zpqhhLvf4A27/lxhg6teV/U
    3iZ8uMS8+eDz7bUPcI8KIY5e4SvnNYRSJIHZv1+0/JjN/iicUcQXjrK//joggQYg9yliCg
    SGaCA5vI0UqKpK6YGbqJ2wI9/Mdp3IJEhfWoaSQeXAwnXTuXISU0wn2IEvfXFuyjOrYruq
    ez5W+ttLNTOaww75pTDM1U2doNL5MNEG5r9YBOpVsJygcVasfCrfJ19IBTGQ
X-ME-Proxy: <xmx:c60ha037XvTRCIekBuuvEzOYl3mnMQo8nvdMPfD1cUG-xDblWzfYUQ>
    <xmx:c60ha4hjdYAG7CTjC3I62Bt67-XBQK5EmM4qq6HGJhT0SaIc1UX8TQ>
    <xmx:c60ha8feXSlsJJb4RVcPjjcD7OyeNAcNiaBvTn9GIXChHsQLM9tSog>
    <xmx:c60hazm4fWw3E7Ps6B6vvMcTRSThvF3gJx2E0CS9Eck3Qh4efdNuAA>
    <xmx:c60haykI5KfF39trzw3Mjq8YSYryPTIiCwWqZoTMuemFuKOa0VEmxs71>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:13:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: "Patrick Steinhardt" <ps@pks.im>,  <git@vger.kernel.org>
Subject: Re: [PATCH] t/lib-httpd: disable auto-detaching maintenance in CGI
 processes
In-Reply-To: <DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us> (Matt Hunter's message of
	"Mon, 14 Dec 2026 15:42:19 -0500")
References: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>
	<DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us>
Date: Wed, 16 Dec 2026 06:13:21 +0900
Message-ID: <xmqqwlpa1c3y.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Matt Hunter" <m@lfurio.us> writes:

>> I hit this issue several times today when writing a bunch of tests, so I
>> thought I'd just send this standalone test fix to plug this potential
>> race.
>>
>> I was briefly wondering whether we should extend this to always pass
>> `GIT_TEST_*` so that our other test variables propagate as expected,
>> too. But as far as I can see, Apache does not allow globbing here, so I
>> didn't pursue this any further.
>
> I spent a little time looking into this too, and came to the same
> conclusion.

Thanks, both, for writing and reviewing.  Will queue.
