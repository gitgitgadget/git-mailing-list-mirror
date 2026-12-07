Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603845;
	b=4Lz6YBht+4CAIMr/tQKJrPNLLgCWQhefs70tNaRifQOFcrq9X9PsMwMoBM59A3VKycvw
	 ec6RglUETTDg5st4HZIMHOuRH3RL/SXv67Z7IG+H3sgAp9PF3t8aMjjV+io/f0EJKDrbX
	 CHUJDBClOdnZxCc6DqqI0evDvQj3ygDQofYRMufw3dHJRQs852yWqUM9JuuuHSLvQVIWg
	 frQW4UwkbFJ+zzLTeqH6ix3sy/UwN5fn5CVeHBlOcLl7NMmHkPnnwS50qOFEauxh5r/gj
	 XZH1jDnqBHfsFFBf6bVeodVCuJFRh6DgZWtEExYtnL9UuvGNy8NzTERdSsWKa9yTl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603845;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5AgIQzv1t4HNxDZorgQit3Uoa0g7TlLbIP91vKhclsg=;
	b=rNWVqTm5dNo6jMxM9C0yS3NGmg9moiz4vhE/qJ1bGqNVZ1S2SD1cVpR0eQtUpDHRznLu
	 MrpT0HbwF/+rCCK1QSb91hV8DryO4N/LhtFpzxWuNKZgx9cJS6V2u8acgUeNrIviU0czr
	 5BxgwaT8T0TjYnLCDlw1BQdlOLocmSiWRU2fjwUyu2JoMvJLnBNLx8tVC0a5Io4wsL4mW
	 1L/1ealIp2AOitA29htNuPe9a+o4t57LsephN4pL1pSXirqsCNHELgLDCUqKwE1DUgr09
	 3QESveNgIQXu58xNJmqWvBs9vTs4ChYuE7uK8cig2luco4hZyeAtwQgxpKuLz6I8HHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=P8Uhghqn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hJEn0TOC;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CAC606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CAC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=P8Uhghqn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hJEn0TOC
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 079961D0015D
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:37:24 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Sun, 06 Dec 2026 19:37:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796603843; x=1796690243; bh=5AgIQzv1t4
	HNxDZorgQit3Uoa0g7TlLbIP91vKhclsg=; b=P8UhghqnJl13KkmXfs3bF7/LXE
	OhlbBzyxT705/gbA9Sx1XMKK5sRmFpyplvmJJM+uftINiin97B1QyRJS69bL3Hes
	awIj8HTXljm67eJfONbG0Ohet1BLlDccRfIPtxhyeqDMSNPcE29QFId3bArOxve3
	8wE1et74heRyrsO1EIGDqm++oa+jDQlR/9OM9RZlzekQbKGze7vuKA/6jz9dZoha
	euEvCKTROKZQwY7wCU253zm25yl+H+lWeJq2dKQD11nuIfAN+tcuH3VESKE+151m
	nc/qsQ3PC+CAt4IhOUhf7jQFRE4NTKWs8C26/TvTXFQHP4HY3759VwUx99qw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796603843; x=1796690243; bh=5AgIQzv1t4HNxDZorgQit3Uoa0g7TlLbIP9
	1vKhclsg=; b=hJEn0TOCvct6g8kPQImJQvkG1rw1EVJA67bwoOHMSVg/E4q8Vpb
	RBwyuKydgMkaqYS92bffAQpQ55IvTRulGLdLjuCsOuTQYyH6xZS5byYUUzAOuOp6
	Z03ZdZETUJc+D7nTKp7zY3RE9a4/vgCIB0MJ/tznARymMnr2cWjcoGQmgq4Z3ggf
	6w/grzgF2Y2cKQD8whGPyqlaXkyb8+ipY9Ip/CviLynCElpzmxPjfu7Fj8xk0nrq
	sYGnC8ZyP7vRRN8GWN3G+PG5As21SFxbs8+MmO9bugA5wycPJZmfEdOuv7nZAjjX
	WJSP/3vwAkygQ52Mf2rdraFtlBCMORrrjnA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796603843; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RCM++EuTM4SnG28F/MsRsbYf7tp06O7jGmLZDoyC9ZZsjL8
	6Nkq4PEUu8l17OPYnTHAqRXoYJPKtzwbc9gTCH+V4ItA5hPqEcDy7rMgFfJmdmGC
	vBZU0Lr+JGOTWsZ0vWuKsbcmPQ++sz6CG2CwmIzP5M+nYmQWo+9ImZchSNRLGl+g
	W9y0/1K5c+583zj4REssdDJqupeYHR1TBJlC05QlEnL6E3OfJFcjPsfpiKjtheEN
	c4qboAKhS+vm9a/NN5mzsyQJu3bPeCz3igj5JDJE4UliSfiS3XpOCAZklvTxy/S4
	IFMZ3vPUn68qHAo+/wbD5NA7tPM2hpcFtiP8vXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:rphGlXWKb9U9Fhv4oLh+q39WXmLHFFIBOKOy40a2ag4=:9APOK0N5QnN9k85QDe/OgJ55zOuTm3A0hFN8N6/p2bQ=;
X-ME-Sender: <xms:w_8Va6AqjmE3xAUnE3tLWmcmrpGbPQtrOZqFvU3zEWO3YiqD96XF6Q>
    <xme:w_8Va7bMgGo7B83thuuNYDLwyWZpssgFBVjgdjKFEgvJxMtcJTxZuHAITuDEGY89_
    5tGhZR75aMQjF3WOyykRyDq9tph2t-DS3E2cHcgmJngN4bwkV6bSe4>
