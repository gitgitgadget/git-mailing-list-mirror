Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568128;
	b=DpQYdEAN2y5zWOVI46jLnRWdwGY0erk+e/bXF8dFOW3BYiVR/utHbbfsIPWhXz8nERFJ
	 abCmdOprFtJc5t6rf6zKvZZ557y5GXnpwiVKA8KJgtyka6dSc8m2bB4zqbRsQ5JSzCWLJ
	 GfeKkqOa8T1SFDf/sO1I+ZamcaATVpyAdDn3M2ty5ZLfxnQWg7/1J8nzikeFidsdXSzGx
	 Y/L/HOlSl7wE/Moax09CJvbk7mStL4j3GbI/sX7DvY786SUzIS7J30SS7RuOn3J8HhLCe
	 hlICnCjJoI9LKL1ayXIPbXx8eBT3T0Uz2mkSwZZXQvM+x1g5zl2er/IurcEHGuwnr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=hFlBUI1LaN2nsYfzxDw6QcSupRYM3aDvA/HFeLupMuU=;
	b=lplY6ZRxPFEGv8Fl9zP7EnEEeGEPsR9uDeJbZ8et5ZnVCiEBTPBuSYHdCOM/Nf4wqMIW
	 D2C7LBgkdGlh6WkuXmM2aNvpcDLFIZlnWA/Md9Hz0B7bXxskIYLTCZdafcZ0tq3xGfN6D
	 BIjNAVYoWO+l14K84Sl3EdkGcCHH+VuxY6vsOO4EW7a+J1n3n6KKvwJBBc3cGnoLWFiYT
	 bVmqg2blrQ0txWHeOlY6PbB2Wz2QJJomCxmZh/GvFAFSiAIHWnfGf4QOwwArhCuGDozbb
	 gBkFhfFpd/rQyKBcfoamak9CrvouMd8Iuks0rmwq67zOy5zJEh5LvUlakxAWE+GMRSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFJGhdB1;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA87606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 18:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFJGhdB1
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8686f509cc1so540405a34.0
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 10:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798568126; x=1799172926; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hFlBUI1LaN2nsYfzxDw6QcSupRYM3aDvA/HFeLupMuU=;
        b=mFJGhdB16mVFNH+N9DmwuhrLsw4lDj1n60lihp6qvmR66k8le6iOXK+HzFZJ4cIDzN
         XI3T1CBBpofP+JQDAGeYekb+fNs4SQJcuV5KUdSsjPrJ7Oa4PFYq68OMwZkblxdW1T6g
         wO7/SHWmCq7qJMjhfXqys6pIDN/Yyf00B8S238CPr9r1jEdGoGeivyFNxk/4yROWqkZI
         GP803c+W1gmObJggZyOtjAdRFJgDyV6keFomo42f5zVzlWOGq5Qz3jzRPN8ze46aep0u
         HD0/UIoZrhGq5DaIpzoRz7/4vJUHMWILHnGR+KCuksMMH1rqHNoFvF6isfwoSql0sP63
         q+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568126; x=1799172926;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFlBUI1LaN2nsYfzxDw6QcSupRYM3aDvA/HFeLupMuU=;
        b=e+1z/SWZtwFBWNHO2OxxJZm7EoaBUjpvRv4dBAWMwI8NrYwK6AqCo6fXW6s6F6XAds
         ubDiFXVyGrgtpMsbI13W8RkzjB4IaFyaKgDLCN+cP6xXEHw6c9x67dZmg+10QkLZanwl
         55qv9AkUwDf/wmQ/M5Frauu9Ehe7ZJlXZuGSs6mo50a7Q+eZow2eqP8l3arz3G0eSbLa
         orrwsjiXkwlLpZS3tuA+O6qsMq1hESW7z+yUGhaQUjoDz+xqKlXm23LjHOZ52yluUXMD
         4TFSYhCUySso9tomELLxWnXLZR+7vXbP2o6E2bWi02n/LsFRX0nHvhxXs7vcr9Kvgv4d
         WaBw==
X-Gm-Message-State: AB4q+uHETtqhowFwlbjbKeRJf/mHuQkhNg/PyW3uQ8DXE2ZRSXuua+qp
	hSLLt9/F4KRWMKw6FmMr8sJv1GhU8abkMXmUAsfch6W1jWd/fo2JoIjQ7ENagA==
