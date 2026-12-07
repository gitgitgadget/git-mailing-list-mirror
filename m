Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654333;
	b=0qOgZkE9IDw3fE0PWhLu8ir9LGuqFl271zREGCZ1mtW++TOnDPo49yOLkmvuoExgM3OQ
	 WOHmd5RSRiGsiQYn4tubthmewfPM9Op/WfbRvmjqTzuI3jq+YgjaMsSwpwRfKzWpkNkUq
	 35JpKmG++0hcZHqFuEQ6hx/CCvRzIhUbnplEsXZ5kumx8xDz0uezljsTsKqtzSgGXT/l9
	 p7CSvsFOJHWmNtGo6B5G0KB3Idmfcd1kRkudKlIa0VssAhR6Ci1oU+9h8pCA09liUSnlQ
	 o2B0vvVm0GUc7KVjP5gdhNLaLWTkjk8w8IcyOZF5sHieXqheWPkd7mYsMbQJw7477qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eOcnYhyuy7roW6K+/hLYi5RZqYXNySr9ErYau9V+1s8=;
	b=AJtZ1xlvrucls8U7BjVFPjD+JHJx2pDZnZIDRrxsTsXXj6LHv+BhGiEHiOHwWtwfn6IK
	 rU5LiGzSvbrFryRLEsjm81ikHXkzT/FTP+rdFaKrTtOzl6EkDDHMK8X4Em9zaK1Hp+Wd3
	 eV5A3gMUIIfOkM/5UBkvOKPXT0bSBZsQXPp2WBepisq9yhJw1DXDC/SUzk9Nx8ddke5zM
	 3N/u9zwGZW+1S8PaitSHGsEUcXcOHRvYIKlzptor9yXnlepaDTeETj5wrEoU8wY/GsHks
	 9k9DMQLKdp/PwCPXetPozkE+VxvwhXpkQAySj4bgTlJ3tzVyR9LO0ERerm3R1+6ZVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nU88FvpU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ICmRsHq3;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF2606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nU88FvpU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ICmRsHq3
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 80518EC0064
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:38:52 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 09:38:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796654332;
	 x=1796740732; bh=eOcnYhyuy7roW6K+/hLYi5RZqYXNySr9ErYau9V+1s8=; b=
	nU88FvpUfGebhkS20iqiIjegFes+8QVGCwJ0ve0TeBRPo/s72eLSTBJWx1s+DCEa
	0Wy06gRDGkFNt2WFzjNfnNGmui8g1F5odKhVHP+4cx53A1jBrDOuX5HD95wIJjUb
	4ng5YDg9zqW0ZXgKBmtlFNznVVok45HR9fz6tEGi+ZyUrMt0YUIhqxiFxZ4qvNGx
	Mwr10OrgDLlOArMx4HGVO5oO4hnZ+0OHqKiraEi4Q12kFvY5Co1DE4cmBerkoH/y
	8tkGY6sYQZuJItDhct++ZI4tstJkR4eGCqXFImDZyqamTorxVfxWdAx5QEpkTACo
	3vlMb61wpv8kA6AjtXh/MQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796654332; x=
	1796740732; bh=eOcnYhyuy7roW6K+/hLYi5RZqYXNySr9ErYau9V+1s8=; b=I
	CmRsHq3be4olH/RhfxaVK46SGUZ8vAKCVbgJzJ6asNm9JW33s4gukX6KUr4+0HZ2
	ksPwQYO9GNAFoxq4hDKuodzAafcJSwG2Ju22RwU92gRUx1IXQmFgfUSasihU/l0t
	+csDupIFNzGNcti0N3693pGOnKsJ02P55JL0arzCHX7A0lt2ZzuqxrKvaTwxURCD
	P5TvVc/lb2viAjNNDGHwR55t3BgYMmvJoUygXEkx+sCZn/Fob44LoY/Qp9Cn/ZnK
	1/asYPAqAi2UW9h18UqmTeNa8c4cP33ejo+4IToOmZmrHQEEdRvssnViZKZS+iPI
	Sg35auIhZVNYNBYHfwORQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796654332; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZVaUJA3/qvClrE4V0zupWhTokEZMaNQgMmnVagzwXRYYJsk
	sEVWdbQor5V5xcfgXfPxi+w6ubctRPoNgMYHBs/RpPkVyWaQm21EhNfAZiUBhPGv
	L6cnL6gH4SdI13AJCAxGrhsW6jmXpziZslgscPRLvWTD0lUx6RZwsNwk/ViSZ7yH
	+8vjuyy+NabMfrtwDvEuigkiIx+c9yH5OwiUGoOlzSvmdafMPyU/DhDLoaj0o/dG
	LdTqmovO5t+jiXWSBIZ5gxzaBXJdz51wjQ0FKuHnCaMKWuxlrkFh+fIo+ibem262
	2k6W3tX58tRDyleUwGiipVkSSNhjpXOhfZN7Ypw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:LOSl0RvPkER3Y9I1mbjbW7qkx4hqO8Bqyx/Ug6bu0QQ=:DTQ1ziuEgbeVRgRk+1dQgo/KYRezw4aLslJ8OzNDzEw=;
