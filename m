Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687294;
	b=lWYpHW1OnZSu2biW8OuB7S9niHoueRNTc7bG7NQjim5JdiiLUyyXQuooFxuwTtHu0XE6
	 GGuLAWArXnQvXKS0XpLUugNmXTrigpft7azU1P7nw9KNbDJZIjSzzK3zT3i454W3mrHhO
	 pii21G5MFERR/7IyaxdL4bXIw0XWV4m0F+zE7eNK7ZrPIYzTcjfY9QQGKi/R7gzHheV9P
	 c1YbqYqbdD80Uh6rbcVPg0tyLOhHM+npnyWUAqiwMAgc5fIYjfg8kgD3rgWt78cgCXS3K
	 Oz9nND0gsReRz5VutNEeiFV+DF9PxKvWKenkNW4a4BxGXguXWxavbjwIYifLQe5f08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687294;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=M304RxeF6F25UkNnuslj5cRbpNEigDImPGrTaC/O/uA=;
	b=pS6UBmeW6r1r3eQRWnpNDEDOzqWT9muDEQO362KEZIq7E4PBE08VXXJ0ljmqeu86admB
	 XBhlBEa7pntIW6HvUDtgvhW17gjWckIkr/rLJvRPYsrFrkrm0SvwWrdYe3pJqpM3BuPto
	 VpuTuHyVxdmEWA8YnoGN6JymGm/c88zbYjgI52qCAxq7UQzx3R6b5U7ao23zIj9ZS4sWV
	 T+Vsrhwwi105172OkXeJdBlOM9Vjh5cKZAlaLXif7kXEAJi5o8q4g6wS9pNjL3CaovjDx
	 IO27tFNVCAg5cT7xOLqGMulj6mxnQcwlIoWpRRd5C/iWYvxvI4PMQfW5KRn1D3OLOBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bcYW0WMW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQpnIF6m;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDB5606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 23:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bcYW0WMW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQpnIF6m
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BB05E1400102
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:48:12 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 18:48:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796687292; x=1796773692; bh=M304RxeF6F
	25UkNnuslj5cRbpNEigDImPGrTaC/O/uA=; b=bcYW0WMWKXq5mdqnX4hsPxkcJX
	TLzCg+f8x98AULC5VkB7zN/KsI33oGIc5DahJ5aCaVkvxz/dNkPmX8CbRDdy1JVq
	Nqod3vqpd1JlHMaxXjufun+3QfA3ECz/0EKwH5FnzONgb9mFelQW2fVs9gVGG4ZZ
	y6zKqxMKakPR/iiHmy7Uy38rg88jEqT2DYFxdBgYBpgGoxo2EokgIGcL1/3dKjEX
	kdYlm/U/IRoyc9UEzj/DhWE2bD2zAGkwHJIUZZxZAV7rZnkUdCedVdyAv9vw+tmz
	h255bbyPPpN4H8ClBQgfjNSEsNB6AMwh3Ep80wycRE86xiqcpXVSCAfRk3DA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796687292; x=1796773692; bh=M304RxeF6F25UkNnuslj5cRbpNEigDImPGr
	TaC/O/uA=; b=ZQpnIF6mNFIxpvR8rh5+fBnAJE/LjqvSdMEBMoLS4RMVFqmSM6U
	XKn1HjvqCF9AEAtgRngDnPpD84HBD0knY7Vrl8d5AIImN9F0fFmMkIwKn8Xqu4vb
	2PGucATlvcMdYIIX6ttny6Zrwaf+YtvLSC5pgTSfUsQBFuHRI9lG3A1qZViId98a
	Tefge/4I62COffTodDUs8Gqj5lS64IFH7CegmCnRrFNtrxkA/ZTY5vEKoMRATV9t
	5pdqIGbiOhvftnv/1Dt8zJbm3PvbGjluTisugV+KsOVLhTOulJk8AXJwzB/fLVCN
	/JNGW/we1EUDaQaIp/i6OqebUi1/TcuYvMA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796687292; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mayXTdLu3MbxuGb2M1K1TvdkN37R47TzzG0/FNf4nkNv0Ry
	t3k9rRMdBYbX4kPVPc+yr+DTJJFB0iZS/Cxxsi1H+hqyCSOGzv5D95nYGdF8qn1q
	HY1XstcYrBv0ExUEmv3IlX1L5ND4MKYDSuOrS3lkkoSWrnhinqIsPIrKms1lV9KN
	aYZvJsViGirZ6VZ8SwCZPhf/TVxW+rDcgVdaY2OUJoCRmo7EOJ7Gx3ij+YnLyvQW
	hlIUhXMUQ0NzUowYhYodgXr9tZ270ajYTM0OGkAI/P+3FeoByE0INWR1izaxj+ZZ
	5/v4zgEknQmxedi/VRrRNuD1HFo5zHAquEv23AA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:HFXDmJI1my6F/SWdDwCCu1lOzSn1x+YkLt9NwmOMQmU=:M304RxeF6F25UkNnuslj5cRbpNEigDImPGrTaC/O/uA=;
