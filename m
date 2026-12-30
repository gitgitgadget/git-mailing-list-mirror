Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651554;
	b=PtCLZPzCXVff6cjFTQsV5w02rUihB/TJlK/viuiSHwpvbxN5nmXkvHkrZx6aZScDKwUX
	 s/fshpK9l0H68ukQq4BbZIIlrSXxnCVOSe6hZj5cEEQAR0TPzP5NEKMysOrpqapBNKTdm
	 xEPqG5kcHmqqGM0fZ8grxNoeGXv1K12L99deMktpPC9H5fRm7I974jBispRNqAvLMEd7x
	 xbOXuC6uk2lTxoCrTRRA5qK5P0Qz9c20I0M+wpSfgotBnCXF0FhaGf8EIYiQAnR43KXJ5
	 BNRYXcSfPxnaKN8wtCugGX7Jcm6qI/cpDsDtEJHEqoSwqGuEATY95WxJjDLqk/kBMbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651554;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lJwkw+c2tLZJLjxK5yqLwIluTZ+l6CuqOI6TpZ+dViE=;
	b=ArvvskqjsQ55n9jWAJFxrCWRt1vwyxlhAx30IV6xA/I4tXDPFce0aB22hvCLCf8fx07A
	 x77vP0/hlQh3kjGWqWsjjzMCLiKb3PVmKBgRPtsGYPJmMN47I6h6xIKXjS2VlE7i6M26N
	 ufS1Gj878upKgpStkA0dHZFCEYyMDqUrFzHgCWJw0hUoQ4PMLEoddh8HQbfBt+TC6EOEo
	 RBa/PNlzz/X0Mkft1wTH2bR/EUZ7fgHELVPZeyZ2YojBZ4sPSlDx+v0Vg6nPtWdahBj0i
	 731JWXh0al142XijuIZ8LEfnizLwYm4YeidNXxYw1/wb0m6uqeugfUwbNd5EbDjTuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wh/P2cak";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D0E606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh/P2cak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4301F000C2;
	Wed, 30 Dec 2026 17:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651554;
	bh=lJwkw+c2tLZJLjxK5yqLwIluTZ+l6CuqOI6TpZ+dViE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wh/P2cakbOr3nWIRpJtiJyGQwAuUHRLaNVzvJpEwkQUBN6yRLSrG29MPLI2zDWjMU
	 1Q0+Wo4UdTzzJx7O8Ea8MoWB0ezCdMFdr4oKnuWHRXOEN2t+Emae3HoXIP/oR6nHsA
	 050q61lcnQwo/DdONQKnwsX0tQyeoQRkYZB2hpO9WnDieHRLqQWbKvPHG3CVTE2oqO
	 wz0a8EiWq7B9r9s05HkpKQ/DpKKluZvBiPB7GvacN0JkgNVCTmSliC7k08qJ8w1GzW
	 6w4bIOPPIzk9dh++1+oHYmkrDFrC/3y5zURkml4STKSjunqo9Rfh5PcLfFi9R3GtJ9
	 qwFLYYNSxGpAg==
Date: Wed, 30 Dec 2026 18:25:51 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azU8K8gMVbzkw8bi@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="phuhadtyqdogcfka"
Content-Disposition: inline
In-Reply-To: <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>


--phuhadtyqdogcfka
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azU8K8gMVbzkw8bi@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>

Hi Ben,

> Date: 2026-12-30 11:51:01-0500
> From: "D. Ben Knoble" <ben.knoble@gmail.com>
>
> On Mon, Dec 28, 2026 at 8:46=E2=80=AFAM Alejandro Colomar <alx+git@kernel=
=2Eorg> wrote:
> >
> > Hi!
> >
> > git-blame(1) shows the author date of a commit.  That is confusing, as
> > that date does not necessarily correlate to the order in which the
> > commits have been applied.
> >
> > Let's say we have the following blame:
> >
> >         $ git blame HEAD -- foo.h | grep FOO;
> >         93c6 (Pietro    2020-07-01 11:41:05 +0200 55) #define FOO_FOO (=
1 << 0)
> >         883f (Richard   2022-03-14 15:48:29 +0000 56) #define FOO_BAR (=
1 << 1)
> >         2cdc (Alejandro 2023-12-10 22:29:35 +0100 57) #define FOO_BAZ (=
1 << 2)
> >
> > The usual thing to do would be to git-show(1) the most recent of those
> > commits, and if it's not interesting, git-blame(1) the changes before
> > that commit.  In this case, the most recent commit is 2cdc.  However, it
> > could be that 883f would have a commit date that is more recent than
> > 2cdc, differing from the author date.
> >
> > So, we'd normally do:
> >
> >         $ git show 2cdc;
> >         $ git blame 2cdc^ -- foo.h | grep FOO;
> >
> > But it could be that by doing that we'd skip over 883f, as it might have
> > been applied more recently than 2cdc, contrary to what we'd expect.
>=20
> If you really care about walking the commit graph, wouldn't you prefer to=
 use
