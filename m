Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820686;
	b=FlVUEEUolCrem0CU3GkiBx0mZj9iJADMDWH/Pws6vYpUopLUQI2Ot4hrhDNVMfDt4sTi
	 op767VUCDrYQpg95uUajiqeYydn1YiY49BiEmQKU8f1LnvDT4KQvzpH5hhorKfu4/NU6/
	 yeaYzFoIxczXa8K58yw2k19AnslZnwOVkHYihV+DeRjySRojyXuO5Ap0XU5brDB5d01EJ
	 kPF0fXwFEkfXW3QIrBdgIDASERFiM0c5EOdSfg2okofIpz7eaPQgHhMiqvyJxI4tPDVXZ
	 eTKRlnGeUxu6Wbr4bxw0UGeC5rGqBkBU7g8/WwR1+BimLvj74KJDpM6i7eztCQfe7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HYup570T9q2vHx6SC9GKd7KCsYI+nqSIJN/oUIKZI1Q=;
	b=krdLYnxxtQsnKwL05GTtM0zk4FqHTcQgiobFFktZfICuesJybe/9oWGBP6+Tpo16dKXp
	 LwQ6WTWjCK00Y5EDdoOigGXNbHUaMUblyLEoWe4mpHkHmOLFYK5WV/BpwyCllXFbbAEu1
	 QOfrjumVAEmicvl5UKGsZjN3r1/AeGwnBrGG59VKfZNi3Rmm9p0ZlYdOOfv/YUWxkMwLd
	 rbc1OAauV518T5RbUCYT9r7QUczAs2+rSrmdtB6VCuOqp40gfJS/IhXA8exDrh4uwvnIz
	 HMt6K5t433/j1VS34cA1HTL++TJspq6W2DZgPy2+sBO0Twb49uRhKLbR6ArngzQsXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LAOD5LSl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=23ykbmIs;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1BA606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LAOD5LSl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=23ykbmIs
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id B4E261D000D0
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:38:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 20 Dec 2026 21:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797820685;
	 x=1797907085; bh=HYup570T9q2vHx6SC9GKd7KCsYI+nqSIJN/oUIKZI1Q=; b=
	LAOD5LSle460fhAYhE75hrg6tVP5yWFSrbHd6njyLG3rhtCBen3IpAoQIfhahEkl
	wfAlEfZFQu7PvzjgkyqKmlnQ7ovMELe41SxVOylHxmov9NY2aifMSWvxHh5leeQA
	r6X0dKCGs5fqJMYnDIBq3HiBseO1deeV8xqySt0Zihq5FZjwPW2rC4Tl4IoN1tYr
	7oBzbyQlVn3W3LELTaDkgIZ3erU6q2GnXJg+t1krXgG56pMMnSFmBZYyjtVUcejn
	C0jttArfgci7Zvi+0c2yvBIqcQj/IQFLMwzd0wUnNu52RUv+w6c5psNfrHYcH2Fj
	CT21qL3bb/s6UmrA9b3qWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797820685; x=
	1797907085; bh=HYup570T9q2vHx6SC9GKd7KCsYI+nqSIJN/oUIKZI1Q=; b=2
	3ykbmIs2Z0J7gDwLA1a+zRh8eH+ndb9JwSy0QXBfv5pivDHO6WODCAjjtppH/bxU
	97UoMZuqQkuppZerTSrxcOtjpPVqNQBiG9eLgqMHSNQuGOewSXuPN0fYgQcsA4RX
	nNiu1u1akXVmvoJQfENgKiXa16JYCmKgi8EV/r099myKfkAJ/2KH+M2ZplVW9DZI
	DWVy3jAJw5h98VdmwBGn5HzCMzuuNtDRMZbBpUN0UmHaEt+hXBlnGeSNrrGW52Ij
	EC+lgRBv5nuF6ZzrSUd+fFnZxZkJh1+tKBmWNgPxMunajBmDjT/fbuLTSaZK58vm
	qE1ej72JbmJFFmCR5U8ag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797820685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f0cb6ZSZq2pyXPqSpbeqjaM5DZF2SC3Obit5UD39Kfs3DQ1
	fmwocl5y+8rTsf1uRbacp4B4YoNhEKIf7tB/I6bb6Wq1NBKTeO81Ia8i0ArAGujq
	oH4NpNhrK+2tEnXEcKV+L/psM3m4lTIps3dOCsuWjTwterx7RLvxK8T1jXX0xuH7
	ClzeF3MnCMOUYaknLwojc5Mgk/w+OdY9Vw2P8GWtgZ20D3t+f5no1B30OshKAcm+
	BdGUzfJwaGsc/MLSqHB4nfIxDqOi4e26+xT4v6an6foYx2FSPabMsdjVy5vkw/gl
	YpL6NT/OIQupZbGXbfo3+7xSg9QBoIjCNto/K8w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:Y9hzxZN1MOV1S4pSOzdgxy56CwVJQwhEg7psAj+Xz/4=:7z+IYD9BWwwQFbyXU4qY0yxUoTIKCeCtLvQNlRzyzR0=;
