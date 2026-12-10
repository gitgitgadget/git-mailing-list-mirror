Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940527;
	b=Uo8GeCFwqfXP42CWl6v74JFhvqo2IscznjSNVePVJD4dJggMwlY3LVR3J7Pz2rxL2Bby
	 2+ZUQEFYnbPUt8MumwoOaPn5dgc9yrTbRPfQIOzfMek17SltXGBaBzox4oVnXNn0NSlFk
	 70wV9+ryVDG5oJQuIGqMpvHkXoPupdSkTBqFkb3cwkCrR4CkRQ/rE6rKLubAcDLXSdyaV
	 fGw3pveEwJnakEFAOVI1ZL0cfA8JWh9piFGuLjrxRp7Pc89rgl/kqzIKFUynhBBrCYdRn
	 Yu4o6WJ7qElhy6gmVYpM6TcIWfihKdWDBYxWMW0PLJCmsk7iCIlcBrSTqEDiZPi/q9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940527;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=HcfuQqK7CkovwGMO9pVD5oYNsJ7JaSqr/uEH8aoscBY=;
	b=aLqBmNl2/zYJamiplnKjg5Q/Pi5q2nJkMcz0XASveF9gSmJwcfe5XrJffCwzrtpGOGBM
	 TNvrssTTYTXX3gwKcVigfNAh+I10srUDM39ElebH33eNMcvAecCxOPDf7Cqj1lX0xDhOL
	 moHqKRwAq2pHDA96mX3zZEJfuO5tKUrVWjsQRAXi7BzmS+/dEO3lMVFEBmhu7l6MltOt/
	 RJXFsCYQtRdKE6RIT3X9IOmxeMN7NbMZHyKOGMbPgcjxc3VpXqwhQFKSI/8s5IHwaYNoI
	 9FsCrqjNXkF34vlYOgSoJhYSGCIOo1k8AstdbdGiF6ekiymfv1ghjIohVpPoO1Exr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=N5IeYjp0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dkjAdz9U;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750FC606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=N5IeYjp0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dkjAdz9U
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 72E63EC142C
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 17:08:46 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 17:08:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796940526; x=1797026926; bh=HcfuQqK7Ck
	ovwGMO9pVD5oYNsJ7JaSqr/uEH8aoscBY=; b=N5IeYjp0zgpEl2kaUN9yCsCDw0
	bNunkL/RHSeXB3mEFHozet8YqX+1x/jHfZ/n3yFd7NciRcISn+4oUL6rMqSsACoI
	cLMDyZ3K0HPFyQfA/cwje8OPRoz6Fs9HvoaQlS5bIGLqMwDnRzXQN/6JUak+/Tox
	f5wcKzHYDgAfYJGCUVgmFoXbAIfe6tluxHL1FTbhu2bA4IbuVm6mTiriNTpyxCCS
	Q2wbD4tvYambSUUnBFjXMgIMi/juzLmdHaJHfqI+JwixKBI1hfdiS/LiNN6OaEIC
	uvj+rnjQbrsInE+q+ITxkxSZxFMIA2e3YEKBjqAaF+Ono95cg3WK58JPJ6qg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796940526; x=1797026926; bh=HcfuQqK7CkovwGMO9pVD5oYNsJ7JaSqr/uE
	H8aoscBY=; b=dkjAdz9U7OG2bBnVVVMdRbqNvi7UDlXf8e+JUCAlFrl68MRBL70
	YRm+Y0j3XcWwp5uDN46BfqBSrDHYhpnhet+bEkddJOB/kjCFQxvU0EcGdIZTeMVV
	rVyL2D8rnnb0ijdyRMtttupQYKDgtXL1idYiskrCQVQk/cmHoyBao7L4MoM1b5wN
	Fl87oCpKP2w7kn3njZIdo0OaOMXmKcq2xqh3hiGVW3s+AFTfyUSkFidlHoLjupKV
	b7Hi/Fywjk6VynnWdsZ2uh9Rfu8mWkVAGTMPTNi7MRWchK5bCnG2KnftEVWezSFd
	SmnkKbSB/1cQgCohxqPo4O/ccEYhCpaSdtg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796940526; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UUmau7OhUbgg/kSp7zABNhdIlEVh3XVeGHp4lcScNnhMiLO
	vuefYUrYwkBoy8aATzbMNeH6PZP0Dzp5pfL9v3vfCpmfV5CF9Ja5odljSJbeXPlV
	sfrFlV474r2mQH/KtJ+C+HJUizJtaGliI4oS2EJ9QHwUEZ1s6P9gxr1+Pb1IHLll
	hv5HOTRg0+9HufflXKupmxwpe8GgJirAjRFMhGuFixVZiVPBYJBKcYDB275uDIGv
	O9BG3yUX4Cs99RMtjyHu+YC1hqLRThg5vIjFXQMqmA1fk6jJKzFiF0b6rjupG3JS
	JWBDtYhXkOPVZzE4s+Hzwd6jeYd5IVMVYJL+aeA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KRco3dFjzD7wHeGacGy/lUOv3eKbe2ftlyh8Oo0yPrE=:wCSK5yNWgoLWVLIAIlin5H2KkbOEJnjdGAZIn8+rSs8=;
