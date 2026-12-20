Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808279;
	b=liYo05Yd7dA4mRzoFhaGW1ZP5SP7MblrB4cCiYzg1+VgKa/xpnnl1GSI4iq2AqiQjZyC
	 dt/6vKCjIkJvUfmmRCcPViR6y9Z1BioQSwA2jxV9CINYoexAT9iumLCmzaAeyVCOn+oUi
	 hrlIGmveudMYoV/SwyNcX3blatsR8A23FLDRVlsnLP8a9vojcJ+m26L8cLQ8Bd+hLg+DN
	 MaLo8UEurATnGVws+wT3FSqhogMqbRiLVImKrcJZ63qt1HONJDp6irY7pDuXr2S527Khs
	 lrdhwc5BPhmyxX0aHSwXNdAijv8tHboGhpoHE3LavC/3MhdRfi1FSKykmsc6/irMWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WUqivLQTkxBmILp8OMFU2EiUGdgAuVkdnurenla1bYA=;
	b=udhIpj8GhRqhKTpJR7zXnKzZA/yZoFBlCRoskALAC0u/CUq2RE8yf0w4fnx8d3/XIscQ
	 6zY4K9TEZLxtL6kYF65aD5nn4OPkSuapPPFZXdI8gG1OSO7k+qusDUA4EZv+1Vi2qyE8E
	 6JqRPtsUAr7cwoqz6awAJ6CTz1NNnOwdHqjzFqEtCUck+KrVOUhYox6wtBLfVT3yirvi5
	 0HHNbIYLa/cU2pnCB5vJwMy8JI0leLx3yonwArMZbGiPNi13u4NvtZnwHR7CcnZMJRgaf
	 jtW/3RZuxSIuxtFh5mCdGSa2w05DCYnohgAdhPhzIyerJVmHIX79RNl6Kx+GLRoPGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex6PUS4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCFB606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex6PUS4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33B8D1F000D9;
	Sun, 20 Dec 2026 23:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808279;
	bh=WUqivLQTkxBmILp8OMFU2EiUGdgAuVkdnurenla1bYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ex6PUS4wYuXe1qLDXIWlPeg/LE9u5L8iX2fw6rh5pXVa0MxXtHvTwiw9goGGVNJxw
	 tMY04zlpdLz+mQJx6ipgrFVGzeMdPJ/Cy9OPIi9TYIBhZxaDfylUGAblATEz37+Gh2
	 MJMdA4Tkaj34jm0LaW0ft94QICIqWsvt/eKNskJBbD++AH63A6JLO/7F65aUnhVZ/R
	 lzBmPGubNQnp+52rWej4iKTy6cwaXW7K2LVQnrzW4akWEqaao/smIU/PBwb9jZYzZ1
	 DFYGemZ8+rtO7SXJpe9JZUsywtp91R16S9MSwPBFFIz/QyUT7BXeHjMnmTdmePw5u4
	 5Yq0pjwLTgf4g==
Date: Mon, 21 Dec 2026 00:11:15 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Cc: Ben Boeckel <mathstuf@gmail.com>, 
	Nico Williams <nico@cryptonector.com>, Viktor Dukhovni <viktor@openssl.org>
Subject: Re: [RFC v3] git-bisect-rebase
Message-ID: <ayhfyjx1d6emxSlH@devuan>
References: <asFRVdMTpshsazgM@debian>
 <asgU5dr0Z3x5jN_f@debian>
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
	protocol="application/pgp-signature"; boundary="g4q5wzcfjhdpommr"
Content-Disposition: inline
In-Reply-To: <asgU5dr0Z3x5jN_f@debian>


--g4q5wzcfjhdpommr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Cc: Ben Boeckel <mathstuf@gmail.com>, 
	Nico Williams <nico@cryptonector.com>, Viktor Dukhovni <viktor@openssl.org>
Subject: Re: [RFC v3] git-bisect-rebase
Message-ID: <ayhfyjx1d6emxSlH@devuan>
References: <asFRVdMTpshsazgM@debian>
 <asgU5dr0Z3x5jN_f@debian>
MIME-Version: 1.0
In-Reply-To: <asgU5dr0Z3x5jN_f@debian>

Hi!

> Date: 2026-10-09 00:18:54+0200
> From: Alejandro Colomar <alx@kernel.org>
>
> Hi!
>=20
> I've improved the usability of the script, thinking about two different
> use cases:
>=20
> -  Moving a single branch.
> -  Moving a tree of branches.

I have added a new feature to it: '--onto=3Dnewbase', for going backwards.
I've used it for backporting a patch set to an old release, and it was
as great as it already was for moving forwards.  I've released this as
part of man-pages-6.21.

