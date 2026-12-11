Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961690;
	b=yNjwTx1pOgOU3fAc2I4sJbpmlKRcol6dyyCHTV4YbXYtMA/sBlYu7/aHO4Jk6kuTQ0Cq
	 R/X0J4XW2RThlOcR51ZeVHPRQcWayLuoPtOoS7R2yl5/2EeaXdOlxHcohP9H0b3n3o5gr
	 WBDXVD4i0JK2FOdmO7WbvMbs2hCYxQ1AJiQ/L8UNE/I2a+rvhr75G8jNKy8VqjiyG98OC
	 0Oit75gvmTzxHGqKKGoAb3EETb6KzPeNNGQS27nlHfsUh3RF/fc3nJ7Uvp70+lr3tHmTY
	 LZV4Gt/PBJke7KeZwW9au0eF48c44LWqa4pPFGlce52ev95rkyzVqkGRDkDpD1WmBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=GAJcGFz7Iq2EkvcYZ76jMGMS0FruNAkHgSBvEOqYooE=;
	b=c/yjDKaAF22rLGPZYA1yzwaCb6EhErigT48uO63VFBd7L3BQYxNnqIkhNTdeXTq0Ua2C
	 uuAj8gk/cxba/ly/Wc+uUl2DqFSNvltzmpEMobPffJyzCxsCrzrc4NdCLC4UVjRGr8cyw
	 fqPcf+zx60jKQMGDnG2lSYakMq5beFuLz8vm7P9I8Diamol91zr9u3lF1nbLh7eac2F3h
	 qdoMVu0kSWSLsCWWhn9hxyxHrLuX8fwkeaHmJLJXHU4SJOoMiiEG4AIVkx67zhyH5C28k
	 p2flXsQjfXUlXcaC76iseUjNq/0bm/ADhhnh98j+YiISoUEqvrXm1mZ99OPd4Ba4FGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rVgvI7kJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=az0srgDP;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A19606A325
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 04:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rVgvI7kJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=az0srgDP
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6D2F414001D5
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 23:01:29 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Thu, 10 Dec 2026 23:01:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796961689; x=1797048089; bh=GAJcGFz7Iq
	2EkvcYZ76jMGMS0FruNAkHgSBvEOqYooE=; b=rVgvI7kJUA4qVzUSURunESR04P
	IIZdNO4Cveim6z3pD6SmtRUuKYA/d7JX9KPQqwFIrMVOzGvhXOIOYaZJ4RIljwrM
	HLC8ZB1c228NqeKwNZ8eE0iIrfAnXHEnzjyCr4UFYgI7OHAconF80ZFrXR/wcE/5
	/YljzU+JThtapgoDS1KxiYE03l41JQKE8qs8uPQrJD7lT3eairUZGMteDYAtIBM9
	eGULuHv5M9B8VZtDQonTlsD0qDvub2GF2q90WV7d66YJrpBGGXCMZ9kn0Q/keP0g
	FURAsOF0LKwjj1UQ3isrKBKSBTG3InciNM3Hehy6vTYLZhfyWvrkUjUbZfrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796961689; x=1797048089; bh=GAJcGFz7Iq2EkvcYZ76jMGMS0FruNAkHgSB
	vEOqYooE=; b=az0srgDPFp2UJ2K3a3Jv73+GE/foVr0LVvztDuW7Ysy/8N+9cyU
	9kBUcZOpFWs2FyTOM2KIwgjqUUUh3wrUEi682pFFnwAcTGwbQJsSk9viYXUb8ndD
	RXt1T3gB2moPwQnsfqtbsPNFxY3kdyyvESYUq4ZHhwU9ptFQNkau+t+L/JLBlt17
	b874EPuanGZifTm5HNtn5AGvRgELuorV/oCxbBX70ZkeJy6RmtdLE+cvfZVpqAou
	lUB88qYiek3ohZc1o2GN4J/JkVHZbhZwZtdYB1YPXuWqQhVCktsg46bMJz58AQcU
	1olhd7k5sXXhjpnkDa6yYlP5xwUbgKZuRkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796961689; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QHoKMTpymyudy71CQVlyMnhdL9vO/GHqqo7OR59XKgj4oXq
	E6tNQr7CF0h38/J2MThhrEQnTyTMnvzfp/iVRN7FYw9UxS5x2dcXsHrzXrJiOr1x
	wBFHU+2yNERmSpxXveB0G6mtPj5lqnvT46Q7HshXkMPZPnIwP/Go1r2cWC1sn7Zp
	aDflMDH8ROYuh+YUCfvyZeoFYiBDSBIl/B/OSViFhdZJJKBTs/TrzGE6aPgeNYkd
	bLXqM4YkFsvLX+N+g/Zk1gxv2amTDLZr2HXPJr554FZZki/du7iJjuFiF8vBDi/v
	rC0D7rbXH4DpSQEE8JWXbVK0fUCezN7HGhFkZIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6A+N0RQq+M7wQgplr8Os/wz+ZMk1IpJTwDxMc2pOKnU=:pb5dA8K6Uc1Wg+iS2tFjkKY8BUxBC4q3ibXe3rC4P2A=;
