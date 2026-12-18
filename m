Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605397;
	b=HY3fewwjGcA7JERr1FBxkcSSZcrFke5ahV9UhIKK4pZPagSSsytPxyheqxuEuEemphxW
	 0GRQPHZZgm1LDc/c4OhgtsunYVyCT9PN2KZva2l6YEChbf2cslndq6Al9bhgoCFNL7DEp
	 +wT+hteyzxxBLDqdBrbrXu9AxNU2tRTymtvy/npUtx87SGy1Esod0rVKhhE1C1XlYAf8r
	 5ITRr1OLEjCcLSzmrEE0LlXSob4dMvLHT47+OlWiUYkfIRRjyy5fJ/ZTAiSQFP32T1bOH
	 KQxyXNRtTuUcTNknklnQoWEPi6E+TN3UeCcR6Qm50ZZHN4qtt0+urSNrKv/zayaolWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/kIa6nACOdOF8H5VwOxUD1fykA5gDp1S8/o0AW8/W7g=;
	b=bhXaL/IHqs36tIp0td2ITT0Hw/u4f73MOrYoh5+IhT6AKEsBGvKOXgPHatjNQMBHxEWQ
	 G/e50giPwzWsIXf780zfbOgobFPWqZd9quJFYJ1fBbHxN1rsnObz1qmIS+GJa55FontSu
	 Aqb/6ca8wTraIB2DXZx/I3PpfLNpjPlz1L4UMDRlVH8wm5jmfnlJv4P4C/hWFc3b9+QI9
	 MIyW+95s34ZeI8ZAPKkA1QbjhJ7aCytmCnVobZKWfQvFUDQI0Yae96y50KSdLIc+crpHI
	 PaOf4Jjxn1XP4NeeC1F46Dpo3TlDRjas7QfRU33PMMq7P7xfIArEPHSIwB8DKKoRZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Zp4/j3YF";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sEZ3jwPV;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0C9606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Zp4/j3YF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sEZ3jwPV
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 11A4DEC023D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 09:49:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Fri, 18 Dec 2026 09:49:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797605395; x=1797691795; bh=/kIa6nACOd
	OF8H5VwOxUD1fykA5gDp1S8/o0AW8/W7g=; b=Zp4/j3YF4Cz7sLmwytTEpuQVFZ
	c5XRVZgphmJfewfkA9AOTpCCWQZukaHCo5Zv7c30LYetXKVATkstUgD1WE3r+8sC
	J0MVy97nm0APo1skpmFHbHAcyEHh9G86sLvseAAZncsxxWD3vr5X5F0kbBqMgtmb
	I1KLOsqE3JD9uC9z77cDGh4Cj0GIkhB51TQMKosxrs1B7DNQUpsRTGz8QfGnY1N7
	Q1srZI+PLlm7Eej6qZ13N6LBRJsgGmzx2MMIxvxT0HJ8Im/R+ViuwpTfjpMu16Av
	u8NEvmpmtCFuwC+OP2lHBF6fU20MizQ2t4I22zFAsK1j2zI1Gu/a9u9tgtoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797605395; x=1797691795; bh=/kIa6nACOdOF8H5VwOxUD1fykA5gDp1S8/o
	0AW8/W7g=; b=sEZ3jwPVya8eWdNEZcoVeJfXs/rUiwy2Oz3qENpCQXveHcUQ3DX
	lxjdEAeEtXBmqTNCNTgKB3ydT6GEbX/Z0h45Y1JObBOqyikxGyzPbYZIOw7lezff
	EB6GI6aGv61qdpdNwwSQQiS96TWanSStTmrzdPLGYGkQjSM4bxr8PYvIaN5BP7Bg
	GZkqVSSTLoFyCEP0ALpEZp8E+SbWoPPs4rg8CLgIV4D2tAm/qRJ7fcwS9LqiiED7
	MncXuCQSV6YEd/A0C8SUDb4jrk+Elt91MHd0e/ikQSSYfXhDCDeUIf1/ZMCWjaDf
	afsTZ+xCF8UnE1qlJGDexQmRg93qqq+8h5w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797605395; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CRT94Gb8gUEHtTrQqzxIuvBmnQEHsRPOnOnt9ujBZ9ULRpX
	BqMyfir6KKu1/If+hUrEXjyeo6wzFXaMB5YRxEoeUxJ65oCfCfp5aUdi3ACF52rL
	okQBYEqfQ+j8Uad8zDk9cTXdFspr3VO+P9bbEby20tsNboL9FxJ7OmcktANbB0/m
	LhkNKQaRoEmlAiQrgqYoyjl/N6vqI1ADWbwKfB6oTNPr8VCQw8O3MgDeSpNKiGoX
	jCCNsG8h1tw1v/nzAfPpPWOakxB3JnTa2PGTqKo9fM9UKEDQpWS2otx4I4vk6L8X
	bVlm69qZaOT0530h0PQhyhg2QPcOAmYkJYCWitA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:623EdZTUPtDS2ULO/phdZVproOeDHREYxDbN/mqAnEA=:YDL+QbywtBXWpRhkTqzCCGyglUYsXpw4DYG0Oteg1nE=;
