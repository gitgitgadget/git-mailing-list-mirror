Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858130;
	b=xLrA879BUJZWI0ocZJ/b4ZDTRPNVkcNVfzaDAiGfn5weLEJxWxv9IjSW9g4kXzDgMF4W
	 t2PPrB14mlW8lImxZqAuTtLv9Wjr8o64hZYDLWUvw/YyXfCsxd+dGjgou8GaZJiBlG4Hx
	 2IQZw86LZNZNIZiudxeFeVvfSA1mOcM5m1ra8Sq0rXjoaBvsbLdHipd+PqFOVP9rAeEyH
	 S186EZGKOwo5Df0bCRGaovwtFRMXewhJy07YQpjeYVXfIt2ypKRK37CBLygYGU8RD1jk7
	 CtTtBtfMlAsrbCyhCz3q2GsAdjqCh3wvTRxkOcDqd5S11mtu56h1Nhu4SEwTh13B5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858130;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=P+ibtIR4VtAiZNQGbT/qefO2r8b9COYORB5L+BSrfUc=;
	b=lR+lrVufYo+8WNChVjSeUY0or1FXRAYyKk6h45w6pvW6hqO5TFZf9mFcGO5m+ehouASE
	 KHYNQs5od763YwZDbQLeIsyR15ouokoQrxVa9Rel9Z4xz6PCr0TH6uRaO+tpLbLL9STqx
	 ay9CUbX+Q+i9mpVc29k2vKndx4kn2ll67PQEGLOcUJqA3L6bjmdes3Xrrxtb2ZId6pPvX
	 bTZyhRQqpom61E2qmCrk4YFF8anKauvGe7WB5LNCOjgX7JdFNk0xD07zlqT9FWXXr1goU
	 nV9i+zDKuwzq/XTgbH3+bOfzBvEy3o9eG0oex4LVMtITr6GiZgxXiddSMuc3lpLbMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Qr+MERGT;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3374606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 23:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3374606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Qr+MERGT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796858128; x=1797117328;
	bh=P+ibtIR4VtAiZNQGbT/qefO2r8b9COYORB5L+BSrfUc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Qr+MERGT/BvK/BJmzkICMwSmqMxmehNvTfACp/yGvP71IKP4vXSxHcmeCx+/tYmEA
	 YpWwkHWKDGbpOa2Jt1lsYt1rCc32x+1ZaQ08VYaSGm1Nmw27SZc1PgR+EbxpgSrnTo
	 IgSPjSU9VKrX7n5F1ZuhrAPPxGgab4dH1c/jbdIWNTqtZF7JMXPOhSBkTCia5Mq1ow
	 YNdyxOPW59mb7jVDbwXZvsPq7xWkcTESd+xVzjYrdxbRKUYQHyPSl1iONCYSypwV/H
	 cXDfQsdzub5Pm8J3MhD1FlCr7+T2LI26FEoT6WCpm7Y78gR+Z8vPk5C0dNqfJzC0bJ
	 1VxCX6W+RLwVw==
Date: Wed, 09 Dec 2026 23:15:23 +0000
To: Elia Pinto <gitter.spiros@gmail.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, Harald Nordgren <haraldnordgren@gmail.com>, Kristofer Karlsson <krka@spotify.com>, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 0/2] tree-walk: preserve large entry path lengths
Message-ID: <_07LZtZxfH7WUb4g-O1D0Ok-k9RPnmls7HjQjdJU-QjtYeTvzQcCMfFZT2j0RGpu1KipBuMbgiEqO1vZ1OeM_SMUqSjRFXXpwApdEdCFpiw=@protonmail.com>
In-Reply-To: <20261209193014.744502-1-gitter.spiros@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com> <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com> <20261209193014.744502-1-gitter.spiros@gmail.com>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 48c4edab8fde50006315428c4917be9d8a490afe
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------4c5635f3c78a348ab70e09b0b99fa29a5d9f9a376361f39ce09a2055995ab25e"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------4c5635f3c78a348ab70e09b0b99fa29a5d9f9a376361f39ce09a2055995ab25e
Content-Type: multipart/mixed;boundary=---------------------b8be5a5528db66a88f1433378464944c

-----------------------b8be5a5528db66a88f1433378464944c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi Elia,

> One question. The PR also has a third commit, "grep: keep tree name
> length as size_t", pushed shortly after you sent v3, and it is not on
> the list. Junio mentioned tn_len in grep_oid() as optional in his
> review of v2. Do you plan to send it in a v4, or leave it for later?
> Junio picks up patches from the list, not from the PR.

Yes, I'll send a v4 with that commit included. I pushed it shortly
after v3 and held off on sending another round right away to avoid
spamming the list.

Thanks for the review!

Alessio
-----------------------b8be5a5528db66a88f1433378464944c--

--------4c5635f3c78a348ab70e09b0b99fa29a5d9f9a376361f39ce09a2055995ab25e
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsZ4PsJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmc6QEhAJtHTQYwDLDqBnNgpaqhvcrSZ2G/4tLKf
1xytoBYhBFac0FsKMyEPbw2vTShTxUkNXp/XAACcCgD/QmP5poxW4QdITBLs
G48RSc6HFgnEhEtBLQWMEADYrLoBAIWX2Xj1aOD9lAUeb8TxOkc/xy0X7Bo2
e19CmEN847cL
=agfh
-----END PGP SIGNATURE-----


--------4c5635f3c78a348ab70e09b0b99fa29a5d9f9a376361f39ce09a2055995ab25e--

