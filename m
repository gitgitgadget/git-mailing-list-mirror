Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920903;
	b=0ugnoz4BfCzlga+dUW4+wJgTRcqoncDv/l2tNRDQpgr19r9ikHiU+blGPp2vkQbDyDD0
	 r8h20q6TjIkTOUi1m4IuOn9Farf+DKZ0FwxuZstuCiAgS1eaA/gt4cq3XCIvllugsp3XP
	 fHpcfzDHd17AF/v7AYoDiP6u3UI5wNoC1HXjra22P7a7sSIL7dcWpg8laLL6ZQPH+gEGs
	 Cd0czLLH5z2FxvST4dJnjkl2bJjZ297DyABD5Ukhfxgp+g67wmVn5XAuV0v9Lziv++V2j
	 KbTEV9PlxJkessB+pa350v1sLtLNlkxTubBaWRff6KmO7bm8HSfYGAYf5pf7m6W7S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920903;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sRwj8MAOZ/eGiRp8OO36LgWEUU+k9ifJrds3l/75pOM=;
	b=VmcR3gBxB3S8YWqvwjcAlDTLNM20Ha/LBOqVaMwbW7Vku2aLMk7zddl1jC7eWMZKnF0o
	 dtQPsXc98CDYmEo5/u/986447FiEMrY9TBaNK4g+k0bpY5JI0k/35P0c0H23JDaxt4jV8
	 Fq9bdCaikukwHwI/95nrskWWt/GD04qwGLVf34tmtZFOgsR9wbPG1PS1dk+Y8CQhT/xeL
	 ISv+rDuC9FpYCNZa3IxmCyIMUXr10n2fiKUID1CjZ58U8Yntk3FaBbVKtscLGrtktqC98
	 KChfrjgc+v9lJwarVdvvF6P/qpBnZgw6BGOtYdqNuFd8gqM6LpIBjDe2KN44O5y6m2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="QE5/2EoT";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=R97dyrtw;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5A4606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QE5/2EoT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=R97dyrtw
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 975C5EC02BB
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:28:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 01:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797920901;
	 x=1798007301; bh=sRwj8MAOZ/eGiRp8OO36LgWEUU+k9ifJrds3l/75pOM=; b=
	QE5/2EoTsS11M41N7HfRDNyeCx4ACWhi70TWdbJAZigTL7GwHH3HSGTEiWWD1Ilv
	n7nwPjSH/uyJocNOsJPSpl/4WhwWPWLUMy1HwiinF3bwwflrkQl6TUa+SplzUOFF
	tMxwwFYuqW9yq0GQqwmY/nBOA+bACUdtcal1Dqg1J2O3EFT/ZIQ+Kw2tPI15IObJ
	fnt26HDTXmhNmwPd57ZN2BzGDGXUv2FOvvxZMco1u3J2KlCpO45go1bfxFkzATbL
	tnduaFTr066Jfd8jrjZc7LS4905n/g2eZq3VBko/q2/dkhf2YfRGjYXqa/Q65hED
	X2H0fGzcIgpa4SX6whMNLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797920901; x=
	1798007301; bh=sRwj8MAOZ/eGiRp8OO36LgWEUU+k9ifJrds3l/75pOM=; b=R
	97dyrtwYkLxSBMNU3tYcMING4x1aQIlvRBrckqBf6O1Iap4ZLqt8twm/HI+dN3Cj
	buu7S+ubXggDCc3diHG/ZsiNegdG5ave6C8pJZIAFEa4IYpGPrPd7mCtLlMXK390
	H04M6FrsNnfTt1ZogMpHehkhZcT0GF05XfyszOg+AuMFwUIE8Neyw2QNA4VB2iKr
	1oI5iLmkSq66SBSuSANVY3gkvEt5rgbwfC9Uu2jK2rUxCdAQdlk13tCvfedR1YQW
	9yDSHGgH0p8Eud0MONrchGagmcgNKePppd8xKtKGAj0YF+inPI4dKMuVcgn9LYSq
	xXWQIjM3bUJ3WxtGbL/SQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797920901; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RBgRKBQ2wOqdfW7a5Q6rQaQ/pYzewfeeu/+K5HYviwvO274
	yRxxVIGrmInWSA+rdIVCBad9SmlhKmtKgSJuNeqLzfLvVdmXFPy4yeq7BxJqKzID
	Kn6uoetZLB/5wcFA4wugkeu3HGVB9v5ob7N4aealrQpNaeDIv4O16g4frtDa6ED8
	vVHHXBlnCDg+359BkZVnlaIExD6EKmqrZZn2MIz+BUiAxYwzzD2fqxsildPqFTxh
	2Iy3FDaK1K71Yyj3GM6U8rQpKg9yjH3d3foNBaSw99I4KCFFcw3joKUgXykWNDSm
	jJ5I2AkuCB521EK/0J4oeR16PRi+Scoigz3Dknw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:0BpqrLzKVjvgbCUz7LSa5EtdYLObArUX5HOgHjGyz5o=:tGS3vRuJry2ATao8WmfcTE718DCJqWnM0mwElvTZKpg=;
