Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938380;
	b=LftNHxw3bVTAUkWIpFzmGw3Xbu8Ac5x286ieOMZYd/Y20Gx0AqMduRWYbHsF9ul/fYuz
	 IG7loK99AHTqRSvMvJfrC5gbAt9WnRg029ER8sVkDKkV+73nUJFJ9GSgOZWo7kYKg2wJc
	 sdmTr13NB6MmFZCXlt5SHQZQIYtQ9T4/7bdTvALnlaA+dgGFB4uS9BDZXTXgWomw6Th/1
	 oztHlhbtrtgVNRsKudRc0S27ew33Yv2tmy+9XbNSPQt7XbjfIFC43EMrBVywmrEl/m2I1
	 uK3aAhZnDjuwkIju5REmj+EAXLb6X2j4SqZKD7nOJ9QG3gJbNn8fVIU7CulMUNzfuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938380;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=+F0pntot+PWknaJRLqREeekb/lhceuGnYdDLrLH4Hak=;
	b=MmD/nvkbXUDQK65yR7ukx1+JH8uYubuIzlO/E14torbVP1bp02YG0rhW2o2QNuEfUJeZ
	 IkX5NQBryluEZtfKXpMUvgLYacaLvNvAJXhfZMKfn5JF47Wiy5r5HRDN7AReN8hUSkV/f
	 4gRQKSHDANT1FdVPW/MBntz/YuDIYtC7L6HyiEpzem3zOnl11DTsxiKaClLAmFUO1v3no
	 OawxkuRf2XcO1F5Jtbm//8iXeHf08eqVZFSGU675HknuMk00W40PT35/tIw9LUMErnxU2
	 tD2Aazda7NFUndCuEvzUdrf7JX/n0hB4NbmnThcMBHeZIGY0+NfD2CDP/The7jH70mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MyCho8zz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YPJVMQhH;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF4F606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 21:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MyCho8zz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YPJVMQhH
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 61CADEC0B95
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:32:59 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 16:32:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796938379; x=1797024779; bh=+F0pntot+P
	WknaJRLqREeekb/lhceuGnYdDLrLH4Hak=; b=MyCho8zzU1I0tNSYY4eown2+Op
	d5IdYIDGSVypyqeCz70PhkuSyhtVAEW1+y8y2B7IiROO/omgldZxM3qoIE+40WuW
	po2ssPSU98qG7ZajPM5JGe+R5zIBHdJ/xIP/XVCiy9WdVc0st61q6Ixn3CbFR49b
	C+wHa6acqWUOdNNGoWmKszQhDqNsc3+RbdYQRkY3MDiJOXLh0EbPhvxrj0i7Pdzq
	5xTjZZ1lF6HW1YiUCdpjr2jD/AkT1HAJjCcY6VobCMJvrSSBrVgG/Khq96GITf4P
	2Uf3gB15cmu1plPmlzbELhNQiWNSDVKvGg95+u9ojXrHo2lheCo92mKvhIDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796938379; x=1797024779; bh=+F0pntot+PWknaJRLqREeekb/lhceuGnYdD
	LrLH4Hak=; b=YPJVMQhHt3QZ463BCqgsFrFXuLRuawklUrnICPS45vHaL48XQoD
	vYUJ16WcME90LwO3B8SOnkIKxjMGeIJd0ihBGIsiPoniQi62J4zjP1EVvtFVR2GR
	NP/G5ZKzWbhVhWTxEbHGezw5qJA+s3VhlAGoFS97QzjIAGJojYPBdan1alFm8QS/
	vG3oSO9Tlh1CBy+aAx3c8702/NHyoaE//xeKvxSSXPJWZgZRxxZ1KaD5ISaFBaGG
	dBckiQcKqfKIhnjbTmDQWccCkVUAXgb9tnS8Xxiicp3gpwK98/+uHVFb5bGs8T/V
	1NRCrhlLDUYgewbAKJv4167pGW8WBBsHd2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796938379; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RhU/c39nwCepYx1MYWpk3/kFcLqrajXwxG8rBKauOgfIlOz
	ET5yCDGKc21TCnZ8/EFiGCrAo6yW9rklBaHxKib4ZEO7wktHf7BgrJzJ5lbjf5Yx
	icg+g3gXoqG5Roxgf5jcANDyiAXtA/FrHiDeyGn+EJOh5hLBl8TcPEQyL0I+3llK
	1W6k1xqAsskcUllGleXx2jnHPkuL/GRqMeZmpquC9Iq4WG2z0xuC7RJ45u2yXTiM
	rOINvpZZUtTPvXaiy7eiIIzuBPVmJz6y6WGH3C5R4yR6arYvLxcRMElpu3V6tB62
	N22jM9N/957fKTE8Rgbc4y3RAdtlypaR4Au8zpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/mZ6sqMcxHq4qp7j/TJ2vTjz3vOsH7CDAZMWOTftHcQ=:X2Xn3XYVGrqTDMU+hyp+hEuiPdJwT/l3ZzmylHDpDHo=;
