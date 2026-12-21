Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874958;
	b=TdaM/uQWr/RR11wL/mf3a7B0/ScuW2Zt9t/9NrcCTxeI6lRbLCzgjwhLDT+Pah1mDU9X
	 m8pKHdxreJ0U6ElKOspiZwo3pz3FQefQcOjXtnsTJ7v+LYbPyXCek36CrVph6rN2za6V0
	 GU/y+sxTgNWrpdNUUaLblN55YyBr7GmPQ2myI3cja5DOdmbvSTi7lgrExG60l0XpaLiyf
	 wcVm/LjEskPvR/JXKWrZNu3GX06QgDmCOvPDF2NxOGB0wRCvX5pE2DuMBJMl9ahUvQP1u
	 Yo4r71m2CGPpLNjb4ATY8W8OzkKV8V66T/X4bx9bbDshNuVTUvivDaOkO4TPWZ2Cr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874958;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=yyfSxEA9mPPD2zkN2oWDLKHthyLULOBp4dxahmQ6JoY=;
	b=p4X1p8E7wKNsA0flV9sSClEex23UpMZ+pSpnpVr2oANoTbsfJnCw4QyorFJYDUzcnlHO
	 CWsMh6V9KM4n49txVhHngpmamsKdl+DtLXaXe6deHLJ+IWFiH5QGGu1cVkevkoojrRumV
	 js5f6V9QqxFPD3WazURtCvohitNDRO13odLOUTuHlwpLRav/2ECTqnxo2bbEFB75PU6Qt
	 Txv/imSi3/HnoD5OqKaba3YtpQuPDmJdXyh3UyUlIPOsVuy5n6T5/me5koerSlgIEi9zf
	 MJrGXQCB6Gy1pEXxyvyOmWCd0uIum6/oGSygSY+vBXb05k6iYpehJDUIuD61Rf4pT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=PH6OQeqT;
	arc=none smtp.remote-ip=212.27.42.2
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A382661673DE
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A382661673DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=PH6OQeqT
Received: from piment-oiseau.localnet (unknown [IPv6:2a01:e0a:1169:f360:6ebe:9fef:71c6:8f8])
	(Authenticated sender: jn.avila@free.fr)
	by smtp2-g21.free.fr (Postfix) with ESMTPSA id F14D82003D0;
	Mon, 21 Dec 2026 18:42:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797874950;
	bh=ueswUnFHI/31EA1URxV9niml5wxgNp8WQMmuNsMSmkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PH6OQeqT/8P2YtA2v1ypjOv8ecZnMHiimYcuJW2qwu2NYwk7Uy3FpprtKjLWAnutS
	 3nRhd7lOj34N/b+jMCZSU7XYWgDJAieLk5L6NZqaq549+ma8sKBH7w6WZRJhjE2BH2
	 7y2QPA+JCPd981lsJc2oCOcsC47/4VnLo9XF5GnW4FY4Li8zMiAAro9n44jkGEP05H
	 ESqo2BvY7bOTbvpLxyajaf4BVdSN480fMagwPVNqLoiMGf4uNnrVanVYzegJaEPiCQ
	 Oz4Lf38kUtkmQw1H8pgzE1HowA4eSfGDVCVPLR/P8ZYPhY4pQHrG8pDS+lDg3gJ4zj
	 ETyHW+3EvMFVg==
From: =?UTF-8?B?SmVhbi1Ob8OrbA==?= AVILA <jn.avila@free.fr>
To:
 =?UTF-8?B?SmVhbi1Ob8OrbA==?= Avila via GitGitGadget <gitgitgadget@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v3 1/4] doc: apply synopsis style conversion with git-svn
Date: Mon, 21 Dec 2026 18:42:27 +0100
Message-ID: <eNhckd8RRiWJY17oZn0R4Q@free.fr>
In-Reply-To: <xmqqa4lzqsv8.fsf@gitster.g>
References:
 <pull.2324.git.1795556940.gitgitgadget@gmail.com>
 <d0895f9f4c05c9a0efbbd2686f4600b65004ed9c.1797801887.git.gitgitgadget@gmail.com>
 <xmqqa4lzqsv8.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Monday, 21 December 2026 03:18:03 CET Junio C Hamano wrote:
> "Jean-No=C3=ABl Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:
> > Subject: Re: [PATCH v3 1/4] doc: apply synopsis style conversion with g=
it-
svn
>=20
> Compared with 3/4 and 4/4, which are
>=20
>   doc: convert git-fast-import.adoc to synopsis style
>   doc: convert git-fast-export.adoc to synopsis style
>=20
> perhaps a title
>=20
>   Subject: [PATCH v3 1/4] doc: convert git-svn.adoc to synopsis style
>=20
> would sound better?
>=20
> > -'fetch'::
> >=20
> > +`fetch`::
> >  	Fetch unfetched revisions from the Subversion remote we are
> >  	tracking.  The name of the [svn-remote "..."] section in the
> >=20
> > -	$GIT_DIR/config file may be specified as an optional
> > +	`$GIT_DIR/config` file may be specified as an optional
> >=20
> >  	command-line argument.
> > =20
> >  +
> >  This automatically updates the rev_map if needed (see
> >=20
> > -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for=
=20
details).
> > +`$GIT_DIR/svn/**/.rev_map.*` in the <<FILES,FILES>> section below for=
=20
details).
>=20
> This one correctly loses the backslash while the surrounding quotes are
> converted from single- to back-quotes.
>=20
> There are five occurrences of "GIT_DIR/svn/\**" in the file.  This one
> is the first of them.
>=20
> 129:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for
> details). 242:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> sectio=
n=20
below
> for details). 527:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>>=20
section
> below for details). 763:if you lose your '$GIT_DIR/svn/\**/.rev_map.*'=20
files, 'git
> svn' will not 1142:$GIT_DIR/svn/\**/.rev_map.*::
>=20
> The second and the third ones appear under `rebase`:: and `reset`::;
> their quotes are converted but still have backslash (see below).
>=20

