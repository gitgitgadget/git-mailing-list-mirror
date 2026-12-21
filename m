Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819486;
	b=U8XyL7SpFdYGTrZXk06rXxwgxAQ9EcaaVmwKLJjJkMUGijzpy3etYxHUVGW9P9EEaVfa
	 DGrvIm01TLJegahj4iCupNr7U3pEltlu08d1MzwDeroRuIknIVz1xZ2EziDu316Qn70SF
	 PTwr0jTxlnfI5aT4LNm6dtmuF/pDIjpgZl+U1M8yqpI8jBV46Px+qLhCLxcSCfkN8jKMY
	 PRGfQ0W5pBOnBBx7VDyfM10lqIjgGmgI88bvuSuF3nSV3EnluXg7hN60pYRz9of7gkVt+
	 cpA0P62qe/4SfdvrsZox3gh41ZzgYPqrlO3DwKhaN69GFVkO6lZ+5apCAOxLqGDhUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gvtT8nRitQ4OeUlVmis4ck7BFScgjiYBP074msb2dJA=;
	b=WgktABKVwm6n5BvdV3g8cbN0YSWgJKIhgU7599zOgD2apvRwEzdGQAKukCXoIgXD6jTy
	 vnJHxOz0H+jXs1uAsLDo+m60BtY3gclLGUZIPlQg59oTbRT9FPBrja9Iwc/di5fJnyAVZ
	 +bANH5SrJDKPngcZc3HKp2kecdd2LaZCl3qdGrYq12SQWmfktoBuNzO3iUZMqqIDIoVQB
	 UuaccFqbH8Uxs7SBY7Ab/SLeE8V+4LErjCeQdEqbSXHuuEYcbww0vpMbMRIaRr3j2lh+N
	 QDjaO3XcYpQjuBidJtwV4pxOJzo8hlt1xGiC+aKKJm9YJRtJllFZoTIJd2qWuoauIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nVq7QlW8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kT1ou5vs;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648AA606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nVq7QlW8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kT1ou5vs
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 937D21D000F8
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:18:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 21:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797819485;
	 x=1797905885; bh=gvtT8nRitQ4OeUlVmis4ck7BFScgjiYBP074msb2dJA=; b=
	nVq7QlW8olxr9kNCNvjVyHELxIvMXfIV4Qgp5M1oUAgzOQ83UXinewtJjvODMjwV
	o/E/5qZkjBJ2MNZjsbi3JferPAi7t82nTC6d8qIk07ZpkCYsVGT1tnnydm85WPIi
	5AZ4zzWLpKWkdc3g/S3LcKH62H7W4rJdfgWBaYDzfnN0RSFx030Jnwve200WaXvM
	iLV1gsJdyAU0phsd4EZk2S3dqAPeMreWdmeD77LbIknHKMsU7Il4ML6AcSfng66e
	mK36FpJlAAVE9t9wgDKUq88mvnY0zfe2A0vK3HMMhnjfi/WoFAZ1/pDi9SPPrOQL
	BYb8rcvHuf9yB36SWQCDXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797819485; x=
	1797905885; bh=gvtT8nRitQ4OeUlVmis4ck7BFScgjiYBP074msb2dJA=; b=k
	T1ou5vsLiZtsLUuHsItd2+60N9AeC9EppZyJoR/OJLhBgXBx0+B0VGzBHtxr2sdm
	3QWQWqqM7yw0thyq85BWb7IGnUQv7s58hJwCftYPDZJuE0j9II6IWe85xcSh1ilO
	Kw/3RWyM6IY1MYr4SDfxTLkM/w7WbnYt+34QYsYLJPM3uzn8sBrCdaA/XV50dE1C
	Z0r8JvK1whQnwlKXYBvuaYo7RAytuTCJnJft8nC8SFiQGlDXQ6SzKawpgFPpGGZi
	Vja4jJCXoEH7gBVItUERIqOkgAN4Z3vK6O7ydr+jFoG0IVANjUlNZUINoF4vzpdg
	bW/klM+XpIuLepp60Tt8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797819485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GZFKOQ7ksXiXOa0yK3K8WblNzM4YZNEWtYH6xZD3uWlhGwZ
	JKftUHtm52EM7m1UQoncyQrknWqP478GWJaKXIbmFmE64E2KC9yWV6reh0aJZmee
	0YGpvjKJrxqBHmfW2fsFt9o+m8rQfkoGl/bsp1QAA8G25yiqLeOwJ3jzwAveGIUR
	Nw5pqQXhoA5zK4j+kHhgyA9BPkVf6I8HqgjhkWe/U2s6Ark4Ze2gDZ2lqkr9pQ5S
	Vx0Untmy54ewdmXskX8FHcoIVIuxpjHP0BmdpHoAFOA0OwChjxU24aExLjJKZuiF
	URsu4zvbqxDJC3sRK4/KPttxCKCIcRzxuagS7yg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:Ksz5d+iW1CTMDsRKd2h3ES4K2pO2kIXEbAyFJQpl03k=:uOb+SZCruH705hRfEua9pg4SBYbl7NFozoJgIAC2ssc=;