I'm pretty convinced this needs to be distinct from git-rebase(1), and
not just a flag for git-rebase(1).


Have a lovely night!
Alex

>=20
> For that, I've implemented --abort/--continue/--quit options, which are
> similar to the options in git-rebase(1), but different in that they act
> on the bisect-rebase operation, and not on a single rebase.
>=20
> The --continue flag is useful for the case of rebasing a single tree,
> not having to specify the target and flags each time.
>=20
> The --quit flag is useful to maintain the ability to terminate the
> bisect-rebase at the current point, having advanced the branch by some
> distance.  This allows changing to other branches (descendants) that
> will be moved together with the parent, to minimize conflict resolution.
>=20
> I wrote in a different subthread the algorithms that would be used for
> each of these two cases, but I'll paste them again here:
>=20
> So, the usual algorithm for moving a tree would be (assuming A is
> a branch with two descendants, B and C):
>=20
>         $ git bisect-rebase master A;
>         $ git rebase --abort;
>         $ git bisect-rebase --quit;
>         $ git bisect-rebase A B;
>         ## ... until success
>         $ git bisect-rebase A C;
>         ## ... until success
>         $ git tag tmpA;
>         $ git bisect-rebase master A;
>         ## resolve conflicts here
>         $ git rebase --continue;
>         $ git bisect-rebase --quit;
>         $ git rebase --onto A tmpA B;
>         $ git rebase --onto A tmpA C;
>         $ git tag -d tmpA;
>         ## ... rinse and repeat (goto first command, until no conflicts)
>=20
> And the algorithm for moving a single branch would be simpler:
>=20
>         $ git bisect-rebase master X;
>         ## resolve conflicts here
>         $ git rebase --continue;
>         $ git bisect-rebase --continue;
>         ## ... rinse and repeat (goto first command, until no conflicts)
>=20
>=20
> The script has been split into 3 smaller scripts.  They are all
> attached, but can be also found in the Linux man-pages repository
> (alongside their history, which might clarify some design decisions):
>=20
> <https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/src/bin=
/git-bisect-rebase>
> <https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/src/bin=
/git-bisect-rebase--callback>
> <https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/src/bin=
/git-bisect-rebase--continue>
>=20
> Of course, the entry point is git-bisect-rebase, with the other two
> being internal helpers.
>=20
>=20
> Have a lovely night!
> Alex
>=20
> --=20
> <https://www.alejandro-colomar.es>

> #!/bin/bash
> # Copyright 2026, Alejandro Colomar <alx@kernel.org>
> # SPDX-License-Identifier: GPL-3.0-or-later
>=20
> set -Eeufo pipefail;
> shopt -s lastpipe;
>=20
> err()
> {
> 	>&2 printf '%s\n' "$(basename "$0"): error: $*";
> 	exit 1;
> }
>=20
> git rev-parse --git-dir | read -r git_dir;
> git rev-parse --git-path bisect-rebase | read -r dir;
>=20
> while test $# -ge 1; do
> 	case "$1" in
> 	--abort)
> 		test -d "$dir/" || err 'Not in a bisect-rebase operation?';
> 		set +e;
> 		git rebase --abort >/dev/null 2>/dev/null;
> 		git bisect reset >/dev/null 2>/dev/null;
> 		xargs git checkout <"$dir/head-name";
> 		xargs git reset --hard <"$dir/orig-head";
> 		rm -rf "$dir";
> 		exit 0;
> 		;;
> 	--continue)
> 		test -d "$dir/" || err 'Not in a bisect-rebase operation?';
> 		if test -d "$git_dir/rebase-merge"; then
> 			err 'You must finish the current rebase operation.';
> 		fi;
> 		git-bisect-rebase--continue;
> 		exit 0;
> 		;;
> 	--quit)
> 		test -d "$dir/" || err 'Not in a bisect-rebase operation?';
> 		if test -d "$git_dir/rebase-merge"; then
> 			err 'You must finish the current rebase operation.';
> 		fi;
> 		rm -rf "$dir";
> 		exit 0;
> 		;;
> 	*)
> 		break;
> 		;;
> 	esac;
> done;
>=20
> mkdir "$dir";
> # shellcheck disable=3DSC2064  # we want expansion now
> trap "rm -rf '$dir'" EXIT;
>=20
> # shellcheck disable=3DSC2312  # False positive: <https://github.com/koal=
aman/shellcheck/issues/3554>
> cat <<-'__EOF__' |
> 	git bisect-rebase [<option> ...] [<upstream> [<branch>]]
>=20
> 	Rebase <branch> on top of the first conflicting commit from <upstream>.
> 	--
> 	 Mode options
> 	abort!		Abort the bisect-rebase operation and reset HEAD to the original=
 <branch>.
