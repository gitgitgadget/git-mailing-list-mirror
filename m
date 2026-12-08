Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772342;
	b=omj8oT7+YULtLCq03nZK+/B4lQbHauMJR7vVNotW15F7CTGb9twxbatkFzS6MN1P8MG4
	 9buAg7gB9y6vF56iMiADIFtJuPAmE/TvIxgVhpvDyQtcY8WAcY3zjdicwNlKVPLrbEstQ
	 tMylP0svEWazcAq2dSsthiJenc4n6Jszx3+QyE1sywpL763KFhrO8riqg4j1O9sfu5/Cc
	 VhBbRDMI1IgIjjAujD2va/FkX5gYI396ickFEt4AbONjvCF4prm5qGrmBYufk1rtJUsUA
	 FurhOopEkADL9x563hAT31k4LyOM05Y0sX7CJ6RXKDqBQ6D/xxvdglodAd4W9u+EcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772342;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=kJ6jm1zreNqY4OoHQBd0HUJ5q8pydThcLp5Q1etF2Qc=;
	b=U//JjgmXTOSG6efAqxjJDXkJ1BQ6/HRytzscaWNZ3+Mqhrn2nxU8RYxSOG7r29Ne2tAL
	 2AsyLsSFCwsJtwn6+aQUQt9DUzjbGDDdSrG3/fejBtdQIVVaWmd6uJTaUCCsxw62GSGKN
	 Mqc/c2NkIIPuaSaLehd7j3qInjx/qbnYZib1b+88zrxatCskHMvm1NtMUb+euvcSwfTSI
	 DbmLIJO4fTc8apSayooZKzAng711IQjfiajJDCsAb54KLPa7gBQBexyts2OxCWya/MgRH
	 VBk6OBNFDuk2ljbqYZxcKmRHIeH1omgjy5tSgu5SkczczgTdCN9o7w8oSQDsHh9Gcew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=B9F7bfdi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="NAUCOx/w";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0514B606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0514B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=B9F7bfdi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NAUCOx/w
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 305111D0029A
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 18:25:41 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 18:25:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796772340; x=1796858740; bh=kJ6jm1zreN
	qY4OoHQBd0HUJ5q8pydThcLp5Q1etF2Qc=; b=B9F7bfdiVDwMbvu7ZORHwpdYd7
	U3IKSXDSYWXsPzshGormy40307YyRykY9u4xFJKtWTMtJ3posOXrwQeLgiuJ8Xpl
	bRybR1Q1kYS1v0m1q3hWOiwY9+dQwffYRTufSS0PHDyIKwJXUJxZn2M90RIbAVTU
	d8PUmKVFMLjf63k5ccvAkuoCkRi9cs1F2+vRzMojGdBnNHiyhIkA5EO7IOHVkmvH
	FgWHicaCTH0ne0KL054WtdRX0eiqR0JJmq/rcGu6Bzx77/yn1DBq/GEStiVKk/La
	khanMYhG/rmRLC5a1MpYy9jIfSQwnqiCJo3hI3yXlLNdMM2EVx274DqIq+fA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796772340; x=1796858740; bh=kJ6jm1zreNqY4OoHQBd0HUJ5q8pydThcLp5
	Q1etF2Qc=; b=NAUCOx/wuxTgyuNa5AYpmfwnWDTSGyle8Dg7w8VMiOw5g1xWedt
	1va8mR4b0XBB6lq13Ctwf6lIFsj9whCrWQssWpf8hPj7C/7FfiwKn3pV++tu+Q/O
	Myy9sBEyTDVfiS1wfyLZGKcXhFABO8qeRVqx1JJoHG0IRxWuCqpfagQcwOIeY8Zj
	OB9zxXmy78zj4kyAFYWNWSj7XfOZrTDSkogewJkZFjdzhI2jzjW0JBuJinybZG2f
	hlXLeJCweYm72Zwzmv1MniLba/TV34Do6lnwJw+05U79Mad77pq7Nb03KZewNnB5
	0UXPAyEzzE96oTXVRmhQC/qINdVkLf43ALw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796772340; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dde9t7n2JkOOTsU7SocG27dHgRNpVpCDPisc/frN1UkG6xG
	GO8kLvPk3/9AZmI/hbmRQQvbw6bEzB3yOoscSRgSEKCcXU4LrVNECKqeDBmRjFxp
	9QgtF+x/w7a3Aa2E2u/vx+/aJ3vmJD6s8ouqx5c19Q44NX0k3TkmKg++1zNej+2E
	qjxRz9O3pM5Xvc5uflYczMW2FLfYGq9oTVepn5Fng0ybdZyxYrquxGBHjJEQj3v5
	SxPpV1VW/r0RHE/t5VEEHkeRQPcHG2K0VFVk2lNGrcRmD2pRxuU5sAL+Hx42aWR6
	ZPAtlH9wXhCsULiAZNjglnMqc5CL9V6lOjvm+AA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:dwqIyqtBTFnorqAWpdIORgsuUUG/OUOsoAZL7cAfZkE=:rD3YRTADTV5phtTPNDeBRPWvxtAWAKMWwLZLIkdQyLA=;
