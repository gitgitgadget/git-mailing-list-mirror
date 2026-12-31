Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675806;
	b=1z1Am+b+rvy+ADjhq7Ffvlwe7chBiHlY9XphI8x4Wh1Cklhgf8+oZAHd2vcLCmSoG5cg
	 ceHOp2EG00PrtuVnIUAMhaKrzgEq8wV7NIRM205ybJUkM+xQF//2aCDo75GGoaJP4Jo07
	 Ho2b976wSIzlytj2zMMtdjELzqXhK3hGUcS0/axm3mQ0a7k2liEQeFcKn3KKzyJUDQpig
	 Ew+Ut1LoSSJvJHznaoXiWbKGmpL5H0cPTeXk1xs53KOeZBtnsIgy+Rfa09PgSRr8xJPtU
	 Csp3QvhfLAuMRui1bPy2D9Z2LTAYySxlcgnF4PrWwW71qZC+V+zhYYWE2Jsxhs0CqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675806;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uU0jbW+xjMLJtG1RxRsLsLasmv9yGeStPRJf8xBENGg=;
	b=FslP1+if4Rzj8Uz/Ats4uonRNX4iph6dFEkVlrW5uMabzUAsX8lkJS/E5xm5LkgXgEcM
	 b8Xhnu8KhVnEglNYanPG6jhqrs+pPZO6ETQIAr9izPGDgMNFeNp5eetTtjkwR6UvT2GJN
	 JI+5P42OmK3MH0s3NhMpIzwmRnzKb9HUyBPbOwZesCdghj2ne4S2BH6C9pT2/Noj+6uRV
	 1OKo7V+Nb3EDCA7ni6KMfz3KxF6+A4CgxYMqwpilialTxia0ew+uSZen8xQKK8+xKC9X3
	 ldqj1WhIxptmJX5+o1+dkRoiJYA7lM/L50Y3unE1crcNBwaNrq7OidShdluqTa6LGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di7767am;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC77606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 00:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di7767am
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB441F000DA;
	Thu, 31 Dec 2026 00:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675805;
	bh=uU0jbW+xjMLJtG1RxRsLsLasmv9yGeStPRJf8xBENGg=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=di7767amATiACrQXxznGNaK2E3/r4t60GEVb3Yv1qCqfn3LxB8nPynIhcD2Fg4YdU
	 7QAfNLO1AFhi3ljmUplgWrWVLSsjDuVivISeRTETez9TftOU6GvhhtqH9qkdcQcC8h
	 nMmW4A6fPuD5vRQCajQHpq3zdpK5MFATJiZPTCc7LiWrlPeiSjOxzctZjozFwndm0e
	 4EQqDATpaigtbbxlkYk5JGcZlIdMgbqaFdWIEBfrwgxbYZWQaTVMCatQlhFzv+DvCM
	 Uizk3q39upqX5WlamLdn1d9aEuZSRmvjWqTapYcBRycGnugz8WhiPh5OszCDQ/hNMO
	 Um6n8d65IHu1g==
Date: Thu, 31 Dec 2026 01:10:02 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "brian m. carlson" <sandals@crustytoothpaste.net>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWantPtRCFKdejc@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
 <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
 <azWJi0u0SP-6wVAz@devuan>
 <azWOCu8obrUC_QdZ@fruit.crustytoothpaste.net>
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
	protocol="application/pgp-signature"; boundary="wqq23jzk3a27ufr2"
Content-Disposition: inline
In-Reply-To: <azWOCu8obrUC_QdZ@fruit.crustytoothpaste.net>


--wqq23jzk3a27ufr2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "brian m. carlson" <sandals@crustytoothpaste.net>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWantPtRCFKdejc@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
 <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
 <azWJi0u0SP-6wVAz@devuan>
 <azWOCu8obrUC_QdZ@fruit.crustytoothpaste.net>
MIME-Version: 1.0
In-Reply-To: <azWOCu8obrUC_QdZ@fruit.crustytoothpaste.net>

> Date: 2026-12-30 23:04:43+0000
> From: "brian m. carlson" <sandals@crustytoothpaste.net>
>
> On 2026-12-30 at 22:50:16, Alejandro Colomar wrote:
> > Hi Brian,
>=20
> Hey,

Hi Brian,

> > > Date: 2026-12-30 22:35:07+0000
> > > From: "brian m. carlson" <sandals@crustytoothpaste.net>
> > > I want to know when the author wrote it, not when it got committed.
> > > Since I don't use blame in anger, but more to discover information ab=
out
> > > the commit message (or pull request, as appropriate) and possibly ask
> > > the author questions about the change.  If I can't find more informat=
ion
> > > on my own, I'm interested in saying, "Hey, Pat, I saw that you wrote
> > > this change on December 3.  What context do you have about it so I can
> > > understand it better?"
> >=20
> > If you already know the change, why would you use git-blame(1)?
> > You'd use git-show(1) on the change.
> >=20
> > git-blame(1) is for finding the change, as part of a linear search; and
> > for conducting that linear search, you need the commit date.  If you're
> > very lucky, the linear search will take exactly one step, or will
> > involve exactly one line, and in those cases you don't care about the
> > commit date.
>=20
> When I know what piece of code is broken or is having undesired
> behaviour, I want to use vim-fugitive to walk back through the history
> of the code to find the version that introduced the problem.  Code gets
> re-indented all the time and there are often conditions added or changed
> (e.g., feature flags added or removed) such that I need to walk back
> through history via multiple blames to find the version that introduced
> the relevant behaviour.

