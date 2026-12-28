Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469346;
	b=GHWgFMBVftuzR784OzVTfwpRR6XLw1qVqIYaGBFq6eRQdWnXV5quEvMV36nG+lYDswSi
	 vSv62tWlVMfldhvAcH/kQGIbTU4/R7ZSSZlGzlM77asv8Xogu6gQAAHhL0T6UliqENvlp
	 JqS9c1hOlyrPmtBg93VUZKlw6a+RmRAtrfgI3Czs7tOeRXAaK0OPZZyRP0wdPe/j0nDXn
	 0/IXy7VzoGNFRWSt+pOcHzoGzXnd80YYmGJhDJ88reNWTL8tAFn/1HEPKxY2NMO+rpJou
	 T7Vp+mdqht9m3AjrZLHK9eiij93H+/yn4E1lOleY8PoS9vUuKESRIheW3ANA88iinDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HSSE6WQQZhzI9OOhPWfOrVa/OaGtHl9b+DxUNJ+6Z88=;
	b=MVjTYuHayuK07D0RWW40YT7/w25/GmHKRPtwAQJQAbzTz7LH6H7FPiBa+YkqYjzXs4jy
	 Lc/MyJ11GvMDNypp3kmxvZ8EZw7Q0WbQLIWGjMQkwdxcukrz/ykCWRY6K+k4BY4yVbu0e
	 ISJ6+0RBjDQC0bJW5I+zkB8BJ+bSrgzzjuOEymhfRWkjkPY/17v6EMOKTZaHUsfFAle0N
	 gHJNyFP4s3MhFjzPT4BtnT1p2ZToZ8CPZzLLsjRdjTpD7byAwXPR/AlsgsqIE251nY5oR
	 3GwMvzyFtJQV7lBQl5TKsnc/TaWBbfyPWBHCARTOHn8a6c5NtBSgBYedYQ6PwzS4B6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An0fsVAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3C9606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 14:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An0fsVAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D52C1F000DB;
	Mon, 28 Dec 2026 14:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469346;
	bh=HSSE6WQQZhzI9OOhPWfOrVa/OaGtHl9b+DxUNJ+6Z88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=An0fsVAoPBhr7UO3xAnKKz149F+DlswRIpXWOS9B3NgFA0hcMDScrVGQ2leZE98+i
	 84zfqATgc/0FFqFpQcYQ74Vri4JtNmP3a+iu0J5AjgBXSRBruLEpfp1moPaXhxcemU
	 t6aUTLvbo215fasjKADa/WXvebCTlNam+t64K1dZS+JHQZRbMpI4gr/YRpa3IJNK9j
	 8FzbyTmP6mNj/66DSVtNKjyGAf6OfrnoIGzCYjOgCwFpWBaE9UFlcOCQkxnZO2BY+5
	 9MPQJ1sEBsWieWjrahU5cK8ZGowThpv58s6ANYqFKo9W5nDWA0NPCt6FFDWzzAUOMv
	 kAGxUz5Wc5ceA==
Date: Mon, 28 Dec 2026 15:49:03 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
Cc: git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJznXX_mNY7Ql9B@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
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
	protocol="application/pgp-signature"; boundary="bpxkvycqkarimdls"
Content-Disposition: inline
In-Reply-To: <azJvehatLCvkmvZ4@ugly.lan>


--bpxkvycqkarimdls
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
Cc: git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJznXX_mNY7Ql9B@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
MIME-Version: 1.0
In-Reply-To: <azJvehatLCvkmvZ4@ugly.lan>

Hi Oswald,

> Date: 2026-12-28 15:17:30+0100
> From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
>
> On Mon, Dec 28, 2026 at 02:46:38PM +0100, Alejandro Colomar wrote:
> > git-blame(1) should be showing the commit date, as that's the relevant
> > date when walking the chain of commits.
> >=20
> i would generalize that, and therefore link back to https://lore.kernel.o=
rg/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.com/T=
/#u
> (yes, again).

