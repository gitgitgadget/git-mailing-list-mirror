Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803887;
	b=thzX8JC6UkrbxcaAjebb6LEoB7yt/VYBzaHK99bDrP1C/iV9E8fEa4SxXPM8axs3bb4s
	 4WZFv5fd0yLWjkSTzkA0lPRZwqj4mE4CjTjj+1R1xJYPEPV2YOS+vEjHSk8RfdqdctFiS
	 7wJc36Y4za43q0jXgouVLk76PtRyF4liGmp25oK4+dPm8npUPwZMeVJBBoX6O2eHph7t2
	 ExMCwtcKdzI8wUyjoa+/KN9tTDlRHPD6jpzsDcsZJQ9Oybrd8WPZj3Rwko268TmDFc7kj
	 F4ZHPnMdO7PSikWH9g8SAMHTJH/JfPb/oZI1vBkUxvyd13urw00zVA5EBAk7RErnZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Vhzthb9iDxCaLJmJO/lTD74mYKXhsAZlHdDQ8Ofz2zU=;
	b=ahZiBrWbEILqbIuTmsDInX3ug6s/L/yfZ5vPtB5ZjMSHJhaNec9mpmw9LOfiefDrjVwT
	 2RZBUUaQEKDAOyb1Z+13gJBMuaNVX9TK2mEkBUUTznZMmYIWQv6vdWmUp7YSK4/b2Vl9E
	 eh55PdTt8bEj+JwFegvyThAjU45xeh9rccqJVQYkuEfuI/mvbP1gkk1V9r9Sqc1SelF3j
	 MfybpPO+RRhwlwjwL+1ha16kOTfHud/zopyR84sl12lCuHZs+Z0LVoP800HMXlvaA5nxv
	 oJakHJb20fMb0jvkUON8HkSzMTDMUFM5E/MbUel1/x4uMU8qMe5hN4d+EoUzi7tupWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hQS8Qkht;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="fY/+u+yt";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5914606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5914606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hQS8Qkht;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fY/+u+yt
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C874C7A01CB
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:58:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 16:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797803885; x=1797890285; bh=Vhzthb9iDx
	CaLJmJO/lTD74mYKXhsAZlHdDQ8Ofz2zU=; b=hQS8QkhtPxt7aJMO3Rhww/mxdU
	PATECCzm8kKdhvugUEcxI6bPzPvBvGXjoef8Mkuf9XhsbFAaPPyNeq7Cgv9i8Vnj
	RI5S+PezVCCVoHUaLCNf0X6Sbde5FLrp6Akz1dATXF2ZX8Mymq7VyunuG/738XTv
	0dLef84DECjzW79JvcKwmLghWXY8hPKkdueMUWuhfD7PmK4IuE33wM2bkXrQULsg
	Oz5AN9uXZidKzjKD78idomcHRCV2RxXq+KgezIyo5sv3a+ZB6xyUh5akCsPhqjEN
	ef1UDxBjXrdRV0qTjGPC+mqJTRXsJU3fuH1XB+xXAF364+MOwGQDAOlRvLNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797803885; x=1797890285; bh=Vhzthb9iDxCaLJmJO/lTD74mYKXhsAZlHdD
	Q8Ofz2zU=; b=fY/+u+yt0pQPTxy38RCD9tYorIz5wZS7ZWXbASbz52BwrYp9pAw
	eqYeg5bcZNbiwqjLjdsePjis7olf+B0gfa5rTUCHWphGiX9yy0p3Of9pK4vidbmh
	DXjzAv7d7GVbeYc7GcNsB+qZxqQg3vlGn0il739+DK1hPHgXAGm5xTdDuNWRmCs8
	S6osvJ41IOmnXjjM+D5QbnZomtlglkbGVIX5bjiES5Gbt1lnMZiZ8tMPJxu9aobo
	4fUUGB9aRjmQC88baHRLb1ZIuHpFTPTpdI/gvHG6wgIZCyrB0mklfReRenNtqa9J
	AW2syuqQNH4nfVvI1+oG7nT8/+KQC+Ww7sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797803885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DUkO/ShUCsm3cQJB9B3txZvT52JdW5To2+vXPKCzS4aYE4B
	1euPC6poPAu0k9D4+6udWbhzDVbOHau/+2PJ2sb+I3M1k/Ye8G3BjA/JQrjLYGlv
	9ZTutLCBJdk2ZaGJY27mTGWxDrpWIDdTJoavjdJO+/3qngwT2co9VQWNp/KhDrgB
	XNgneCfal05Q3rx2VYo6JPZHTAkjp4SByVOPTutF3arLhoWOz6sf/dg9uAQkShda
	jUvZZXFLks6U4YKtzqFfWRjLfBYiNnWt4SQ8HzghnmnMk/ko4RCGt4PtYeRNxa1A
	eAy//Z6xN2L9/lgixKAUodO7S60wcaUpgJXCG2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ChE+gwiUFnXrkeohUsYG1vD7TQtx+b2Irqu4ANPO2lo=:vAbKA00h79VyMfKEJYp3IkPU8IID7jEVQQOxUBslI6U=;
X-ME-Sender: <xms:bU8oayXO4CbEhoVTEVLASHpTw5Yxg63SGBY6eKfIXfEr0Vl-02mtAg>
    <xme:bU8oayRFep5SZmS34Ry3pA7TAecPHugoJPBgJnV-whdAUsYaNPKQGnpb8sp6WWR7u
    s4RphV8J-uwEZUpDx4Tiv99Zp82FvCat_imn79Z71OL_ud7_pmb0Gs>
