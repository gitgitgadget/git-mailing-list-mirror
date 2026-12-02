Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221333;
	b=40APtglRnc+u6eJ25jFw+j8jba61iImhTcWIWvsV1cbbjWbxTkGky0RKi+j/7iHXRs25
	 RQLOTUQa2G7S5OI+k7B2IUQwxs9L6pFpi3gEWTGGbsfSrRfZotMRpwbqLi+OOXs10ijO4
	 GGsH31e9s4p4PG+t+MfOR8JMfrJva7FlYU5UR1taZfi7iRDlDhnTXmUFrCzddqqgvGAMj
	 IZa+s5x2MqUrxCpcod13BKb+l4OqyOf5EhO/DadF2m9jORM30tU5ljdj5hRsrbP5QASbs
	 Dns1WXb/64HG6/4T2FkeXs5edVt/udaDfh8pY6FF+rwzsSX0HXrlnZslZnLkrvm49nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221333;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=8bfXsHWi3/ByPd7F2Gny0w+Nu2cohjf9dSu0cPAh32c=;
	b=RPfgH36kIv8amyF2DATK7xdtjRUJxTJXUdiDqZFi5xmGmL/6pS862hlAYpy6NHm7NDCI
	 R1eI0KR58pWteyh6OXas1dzKR1TzN2HmhTKhV3uc4dE0NTPCLtXXgYkoXiG2okSRTx4Um
	 8GkTNUgLg8TMVQdcLMW2jH1tJpfGjc58DQ8D7FOhaUlO3EFca+1lqplSwOy7DfSr7CB/w
	 Eg1qvrQeRbiGg9pTjsdea3F8K4Q1DOKpvrNhvPcc+c4ILy5H/XzOV7RT74srD0BT6Llcv
	 79dK4PDVEz4jLnJLztbh4phMY6pyOyAy723TfVfxdkeK4xXVWjTavoe6aIUDSxb4zxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zhCDmYX9;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCF1606A325
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 14:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zhCDmYX9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796221330; x=1796480530;
	bh=8bfXsHWi3/ByPd7F2Gny0w+Nu2cohjf9dSu0cPAh32c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zhCDmYX9ucbYq5qzPqbp6eMcZApddne1rf+EE7DENoQ1Nc6gg3IPI7yUzRaALYcg9
	 lGHr9HWVCQyzncaT2LaYa89SusMeumSFStCSfZRb6Cfy/gSH3YYAzT33h9m1VL3F+3
	 aSjRgnIDHqcSuMYJLXgku5UAdQpKXM8T5hZfMo8zULitjxJzQY4K12lbzdg+8NteDP
	 bxwaBalYoV2WuFB/bsnyL4Po8Brz/5o3JTYrRTOD4VJhA0j5FggO1DiA2TXC10R8Iz
	 LxwL324Shk7fpp97Igx2x3j6DdQPpF8hIxc8OHRmey6g+fCfFwWZQPE/JXFl+V/IEg
	 QbZtmYPkK/I9g==
Date: Wed, 02 Dec 2026 14:22:07 +0000
To: Kristofer Karlsson <krka@spotify.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] tree-walk: preserve large entry path lengths
Message-ID: <Q-urIZQQgIvbCLu3ZWFOk20uh67LAsue07CoL93BZ-0uiy4jTYjzcpbe1tNZGbnq4NI9mgeGN9tdKRfBjjQLv3eKd6RJMvsDlg_ClyaXy04=@protonmail.com>
In-Reply-To: <CAL71e4ORmUdsfd3doLGhykhHe=rqfzaYNpwkVinfBxuzUVsDdg@mail.gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com> <CAL71e4ORmUdsfd3doLGhykhHe=rqfzaYNpwkVinfBxuzUVsDdg@mail.gmail.com>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 902cfcb44607014a235b1c6461be866dd1947ff8
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------85b96f30f5bde74675da67de13a9344576703ae3d4a2a7bd7907b99f85b55051"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------85b96f30f5bde74675da67de13a9344576703ae3d4a2a7bd7907b99f85b55051
Content-Type: multipart/mixed;boundary=---------------------292c439a05c4754bd48866b78e457f54

-----------------------292c439a05c4754bd48866b78e457f54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi, Kristofer!

I agree this is the better approach. =



I=E2=80=99ve updated the patch to parse max_tree_entry_len as a size_t, fi=
x the narrowing in builtin/grep.c, expand the commit message with the 53d5=
cfc3b8 context, and document that names longer than 4096 bytes are not por=
table.

I=E2=80=99ll reroll the series shortly. =


Please drop your patch in favor of this one.

Best,
Alessio
-----------------------292c439a05c4754bd48866b78e457f54--

--------85b96f30f5bde74675da67de13a9344576703ae3d4a2a7bd7907b99f85b55051
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsQKYAJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmeEQPOggq9US2h3y1ezey0VSEmdsqtnoWk8Htg0
6RLOQBYhBFac0FsKMyEPbw2vTShTxUkNXp/XAAA2fgEAo33JwdnkyZY7qaD1
5smmAd5yG5J9EgyoSuMETvkMcVIBAMADQVgL3ubbxZWBFG6KnJ4tfCZKtbCZ
lhRva1WiMrgD
=7l9o
-----END PGP SIGNATURE-----


--------85b96f30f5bde74675da67de13a9344576703ae3d4a2a7bd7907b99f85b55051--

