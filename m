Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664383;
	b=inu59zIx7hY8/RkiUzNMtGiwundwxCQCwqScQznQ572Kpr91WdTA2QAa/uVimnMKMrfk
	 Khvzhg6oyEeM6smBEtgUO6UPoK70uv28P81PUoS1XHzO4gG+Vrl/rLSE6TFeojZ7To3LU
	 3Zcck9oqg2xqjP45HAa8qGgW27LJ50qqXfTZmjb15c05e89Cs3+iOY8GnX0xsFI67+/cb
	 NLgfvqKXiU3KinzT/wyHYaoJ3pwvm5zGAV5eKACU15iCQoyWFRxvNmvYcYhzoDoZxNtHS
	 PAbvmWqwAzTfaqtUjd88LK4nPZ0YNSPxXTCmd7tIe57m1nAMJeZSHvTbSHqsWig4ZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VKrF/F8w1HhujslJ6zabIscnmuxDV4PyFHFbDMOexfI=;
	b=g7/DdrVk5wZKjdPEb5YiseRJHefmRs9NaiOXWR0/vN0/eDdUUFc8UOvjpYzQf2i0isUZ
	 8Cqx06fuIM+6c6OzWKFO7kWsffdVKYcJwab1gAxERhv0qN9soPwAgfZjXK0lQb9N1g6Vz
	 0m1EImRxCqTut8v2XXt9XwOeINPMrStg6iBfmU4UZ0O2d9F4Nc1WzCeis8gZ5CJG3GMRI
	 vsn5AthC0luQIa9wyQOa4kj6q0JEvEffluRUUCTdcezxRrjw2QxVSbjXxuNiiFtT68trM
	 V0BHJPTfhc4H3RnHTk82crzMW+DeavOEMZ50zosgHSTGFMKVX2+uWvB82MzJxPcPsBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhIugq2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C59606A68F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 20:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhIugq2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1081F000DA;
	Wed, 30 Dec 2026 20:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664383;
	bh=VKrF/F8w1HhujslJ6zabIscnmuxDV4PyFHFbDMOexfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KhIugq2SvNi63lwrLX9trHOzfwOUam6l4arjYA/JWd+qY6j60lDYFcLNsx8SVQE+Y
	 j/hi+j3iKTTQ9SR92Aj41yesb5LG77IJBYrXxj6WC4QbrEN7QKkijd763U5sstDlvd
	 Am9CKfI8wjU6V5A3ghQ3njgijJpcrUKAG8wIHC264OKl8ibC0a/n8D7U6N2b4PpH4k
	 xVW0fUF9q2y7GDZcxaOFu4cRjEVkMRv3n8QXQ7KqK3po4thi97b+jc1JN4Nw95U4DA
	 me46efJPOfXe4kUaYXY5UXN6QQ590mHq7HzZxmeku5ngHCnIr0+0M1hH/4jAWIcJrw
	 Hfsu7a8bGTuTA==
Date: Wed, 30 Dec 2026 21:59:40 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azVwLc7GErXyElcz@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
 <azU-ps32-Jxwd8ks@devuan>
 <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>
 <azVWVYGTwIPJt-Ik@devuan>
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
	protocol="application/pgp-signature"; boundary="an7gdeiiqolb5iqv"
Content-Disposition: inline
In-Reply-To: <azVWVYGTwIPJt-Ik@devuan>


--an7gdeiiqolb5iqv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azVwLc7GErXyElcz@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
 <azU-ps32-Jxwd8ks@devuan>
 <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>
 <azVWVYGTwIPJt-Ik@devuan>
MIME-Version: 1.0
In-Reply-To: <azVWVYGTwIPJt-Ik@devuan>

Hi Ben,

> Date: 2026-12-30 20:17:20+0100
> From: Alejandro Colomar <alx+git@kernel.org>
>
[...]
> > > I didn't find a pattern of what needs to happen to trigger this bug.
> > > I only found that it sometimes works and sometimes doesn't.
> >=20
> > Hm. So you have target (no commits from branch) and future (descended
> > with *some* commits cherry-picked)?
>=20
> After some sleep, I figured out how to reproduce this.  I've created
> a minimal reproducer.  Here's the full git history, which will allow
> understanding it (and reproducing it):
>=20
> 	$ git log --all -p --oneline --graph
> 	* 389bdda7cede (future) a: foo
> 	| diff --git a/a b/a
> 	| new file mode 100644
> 	| index 000000000000..257cc5642cb1
> 	| --- /dev/null
> 	| +++ b/a
> 	| @@ -0,0 +1 @@
> 	| +foo
> 	* a6baf9746daf (main) b: asd
> 	| diff --git a/b b/b
> 	| new file mode 100644
> 	| index 000000000000..d72af314604e
> 	| --- /dev/null
> 	| +++ b/b
> 	| @@ -0,0 +1 @@
> 	| +asd
> 	| * 75cc3cf9a5a0 (HEAD -> branch, tag: B) a: bar
> 	| | diff --git a/a b/a
> 	| | index 257cc5642cb1..5716ca5987cb 100644
> 	| | --- a/a
> 	| | +++ b/a
> 	| | @@ -1 +1 @@
> 	| | -foo
> 	| | +bar
> 	| * 722f0f8576d0 a: foo
> 	|/ =20
> 	|   diff --git a/a b/a
> 	|   new file mode 100644
> 	|   index 000000000000..257cc5642cb1
> 	|   --- /dev/null
> 	|   +++ b/a
> 	|   @@ -0,0 +1 @@
> 	|   +foo
> 	* 34d0e1127ca0 init
>=20
> The first commit, 34d0e1127ca0 ("init"), is just an empty commit, for
> convenience, but could be anything.
>=20
> The future branch contains part of the <branch> rebased on top of
> master.  A real case where this would happen is when rebasing stacked
> branches.  Imagine I've rebased a branch, and now I'm rebasing its
> descendant, which of course contains the commits of future, plus more.
>=20
> This is how it fails:
>=20
> 	$ git rebase --onto=3Dmain future branch
> 	warning: skipped previously applied commit 722f0f8576d0
> 	hint: use --reapply-cherry-picks to include skipped commits
> 	hint: Disable this message with "git config set advice.skippedCherryPick=
s false"
> 	CONFLICT (modify/delete): a deleted in HEAD and modified in 75cc3cf9a5a0=
 (a: bar).  Version 75cc3cf9a5a0 (a: bar) of a left in tree.
