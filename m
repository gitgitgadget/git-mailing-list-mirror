Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798487;
	b=O7Kwz1g1+HIUeauEGxVEbOyd1nCLkit7P14CpKyQGdI8yRTkEre0xTB/+7cJHGv61wx3
	 pQZp/0jhhc7a+4QZ7IMxaZVDLHEx6ee+UrW0S1oQLFGqKEZuR++aoelQleR8CleDGg/fz
	 ijhYzl2/1hMD8j1Q0Bdo7XTL0zf1enBm4pPk8j6rmKFhPc3iao+gm7byYXlFFOjOP2C3m
	 N3Xo5KQYrD0IVONDOvONnJX4/IPs8jB2ITbGRLGuc4R4pcSooe8CdH5KotejtwcF2a2Zl
	 LjQNuLvYgYJpb1LuLcLIuXHV7k6/in3S2yW66OARW3vEVX5iKmZAO/5YNYpp44uPMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798487;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=BaVLiy9gtbwibTRQtDc8dW85zUajDiUcC6xg01RA7MA=;
	b=tDuPZSJej2Q7hCxlcUJloYwEzY+dJQfd2RURisFr6BFrVwQkbMxeQXokGywXbTB18Qzh
	 EDVJcyn/Ys0KhLme0b7ca/PdDtyWkQZKDrRBedcPk/hbPa9jZgjQsvzn0jik8IoUqaT1Q
	 AEeCAe+3zmNNE5bSqEGWItIcOJi+Uj7GcoQin4a1Bzz5N6gIY8nkBVrAnvp2ycNbcbav8
	 c7zdZwRUL7xsrmbCCq0vdqQA2V6Ho9Qn/NiLiCz98EUrIvK//GrzX71+iURyQE5yvxvkI
	 9WCZ6kfiUcVShDT6OKmz235YRvzveUOvMl4zL388GkB/VeXkrfP6nxvguH9xTjf0Ylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AcZRwC6J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KfTi1FZc;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DA5606A33E
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DA5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AcZRwC6J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KfTi1FZc
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 758AA1D00289
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 15:28:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 20 Dec 2026 15:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797798485; x=1797884885; bh=BaVLiy9gtb
	wibTRQtDc8dW85zUajDiUcC6xg01RA7MA=; b=AcZRwC6JOUtWWs9nQYvRoA9J1a
	AP8WUNpiQyT+vVXcjbd0tOSr8yIx0yRaW0hJFm2x76nl1kRUq+D25gQerBsM8EFx
	/NBThyFH225RthUWPORSh2JPsLgazuVnrL9IFZZfi3f6VUT4oJOvZKKyZwGRSnka
	9gQcm/+ZOU9sqjoRPXQZJ7O0jOzeyQuZ1PAHHElfeD3VK6GnhlAQ52Ld1Haw9YwZ
	XxQUX/YhbfKtlVIOo3I0ot+M1OrZ76pzcu0FuE2OC0dQdB/7mEZK2qV3AWzwABmE
	VXXE+zprD/zT4po8vb3qZ0tWQVGnNhFRbXG+jKJb350Wv+C8IZ+3ELpmkNIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797798485; x=1797884885; bh=BaVLiy9gtbwibTRQtDc8dW85zUajDiUcC6x
	g01RA7MA=; b=KfTi1FZc4EKin/jrMNMGCulBVWtrnSmYOS2Vv0Ufezo2hz/z0JU
	WL/mEZCs3fb/Y+UyQwrFK3maReuG1NyoFC5ULzkbczU13hlIYXKdU9RCq4PPjMmP
	MUsu11uoHaOsXKnbw2iIYvttRhKPMPVnObZZ0QS67VaNNNN0M1qs9+xvDF9T46Gf
	A/2nhEWABYQktu9yHCuYJZi7ppxLy4VkPnGwmk/ggMynzS2NMXO5Wv9mxGOy4Uzh
	lm8cgyl+KJoHZU7H2gxfogYOzpq35PRjVaZFDd737QRtZq47QrupX7r49DWumOjo
	4thGIOpkiJj6SMxjcXaSC9XKNwOMt+HYcmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797798485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Ng64jJcFNPL3kVGEpniBm6dVtmhbyXBg140sktoUyh0130z
	PAc3uHt+XdfAGSlgzd9dawGuqTbFKwaUrRRAvOZCAsAVBt3iSXUwEGPm17WJgL68
	AqOElVcpC7rb4f18105s1H7vG2YiB250BsBHoNphBlfeh0BEts/tajE3RNL9ofcQ
	bwoBX/h/Z9qeba1QsXY7ggCNJXEPAyr7SG0H8s5ho5okVRbXiHpvAkU2J+FaS4UL
	N3TmAOJvey9p5RdKdzUKirkojb+vlef9hfpQzhdZK+TzvRjfC+c2sovt1jUfa9dq
	/0gXQJowtkbA2RMIn4LvjC3441zv1bYDs25yqEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yqjBHhBfYo7g5KbA2moLNfb1hAwzY5QgG16EUA+5yls=:9q1YoZjRx4n+guZvWWOxEXXAprFxxKrJ7vGPdvIGF+o=;