X-ME-Sender: <xms:vEUXawN_SzL6ReL9PqXUPjKOm1X-TKztHGoJrwGkvUvwcVXAnqNFhQ>
    <xme:vEUXa92sMgoNvgvjYY7GAiGv-hBIU3dqz9s8EV_HPgwJylYFJbCSG3ARoMBvjqXBE
    5RHHv3mWqBYASYHt5pZctv8-hnFnEwAj-UoY_GJf7Xkqx1rpiH-GA>
X-ME-Received: <xmr:vEUXa_m6sINKY-NyTu__LCK4w0ehOEfm88ZWkOvdYLUod3pmrRf9oJpWc5C0EbcL0_BXDHcqUD6f6e8W5GfHVXP75lZcXy-Qu48C>
X-ME-Proxy-Cause: dmFkZTFZGG5J7hOMag6Hha4xu9eyLAZa7v6m30NsnD82onKLzWi+BCuWnbt9ubyH9Ycl8j
    K5yWZLTjxmppL1KS1PvIJo9lawsrGrYonO2xNZhSjtMU/Adt2VjZWnlsx+RlLxnTzsdOpt
    3rz+siS4+xpxmG+L9u1I7oAWXG+qy63PcvXXFFF0l3asfZTgHp4I7nNJF28ASfe2ZIUpfs
    9JgANvnsujt24wfsEBHt5DqNtBfPBvO5LN9VzCUV/gfxIgUBuuDiA+PtmIxK9NhW5uLFP/
    UcXn24txDM19Hozw2rILaZFnqSCTUtkxl5H0Zh8aubXEywg92DAdluRYeA2Fqwqpk71PdB
    BYqUmTQ9gRq9sHR3PJ8BCHEaEYQh5OxZLqbLJ8k+Wwr04JwEArpWOMI2+Z4+iMD6rKlQq/
    xnV2e7SGeuliiKm12QLIv80a3SbUQHkK2gPL0qne03nd13prj0hsgImq+R0lX3i+4MGZyj
    J5FCwp0DRtuJAhy/+lTsAakpZM1RvQu1ZpqrWKChJO7fm1wkL8TaVjdHpWrAZ0jXe39FJ4
    dzP0qx0A2ZsK61hRfCnG/E40IOcs+e17edCFXNJpmms/4WY/ZWjV8zZEW7748zkt9u5vmv
    YoYDVugKzW+9lbwGeA0+8NGef/aqHbyQdjZXkpUJ0520zXhqMTUbGV7ZHnoA
X-ME-Proxy: <xmx:vEUXa0V8aKvN0QM5xMROBD2SV0TQqmtuqkmfBnEbh-IsWfwXoDJ_uA>
    <xmx:vEUXa1uk1HWl0_zHKH2IwL4H9XqZ1Pk1YfGFp2pR3ir863DnKMOzsQ>
    <xmx:vEUXa3YWFKndjeyowtlVmRVvUmUwP5UDIRMwnHxlzqMpOcpPcm1Twg>
    <xmx:vEUXa0XcvGiy7rUAdhOH49xmmWwriTuEr4grG4n7zjd9Orx_8ovnmA>
    <xmx:vEUXa5HFfgw12awIT9sv2lPH8J4zkhIyP2EaMIlPqtNnhQCONTnRD-tV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:48:12 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>,  Onur
 =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget
 <gitgitgadget@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
In-Reply-To: <axbTKo8ZLYA80rtD@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 16:39:22 +0100")
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
	<pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
	<axafjZuL5afOfrhv@pks.im>
	<CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
	<axa8tpQuG4HCM8lJ@pks.im>
	<CAPT+Zcp-OW5Hpdz7iUKX85Cy=cRDoFvMurR5B8nNT_aGtZBfJQ@mail.gmail.com>
	<axbTKo8ZLYA80rtD@pks.im>
Date: Tue, 08 Dec 2026 08:48:11 +0900
Message-ID: <xmqq5wx41wlg.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> The other option I have is to simply just ignore any patches that feel
> AI generated to not get frustrated. But I feel like that then pushes the
> burden onto Junio, which isn't great, either.

I can also choose to ignore them, too.

I can throw ones that show clear signs of LLM generated at LLM backed
reviewer bots, have them pick ones that are not total garbage, and only
look at them myself, discarding the rest on the floor.

