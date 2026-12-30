Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640210;
	b=OeBhNlRgqLc2xfqTkWxXbofoV/2lAEUFs0OSEt8S0JAAhQX8TBdKLcNjD+WVTV1EcUbs
	 aRAA1ZsC4PBv8rhYDKA55sk/0BMcXYj7TitqEqE74XLSa5PRwIODL0tUKX9ZPxlFKScM1
	 YV+aYb8CmGJibHDt1CyibrP9R8xp5cdjnLL1KrLB1EQCqzK/rI5NOUkHBk2qu/R7M84Qt
	 UbFGBhNcAz81y0QNpHzGxvTkxEgMwSihh1hKdv7LIqUuM0TpNqgMt0/n9xxNbe+6DkTQm
	 GUjaDv6lA4WmZfI5hoxhovf39QIlSvg8gqvLdEBkHz6kU8UMsJe0tUQBH0VIMgeraNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sOlADt1Idb1NVW1nQYo7h6MZz1rwlgi5M/ADcUDlIpo=;
	b=P7aatYoW7vDPz5Kn8JHYMupcLV9j16LNCpePmGZr7fDMDXTr7+RH4RBkiU7sUhIZ214o
	 qO4NCPcHlj3vWa796ueJDcaWX69BP/L7hpKDJ8C4GMf2Junqwqueq4CtIe/PykCjBJGXl
	 5w+TU1twWPPS1M4v1TKfFtfyF2GJwmdFygNvQMpMzX/7hViNGUJajCRYqhLUqVqyfRkMn
	 ht/lIVhwY8PeFy04FsNu85oqEV1ytdtildwPH9Q3Agv+dSXYUTwfcXon7sG5kxMgAFRKT
	 t1pSI8dbdYKUtpjvXZ087jGKPEvb6hyScu68NPlh6m2MFIFjmtC+QPgmVG16jxBkW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku2rF8DY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72EA606A335
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 14:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku2rF8DY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825071F000D9;
	Wed, 30 Dec 2026 14:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640210;
	bh=sOlADt1Idb1NVW1nQYo7h6MZz1rwlgi5M/ADcUDlIpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ku2rF8DYucB8OcB8WHEU3pcWbhx1XZFPmzajY/a8B2OjDe/xngRk7JkDroB/4U/0Z
	 ripGD5bJBMbC63MKjTke271CZ6hOLEK8owxQVIZl2ZUqe+X+gttYErIOct0oxteKk2
	 ERflco/Y29V93vmp7hl/+R0SXeInXcDIrVi5rjIkXDv+EMp+dbOmrejEpENzqSGRyB
	 wAZzV9qVMJ6l3Exakmb2WlCtqHNGSOhOEftSbm61RfOY9nYCkhibQLNe/lqDPEGJwi
	 n3ppv/CB3wn3bYW9iGuYufndFPyuBfbFQBD0BALICob0vdymA259VTH6Ise3JbxDkY
	 IgLBu72EguCZA==
Date: Wed, 30 Dec 2026 15:16:47 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azURRv5WWu6h6FYP@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan>
 <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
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
	protocol="application/pgp-signature"; boundary="i7agrg7e7xvn3sha"
Content-Disposition: inline
In-Reply-To: <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>


--i7agrg7e7xvn3sha
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azURRv5WWu6h6FYP@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan>
 <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
MIME-Version: 1.0
In-Reply-To: <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>

Hi Omri,

> Date: 2026-12-30 10:02:38+0100
> From: Omri Sarig <omri.sarig13@gmail.com>
>
[...]
>=20
> As Oswald wrote, it seems that we are replicating the same discussion tha=
t was
> done on
> https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79=
RCNzgg@mail.gmail.com/T/#u
>=20
> To me, it seems that different developers (and workflows) have different
> preferences regarding the date, and this is what causes the different
> preferences here.
>=20
> In workflow that consider the author-date as the "relevant metadata", it =
makes
> perfect sense to always print this one, and I believe this is why both `g=
it
> log --pretty=3Dreference`, and `git blame` are showing it.

What workflow makes the author date relevant at all in git-blame(1)?

git-blame(1) is a very specific tool for working on applied patches, and
not on mailing list patches.  I work with patches on mailing lists, and
still find the author date irrelevant, and very especially in
git-blame(1).  git-blame(1) is meant to work the commit graph linearly,
and for that we need a commit order, which is represented by the commit
date.

Please clarify: what is the use of the author date in the git-blame(1)
output, in any workflow you can imagine?


Have a lovely day!
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--i7agrg7e7xvn3sha
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1EkkACgkQ64mZXMKQ
wqkcOBAAosVUbaMfqh+BjjPSHWJ3PR3nZSQz3I442EnbhbZqAABpGTa8ql3pdwoV
loqw6UECNJ1NV7M9vGNCgHf/SN685cFxmltQC+nX+I2UtWa7pL5uF4/RswqzsMjg
3vq5I+R7PV4XBhteAVX/vtGwrjOl8GMmbBdJyWm37P1wPvTNhPQ6RyUB47N2g14Y
DPtfEummizh6Fo3Yaxq2FRAqjlRu17Rh98BqSB3k1OZhk1RJ4m2OyxsNeSTPeG3u
col4Gv2aOds7Jluadm8bbGHtsZDgf1F6o3gorMHPvZ9IW2nfPgVRxD4lUdmO1cDi
eqFTBU6gDGHW1wj7+QMDHFcYsJbnaFEQ8ujeLrV0UBNZHwcPJdz8l6W63NBTwD9f
SADr1xzTJTnrPfzxQG/V8xUJ/vOExWD4FQ3niscWRVd2dL3Xw4299YP3dxL3s5iv
XQA0rdUZRejZdRTDesudPHY5DJeUBQ1LmDCl/4lXzTGMW0BmFuqaSAY4eqaegzJJ
7oz+BvHInMvisYsthrLYKGNP3HMZ8r+7gLrloiabp9KzFgfkEJoa4vXRl349M/BC
5zJ+nOFp5uN82HuX7ybPEoZrpnp7UdgHfxTU1uUizfFWlN90jmS0g2eDJhLDoI2U
U8ah9Wf9jw9+gqZxf0rsy/rqclep4v6chztOscOKrTL6QEgh+wc=
=uq7N
-----END PGP SIGNATURE-----

--i7agrg7e7xvn3sha--