>=20
>     git log -S FOO -- foo.h
>     git log -G FOO -- foo.h
>=20
> instead?

No; git-blame(1) is=20
>=20
> git-blame(1) is documented as showing "what revision and author last
> modified each line"

Indeed.  But when we have a block of code with a bug, we are not
necessarily interested in the last modification to a specific line of
code, but in the last modification of the entire block, so we look at
the git-blame(1) of the block, and decide which is the last modification
of the block.  And the commit date is key in finding the last
modification of that block (unless you're in a repository so convoluted
that commit dates are meaningless; but in that case you probably are
aware of that and know how to proceed).

And when the last modification of the block is unrelated to the bug
you're investigating, you'll want to check the *second-last*
modification to that block of code.  And the way to find out the second-
last modification to a block of code is to find the last modification of
that block of code at 'last^', which is exactly what I showed above.

Walking the log as you proposed is a very inefficient way of trying to
do this.

> ---the author date is therefore the relevant date
> for that purpose.

What for?  Do you have a use for it?  Like, what do you do with that
date, apart from contemplating it?

> (Admittedly when walking blame by hand using vim-fugitive, I sometimes
> use the dates as a proxy for order, too=E2=80=A6 but I'm usually tracking
> chunks of code by diff, and the first blame is the only time I look at
> the dates in that case.)

I've often had to look back the Nth-last modification to a block of
code, where N has grown to 10 or 20 in some cases.  I find this
essential to tracking git history.


Have a lovely night!
Alex

>=20
> --=20
> D. Ben Knoble

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--phuhadtyqdogcfka
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1PpkACgkQ64mZXMKQ
wqlknhAAs6WI8oc58nZEOVEufk39KIiKDZ2twjXDElXsIQJLMcho9NhZiZ0DJg+r
15Vwf9HpM8v+dC4Y/c9ur/1q0DRT66S3sfwb4kXdnLW0VUa3kL4+5RrR0KwikDbt
vyMKqhsuhqwXuAOJCWdqSRK4V4n/JRjqVO4jUNUr7mqurLXmm1K28yhVGTCr9yDt
BGKtuMq0ckI4n1+DNbqIh6ExV1vmTx8474XHOspXU8adxvckrLLf8qQRgMWsbZql
EfQIyt/ZBJ/R10zOUlFpHVtfLildMIo+b3+Etto3L3tf9p6AtJ8V08UccnBU38nB
aEyA1+/jQLqleZtQkAxj0/wP0tEkfeesRDAKInWVGyiZUj+ZUuFmjH2yty0uzIHH
1rI6sJeuXpUMgYVzQGhY+MY+6s7KvqIN5R1f01ItFNFuY6Nxa0uFsXOjUY/8B5Jb
gDGHI0FCYcveSKcBcDjwIzYPNrTavMHG17A6E3gdCZRPDzmdKmRdg+MIiQUj99AL
F7L1Qzt1P9FAFSF7Xnoy6Fcmmg5hS3pEc/eMUdBk1WkD8xjzEOhko3D8g8t3Tr68
P642di0GyRJpR4wH0NRvyljUgAJkCMFohjpuuwz3YLFSE4lutm+QQ6R/KJGWBkid
KtLV9flRNTIvSyTWyMuRAZODXTbgrw6atkT/iVfMlle75zW7zSE=
=A9Us
-----END PGP SIGNATURE-----

--phuhadtyqdogcfka--
