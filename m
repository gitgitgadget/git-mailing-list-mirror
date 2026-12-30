Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652108;
	b=bF6aNF+kijfZ6hU68hzyv0v60n9p5xOHqznamvIRZgiOFuSPnw8rRv/8x+H++H9v4Cb4
	 2QpIDoKscTxVeffBeeBPoC80QgqGrIiSiN5dOi8QBBKxoGqliEfB7dIyjBFRB4UV2ohgy
	 v4/9PKDW5rTyvkIPUcfocePj/+IxVk5TheY4v21b8jlqsNRLzu8+aFHqOk9cOpYeGVwQf
	 1ru1Dx699mrQZygvgcOslDq7jGBaQD1VpGan9pwrhYCV7XFGtXUipX6q3Nz2PZOarmRIz
	 vLMN46LPx+nlLcQEVVom7CPqIldf0i1BxjmzSSjSSZNz8DaII7Tsq136MdREVQac5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eC8ebfp3alCQUVL/l/9PwJgfAD6jPiY5l7z0sy0IWXw=;
	b=ZZBNNej0do0fDZtvBGJQCZGocoUvUDiTEy7YMyOvWgMo7I75fIWZOyaRlRxJeoRePQSP
	 iv9EY6v4iwtdI++S769ORe/Xn86orFDih0i8suK+WPhxk86YlEbF3YIy2m0rWnS9E76cF
	 EwBH9Ka1r5OWobVJ5N7WXZOhkPR4ZUhP4SqpfIGrwryJzBFSM7o79KdWsM54A8RFXHMBy
	 FqKB4oNJym1H6f1JhqmxRlC0dsCqPRYxkvFC+wPzO54E/75rQT4P5deQD6+XjGchUk9Pr
	 pUBCF8xu0h/gMfO54iv6zX9QLgedYyaJ5aMpEKCGcn5fSFowEt90pj/UA3JJj/iTR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOTRNKCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06A6606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOTRNKCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940371F000CE;
	Wed, 30 Dec 2026 17:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652108;
	bh=eC8ebfp3alCQUVL/l/9PwJgfAD6jPiY5l7z0sy0IWXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOTRNKCcMN3gnI6NvQ8PXs9vSUOF97rjNq4OgHS0GzHR+UcQHPTFFrxEC5UTpGrHe
	 Y9BhOqheRW81ndq8fjTKDcmxssmSBCY6OoX+3/YWoL4PsG07A+rzufkAi5JZprvTP8
	 PjtIUfuPeFKVs4BkEVtirBtvKqsol+4a41pIgZAaZw8BpvIpLNpg/nNx9eiFi0jekJ
	 KIRo5Puts78/T8qDq0rm+UEwVyO2PCsw4qPS70GUqmADVC4DFUDXQag/HBVE0AUMJx
	 Fr8I178fjbi17it9ZAomKgHs3uvYBaeYdB9hO2ra+SQdIEHrLhO23CYETrYgdpwj5L
	 +7rr8skoKt1Ag==
Date: Wed, 30 Dec 2026 18:35:05 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azU-ps32-Jxwd8ks@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="h6x7ewnvbo5n3xc4"
Content-Disposition: inline
In-Reply-To: <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>


--h6x7ewnvbo5n3xc4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azU-ps32-Jxwd8ks@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>

Hi Ben,

> Date: 2026-12-30 11:36:15-0500
> From: "D. Ben Knoble" <ben.knoble@gmail.com>
>
> Hi Alejandro,
>=20
> On Tue, Dec 29, 2026 at 8:22=E2=80=AFPM Alejandro Colomar <alx+git@kernel=
=2Eorg> wrote:
> >
> > Hi!
> >
> > What is meant to happen when we use an explicit --onto to specify
> > <newbase> different than <upstream>, and we specify an <upstream> that
> > is not an ancestor of <branch>?
> >
> > I see it sometimes works as if it considered the merge base of
> > <upstream> and <branch> as the actual upstream (I'd call it the oldbase,
> > actually).  However, this doesn't seem to be consistent, and it
> > sometimes doesn't behave like that.
>=20
> It looks like the upstream argument is parsed here when specified on
> the command line:
> https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/=
builtin/rebase.c#L1669-L1673

All of the links you've shared seem to be broken.  And I cannot find
that commit hash locally either.  I'm checking current master, which
seems to show relevant code.

>=20
> There is a special case later:
> https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/=
builtin/rebase.c#L1780-L1785
> (when keep_base and reapply_cherry_picks are true, upstream becomes
> onto; when fork_point is on, upstream is relevant for that computation
> as well).
>=20
> Finally there's the keep_base special case for onto:
> https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/=
builtin/rebase.c#L1752-L1757
> (when true, onto becomes "upstream...branch", which *might* explain
> the merge-base behavior you're describing?).
>=20
> The last bit about keep_base + onto is described in the manual, I think.

The thing is, I've been experiencing what I think is a bug.  With some
branches, if I try to rebase using the usual `git rebase target branch`,
it works, but if I do `git rebase --onto target future branch`, where
future is a descendant of target (and which cherry-picked some commits
present in branch), it fails.  So, it seems to be that git-rebase(1)
fails to calculate the merge-base correctly.  And if I instead pass the
merge base of future and branch as the upstream, then it succeeds.  And
the way it fails is that it tries to skip commits that are not in
target, probably because it finds them in future and gets
confused, and that causes conflicts.

I didn't find a pattern of what needs to happen to trigger this bug.
I only found that it sometimes works and sometimes doesn't.


Cheers,
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--h6x7ewnvbo5n3xc4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1QMkACgkQ64mZXMKQ
wqnhIQ//RTW8p6vvfgUtRHIZOeCZIzEceu19RIffdcQqW8cAKuHmotnanAkNwpl4
jNmLkPvTx2SxpSvRd4coQYDHpSuBLp/Iy7qcK7OcNiKKFRPyTACmFD/cIzVEjqUo
1lb0o/LiO4JzfzomsXiFGDqZIIXEULTZNIn+fQfGLxv2gMtVA77JtFC10GdC7xmk
ZYwarcH3o57r+g0g0YSBAEiopHe/FBrs2UWcij/H+DMw9rN9YGeT42jvYxyivKZD
VznZH6VgneTTNzh3VCzI75SdhVUzrtSV+5aIcmDT7DjK283o595xSmrg4p3EClGY
zT52RxbJ/b7XpbJC1fWq1HgPTWK6fx7Qpp7D0GUakQYDDzCPO95e36uWiBN3guKb
qRsu1oL/gv7T4fV7+aFOhIPRymlD2N4d/PGpHewp4ukxvhAEx/47Jg37TJJxC9cf
ko+avMv/iDPiFY1xT7dHOqQQM5tujZ7uf9T8fHJfGK+Nc/XiYnZmv+zCjPpaLHMQ
Kz1qqEmlUnzFR6aIdc0VOkRhEbF40kzHxA7hseHekqoEpR9KhEKrVDKyCxJC+oOQ
bbW1lZrYVAZgULHlv6qZjBKIHVd92SR9gN3SkDAKuIYAJQqVDqwyHHvYD23Q+8L4
hpvtk+yYQYMNj5SB4HJz/Wjm5btDWNLRVTijYttzplEJ7qVaQ94=
=4XeF
-----END PGP SIGNATURE-----

--h6x7ewnvbo5n3xc4--