X-ME-Sender: <xms:DZEoayX-oB2etGcT8CWdoB8_hGs5phu4WTaVx7CPwnaftvHgPbh8HQ>
    <xme:DZEoa1k0LAUzqgLxqy5OkbzR-vAEgOQxP2-pgW6M-8mdOUGi7KGq1D6XID0wNl9m6
    loKTkCmru-nbBrTcc4AMGkdbZTM5ZPHWA9_nToLrDVmwKbEb5v-S9Q>
X-ME-Received: <xmr:DZEoa7ZN0MizPw3fPIBez4k_FTqVfeQkaaKdllN3M1x4i6Z0y_8uvYWqk_LC-vfHiOoNJb_VulfUPze6iP60K1gAPpnlffijiw>
X-ME-Proxy-Cause: dmFkZTFrJMvubpYyb4fK9iGb0IL0II65+1qEFmbY9oy72I/s4vfgnSzNqpgTeKj82WjuX7
    vF6bA+t1awzWITWavTi8ooVOpR5E7LydTaDBuc3+6lhFsCDVSmNJIn5cQApmM+0PEBb7zK
    onrlWAqe0U5f7jU9Fg4oPeL9nv3a5mR7HpgoFUXatHwjVhmUF3G836CU+QWx9Vb+TE3ejK
    qT/Rft98BaQsmqpxXUOw46gp40uqZVExpOf2IXhwqEoVyOirDujeCiN8oLVTREJ8zj2l4C
    yfF+mdL5kboiTmIAXzs0qtdGhoJ1hSBc3q58SI6wtHR+EEHX65sIqYNslL9BwW4hkfxhHt
    cJzJq9nH1CUwU5l4j8sVavyEaQkrTc0jz9KnZoAwucVNv3kqAwbSVqRIGdvoCCCr0cLTGQ
    xivD00v9WeK35e9kx7nBcUFC+7NkiBhZBvmeTaOWU/MW2E7ddxXfwTR3SSvD6VkwbT7PUw
    1dd7PcuDoNSfAK9uaWIkiYxFs4Pqe6I9puYNd8rO+UrtRroOOKnGNMkSrqAwtvW2pxK1P6
    H2ZAQYFHa4u4lPU7yowDdRuiibNf4cxmqqtAZi22y/tVk9QxuJddEQfPd0PedViLc4hDk4
    f5Ew3M4cmtyClDpBwyago9f08+I0IwuROEmTCKZ+zYMIS/FFHghCYUeWvrwg
X-ME-Proxy: <xmx:DZEoa4OoavcT44EmZfmEOFY217SO4vf9864YhZS9MSsuFvLVtV0U8g>
    <xmx:DZEoa4an1MuyQvba1hIydUA7XgsY1o1SNElo61kZn2ymJYyOzy6nAQ>
    <xmx:DZEoa-0FLMpntSdc6_JZDQ_doIfspFrn4VgtwdwQ5NrSHbjuZRcfqg>
    <xmx:DZEoa2eHeCaYuBp9CUVVkQlI_QAZsGibI1VPVOBKTNnsim23sUgllA>
    <xmx:DZEoaxZOEnXkFHD6Z1wCdpbM_U6iQur-SkjjpnroA-v11k7CcV1zJtHX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 21:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v3 2/4] doc: git-svn: move existing configuration
 options in config/svn.adoc
In-Reply-To: <8d709e64032efe5c68e2714d5a35158d8155f0b7.1797801887.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 20 Dec 2026
	21:24:45 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
	<8d709e64032efe5c68e2714d5a35158d8155f0b7.1797801887.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 11:38:03 +0900
Message-ID: <xmqq5wwnqrxw.fsf@gitster.g>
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

> From: Jean-Noël Avila <jn.avila@free.fr>
>
> The configuration options of git-svn are not treated like the
> configuration options of other commands: they are not listed in
> config.adoc and they are not documented in a dedicated file.
>
> Create Documentation/config/svn.adoc, include it from config.adoc, and
> move the descriptions of the svn.* and svn-remote.<name>.* options
> there, expanding the ones that were only mentioned with a "config key:"
> line in git-svn.adoc so that they are fully described in
> git-config(1).  git-svn.adoc now includes config/svn.adoc from its
> CONFIGURATION section instead of carrying its own copy.
>
> This is not yet an attempt to document every configuration variable
> read by git-svn.perl and perl/Git/SVN.pm; options such as svn.repack,
> svn.localtime and svn-remote.<name>.url remain undocumented for now.
>
> Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
> ---

Sorting the entries alphabetically in Documentation/config/svn.adoc
looks much cleaner in v3.  There are still a couple of points from v2
and one small placeholder glitch to sort out.

