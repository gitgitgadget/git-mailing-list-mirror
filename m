Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625810;
	b=OwF+d+N6QXLK5u0aspzKMzX4u8ChqSfSxS5gm09lM82nNC2ekTVNXZLEmnSJsMyeIngg
	 nKlDh7kAIs9GIqIoA3dWoekXjvfzNYkqDZuLIHOXThsmFDA5RFsqGoHz4JLR/apF0Ugu+
	 LLpZvbLyvhdxK3yJTchsfJlEyDmAJuZvq749v3TifqzqUXQz1DeEZ+fZfBgatsLF7un/a
	 7keZZwmLbWbYE6h2YfeqWvswL3Wg95Y9GVFtn0k2n3+sQWYTEf6eSCULilx36ty388/7J
	 e0oF8g+8PKS7kD0INsayXgnBcxNHEPorXVpKKQgGDZGH8PVkthKJ15xb+ciswgE76CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625810;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Jne7QCJYcZfdMFtcgBGzj6tzdS7dC+yA42D378IitIU=;
	b=yWg78j/iaD5bohl3zn7TFEljQ/5+vOvHxAOhLch5Z3D1z3/YcF1QbJcsXuorc97KkYdC
	 RUVQuJyBVf3Ra/QtBhq+ZQCXkaFPY3/CpvPpmS34GltirLRTqPinGvnOnuu31XcM2XZVG
	 Xb1/OJCsTsgiXDqUbgp5y3foqWOgCIL+GrbYGFHIvVlzf2QuBTY2YeHsb6zc/JI/59nhp
	 rMuopSdJ7cqqsxxyZWa/Gb5mZDoZwzdAgqgjts8Icx5b63fx4WNQuc/mWFblbMqJKWFls
	 YWSRDQlT766N1dPjgbyBq5e6LYlTEf02bImwDfaImlcQUC1Er29rpeLL0t8IffXHXYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pcLvUQpQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOQJfGwx;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBC0606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pcLvUQpQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOQJfGwx
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CC17114000EA
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:43:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-08.internal (MEProxy); Mon, 07 Dec 2026 01:43:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796625808; x=1796712208; bh=Jne7QCJYcZ
	fdMFtcgBGzj6tzdS7dC+yA42D378IitIU=; b=pcLvUQpQm2TFRwcz9czZTBfkTf
	MUbTDAlI2UZHop/h0c7zF/6EfrumEHpilg7ahp6EYWkhg3CYmAdRcqj5uuoC5L9d
	Kai7heM11TClc1abcBUgkkc2L2jZOuV1yN+i7cpYvJ+0w/jAFICkfNfTZGMK06A8
	ebas91NW7sO1EvkEcrKmRI+n73OnDSbNUmQS/5qBM5YigMs8SmHXdvTkediobBBc
	hJu+yHfMpMLePutAS8DKe16Ym5e91/rIgl9bdx0LC7qdKAnsP2cYOh7s0zS14KHA
	IwkPgNIS2WLVlmkQDp/QIT8HOX6/jJ+GPA6C6u1uZSCBqN2C+Fe2JechKfZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796625808; x=1796712208; bh=Jne7QCJYcZfdMFtcgBGzj6tzdS7dC+yA42D
	378IitIU=; b=bOQJfGwxZvFRJzQSNHVjoINW38WyVa4I6GQwDhIEgYB/yPJE2Ek
	1/qKncMZ+KumobKl2MswpB+a09AT6636JsoCPpZOe8Z+xKrxelo5F9OFCyMiP27I
	8zJkIszkqT67f8o6i22pJhv0ViPPRrsT6PCKsD4Vg1GQDNuo+GEig1H70UsPR7il
	DIeYwoGAAo8ooCefQ19yFD5kT/Bwy8oEJvJK1M8mfbXsVGUieeQwiWWNjHV6Gzz7
	0e1k67WYtlJ/lM+vPT+EohcInl9NSywihcbUPq05LFGS8QtPQQy6Jev8NS+L1S4n
	Gtl5fFNV+eWlf9Toddn5TdLlmNriUljoiIw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625808; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nFwQcSK9/vcEryn0vn7nCaVGCBBgwORhOXvu6DFxhnb0aV/
	FuWHKI9Cq1Fcs4lkMldW3F5ynb8t5jfkc5zuYy3tsgneCTxerwZPrP56iwhV6I31
	uum5n8edvYEdsDscpNBMNbwsEhXyNqjRkT1E0ga2ZRg1TY+uF34jBl2Ac2bHex/w
	V6xWHuCopI30sSe+VzuuqhtRMUVlTKLQPu6LGDDXfCrvxGfipQF9LhHNapE8pBHC
	xIId3eIz6yIIDQmlo+wgCCnFoVmYdfON5FO6dNW/QpdKTOLWVNIxy38UgPSvTUTx
	tJiIN1omrg7wf2Y8X6IkIgOTogmufOJM/HlFm2g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:02yQ1pOVQUqQ9aHuJAcQOCW4pTSaXf+gVJD10M0Zu1c=:MpUvItIWpaTtyOksaMiu3sTsBdxd6HYxKiLy2lnS5gQ=;