X-ME-Sender: <xms:XYwoa6CfPvKBUfUndpz_WTk4oGXNZU0pUR-ZdD7gxzXBSQ7vyIZHzA>
    <xme:XYwoa7h3wrJLPwhhy9CY-nTqUyu9Lln7RKfchZ2hryLS0W2MP4p613Big2pmtgQ0m
    tgR5tOlgI5eqqH-bWjuGmrqba2kuMG6aN0677_-8miZDNYosCI>
X-ME-Received: <xmr:XYwoaylX5i-ESLJe1VbQ8TZvepqj5_KbGS3g2bIr__WbrWtjjusPJQNTmF184SQtjVeKZ32Ic5jhzKrbuCTm4I2OwduVQN-Btw>
X-ME-Proxy-Cause: dmFkZTGhAHXFWbdL8NBUxKILchwoXtInw3LSCXWROwbe9Nm1PuXKgNF4noUv4APRwosKl8
    gjEjjQlQAl/xJlW/Cr0ROhtRDCCcI5Q6FEUlOQtiFX+fm5CJjkYU86Xe9Cr16hosK6jND7
    ZobouesPkH7s8RoLG/UPkEvotLH6mIX0VN0vyggSgq3+LKT33jpb0iBA3RFEmkCFTA7xSF
    628cc2wX3iz+55VbIj9ZWzJAvUJkYINPOJqZP9K0FuYlZECjc8MyRMhoEniu+lRNc6H6n+
    41vRssno6cH0q/wKMCsPmaQODH1Cg9hmm4KcLiqprjXjwY/fHNeE/28Hb67pnlZ2zMiAaY
    gRLewD10HCaViJ1pRJnwdXEXt0I8fKj6Bb/bCLvZte2yJInpubOsRRjbCp3xwjLvkC58MT
    tIZTl01OC9G6w0J7Fz+hwKMd5rgXNDJcsZaaSNQncJAM2OeR11SB6gN5BiI791Pw7E63vp
    4P4H+klk+tU0d7HRfd4Je/at0yOI5MyEM7dLKlHcS+eD66NRRwFAgtT2qdw7n/7+uZwFxu
    8bSijmxdSA6lP5HgwbISu8eaMcZ7ts9l7cypNGz+v4afM7v2ZLxTVPlLoj6rplsd7BBsK4
    F8D4B4Yyaiy45ktmT0hrchykO8lohgb1UcMletIH/DTxUrS5MRoBzIQspy4Q
X-ME-Proxy: <xmx:XYwoa3oAThg4z_BvsLjs2jx3TOku9XvakSFMB5M2ggbAMvK5_llaEg>
    <xmx:XYwoa7EFXVejdwI67iCylJV6OB--hfEtP85oYkVo6lE5WWvDrwtv9g>
    <xmx:XYwoazzAetFYo0KC_ZeiWjTjSwBrIsUmen3-8iSvn-Y2BR7Rc27QJg>
    <xmx:XYwoawrVNEH1f1Ua6yhWICCpCNnn55bHpDbZXnTHzoPssT76DNY21g>
    <xmx:XYwoa9lOoCfZyb0oIuM-LymbJnMkzbk_y8BIGYpo6RWcSPCZ863JX_b5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 21:18:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v3 1/4] doc: apply synopsis style conversion with git-svn
In-Reply-To: <d0895f9f4c05c9a0efbbd2686f4600b65004ed9c.1797801887.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 20 Dec 2026
	21:24:44 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
	<d0895f9f4c05c9a0efbbd2686f4600b65004ed9c.1797801887.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 11:18:03 +0900
Message-ID: <xmqqa4lzqsv8.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Subject: Re: [PATCH v3 1/4] doc: apply synopsis style conversion with git-svn

Compared with 3/4 and 4/4, which are

  doc: convert git-fast-import.adoc to synopsis style
  doc: convert git-fast-export.adoc to synopsis style

perhaps a title

  Subject: [PATCH v3 1/4] doc: convert git-svn.adoc to synopsis style

would sound better?