> diff --git a/Documentation/config/svn.adoc b/Documentation/config/svn.adoc
> new file mode 100644
> index 0000000000..7e78f636fa
> --- /dev/null
> +++ b/Documentation/config/svn.adoc
> @@ -0,0 +1,177 @@
> +`svn.addAuthorFrom`::
> +	Append a `From:` line based on the Git commit's author string when
> +	committing to SVN from Git (as part of `set-tree` or `dcommit`
> +	operations), if the existing log message doesn't already have a `From:`
> +	or `Signed-off-by` trailer.  Using this together with `svn.useLogAuthor`
> +	will retrieve a valid author string for all commits.
> +
> +`svn.authorsfile`::

Shouldn't this be "svn.authorsFile" with capitalized 'F'?

> +	Specify the path to the authors file used to map SVN committer names to
> +	Git author identities.  The file uses the same syntax as `git cvsimport`,
> +	with an optional empty email address written as `<>`.  If set and `git svn`
> +	encounters an SVN committer name not present in the file, the operation
> +	is aborted until the entry is added.
> +
> +`svn.authorsProg`::
> +	Specify a program to execute for each SVN committer name not found in
> +	the authors file.  The committer name is passed as the first argument;
> +	the program must return a single line of the form "`<name> <<email>>`" or
> +	"`<name> <>`", which is treated as if it were an entry in the authors
> +	file.
> ++
> +Due to historical reasons a relative _<program>_ is first searched relative
> +to the current directory for `init` and `clone` and relative to the root
> +of the working tree for `fetch`. If _<program>_ is not found, it is
> +searched like any other command in `$PATH`.

In Documentation/git-svn.adoc, --authors-prog=<program> defines the
placeholder <program>, so "_<program>_" made sense there.  Here the
config key header has no placeholder and the first paragraph talks about
"a program" / "the program", so "_<program>_" appears out of nowhere.
Writing "a relative path" (or "a relative program path") and "If the
program is not found" might read more smoothly.  The first part could
introduce it like this

        Specify a _<program>_ to execute ...

and that might work better.  I dunno.

> +`svn.edit`::
> +	Open an editor for the commit message before committing to SVN.
> +	This is off by default for commit objects and forced on when
> +	committing tree objects.  Used with the `dcommit`, `set-tree` and
> +	`commit-diff` commands.

When this file is included in git-config(1), entries like svn.edit,
svn.findcopiesharder, svn.l, svn.rmdir, svn.addAuthorFrom, and
svn.useLogAuthor name git-svn subcommands (dcommit, set-tree,
commit-diff) without mentioning or linking linkgit:git-svn[1].  Adding a
linkgit:git-svn[1] reference where those subcommands appear (or in a
brief note) would give git-config(1) readers the missing context.

> +`svn.noMetadata`::
> +`svn-remote.<name>.noMetadata`::
> +	Remove the `git-svn-id:` lines at the end of every commit.
> ...
> +filter-repo also allows reformatting of metadata for ease-of-reading
> +and rewriting authorship info for non-"svn.authorsFile" users.

Should this be `svn.authorsFile` inside back quotes?

> diff --git a/Documentation/git-svn.adoc b/Documentation/git-svn.adoc
> index 899881e29c..3a5185de9c 100644
> --- a/Documentation/git-svn.adoc
> +++ b/Documentation/git-svn.adoc
> @@ -1072,6 +972,19 @@ with different name spaces.  For example:
>  CONFIGURATION
>  -------------
>  
> +include::includes/cmd-config-section-all.adoc[]
> +
> +include::config/svn.adoc[]
> +
> +Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
> +options all affect the metadata generated and used by `git svn`; they
> +*must* be set in the configuration file before any history is imported
> +and these settings should never be changed once they are set.
> +
> +Additionally, only one of these options can be used per svn-remote
> +section because they affect the `git-svn-id:` metadata line, except
> +for `rewriteRoot` and `rewriteUUID` which can be used together.
> +
>  `git svn` stores [svn-remote] configuration information in the
>  repository `$GIT_DIR/config` file.  It is similar the core Git
>  [remote] sections except `fetch` keys do not accept glob

Two issues here, one from v2 and one affecting git-config(1).

 (1) cmd-config-section-all.adoc states that everything below it in this
     section comes from git-config(1), which makes the placement above
     the "Since the noMetadata..." paragraphs and the "[svn-remote]"
     guide inaccurate.  Moving the "[svn-remote]" section above
     cmd-config-section-all.adoc (or into its own subsection) would make
     that boilerplate true.

 (2) because the "Since the noMetadata..." and "Additionally, only one
     of these options..." paragraphs stay in git-svn.adoc instead of
     config/svn.adoc, a user reading git-config(1) does not learn that
     those five options must be set before any history is imported, must
     never be changed afterwards, and are mutually exclusive per
     svn-remote section.  Putting those warnings into config/svn.adoc
     (or summarizing them on the relevant keys) would keep both manpages
     complete, and wrapping the long "Since the noMetadata..." line to
     ~72 columns would tidy it up too.