X-ME-Sender: <xms:E0glawvpY_Fx2v7ZHPtDNvU1aP9jBhwLqj4vBB6UqKRqzfR2oY8ZHg>
    <xme:E0gla4-uII7WdoeItgKrQg2Cag2Hat0bHU_xbCplhoaF6mefq1xzgtfzsJEySh3on
    9-7rIOL7F1nANQRYKv6fkbGZwAq4CQbOqaFSFYTAjp6xHRMz4gyQQM>
X-ME-Received: <xmr:E0glayP3M1QIHXOJzuYdXe_PvfPvJMHJYBzQfmje8opsQYqPZub7q1wHwcDe8MSMqIrgwlBvqo1I6N7dk8yFEBEd-0gQsATt_g>
X-ME-Proxy-Cause: dmFkZTEaTpXaaVS6oVwZP/ZUr5gkPqBwSBw55uZ7aXDAQRVL4dCH4LxFUk/5xr7j1PGnmy
    WtSxKae0kF16J4UEc/Jit70O+rMyQTDXjUcw7u7R5LXbx6UsDswL9QhaynyDdeXfwCSr5b
    1rtM4A9yqLj8PlJV90/K/ArCRSdrMZO2VZurtRrpgqI+OES4b0iEak/CN37ekkcNHUlAZz
    7GZEF1CsAwTt0V1078LMqCPqCdnDleWuhTXGEvKQwJRgyX8YlFlEuDcd2SO+aaIaZ0T8JR
    KssQ1cKTy56SljWO0T4QHdnTOGjSqX10BjxAIQskTjuqnIeLXYvlShA6k0MJEz6H5aBEUp
    19NNu/v8b7rfdHAl7fMFvsvQWM8kkLmV60UPc/lxbaOGoA+DkGMY3wUe88pJo0+u8CW6cL
    ILL/eKD7F9PaUC6/0llEwsUuN7HnOZ99EdECq5HD4grfP1luDVcqepcs59HiBHmGNhIyzw
    jEsaUz4b9n4HVinMq4jJpGM8c6JUgfFImTK9oMgiSbXWsgxDDzHTVEWb+3hZDTQZA5bQhs
    99zIYO733Syv0o/VWOKBEdCtu4sB54aW9PxFCs7UzrRyI9oKwk3Jj6/pt1PBc3BMZRIU6g
    fKId8coX86n3mbiXpO4jLj77ExnB5ZDJ8zGhEUwzgNq9ZtibqUUD1nT/drFg
X-ME-Proxy: <xmx:E0gla-Fog-3wOHTogJE3OEAh7KbdKQBr0hu5k-pCrnCEknOwDkCFcA>
    <xmx:E0gla4QnlgINi7G-x4kwhf7hUtibinP7f24_DA7PYE1JD-YFceIjYA>
    <xmx:E0glazuzWD3AdgHcQDJmTPKaEyhpQx4nFzSubePuuqpJ7KAF330APg>
    <xmx:E0gla4KToCulWeJrgF2YEUwyB0z3N643OYaE9EsnTN7xnEwf9d1Kcg>
    <xmx:E0glawRRLWKJzEp_KEdjpNzP_lBxH4Vw_eW6DTjV5hX5tWAwLSYTc5ZJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:49:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: "Prashant Wadekar via GitGitGadget" <gitgitgadget@gmail.com>,
  <git@vger.kernel.org>,  "Prashant Wadekar" <wadekarprashant733@gmail.com>
Subject: Re: [PATCH] remote-curl: use Q_() for messages with byte counts
In-Reply-To: <DNNS2RI3OOS2.13M5NG1W030S8@lfurio.us> (Matt Hunter's message of
	"Fri, 18 Dec 2026 05:14:40 -0500")
References: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>
	<DNNS2RI3OOS2.13M5NG1W030S8@lfurio.us>
Date: Fri, 18 Dec 2026 23:49:53 +0900
Message-ID: <xmqqtskaprse.fsf@gitster.g>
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

"Matt Hunter" <m@lfurio.us> writes:

>> Use Q_(), which wraps ngettext(), so that translators can supply the
>> correct form for each count. The plural English strings are left
>> unchanged.
>>
>> Signed-off-by: Prashant Wadekar <wadekarprashant733@gmail.com>
>> ---
>>     remote-curl: use Q_() for messages with byte counts
>>     
>>     This is my microproject for GSoC. The two strings were found with:
>>     
>>     git grep -n '_("%d bytes' -- '*.c'
>
> Fyi: I tried using `git grep -n '[^Q]_(".*%d '` which finds many more
> results.  Several of which (but not all) could also use the touch up given
> by this patch.
> ...
>
> These two fixups look good to me!

Thanks for writing and reviewing.  Queued.