X-ME-Sender: <xms:7iIba8RuTZFaDEmlvbRfuNo6xjR_V4zdKVNZjfz81XEOMk9pzm5dyQ>
    <xme:7iIba9eCnXsbwvgdctH8iMeEAXga9_crMA1gGuYhJAOuDtN3Ic-K94P-keZzrkrz5
    LxK5ipTvXiLMxao0bhxBsXouezY1ePogWFsie4vO92k07wM18jBuuZO>
X-ME-Received: <xmr:7iIbazo6lX6ltNuOIVJbHy60aY1fDu2K1z_aqiUK_Lcq8tAsz7yRmyaUFO1aWTdQWzqAlCWKuGSP7glycxHmgVOc-jgB_-3XslbJ>
X-ME-Proxy-Cause: dmFkZTElXpQq1cM1abnIM2S6BAhugBBk3eaCafVw1WgK4ERbx6aeJkOA79G3cinGepYwJ4
    jS9JuCcMnOxlKWqIiaCXLKaVucZoxbn45JIwU4TvjmoHdVX+RA/9ZVehASbfToSsBilg4s
    euKuUqvOrb+SEeOeiUhnXvIv+/eoZxrilM+6Oa0BokCHQfGTX0NHFj9ENeDiwuQ+eD96G6
    w9C2CYhjYqVgUCldV089DSMFPgCASPJ49zo62GeCBwK5kRt+17SRY1TJP1KAe+4VsrJuQb
    Nq/9pEtXW6yjHilOXJYmcdGahK/Gxad/NQnLNElitTwwOfv/LQqqHV/o8/Dopplq4+gKAj
    tF4dbuV2W6m1FsD8WKlHbhOnffTSMcYvsJzoOoD1lu1anHSqnNZowZndulpiIRW/Raq++2
    9bcclbJE5mmIP2dkn9YdjXxUnvwXllidKSu1Ll68Uce3JF1W+JR2FOdsVkyyrHsHnwmIlX
    PqAF1sh8WXzAxBVdr+H0m9ycnGP8XrDgph5O/V1q1jzBAjwiCYbWg3m1o+ptmwnBHjiCeK
    7Gf12vhdK1OsYNfHPRQXUtKgZW7Hmhb2ms1dlwLx7+TIrO0MGquk3Uw8w7X5GjYSa0PqoY
    NH1rjalJHLPdmA4SRu5hTRw54rV512SIEgJGlOpn/fi3jqBGRNxYuaoGgJMQ
X-ME-Proxy: <xmx:7iIba29WP9Winb8yDsvsk6soQdeAJxVWsCLk-UTtjOZH4lHklGuFvQ>
    <xmx:7iIba3dWaQoNNxc6_gqKI1c9dyimIPeSVa2RMSCHIQ5KvuVkmansog>
    <xmx:7iIba4LZbIkFDYpOkDuEvCtj_VBk7hyMH0cQayNCUnpr3wZY26HxCg>
    <xmx:7iIba_jeo5xcyKnzThs7x0Vp6bgQd72PcspdHy9mthsgUMT175n6Wg>
    <xmx:7iIba0BZJHn9xzzo4xrmTDQa-zu89M9VbCzuFSLP4h6ay0Ll7fGcKNcU>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:08:45 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elvis Pranskevichus via B4 Relay <devnull+el.prans.net@kernel.org>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Elijah Newren
 <newren@gmail.com>,  Elvis Pranskevichus <el@prans.net>
Subject: Re: [PATCH v2] diff: honor --no-optional-locks when refreshing the
 index
In-Reply-To: <20261208-diff-optional-locks-v2-1-c8bcc406549a@prans.net> (Elvis
	Pranskevichus via's message of "Tue, 08 Dec 2026 10:12:32 -0800")
References: <20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net>
	<20261208-diff-optional-locks-v2-1-c8bcc406549a@prans.net>
Date: Fri, 11 Dec 2026 07:08:44 +0900
Message-ID: <xmqqfqw4kcur.fsf@gitster.g>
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

Elvis Pranskevichus via B4 Relay <devnull+el.prans.net@kernel.org>
writes:

> Changes in v2:
> - Drop the note in config/diff.adoc; the GIT_OPTIONAL_LOCKS entry in
>   git.adoc already covers it.

OK.

> - Refill the whole GIT_OPTIONAL_LOCKS entry, whose first line was
>   already overlong, instead of keeping the diff to the changed lines.

I would have gone a lazy route to end the first line after "false,"
to fix the first line, but refilling the whole paragraph is better
in the longer term, as the review pain would be a one-time cost.

> - Move the tests into t7508-status.sh, next to the --no-optional-locks
>   test for status, instead of a new t4075.

This was a bit surprising to me.  I was expecting, just like Peff's
change found an existing test for "status" that can be piggybacked,
this topic would find an existing test for "diff" and add a new one
there.

But it is fine to group tests about  all code paths that the 
"--no-optional-locks" option targets, so the placement made by this
patch is OK with me.

Looking good.  Thanks.