> 	continue!	Restart the bisect-rebase process after having resolved a part=
icular rebase.
> 	quit!		Abort the bisect-rebase operation but HEAD is not reset.
>=20
> 	 Options
> 	pre-exec!=3Dcmd	Run <cmd> before every git-rebase(1) operation.
> 	post-exec!=3Dcmd	Run <cmd> after every git-rebase(1) operation.
>=20
> 	 git-rebase(1) options
> 	x,exec=3Dcmd		See git-rebase(1).
> 	r,rebase-merges?	^
> 	apply!*			^
> 	empty!*=3D		^
> 	keep-empty*		^
> 	reapply-cherry-picks*	^
> 	allow-empty-message*	^
> 	m,merge!*		^
> 	s,strategy!*=3D		^
> 	X,strategy-option!*=3D	^
> 	rerere-autoupdate*	^
> 	S,gpg-sign*?		^
> 	q,quiet!*		^
> 	v,verbose!*		^
> 	stat!*			^
> 	n,no-stat!*		^
> 	verify*			^
> 	C!*=3D			^
> 	no-ff!*			^
> 	f,force-rebase!*	^
> 	ignore-whitespace*	^
> 	update-refs*		^
>=20
> 	 git-bisect(1) options
> 	first-parent!		See git-bisect(1).
> __EOF__
> eval "$(git rev-parse --parseopt --stuck-long --keep-dashdash -- "$@" || =
echo exit $?)";
>=20
> touch "$dir/git-bisect-options";
> touch "$dir/git-rebase-options";
> while test $# -ge 1; do
> 	case "$1" in
> 	--abort | --continue | --quit)
> 		err "$1 is incompatible with other arguments.";
> 		;;
> 	--)
> 		shift;
> 		break;
> 		;;
> 	--pre-exec=3D*)
> 		echo "$1" | sed 's/--pre-exec=3D//' >"$dir/pre-exec";
> 		;;
> 	--post-exec=3D*)
> 		echo "$1" | sed 's/--post-exec=3D//' >"$dir/post-exec";
> 		;;
> 	--first-parent)
> 		echo "$1" >>"$dir/git-bisect-options";
> 		;;
> 	-*)
> 		echo "$1" >>"$dir/git-rebase-options";
> 		;;
> 	*)
> 		exit 1;  # Unreachable
> 		;;
> 	esac;
> 	shift;
> done;
>=20
> if test $# -lt 1; then
> 	git rev-parse '@{u}';
> else
> 	git rev-parse --verify "$1";
> fi >"$dir/onto";
> test $# -lt 1 || shift;
>=20
> if test $# -lt 1; then
> 	git rev-parse --abbrev-ref HEAD;
> 	git rev-parse HEAD;
> else
> 	git rev-parse --verify --symbolic "$1";
> 	git rev-parse --verify "$1";
> fi \
> | sed '/^HEAD$/d' \
> | sed '1!d' \
> >"$dir/head-name";
> test $# -lt 1 || shift;
>=20
> if test $# -gt 0; then
> 	err 'Too many arguments.';
> fi;
>=20
> git rev-parse HEAD >"$dir/orig-head";
>=20
> trap - EXIT;
>=20
> git-bisect-rebase--continue;
> exit 0;

> #!/bin/bash
> # Copyright 2026, Alejandro Colomar <alx@kernel.org>
> # SPDX-License-Identifier: GPL-3.0-or-later
>=20
> set -Eeufo pipefail;
> shopt -s lastpipe;
>=20
> git rev-parse --git-dir | sed 's,$,/bisect-rebase,' | read -r dir;
> # shellcheck disable=3DSC2064  # we want expansion now
> trap "xargs git checkout --detach <'$dir/bisect-head' 2>/dev/null" EXIT;
> git rev-parse HEAD >"$dir/bisect-head";
>=20
> if test -e "$dir/pre-exec"; then
> 	printf '%s' 'Pre-rebase exec: ';
> 	if
> 		bash "$dir/pre-exec";
> 		x=3D"$?";
> 		true;
> 	then
> 		echo "exit status: $x";
> 		if test "$x" -ne 0; then
> 			exit "$x";
> 		fi;
> 	fi;
> fi;
>=20
> xargs git checkout <"$dir/head-name" >/dev/null 2>/dev/null;
> git rev-parse HEAD >"$dir/good-head";
> printf '%s' 'Rebase: ';
> cat "$dir/git-rebase-options" "$dir/bisect-head" \
> | if xargs git rebase >/dev/null 2>/dev/null; then
> 	echo 'success';
> else
> 	echo 'conflict';
> 	git rebase --abort >/dev/null;
> 	exit 1;
> fi;
>=20
> if test -e "$dir/post-exec"; then
> 	printf '%s' 'Post-rebase exec: ';
> 	if
> 		bash "$dir/post-exec";
> 		x=3D"$?";
> 		true;
> 	then
> 		echo "exit status: $x";
> 		if test "$x" -ne 0; then
> 			xargs git reset --hard <"$dir/good-head";
> 			exit "$x";
> 		fi;
> 	fi;
> fi;
>=20
> {
> 	git rev-parse --abbrev-ref HEAD;
> 	git rev-parse HEAD;
> } \
> | sed '/^HEAD$/d' \
> | sed '1!d' \
> >"$dir/head-name";
> exit 0;