X-Gm-Gg: AZFdTZe4N/jdMN0TzlD5UUlN9EFCj4bW1Giq7uz07yAhwp562ZT46tscJlOOCb8qIjS
	OtSauhgkw3MA0LBVPhosuW/kpPt1kOtpjgHBW0XXP2ivnVKMc7SyTIhH/Ggs4yoc1V7aQiKSCs0
	9Ry4c1EcaiZMP59v0bjaAsKI9Z6ydBISyS9U1aKvHSA77/IvuLgOz+eSSyd/HOf8j8U9CBRtf7F
	bFsBHIN58bFzJySWUaT7jMH0IkYddvgaCwRkQAPh9o0uetiSIDYKxM3Mlc1A9I3WSynur4vL1cg
	60KZKwJesolRiX6Y3F5gqmaKkjhzNSOYzvBqdaP50oGMUBEvjO5pUpGcPVNdtY+hGn6gOW96NuZ
	iMGpurPaH4hVi+fyv13JHwb06jYKzk7EPPS0u/CBo8cUc/LMLSoPPrO8Q/FfGIEuRq4oXchdp+x
	dAuns4RHeC+baZERdcs27ZPcm0hXJT76+u4Yac4tVh7lF9P/JeHu87QRjN8PxoVnIlYVYOatqQz
	ryqSpOWDjiYUjWZ6uQjXzwSuHVO/whajd724NXXTOfpmAjNwP8baaZnSqgXZgxEb+iUp89+5WN+
	Yys2XbV/RUa2TgZeCHPsraelXry36t00IP516NpDMc3198oCaXVRo9Y=
X-Received: by 2002:a05:6830:2642:b0:865:f391:4f3b with SMTP id 46e09a7af769-86683ff3a14mr22305035a34.5.1798568126268;
        Tue, 29 Dec 2026 10:15:26 -0800 (PST)
Received: from [127.0.0.1] ([135.233.102.55])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm31435027a34.3.2026.12.29.10.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:15:25 -0800 (PST)
Message-Id: <pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
From: "=?UTF-8?Q?Jean-No=C3=ABl?= Avila via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 18:15:19 +0000
Subject: [PATCH v4 0/5] doc: convert git-svn, git-fast-{import,export} to synopsis
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: =?UTF-8?Q?Jean-No=C3=ABl?= Avila <jn.avila@free.fr>

This series converts some more manpages to synopsis style.

It also moves the config described in git-svn page to a dedicated file also
included in git-config.

Change from v1:

 * address comments and uniformize use of where they appear.
 * better explain config move for git-svn
 * Fix typos and misses

Changes from v2:

 * fixed some of the comments

Changes from v3:

 * Reworked the LF, CR and like into placeholder style
 * fixed three dot syntax management in the synopsis regexes.
 * Addressed points raised in the v3.
 * Moved the list of configs and preamble to the end of the configuration
   section.
 * reworked the config/svn.adoc to cover the noMetadata ... caveats, and
   also

Jean-Noël Avila (5):
  doc: apply synopsis style conversion with git-svn
  doc: git-svn: move existing configuration options in config/svn.adoc
  doc: convert git-fast-import.adoc to synopsis style
  doc: convert git-fast-export.adoc to synopsis style
  doc: fix ellipsis in synopsis style for asciidoc and asciidoctor

 Documentation/asciidoc.conf.in             |    6 +-
 Documentation/asciidoctor-extensions.rb.in |   10 +-
 Documentation/config.adoc                  |    2 +
 Documentation/config/fastimport.adoc       |    2 +-
 Documentation/config/svn.adoc              |  261 +++++
 Documentation/git-fast-export.adoc         |  203 ++--
 Documentation/git-fast-import.adoc         |  454 ++++-----
 Documentation/git-svn.adoc                 | 1010 +++++++++-----------
 8 files changed, 1071 insertions(+), 877 deletions(-)
 create mode 100644 Documentation/config/svn.adoc


base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2324%2Fjnavila%2Fsynopsis-style-svn-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2324/jnavila/synopsis-style-svn-v4
Pull-Request: https://github.com/gitgitgadget/git/pull/2324

