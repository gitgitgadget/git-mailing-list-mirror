Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735521;
	b=rka2qVUewgTRp9HlrvJHe7SW3fqqyc5NzzFMFd+EzNc+NtzvurNF8N6XTmmm7nQvgyPj
	 T/hJAhNXtlMTDtAnFF8gpsmZYyLQv8xHSe96sTfXVIoly/xStCe+JFpEPK0PD2fs3H661
	 51/Pwn5iI5i13ja9uxR28F4cWZofRBNhyUUD2i6MkrPCpun2zyz9IT/tvBIN5EYfk1SO8
	 njYmY+5WV8FUUBvPlWMBqwWx7zVRUsflo0Eg2ERg1KTVR9d49LwhwOhWSsW45JFLPoZEc
	 iBTUGpS+FCgvPAGf5o5FNXMsG7Q07/gY5SCrRj9+xfPxvLIBHBDGUctxLxHBBc2TZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735521;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=WeM0/hjsM3Xp5elcQyOqGejcLTGJ+JN7+3kzAq5icpQ=;
	b=rUrl1lRzbWaMLY9jTCNRJ7s29oQDO+q/NKMK1auogc7k9fpgnKQXYzdcAZr9g0ezGL4Q
	 LKL7yHO8RbuhHp7VmlQuVOSTM7aiWHq+GQNy+hai+yhdj6ELv4cP3F30uBmzawfrFOiq/
	 opYCDDdu2pmjIUVdR9MsgYRGExe5tB4Aex3xe/llGaA1SPdtBW/DwLWSMvti57ypL1+x4
	 +UQoTiMydDdsWAYianZPuQ5N7lc5QBbGdLE2mBZF/JQAYz6gpB+Ouq6wJ+3kmCJK3Atap
	 FyRVwVEUPJf5qYBopM+w0lVWdPZX1N1xhDMo4Kil6izqeNMXwHQ3jKF2cukmKF/YvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qe+rPZRX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vig4kug8;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC76606A33E
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 13:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC76606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qe+rPZRX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vig4kug8
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id D04821D00256
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 08:11:59 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 08:11:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796735519; x=1796821919; bh=WeM0/hjsM3
	Xp5elcQyOqGejcLTGJ+JN7+3kzAq5icpQ=; b=qe+rPZRXdL7i4qdjGoJ2b9lfk4
	+KmVd0ROMm13JWPzv4kI6DAvoocZWi/dMR3v4u+qqfj9UrKD9K8zUGS7iJ/f2D7G
	59Q33gvscHn7qklPE/SWNjLGLc8YuVr5s8GIv36vO2J8+ALP7UCcMh2tN7spZnHk
	+YeVHFDb7MYDvJWumG7v9JaK+2E0pOKZWGcqkDaGdXBbBLAFWjTNPnWN5KlVb6IF
	NN4nYAOzMOFDHH42ZLpiyOnfruGyV0wihP9yXm/50ZeO3yiHw3NHrXZ9tzcbBBJk
	Vwauj4dWPAwDp4RCBGHH6ldhMExtuDFNkse124qrT+WtWoe4Uz9onqTGnX/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796735519; x=1796821919; bh=WeM0/hjsM3Xp5elcQyOqGejcLTGJ+JN7+3k
	zAq5icpQ=; b=vig4kug8PjsXA7DdAvzO7apv04DzoGp2ufdfXGyk/0T01qC4kNC
	SCxEjP5GAFYPed3GgWQsEKBrUBmLJhpmRdo9aYrNmgmho1gdJ5qPDd97tqzIM7fq
	1gyof7q3oroBaBC5RqSRvp86Y8h62FUy5DfrCQFLyFuIpBbmDoIR/F0VyQcPNv04
	LUQwfS0K+A9V/FokzcoMYvbCTZlkDwGNtYhzqpzncwFYUMuGehvE9rNjUlaXg4ce
	hN0Qys3hi8/HvIrDA3ZpXX/5ysSY0M2H3h/jBHvs249GumvArmIKr9Tjg4hCZ8/6
	Ke2xqnG0zELOwcsjwADT8xBESxOrjBdA+rA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796735519; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:raIz/uHTRlaGxZvP2Jsak8OpswOfSqftaRAtsa/CiYM8OQR
	QqWxSH2jcv0/gu2o2Mx5040JAvB6ks1NWTksLphtUrnQJdHfoMdnw+a31vRKXSct
	2bFS7Xm9KlSS5CujkOLeDNrOk/BNSL2/A11JsLqX9W8YyaMLtIgzW/vr1An+sUNt
	R7oA96vylUIxMh8XUMkK7qQys9FuztLCGSVMyBC6HdYQZ1WPWHN8IhzQMlpq/AA6
	rBj0OT9QfgO0l/ObFu8v7mGjeJGkOIXo4coiNODXNtSowGKxXrS4RVQef1DJWteY
	SnmJ4ejzxD1urZDFdlqtcVuNHHtPiRaOUqqmFuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZHUkMk7sDuk0nij9dODO4AF4Ar789eEiy0aNVh/lchY=:f9Z6RXr+/7avjnxzPAJELhjPSj+0cf7Z+0o1gbefsuo=;