X-ME-Sender: <xms:_MQWawcntvSlpXwr4zf0_0oISKHYsRQllVCkJD3rXhLVyl142E-1ow>
    <xme:_MQWa5HOPwALS8TsTxoAwJpD67exHk5ezWF6nzasA4bE02mlHrK29-9QNHsEVav4g
    Knf3tj5D_hQY75uSxZ6kks-w8WiodEvSTmXTSfC71ZaaQIOPvm3MPA>
X-ME-Received: <xmr:_MQWa53Mfz21vTSeqE1UvWrasGE9RYa5yEWQTCma8Dl2XhLaWYK-85-Vn4PZxGwwWc27Pet0z4-jmenpcs5HyOXqfosbeBRXJsui>
X-ME-Proxy-Cause: dmFkZTEVKHqtA9XZl1mFpQOXqjIHxtiwNaRb+PL/Y29K6d3WerKiWnpmYAhO7atDhwoGcn
    2qzjrHSS+woI65f8fEyG6GxPN6hLNh/foZrHuzIJl27C99XzBEYG3XeSlEjl+1abzzVzb+
    wVYpoGf5byhi1RRagABFqF6xbJ4E7zyfWPaAgdGliOO0gai5HXh4C2wDbt9lET+tlffXXh
    gU65pV1s4amYcs5AEG96Q1H6NIBCIw65eLWD/aPWaCjKJzUoToW2mYKKGjEOw38Jus2yD/
    D1GWk54m/OGvPblxzScIRVXcuEJ721afvcYKNGukn9RRXRGDpdH1dO5V5tn/LuTNgDryDb
    u6CHbHY/F8EkGzEmEykGR/9K/JiDikMLBSLcssGYUPeS1v31vumV/1UepO8RZlg3eczWTr
    pHqpqmbUotVGD7xGVa3UtDxsMRFFu+IxfAAhFwMH3jXE+P7sq3IzmYrK/NaEwYEPkciAOh
    GXjkGAlN0YOveiHeMsc05fphnG5T0Wv4m4rNmEdSXhPuhcvUIrJmf4yreqoVlZLJzzJl3u
    Zv54yrw2ielqVFUFR4RWmE5aQNh5kLMg2wT7Rbpn3YmCyXMivDVn4SouXBp/kOlEss7dqZ
    Z8W9FnzA7MLtGWlXmh4dcDgIwHsgLuygmoawiLlAu7dDPnp0lC0XrYDAXQpw
X-ME-Proxy: <xmx:_MQWaxlXnE0UdfkrRXEqi3FRV9lPJf9dMfubT4K9kOS8cDUTci1tog>
    <xmx:_MQWa59I86_hLcLMjpOuiFTTMaJ30Tn1Sb7lUW7BtP7wNL_Fkk1jDw>
    <xmx:_MQWa2ofZVYwDv0i7VJC_Tddl_a_lMN9pRf7NlQfF4pWLkql-z3diQ>
    <xmx:_MQWaynkONvUE2j4H9l84t8C2I-Kyg4h2UDlEMe4RSpT_V_3p_yONQ>
    <xmx:_MQWa40yLC4mKWmkgeFcuksL_JAzbaytsVeFgT3W5pjo0AHHLSwkE9DU>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:38:51 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>,  Onur
 =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget
 <gitgitgadget@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
In-Reply-To: <axa8tpQuG4HCM8lJ@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 15:03:34 +0100")
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
	<pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
	<axafjZuL5afOfrhv@pks.im>
	<CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
	<axa8tpQuG4HCM8lJ@pks.im>
Date: Mon, 07 Dec 2026 23:38:50 +0900
Message-ID: <xmqqfqw92m11.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> On Mon, Dec 07, 2026 at 02:40:54PM +0100, Onur Gündüz wrote:
>> > If there is a language barrier, maybe try writing the message in
>> > your native tongue ...
>> 
>> I find the tone of the feedback unnecessarily personal. I would
>> appreciate constructive feedback focused on the patch instead of
>> speculating about a language barrier.
>
> A language barrier is something that most contributors have, because to
> many folks English is not the native language, including myself. So it
> is not intended to be personal, it's simply a matter of fact that many
> folks use AI to help them with the translation. Hence I pointed that out
> specifically as one of the cases where it _does_ make sense to use AI to
> help with writing them.

This reminds me...

Did we make any progress on aligning our acceptable AI use policy?  I
thought we were to have some discussions followed by a vote or two?

Anyway, I am a bit too busy to worry about it while preparing release
material for 2.98-rc1, so I personally feel no rush right now, but we
should make sure that everybody is aware that we have some AI policy
already.

Thanks.


