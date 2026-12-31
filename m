Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728271;
	b=sgqsobWW2Ka1gQkGWEVFvspgFAKxZBoIvRSpntaLIlQexq0i159lLsTIKMx6EmXMMNMz
	 TdIyjnH5n1SnjTLhXex82sMBRBtQ/jQ5bnFciqamvk+pIIbplE03GLKCJ+04JD/WRKCu2
	 IIYoBYZu9iBiy6XdfKPPaqbTy6rOeb6JdDzJYQ6X6vrbiaRnblIGilH3wIPO3bfyks+gt
	 hCIZ1ocCenCPTCJrEqQqFSqjcu73yI4DhKReFBC4C516xoZ6nRdv4QCZxKUX9a90mKJ1A
	 230q5xWMYoTJcDBwfBLcPt4EcqgNSxp7jfxLnAr2r/fYcjjbPLvj5il1AiCSfakoDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728271;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=MbPZmdK10jafDPodn+Z6u5kz6hrhQnDiikHHj5NKJPg=;
	b=OIbz71+EPk45wIRar06N8ySEWyzccqTYOkm4qZdT82aUy7WXmZOorL5Q3trNAamd0e0E
	 1ePJb9DK39AImT6Z+SPVftRESsMNidsvgQN1ixKB1uIp322vz/ED+Biu3lcMNPUIM5KcV
	 1bI+yyAh8rtTD/gw5lUFGqxBU1Grkokrma6PaR6KAGpn6dsaO/pdN2HCnwlm1jK6BcVcU
	 f1BKg66wy2uuREfuerASix8uAHOQ/2azQGGuNmcH2CQKgqehlbohR90xJgMvGAh3NRelq
	 Q5gJtGFIT16rkqUTjaq1un3DLrE/r1YwD5eukK8+fHIcwwJ+Y97zfv+3ofkW903xpXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=hmvBfoOQ;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69119606A683
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69119606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=hmvBfoOQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798728268;
	bh=Lq4UQboROLevwdd1iHOFK19shVsDsAoUE3vz7OWxjWk=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=hmvBfoOQanO6ZHR94GarZdt9jKAr19mXQUwHwRcxhvooQaqpD+g1kpxQoZv9GNnmX
	 tybMpjzr/pB7H8lN0yfZIsUQ96OD2SdTudQ7oa+e+TdZruGCykeMcJ39XDTfDjr7KW
	 yvYD1Vmkj9Q6eQeQsuadb6OIQLnxdVhHto/g69a8xxhrLD7WjyjXMw8TyRBFHFDlgi
	 C6PtOOdHDkzWQtV9IalomhVDVjcHZ6O0pQ+3vq6b7whMAoOcYMBGJAoOgqYX9y+FwU
	 0tRLuIl80s8EfEPOLRe7Qohv1oStLjZHjtWORIzH3pC5RdLQbpPtEwljO4o2OdCdo6
	 D8Y0YOf3kD7pGv/MbW+dJns0GKedDjraVVDCt7nx4FSULxnZMFuRshKprxgc/8oSuQ
	 oRStC61WowI99FG7fwrligCUoW3j4H9nFZmU68GVC32i6v5ShEljBoecknPByKHNd9
	 XAxzT85vRBLJQvpMBeDOkjfkC7g5QVsuQcLnKEYwKyW8o6oQIJF
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:7018:2c95:988e:91ed])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id DB13342AF3;
	Thu, 31 Dec 2026 14:44:28 +0000 (UTC)
Date: Thu, 31 Dec 2026 14:44:27 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Ben Knoble <ben.knoble@gmail.com>
Cc: brsp _editor <bardia.saeidpour@gmail.com>, git@vger.kernel.org
Subject: Re: [RFC] git log: an option to exclude commits by author?
Message-ID: <azZqSqcpUNnzDq4P@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Ben Knoble <ben.knoble@gmail.com>,
	brsp _editor <bardia.saeidpour@gmail.com>, git@vger.kernel.org
References: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
 <F1485E56-95B1-4951-9DED-9EE53449E285@gmail.com>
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
	protocol="application/pgp-signature"; boundary="SjVsrx3/1k3M6xFf"
Content-Disposition: inline
In-Reply-To: <F1485E56-95B1-4951-9DED-9EE53449E285@gmail.com>
User-Agent: Mutt/2.4.1 (2026-07-04)

--SjVsrx3/1k3M6xFf
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-31 at 14:27:51, Ben Knoble wrote:
> This kind of thing sounds useful, but I wonder where to draw the
> line on more options. (We=E2=80=99d probably want to teach it to rev-list=
, too.)
>=20
> Instead, I=E2=80=99ve been mulling on bring some of JJ=E2=80=99s revset f=
unctionality
> over to Git, which would allow these kinds of queries to be ad-hoc
> (but named if desired). I think that would be far more extensible.
>=20
> I won=E2=80=99t be able to implement it all, though, so I=E2=80=99m hopin=
g to (eventually)
> do a design doc, a minimal poc, and get some help? Right now I=E2=80=99m
> using S-expressions for syntax, partly to focus on the language and partly
> because, I think, a leading paren will be easy to distinguish from the
> current revision syntax. For example, you might write
>=20
>     git log '(not (author argo))'

Ooh, I'm very much in favour of this approach.  I like that a lot more
than adding more one-off options.  I also like S-expressions for this,
but of course I'm open to other ideas as well if others prefer something
different.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--SjVsrx3/1k3M6xFf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgms2akoJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZymw19PLB4gw4NRp0TMdZNYN+02aIVvAC8YBejZUSpaa
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAD5/AP9prBtldOMXe5A8fFEOBOM0ynBi
KVca7/mc/pkXmKpZ1QEAwvlVHgW5EyfGBl4z/YbIC+exAqw75iyHJLDJbHLErgA=
=Qzcz
-----END PGP SIGNATURE-----

--SjVsrx3/1k3M6xFf--
