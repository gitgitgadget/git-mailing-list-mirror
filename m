Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598353;
	b=hT5iMQd/xSdArNklgtC1jdOifn2f2rhqb3MTnd7Ye4Z4MeVduhgRO1csaLUUns4axeHG
	 TZvnEJCW6s5/LsowNi0U10gykHgO5xAaQEl9WiSJB5lPLIsw8gnmllQ1aQ2+VsUmGvrRg
	 xQd7CH63lmBN3cmkOfm5qSnhil/fWRH6+dhg9DtvZM7k1DavI61jvy2PBoRSgRz64CD1G
	 9PZZHRw5q77c03G5hwLVmDRgPpXZqHPlm5KIO+arcUXaKlFSVuHXxmvn72iHnxA1dRX1G
	 k4P2sC1keVdPJJ/R18QNM8pAGsEmvk1s5FmnvZFxH5f9QdMERKJxZnh00+ZMLwfrizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598353;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=buuEUdthw6RdxVJy/itYLsOJPLsi1TuwxATL6Fek3RU=;
	b=yOTOz+hq6q48qb4V1Nrt5U8VuhEfrs+rwsWdTKwtXNvUvCE71oT/dyDLHl1pkunvzvnH
	 gxnnjfW2c+aGikRwdhJPZkNVZW9EFySTA1dHLYCGCWAqy0NFSkZvvi5Ql2MEF0ZG3OD+9
	 +dfDnOmohNnbOueJJdKFHWnn995BF3H1WwC3D7SR48JJRHDHnQP5qJEyqKTYasVa0KOhn
	 x4OluxpU6mUu5srHVRap3//O0Va9RNqlFA4nyl/OpnkYgK+i9ngA2UUSp1fBVZ8vbORRt
	 MopUxfObisCAARuQyQ8A/QJvhVNMMHKmnNgj6BpBH10pSL0JT25NFW3kSExe8yoRvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iX8KXhz4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ecjk3GMw;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDB160A263C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDB160A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iX8KXhz4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ecjk3GMw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A63A21400164
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:52 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:05:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598352; x=1796684752; bh=buuEUdthw6
	RdxVJy/itYLsOJPLsi1TuwxATL6Fek3RU=; b=iX8KXhz4KA9CXuX8M/BFidOI8v
	bPLkq1/9cXZc+PvadQDlD/RY+pFfhwga+lCHkwaumxzx6Fa29sOlevTFm7KMkXbd
	PKHVX4xqBqMqQcIMI2Ctb0I764YGSE/wKozRwkHHZTsOLDunssUiKpbxesiNjghB
	V4euwM8wyN93AwJHuOq0kGr6iNW2aXzL54vPKQxsOVxeBWD2KkWsYHAfAtl8Zbp6
	9Ao53uP8tWZvJv7qF0d0jX0TC6eYxugsHGoB25eE7G5GcsVonGyoQ5dJgaSFZsev
	MCN0RXXR3Jz0aN5yI8LtnljI/sJUACsf7bENm3WaKMsCgAVeTxQ14n7CShyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598352; x=1796684752; bh=buuEUdthw6RdxVJy/itYLsOJPLsi1TuwxAT
	L6Fek3RU=; b=ecjk3GMwKOrlQbpYEXjyxtC6lQc/xP9QntjDinaD6u0rKBtPubg
	mIPrdIo0sJpFQBAQ3a6zquXoGdIqD9l62szjE8zz4meIqBBfMZq1u7/aCxF/IDwS
	xb+35EIBuiFd2GT5AhPwi8GB3I+o/0Mo9cAo5QQHMPJkqYbsOP55qVFU1Nt/bYBG
	CmZkuESoApuGXl+KIMrb/KtqVfyijsgRov9o7C0FEWjO3g7f4gZ6Rb8lajcZvFz7
	v3K1FG/69JpTjNvsBIvM5EubcqxARrjoDGOPxIO9Fz1ygfSqFRwRNRhjWYgBH+hl
	K4QR281yWQfh7/5a7FbFDrftN+0OLTtyzwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598352; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YrnEmvOQy+FhDA2ZUSkfB9BYodY8vDAn1+yrnJdIYUllhqs
	/B2ybFJrCW+muCx8HxS5VdGImFimEYBVW5Lgi3j09nEaTByEpqZKs08ZiHluvYZz
	6z8k5O56x571RT+VmJTl5kM0ABgoNfg6VdFpFszziNFBCD06eUiBPMlDoYln6z71
	kzYyrx3LfZz3NooTMSXqcDW6MkRFS7xLNjlkyQ7GCN/dKeMjX8BWZukgghNIaWL/
	PHolGJ85RiIcREbvMk933Yqu9i62y9Pm6kFsp3hQ1vLfFj9kUQN+JkmC9UZMlyqQ
	IRtpuJDiZ6HTXCuTNOQdM/wE/SheLwCwG0MpTYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:O2zCIzwJs+5HtwURX7tbl8oHoMbksIAuATIXMoPXQfg=:gN51Nrs98S5lMGpL6FQ2CczSXE9FA5x9727rKil6IMI=;
