Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658240;
	b=xudKfQW1OLRkEXZNcZ/apYby0gjthLEmq/EqvWAeGOF2/0gcno2apUI2/LwV3wJrzRRF
	 sWaOpJUB6t3M1SnhVRX29CFifGNT0Ysd9FpO6TZ4By7ltH9TEtrz6vv6tM6XOym5I/sDW
	 xaDzkOanro1X1QW0wRBRo7qDpslmtp2gFxIux8J9fX9WQAioJwjbyLExZvcoRvKCeNhoP
	 0oLVSu2bYxvUTklbmNnUYE+mawC/vI+fQwGj1cn5cIIWSl0QqQ5UHxAmvjyvKxLtJg6mm
	 K8E1cA+u7Ej3+MOmgoqqybMihWVKjt1NXK3WjLEXcdKoS0cC88L6DaSdk12vGqd1GiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pECsfJeggB9xlGNT+h6CCiTqo2c+Dpn957xwscW7VW8=;
	b=5U6HBpq6yK2fMEFlt/1CT5hx0W7ezwwkfXs5ZyOFcFb7VZ348GProTEdMTNDZZnqPOHj
	 ci6GuaCNsco6jjFev6EaxABpB+AKrw27j68IZTSaZZsX1YiEJnQfnoYO/EBI0Dqggir2t
	 /82MJt2GgY3F9p4nEUagfYkFXEk/uxNDKWHtgGERp4TtCeBmmG0Gf58BVAVP6e9VLrZ78
	 74oG9w1V1fxyPMrk/ZaEliAoBX+fl5UpMzg2PKxehH2VMw2EGdDfjtnBgYn9Se3T/oFYd
	 ahBtNP/K+YU3FXrtS9ZaJ59QRw/Zqn6e3wuAZAEKBkTus6O/frQeZttD9Qgovzw4WxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcyBF0sI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FD2606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 19:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcyBF0sI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFB91F000DA;
	Wed, 30 Dec 2026 19:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658240;
	bh=pECsfJeggB9xlGNT+h6CCiTqo2c+Dpn957xwscW7VW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VcyBF0sI1mxgT8kSGIdufWO1bpK1LSMAlMrO+PJbeOzeuHDuVKo+kw+jekYHj22Am
	 vvqno9NVKqGyAU9SMoC7zdKgaF2SsEHvWnRerCfnLR5Ep1H5KSW6o+w4ODwPHZ6VdK
	 hSNtA8SkLC+kbS3pXUmMLXy9Crha7VIR3jnvzbJArxgV944DqG7qM09SYfJUouVsBk
	 qJ7xSZhkwkndOpEmciOf31XAd1ce/HY+AnT07g4Q/iQnjiWATi7hyD40zya2o/sUdv
	 3yHWh3BCLxGGeZ9VmAY4GN5qRVwX6DAwccI+m9Pm2EDm6c3F5AOm90WgTXdnuh/Gy7
	 cgBQyfRWBnucA==
Date: Wed, 30 Dec 2026 20:17:17 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azVWVYGTwIPJt-Ik@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
 <azU-ps32-Jxwd8ks@devuan>
 <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="5icrgjh4nsh3h66g"
Content-Disposition: inline
In-Reply-To: <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>


--5icrgjh4nsh3h66g
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azVWVYGTwIPJt-Ik@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
 <azU-ps32-Jxwd8ks@devuan>
 <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>

Hi Ben,

