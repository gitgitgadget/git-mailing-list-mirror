Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602490;
	b=j1NK7VOnvZBiaVZAjYRsE/uSSQgiPCdImsNiZ+QJNOGSVWITosDMyz2q8JHwaWmeT5jG
	 DjfHvHEGO/h13mdCFT8c6TQiR1KVtg8N7bj7m2Ra5JVUNdMRwCKKvFOjhhgTl+O2Qi+sL
	 TpNwtCuiqc+eYVfbd7OKnZBJRmu7LOeR26cgu9KVzmghFyaYzYuakusQPXRhT4VB4TTHF
	 HEsfkTkNkGpBsIdgovKXYwFkxmglSZ5sb4TMj60fcaUVvUOc07K7B0x58nu1KvHqD9XC2
	 4IQ/h7TYEpRfxmdxjvsQKZF9903mDqzieCsZbqLTtyBySG3x4V21+OtBqXnq/YqCf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602490;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=6D05H17i682MEtDv2mbapY8E0eRUVF11rUS63X8ESyk=;
	b=VlqFL2McreNUqU7ecvLIAXj9XCQZ78H+KX5yWMHY1CrJ4SU98KRY7+k5YYRT6qG0Pr0V
	 +PTwfoXs2hWaheZDU0vw5hIZUZuLP3/K9AHy8k5mz6XNcBe5QMT0tYJDMEKo1qxn8FYjZ
	 7Av6jn4pYqvQTmTgHt/o3cd0gcnY3Vy70twAXLWz8Hnt2klpN9GmUaB6VQSCqrOW6TJM8
	 5tXNy6aH2GQDyqjUY7ZuFXXMKXRLM9lTt5o8/xwpmfNIeG3R3mSAo98gUsd7ClmpeZ8ja
	 tDlNXydoODRdwHd6YRJPOzjUfPhZSCObEoCWd1phf+000/P31V+ZSHJ9pfFU9tZcbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=afgw0mHm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JfULexRh;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF04606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=afgw0mHm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JfULexRh
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 274DB1D00139
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:14:49 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sun, 06 Dec 2026 19:14:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796602488; x=1796688888; bh=6D05H17i68
	2MEtDv2mbapY8E0eRUVF11rUS63X8ESyk=; b=afgw0mHm0lvZdTH4FQHcy+uV7c
	P5jb6ZRSR5bvTW0JZQS8/qm98GOQMKQFHqHfM95AyqoCC6Gpk7+azE1aqrY+u0Mt
	Oyd0jG4HCLxma5Lo8ipSsTi9H98FsU2ibdE5WKBfU064bnsZtKlZA9FA29sB8s6C
	p3BzFJ07gt2c7IrmTubuhaHtPFLzy5qQsu4aw4wgR4h3q+DYd4nq0B6KhvW4JFhB
	ThEbdvUVw0V5qH+X5jm8PmGG6fxs3Tzx858siRnlSI43fPYCzdGc1tNiJbr2/Inr
	FZAyGUc2rQloDxX0NxN1oRjoXsb7ZcfqMdxBBVu5Gb1gWgtzoSi+zIDkp6hA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796602488; x=1796688888; bh=6D05H17i682MEtDv2mbapY8E0eRUVF11rUS
	63X8ESyk=; b=JfULexRh+a4MR5EvfXVIKbC56HoVZRJOYVptjmIzF3mzwTRFR3/
	DM1WLNCaAYEtew1dk3xrLH7zOqyNpRi2WwEQNAXUmsJDEJeckLNovjloDxMa/zk2
	VJE8iObUtO1HR8346JuoZ3r22AfG/BvdORaKVlct0HZ7OzyIh6RitUaRNi/CX3yP
	P/3rKtQkbGnsL58Y/toq/Pdb9iIz6aFx91eSHfI7jFJQxTC3bXNuOwWFV+pPEGLp
	xV1CxW46R2bQNnt2HQRWZgLIXOmU39YE1qnOdVtdSsKIKsqeEG69joQ3OalkqP8R
	77IG1+celBdwDxqXT/hwX2wrBJONZEYpP7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796602488; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YzFdDgJ/psY2ilLgVd+UODS/mbTUv6eUjIneyq21zSgy9ew
	FfYEvwED3P1MfZsunGkgBltZ3Mbz7Buso5H9sBvhRmSOhhLNE4ToVM9SHRZ0Vz/8
	PAlK2Y2Ti4A+B9cvC97zaGZdlHQC2dlPZwdkqfLqiNRqUv0RqXfg8+6jypwTrYdJ
	S8S2WQnasapZnAJOougK7XJxMn1bOxDDwu8dQz5pQ4vVzQDADjMSVEskMUJUq4sT
	4LsurtCRgxjMzd6uKldMzto/kh6GJbLWukuFzDZpx0eN/Pvw4DPWwYpn7GgIIJAg
	mdsuFs89iIfmnFRGVch68/OjQUgFR4aEsA8lShw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:z68KulVjVS/cNjrr9O32+CtbwoEXKqmk2ehYzt198cU=:8HNOIgU4YzuhgzLa59prY0J6ZGVUamHJQZZdQTqTYeg=;
