Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472954;
	b=frtKGMtbR4uQE8H7RUHQYKMAS/ATiqSeN3LnZTYVCWL5wIX12v0keVT23tQUrOUOaB3G
	 2+aAOcQJtVXz/Gt9Qwo5/jpIC03vJmQP+sktd23Fb04CuVUT03CR7R4KaxtrUmgddmcqA
	 N9uiwd8JhvBkpgwNJ55Z0gZksJQASbwUMHeT8soBqvBQOXW+0p/D8LChqMS3VDFbsy3/5
	 7VF5WUZNHzOqkmP7QxQdKVtOrYQ+0tMvbhABmGiVcUYSjWJ65jnnzc1ITRCIf26mb2+mb
	 F1MOkyMv/Q4NMHom9n1IHbc7S3JYk6MDwIhk5XxbbeRgK8G8ZqLEztgGdVyJ0mkaIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472954;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KeRAEWq0dcyebbQHejbmqXSz+aYgcxqgiGZSoDnwL4g=;
	b=y4A7wkkNoFmTGg95n2kU+ypC3NYsn9rklQykdzkAr7Nk6QLpBlHkpqDfNykofP50Jsjj
	 2o2G7usaBIrH3Sv848QlzJnG/1ZKQJuccx5zcsxFax/zRqEzbvkNnqUy+ndwlyI87shzY
	 zairYHz83nZbC5Deh0za4T7Esb5/UAZMdiqUQeMCDrlzw8toTeOl/4TgJ2ZS81/YZVSd9
	 OHZVu7ZUu2eHaOtuwJKOIAHAZ0dae8idD8dxPjJz0imTXjZPwtp5Pb8ERAxJvFqWyECuA
	 DsAhyl6gcNm0Jwu5yOcpnFFUd0IvLJv9IxR+niVt4rLokzoeXZCC1vkvqKcO/T13ANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UFta8qog;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SPrTYCrq;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C51A606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 02:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C51A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UFta8qog;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SPrTYCrq
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id A9B431D00038
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 21:02:32 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 21:02:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797472952; x=1797559352; bh=KeRAEWq0dc
	yebbQHejbmqXSz+aYgcxqgiGZSoDnwL4g=; b=UFta8qogxrb1iOFZNYKra4kxeA
	Ti3PCeloUAdNGSUeoMoutbJ9oDpEds4qO64X0bPGo9A7nNFv4ZRunEhcbpG6XD3h
	2Kl5Ql8SGPJr7u5u363zvSBqf/3U7IWHZO+as8gCV3RiHw0cuXjUjJlVP9H+0nmn
	kv8hjRoe2kdQuJ0jl6OhLf0I6mSfZAyLbhDlcpaBAJ/hhQgmy0iINeiP7dJ7n2vB
	xLE/QnyGfeathSd2FXW/4rmEjc/sqORh99KB7Mt1DOdlVDI8h5fTWTzdQFGFnHgS
	mzTTIriHSg4Doeqf/Bihgqc5LZwC+1gXANZsw/+zj2PEqazp6HjexC2zH1EA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797472952; x=1797559352; bh=KeRAEWq0dcyebbQHejbmqXSz+aYgcxqgiGZ
	SoDnwL4g=; b=SPrTYCrqySrxCjgx8TKPNtGSb+eUpF081B+GuMyvkW+cTt+TqX6
	TOI/kOM7H8bhICfhgOYPxi6s3CrjSkwf6xueDkOh7c4PBo71tNhW4/sOpVfhHe5O
	TxWqHlIiuAcekBubQvjS6R4XdQmLvi01jGEOxkGWKuAZGkf8gEwyDL+T/CEI6pnH
	GBZuNF1fOlCLwFEXDB6c47KEi6ADH/kPYdsvgU8pvznBZFXxnGc2L3QuIjRThczC
	7LzSKikYFE24lQmonjkkDkis+lLOo9BezuvkMKZDRKSBL3deozWdLerSpcR2NL7o
	fn/2UvlrBk4tVeuH8F/u+/p/XGNeXLL+Mrg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797472952; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sfl/+M434hSvS57INTqlXvGSnKevhU0jxV7GwAW1cDAxR6j
	HI5gD6ixBA1oMT5AwtQNLNlwQ5idXRDRgBtsc8sgIstcKo+kpaIhsWg/HgAPRC6z
	y0UkFKUwIZ8dxEK/yYiFNn4rFAfIuhYPwV+TqFEwD2p3DYO1hTHZGw4YVJVlzFzg
	mBHKUsGRer5jLqf+d9InZJVLKqoLJaqYRTUjPQzrMagoUP/5mAA/d7CbkEPP2HGz
	zhzx2zMXMdzFO7zhxXEvWLV1gtAf2jDUfZFIyJy/+DlqyTj14JfPvnlgAtTVzaKk
	zD+Y16LZdOQttCk/NBnLVJ/qrfed8wHAFOmwN2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:iJVqJoWIoAkpyn937OlHqom+rurkmhWSvzAiWb+swNo=:5Qh2Ka0aoGu1pUd2npkhTEfpaq0o71TUwDPEeWrX/C0=;
