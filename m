Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973851;
	b=c3TMFk4jzjpTi6qASjThSn9znYviyJHZU84rrkwFgjVmiyOJmVG6Gg0yifnbWP2goofm
	 FshQBht/udDhfYx3xG2ED7KlxjoMrc0q0IUGUHcZMnyBXQ/3H6WpJdhWxFyBAHOkve1QT
	 i9eh8uIr7DtCmJYcYLYr9wXm0CZJW1C3BPGjIN4XAXVz/NVQoUhPzmPbBx97hLmLinkr4
	 o1MtspD35c4qreCohMXYvCywitWJOhPvlGYEp1Hr9khZ5QF7KKw4uwkXsJmX/zZjvMKvY
	 Ua0wVOPVg69KghOx87pGugLlqfEPq8OOmG0cW0ybk4FagTnWsCC4IcCoGphfVyTVuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973851;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=pgG6uRtxmMksr76lKRL1shYOKzFDhCsR+AYUFrBWtZI=;
	b=FAY+zcyVLzJp/6MW2+5cD9o8qoxnlLMM1XdpbIQVfDaES1uVy0a8LGxaaXLTSfltEqXS
	 bzA+wfxPqUNbUHBtf/PcyTihS5x2QmBlxSx9K381JKKieIreDkPsieL6LBmTB8JL2FPvj
	 Y0QXVGiFeg2i7upkQ8J2G7X63a5qz+UDjHbKI8HlpKjP09tL4/3susBn0g5h3K9S3Pq/v
	 9aqiQ0HTsuClJHWYf+OcjCbjulfGbaa8Jo5zIUwSJIXQE8cze/xOulAfAATTp0z0EJJWO
	 ST8MN+hrYR0S4Nlz8Z86c4Ymg1xNIIQ3STj7xe9X8pQPzv7ZgJWvlftMCxYGXPf6gBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fZPlTtfQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="c9BGQF/L";
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A511D606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A511D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fZPlTtfQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c9BGQF/L
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B7FA87A02D1
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 02:24:09 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 02:24:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796973849; x=1797060249; bh=pgG6uRtxmM
	ksr76lKRL1shYOKzFDhCsR+AYUFrBWtZI=; b=fZPlTtfQ6/nM705ITgADVOmCKj
	LC1Wp9jXFAVNbDXB0wMl1xqSRYCTHIFElZr/UnIQNaoxnxenE01rTsqeIjaCkFSc
	fn4+6HeIgSeLXcIjJ0HXHjuZKydLC+POGqxDB8dXiGYqh3QrKulrdEQCJ8pQlmlE
	ZqTG+vNuRSL7q00Zz7puknRJIW9yGWM1tzvAwMDvJFcs6DdLpaAftUNNY+HdpQ2h
	D7M7asyrl0yeOzkP9POwFeJS0/tba6tRdjiO+MjKJPjJYTXeDOHafFPuIKKip8KS
	UIxwLMkHviNV14gubT0lG7pSc72l4XaXOBR8SuIixz+djJ+mBk/4tPrM+7Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796973849; x=1797060249; bh=pgG6uRtxmMksr76lKRL1shYOKzFDhCsR+AY
	UFrBWtZI=; b=c9BGQF/LDuR7TfYsKuTbKvRbgOZIL5OU6YNupRDoBC+g/eTOqNf
	ipPGEeMN40dMXtoAENgV9+vPQfIfSC2Xx95i0xZ2J5DGTrezzhncaSHorFABLuWQ
	B6wS84YAU4bFOlH/lxn3GIwQWxasbMNYKBDwgUsEGVnlqv092ByeZRgi3iTEh/qs
	EU0jfWosl/HwuQkUZtvfBCeSH8m4iJ/KTFUGlAA2aMBbqiGUhMfH0VpBTu/NcNSn
	f9u+yg2L1qIlsvvEjEtpqFB88pc3qCDGUfQ7QJqtCc9gnfTqvKBDxDNyAlt9yunh
	whzxiY+oJjilT/QofYii1tyvB2fhHSwaPgg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796973849; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UyTAdIQuDvBqUSk7VR/QwY1L0TbiBSxTiQPZZlmzsNvVVaK
	GokohM3KFrW8OfVHKXmA3LO27GS3Pa/XrpHDU+45XGOjG0xbOWI4oDTqNtfqW6FA
	kRh0536jmyEtmSvJcONPTI/3CXadZ8J+H0SNmCmHGoZzZVDGQpo/kj/M/FSHpJyQ
	VtuqZlA8qCI9TAJCDMlc0WMh/1teCjQLUiUA5YVTLPPQj7G/9kF6xx6AAlBorlf9
	jYlhBLEH3zX/69WTV86vffTzmwqRtCfG768i5zSBHVhywSXqRFbwN3yD45/0RYHg
	hFYUtp80a+QEJ6akkoSxlSjDKWlmOon4WkLSKUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:WchvLhPP+1FZgFZ+SGPKBqY2IVa5OdySoYYKn30kPnE=:dTiR8OJ33qimcvck//fdpUepRgtQQuQWoefa+woXpCY=;
