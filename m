Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470023;
	b=AdIUensWxihGGAxlLfwgURznuiDggdTWJ6ahXNg7UfGh1tOsLUgEAx/KLpXLmJeqWOD2
	 m5ffXOSfhDP88p8whUHajKCkkt+y8hHTf7LKKGZ8CT1qyMC1GLoWp5QKFLL2IeXsUMdoT
	 OFJhadX0WrMvtJoDFTcmcIECn7/aLEJ7VAa+EOnsm1/0z6bBD8Npj9yahFJ4xTekPn8lE
	 wfiXIW6OmcxqMHSmlxj05f/S2grQFlnuq62Pq2+evY9U7D1ioIx6faNoLZZH3Mt8XZemi
	 4ib3Po8CzkRb437pggOKIxO4ZMDjDDTxv2eyXCEtLzOZJDFLUzHim7qT14EnKZW78UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470023;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bytl8UIand+7mFuRrlj9go8FiUwl3YrkxiUGEeBkI24=;
	b=yYwxOwUuXeJMCREn4mvf4fMU065hRC8p8gq3tpIG/5Txn/eB0wMF4Lpu9GYRM+ehACOP
	 A9UlNIXgONzWQh5fNX404M1lFbSx16ueY3CtSgwD/hj8XxRYUxnHHYv8wStwKSV1cBc+V
	 VydjpatTzJRUc2nO2XGpU+cUd56w3TknSZpjhgf+kjm4teAIcH6h18wGuUlPVZRRDcGSa
	 LnJnSrFbC2QPS/4CO1+GuQejzDHYVRIyYtU/9dWhanVnKy1IM1qBuXzZQ4zjO0CN6jDeN
	 5FtCt2v1cUFC7JBVZ/ABILCBZ6t0vyBWMYNrbG+qf7IP4Lx9RQaBuKtY7n1K48lWT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVeeFFdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BAF606A686
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 15:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVeeFFdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E750A1F000D9;
	Mon, 28 Dec 2026 15:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470022;
	bh=Bytl8UIand+7mFuRrlj9go8FiUwl3YrkxiUGEeBkI24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oVeeFFdciID5o/zRL0FupJp8DSBfZBukYKQqgL0Qh5UtYhhD0EKi/rG3ZztWrr26/
	 om7fUvhtRsBc2rnkYSHlrvZuCRUi1UfO9Pm3fQtNYVXmURMuZH8BTP6fK6VZSwoDAp
	 mhqEZoY61jTou4FQHZci5HpFi6wzt4gPtepTqbqiOOFlcFvxfcwoi/IBK0+JYgnApw
	 GWfrxLoCD5eGg4m6FVklL7bA8mf4nhsYKGXZKt0Th6qbwJGVDz+CKaQX1WSJdVke/A
	 8LHSMZZfLncdpEeUWrsVtVxCYaSiTNzXd+fh3UM5krrce5RErt4P04qx/s8Yyg1I1y
	 QxtSKzeqz3e1w==
Date: Mon, 28 Dec 2026 16:00:18 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: Michal =?utf-8?B?U3VjaMOhbmVr?= <msuchanek@suse.de>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJ3cRroBReeHHWb@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJ1jp4dd6lsDrkZ@kunlun.suse.cz>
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
	protocol="application/pgp-signature"; boundary="cvizlxbfli5t4ep7"
Content-Disposition: inline
In-Reply-To: <azJ1jp4dd6lsDrkZ@kunlun.suse.cz>


--cvizlxbfli5t4ep7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: Michal =?utf-8?B?U3VjaMOhbmVr?= <msuchanek@suse.de>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJ3cRroBReeHHWb@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJ1jp4dd6lsDrkZ@kunlun.suse.cz>
MIME-Version: 1.0
In-Reply-To: <azJ1jp4dd6lsDrkZ@kunlun.suse.cz>

Hi Michal,

> Date: 2026-12-28 15:43:26+0100
> From: Michal Such=C3=A1nek <msuchanek@suse.de>
>
> On Mon, Dec 28, 2026 at 03:17:30PM +0100, Oswald Buddenhagen wrote:
> > On Mon, Dec 28, 2026 at 02:46:38PM +0100, Alejandro Colomar wrote:
> > > git-blame(1) should be showing the commit date, as that's the relevant
> > > date when walking the chain of commits.
> > >=20
> > i would generalize that, and therefore link back to https://lore.kernel=
=2Eorg/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.c=
om/T/#u
> > (yes, again).
>=20
> I think you do not want the dates but the commit order here. Dates are
> just some metadata that can be filled in arbirtarily. Yes, in most
> workflows it is advised to use a date sometime between when the change
> was authored and when it landed in the git tree but that's only advisory.

Commit dates are the commit order in a branch without merges.  That is,
it is monotonically increasing (technically, two commits could have the
same exact commit date, and thus not represent the order, but that is
unlikely, and it would be obvious, so it'd be easy to check both).

>=20
> And there is no well-defined commit order either in repositories that
> have merges. If you use rebase workflow to have no merge commits then at
> least the order of the commits is well-defined, and you could have that
> shown to see the order you wanted.

The commit date is indeed the commit order for such repositories; we
don't need to invent a new field that represents the same exact
information in a different format.

And for repositories with merge commits, the commit date still
represents very useful information.  Even though it doesn't guarantee
a commit order (as you said, order is not well-defined there), the user
may know that some subsets of the repository have a well-defined order,
and use that information.

What we know is that the author date is completely irrelevant in
git-blame(1), and not too useful in git-log(1).


Have a lovely day!
Alex

>=20
> Thanks
>=20
> Michal

--=20
<https://www.alejandro-colomar.es>

--cvizlxbfli5t4ep7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsyeXwACgkQ64mZXMKQ
wqlathAAmeHg9dDgbbG/Uw9ANLejLrcc8VkEIlc5KI78fo2dPuIRHt50ujV3Gqnc
4yf8BAmtEB5myrW8gaX8P+MtWLY363+TKXPVHr+jZ99IUJXfBS1g03+dS02wFQ2Z
0HoCY1AbVJsrGXaFsr5sTfMrl0WzctwFTj+BvLeLiJnh6HHjDA8v49ZCBtNi2Zqw
vprT1OC40xDO0NqfBOm9P4mkRGKjyfu8Xagnc5Wj8RpL8VPCLJaxSsfmKGz/3VWy
u5GkboQPyGTTCUt8gho0ZABS8CnWLGBJQIqWdoGlitrfq6DoTv59hRaX5xoyz9b0
BZxRxHBEMn9igcyZ3A93abkFavSPJiuPDsgmdhGy4BBbBiDdtlGmL8uvxRevkAg4
3nZBOQYyd65axromM5fF5jN2nodA/KVDVedRNmZovGvHq7bt+L86xODtGEll3uq9
BB/y6BHHnBpTauQrSubcxzaIZDqRwZp4zvAmv8oOXwbr6Hn4MiCb6PcLBNg0YUyr
VEcvPwT55k/VM3h/999VbM0B4jtB2HzqNWiUp26PkJ+f2+EGtUkpDM/2qHnSF+Nr
xygo4nWXagZDRJ71PraYEZz5cK5Z5mau2ZjJEeGLcDnObisNdfddiXoDdnWqlkPh
pCDvcmNDzFQQH84yjglxqeHnNQlqy4MfcAZnZM7wf6QyjlZDCvE=
=OPPe
-----END PGP SIGNATURE-----

--cvizlxbfli5t4ep7--