X-ME-Sender: <xms:t0IjayF7c-lXZdpCVKlLXSyqWfi6h2qoC2tOcLlAMqn5doMU5iG7Og>
    <xme:t0Ija7xt-o8XIJewR8aF2e9VR9axUgHXpRr6Nmlr4O0z061Bly4zMdc-STawkB_oc
    2I9mZkaq7WBTSIslTl8rhvlAQBXyejep8BUbNBDX99SQhZzcv9OnZ3L>
X-ME-Received: <xmr:t0Ija8kQdWGpI-GtEzzGC7FeLK9UP3zK_2KwpacJHQEdS_OYljRo1vAtRGObNVbpAfXL94YgWyoAQyuVz8R3RrGPXCzGWcJc9g>
X-ME-Proxy-Cause: dmFkZTFI3PLAQ7N8wAPdtczKsQLISTVSBKumts7EPDoWwAtgOAZ35QefaXoRYQ+D6zPjKC
    UsjyV4gRg3s2xnBr8jrg3aW3YbWs6AGXABCRrUJyJ+4LpgbfmvfD98z6CDhaLKFcPbH8l4
    sZ8zSYEV0LJlrRnIdVWjxEuB89kqmBUS1xDt5PS/QsjgQ6FdohxLMZFsUcH/qOje+ccpXH
    d2UML8H3pdYq0BpW8zrXIgBxonov1Cm/5NUuyh4qj8Q5V1qH8gFpCVr8SL1Nk7Cjxc85Ln
    xNXh6pt/tIHFCGSWJXhAOv0Y8XzgWLoZSXcRyvGUavEp+suWNGwrPIFzoRiDh3ReMdDtKw
    mLJRVWBSf3tigTcRqRX3BEZPRs3jSVUIPgHP7tQRbRiBlOqKF3+j4BgmevYe7aTPy1ID9B
    b0ZOfAbS78vTJGxfScrUqYo5lrh6nLXwidt1ilozGxoeWdzON2ylkZfmrTOqwYqFN9Runo
    IjKMrUXxDKGww3zOWUaCxsWF5VaH2alhQv/isBhinc2hU7/7rnCx6bS4/ZcfnEjuj4BJMV
    jT0h/l2gFI0XiwdvoNH/VePCJrz+x3fREN43TYUmNW42dNkRLF11Is1sO1cY47a0/PBhRO
    YZD9fNiGlDc1tCvue1sHswuXZ2qtK2ltZWT3YKyymCXFLkxtxNflm6CHKILg
X-ME-Proxy: <xmx:t0Ija8mKrtkfNiAKx-4zDibgwxOnzNTx8_IxNg-s6_VB55Q58gzsXQ>
    <xmx:t0Ija2zMfU6qnI28jLJSNu5rzi4kuzDjdKJSu--ULXYG7LDCm02-Zg>
    <xmx:t0Ija5qI0ZoDrAegU5WSaro5TO6YjyswTVzNRV-TXeKJsOCFyyytWQ>
    <xmx:t0Ija96Jt6TNF49wzm8M-xSdte97varA4bpK1OiO6_k_lMA6VSLSeg>
    <xmx:uEIja2T4VsCpHgzkLcr5y3w0FKL24ja040DKfihL0dn42HYu5qP78EaA>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 21:02:31 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: "Christian Hesse" <list@eworm.de>,  "Git Mailing List"
 <git@vger.kernel.org>,  "Christian Hesse" <mail@eworm.de>,  "Patrick
 Steinhardt" <ps@pks.im>
Subject: Re: [PATCH v3 1/1] imap-send: update for openssl 4.x
In-Reply-To: <DNMKLGI4FMYG.1AGZCPESMUAYJ@lfurio.us> (Matt Hunter's message of
	"Wed, 16 Dec 2026 19:10:16 -0500")
References: <ayJ-KK7QlCB8UYFg@pks.im> <20261216150613.161763-1-list@eworm.de>
	<DNMKLGI4FMYG.1AGZCPESMUAYJ@lfurio.us>
Date: Thu, 17 Dec 2026 11:02:30 +0900
Message-ID: <xmqqcxr0wtop.fsf@gitster.g>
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

> Thanks for working on this patch, Christian.  This takes
> <xmqq7bhhmuce.fsf@gitster.g> off my todo list :)
>
> On Wed Dec 16, 2026 at 10:05 AM EST, Christian Hesse wrote:
>>
>> [PATCH v3 1/1] imap-send: update for openssl 4.x
>
> Do you think it would make more sense for the patch subject to name
> version "4.1" specifically, as that point is where the breakage occurs?

Great suggestion.

Or be even more specific and state what got deprecated.  If this patch
alone does not cover everything 4.1 broke, then fixes to other
regressions may become awkward to give titles to.

Thanks.
