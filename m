Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465602;
	b=kX+bIvZlhDY3WTbqsu98BQ2bOyj2AkhVQH0uk2zwJhJKH0avvdZ17IYHm4Y8grlHV2G3
	 H+Amyv2knKEkQY5wk4d6nG1Cox2enwzbjmzD7bxMZYm6AFlJJRIugy14zorykg25Q5Hxb
	 B6nci0dE55MvnNqhSRZMZR5eCQEhPnSrk5X5JDJ5+pQGVZseAiGWeiOH9qSfs2pxArxOd
	 IVVoUqD+mfnH1dM5YZ3SYHXTciNCCHrl+7SckxY7T45SGR5XXb67ZP9HqIcg0NsvDLKfY
	 eJIJp8DQWTxImEnsQHAjzOO3KZ45cO9dc+UiSd1Ip37O+1h7amwaocEwSujbXCL1z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465602;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=gsXqLLzt3C3PQtUEH994C4iyi4zVRiiCprvuGDRn8Vc=;
	b=IDn237tHzJ7COLxmPvnuVXmTjUq6gWMLXk+gJL1UhQ8qztPsrJc0UMTQ8lmktcX1BpNA
	 xhjJc3UX4XBlHgJ7/Ib1CSxPAH1EnYThTbmLLAvkw2jDd6BjaG26uMVr3Xr5k9Y+vHbl4
	 MDnhIwWopg2EM6eAvJWqygaoTL3lQ6Kd48W2M+4rrD+s1lR/xZlxeP7gf5uhUdBUuNBJ/
	 b6Pa0JD2OjsuYLxbkWqTWBmSBLkci5wlGtRRvOtVRbpSriQ1SXioekqaVmHOayZeSo1De
	 zAoNynSdilYjcbXfxE5BDxPKUSEWSjeQ9PcMAXueTGSfRXdUXSUAZ3j5p80RFGdgEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whs19Gd6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95061606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 13:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whs19Gd6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87151F000D9
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 13:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465602;
	bh=gsXqLLzt3C3PQtUEH994C4iyi4zVRiiCprvuGDRn8Vc=;
	h=Date:From:To:Subject;
	b=Whs19Gd6FjxGLAnPEms2d1bz/fiX8ujpc+ajgeAFEPGTWhGrZUhoXT25/yGkwipSK
	 ObhX8UMROvXTBoEavHUngokdhFXV9klkS4w20fjfvRvCsvTNTf+dsPGECE17ixIa1Y
	 Yid3ArHcnFHr6BgN7RwYuYOLJ8IgTJ4IAtq/YtG5gmQxzQJmDErrxwPvDoUfzWZWtm
	 ODsn/mDk2vSxEqgKRpyFQVxMZXqm/NHMssyF/Rp1gSiX3k7MsDGkYS2JRNLctoZLif
	 Xs5fp9/gpdk9lDBVnpTOORXydT0qmagq9/vPWJUqOVnooQsCXzwAAC2tziHTDKrS+w
	 zLaYthMRM5hkg==
Date: Mon, 28 Dec 2026 14:46:38 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: git@vger.kernel.org
Subject: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJknePGPM0Bpn3s@devuan>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2s3ueubdh6wzzmbr"
Content-Disposition: inline


--2s3ueubdh6wzzmbr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: git@vger.kernel.org
Subject: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJknePGPM0Bpn3s@devuan>
MIME-Version: 1.0

Hi!

git-blame(1) shows the author date of a commit.  That is confusing, as
that date does not necessarily correlate to the order in which the
commits have been applied.

Let's say we have the following blame:

	$ git blame HEAD -- foo.h | grep FOO;
	93c6 (Pietro    2020-07-01 11:41:05 +0200 55) #define FOO_FOO (1 << 0)
	883f (Richard   2022-03-14 15:48:29 +0000 56) #define FOO_BAR (1 << 1)
	2cdc (Alejandro 2023-12-10 22:29:35 +0100 57) #define FOO_BAZ (1 << 2)

The usual thing to do would be to git-show(1) the most recent of those
commits, and if it's not interesting, git-blame(1) the changes before
that commit.  In this case, the most recent commit is 2cdc.  However, it
could be that 883f would have a commit date that is more recent than
2cdc, differing from the author date.

So, we'd normally do:

	$ git show 2cdc;
	$ git blame 2cdc^ -- foo.h | grep FOO;

But it could be that by doing that we'd skip over 883f, as it might have
been applied more recently than 2cdc, contrary to what we'd expect.

git-blame(1) should be showing the commit date, as that's the relevant
date when walking the chain of commits.


Have a lovely day!
Alex


--=20
<https://www.alejandro-colomar.es>

--2s3ueubdh6wzzmbr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsyaDgACgkQ64mZXMKQ
wqnISxAAnEk3udPnIqRp6eCyyKPEy8Cek2KKTEqbUvF8hbqHxmqN6CX+Z1RX8YsG
Ng1K8LpqHFEYv7BXJDe+t8Cjl3a7XrS46PortG3ng035e/gXANEKHCwgySB1OMDL
MCUJNGjKXU6rRJq9VKGr5A+eqnVJ2I8wAjfU8t4BmmtY9U5kpGwNJsgtgDzc4ko6
WKNDTQkvCUvA7lBqQlTXfngqvFI7wh6r1AEu0SmVcyDeHi36w0ZfwxVoG/DCGeJu
E2jm/9+t+ATLCUaVob1+2hWe+/fEuFs5fIM9/GPmGReRrCDDvftvd5cpSh5Q1lri
ERGlXVnEWTegmoBe7KSpOttlBYk1+JUaVe8ptmiiLg1NQI9ieypu8EN8r5IQY+/D
DXmNCsXRDd/XCYroD4gtjpVbUj6EAzhoSv+HLwdnOgXMc27QFVLWNxeJ1gmAK1EU
Q8HYf63PcP9/5fxdvAWYFyJYS2CHkl2mb5CI9kc2aKFNdZO84JobWxQ+yusNp7ZV
z/xaTmiT2NoJ5TPb63aCNFFLz7CNgw5CFOaNKci948MuYJYgd/7t8irSjDRKLLX4
9LH41w1NNbHQjbprmIUdfSQs18NNpDn+3sGLDxW56vyWzGAmfULPpLGQi0A23PyI
TlIbbxtjw2qEQVnYUGdImDFGplNfGlKyOMxNaUWMxjsK6qBQU/w=
=A8XK
-----END PGP SIGNATURE-----

--2s3ueubdh6wzzmbr--