Range-diff vs v3:

 1:  d0895f9f4c ! 1:  0054e53201 doc: apply synopsis style conversion with git-svn
     @@ Documentation/git-svn.adoc: Examples:
       +
       This automatically updates the rev_map if needed (see
      -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
     -+`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).
     ++`$GIT_DIR/svn/**/.rev_map.*` in the <<FILES,FILES>> section below for details).
       
      --l;;
      ---local;;
     @@ Documentation/git-svn.adoc: discouraged.
      -	property 'commiturl'.
      +	property `commiturl`.
       +
     - 	git config --get-all svn-remote.<name>.commiturl
     +-	git config --get-all svn-remote.<name>.commiturl
     ++[synopsis]
     ++git config --get-all svn-remote.<name>.commiturl
       +
       
      ---parents;;
     @@ Documentation/git-svn.adoc: discouraged.
      -	Use the given `msg` as the commit message. This option
      +`-m <msg>`;;
      +`--message=<msg>`;;
     -+	Use `<msg>` as the commit message. This option
     ++	Use _<msg>_ as the commit message. This option
       	disables the `--edit` option.
       
      --F <filename>;;
     @@ Documentation/git-svn.adoc: Example:
      -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
      -Follow 'reset' with a 'fetch' and then 'git reset' or 'git rebase' to
      +Only the rev_map and `refs/remotes/git-svn` are changed (see
     -+`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).
     ++`$GIT_DIR/svn/**/.rev_map.*` in the <<FILES,FILES>> section below for details).
      +Follow `reset` with a `fetch` and then `git reset` or `git rebase` to
       move local branches onto the new tree.
       
     @@ Documentation/git-svn.adoc: be incomplete in the first place.  Then:
      -This allows revision ranges for partial/cauterized history
      -to be supported.  $NUMBER, $NUMBER1:$NUMBER2 (numeric ranges),
      -$NUMBER:HEAD, and BASE:$NUMBER are all supported.
     -+`<rev-num>`, `<rev-num-1>:<rev-num-2>` (numeric ranges),
     ++_<rev-num>_, `<rev-num-1>:<rev-num-2>` (numeric ranges),
      +`<rev-num>:HEAD`, and `BASE:<rev-num>` are all supported.
       +
       This can allow you to make partial mirrors when running fetch;
     @@ Documentation/git-svn.adoc: be incomplete in the first place.  Then:
      -	with the committer name as the first argument.  The program is
      -	expected to return a single line of the form "Name <email>" or
      -	"Name <>", which will be treated as if included in the authors
     -+config key: `svn.authorsfile`
     ++config key: `svn.authorsFile`
      +
      +`--authors-prog=<program>`::
      +	Execute _<program>_ for each SVN committer name that
     @@ Documentation/git-svn.adoc: compatibility with SVN (see the <<CAVEATS,CAVEATS>>
       number the branch was copied from.  This branch will point to the newly
       created parent commit of the branch.  If in SVN the branch was deleted
       and later recreated from a different version, there will be multiple
     -@@ Documentation/git-svn.adoc: single SVN revision.
     +-such branches with an '@'.
     ++such branches with an `@`.
     + 
     + Note that this may mean that multiple Git commits are created for a
     + single SVN revision.
       
       An example: in an SVN repository with a standard
       trunk/tags/branches layout, a directory trunk/sub is created in r.100.
     @@ Documentation/git-svn.adoc: Multiple fetch, branches, and tags keys are supporte
       FILES
       -----
      -$GIT_DIR/svn/\**/.rev_map.*::
     -+`$GIT_DIR/svn/\**/.rev_map.*`::
     ++`$GIT_DIR/svn/**/.rev_map.*`::
       	Mapping between Subversion revision numbers and Git commit
       	names.  In a repository where the noMetadata option is not set,
       	this can be rebuilt from the git-svn-id: lines that are at the
 2:  8d709e6403 ! 2:  a5a14cb221 doc: git-svn: move existing configuration options in config/svn.adoc
     @@ Documentation/config/svn.adoc (new)
      @@
      +`svn.addAuthorFrom`::
      +	Append a `From:` line based on the Git commit's author string when
     -+	committing to SVN from Git (as part of `set-tree` or `dcommit`
     -+	operations), if the existing log message doesn't already have a `From:`
     ++	committing to SVN from Git (as part of `set-tree` or `dcommit` operations),
     ++	if the existing log message doesn't already have a `From:`
      +	or `Signed-off-by` trailer.  Using this together with `svn.useLogAuthor`
      +	will retrieve a valid author string for all commits.
     ++ifndef::git-svn[]
     ++	See  linkgit:git-svn[1] for explanations on `set-tree` or `dcommit` operations.
     ++endif::git-svn[]
      +
     -+`svn.authorsfile`::
     ++`svn.authorsFile`::
      +	Specify the path to the authors file used to map SVN committer names to
      +	Git author identities.  The file uses the same syntax as `git cvsimport`,
      +	with an optional empty email address written as `<>`.  If set and `git svn`
     @@ Documentation/config/svn.adoc (new)
      +	"`<name> <>`", which is treated as if it were an entry in the authors
      +	file.
      ++
     -+Due to historical reasons a relative _<program>_ is first searched relative
     -+to the current directory for `init` and `clone` and relative to the root
     -+of the working tree for `fetch`. If _<program>_ is not found, it is
     -+searched like any other command in `$PATH`.
     ++ifdef::git-svn[]
     ++Due to historical reasons the program is first searched relative to the current directory
     ++for `init` and `clone` and relative to the root of the working tree for `fetch`.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++Due to historical reasons the program is first searched relative to the current directory
     ++for the `init` and `clone` commands and relative to the root of the working tree for
     ++the `fetch` (see linkgit:git-svn[1]).
     ++endif::git-svn[]
     ++If the program is not found, it is searched like any other command in `$PATH`.
      +
      +`svn.brokenSymlinkWorkaround`::
      +	Disable potentially expensive checks to workaround broken symlinks checked
     @@ Documentation/config/svn.adoc (new)
      +`svn.edit`::
      +	Open an editor for the commit message before committing to SVN.
      +	This is off by default for commit objects and forced on when
     -+	committing tree objects.  Used with the `dcommit`, `set-tree` and
     -+	`commit-diff` commands.
     ++	committing tree objects.
     ++ifdef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and `commit-diff` commands of
     ++	linkgit:git-svn[1].
     ++endif::git-svn[]
      +
      +`svn.findcopiesharder`::
      +	Boolean.  Pass `--find-copies-harder` directly to
     -+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
     -+	`commit-diff` commands.
     ++	linkgit:git-diff-tree[1].
     ++ifdef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and	`commit-diff` commands.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and	`commit-diff` commands of
     ++	linkgit:git-svn[1].
     ++endif::git-svn[]
      +
      +`svn.followparent`::
      +	Track the copy history of each tracked branch to determine a suitable
     @@ Documentation/config/svn.adoc (new)
      +
      +`svn.l`::
      +	Integer.  Pass `-l<num>` directly to
     -+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
     -+	`commit-diff` commands.
     ++	linkgit:git-diff-tree[1].
     ++ifdef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and `commit-diff` commands
     ++	of linkgit:git-svn[1].
     ++endif::git-svn[]
      +
      +`svn.noMetadata`::
      +`svn-remote.<name>.noMetadata`::
     @@ Documentation/config/svn.adoc (new)
      +Git and are certain about dropping SVN history, consider
      +https://github.com/newren/git-filter-repo[git-filter-repo] instead.
      +filter-repo also allows reformatting of metadata for ease-of-reading
     -+and rewriting authorship info for non-"svn.authorsFile" users.
     ++and rewriting authorship info for non-`svn.authorsFile` users.
     +++
     ++Since this option affects the repository URL and UUID, it is important
     ++to set it before the first fetch.  If you have already fetched, you
     ++can use `git svn reset` to clear the metadata and then fetch
     ++again. This option cannot be set while setting `svn.rewriteRoot`,
     ++`svn.rewriteUUID`, `svn.svmProps`, or `svn.useSvnsyncProps`
      +
      +`svn.pathnameencoding`::
      +	Recode pathnames to a given encoding.
     @@ Documentation/config/svn.adoc (new)
      +	SVN can version empty directories; they are not removed by default
      +	when all files are deleted.  Since Git cannot track empty directories,
      +	enabling this flag makes commits to SVN behave more like Git.
     ++ifdef::git-svn[]
      +	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	Used with the `dcommit`, `set-tree` and `commit-diff` commands
     ++	of linkgit:git-svn[1].
     ++endif::git-svn[]
      +
      +`svn.useLogAuthor`::
     ++ifdef::git-svn[]
      +	Use the first `From:` line or `Signed-off-by` trailer found in the
      +	log message as the author string when retrieving SVN commits into Git
      +	(as part of `fetch`, `rebase`, or `dcommit` operations).
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	Use the first `From:` line or `Signed-off-by` trailer found in the
     ++	log message as the author string when retrieving SVN commits into Git
     ++	(as part of the `fetch`, `rebase`, or `dcommit` operations of linkgit:git-svn[1]).
     ++endif::git-svn[]
      +
      +`svn.useSvmProps`::
      +`svn-remote.<name>.useSvmProps`::
     @@ Documentation/config/svn.adoc (new)
      +that the revision was created by SVN::Mirror (also used by SVK).
      +The property contains a repository UUID and a revision.  We want
      +to make it look like we are mirroring the original URL.
     +++
     ++Since this option affects the repository URL and UUID, it is important
     ++to set it before the first fetch.  If you have already fetched, you
     ++can use `git svn reset` to clear the metadata and then fetch
     ++again. This option cannot be set while setting `svn.noMetadata`,
     ++`svn.rewriteRoot`, `svn.rewriteUUID`, or `svn.useSvnsyncProps`
      +
      +`svn.useSvnsyncProps`::
      +`svn-remote.<name>.useSvnsyncprops`::
      +	Re-map repository URLs and UUIDs for users of the `svnsync`(1) command
      +	distributed with SVN 1.4.x and later, similar to the `useSvmProps` option.
     +++
     ++Since this option affects the repository URL and UUID, it is important
     ++to set this option before the first fetch.  If you have already
     ++fetched, you can use `git svn reset` to clear the metadata and then
     ++fetch again. This option cannot be set while setting `svn.noMetadata`,
     ++`svn.rewriteRoot`, `svn.rewriteUUID`, or `svn.svmProps`
      +
      +`svn-remote.<name>.automkdirs`::
      +	Recreate empty directories that are in the Subversion repository.
     @@ Documentation/config/svn.adoc (new)
      +
      +`svn-remote.<name>.ignore-paths`::
      +	Specify a Perl regular expression to skip matching paths when
     -+	checking out from SVN.  The pattern is applied on every `fetch`,
     -+	including automatic fetches triggered by `clone`, `dcommit`,
     -+	`rebase`, etc.  If both this key and the `--ignore-paths` command-line
     ++	checking out from SVN.
     ++ifdef::git-svn[]
     ++	The pattern is applied on every `fetch`, including automatic fetches
     ++	triggered by `clone`, `dcommit`, `rebase`, etc.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	The pattern is applied on every `fetch`, including automatic fetches
     ++	triggered by `clone`, `dcommit`, `rebase`, etc. of linkgit:git-svn[1].
     ++endif::git-svn[]
     ++	If both this key and the `--ignore-paths` command-line
      +	option are given, both regular expressions are applied.
      +
      +`svn-remote.<name>.ignore-refs`::
     @@ Documentation/config/svn.adoc (new)
      +
      +`svn-remote.<name>.include-paths`::
      +	Specify a Perl regular expression so that only matching paths are
     -+	included when checking out from SVN.  The pattern is applied on every
     -+	`fetch`, including automatic fetches triggered by `clone`, `dcommit`,
     -+	`rebase`, etc.  `svn-remote.<name>.ignore-paths` takes precedence over
     ++	included when checking out from SVN.
     ++ifdef::git-svn[]
     ++	The pattern is applied on every `fetch`, including automatic fetches
     ++	triggered by `clone`, `dcommit`, `rebase`, etc.
     ++endif::git-svn[]
     ++ifndef::git-svn[]
     ++	The pattern is applied on every `fetch`, including automatic fetches
     ++	triggered by `clone`, `dcommit`, `rebase`, etc. of linkgit:git-svn[1].
     ++endif::git-svn[]
     ++	`svn-remote.<name>.ignore-paths` takes precedence over
      +	this key.
      +
      +`svn-remote.<name>.pushurl`::
     @@ Documentation/config/svn.adoc (new)
      +	Create repositories from alternate URLs.  For example, an administrator
      +	could run `git svn` on the server locally (accessing via `file://`) but
      +	wish to distribute the repository with a public `http://` or `svn://` URL
     -+	in the metadata so users of it will see the public URL.
     ++	in the metadata so users of it will see the public URL
     +++
     ++Since this option affects the repository URL, it is important to set
     ++it before the first fetch.  If you have already fetched, you can use
     ++`git svn reset` to clear the metadata and then fetch again. This
     ++option cannot be set while setting `svn.noMetadata`,
     ++`svn.svmProps`, or `svn.useSvnsyncProps`.
      +
      +`svn-remote.<name>.rewriteUUID`::
      +	Remap the UUID manually, similar to the `useSvmProps` option.
      +	This may be useful in situations where the original UUID is not available
      +	via either `useSvmProps` or `useSvnsyncProps`.
     +++
     ++Since this option affects the repository UUID, it is important to set
     ++it before the first fetch.  If you have already fetched, you can use
     ++`git svn reset` to clear the metadata and then fetch again. This
     ++option cannot be set while setting `svn.noMetadata`,
     ++`svn.svmProps`, or `svn.useSvnsync`.
      
       ## Documentation/git-svn.adoc ##
      @@ Documentation/git-svn.adoc: ADVANCED OPTIONS
     @@ Documentation/git-svn.adoc: with different name spaces.  For example:
       CONFIGURATION
       -------------
       
     -+include::includes/cmd-config-section-all.adoc[]
     -+
     -+include::config/svn.adoc[]
     -+
     -+Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
     -+options all affect the metadata generated and used by `git svn`; they
     -+*must* be set in the configuration file before any history is imported
     -+and these settings should never be changed once they are set.
     ++Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`,
     ++`useSvnsyncProps` and `useSvmProps` options all affect the metadata
     ++generated and used by `git svn`; they *must* be set in the
     ++configuration file before any history is imported and these settings
     ++should never be changed once they are set.
      +
      +Additionally, only one of these options can be used per svn-remote
      +section because they affect the `git-svn-id:` metadata line, except
     @@ Documentation/git-svn.adoc: with different name spaces.  For example:
       `git svn` stores [svn-remote] configuration information in the
       repository `$GIT_DIR/config` file.  It is similar the core Git
       [remote] sections except `fetch` keys do not accept glob
     +@@ Documentation/git-svn.adoc: or tag has appeared. If the subset of branches or tags is changed after
     + fetching, then `$GIT_DIR/svn/.metadata` must be manually edited to remove
     + (or reset) branches-maxRev and/or tags-maxRev as appropriate.
     + 
     ++
     ++include::includes/cmd-config-section-all.adoc[]
     ++
     ++:git-svn: 1
     ++include::config/svn.adoc[]
     ++
     ++
     + [[FILES]]
     + FILES
     + -----
 3:  dfd63893c2 ! 3:  339bbcc565 doc: convert git-fast-import.adoc to synopsis style
     @@ Documentation/git-fast-import.adoc: already trusted to run their own code.
       
       `--signed-commits=<mode>`::
      -	Specify how to handle signed commits. The following <mode>s
     -+	Specify how to handle signed commits. The following _<mode>_s
     ++	Specify how to handle signed commits. The following __<mode>__s
       	are supported:
       +
      -* `verbatim`, which is the default, will silently import commit
     @@ Documentation/git-fast-import.adoc: the fields in `author`, as they are identica
      -(``\cm@example.com'').  `LT` and `GT` are the literal less-than (\x3c)
      +Here _<name>_ is the person's display name (for example
      +`Com M Itter`) and _<email>_ is the person's email address
     -+(`\cm@example.com`).  `LT` and `GT` are the literal less-than (\x3c)
     ++(`cm@example.com`).  _LT_ and _GT_ are the literal less-than (\x3c)
       and greater-than (\x3e) symbols.  These are required to delimit
       the email address from the other fields in the line.  Note that
      -`<name>` and `<email>` are free-form and may contain any sequence
      -of bytes, except `LT`, `GT` and `LF`.  `<name>` is typically UTF-8 encoded.
      +_<name>_ and _<email>_ are free-form and may contain any sequence
     -+of bytes, except `LT`, `GT` and _LF_.  _<name>_ is typically UTF-8 encoded.
     ++of bytes, except _LT_, _GT_ and _LF_.  _<name>_ is typically UTF-8 encoded.
       
      -The time of the change is specified by `<when>` using the date format
      -that was selected by the --date-format=<fmt> command-line option.
     @@ Documentation/git-fast-import.adoc: on the current import, or on any of fast-imp
       Callers may wish to process the output through a tool such as sed to
       remove the leading part of the line, for example:
       
     +@@ Documentation/git-fast-import.adoc: might want to refer to in their commit messages.
     + 	'get-mark' SP ':' <idnum> LF
     + ....
     + 
     +-See ``Responses To Commands'' below for details about how to read
     ++See 'Responses To Commands' below for details about how to read
     + this output safely.
     + 
     + `cat-blob`
      @@ Documentation/git-fast-import.adoc: accessible from the target repository.
       	'cat-blob' SP <dataref> LF
       ....
     @@ Documentation/git-fast-import.adoc: accessible from the target repository.
       set previously or a full 40-byte SHA-1 of a Git blob, preexisting or
       ready to be written.
       
     +@@ Documentation/git-fast-import.adoc: allowing it to be used in the middle of a commit.  For a `filemodify`
     + using an inline directive, it can also appear right before the `data`
     + directive.
     + 
     +-See ``Responses To Commands'' below for details about how to read
     ++See 'Responses To Commands' below for details about how to read
     + this output safely.
     + 
     + `ls`
      @@ Documentation/git-fast-import.adoc: Reading from the active commit::
       ....
       
     @@ Documentation/git-fast-import.adoc: Output uses the same format as `git ls-tree
       instead report
       
       ====
     + 	missing SP <path> LF
     + ====
     + 
     +-See ``Responses To Commands'' below for details about how to read
     ++See 'Responses To Commands' below for details about how to read
     + this output safely.
     + 
     + `feature`
      @@ Documentation/git-fast-import.adoc: it does not.
       	'feature' SP <feature> ('=' <argument>)? LF
       ....
     @@ Documentation/git-fast-import.adoc: it does not.
       
      -done::
      -	Error out if the stream ends without a 'done' command.
     -+
      +`done`::
      +	Error out if the stream ends without a `done` command.
       	Without this feature, errors causing the frontend to end
       	abruptly at a convenient point in the stream can go
       	undetected.  This may occur, for example, if an import
     -@@ Documentation/git-fast-import.adoc: options the user may specify to git fast-import itself.
     +-	front end dies in mid-operation without emitting SIGTERM
     +-	or SIGKILL at its subordinate git fast-import instance.
     ++	front end dies in mid-operation without emitting `SIGTERM`
     ++	or `SIGKILL` at its subordinate `git fast-import` instance.
     + 
     + `option`
     + ~~~~~~~~
     + Processes the specified option so that git fast-import behaves in a
     + way that suits the frontend's needs.
     + Note that options specified by the frontend are overridden by any
     +-options the user may specify to git fast-import itself.
     ++options the user may specify to `git fast-import` itself.
     + 
     + ....
           'option' SP <option> LF
       ....
       
     @@ Documentation/git-fast-import.adoc: branch, their in-memory storage size can gro
       
       per active tree
       ~~~~~~~~~~~~~~~
     + Trees (aka directories) use just 12 bytes of memory on top of the
     +-memory required for their entries (see ``per active file'' below).
     ++memory required for their entries (see 'per active file' below).
     + The cost of a tree is virtually 0, as its overhead amortizes out
     + over the individual file entries.
     + 
      @@ Documentation/git-fast-import.adoc: per active file entry
       Files (and pointers to subtrees) within active trees require 52 or 64
       bytes (32/64 bit platforms) per entry.  To conserve space, file and
 4:  9c8d7c9287 = 4:  d14ac6d92d doc: convert git-fast-export.adoc to synopsis style
 -:  ---------- > 5:  a571d29a00 doc: fix ellipsis in synopsis style for asciidoc and asciidoctor

-- 
gitgitgadget