X-ME-Sender: <xms:hRgqa3KVJpajjWrQGP9tJN_Usm5HfPAsAVYZ-Bca8FYlH8Ek1DyFVg>
    <xme:hRgqayD09lS6IH4WqqlTiLX6ToFa5XC3sTPxWINipOuvVwSG3yHgN3Vaa1zslisdM
    8ca42Ya5pOgtLImmAaKwocFRSOBot8gtYTZWoj11yuVVtnj0Eu1pNA>
X-ME-Received: <xmr:hRgqa4BEDX0az60Bo9AZ7meg_1hFtLjTyBW4WW_JCTqq6WL8SQtxptHYyZDYbrGg1LD0dKWTL29eQs-eMeTteuN7W9WwQ0q9mA>
X-ME-Proxy-Cause: dmFkZTEe4hTX8nnIa9SKJrfarDIvnBGjOBjL//wPiCJsmMulkFU8Z+H6hTUvwupvGLK/Oi
    f3DhveqQ4Zvr7D7jtAi/usxncjvwaTzhNeEAEGIovZHVZVHoO+7MuYYOPk4icXyF1e8ODB
    a17+bQl1pgqnh3OtNWnO58FduPckgu7/mlhzUlFdqBJP9OpaJ/GrRjqJW0YxDvCKsuUnHS
    RjDTDv1xx3rP7sX6t3MU7ZXYt6v+YzJ6ZG/y+eQ8qpjrh5xWjpAHgITx3bS0hk3I8ac4Db
    j9ueT1aG/kI9xVTBLD+RSellZlOMjFqeUDzhiDrzYabWkrEr6lRlXjjEAY1N8ECjNwwTqh
    UMEUoOwAakJFX1FHdqeK9Z8OTZ1oDwfUhnIzOp8bpUb5MzvdE+TqyI568Ysmkl+oiB0JGq
    M0U0bEANa3SHG1x2DIAlxzvzRHiIN9BBaHVJUme3nikwHF5du7UALe2hF7PJ+NAFOajRyy
    jNQ9ne8X9py++6SpUx8Oc8NsaTRXWe32d/po6qZ9LHREoCrvMHRFS5zsKjrMTkUWVIoB2v
    bvR3GgwBJs/90EEchytStNXB0lM9AoDzZeasrjtry+0xa3T99jQ6qfYfCBtyojYhbs3qzc
    PMSHf4/0diaWmoVwMDXzdE+Likct9NG9PVhPXV/eaFewmHMhAxOPeLK3HVPw
X-ME-Proxy: <xmx:hRgqa8BU0tXVpwjqzA9iO-l0PW6Zz7-BiURg3Xt3RHuaJkOirwD1dQ>
    <xmx:hRgqa7pSyNg2fovrwBdiqI1gfIJVEbwgy4N8K3a_Wq5QSqRntudRuw>
    <xmx:hRgqa-muEttJFrpQtFWf5jidtIMGy27GrDpoHdtf3eSs0wFKCB3nAg>
    <xmx:hRgqazwXH7Pev0pEQbd4td4wXmdKOj6v1VHEYRiioLHJ5QJduJsYBA>
    <xmx:hRgqa-n4Aj-V9ryS2xQ62lVbfHSHjCjMYfHzNFVinvKoZ6rIihnJ3E4W>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 01:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>,  Theodore Tso
 <tytso@mit.edu>
Subject: Re: [PATCH v2 1/2] SubmittingPatches: simplify guidance on
 recommended use of AI
In-Reply-To: <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im> (Patrick
	Steinhardt's message of "Mon, 21 Dec 2026 13:06:00 +0100")
References: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
	<20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
Date: Tue, 22 Dec 2026 15:28:19 +0900
Message-ID: <xmqqbj6d25j0.fsf@gitster.g>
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

> While our general guidance around the use of artificial intelligence is
> to use it with care, there are some scenarios where we deem them to be
> useful as per "SubmittingPatches". One part of that is to perform review
> of ones own patches before sending them to the mailig list, which helps
> the contributor to avoid a lot of obvious mistakes and thus reduces the
> load on reviewers.
>
> That guidance is written in a roundabout way though. Simplify the
> wording to make the suggestion more obvious.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ...
> -copy-paste. They can also use AI to help with debugging, or with
> -checking for obvious mistakes, things that can be improved, things
> -that don’t match our style, guidelines or our feedback, before sending
> -it to us.
> +copy-paste. They can also use AI to help with debugging or reviewing
> +their own patch series before submitting them to the mailing list.
>  
>  [[git-tools]]
>  === Generate your patch using Git tools out of your commits.

Yup, this is as discussed.  Looking good.

Thanks.
