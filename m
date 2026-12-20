Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725973;
	b=LCJBWhZchBph1KagxPo4IJClj/QGjBWcad/AMr3hmNWk3fNTnyKoRSUBa0+CEE9zRwOv
	 cq9C9Wl4tp9ejR4Fm2XftYN6EtjQym3cgQ4pYV/W3F/gCbGV4hmiwxrBYmQOeqyUaurB5
	 PGUSX3R49Tfv5yJSCms7kwGJ3OQU1vU5clv7W3HBzjoxH8HQQF1t++XFRHBQB5JASIoWV
	 m4qzZKuA9gqR6kStWEMTkPYtZvMEQZgvKPIxVwVEKqG9ZfdhXeHCIoRsTnRNpy9hRMtwc
	 /iPWa7u8jIF1wqEVgZKxmLsadmQp+tsabQCZTEvmP5iZdVDlPfQ7luzkpsfTDWDaPTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725973;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=QshzpY7HWqr833arGkF36blUtj7Tg7gvB0CmN3/t/Pc=;
	b=TSIz6nMjCHIG/jQcLVFZ5JSWcM3NvE4PV1IoARHQe8jVILW5ArC8qokXQ85F9j6vqlrh
	 sSv28T14jywsOB4CoSyZxwZD/GSIZ9rWFomEaK+tt5lvUnvD2foA9+ukJg2fGqa16W5Dp
	 rEyJQPtL6N7u/owTHTFAVSkJ5aIBDko6qBCkXgM3SCk0Y5kosDk7PYNq/RRMHQwGvALSw
	 Qok35goyER5Vrmc+v73lzB183QWaAWk+9ltn8rQw19CWFJGkZ6MZxCaYkY+m5KjtFbFH/
	 86/PrO1lrTsG94Ir1jnKTvU3xZ7qXkS1BSbnJB9wuJPs1I5dX7hP9fxdBWMb78hiZUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=lkOHzAAU;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DA2606A32F
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 00:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=lkOHzAAU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797725970; x=1797985170;
	bh=QshzpY7HWqr833arGkF36blUtj7Tg7gvB0CmN3/t/Pc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lkOHzAAUKuf+OEvfI5JMvQcyE240Nm7Pegf1Mcdx3sSE4fGKZeFKki0zgZBFRql4x
	 LpbEaaiJlXUwab+Oq2uc+bIduNeh90TqTMXDTsoINd/ChRGSHuH4afPeNGaLIimLOU
	 tGtY/IPpDFQ627/QAIe61BVahryKKHnxaC2HGcqYVp+lXFvRJzadn8BEf+LLMH1Zju
	 zQSSh8byTDRULdjcjysyk+HBIdwtPI4YB+5SvVrTQoXEAVcPS6zOwy1dmn24+afqAz
	 xvua8hVrphWKJGRAN8WYvMUOmoK6WEdUpuyLpC/nDMTznd8PNq0PkdywgUKTPjXtHl
	 5KqjScwiRle3Q==
Date: Sun, 20 Dec 2026 00:19:26 +0000
To: Junio C Hamano <gitster@pobox.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, Ben Knoble <ben.knoble@gmail.com>
Subject: Re: [PATCH v2 0/4] rm: stage .gitmodules removal on --cached
Message-ID: <RxvODa97oZOavt9P-Vjrr7WccJGlNJIMmWLxJfyZg0JSQGACk1BKh8B1lG8WqJiwzyykvQD3qHAwUGtxQ9e80GVJxsr3Qy4pBpCBn0k6ZV4=@protonmail.com>
In-Reply-To: <xmqqsdzy10bn.fsf@gitster.g>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com> <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com> <xmqqsdzy10bn.fsf@gitster.g>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 474af062af3b5ce600b6bdf1700f6a9086ede5a7
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------d10d0fc1d38710ba8bde7696388930549c0cf51982604b704c44a92848410dd4"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------d10d0fc1d38710ba8bde7696388930549c0cf51982604b704c44a92848410dd4
Content-Type: multipart/mixed;
	boundary="18f2ce3a31eb9f49_26c5b54da2b2884c_80096a32ac189e1c"


--18f2ce3a31eb9f49_26c5b54da2b2884c_80096a32ac189e1c
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Sorry, I'm still learning the contribution workflow here. I'll wait for furt=
her review comments before sending the next series.

Thanks,
Alessio
--18f2ce3a31eb9f49_26c5b54da2b2884c_80096a32ac189e1c--

--------d10d0fc1d38710ba8bde7696388930549c0cf51982604b704c44a92848410dd4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsnHv4JEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmeX5v3oFmr4NxzHD8zTyx+edt2SRdlL9+vkzYS1
DBKFURYhBFac0FsKMyEPbw2vTShTxUkNXp/XAADiNgD9GTmZtKv1d5UrRNri
KtnSWFoYO1XoO4EhweW0hXme/roA/1nxicxt6NPfEVSSga5JL1c/0DFM1K1l
dYM2sfEy1RID
=lpIU
-----END PGP SIGNATURE-----


--------d10d0fc1d38710ba8bde7696388930549c0cf51982604b704c44a92848410dd4--