> -'fetch'::
> +`fetch`::
>  	Fetch unfetched revisions from the Subversion remote we are
>  	tracking.  The name of the [svn-remote "..."] section in the
> -	$GIT_DIR/config file may be specified as an optional
> +	`$GIT_DIR/config` file may be specified as an optional
>  	command-line argument.
>  +
>  This automatically updates the rev_map if needed (see
> -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
> +`$GIT_DIR/svn/**/.rev_map.*` in the <<FILES,FILES>> section below for details).

This one correctly loses the backslash while the surrounding quotes are
converted from single- to back-quotes.

There are five occurrences of "GIT_DIR/svn/\**" in the file.  This one
is the first of them.

129:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
242:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
527:'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
763:if you lose your '$GIT_DIR/svn/\**/.rev_map.*' files, 'git svn' will not
1142:$GIT_DIR/svn/\**/.rev_map.*::

The second and the third ones appear under `rebase`:: and `reset`::;
their quotes are converted but still have backslash (see below).

> +`rebase`::
> +	Fetch revisions from the SVN parent of the current HEAD
> +	and rebase the current (uncommitted to SVN) work against it.
> ...
>  This automatically updates the rev_map if needed (see
> -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
> +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).

Here, we should lose the backslash like the other one, right?

> -	If more than one --branches (or --tags) option was given to the 'init'
> -	or 'clone' command, you must provide the location of the branch (or
> -	tag) you wish to create in the SVN repository.  <path> specifies which
> +	Specify the location of the branch (or tag) you wish to create in
> +	the SVN repository.  This is required if more than one `--branches`
> +	(or `--tags`) option was given to the `init`
> +	or `clone` command.  _<path>_ specifies which
>  	path to use to create the branch or tag and should match the pattern
>  	on the left-hand side of one of the configured branches or tags
>  	refspecs.  You can see these refspecs with the commands
>  +
> -	git config --get-all svn-remote.<name>.branches
> -	git config --get-all svn-remote.<name>.tags
> +[synopsis]
> +git config --get-all svn-remote.<name>.branches
> +git config --get-all svn-remote.<name>.tags

Hmph.  Right below under --commit-url (below), "git config --get-all
svn-remote.<name>.commiturl" is left as an indented literal paragraph.

>  +
> -where <name> is the name of the SVN repository as specified by the -R option to
> -'init' (or "svn" by default).
> +where _<name>_ is the name of the SVN repository as specified by the `-R` option to
> +`init` (or "svn" by default).
>  
> ---username;;
> +`--username`;;
>  	Specify the SVN username to perform the commit as.  This option overrides
> -	the 'username' configuration property.
> +	the `username` configuration property.
>  
> ---commit-url;;
> +`--commit-url`;;
>  	Use the specified URL to connect to the destination Subversion
>  	repository.  This is useful in cases where the source SVN
>  	repository is read-only.  This option overrides configuration
> -	property 'commiturl'.
> +	property `commiturl`.
>  +
>  	git config --get-all svn-remote.<name>.commiturl
>  +

Because these are concrete example commands rather than command
synopses, and because the Asciidoctor SynopsisBlock filter omits "."
from its token pattern, using a listing block or indented literal
paragraph here avoids backend differences and matches what --commit-url
has here.


> --m <msg>;;
> ---message=<msg>;;
> -	Use the given `msg` as the commit message. This option
> +`-m <msg>`;;
> +`--message=<msg>`;;
> +	Use `<msg>` as the commit message. This option
>  	disables the `--edit` option.

Shouldn't this be "Use _<msg>_ as the commit message.", to match the use
of _<filename>_ in the description ...

>  
> --F <filename>;;
> ---file=<filename>;;
> -	Take the commit message from the given file. This option
> +`-F <filename>`;;
> +`--file=<filename>`;;
> +	Take the commit message from the file _<filename>_. This option
>  	disables the `--edit` option.

... for `-F <filename>` here?


> +`reset`::
> +	Undo the effects of `fetch` back to the specified revision.
> +	This allows you to re-`fetch` an SVN revision.  Normally the
> +	contents of an SVN revision should never change and `reset`
> ...
> +Only the rev_map and `refs/remotes/git-svn` are changed (see
> +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).

Here, we should lose the backslash like the other one, right?

> +`-r <arg>`::
> +`--revision <arg>`::
> +	Fetch the given revision range for partial/cauterized history.
> +	Only used with the `fetch` command.
>  +
> -This allows revision ranges for partial/cauterized history
> -to be supported.  $NUMBER, $NUMBER1:$NUMBER2 (numeric ranges),
> -$NUMBER:HEAD, and BASE:$NUMBER are all supported.
> +`<rev-num>`, `<rev-num-1>:<rev-num-2>` (numeric ranges),
> +`<rev-num>:HEAD`, and `BASE:<rev-num>` are all supported.

"`<rev-num>`" -> "_<rev-num>_"?