X-ME-Sender: <xms:UOoVa_Nhu8u_FxbsLFXOA-PePE_GXPHMVYf19AOYVv_NGHZSj6SmhA>
    <xme:UOoVaw3t-TlsaxwwyhQKqaTGqaSrHeqsVKBuxNveGRwK7lctZiuUrpU6udqpkIu3t
    Yv2E9Wu5FokLdauF1d7VatKkIPRnSG-KdVOV-IgUfi6wFhKTMaun_Q>
X-ME-Received: <xmr:UOoVa2kvcqvfPHUPWMszWjI9l31di6PgEHwYLBI8Ta7YJzc3eY4GoPKnRrMS4QViEkigbBbKTOeEtGIU23OR5MuOm0VyPq7CXmBe>
X-ME-Proxy-Cause: dmFkZTF7UM4hzBU3cT++hSh+TZkCVnFrnhxJCw79/xTKjm7ZV4e7YH3FT/WdHgFSImwXdG
    eLzvHBNGJ0SROdfEpmq+7JnYIXOonjiSq67pfM0zbuZP8V/EQkFTNUl1o/zeJ49gNeJCJq
    tG44SkS1XTkO/r59oNXwHVU/UWCIg5hAiz+2JKwcIr78nNIFp6U6CIpikN3TIil6lXSwWZ
    Jx4RE3z2Ksll/Erwx7Z/vemtuzAKQZTb9Wz103dYRmMlseF/zezQX78Hh7+rRObmgIp1l6
    KH70RFSuQWssLb7vufhdUzTeXu8zz3aMkI4j4vsoG5SdkScFXOmiMoRJ1bEjjfSRdjnOdD
    rnKsyPnO61uZznQKYXQC9IVXqRD+eEnq7agD6H/emQjZKjoG4CTRkCXVHV1ahu8o3Rc12u
    egs4Ir2lYS++8sSBHTqIMLRzcujQp+5vtrsKTUeAYYGyWyKL3j5g53lJJsN1OiQUMNQp1o
    mq26VS64Iq67clQRiOauN3TAftaZMzu17IymDlZsN5MpTB4mcqqD7CcvM9lax3rsS0WPa/
    l0Niyb52Si2BsPE/HPasrPedKvFzjUrjAGUguk1g7/2fpokOzjWOIH4n9iCAvTJllCwy3m
    bYEYhAwEJuxkIMBEDyr6W6pW8BMWPxBsJ+wpFOETD7lMvD4lYyAWDcQfUOXw
X-ME-Proxy: <xmx:UOoVa_Wvo97Z3N9SbpZMYMp0YzglLChbWhPQ_j_HfKIVen2s8uE8Jg>
    <xmx:UOoVa0vGubzfJvrm-3XgCNqWC1faa-Px-165_lQcLCYaKEnLjilw5A>
    <xmx:UOoVa6YpYR7UXB2Y712d1LDPir8pcN1KpSc7Upbn9UGX6MK4Brmb8w>
    <xmx:UOoVa7UnC-qN6U6EbmPWBJEcL3XtWcvFghmO6e-hNlUASg06b-RSpg>
    <xmx:UOoVa2m2LHYNmx4lKKPyaED1V9TL9a7rXhNmkZEAdUxdLLjsL79WV4N->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:52 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Julia Evans <julia@jvns.ca>
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Thomas Bachem
 <gitgitgadget@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH] doc: mention the tutorial in 'man git'
In-Reply-To: <e9a048ab-677e-4d02-8a6b-c88aafdeeb20@jvns.ca> (Julia Evans's
	message of "Fri, 27 Nov 2026 18:44:56 -0500")
References: <pull.2334.git.1795636878793.gitgitgadget@gmail.com>
	<0db2d28c-0f8e-46b9-9e2e-b1a08213d64b@app.fastmail.com>
	<xmqqy0ad6hs2.fsf@gitster.g>
	<e9a048ab-677e-4d02-8a6b-c88aafdeeb20@jvns.ca>
Date: Mon, 07 Dec 2026 08:05:51 +0900
Message-ID: <xmqq33sadn74.fsf@gitster.g>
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

Julia Evans <julia@jvns.ca> writes:

> I agree it doesn't logically belong in this commit. Basically what 
> happened is that
>
> 1. I started a patch series to update git.adoc
> 2. I started a patch series to update the tutorial
> 3. patch series #1 was merged
> 4. patch series #2 was merged
>
> I didn't know how to update patch series #2 (update tutorial) to update 
> git.adoc after series #1 (update git.adoc) was merged, because my 
> impression is that we're not supposed to rebase a branch on the latest 
> master after it's been started. Hope that makes sense.

We are not supposed to, unless you have a good reason, but with a good
reason, a topic that is not yet in 'next' is a fair game.

In any case, even if there can be a funny and incoherent intermediate
state if the topics are not done and merged in the correct order, of
course, but it is not a huge deal especially for a collection of
documentation topics, I would say.  Once all of the topic graduate,
everything will be in consistent state.

Thanks.