> 	error: could not apply 75cc3cf9a5a0... a: bar
> 	hint: Resolve all conflicts manually, mark them as resolved with
> 	hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
> 	hint: You can instead skip this commit: run "git rebase --skip".
> 	hint: To abort and get back to the state before "git rebase", run "git r=
ebase --abort".
> 	hint: Disable this message with "git config set advice.mergeConflict fal=
se"
> 	Could not apply 75cc3cf9a5a0... # a: bar
>=20
> Without having inspected the code more than just a quick look at what
> you pointed out, I suspect what might be going on:
>=20
> It seems git-rebase(1) is calculating the commits that are already
> applied taking into account <upstream> instead of <newbase>, but since
> the move will happen on top of <newbase>, that feels wrong.  Isn't it?
>=20
> > In that case, wouldn't the list of commits to rebase be those in
> > future..branch that "do not have an equivalent in [future]", and thus
> > you miss those when applying to target? Meanwhile, the merge-base of
> > future and branch presumably lacks those commits and thus re-applies
> > them to target.
> >=20
> > (Seems like keep-base wasn't relevant here, though fork-point might be
> > since it's disabled when an explicit upstream is provided.)
>=20
> Hmmm, it could be it.  I've never understood what that option does.
> Perhaps it's exactly what I need.  I'll test it.  Thanks!

--fork-point doesn't seem to do what I expect.

	alx@devuan:~/tmp/git$ git log --all --graph --oneline
	* 389bdda7cede (future) a: foo
	* a6baf9746daf (main) b: asd
	| * 75cc3cf9a5a0 (HEAD -> branch, tag: B) a: bar
	| * 722f0f8576d0 a: foo
	|/ =20
	* 34d0e1127ca0 init
	alx@devuan:~/tmp/git$ git rebase --fork-point --onto=3Dmain future branch
	Successfully rebased and updated refs/heads/branch.
	alx@devuan:~/tmp/git$ git log --all --graph --oneline
	* 389bdda7cede (future) a: foo
	* a6baf9746daf (HEAD -> branch, main) b: asd
	| * 75cc3cf9a5a0 (tag: B) a: bar
	| * 722f0f8576d0 a: foo
	|/ =20
	* 34d0e1127ca0 init


Cheers,
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--an7gdeiiqolb5iqv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1cLYACgkQ64mZXMKQ
wqm1Lg/9F5NHws2zQTtEuZfS2FQdn/3v/OumY2bagfRlq7QD2luuA9Kz3tMa7ozO
YFHBeDqZc9qCHahneAe4maSrTsFVpQ0RZVFJpcv2ZNnQNgvL9dbkotsS0DI8OuUa
2944pytcqPt7ytcMCGl+F1qxxwTrP8k0SULex0u3w+2xiLLxQ83jYmouT7sjasLU
JXv0k0h4fKf8lHZh0DohO7Sup/Wdj2YILnAHoiaApdCTnOZkVhYGDIZk4KHf1eLu
lqnIGPNdH5eIOYJBI4g9w6v2xDQaQ+8EDDz0u1ySnmq64W/xK6gV7McVN2hvGncR
wgi2q/oy0mFpcUU21wY21PK5NLpV9RkcH425apb8eDeuhJqXOvK+IYU1K4125RgL
aiiWLeoX59IfWtQAyUjhk6UspiWCNpJKO+TbLb/GnT2texO/LFVkygV4+H76IzTx
27jYprRZDmRSt8O5Iqi9o3Rirk4oSBbMOt7mDy6LtlDeJc4OYgjH2t1/1VEL2wCC
SFfa1VrbsCLmESr/f2sO335BefcLlFlxtU4Ar9Cs5n6i1BaVEyXvbmoaXmOUACmb
E9hF6N6arU1BPdaQcY1E14hry6WUC0FkYYF02QKUauLgmwrc3rMBMxh6UBkGv2mJ
SiMupMV7ChvokzO1fGqrvcNAPWW5C6p2Lf8EhtihxMxpj5OIv/g=
=Fxfc
-----END PGP SIGNATURE-----

--an7gdeiiqolb5iqv--
