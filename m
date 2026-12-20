Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798648;
	b=JWCJYM5/07f95a5lcLdQLQZZ+fImT9OV3uru7JVXfk7GIAeKFridzmOQw9bbB+bj2MZH
	 Y3+s1EnmKEVd0HYUT1JtY7ToYVKcC3qyDsii5Fo2t1KdXbH/r7amiUOKkpUKz4mHggeTc
	 plZUibWkKXCS71Lg2momOJPD6cIqPoWyu5Yv0HpXgox3hdpDCgMUHleb9yaWolOY8/lb3
	 Ce03XEDhAwbt7YUmi18LuQ+IBPp9TN5kqs5xR0cg5/NowT+lRpL5YORFav6QUC9CFkTGS
	 mDsVYL69p4yC3dRReUHeOSvh/rIPCQqujmNf64EJxpaoB2UZsi+QkjcvW5ibReG38FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798648;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AIRK5xQi622y30TwoyJQmsWyEAS82B5AlMsggdBeDFg=;
	b=in+2hNaSwJUtW6i4I01e7ZRXsxYaoAuDLs59rfTPij0v1oLM+dBMLHP1PXiw80Qn3pXx
	 inP3JmZUmBVQ52/LF6h+y1I047EeFd68pcAm/GJ6op/1RVyYATYrNGAjOgugvls4p6oeI
	 svsdOqO2ixM28wG426ERTQMW0StPmSRJT8kdBck0RFa4pglkxcLJNYrecMKTbaz0JMYbC
	 0o2+FbOqCCvOBFlpLgSf4+dHCD5dpQhhFh9kK/GpHo6P9KwIgBzspo+LWD98JAt4heZHL
	 PahdgsYR6IUvDTsMisPw/c0x6uH8aq+r1YejxeSNBDqBHjPXpJ3CkMZkAmF2RZeKg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=uYdWQb1k;
	arc=none smtp.remote-ip=212.27.42.2
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB966606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB966606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=uYdWQb1k
Received: from piment-oiseau.localnet (unknown [IPv6:2a01:e0a:1169:f360:6ebe:9fef:71c6:8f8])
	(Authenticated sender: jn.avila@free.fr)
	by smtp2-g21.free.fr (Postfix) with ESMTPSA id 34E7D2003C3;
	Sun, 20 Dec 2026 21:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797798644;
	bh=XjkUuoexCEwYAF5mGxH/xCACjzIu+l/bBj/D8YeoG3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uYdWQb1kewOHOGnpeXSTSdUfcTtCGkMEuOvWTlMBpMYVdbUfgYQy0Qt4JhW6RknvQ
	 lYl6gMC81dOlRWQu2JkeTPeCjHsGSoCuCsuadd/bkPhPnZvX1ZW0bGtWspSjnd5YEo
	 1vrkzv18/33czJFOSUm5A+jEv3tzdpIvUZsU8hgMb+zLP94heWgN9mpacONa8dRIzs
	 dmdoKLAqso3udZkU8V/DYyzMG2NHFwqlPA0Hw7vGeh9rN3VvyBAOBdT6+knojBUfel
	 TB3WivNREQh/DmC0DOvrhBunZwNvrL3euqwk6h0itPMD60TkEpfXhV8BDuxmBgFyMU
	 aIEsYLTlbkJxg==
From: =?UTF-8?B?SmVhbi1Ob8OrbA==?= AVILA <jn.avila@free.fr>
To:
 =?UTF-8?B?SmVhbi1Ob8OrbA==?= Avila via GitGitGadget <gitgitgadget@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2 1/4] doc: apply synopsis style conversion with git-svn
Date: Sun, 20 Dec 2026 21:30:41 +0100
Message-ID: <HSq0hNLbRRihf3SnpDuBqA@free.fr>
In-Reply-To: <xmqqjyljuklw.fsf@gitster.g>
References:
 <pull.2324.git.1795556940.gitgitgadget@gmail.com>
 <55175c4b155c4f865ad9feaa044c9e836eaac044.1796588791.git.gitgitgadget@gmail.com>
 <xmqqjyljuklw.fsf@gitster.g>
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

Le mercredi 9 d=C3=A9cembre 2026, 05:46:35 heure normale d=E2=80=99Europe c=
entrale Junio C=20
Hamano a =C3=A9crit :
> "Jean-No=C3=ABl Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:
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
> > +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for=
=20
details).
>=20
> Don't we need to lose the backslash before "**", as this path string is
> now inside a pair of backquotes?  [PATCH 2/4] has this change:
>=20
> +`svn-remote.<name>.noMetadata`::
> +	Remove the `git-svn-id:` lines at the end of every commit.
> ++
> +This option can only be used for one-shot imports as `git svn`
> +will not be able to fetch again without metadata. Additionally,
> +if you lose your `$GIT_DIR/svn/**/.rev_map.*` files, `git svn` will not
> +be able to rebuild them.
> ...
> -`svn-remote.<name>.noMetadata`::
> -	Remove the `git-svn-id:` lines at the end of every commit.
> -+
> -This option can only be used for one-shot imports as `git svn`
> -will not be able to fetch again without metadata. Additionally,
> -if you lose your `$GIT_DIR/svn/\**/.rev_map.*` files, `git svn` will not
> -be able to rebuild them.
>=20
> which moved the block around, the literals were already using backquotes
> around them and the quoting style did not change, yet "**/.rev_map.*"
> lost a backslash before it.
>=20

That's right, the external filter of the backticked inlines no longer honor=
s=20
any sign of asciidoc formatting, so we do not need to escape anything.
Will do.





