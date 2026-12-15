Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326496;
	b=at5WuW7mJDBKbcTNfPHjHLS7ZRypPuxTI2L3iebJOIBa9PUdFysJz4hEv11jebYTvNQp
	 RPPHHi4nIkT3n8Ewt8E198NqKhC8lKRYtFRQSoev6uEAptKB8iQe/5qX7h/C9iRtW+fHe
	 Lp8fJz2O32cQZKkyO2Ab+PlAw/mQD8hF8AhkMytp5tM3A/ERANZFbAiI/ksvPaxGCQR95
	 JD64RUMNkTrorFJjXcas+/3z9Uy6R+ZYTrdxJ0gca4w8JNMetUUGGMBNupsWfoM9h0FdY
	 gdg2CK+y3bshrz1MMGY1Uel6MJZFwwMO3Rd1+EoeYzPKJ3SIUXCbO79G24S+tD0L1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=y40kk5m4WC/8i5dmqCfPTGv+PgyzPzGLfkyHAlQhC0Y=;
	b=3rP+0lmhiFF5gePsAPDvW8G9MI1yGaCFLmcz/jC86KPQwKHn28ZnIM4v95HzlpcM1mXV
	 31idbUP7EP9PtsioYGALa6WkrorwFeYusbF5nouki/K2o8+hspKINPrRAh66BBhgcKBo7
	 TuFLwrYEgVLfT1cHxqqWgEKEVVxUEw6mDooNBXa0RHXgOqnGhoeLvRSJlCsO9dY7+lKkP
	 w9a0nyWs8T9Sj0DZzZafZv4RGmWnMaQ4Pm3IxGxLmL4rimLjkVsWriXvMFvTIs2qB6jMs
	 eVxUAU1PyaKWcORGk1sqDQEyyaYqKPFBMyS7LDUrmtgusm+BwvhINHNxZ++XOxPx1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="RDh/bQIA";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=avXe1i7E;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F8F606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RDh/bQIA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=avXe1i7E
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id BA9A0EC01C2
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:21:34 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 04:21:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797326494; x=1797412894; bh=y40kk5m4WC
	/8i5dmqCfPTGv+PgyzPzGLfkyHAlQhC0Y=; b=RDh/bQIAXBGJ4Esmi1T4e/2eK5
	+Dc2Dmm/Xgf9ir5ncVe1NbUJkO5fAqW5rsscq4ota4EM/fZwfwMn3CnB4igp7/su
	kD+i4Jv5uugV8Rhp13UpiLsxZ3h0GAksMiEL8sKzLI4zCfUG+XbaGlrKJLReNq2X
	F7VSbTajxi5UQv5SjQBwk0oLtdUOQfQC615DGFGf/YaCtUXyhjW7U+Lvrfis7bPs
	E/582GyXYS/F90dLhbhn76kVaTPf7VtIPlULaLlrSKVmaJFw9DirVGa8Uw4qXyWr
	OUYpAPPjojt5/u9jzhQXnik4IN6/yjjsV804E/jfW4TqpRiPUXCLToXWqDGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797326494; x=1797412894; bh=y40kk5m4WC/8i5dmqCfPTGv+PgyzPzGLfky
	HAlQhC0Y=; b=avXe1i7E4Cj+LUncGTUUTMCt59pmHPURQbwD1qM77+QVTEQAp9F
	+5Q9MwVVgxn35kOVShxrX2zC0lVu++73/WOnXTzB3yhghtXXikU6dyw+nCcfiDVO
	61OqzeVV7EUmpJPThz+pCMUJfb/WCAUkde0Iyuocqqsa4c9gC74Lu9EPO1oA/KC3
	2lwjN9mw8cZ87ztIYBD7l5JPni2yFM6QLYHJcTYBKYKHylpzhOw2TxA5UWXiRSRx
	cSsSSxkpexX9TJO+/vxbk6ZUHhEhrbVtfLw0lngPHvdbK6Ts2rtaPNdq82hPk3KU
	/t0bqj6xp2DoDNBJUmVsZoIQkIQ/bF5iWPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797326494; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Z0rZyJHWOQFH9GndxitblzRsnMFhjU0bKP2b0PEjB0Ru8RR
	OEW82xR5tUtvIL1MgKPYypR556iKrGZv62/AQ1KkDySZrHoLVPPMcEiEMIwNQCNV
	p7EWc1Dm6wZbYaeX5DcZk1TDEke7DqI98BC2Ry5TgQ0BapXUZ0GUksk1VLeyb+AA
	3xGJMi0jvPDJe8ln5ghg10Z6388FgQx8Pu2z9qErCz3DPZg2yq+tqlaRa+NaTVBt
	w4RGP3oEw6HvozpdRN2odliNRaflwRG3j3sg8whdQCsoHcFvk667k9o0I+ssJKXO
	g4DvRxJAEWY0uHeg2vQmoqaGjQ9VklU5GU0rOqg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:athMmQCEWc7Q9OpXglv7Y7EZLkrfDaOg7htuoDK54Bk=:e59y1yfO6BLOLilmPDTnE+JHyl2TEkn0YPYBF0LnLfA=;