X-ME-Sender: <xms:HwIYazYEKo_RFkuf8th0J_v6LXTpa1UyXdv4ce9TcE63Mm3iwTdYFQ>
    <xme:HwIYa5Q1oYUqEmCvLjClAn5ViCdFWtOrEH3SyOl5RRJuxHKBV9E7er7Z5zdty6yBm
    Dz07JxxbZNfKhRDCnfwY-Hn2Sqyx8UOSrYy4NKmJ2UZC_XiRXHuQg>
X-ME-Received: <xmr:HwIYa-RaSRsa_0Mbd64aEtRAL6PvcgDiVmeG51goK3oYYWFpauWNTR9Owx_elYeRxJQVm0NEgKQY9U8SP-hwmVyLLjf1OwUExN7D>
X-ME-Proxy-Cause: dmFkZTGakXXTV6xCWfm/n292hYKj8w3WJDkk15Ko0lwN0jnucONRWalDc+hmgnF5JP/2RL
    UNZ9qDGosPyXglXF9BaawVjhFi5kAur+/w4vOaHyBBDii+2bQU9ui8sl2N/B+GyP64mGC5
    oin0tzbQCX3bhLoo0FGa0X+0MxN0i7ct4PET9ETg4QHPX8s6Cx3KyGTMsg8KSDd72GqE4N
    pj4OlaeOUrCHJVRNpoGC7WtkXqaoPcY7H7CPuamunmKPWtC1x2RBi0QKZA+KrJIp9Xw64s
    aeUwl6Oatol7HxW5rZewsQJNRDmlz0s0TdOY2JuDJYHH1EdC8JEQmsWAhQW4phZJ7WEwYg
    ziNWCOgi5088kAgYR0JAnwuOXJaQ/T2W6C8wpCOwCWfD1iv8jMx5YcXOcmhnXGmIT/4fWK
    c+fjoNdd//FLbydOG+s8Q35L+pCmI77luUrBrOywprYQf7xf44GkaQOCIKCW1r+RwPP/65
    dQuSuNBGleHXMvpvR+YppdgjMmTo1HMFXI2EtF9gaecARyBayH0uGRFpMAH+pTC/uLba2X
    TpKbZNuvROpYpxXMO6plWALSbI4x57n2VaG4dkTnyQnejLYXAtqXI0aehnWel8BhwDLbZZ
    x1sBllInQUgcYi64QPZ//yH/EE2eJhOZyslHsqHCTgXyiEZrF4Kk+Hzp3bWQ
X-ME-Proxy: <xmx:HwIYa1S1tY0ZAyXwctCQozkbyrvWV1Pr_UZulWhJ88UlHKPYlyhJog>
    <xmx:HwIYa75pzc21VgIp-_mHqowEGa_YMivgT4cJRxyEr8-bnyXX9Lz63Q>
    <xmx:HwIYa50Tm3BUYy-xYQwr0ei_-dh9iYsloeoBiZYfDckllWXY2aIQQg>
    <xmx:HwIYa-Cvm9ZCowE9aKxLzsi26tLe8P2eYKR-f8oEas0_1PA5rPlnXQ>
    <xmx:HwIYa4tWfQuwMgA7RXGNpFmOyH7VTsnutmnjApNUnFJmYtwUYvZ67WJa>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 08:11:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kristofer Karlsson <krka@spotify.com>
Cc: git@vger.kernel.org,  Linus Torvalds <torvalds@linux-foundation.org>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] describe: count the distance correctly when commit
 dates are skewed
In-Reply-To: <CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
	(Kristofer Karlsson's message of "Tue, 8 Dec 2026 09:54:29 +0100")
References: <20261031065525.19883-2-torvalds@kernel.org>
	<auiGP4XhObUzC9vD@pks.im>
	<CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
	<aumKXUS7_x0i7ZU1@pks.im> <xmqq5wyd4epv.fsf@gitster.g>
	<xmqqo6awzgk2.fsf@gitster.g>
	<CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
Date: Tue, 08 Dec 2026 22:11:57 +0900
Message-ID: <xmqq33s7yl0i.fsf@gitster.g>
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

Kristofer Karlsson <krka@spotify.com> writes:

>> +                       env_override="-c core.commitGraph=false"
>
> I think this is a bug -- we can't have a git option here...

Yeah, placing that before "git" is nonsense.

> Moving the option after "git" is not enough either: with
> GIT_TEST_COMMIT_GRAPH set, prepare_commit_graph() uses the
> commit-graph regardless of core.commitGraph, so the CI job would
> see "known breakage vanished" again.

OK, GIT_TEST_COMMIT_GRAPH=1 overrides core.commitGraph=false, so you're
right, this would not work

> ... I am experimenting
> with some type of way to improve that, will send as a separate
> topic if I get anywhere.

Thanks.