Thank you for thoroughly checking the change. Will fix.

> > +`rebase`::
> > +	Fetch revisions from the SVN parent of the current HEAD
> > +	and rebase the current (uncommitted to SVN) work against it.
> > ...
> >=20
> >  This automatically updates the rev_map if needed (see
> >=20
> > -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for=
=20
details).
> > +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for=
=20
details).
>=20
> Here, we should lose the backslash like the other one, right?
>=20

True

> > -	If more than one --branches (or --tags) option was given to the=20
'init'
> > -	or 'clone' command, you must provide the location of the branch (or
> > -	tag) you wish to create in the SVN repository.  <path> specifies=20
which
> > +	Specify the location of the branch (or tag) you wish to create in
> > +	the SVN repository.  This is required if more than one `--branches`
> > +	(or `--tags`) option was given to the `init`
> > +	or `clone` command.  _<path>_ specifies which
> >=20
> >  	path to use to create the branch or tag and should match the pattern
> >  	on the left-hand side of one of the configured branches or tags
> >  	refspecs.  You can see these refspecs with the commands
> > =20
> >  +
> >=20
> > -	git config --get-all svn-remote.<name>.branches
> > -	git config --get-all svn-remote.<name>.tags
> > +[synopsis]
> > +git config --get-all svn-remote.<name>.branches
> > +git config --get-all svn-remote.<name>.tags
>=20
> Hmph.  Right below under --commit-url (below), "git config --get-all
> svn-remote.<name>.commiturl" is left as an indented literal paragraph.
>=20

These are typical synopsis sections where a placeholder is present. Will mo=
ve=20
them to synopsis paragraph and remove the indentation.

> >  +
> >=20
> > -where <name> is the name of the SVN repository as specified by the -R=
=20
option to
> > -'init' (or "svn" by default).
> > +where _<name>_ is the name of the SVN repository as specified by the `=
=2DR`=20
option
> > to +`init` (or "svn" by default).
> >=20
> > ---username;;
> > +`--username`;;
> >=20
> >  	Specify the SVN username to perform the commit as.  This option=20
overrides
> >=20
> > -	the 'username' configuration property.
> > +	the `username` configuration property.
> >=20
> > ---commit-url;;
> > +`--commit-url`;;
> >=20
> >  	Use the specified URL to connect to the destination Subversion
> >  	repository.  This is useful in cases where the source SVN
> >  	repository is read-only.  This option overrides configuration
> >=20
> > -	property 'commiturl'.
> > +	property `commiturl`.
> >=20
> >  +
> > =20
> >  	git config --get-all svn-remote.<name>.commiturl
> > =20
> >  +
>=20
> Because these are concrete example commands rather than command
> synopses, and because the Asciidoctor SynopsisBlock filter omits "."
> from its token pattern, using a listing block or indented literal
> paragraph here avoids backend differences and matches what --commit-url
> has here.

I disagree with the "concrete example commands" argument. On the contrary, =
the=20
<name> placeholder tells us these are synopsis. So, they need a [synopsis]=
=20
paragraph.

As for the output formatting difference, this is a bug in the asciidoctor=20
backend filter that needs fixing. Thank your for reporting it.

>=20
> > --m <msg>;;
> > ---message=3D<msg>;;
> > -	Use the given `msg` as the commit message. This option
> > +`-m <msg>`;;
> > +`--message=3D<msg>`;;
> > +	Use `<msg>` as the commit message. This option
> >=20
> >  	disables the `--edit` option.
>=20
> Shouldn't this be "Use _<msg>_ as the commit message.", to match the use
> of _<filename>_ in the description ...

Yes, of course.=20

>=20
> > --F <filename>;;
> > ---file=3D<filename>;;
> > -	Take the commit message from the given file. This option
> > +`-F <filename>`;;
> > +`--file=3D<filename>`;;
> > +	Take the commit message from the file _<filename>_. This option
> >=20
> >  	disables the `--edit` option.
>=20
> ... for `-F <filename>` here?
>=20
> > +`reset`::
> > +	Undo the effects of `fetch` back to the specified revision.
> > +	This allows you to re-`fetch` an SVN revision.  Normally the
> > +	contents of an SVN revision should never change and `reset`
> > ...
> > +Only the rev_map and `refs/remotes/git-svn` are changed (see
> > +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for=
=20
details).
>=20
> Here, we should lose the backslash like the other one, right?

True.

>=20
> > +`-r <arg>`::
> > +`--revision <arg>`::
> > +	Fetch the given revision range for partial/cauterized history.
> > +	Only used with the `fetch` command.
> >=20
> >  +
> >=20
> > -This allows revision ranges for partial/cauterized history
> > -to be supported.  $NUMBER, $NUMBER1:$NUMBER2 (numeric ranges),
> > -$NUMBER:HEAD, and BASE:$NUMBER are all supported.
> > +`<rev-num>`, `<rev-num-1>:<rev-num-2>` (numeric ranges),
> > +`<rev-num>:HEAD`, and `BASE:<rev-num>` are all supported.
>=20
> "`<rev-num>`" -> "_<rev-num>_"?

OK, though semantically, this is one is part of a list of available formats=
=20
which use the backtick format.