X-ME-Received: <xmr:w_8Va15AnT_-fEhlmGWQkeFetNrIFb379Oo-m1tnTncR-qWka9THh1DG-glzJzi7gVl8xLNk4j5simZzaawmpt8ZU1kyjDZtOWX5>
X-ME-Proxy-Cause: dmFkZTFEYEsRwCBvDW90H1IMvQHxkDqXBynlKlRVZQERJk9DMHYryH07aacaGV9eHa/Ua6
    cXwZ/iGPciUyZd1vsesZJmDRC9Qyh6ABRYTurOKszpoFnYHEG/MFWJv6I0kQGFmtTd0DWJ
    5sOxh8Ox4onmG/lqZ/GmCjNlSx4WtdR+rF6NPSj3TqomSnJ4vnyg5bjzCfbF3NTl8o/lYk
    K2QZ0ooeAe1k3VnBS+JV9t8NUIowB0OOjM81961ucZQ7v7yYuCgpv7p9L1Sd7Xnd1pNRn1
    0XJ5C0Y40wJW89O1qShz21jq7og6Oc4lPwfdjLBny3z5q9ifRMmyM3bW50xhHlBF9ymLSa
    E8Iui6PMxAtpugaENVvkd5boQcvrzvhXueo+p4a0fyJZB774SVMTe90DxN4y9zI3xZh94m
    HkdYEsZYPNLcc9cWSdsu3rPno6dAEkBcDKPYN8jzhqHRQfWYRCNqFJL1gXbVKMwtLitRbo
    8/QQna13nKQh3fVrVSas9Ifwrta9JJreyw/pqiK0GPU4qNclTH9Bn1bCU/uvJPB/P+OtPE
    0PhT1kJfw3goY/DLiwU9t40rUAZA6AGGqykfPlH9DdIqkwCbcuWVHjDb/1N71P+xm6xw6Z
    vC1XbVrSOJYUTvFfak+GBb8tTEBnL20tn4eSuXpR7/+AwzRN7204zOYSK1ew
X-ME-Proxy: <xmx:w_8Va0YGEr5-55T-y-SdsXTLZvMXHDT-K1Qjra-rk41oQdnJ2_59cQ>
    <xmx:w_8Va8hM7dDNqMp5UMeAfaK2_AIS1lI-lMFiujyHazM7-nUb6gXaMg>
    <xmx:w_8Va9-6YWSjGOOaDn5Y0fvcyKRGvKOGn0iXGJC8QgK92D67mjhVIA>
    <xmx:w_8Va_oyTolkrJYNBbSxKMp_M2iXBh_IuyA9MGE-WlbItdDEuvEhUA>
    <xmx:w_8Va_q7lkN8yyKf5Z78_8TObRBgqrkpAnwLuFKSRfdOnz5zG-ERd8U4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:37:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>,  Karthik Nayak <karthik.188@gmail.com>
Subject: Re: [PATCH v5 11/13] builtin/rerere: use `OPT_SUBCOMMAND()`
In-Reply-To: <aw66sosWGIsmdPcA@pks.im> (Patrick Steinhardt's message of "Tue,
	1 Dec 2026 13:16:50 +0100")
References: <20261119-pks-rerere-subcommands-v5-0-0c1092b88958@pks.im>
	<20261119-pks-rerere-subcommands-v5-11-0c1092b88958@pks.im>
	<xmqqwlq8tpbm.fsf@gitster.g> <awAd2xxwvH7HCpbH@pks.im>
	<xmqqfqwvsatd.fsf@gitster.g> <aw66sosWGIsmdPcA@pks.im>
Date: Mon, 07 Dec 2026 09:37:22 +0900
Message-ID: <xmqq1p7uaptp.fsf@gitster.g>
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

>> I do not think it is the worst kind of backward-incompatible changes
>> to give an optional explicit name that you can but do not have to
>> specify to the default action, so
>> 
>>    usage: git rerere
>>       or: git rerere [run] [--[no-]rerere-autoupdate
>> 
>> or something (I've always considered the default action to be
>> "rerere run") would be OK.  I do not know of OPT_SUBCOMMAND()
>> interface has an optional subcommand bit, though ;-).
>
> So the idea would be to explicitly mark that subcommand as optional and
> render it accordingly? I don't think we have such an interface, no. We
> could add it, but honestly I'd rather not make this pattern easier to
> use and thus encourage more users of that interface.

I am of two minds here.

There are so many things that you can design better UIs for in a brand
new system without any existing users, and this "there is a default
action that will trigger if you do not say anything, but sometimes you
would want to be more explicit than usual so that you are not affected
by, and you do not have to know, what the default is" is one of them.
It may look awkward (unless you are already familiar with it, of
course), so it is one plausible design discipline to avoid such a
default command and make everything mandatory.  On the other hand, it is
not too big a stretch to have a default subcommand, if you realize that
the subcommand is merely a way to specify modes of operation and not so
different from dashed options (remember "git config --list" vs "git
config list"?) and also that giving a specific set of options to a
command often makes the command behave as if no options were given
(i.e., the default behavior).  Also we are not designing a new system in
the void, and having such a "default subcommand" would be handy at
times.  And this "rerere [run]" is exactly such an occasion.

Anyway, this topic itself does not seem ultra urgent, and we will be in
the -rc period for the rest of the year until the final release.  So I'd
give the topic a lower priority and perhaps let it resurface during the
next cycle.
