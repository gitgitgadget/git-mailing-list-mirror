Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244739;
	b=EtO8RDass9jbzU+W13JBwg58OSbE+ga5HtShmd9r0tIOOVdlHdTB5G2VieeIYZH8dwvK
	 59PUHFSQTs3HbtYKst04ZKtfG+4BIIYHfVxCJvZd/hJUa6ljp/qBL7cPXjLaTjDvDT0KH
	 Z7xzDDZxvd/MN0lASf8sTm/eAmn6I4b6VMXIljnPTuR24d3ThPjgy5Dn/+vrjyW/lHwIx
	 IoPSHVKiWNsquprAYc9lG3oyd1j6c47rAUhosHOilumJeYpeTYaNHR0lrqfWYj7qygcRm
	 /abqmFW3dpGXRktCCEvQWo9JAjEenfRAEUtQnuCLMkjaVNeKIr681FgelWp3nA3NzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244739;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=OJ2bVUfe9p1WHwamszr85Ssc3EvPMbXNyPxjH3Tlks4=;
	b=qALgPkoa88koNayPpmAolCKftVb+P9tH/UTNFdNflMLIBSQSHjlOgvDXeELyafvi6JTY
	 zh9BmGlepcn9zM/bpOfoyTzX56OOTg0Ecz2sRIAO0gz9JrIPfrbUlgw8cpwXLZ0yfnFYL
	 snoX6sjtQ6RIKNd9BxBBSkx356/c8gTk00uKmmHdRnuUyg6bVDaTuLaceTwoQ4nDWpebB
	 YRCf4I3Gul7lnuqMkRhot7TYrXxWrL6hpwzxBq/z1Wh+q08F1ssyCHO3DT1YBx7IDFySE
	 ytBPJqrAMBfYQl0ZMIfIMg8KhRLfUL15x2Hf5WSiJWjN2enJk3QMkYxesjcOeL6kKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZffiDQ4m;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0478606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0478606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZffiDQ4m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797244736; x=1797503936;
	bh=OJ2bVUfe9p1WHwamszr85Ssc3EvPMbXNyPxjH3Tlks4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZffiDQ4meCD3EbXtb+ULIITUjauMIjIOJ3/YxMUTPnnfmtpsjWCwlZMTkyZVefzqI
	 OZr4jchWxB6k8Rwv9fPSjgRFAmNMGMaswLPEqcij1IRlm3mWg3WNNXpjXUksEsy4U8
	 cbfF+kKmx5iTvenpUt2mISM6oyxXEXpUvYIq9egQ5xdYJcvddoAd/Y+RkrUgyisjs3
	 iwq/hJZfSjWB8ySBxZ3SAfomQw6wiLyyxlptWAN/wxFukDGX15qzzgt4YTII0H5zcS
	 kQNIvlKsTfZ0rUJ5zjgSK+wcnjh1rbuW7SIhHD7R8sWM2EuG08/XERpWIla7Kz7+FF
	 KUJtocejbJoJA==
Date: Mon, 14 Dec 2026 10:38:53 +0000
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: git@vger.kernel.org, Kristofer Karlsson <krka@spotify.com>, Harald Nordgren <haraldnordgren@gmail.com>, Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PREVIEW v5 0/3] tree-walk: preserve large entry path lengths
Message-ID: <jaIsrKsVJttFLgyxcesa2CUdTaW4gccDZM7LcqNWA0BA9ivF7r3CIAPBwKB8WToHJVXLkmMW6ymZBHxhXtOKjVPI3-XwGT9Ft4E9IQDe0BA=@protonmail.com>
In-Reply-To: <pull.2514.v5.git.git.1797243252.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com> <pull.2514.v5.git.git.1797243252.gitgitgadget@gmail.com>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: cedd07f40fd19c16be6f168725e4db2ada3b468a
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------ebb8a6481291b9573f5a7a3f4d92acb59851bbc2617d4ef8d355f7674fd40c6e"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------ebb8a6481291b9573f5a7a3f4d92acb59851bbc2617d4ef8d355f7674fd40c6e
Content-Type: multipart/mixed;boundary=---------------------f38316a4befb79e6a917641e1de49a67

-----------------------f38316a4befb79e6a917641e1de49a67
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

> Overall, this v4 looks good and directly addresses the t1600.13-15
> failure under --long.

Hi Junio,

Since `aa/tree-walk-pathlen` is already in `next`, I sent the remaining
minor cleanups (widening `name_base_len` in `builtin/grep.c`, adding the
negative `fsck.largePathname` test in t1450, and clarifying the
`NAME_MAX` wording in gitdatamodel(7)) as a separate 3-patch follow-up
series on top of `aa/tree-walk-pathlen`:

  https://lore.kernel.org/git/pull.2523.git.git.1797244412.gitgitgadget@gm=
ail.com

Thanks,
Alessio
-----------------------f38316a4befb79e6a917641e1de49a67--

--------ebb8a6481291b9573f5a7a3f4d92acb59851bbc2617d4ef8d355f7674fd40c6e
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0Fgmsfxy0JEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmfhxJHT23LNmXCANafrOkMq5r/snNB/o34ZoOOq
hsnc9hYhBFac0FsKMyEPbw2vTShTxUkNXp/XAABuZgEA9Yw9rAF8WC+GCHhB
mVLo0oILWx41Bc2PZeuo/W/NTbYA/iFqWP5kbl6yapppSb28s9R+FjnluEra
bryHD6WI+8wB
=PYJg
-----END PGP SIGNATURE-----


--------ebb8a6481291b9573f5a7a3f4d92acb59851bbc2617d4ef8d355f7674fd40c6e--