X-ME-Sender: <xms:9JEYa9rezu_QsLpyFX8hB4AvdgF24YrMC2Eahmwss4_VW9cWaK--xA>
    <xme:9JEYa2ilcY-wEHhtajo1al3s3s1z1NtKcLhIZRnFNb8vtlNSaMc5CIPi1-lqCIpnj
    43P9ZXnvfy2TVPQCkdIWX2gIUtTeRJLQiSfzy8ivirSBwUg-GjC>
X-ME-Received: <xmr:9JEYayhw8XwJnUuSWD1XMzaOE2tl48CmPgW4A1VDk7GpEwjtXwbMkr96ogfW0yn4xs_P3rhsuKd-ovveg3zzS1wSHGuj1NgxjEBT>
X-ME-Proxy-Cause: dmFkZTFAaOjIui61quVFIaO8Fme2MSsAhAYuUZ0AN/qV2KeQxjt8Pwgys7cRB7FcUgaMlU
    EAzd9MPs0QYL5jRgxSXQJSDv1b4dYGXuEQujv02hCUXbjW/7Ga7HcxKfKx6U+OlO/bFHe7
    sb5MEFqBh+IdLeYeSQsOls3jpTWMqsyyf75l8ack4z1qj1Q47zgcmM/IWciUmUTf+SQdG7
    tk3Cf+MGReb+qSS1U1pOKtIyQjW4GIzBEP7jQuE2OYJvo+GDapI7lwRSk35GeCJ4THnTGA
    erKMC1tdqiFy1P4Vp2ZJiJWKlXIzGe90U6OgW0rboNKEcmaSxjfTVD9cXZxqj4vdHj1jn4
    EbP1nBJyNCzyTTeHSY+w7bj4EKLFI8HLSyp6It880P3/s6+BIsmZpFg6E4K3liJlqcSvq/
    g5J8mx9W+H0BQOzZkYWbntMAbpHkdq5DnfFfLWf6z8h46PpSMV8RXicsjbwUBgt5Yph5hG
    mehrRybL7K3DhIC9+TaIdTuusuoRnw2SCwmPaHn6efbCJSgtR5ed7ep5KKBQoqeXDmnt+v
    Aim0cQI3SYPXW7eMwmhI+IetlOMCIDCF+JKqWc07tGb9M6xRVBf2bQP0wRA2zNmwveKBdn
    IKY0bADz4rDnit21oZFJS1iCUpyfFHuUxeFIKHcNZc97CFGU5c9xYHHv6uKw
X-ME-Proxy: <xmx:9JEYa0jbEbjplWY55DrXAUhLMezRYoY5Qs3g-DqwNOPc9CsNgeS1qA>
    <xmx:9JEYa6LKEjZCVjW2_Sa8hhlciriv9C-B_P7v1g2Z9bQRB0xeoEik3w>
    <xmx:9JEYa7EsYjVXiKAEsYaSnP_8bxFBNT8m1iI8YhC9GWK8_dgZYCl-ZA>
    <xmx:9JEYa2RVWfbYcsjIkkazab9xOI1bZmXRUabxbKeFwbxQZICaF1BsjA>
    <xmx:9JEYa79Y2UlKEWpNdF1lKfoY9tYPSj98ko4eIDor6mlpUcUnfDya05Qw>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 18:25:40 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org,  "brian m. carlson" <sandals@crustytoothpaste.net>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v2] setup: use SHA-256 when experimental features are
 enabled
In-Reply-To: <87cxrdqygu.fsf@dev.null.iotcl.com.invalid> (Toon Claes's message
	of "Mon, 07 Dec 2026 09:36:17 +0100")
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
	<20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
	<xmqqjylmc7td.fsf@gitster.g>
	<87cxrdqygu.fsf@dev.null.iotcl.com.invalid>
Date: Wed, 09 Dec 2026 08:25:38 +0900
Message-ID: <xmqqtsknwe19.fsf@gitster.g>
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

Toon Claes <toon@iotcl.com> writes:

> Junio C Hamano <gitster@pobox.com> writes:
>
>> I do not think it is a new issue introduced by this patch, and it is
>> very possible that it may not be an issue at all and I am simply
>> misreading the code, but this tweak would happen only when the config
>> reader sees an entry whose key is feature.experimental and whose value
>> is true.  An earlier feature.experimental == true cannot be countermanded
>> by another entry fewture.experimental == false.
>>
>> Is that what we want?
>
> That's actually a very good point. You're correct that's not introduced
> by this patch, but this patch will make it worse.
>
> Let me add a prepatory patch in v3.

Sounds good.  Thanks.