X-ME-Sender: <xms:kFUWazCOLMnCAuIbrpfHVjlCQV0rpsknL052bwujHkDf72pRa__ALg>
    <xme:kFUWawaRJH9zI10IpOgAh0aZ98C9NJaytcQ_94L9t10OljRAzWIvx1s1gQsjlQTMv
    lB6rsmEiIpik32kN8rTXoj-YSRcreQUvZNE3gLMm3EZicocL527hg>
X-ME-Received: <xmr:kFUWa262d4XZW6zhSeh8uUTM-FRu2iJTIwnEqj2TdkuRg_ww_yX9fqyqoOJMqCbQV4wPjR3Rma4kqXaWRII9HAlwt40mdbAfYdXT>
X-ME-Proxy-Cause: dmFkZTET5o2fAPF2y6OemzvFmJIc2mRbIOpvWJJ+b0vT1ldzvSvVfrkYSf8nGyEolvg5du
    XBtJsniMa4bUORviFgcWFwd871bUhlbh2yEcaYKldo/2LAlEiEW/ICgdfb87R7ZKVYfSin
    +bTtsPq4fHISOMukjYQLCuj2r1Pmf7NlRUERHTniqSkw7m6EFwN1hHXjj5KH9wSW1wK4Qv
    B93J7eADCoXR6h8qxiz+rd2w0kUIkWvxN+Q6bCLg6HSTpUHGvYDkMHeQswUCwwu5jWA1id
    FepaRyyP955pr3OTHE9LOFSM7abBcSh1/SbNMBszRBzeoNnrZM8y33Z9ARdIHmnR2AanuA
    9Aq6IPzXjatFBGhsApCLQ/wdDStq/CKqByEPVf5rlqp6WhY6txaGYSQuRe3l/j0Z16UqTo
    UzsRTHDp0TTCFkvyetdzRwOY8n+tm+ibfBPtWCYU6AEtkWVqAyPuWgKD3WDEZicCjDZZwk
    17TjUPNT/EwTLzhayZ88MJoAuLP+0j6vgVSh+j+KY4QCw/txegaH8eFW/H5kN5KlFwQDZg
    /6hr1J4iaaiXWwR5k0RcIsUPbGshKGwLtBX9U4IIft7yI7TfSImoWWBqBkNm3MdQEHI1+2
    /SB5gTZZQ53aaEtSgOBy++vxd8k9/Bu/BMuhhybThgYrQC6NQU3CYdIQJROg
X-ME-Proxy: <xmx:kFUWaxar6HjnXxVZ2siPKduPsCKbeZSB2tE2qJ2ZmXrQHZ4wiP2eOg>
    <xmx:kFUWa1hZJIZnEh30N5Qh1Fjg0zyQFYHJqyCpNVjtEE5akCi8uIHhmg>
    <xmx:kFUWay9023ZcRbyuZaenv8VB7NV4z9nXDJShBBwetRF6w1Q9vqRYtw>
    <xmx:kFUWawr6X_mMRWuic0zO19WC5g4ex5QRN_g028_80MqKdGKL_rPMlw>
    <xmx:kFUWa4Avd1i5ePPEZp7gsDkul3a3UeAWv3t1lpKMjyxc7ojBtevM3Etv>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:43:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 3/4] rebase: route whitespace fixes through the selected
 backend
In-Reply-To: <46631ec7de84667a7047fc4401b2f156ed64b2cb.1795996885.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 30 Nov 2026
	00:01:24 +0000")
References: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
	<46631ec7de84667a7047fc4401b2f156ed64b2cb.1795996885.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:43:26 +0900
Message-ID: <xmqqtskp6169.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> +	if (whitespace) {
> +		if (strcmp(whitespace, "fix") && strcmp(whitespace, "warn") &&
> +		    strcmp(whitespace, "nowarn") &&
> +		    strcmp(whitespace, "error") && strcmp(whitespace, "error-all"))
> +			die("Invalid whitespace option: '%s'", whitespace);
> +		if (!strcmp(whitespace, "fix")) {
> +			allow_preemptive_ff = 0;
> +			options.flags |= REBASE_FORCE;
> +		}
> +	}

This breaks 'git rebase --apply --whitespace=strip' doesn't it?