X-ME-Sender: <xms:VTooa02TRKxU8NWDQXxkqvwwko36ZNNUhEQ2rhFjgQINkeb1aSOsKg>
    <xme:VTooa2jdVzh93wZav6T-LzXFMbZX7icx81V68InoRP5oDNf4V37LvU_YPGuAJfMyV
    A5CX3YpGBExZUZuyDlakmO8E0cJZwVHCV7B2PyU7sW6TYEezSWe6w>
X-ME-Received: <xmr:VTooa6S9sm7Woq9gihBO_CVrzxAB8AHNfYZ6qlAR7fkA1ZDTju-Qn2xhfUXcavrvWVguegidC88rg3_KYXZrg_UX8Q1Wbl-CEQ>
X-ME-Proxy-Cause: dmFkZTEwIAg4Fa9Xcse6JbRgi6YDStwB5JmzsFIZPkie5LK0qiBRjlrXs91JpqyyNz8xeg
    6cdUF/waZ9nNC0yxlU+ATgN9VVPt3o6Clk47Z4TEuFkAvpb7HNgEbRhYLy9QTKSVlmLgE6
    szDyRE78uUzn4nRyEOIjKWBgRuUtb3RuK2VTab7y8nIyz9AiaD6gMO7xvMASM1F/Y4+iHA
    sFeLj4za8WD3rNDqHEKEgrs9wNO7bRdoyMucng956wEXa8hKlDOIwPU9/WvkTxYgH38x3P
    /QmQJjH8NYmgx5KvcDoh9wGDULcIHa3/xsq3FTV715v8CWnEBqC3lpogHsIHSnF3D4P5pU
    /e1Llur4zSl6bzk1IKkHDDC5Jlol3V3Wchw6X/DqfE/QrWpQ/9h1TRaMHVT6x/gDzpiIcE
    aaEm4eqsKrfTEuPfN6DldgBtaqq/w0pRjcB8W8c4F5rGOAsdkcPPpDCQGlNBUmGbulHVnB
    pFl4l2WW9cHD/bEUed2h59+J6zg9H55gCu7AWbtoKrNVNqe+n+7Q5gRXg7kEPb4rcciPo7
    8CkUcVjesUlTXOmOQTMtrhBkBX+jfn1ARo8jXiadCvge1CPwDwYCHHucVBga99f35Efaol
    mfxtI8UP6lvGE2ynsbeDaFbokCahu4Yubbi67x5wV550PGxjtU6AvZ2+tOtA
X-ME-Proxy: <xmx:VTooa3iadqzktk5mzGUfLYAfeZ6ze-awnfQZix7CB_VohMRRgasJSw>
    <xmx:VTooa64QSd52T3dC29XXJ0G7Xchb4YbXcHZ1F82E8146F29BCPLNdQ>
    <xmx:VTooa0DvEZkI8Y-20h22QYingVuqIJ_97PukUWByCe0b7ct9irzEog>
    <xmx:VTooaxZoacZYWNqAenSFCfYabhM5wXPtZ1oNfn28wjTlXDG4N_NEDA>
    <xmx:VTooa6hZkeUNcb6m4H5_XmaLVJR7EqcRjdpcoLLt8cNeeKEkvNfs4wC5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 15:28:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Arya Fardmanesh <aryafardmanesh.1383@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] imap-send: use ASN1_STRING_get_length() on OpenSSL 4.1+
In-Reply-To: <CALYV4wBg7Z23n8r_SSTXC-LUpUo_y0snMvF-3mnP2YaKw4q4bA@mail.gmail.com>
	(Arya Fardmanesh's message of "Sat, 19 Dec 2026 21:36:07 +0330")
References: <CALYV4wBg7Z23n8r_SSTXC-LUpUo_y0snMvF-3mnP2YaKw4q4bA@mail.gmail.com>
Date: Mon, 21 Dec 2026 05:28:03 +0900
Message-ID: <xmqqmrpzwvcc.fsf@gitster.g>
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

Arya Fardmanesh <aryafardmanesh.1383@gmail.com> writes:

Thanks for your interest in contributing to the project, but first check
if there is already somebody working on it on the list archive before
writing code.

  https://lore.kernel.org/git/20261216150613.161763-1-list@eworm.de/

> From b42b71dfc3213bc34a2c7e3df1e11d4cc29f1182 Mon Sep 17 00:00:00 2001
> From: Arya Fardmanesh <AryaFardmanesh.1383@gmail.com>
> Date: Sat, 19 Dec 2026 21:11:46 +0330
> Subject: [PATCH] imap-send: use ASN1_STRING_get_length() on OpenSSL 4.1+

None of the above lines are necessary.  Your next submission should omit
them.

 - The line that begins with "From " is designed to be used only to
   separate multiple messages in a single mailbox; not supposed to be a
   part of any patch e-mail.

 - From: line matches the header your MUA recorded for this e-mail
   message, so it is redundant.

 - Date: tells when you _wrote_ the patch, in which we are not
   interested.  The date that matters is the date general public sees
   the patch for the first time, which your MUA recorded for this e-mail
   message on its Date: header, so it is misleading and unnecessary.

 - Subject: also is what we use from e-mail header, and it is not needed
   in this case as it is the same.

Thanks.