> #!/bin/bash
> # Copyright 2026, Alejandro Colomar <alx@kernel.org>
> # SPDX-License-Identifier: GPL-3.0-or-later
>=20
> set -Eeufo pipefail;
> shopt -s lastpipe;
>=20
> err()
> {
> 	>&2 printf '%s\n' "$(basename "$0"): error: $*";
> 	exit 1;
> }
>=20
> git rev-parse --git-path bisect-rebase | read -r dir;
>=20
> # Try the target first.
> xargs git checkout --detach <"$dir/onto" 2>/dev/null;
> if git-bisect-rebase--callback; then
> 	xargs git checkout <"$dir/head-name" >/dev/null 2>/dev/null;
> 	rm -rf "$dir";
> 	exit 0;
> fi;
>=20
> # Bisect.
> xargs git bisect start <"$dir/git-bisect-options" >/dev/null;
> xargs git bisect bad <"$dir/onto" >/dev/null;
> cat "$dir/head-name" "$dir/onto" | xargs git merge-base | xargs git bisec=
t good;
> git bisect run git-bisect-rebase--callback;
> git rev-parse bisect/bad >"$dir/bisect-bad";
> git bisect reset >/dev/null 2>/dev/null;
>=20
> # Perform the conflicting rebase
> xargs git checkout <"$dir/head-name" >/dev/null 2>/dev/null;
> cat "$dir/git-rebase-options" "$dir/bisect-bad" | xargs git rebase;
> if test -e "$dir/post-exec"; then
> 	echo 'Running post-rebase exec.';
> 	bash "$dir/post-exec";
> fi;




--=20
<https://www.alejandro-colomar.es>

--g4q5wzcfjhdpommr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoYIYACgkQ64mZXMKQ
wqkCORAAmCmh4bI19FvRBElNOOVOzt1ukAYEv+Q/NgJQzAU9RJO9ddaBhYT6J+ak
vnE58+UcfO4t1EFqMLffSm/0OpA+LxJUPOi5FkvnlOKeGPHxBsI0nqQZUpufnj8v
71zqbBcXykf+10r+pcYs7l4ykH+s0Z97Idqwt6EjhCdYeM7RGEy8KMx3711GVtgJ
ea8mXR1VFJFiFDlS8l928aWQuMuw1SxVSTM4fdMqORcX2bsBm/rkG4RSg70jXb2D
Wzfdh9mjxbboiPQxOAZOw3s91NH9HM0YL8GNNLFLKGGEOP0eXQNXCFk3otwgbIfv
gSfAOmeZD6zvkWElnMD/Sc+Sj3QJEefnXuP3kKBvzLPo6eKwCGnAl4ezr4WmYEYG
wgG14UYJRrpDS6hgpIZPdjH8lVTe5GIAyeC4Ga+KI9RFxEId+DU5Ad5hMul+HDsk
PPxNy/uZ9LZl2x0kHSNMqYFwOYTBhbBlirIpVQjwOlc70wsX5AXfstsB9Zle6MO2
qWc9es0Mv0i7eMcCG417k7ZjRlOoHnOwqx1/tCSQDlRJlNJfZ/nBh6Rt9ar2aBTF
HTUAGkMQvF4uDYKwvuxVNd5e3Dx/rkofRtcEjCu8aq3zVwjUoUVFt7fDkQiNDKP7
oUdUjaZPobKWADsC+6GKGmzT4D/a50BTcu5DJr8H3dAeFIhpByY=
=DqNT
-----END PGP SIGNATURE-----

--g4q5wzcfjhdpommr--
