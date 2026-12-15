Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308751;
	b=hIQxOek1i5aecs5MRuobEezY8c3/YXeQ/6Wmg41UaXuuFbT84RBHtM1rcI+t1lYMhelI
	 j5lYx3R3vnXgtr8DH634qHLhdWUiYz++xwloIdwKIPe4DxMSLIxdkd+B4Tu0szPcyq5bl
	 jw4PN5iarzBjGyxCMVPOZVXz9az1TXMIoYI/2720V3gezwe90YKLwM3w3nLRrGp4U4acH
	 uuTBuKwBxKQt2G6a4nHaTInxT+tFOWUaAn1fGbSkslhvSt/8VkSs7VZQZq9+hIDWncMDZ
	 VdO3RR7QZ5v4UtNFRdJ3hEmn98DY4VM21ddL8oEHQWmFHuOtkbVfNe99SUErO6nPeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308751;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n/Ou693WMipuwM8dUDGrLEug9v3RYeo0XRrzwUlR3F8=;
	b=MfdcphpNyz7tr6LMDcns52Grmn0QVSpZrBqwp4Bk9RwubK81o2lLi+fui9oB1VKF37Tt
	 1iSjBHY6Rh1r9/48lkZ9bfPtvwozJMBCwbZqpLuOUrUgarVWbKszxlIgzGvx3L7qTw5Kk
	 pkLkWFmDaw5d8mbrZalXFVY75r9+npY8VKZM3111euCeSxU7ZtNCmQllOuFbRl26jXc4W
	 d1mGxnisyY/V5AK6RJtaKNZor4H9kMSQdgZvFFZPALwg7BqwLAAQ6ck/AEuj4uZS7ubbG
	 rGDSImvGmgvSlC+vFmqhX1OO2039DnmElplqUIYCEk40zWif7vBrwtW7KmVVMs+vsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XsPqkMxa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GBdkxUXn;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA83606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XsPqkMxa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GBdkxUXn
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id E6BDAEC024A
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 23:25:49 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Mon, 14 Dec 2026 23:25:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797308749;
	 x=1797395149; bh=n/Ou693WMipuwM8dUDGrLEug9v3RYeo0XRrzwUlR3F8=; b=
	XsPqkMxaEw+AOFqJGRLg3MJwdA95ecYIvcgScgrZNMwK2mp+HiUPKWyZWsSN1Dz9
	yV1SPL52izE+S9G7A+cQDyIvgZhv/4Y1b5Hm04qnKmODsPEI/ZtNt/XMFfOHBper
	PJ43BCoYgP972hrr6JEgzGSal0vXSjODHUtttUNBPu5RILQwJhsxYphxjHvEfJi1
	AHccN8kxZ51E5/QO0e8SPsJJ9m84u1ygmHx3O9JD68Y7vbKQt+G705TRD7UASnMg
	wJagD6yUYUNFwokLxGD1UMBeUTMKM1/yv8Q2E04vTM77vBd8XuKrBB34qzdfzq/r
	+1alqm9kHS4v+/jcG674Hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797308749; x=
	1797395149; bh=n/Ou693WMipuwM8dUDGrLEug9v3RYeo0XRrzwUlR3F8=; b=G
	BdkxUXn8DIqB/1Lpu+ZvarblKWKx7F9KuKEmdoJoZfgfp9zbNEJoSnToHYoTInOd
	B1EXZ7j2LIue7E6Ji+EP4yD6anoMFsHJflzXw7ELtrfm+hOtoVodzHBgpuAEuLk1
	qy/whbdvFbHp9N3xLy36xWTjurXRYgBjHiEOVSnNDgVZ0YJJmdd7BYEUwBs97ptN
	+1Q2Mtn/3TGLwj1ZDl1KQIUQorOoGovgiZNRDV2pmXUtsOiAtm9xbPxoapCboLWG
	a+weMBP59rdLqFrVqLhMz+GJQp4K7eA6246b2NgAb0FFT7SncLtsik378lyExgco
	uqerVDtxxHG/dSnO7fTPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797308749; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nmkiiqQaFnDYW5pD5ve0I6WeWwjrTu2rz41oZIMUf4tH/Ii
	de1BtSnphhXB/oXImlboIsd84c7f/diPorEvD5hlo3w5Q9LHFwKeQD59Z9MXW5XN
	pwXP5jIKmQxr5m8Qkuq0C+aCL705Md0no5zVXm4YZ6sstzMQ0gOIeRe534+pcf2n
	i8UWXI+TCTPUrgogML9Jdw+CC3vayEpI41aRE0VJ0k9J9uIYXqWNb0NrtI2S9zIw
	A2QkZC8YzKHZ32OsMXtCXrp/Fb017sTfcV5B4ZZhmyDl7Jx3diYEOIHecFpjnZ3v
	87EW9KGOEvOuodx5ZOZj+1YKEb+g/bfN2UQKIXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:JIVd4YCG/IEwO2pmZz0cGkACsM8jGLqNvbru21AYm9Q=:jaWzkgNYnWdrc8w6vWZdVJkRiewEPpnI8e2Di/qpc+Y=;