X-ME-Sender: <xms:mXUba0wJd-uxjdVfehIwnYzgOF4tnKiFFckkEPKbywzl3fIH6Rvr1w>
    <xme:mXUba_IjRskwANThiphzoESBnzglowjKTMYDYxGidVjsmnZKb7vCQv6hnS1ZaaC8i
    jqjjF6VuWfOhhF5-Ms9m59sxXCO5E8NIyV2_WuZGvKlpeceJ2tCeD0>
X-ME-Received: <xmr:mXUba-pMU1muPNOGr6DnEc6D85rSP8cx5z67ccrWFbRcFSSHgaq0_0i6XQKcXvUJ2UU09Ru9qfr-2P_n5rMHD6X6BSwdcLSQUYyb>
X-ME-Proxy-Cause: dmFkZTFf12Og1O2a+ijNn9j0xN1c/PXJYYqvJrraWycAwJrk5w3W05xvhmh1Yd7vyUg605
    t4cOOWlHKD4dNtMwsSYW29rotCHb6B+YeeOWs6udY1oIuvi1nXqPjRZEsWrPhJljpdQEtT
    fQb/1VxXxpbGuQQapWQcjdSPe0n1PZZ6T87a1V/mXqUecpJp9zp6GBVpE3jYZvaYevSAIz
    JgoGEwTY+CkmZ+YhO/WZ5hGZzDD+SxSWrzPRyr3CiLCzOwGYCUqkMRYm+t4QJoYiWGfr2R
    i/ufC36QpmOTh2j8PJ7Uc8tpb2JtoGGUzmoSHOTMr9Uak64e3KbmIjCZVwlP81bdQCtWFR
    w2Q5ydAshjC+RKpkUxPTE5UqCdqYJafRg68Cxu/CQ7HfYc/nK2Un05YN8KgBxmg1jLoRGN
    CxictuHlWWRuyfGAnW6itbpKzJljg73ZDZmswylOHHjnKZAU0PBmTBic+s9DHStox1spDo
    omAaaDNCtgY3Stz2j86dFbk1VQ6xIUp67x5nc1vW1UeyKPlitk5Sgy5FIlk+afcLqpWgsD
    vHzv4FHCzWd7XIN3E7S01dKtv07yPv4li+ekcFy3/rImLXN1Xo+88NEiob2D229Yju32i3
    W+1OEMzZZENzIRSo+g9B0bolBaacfi5/uomfC8fF+drszzj976v5UoQUffUw
X-ME-Proxy: <xmx:mXUba-Il6zic5zPa2k7ZL1d7-d-riuQYPKYjXiq-JCRNA7NWqj3puw>
    <xmx:mXUbazTqlZ2iKwWuAG6-QitoAjpz9uDTl3oNKUP8tLL_cp2w7onI2Q>
    <xmx:mXUba9vJK82D1mRrWVe_8B2ojWbKfI0uhI2HcD_O1UZQC4zOE1P7Ig>
    <xmx:mXUba0b8HAmxRVYZfSdEenQV8VWXMKRN8rIIqSsW3MJ-s-bIRGtBmw>
    <xmx:mXUba5b2HMQrPcrSytyk-In7Ke3ijtSDDYrrubVRzJK3istIm3USyCtD>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 23:01:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Yoichi
 NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v2 2/2] submodule add: reject "." as submodule name
In-Reply-To: <xmqqpkv8fps4.fsf@gitster.g> (Junio C. Hamano's message of "Fri,
	11 Dec 2026 12:40:43 +0900")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
	<57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
	<xmqqpkv8fps4.fsf@gitster.g>
Date: Fri, 11 Dec 2026 13:01:27 +0900
Message-ID: <xmqqh5gkfotk.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
>> From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>>
>> Specifying "." as the submodule name for 'git submodule add' causes
>> the command to fail with a confusing error:
>>     fatal: not a git repository: '.git/modules/.'
>
> Hmph, that does not immediately mean that we should forbid "." from
> being used as a name of a submodule, does it?
>
>> Additionally, when `extensions.submodulePathConfig` is set to true,
>> a `submodule...gitdir` entry is written to the configuration.
>
> And why is that a problem?
>
>     $ git config set foo...bar baz
>     $ tail -f .git/config
>     [foo "."]
> 	bar = baz
>
> As a three-level configuration variable name can have almost anything in
> the middle level, including a lone ".", it should not be a problem at
> the syntactic level to have a submodule whose name is ".", like ...
>
>     [submodule "."]
> 	path = baz
> 	url = ...
>
> ... no?
>
>> Reject "." as a submodule name early in 'git submodule add' to avoid
>> these problems.
>
> Based on the above two observations, I have to wonder if 'git submodule
> add' that errors out when told to use "." as the submodule name is what
> should be fixed.  Do we understand the mechanics of how naming a
> submodule, say, "," (a comma) works OK whereas it would fail if you used
> "." (a dot) instead of the comma?

To answer my own question, without extensions.submodulePathConfig, the
gitdir used by submodule <name> is the .git/modules/<name> directory.
And <name> being a "." would not work well, as the whole point of using
a directory <name> under .git/modules/ is to isolate the data for that
submodule from everything else.  Using "." would not give you your own
directory.

    Side note.  Does it mean that you'd be screwing yourself if you name
    submodule "foo" and another "foo/objects"?

But when extensions.submodulePathConfig is in use, the storey should be
different, no?  The whole point of submodule.<name>.gitdir is to
decouple the <name> from its on-disk path under .git/modules/ directory,
to get you out of this class of problems.
