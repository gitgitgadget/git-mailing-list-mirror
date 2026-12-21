Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822746;
	b=blbWuomv87yCosaWoganfAzzZn4WZZgjvqzB4x81TcBEJRQ4UoBwoW1qeJhnImKWwAp6
	 rw4BPvj5eM7GPVKsE9Col7OhJmofpHXzMd39CB6+VybUAO0naF1wBv9QqCB5CSJowL42i
	 7ETlKcN/tlQ8x/W+Zr0S+allXpio4KzVwzxh8p6XHkBGw+2amjIW2RVQqUA6NdrjCEaeF
	 oAjjDu3Rhr4YooZqq7d7JH9d5Ox0LYolXkHoKMS4Oe03fVp2pzWDzEZZ++0FeavQLVxFI
	 VGjtRW4KoajzaV5+w6WRmYctZZ83bzLRELiJxZf19zj1VySKIM7fSOHy6qIAeG0dz0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822746;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=U4BCDWtIK2NUOa7aMr6PfD9jI7CZ/cbDqAUX7qSjr4U=;
	b=aEqza7cDpDmx4HAY9VoFRkZT1AqKF+/pdLdV+CsqeM+7wQ3+gugqrnR4TAD7IiAB+JVv
	 wErttXLlB6Dxbhz2l5oWG9XVkfgqRKkW0LoffXmoZ1pgV33adMfW5MXtxRyTXKy28spj1
	 FDKXgzNPdsQW6hnA/K2eAq2bp/J1BlxUWGSCyujx/0sGSn0BRDlmPPNQi0+cTNe8lUDYP
	 t+jGMdCgNJFxyizgN7cXcjQL0ka5kr1cLYteXGkIq+lNmKl9crlYSvYqOnN2Z0za4BkbR
	 IysFb1kb1VbG99v1ThjaPjDXg+fAcemz0P3Eni/DqQ7B2W6gGhztywrM3gJ/cL5GBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=snWuVkHp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="w/jQ8lon";
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC752606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC752606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=snWuVkHp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w/jQ8lon
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 335797A0137
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 22:12:25 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-08.internal (MEProxy); Sun, 20 Dec 2026 22:12:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797822744; x=1797909144; bh=U4BCDWtIK2
	NUOa7aMr6PfD9jI7CZ/cbDqAUX7qSjr4U=; b=snWuVkHpsrjTP7WR4+3UHY6BYj
	bQJridqO7sg44cXSl01YFHltYvHTAN0Akke3/ab6WUDGB20xyNv92EEtaz9UhVRo
	FUZ3jwg81gzcKnlz7pDe4YUYmpAMsTzq6ZgCx0Vi4s7l9RjYOOMP+f5xXVmKT+Bn
	DI9ZgHNa10KGZiCSL1FE6NbARCjXCNV13j7Zvd4MKFAEdzgYoQzQu3n1sG6mODIt
	T6xLq+9e6sP0FB1XxIBJOvtCiPeqtL5QRmlE+2yyHsEbTESIHCvPz4YdFjcVR5Sp
	/aU83x8fqcA6FuaG0gt3+c1+lkQCQs87YBs83ouLE+jlT288xZodfWVlObZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797822744; x=1797909144; bh=U4BCDWtIK2NUOa7aMr6PfD9jI7CZ/cbDqAU
	X7qSjr4U=; b=w/jQ8lonK1zfJ1GPP5fhzHsQRkkw59mX8qdHJgWiT5MmvlQ82dY
	egZuItDEhAJcFeF9OLsYzBnlT9h2NFJV5m0mDTXDFE0c7zVxD1UNOl28EhBHTOz+
	SCGTFVn1lZishrcF3bpQVOFnbyxgySvFk5tqscY35VIoGcj/O2alGRyWmzQegBc7
	JYQWnL3Gndux9rwenC08ETEG5OAJo2M0FmOGQSh0xs/qcPHyozqyTQXRDNTxjy7s
	fOqPiQAG/rbUfypy/R4xnTot2g5YaZoag8JjPsVLdmf4/Fm1HfpU8yJzwuIoGeB7
	P8C7m+95lpZHsMxm4NOIzxgla8ObtEniocQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797822744; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eGmdivqJKaiAf+aVd5vle7yjWwV7t2rdovHNIbIsOSH8fse
	4UKSrgXjuVwQ0/o4llI431hFFn1s9k+BLAbVS7gVrRWn2Ba896R4rfSWERxmhIie
	KUPHguFdY92eUGzpn00vHgJky94LRLiaJFK8IdRCy9kNXjIFqiexpRfg2xqrjbtL
	K8ptbNFl7qhcUNMfftshIOl076HRSTIgdm9oNUfLE6IdmYKIlT6K6nmDslC9tyLi
	CWhokCXxl89/TD/OAvDD1mqDs9biadlcTJFgkOlekYbS0NxkUXj9tlQYQLApXHK5
	VGT4+Wp1Cm3Lj6bHwcPa9Twr8MV+PdBt0tNffwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:VdRk7ZlEGkfAZ2X7UcdvHFD0PoWuI0D/p7GruV7YD08=:14WxQVS/Pg/+ZGbLsISl7WaVnlfo/SpmmUFXs8xWxbA=;