X-ME-Sender: <xms:ePoVa2WXh4RTUGhHuxm8CB0A7D2e6QuguQ4qjo_SFAF4EFjoFTmJCQ>
    <xme:ePoVa5caCYIjf0-LwogQHsU7f4zctphBpu2OfuIDdKNngbkCWFdNG8s-fifa7s_Qw
    eXEiERyA_Clvj823mkHhpvn5eg47xZUTLD1UpVVV_i9GPhb679uUQ>
X-ME-Received: <xmr:ePoVayuPCqTOKGCthGMJtkm9CRgBK5z5o9XLkxSZN95GW1DZKDkDgH0xX1oV6rBzlByQqDd16gT0hCUi3Bn84CZkhDdBoeG1N1vB>
X-ME-Proxy-Cause: dmFkZTGWLxOwz9QJMafvA0WqbakRz8fnF1kmikBAls1LEOWlhSVxylq0eyDf6Yg5ZQAISD
    WgLiKn3CZ2Hhvr5aD/Xb6pej0rUQ8/XFreZjfPdmzBWpiVf9xvtYSFToYD9M/6sNJ/4pkO
    vNRjUbQi1ipHP2N3eZLTR/4A0qWx2u0nRpniQkr0+Eu8eXAj9ZSOfeF22Vic+WCVqi5GyY
    xsEQYiLcgYXyVY0Epm6tMtpUltldbM6JI0H6t1U7ERI5wxEfT7bhyUFZ3MbNKmNGTb7Pbp
    jabxScYcvWvyKebuhY8g7vNXTuaH06h/zK46Q2vTLxU4cEmw+vmJEm6R83yk/jKprtAJsj
    jaZvwNfDU0iaB0Eq27wE5prtIhO7WufuRxYhgcgTscrqrUwm8gDoG1AhXV05b4OkgDq/YB
    bU5NYKV8uq9poOO3KQL3fXPnxcHOM/lSxwDrHrT4aE1ATyDv7Fg6yHvzt8MltzscBm507u
    SaDkCDgulh/oX9JmKYBae7jJJb/fK1pQUe21jWtemZpLZk1fvcbOcLpAYBqPysJysy4Wpo
    aQUhRdcMOpYz/l+ytmoVbZwgUyNFqJSSTL2oeY05ytT5IiP9ggBzS4JLqVxOxszvSun5Wp
    pe9AxBYZBEvc4IC+QGITEibb+MsI5Cd8JNi6XZXqN6CxR2iYXIYruJUbvkuA
X-ME-Proxy: <xmx:ePoVa4_BZCBrDpGyo0t3fAkKA0lvw0vSTck-nrA49Ym7D2aA_P80zA>
    <xmx:ePoVa92gtveMMHVN4H1FYBEeQmzWHx6JhGVkvHsg16JMkyWf6O0iDA>
    <xmx:ePoVa9BlAYOEy3f4K99aNrX0b8ZDZEFv4-4wX8fC7mSIeVQ8UMZMjQ>
    <xmx:ePoVa5eBCpvT2_GMLJvlvn38_UNkKp4SWoShEjNfQLUagBPFv10rfw>
    <xmx:ePoVa2vXDTCezuRhs3nLjuhL0ZLtEtmcYCmtYHiHRRKiL0JT45KL1jQW>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:14:48 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>,  git@vger.kernel.org,
  Adam Dinwoodie <adam@dinwoodie.org>
Subject: Re: [PATCH v5] setup: fix hash algorithm detection
In-Reply-To: <aw6A4bX0pnxA654h@pks.im> (Patrick Steinhardt's message of "Tue,
	1 Dec 2026 09:10:09 +0100")
References: <20261108011633.1772000-1-sandals@crustytoothpaste.net>
	<20261124225952.1616547-1-sandals@crustytoothpaste.net>
	<aw6A4bX0pnxA654h@pks.im>
Date: Mon, 07 Dec 2026 09:14:46 +0900
Message-ID: <xmqqecbuaqvd.fsf@gitster.g>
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

> On Tue, Nov 24, 2026 at 10:59:52PM +0000, brian m. carlson wrote:
>> Changes since v4:
>> * Remove extra check for `GIT_HASH_UNKNOWN` and commit message text.
>> * Fix tests to not call `test_config_global` in a subshell.
>
> This version looks good to me, thanks!

Thanks for writing and reviewing.  Let me mark it for 'next' then.