> Date: 2026-12-30 12:43:15-0500
> From: "D. Ben Knoble" <ben.knoble@gmail.com>
>
> On Wed, Dec 30, 2026 at 12:35=E2=80=AFPM Alejandro Colomar <alx+git@kerne=
l.org> wrote:
> >
> > Hi Ben,
> >
> > > Date: 2026-12-30 11:36:15-0500
> > > From: "D. Ben Knoble" <ben.knoble@gmail.com>
> > >
> > > Hi Alejandro,
> > >
> > > On Tue, Dec 29, 2026 at 8:22=E2=80=AFPM Alejandro Colomar <alx+git@ke=
rnel.org> wrote:
> > > >
> > > > Hi!
> > > >
> > > > What is meant to happen when we use an explicit --onto to specify
> > > > <newbase> different than <upstream>, and we specify an <upstream> t=
hat
> > > > is not an ancestor of <branch>?
> > > >
> > > > I see it sometimes works as if it considered the merge base of
> > > > <upstream> and <branch> as the actual upstream (I'd call it the old=
base,
> > > > actually).  However, this doesn't seem to be consistent, and it
> > > > sometimes doesn't behave like that.
> > >
> > > It looks like the upstream argument is parsed here when specified on
> > > the command line:
> > > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282=
375/builtin/rebase.c#L1669-L1673
> >
> > All of the links you've shared seem to be broken.  And I cannot find
> > that commit hash locally either.  I'm checking current master, which
> > seems to show relevant code.
>=20
> Apologies, I think my editor's link generation code made some
> assumptions that might not hold in this case :)
>=20
> I've pushed the local branch those links were made from and the links
> should work now, though I had assumed the links would generate
> relative to main since those files haven't changed on this branch.
>=20
> > > There is a special case later:
> > > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282=
375/builtin/rebase.c#L1780-L1785
> > > (when keep_base and reapply_cherry_picks are true, upstream becomes
> > > onto; when fork_point is on, upstream is relevant for that computation
> > > as well).
> > >
> > > Finally there's the keep_base special case for onto:
> > > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282=
375/builtin/rebase.c#L1752-L1757
> > > (when true, onto becomes "upstream...branch", which *might* explain
> > > the merge-base behavior you're describing?).
> > >
> > > The last bit about keep_base + onto is described in the manual, I thi=
nk.
> >
> > The thing is, I've been experiencing what I think is a bug.  With some
> > branches, if I try to rebase using the usual `git rebase target branch`,
> > it works, but if I do `git rebase --onto target future branch`, where
> > future is a descendant of target (and which cherry-picked some commits
> > present in branch), it fails.  So, it seems to be that git-rebase(1)
> > fails to calculate the merge-base correctly.  And if I instead pass the
> > merge base of future and branch as the upstream, then it succeeds.  And
> > the way it fails is that it tries to skip commits that are not in
> > target, probably because it finds them in future and gets
> > confused, and that causes conflicts.
> >
> > I didn't find a pattern of what needs to happen to trigger this bug.
> > I only found that it sometimes works and sometimes doesn't.
>=20
> Hm. So you have target (no commits from branch) and future (descended
> with *some* commits cherry-picked)?

After some sleep, I figured out how to reproduce this.  I've created
a minimal reproducer.  Here's the full git history, which will allow
understanding it (and reproducing it):

	$ git log --all -p --oneline --graph
	* 389bdda7cede (future) a: foo
	| diff --git a/a b/a
	| new file mode 100644
	| index 000000000000..257cc5642cb1
	| --- /dev/null
	| +++ b/a
	| @@ -0,0 +1 @@
	| +foo
	* a6baf9746daf (main) b: asd
	| diff --git a/b b/b
	| new file mode 100644
	| index 000000000000..d72af314604e
	| --- /dev/null
	| +++ b/b
	| @@ -0,0 +1 @@
	| +asd
	| * 75cc3cf9a5a0 (HEAD -> branch, tag: B) a: bar
	| | diff --git a/a b/a
	| | index 257cc5642cb1..5716ca5987cb 100644
	| | --- a/a
	| | +++ b/a
	| | @@ -1 +1 @@
	| | -foo
	| | +bar
	| * 722f0f8576d0 a: foo
	|/ =20
	|   diff --git a/a b/a
	|   new file mode 100644
	|   index 000000000000..257cc5642cb1
	|   --- /dev/null
	|   +++ b/a
	|   @@ -0,0 +1 @@
	|   +foo
	* 34d0e1127ca0 init

The first commit, 34d0e1127ca0 ("init"), is just an empty commit, for
convenience, but could be anything.

The future branch contains part of the <branch> rebased on top of
master.  A real case where this would happen is when rebasing stacked
branches.  Imagine I've rebased a branch, and now I'm rebasing its
descendant, which of course contains the commits of future, plus more.

This is how it fails:

	$ git rebase --onto=3Dmain future branch
	warning: skipped previously applied commit 722f0f8576d0
	hint: use --reapply-cherry-picks to include skipped commits
	hint: Disable this message with "git config set advice.skippedCherryPicks =
false"
	CONFLICT (modify/delete): a deleted in HEAD and modified in 75cc3cf9a5a0 (=
a: bar).  Version 75cc3cf9a5a0 (a: bar) of a left in tree.
	error: could not apply 75cc3cf9a5a0... a: bar
	hint: Resolve all conflicts manually, mark them as resolved with
	hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
	hint: You can instead skip this commit: run "git rebase --skip".
	hint: To abort and get back to the state before "git rebase", run "git reb=
ase --abort".
	hint: Disable this message with "git config set advice.mergeConflict false"
	Could not apply 75cc3cf9a5a0... # a: bar

Without having inspected the code more than just a quick look at what
you pointed out, I suspect what might be going on:

It seems git-rebase(1) is calculating the commits that are already
applied taking into account <upstream> instead of <newbase>, but since
the move will happen on top of <newbase>, that feels wrong.  Isn't it?

> In that case, wouldn't the list of commits to rebase be those in
> future..branch that "do not have an equivalent in [future]", and thus
> you miss those when applying to target? Meanwhile, the merge-base of
> future and branch presumably lacks those commits and thus re-applies
> them to target.
>=20
> (Seems like keep-base wasn't relevant here, though fork-point might be
> since it's disabled when an explicit upstream is provided.)

Hmmm, it could be it.  I've never understood what that option does.
Perhaps it's exactly what I need.  I'll test it.  Thanks!


Have a lovely night!
Alex

>=20
> --=20
> D. Ben Knoble

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--5icrgjh4nsh3h66g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1WI8ACgkQ64mZXMKQ
wqkiqxAAlCQDxN5l/T193YiC0OahyUhWNcHP405Q+kCM02XHt2mkKusKftTnnreb
x6yjOXEpveeMKWUFXH8dIi+QfpkMpYUwxosm8h97za4sCG6tcH8rtYrPPeOJ2yDo
r+NoG/Wj9QsnxARvreUWOxnLIdyXrJVUPK53ePb9ampZ9PuMp04pvXRJZtfWeDRJ
TbeRIy/1HYxfYO4UNsT+rrGAYm7lndWw+VDA5/SkEZOx9xhHn/VWb2uHEyNz1QoV
VX1oNJhxACWGfmcntYdwxkCCT3vTr8ionmDiU2vSO48wIyG0LvNvTLAfqOGdoprh
nojXpDZU+ekKr/dmJDTyjAjvy09g7wCTpnCpCM8nD2vwRJ2EgHd4WlYcr4QKH9nO
uwOs4NK+5/inWB82jE/1Gsj4lGUCyiFN/OtAau0dH6diC35f/PzllbwlQRbpCj3c
VxIL5CG1AAUA6O0+M4ZIaO5bPKWOCTNkkm/N0EMQXyTmrx7Odi95HRgFFGHtCd0C
rj5TbHAyQzbKin3Xz1b3FjBD+uDs8GEKnyvnSgdxa8YMqOhrJ5nDT1hr8hhihgzW
jsWQOrr1ItCh1hIs/XLMF8pDusw4IvQreYjcImYmWLp6KAwBRpAPCUYWky+Y3PEd
HeKGBZlsfiJnadmQZbMGP2YRMO4AgOBQGFy21ZzF/er/ERjsH1Y=
=BKYy
-----END PGP SIGNATURE-----

--5icrgjh4nsh3h66g--