X-ME-Sender: <xms:ngYhaytLG7tcAdZVj49W9pJ8GSvyi4loLptCkK0CFStmMEKjaxwOtA>
    <xme:ngYha-6anXcmRBrgw7o043XpjkijTcAWWjNiZEPXlMGTUu0NZ0cQF2D3E82_DEchA
    zcx3QGxNBAcx9Mx8HOQCYJiGe3q-E-G-IUj8EzBVcF7ciMA8ZmVKBM>
X-ME-Received: <xmr:ngYha7LTMvN0kPo7qshe8JV7O4uMd-kh8JZlUy2hEGK9Eu7Ltn4KazkzZI5XMKYrNc0vL4cfAGTM3AAvYL6g8ALhiGOQpQk33g>
X-ME-Proxy-Cause: dmFkZTFi4bbin0rRV6JvxtklR9UGGncpVH1Lx3/a/aIecn+bLdbkV9I7QmMuVM9KXmA4Qe
    HowiP5a5PxYLWezMRcVCXYOi7R2eucayoTm0nvbvOYzAe5orCRl5vc0Mz6deKq1ora0XVX
    UkINRTmidK81lPwd2+pcHyS7FWPWAx/W40cdSgFyG8aMY115f3wYW5efunFt5maRcu+/O2
    v4LySaiZ50NDJoDaNj5xDreKDgFWyXGAfw9Mi9OsS3JPnr25yvUXvJu9YiWTNuFci7VuCw
    7NbErZfGkGN1Y3kRrxl5fXVVt1/adWOdZMaIwBFMtp7rEG5+NUYMV5TWxngkG0hE3coOSj
    IDJgaTdOMnv0II1lGIRmwF9V65Ix4b7My5cxqIKmvVr8uGs2VmbYHEBYHFuRKKW3WCZ6q/
    lOzmSVMhjewscok1FmJW/8lraMMAaeOQqjVZxpopPAdPiCai08Ils60rVVgtZnkN0J1w8G
    aRVeaF1cejfETjbOnja8+sCXY2Yj95O0R/ob+k1rNQ7367j1HmocRBNw5H+22P5/c00LLA
    UslUudnS8G4s00pwnLH2Egc2qtLv7eB0/hBIengT7VUyLy9fzhkrY0XTiazptdGSVpWAhg
    a9fKrlx3P4nKxBjuwN3P1UNt6h2qM+sBBzTuJDYRucjowA+VbvOKSisEaQhw
X-ME-Proxy: <xmx:ngYha26SuKP0QSrtXwLFgjem8jXyYd7qkakM0QynY8_5inmwxk7EjA>
    <xmx:ngYha2yo7lQmJlo5hgmkhUyx9q7OkG4HNybiIaUZxKqEsHcsVYbtXQ>
    <xmx:ngYhayY_EItK86sML-cDbkcgK1PGsJBf7h0kdqGBcNKcuF-wG3cKIQ>
    <xmx:ngYhawQRgmf9WCQY-n1MToWAcmpvtLQ5CZhYo7opgkQLE_WjdXTmlA>
    <xmx:ngYha676ElEaKk3tHGavqMUDHXY6XI6e-9EkE86rRepKObGnkcvKT2_D>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:21:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v5] doc: update-index: update options and section
 formatting
In-Reply-To: <20261214143518.27046-1-omri.sarig13@gmail.com> (Omri Sarig's
	message of "Mon, 14 Dec 2026 15:35:18 +0100")
References: <20261122152538.107580-1-omri.sarig13@gmail.com>
	<20261214143518.27046-1-omri.sarig13@gmail.com>
Date: Tue, 15 Dec 2026 18:21:33 +0900
Message-ID: <xmqq7bha5276.fsf@gitster.g>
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

Omri Sarig <omri.sarig13@gmail.com> writes:

> Replace [verse] with [synopsis] in the SYNOPSIS block.
>
> Format commands, functions, configuration variables, paths,
> and literal values in backticks, and shorten listing-block
> delimiters.
>
> Remove unnecessary quoting from headings.
>
> Surround placeholders with angle brackets.
>
> Create links to referred sections, and update the document
> to use the links whenever referring to these sections.
>
> Use "assume unchanged" and "skip-worktree" consistently
> across the document, and always quoted.
>
> Use tabs before option descriptions consistently, never using
> 8 spaces.
>
> Signed-off-by: Omri Sarig <omri.sarig13@gmail.com>
> ---
>
> Changes in V5:
> - Update commit message to (briefly) describe all changes.
> - Update the file options to be using the placeholders syntax

Queued.  Let's declare a victory and mark the topic as ready for 'next'.

Thanks.