I've never used vim-fugitive, but I don't use any plugins in vim(1).
I only use vim(1) for actually editing files.  I prefer non-interactive
shell commands to do other work.

However, if I understand correctly, vim-fugitive is just a fancy wrapper
of git-blame(1), so you do essentially the same as I do.  Are you
agreeing with me?  Or am I confused?

Another example of a wrapper around git-blame(1) is the webUI that
forges like github provide.  In fact, it's probably my favourite feature
of github (I used it even before I had learnt how to use git-blame(1)
properly on the command line, and I developed my command-line usage
after the github webUI).

Look at <https://github.com/git/git/blame/master/ws.c> for example.
If you check the dates at the left of the screen, those are commit
dates.  And it has buttons to continue blaming on an older state of that
file.  That mirrors what I expect of git-blame(1) on the command line.

> Using git blame for this purpose is far more efficient for me than using
> git log to walk through a large number of diffs that might have changed
> totally irrelevant lines.

I think you're agreeing with me, right?

> > > Sometimes the date is useful to me because the change was written bef=
ore
> > > I started on the project or at the company and the code is therefore
> > > extremely ancient and hasn't been touched in a long time.  That in
> > > itself provides me context in that if it hasn't been modified in 10
> > > years, it's likely nobody is using the code and I can delete it if I
> > > can't find other uses of it.  It's far more relevant to me to know wh=
en
> > > the author wrote the code because they found it useful to write and
> > > solve a problem rather than when it was committed.
> >=20
> > Again, I understand this, but that would justify having the author date
> > available in git-show(1) and git-log(1), not in git-blame(1).  And in
> > those, either of us can use --pretty=3Dfuller to show the one we're
> > missing, so I'm not too worried about defaulting to either of them.
>=20
> In this context, I would just blame the entire file and see when it was
> last modified.  Again, this is something easy to do in my editor with
> its git blame functionality.

If you want to know when an entire file was last modified, you just need
to use git-log(1) on that file.  For example, the last time of
modification of the README.md in git.git:

	$ git log -1 README.md
	commit fc1bac6b57a99cefe2c0febbe57bd19bd3e03ab9
	Author: Patrick Steinhardt <ps@pks.im>
	Date:   2026-07-06 08:23:56 +0200

	    README: add GitLab CI badge to make it more discoverable
	   =20
	    The Git project uses CI systems from both GitHub and GitLab. While both
	    of these systems are extensively used in day-to-day work, we only have=
 a
	    link to the GitHub Workflows in our README, which makes the GitLab CI
	    hard to discover.
	   =20
	    Improve the situation by adding a second badge for GitLab CI to our
	    README.
	   =20
	    Signed-off-by: Patrick Steinhardt <ps@pks.im>
	    Signed-off-by: Junio C Hamano <gitster@pobox.com>

Why would you use git-blame(1) for that?  Would you visually check each
date?  That's going to be error-prone.


Cheers,
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--wqq23jzk3a27ufr2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1nVQACgkQ64mZXMKQ
wqkGjg/+K8Gc+IuoNa2MddKVMvwOPN1A8g9UgQ8Ix0XmsYfjGop+shIHr12m1nqE
udqoHAa9PWPWdJhTlr2J2UKYHRKjLZjaBjBZLKSwFvMHkta2nI8aQeScD5gMJj6B
fwmHEhwvvK/q+uD/+Qv/OpCM8uyz96MR7VuHKs/SmbGK+YTbknVcUdyx0W7dR9rO
Hl+TJ1FNIVF332sjE94wTZFqss5P6PMj+FcMMfCB7G3bR+NpkpHgvzn3QHYx82Ob
8AwigJjB1W/5Z7OYH1YEMgoz+9A1v3qURIaBmysV6HJbug3iinZZtki5HaxAQFnb
hCvGUkMhfw7fBPHI+6veYQL6FrH4oBfkcmfR+BQsefJnPNOPfCa1tbUiDA0hTrEw
C38m2GG/3TqCowICXX0KRVhougp14qMB7sbo8F1J4xHCU/UW30lMPrfAF0/kKpEm
ex0HYGgcBtiHi7s7LMdEK9+1soBnln1ilPubH9tOZMP/0ewIx43h3FgJYGpTstJY
O0KqbNVKF0gHufnqB+urGBNSQdATZ8Sh3/cRXuwm6pwgLlPcxBBw65KfMGYcGQxJ
Q9IyG+iaBcaeSAdwJEJT35w4v6EtiPl9b5I6/ex8ydZJQxzxbhdtYEEZ0O+hyTwK
UgjYH21d5wegbNGdiO4mbTH+VfxtfvFX3GHYH2HnR4ywSqHgiOw=
=BvjQ
-----END PGP SIGNATURE-----

--wqq23jzk3a27ufr2--
