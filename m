Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671020;
	b=dC1YlnU7IzNkrJnHwxAIrEtGAxlRn2qBZ9UvB8jJZ1FMxvaQG3Kj1BJhN+FBXuBPPtis
	 5jmNP+6d8s1Y0fKMptQXbb5IkW9Q+1tBpOBW5k4lJznrkS6VGXFk2ZTFhjEzMJTxSqy5L
	 f4PfgiQ23Y7D7Fk+/Lq6rvo/uARxqn23GE/8C0oiuDOhA5wvY0KaHDDoD251mxtnseGUR
	 NKBfEUMV9aFputIO+4CFjG54wIdr+iLgPlID3FaosO0z0UkyZPyfXQj/VL3pkhD0/vE7t
	 qNZJnUmyXGscjkpFHZcUjBTbWE4vdJYUzW96KI3JgoFGKT7hdsgT3M1y7EKI1f/CPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671020;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XvNtiyTxcLkj9jBNetST5/rWpYEEtw4uUHBK4ZFwt+I=;
	b=c9oyDPZ8cVJklltEHL8eVyLQrdiVp0b3MSyDnYS4LuReaI9OR+Sphyfuo1zoG6/jEUBK
	 0yS01kfSAas7uHypDp8pvvQq6KSsslr0yHvTOCiwKW2QWWRP9A9OIdzvZg30wXjhpoF3W
	 p4wBNlBmv4S5VzDFmbMaBmrX7ELjdy5vu6fH5gYtEiYgb5QPZbH92bAnuoeucw75TDcug
	 /ghuTDz5DiXJKlQ+LKDh5Q2dEvA9/VAziT3qZwY4dpYhQ4g16nxj57ssbVg2ouVYmMOWr
	 aD1o79ZqFiQo5/1C7yd7ZtqqhbO51GQqElEV9TTY6AwmYHY6Be07rVIIxoemKlROgug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwWx088M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A822606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 22:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwWx088M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3913A1F000DA;
	Wed, 30 Dec 2026 22:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671020;
	bh=XvNtiyTxcLkj9jBNetST5/rWpYEEtw4uUHBK4ZFwt+I=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=JwWx088MHJ3Mgd69cxXVJG6Cyj4jfAp5QC+lMz6A+DGbWaqMPgbIfO+mB7RhUTcxA
	 5iKkz/Ku0pqQFaht9Qd1utMVRjCaLsKJ3onmDgnSG5/tUfw6+/OZcWkRthRmj41asE
	 T1xyJ3tuKPYN/HR+H+owVfTSVR4oLWJ6JAJQvbmP0jOtrZcyVVOOLp5o2pbHQtsKtY
	 VGOmMSMhOABwJ5d71LEpV57b52zXh82TNaZZj3Flm90fZ8zQyN3AfGJqbOj2U+8Vuh
	 eaR4oXN8/VSgvQHjFJQA6TXe9nIfBM5YjQWKAYZ6KzsYnN2C/GelXK/jJLn+rb5dsx
	 ZoWgAUaZE6BBQ==
Date: Wed, 30 Dec 2026 23:50:16 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "brian m. carlson" <sandals@crustytoothpaste.net>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWJi0u0SP-6wVAz@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
 <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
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
	protocol="application/pgp-signature"; boundary="vu35zudefceb3pxs"
Content-Disposition: inline
In-Reply-To: <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>


--vu35zudefceb3pxs
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "brian m. carlson" <sandals@crustytoothpaste.net>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWJi0u0SP-6wVAz@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
 <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
MIME-Version: 1.0
In-Reply-To: <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>

Hi Brian,

> Date: 2026-12-30 22:35:07+0000
> From: "brian m. carlson" <sandals@crustytoothpaste.net>
>
> On 2026-12-30 at 17:25:51, Alejandro Colomar wrote:
> > What for?  Do you have a use for it?  Like, what do you do with that
> > date, apart from contemplating it?
>=20
> I want to know when the author wrote it, not when it got committed.
> Since I don't use blame in anger, but more to discover information about
> the commit message (or pull request, as appropriate) and possibly ask
> the author questions about the change.  If I can't find more information
> on my own, I'm interested in saying, "Hey, Pat, I saw that you wrote
> this change on December 3.  What context do you have about it so I can
> understand it better?"

If you already know the change, why would you use git-blame(1)?
You'd use git-show(1) on the change.

git-blame(1) is for finding the change, as part of a linear search; and
for conducting that linear search, you need the commit date.  If you're
very lucky, the linear search will take exactly one step, or will
involve exactly one line, and in those cases you don't care about the
commit date.

> Sometimes the date is useful to me because the change was written before
> I started on the project or at the company and the code is therefore
> extremely ancient and hasn't been touched in a long time.  That in
> itself provides me context in that if it hasn't been modified in 10
> years, it's likely nobody is using the code and I can delete it if I
> can't find other uses of it.  It's far more relevant to me to know when
> the author wrote the code because they found it useful to write and
> solve a problem rather than when it was committed.

Again, I understand this, but that would justify having the author date
available in git-show(1) and git-log(1), not in git-blame(1).  And in
those, either of us can use --pretty=3Dfuller to show the one we're
missing, so I'm not too worried about defaulting to either of them.


Have a lovely night!
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--vu35zudefceb3pxs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1iqgACgkQ64mZXMKQ
wql+PQ//a0V6MwnAAfqLdWb4Sy1tEGPjA2kmQgXrWVGXI81P7Kasqm0USgQluZm6
ZuqeNvRbCjF9GWzqwNYynyJN97IPxwJEHsSELEJ5AeKgIdX0M2ogrffVNIXVP7E5
sKbqcpkGHuizmhy2cRGzvNc9/ey47CFGCDNRPm3BoIqbqda734Ph3NPy22HaEcl3
Yv0m8hbnwD3wIT8Vy++siajnDmJsLnwCBZWTJ3cd51fN0dPgVdnUPVup/IBNv0fX
Hr4/LZojwaGnMXSZfsv9B7WLdqF5JoMXUsdO7FrNWbYYGqS3LMi4nvGAwxnLyvJb
tlkVS/J4a4WwbRs5YRqibnmKOlrec/ityr2U2SKaJw1DDeBKnrUnso1xDHJlnO75
H6Ojuam18rumGWREIiFdt6mPM/r5c9ufTyud12blcy/H61T0liWhuylcsu79niAJ
1zRtV+eQN+9L1JFVwn1+06Qet1cxOphOrGC5FzT60qFRZJzzw41cGm8X/tZgadb3
jJp61GFdxa5tbM5x0+oeHGjButWfozqhKxsy2fnyQAJBA8Um0zZ8DKidh8WSd0oz
LhmmUh9gDPpW7JimbChQs2LZZVW+zywp9i8l98r+fgGCH1O9ttI2UZHUQJdoWt3h
YhT1RkSwx1vHTtCsWMN1RgBJ/7zQMh4hhZPV/Xysj8feujZRnHc=
=dpYP
-----END PGP SIGNATURE-----

--vu35zudefceb3pxs--