Thanks!  I agree with your point in that discussion you've linked to,
except that I'd use 'CommitDate:' as in --pretty=3Dfuller.  That is, by
default, I'd show this in git-log(1):

	Author:     Alejandro Colomar <alx@kernel.org>
	CommitDate: 2026-12-28 15:00:00 +0100

And with --pretty=3Dfuller, we'd show everything (as is done now):

	Author:     Alejandro Colomar <alx@kernel.org>
	AuthorDate: 2026-12-28 15:00:00 +0100
	Commit:     Alejandro Colomar <alx@kernel.org>
	CommitDate: 2026-12-28 15:01:28 +0100

This is consistent and clear.  The fact that it's not very compact
shouldn't be a big problem.  git-log(1) is otherwise not very compact.

Another related place where the author date is being used and where the
commit date would be more useful is --pretty=3Dreference.  I reported that
some time ago:
<https://lore.kernel.org/git/aYNITpLKCEYFOOsw@devuan/>

	$ git log -1 --pretty=3Dreference
	3ceb274d1d58 (etc/cpplint/cpplint.cfg: Split exceptions to one per line, 2=
026-12-28)

That date should also be the commit date.
I'd also reformat that, to quote the commit message (as is usually done
in other projects), which will differentiate the date from the commit
message better.  Also, since the date has a fixed length, putting it
before the commit message would provide better alignment when showing
more than one reference.

Compare:

	$ git log -2 --pretty=3Dreference
	3ceb274d1d58 (etc/cpplint/cpplint.cfg: Split exceptions to one per line, 2=
026-12-28)
	207a2f3457f9 (CONTRIBUTING.d/git: '.man' is another common suffix for man(=
7) files, 2026-12-26)
	$ git ref -2
	3ceb274d1d58 (2026-12-28; "etc/cpplint/cpplint.cfg: Split exceptions to on=
e per line")
	207a2f3457f9 (2026-12-26; "CONTRIBUTING.d/git: '.man' is another common su=
ffix for man(7) files")

(ref is an alias of mine)

I still think git-blame(1) is the place where using the author date is
the most confusing one, by far, precisely because git-blame(1) is meant
to be used for walking the commit chain in a directed way, and the
author date is completely irrelevant for that.  In the git-log(1), I
could understand (but still disagree with) some argument in favour of
the author date.  In git-blame(1), there's no argument in favour of the
author date; it's clearly a bug.


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--bpxkvycqkarimdls
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsydtkACgkQ64mZXMKQ
wqkslQ//f/RURubn7UczZYUkO7al+i1hxzX5xwNJ8Xv0/W0XlSUEvQwD7yDsCz6w
GJkXMlNwVDi9Z7YElhTpvYNlwdDEvoKUDjEpd1WtEzr7ItJbPJ0AiwzvjdfBqJNr
DJiTSVv7AswtFk/XsIqTEh9SiPWFI50pSYnGSCYqV2FPXJGsQ5WSAl6SLmVHQak0
nAyscyRQYX85aOCY666weWV0vWbp6n8yi1S6asK7XNwd1D3nbeP8eqhazMw09R7p
4D5tUBcZbx6DkKJPPxGfyxlASF/cqEY8JwlC+0+vmqZeevljBI8/bJNgA+K9tvu5
Iq7UOmcvyYyksDv1nCenI+Dart4S9hsQNro77eA9QWLHbhlFF4YwvOI19IvnhwOw
U3oJ91GRX8zI4YoiQM+4ZDYeOZmS3j4IHWKmJOwX/FiE5jm3qrQdKzaKQCYxg/ur
bVIOXcGDFILwF7u2LFQvtF/3laISo4g+Gl+3WDEolKlgO/sgR7roRAu0cXCl7nQ0
BRlV4w+DSR6SbAFbZ/EapVosooF5m+ETnZW3WNirfOWMAQ5/L59FtdchgA23BknO
Epu2pPQICiYfm/GA4MZ4RYR4v71wWLRhazrSQoLd5GevyF0zAown9VqaujtoETOc
NhGMGmpSI2f5SJKWeoMjyCarofGc9+B7zLHUU3xaascdgVopD+A=
=yuW7
-----END PGP SIGNATURE-----

--bpxkvycqkarimdls--