X-ME-Sender: <xms:GaUba1xrbCpPbDBGB4f7Nd_5lZa91Bu0aFltpxLyZ3nlZsEIpIHerw>
    <xme:GaUba8JEm1QHKHoMbi6w1-1d1j-ycjehKLssIfwXehg4Kd5SLCwHv9A4cEF1Rl3c_
    niA28ukBuav0mn9dMx9ax_CjmJhhU3i_qLoLp1cmZIJSHmKVJbilQ>
X-ME-Received: <xmr:GaUba3olzcdlQAcq4hVH7xpZGW4Wxsh9szGbMOLilsdMpO7_eaQ34FR4oCIV7XUmBc5fVVAHAyC-WYf4LE2acR7jKG1iH978fT9g>
X-ME-Proxy-Cause: dmFkZTFaucjs3nBbC1kWNHOd8FjRHtj9/ct/BENevlF+45afgLVXRkupW3S500PI0QHszt
    TtvBdZacdXLCw8fY5ErEcRGv8IbjsCnYZe/SF0A9B7tqoI7Y6bqbGX12b/F/M+Ym7sbWzB
    hY5zCPcv8g8qTpC95vhexBIb4PxFGyU3k2lpDAQkEp9L8fAhzpdSMT3DUs/R4zo8Wvp9dq
    kAuvWEID3XBfdDaMTHNtdzOUa/KpInpyhB6H4b+LvESgYyN0SbK6GNLfc0yltveXR4ZEDi
    DXbLKjD+dxmGNcNWcH9HMZsmyKo62LrC9Cl9Den/St7JQqSRQltuIjYjfVI3HlMoOUvmov
    btTWtqXnd7oPP/TXKjHKuYcdny628psj0vhNvcXjJpk8L3/6qFptfrqoBxekMVGuKibFNS
    xk8wZgMDzXrbTw2D1NGsi5up6b6HJsKNnBxQ3Ix0jMaUfWpKslC7P2S2kzaBbKsKqbLDMk
    a3mlBJh4/m90hL6GXgVMJ70tGUXoeGMVfAY/mt8eyvHOOhAjJXbBRR5bbN7fO8GJ81h4A/
    /SKfROQNXuCDjqRbGYlOZgcS7dAo+lNOGZpT5hiuVLWKmTcGXS+6m4qaioM0y5RRuRkdug
    Ws1dls+VL7ZXigngSNfMbVG4cHDnOvbn6Qg5IOzQSCyfro1qPD5T6pqBbtPw
X-ME-Proxy: <xmx:GaUbazK7HUB6PeLzlVMrDX2SKGBqM-aFmoQSjNQCPiNz_bX4seb7BQ>
    <xmx:GaUba0RdBSZOuKgsebu1yg22QkppzfgylZszk2VZDWInbzmwkgY0rQ>
    <xmx:GaUba6snwPgVvwUbngEZzC_hWDbBpvmPfL8dKwP_05QQPB8PNjPR8g>
    <xmx:GaUba9bNUb8qMkmaiL9sVojZrT-654JjPa9ddOuayeEqX5Mld5O7Bw>
    <xmx:GaUba-ZPEUXyMnfldeCEMLiwTznmk3YjkSPZXyK9Hor1tMLis_ecDvIX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 02:24:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Yoichi
 NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v2 2/2] submodule add: reject "." as submodule name
In-Reply-To: <xmqqh5gkfotk.fsf@gitster.g> (Junio C. Hamano's message of "Fri,
	11 Dec 2026 13:01:27 +0900")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
	<57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
	<xmqqpkv8fps4.fsf@gitster.g> <xmqqh5gkfotk.fsf@gitster.g>
Date: Fri, 11 Dec 2026 16:24:07 +0900
Message-ID: <xmqqcxr8fffs.fsf@gitster.g>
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

>> Based on the above two observations, I have to wonder if 'git submodule
>> add' that errors out when told to use "." as the submodule name is what
>> should be fixed.  Do we understand the mechanics of how naming a
>> submodule, say, "," (a comma) works OK whereas it would fail if you used
>> "." (a dot) instead of the comma?
>
> To answer my own question, without extensions.submodulePathConfig, the
> gitdir used by submodule <name> is the .git/modules/<name> directory.
> And <name> being a "." would not work well, as the whole point of using
> a directory <name> under .git/modules/ is to isolate the data for that
> submodule from everything else.  Using "." would not give you your own
> directory.
>
>     Side note.  Does it mean that you'd be screwing yourself if you name
>     submodule "foo" and another "foo/objects"?
>
> But when extensions.submodulePathConfig is in use, the storey should be
> different, no?  The whole point of submodule.<name>.gitdir is to
> decouple the <name> from its on-disk path under .git/modules/ directory,
> to get you out of this class of problems.

I am not familiar with the submodule code, but it appears that there is
validate_submodule_legacy_git_dir() that is to deal with a very similar
situation where you have two submodules with "overlapping" names, like a
'hippo' submodule and a 'hippo/hook' submodule (they do not have to be
located at overlapping paths in the superproject, of course.  Otherwise
you would be making 'hippo/hook' a nested submodule in the 'hippo'
submodule).  In a world without extensions.submodulePathConfig, a
submodule whose name is "." would overlap with every other submodule,
so erroring out the same way, possibly from the same place, might be
reasonable.  The "validate" helper may also want to give advice to
enable the extension?  I haven't thought through the ramifications of
doing so, so I am throwing it out just as something to think about.

Thanks.