X-ME-Sender: <xms:TcEga25ZHuS0y3RUyxONwc3Q7IzVQkb9OqiHZTlJOotPP3T6QFpOcA>
    <xme:TcEga-_iFcnDUCVmMi8BCGQmdCKHo36CteUnW-S9FP_b6hi9SMGh0b6pbOQlhvUnB
    vCcU1Xa1PZB41Rdbnu8H1wrmlbW7t0PXGHEjkYhnlGV8h94LKCddw>
X-ME-Received: <xmr:TcEga7oXFVJNx7xi2qIZvvYXRJPzfSC0ptPi0qnx3TXOYcZubLk5sFVW5lqj9ebT7ApA6SQe64z7NOgM6xzxCY3Ak5bqEKLmlQ>
X-ME-Proxy-Cause: dmFkZTEtTtQEYDFxGhxyW5QF58h6WryS83viIYJPCmz/RAsSpCfIUDXjRskZRqd/5xEdi8
    SXk6S99KS7M+6mW7tkRGOqeQW8x3dG0itZcMH1CErdA8ZSptsgzEdpNY+fIf/FPVjXGfgH
    16wAdSHPL5Ft6ID15hQWa33FwV532YH/l0Q4v10swPuksOF4XHRjHF6CfijW5rqnQKPK0K
    e3ZJGVWXiQH3ZoMc3sSUt9to2JLEAO8J4vYPE/dbzRBOP6Puq6wTpEL3Gu+laJW1w2tVJD
    ePJEAjgQDSHks3JY1ww24su6E6j2HvxlGvHVXEtAx4Fu3rqvk1quqwICWGaro9PYpEyle7
    YosbgTgDo09r4HYCr//llwtkbrqek12u+UtF+WF9A9cqskZ5uJalP4Uiydh5bdpK78jNT5
    hTY7pMUtePhG4DZUvjFeDNUJKlqBC1LHpPZ3lK/Xl8EQdNBHTvfY0COIuoL8v/YNu/3sD7
    mOTkP1FAaXrG91zUI4Azq78HHOsDKAqRGiKtyTdZcJCKlwyG0z5SG7Z4RzB9/7yVV6nseZ
    Gtt0BYXhtLVXdyZuTcoKia3AgVqDJxG17egAzm9pS6GrcipqsWanTad2rMyC+n+F4DB8nY
    tsJUhydX/70Tc6oCCOGtiA5ufqr9oz2pDfVWqKjAjdC71CjjFnzcMjsWSgTw
X-ME-Proxy: <xmx:TcEga_pTrYay_Ka8ZEIAg7HQueoe5nxQGxUVqWXSXGnKZ7HsxhSYaQ>
    <xmx:TcEga-3r9W_c0La6UNbvAnQgcaTCuqompeXfqviWqvTEwplSsRosVA>
    <xmx:TcEga9Ff4IIGNZNmResKAwY2dNrJwTkzEtYfW1ytt0vMtI75FyZxxw>
    <xmx:TcEga5HiDWVxLSiTRhQ3MDwknLX8tBL6WomFZHtZWlWbPhMI2Qxc6Q>
    <xmx:TcEga4eahnRh02XMAO7PGidTmluTvvby1RYRmAG_s1wntVOGQqaHY5ua>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 23:25:49 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elijah Newren <newren@gmail.com>
Cc: Derrick Stolee <stolee@gmail.com>,  Patrick =?utf-8?Q?L=C3=BChne?= via
 GitGitGadget
 <gitgitgadget@gmail.com>,  git@vger.kernel.org,  Patrick Steinhardt
 <ps@pks.im>,  Taylor Blau <me@ttaylorr.com>,  Patrick =?utf-8?Q?L=C3=BChn?=
 =?utf-8?Q?e?=
 <patrick@luehne.de>
Subject: Re: [PATCH 0/3] commit-graph: fail instead of writing wrong parents
 when merging layers
In-Reply-To: <CABPp-BG=+JYFO8iBc5aRFzY8BFH4C03=YHOnXn80x44M_Gc4sA@mail.gmail.com>
	(Elijah Newren's message of "Mon, 14 Dec 2026 20:10:31 -0800")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<dacc1f49-23f8-4742-bc8e-08a93e89da1f@gmail.com>
	<CABPp-BG=+JYFO8iBc5aRFzY8BFH4C03=YHOnXn80x44M_Gc4sA@mail.gmail.com>
Date: Tue, 15 Dec 2026 13:25:47 +0900
Message-ID: <xmqqy09r41bo.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Elijah Newren <newren@gmail.com> writes:

>> > The series is based on maint. We’re running these patches in production at
>> > GitHub.
>>
>> I pre-reviewed these patches to help Patrick be ready for this contribution,
>> and I reread them in my inbox now. I'm happy with these versions, but I look
>> forward to learning what others see that I didn't catch.
>
> Junio: these are _not_ regressions in the 2.98 cycle; they are issues
> that are at least several months old, and thus can wait until after
> next week's 2.98 release.  (Which I probably should have told Patrick
> to point out, but forgot.)
>
> I likewise read over these beforehand.  I also showed Patrick the
> deploy processes for git at GitHub using these patches, which means
> these patches are receiving lots of testing.  :-)

Thanks, all, for writing and reviewing.

Queued and it seems to merge cleanly to 'seen'.