X-ME-Sender: <xms:GJkoa-blWX1yS5MYbFoVpRNPyQnvlzNTjB1Cn7aJgwgfpYd1iOrn9w>
    <xme:GJkoa1HITH_bUBHAEgVN8aY8WdEXFbIYo1_THMC-3UdYDDV6MQ9bztJ4Q4NNeYim4
    PPoNzCOofQpPlcIjhBqWtAsnsoTeGH3XdouNYiyDUiKe4l6ObAIXw>
X-ME-Received: <xmr:GJkoayxrGWE8RI_EBCQjP92mKrYK3gSq0vAom4lC1WpVuvJa6ghf_bmIJ89isD2njrQhkEC6t3bBF9ysqyA5Tmgw5rrOBK_C6Q>
X-ME-Proxy-Cause: dmFkZTEspYbOhzLlbxfBGHIbN5iG/em+UjTP84DgrUVMR4TctLUBE4qWX2CrP70PKkn2WO
    zDXA9UcNKGAzQuzBJd6KbNKgBi0Rq0zYEdWIm7uAZs6aBxOzxeHroDfckzLSVQWE81lZY4
    D6/eHg03eNqFZXzSaNGW2X7oQoumI5K7YgA9Qo/O2bFGz/EDLvphPAmv4Knx9+Lyl29NCj
    KT81O1yHUTBmBlsVkkN4DwKRxFB0Bj8dlu11kDKog70Y8W/w5twzB++mn8/b3Ic5bNr6Zu
    KIrcDCYTwjxpjqTCpFn62vHjncnp2n+ZoMZZjzTjcNC3hbkaF5HeUINXzZspPfoV7ygtH1
    Pn4fKywOOhWYWtAx7K63STw2yaT87DBNnhajHmBLIHb8s1YBOAKgs/uMtziEpAhVFDOAa+
    XxbbluUb6YOiYCODtN4MpL6QDwSaZRf7HU19HBikWjEdkDkPcmwboMn7ynaS3ZHjXRsRsf
    Y7vdY3dOnr6SsSttqOCV1ifjfnEv/CJX7/4/bzSi4plN3ejE3pCl00XqPjT6kjWLCE4NWQ
    4EYpMjMbLYGpDNcFh+qnxjcUrbG6U3LuMhW++D1PkHxkt4CqWp0EM0HGVDjMNlM2tG+HEf
    8GiSwsE4uV60ZXluc3RfC+W/7XALGc843cF4tC1SGmbWM4eyyWznA5KOX0og
X-ME-Proxy: <xmx:GJkoa3mZmQYcDbDQ8-_rwFG5VsWFsINRsDujCGaUqXyC-YzU2DsgBw>
    <xmx:GJkoa7ndSp90UDKKDQeEPlbq4lUJFgC8BpCKLKYxTZQ24Q7ujV--vA>
    <xmx:GJkoa5y80HlRehWaatWrAbP7ztIWt05QNFnwgmRqHYA7vvlU96uN3w>
    <xmx:GJkoawrtLJ3sY0GtZrWJO3CXEOQAH7kroYYIBhwrbg7E-D-oJPkbPw>
    <xmx:GJkoazxXSQLk2vse-CVWbsR-XYzmvR3zKEE5NLQxnZnTcO-UKJBamT0y>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 22:12:24 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: git@vger.kernel.org,  Ben Boeckel <mathstuf@gmail.com>,  Nico Williams
 <nico@cryptonector.com>,  Viktor Dukhovni <viktor@openssl.org>
Subject: Re: [RFC v3] git-bisect-rebase
In-Reply-To: <ayhfyjx1d6emxSlH@devuan> (Alejandro Colomar's message of "Mon,
	21 Dec 2026 00:11:15 +0100")
References: <asFRVdMTpshsazgM@debian> <asgU5dr0Z3x5jN_f@debian>
	<ayhfyjx1d6emxSlH@devuan>
Date: Mon, 21 Dec 2026 12:12:23 +0900
Message-ID: <xmqqmrpzpbs8.fsf@gitster.g>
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

Alejandro Colomar <alx@kernel.org> writes:

> Hi!

Ho.

> To: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org

I appreciate your work on this, but as a gentle reminder, please do not
send stuff I may not have shown any interest in directly to me.
Addressing the list on your To: header is perfectly good, as well as
copying those who helped to polish the topic so far, like Nico.

It seems that you did the same for the very initial RFC iteration.  For
a change that adds an entirely new command, I would almost always be the
wrong person to send such a patch to.  No harm done, of course, but
please keep this in mind for future iterations.

Thanks.