X-ME-Sender: <xms:ixobayvsp2RB46pZxp9Vxh8KTm8yXoWWwiQkgNCFHTIo_92teB-CAA>
    <xme:ixoba-fwgB6z6Ttolws8uFcFecC3EN_UMVJsDqWXJDelkZvVRXNwJUkepGyt7QJ7r
    uiyqMkmjESAp69eVEaJ0Rnd5xAhfNtp4JbC__4qDXf3YkgC-n6x8ps>
X-ME-Received: <xmr:ixobaywqNKrZ1oILx58xtBUvNCu0mQEw27SXOfWjWwNCUEaqbxxl12LgTFPdK2PZ3fdvZhDpvfIbf0cT24TyKxb2bOMzbGItQmSc>
X-ME-Proxy-Cause: dmFkZTE/kI2KLtx9nDDksccwaszQbTBUU/A12AfrLHaksJB2xdauXRKJTlruLezPypSuyE
    i1x+U8SwWtguhQwol6tkpIMc6f/gVWIjLZ2EeriTQ8PilVRi1m1n3kqB3sVFI3ToZ+yGUI
    qGeINGrJ3eLucZ6HiGf1YnGbFxFY23B8Fn5g5l+dKAwS/oGtGU7lm7roRjeuMdmygVpILj
    gAEwdmEUV1q12vmUaEEehf9e/zyvIK9GWDvKpCArd4XhwTAy7yAH6C+g99sG7CfCL3pfA7
    fRfWKgY/XX1P5Y6Dm/18GyYlaieBVijg2Szs4gA6uDOlZ41W1O+h2XU9nGynp9/QtUkVAe
    DYVYmmePj2hKr3gKV/zZoOrgGfNScpiE3VA6j62zt4m28jHGhiO7GuWIq27i9iILQIqiy2
    f9DCVaXyfwTrjdqftUYJ+QWc9GfmAk1+al19ZPLq/TmBUm+vX0Ukfro2u/ukj5KKJvpdZG
    C1/5Wr0n1B7BnlYPcIGiTnvnsuUtALK7K722ZTnhg6Fba1NwCnNOv7LYY3Mmg7nvMA3ONR
    LDUXHM9aeGKjd1oU9RPc+itYQlwu6Wm34PxY2tRXH7LOBozyq5aLd+OIGEndLBhK5vk/QZ
    PzVUFNlLhBtXEcuXWfuhLAFZWhp+kmaHdqICAZyOwBupXkbCdg7vXgdjFd5w
X-ME-Proxy: <xmx:ixoba8GKyTcF67n0GzjEeY0y8c1xJ961Sv4RYyat7rEFxM-9k2tYXg>
    <xmx:ixoba-yvpshSKJs5Ukhenex25dV83qnczKJBLoZQjh8aOzk7gqKcfg>
    <xmx:ixoba1s9LVVRB8qdW4jkbP4hwtH_q4MNoCCJr4Gdw6fs1DTTSXVkCw>
    <xmx:ixobaz31MeuWLwP7fIaNTX1YW2zjtQTyFpVRSDsablxlteZq2qFMdA>
    <xmx:ixobawJ7HB-yZx0YItJripIcu4JIyi0oss1xFhE15yUOIwuIaeZ8H0uN>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 16:32:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Fox via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Daniel Fox <danudey@me.com>
Subject: Re: [PATCH v2] clone: pass work tree to repack child of --dissociate
In-Reply-To: <pull.2346.v2.git.1796835092723.gitgitgadget@gmail.com> (Daniel
	Fox via GitGitGadget's message of "Wed, 09 Dec 2026 16:51:32 +0000")
References: <pull.2346.git.1796244340074.gitgitgadget@gmail.com>
	<pull.2346.v2.git.1796835092723.gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 06:32:57 +0900
Message-ID: <xmqqo6askeie.fsf@gitster.g>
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

"Daniel Fox via GitGitGadget" <gitgitgadget@gmail.com> writes:

>       +test_expect_success 'clone --dissociate starts daemon on the new work tree' '
>      -+	test_when_finished "stop_daemon_delete_repo dissociate/clone; rm -rf dissociate dissociate.trace" &&
>      ++	test_when_finished "rm -rf dissociate dissociate.trace" &&
>      ++	test_when_finished "stop_daemon_delete_repo dissociate/clone" &&

When-finished handers are run in LIFO fashion, so we stop and then
remove, which is what we want.  I actually wasn't suggesting to split
the overly long line into two commands, but this would work OK, too ;-).

Shall we declare victory and merge it down to 'next'?

Thanks.