X-ME-Received: <xmr:bU8oawMjIZIys7eovPtcvH-FvRF0yTZI4tm1Ea0JdyT89_3QF2dhJdLL-UP4M8rk_rXvWFGH1f5eeJWNsO-7VadcVeKzsDbvDw>
X-ME-Proxy-Cause: dmFkZTG4Dh8bdmmSjRsV03YoRpscgsKlxbWptm2aiB9qMTNFjc5kpbb4BNgUnqS93ai6m3
    w02LgdcZWlrg/XdF4nwwHisOAR9i3FAXViOhfnv/qfB063vK8xFyqhi4pAj21vSn5VVvMi
    zk4xyJrWUTFVeeJGpFiduiPICoP3QzIupbfx4iqF/69wF7xq+oBuuit/P9K86hz2iT7AOb
    rw/Y7Q/QXm6hyBplbuTimudTWkplP3MgVMPZt6LVOveetNKGotKy1dLdEkHOV/gOrRQ0EC
    e9O+Z3KoaMKWLXXlH1EeYwnCiGAdUiFe4hsxyOat9MM6JPenAptfSZsx0Y0+0VmLQtLeTP
    mANdIrevx7DyNukc07IgFNKyD1fbsgnJ7+VWn/gKFjnj1RDIIXpn/XVvCjexgloxwnG/++
    TsuIZ/RKoADYh37NUpWKyYuuuvUrlDjqRxyYZGHAemkx+K8OtI1O8viHQlB6hO5gCZhvMj
    nu2RcGnAD1ejQ/bu5EE6H5hYuJFO9K/kY2NYhgH28HqPy83yT7my6j5ATTDj2Jh1qZ3xIr
    j3RxIVbjC6j49xe7lsL1tuxZ90EuVxU/YHf9Rd0+1aCKwPE9MOY206arlJBBPeay1CqmUa
    4VbHe7tWeFwLSakTq/sNKHEIjLv+b18rTHKRvBsW19K1Z+KYV9r0VO3Gqxdw
X-ME-Proxy: <xmx:bU8oawQKQsLd8wOMx0x8Llqn8_Vn7NLkm198dlQ1S3sDNHDGTm9xjQ>
    <xmx:bU8oa-iqQyW-fdonHUb2LJI2ilmnYHmqJEDNDjtYNM0AZnJ4_DX7uA>
    <xmx:bU8oa59TbPYNO-4btYMVa7Vu7ifMFym6r9_1qI59Hxb028Qfjw8UXQ>
    <xmx:bU8oa1Hr3EUagOJl2beMTmK4abBneyEwyQZVEUXu2VwmDuJhTGRXrQ>
    <xmx:bU8oa3HYpktMy8Xs_Df6dj_E8j0Yme_If3rA4AhRcMnRfZt8sqKCnnyQ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 16:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: <git@vger.kernel.org>,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 7/7] hex: allow only lowercase object IDs in breaking
 changes mode
In-Reply-To: <20260907195941.1024289-8-sandals@crustytoothpaste.net> (brian
	m. carlson's message of "Mon, 7 Sep 2026 19:59:40 +0000")
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-8-sandals@crustytoothpaste.net>
Date: Mon, 21 Dec 2026 06:58:03 +0900
Message-ID: <xmqqa4lzwr6c.fsf@gitster.g>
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

"brian m. carlson" <sandals@crustytoothpaste.net> writes:

> diff --git a/Documentation/BreakingChanges.adoc b/Documentation/BreakingChanges.adoc
> index 73bb939359..dbc46d14e3 100644
> --- a/Documentation/BreakingChanges.adoc
> +++ b/Documentation/BreakingChanges.adoc
> @@ -171,6 +171,11 @@ JGit, libgit2 and Gitoxide need to support it.
>    matches the default branch name used in new repositories by many of the
>    big Git forges.
>  
> +* Git will accept hex object IDs only in lowercase. The fact that Git has
> +	historically allowed uppercase characters in hex object IDs has been the
> +	source of a variety of bugs and security problems in software using Git. We
> +	don't expect most users to notice any change.
> +
>  * Git will require Rust as a mandatory part of the build process. While Git
>    already started to adopt Rust in Git 2.49, all parts written in Rust are
>    optional for the time being. This includes:

Micronit.  The new paragraph is indented with HT unlike the surrounding
ones.

> diff --git a/t/t1503-rev-parse-verify.sh b/t/t1503-rev-parse-verify.sh
> index 87638a4a2c..f07b45de5a 100755
> --- a/t/t1503-rev-parse-verify.sh
> +++ b/t/t1503-rev-parse-verify.sh
> @@ -60,6 +60,11 @@ test_expect_success 'works with one good rev' '
>  	test "$rev_head" = "$HASH4"
>  '
>  
> +test_expect_success WITH_BREAKING_CHANGES 'rejects uppercase revs' '
> +	UC_HASH=$(echo "$HASH1" | tr a-f A-F) &&
> +	test_must_fail git rev-parse --verify "$UC_HASH"
> +'
> +

This exercises the full-length OID path through get_oid_hex().  It might
also be worth testing an abbreviated uppercase prefix here, which would
cover parse_oid_prefix() in object-name.c.

Positive check under !WITH_BREAKING_CHANGES may also be possible but not
likely to be very useful.

$ git diff --stat master...bc/restrict-hex-to-lowercase t/
 t/t1503-rev-parse-verify.sh   | 5 +++++
 t/t5324-split-commit-graph.sh | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

We probably would want some coverage for notes.
