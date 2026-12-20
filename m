Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801890;
	b=H7gQ8QciY42gGNiQl1fwFHUaQW8G0eYlRikpP9WYAWw6gSut0mmXoz3thb+8xxJ2taE7
	 q2S0iWZm4JHzcHuQZa/XrBJmN/mazp0UUaYkXkDHaO1XMsdLb2PoJLsLFsRSV0BcMDUGt
	 bOdfzO+kbM0xSbMVJ3BdRxSYJhXL1TirmLpywMkJ0p78emVteEozBJ5adFAEQpDoA48wu
	 W3WkyoljX7io7SvATXeVfbQRlZMUd5seYYEv2xTwtqmfTe8pqCmVfm2XFYsLTlSQhLIBu
	 BtUzF8b3wG5xX7OPlsyVs4zyubd+osfySBfYEg3qMu8COiX7Qz+6ux5dlfiUYAFvwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=58CKG5RlLiJydlPk3/zGBdyxKZ0rL50y0jhbbv57tyI=;
	b=nJFvw1KJ/bCgrXdaZ1sUYIBLCRKgdYoREA+esresm1y7ZW6gpcFQvLy8DhGcjL5iB3Fe
	 MrFJT5CBy8WziJ1F6anU95hDOVUvuOrRmj/TYwUzCtDhVjEnRWZFTlYhd/OwuMnLxw/s3
	 UHSvkAAThlFPBNRIKdENgd/LOjNU8lTnHYQdSC9N4sLFtWYBrTzhmCz+Tc1vGfc5UcqsB
	 QTp1iJWbB7ijkVSpgl4vA9CwUZDTnt0ouO6g4PBKFSjMVnFusmBuT2i0yF/qefOXFzQ0e
	 fOtn3Kvmzk3Yy6iSxZF3HrA9+0QpjSocoYkFvfAvxGTJqdxIH+x1D8opx/7rweO9kBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpbmN5JB;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA96606A32F
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpbmN5JB
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1460632a12.3
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 13:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801889; x=1798406689; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=58CKG5RlLiJydlPk3/zGBdyxKZ0rL50y0jhbbv57tyI=;
        b=IpbmN5JBa00r6T+G1nyLZPRITdW10KbX2FhGJ1yOCgxEoQ6bqE7zo7eWOTxeUGogVm
         4RQV+wVC3xxyqtcWC3KDr+aFK+a/4QFvZUEzuKXpcyZPSIm1AkOl0oqM694ILtTvSJyt
         fTzPgt3GwnCzW0564in683DsMllrHglT5vTtdR/kf2dbxKBj2oU9NGCIb09WmUOoeLwa
         Xmn1S8yp3+5XdOwdlAO55BBwLvNZ51L3lq0G1/Q2eua8jH8Y8qdJ70QXdU8N5Tj827JP
         gdd4Y9UrE5L+cNZ7GHtBzCnNZIpaQmErNubcKICpId3QmvoBDwcH+9eap6SvggaOlY5d
         5VNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801889; x=1798406689;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58CKG5RlLiJydlPk3/zGBdyxKZ0rL50y0jhbbv57tyI=;
        b=ENd4N8FnJXnADX5XuLvYKzmdewp9vq9BNFHGfu/QA6IeeRnsMpk5zyn3G+KHspi+Qo
         bIXl+LQxWNygQ29unIlbgcWa+FcEKrRZAR1EKXh3xJJ7p9qNXMTlyuzG7cK6RoYzbhTp
         pByv86iYtDjAt/BwufmqE0WEd79xBPZ5iBRzxcYZKdtPreYQSWMka02M/+F4sqxKykxy
         WdJ1VY3nAVfI785nb4aea3s+UFIM3jxaIKqXyw0oS5PBAy9RKUuk1l0067pq1IWRaO4X
         NJnWEOVsyy2ZSiPnHEJmyb//JGB5V6CSfwqVBhsFWcJWVrt+o6+YEnEtVAY6ZNuUfd5f
         71dg==
X-Gm-Message-State: AB4q+uFhmNxBWZkNhX69qoA6u9jXr0iYh4M7KDX5sD+k8dYeidOIyd9r
	NeJL+eR7eqL7bh4KO3LE/pNHhHRgAYibTCm67byn1AE3E5wb04Dx+54FmFMsiImK
X-Gm-Gg: AZFdTZfGnR0pDFO0duZR0NqS4nQG5jHJfFaI7uje1BXL+Gxc50AQ530n8uur/4ATkEh
	ihu8KirnXhHWbQP87xMDpeoICROWJDuTja/dcbTRjyrgXsAs3E/avk/s9NwdRkeKO+zVzqUq2nr
	57eS5NfFoiG4KlTg3L7wXpOdPw4EkcFEntS6fSIj1tZp7PgTFvQnZwL2cDxY6HKC1ia6zxQeP5b
	07i2g8hRgeqmWA2EVUzJnYE0GXVdoMsLz6AcK4cEpmkOfQd2AuxTpcisdTCx3z5wwml8JgdZG7A
	QzgDfJ5FCGmixAK4MwH8bfmMrOKN/aNdzufzBfazcgKMzk48gG5Fv+RNG/AzUORzmc/YkoDErIv
	qLs+UrsIBA5X7rfTmhDC4NKtJk54sPw9pUDAzvf22Nc/3RAThi9vKS+dm5X1cFUsK6sqIuO/H1r
	jTDOTAQ/7PYEzUMOVdVLj4yQJnjDLudx03zNvTdd8bzbnqFStMXpd1vcn9XDIRH5H3WchfayiIG
	LAXttovdswo4C4khKlNeEwF3gBn1XiTfiqkw3HWKPmtScUcDN7Rfg3TO9EMrZ7INFzCE4RbqdWl
	tHdBIQp6EC8PKkIXLROIuIp/wtkp0wuXPl+3p3hXpdx4y/TP3EDZLwE=
X-Received: by 2002:a17:90b:52c8:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b9b42388b4mr4009303a91.52.1797801888623;
        Sun, 20 Dec 2026 13:24:48 -0800 (PST)
Received: from [127.0.0.1] ([20.80.174.116])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm3648041b3a.30.2026.12.20.13.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:24:48 -0800 (PST)
Message-Id: <pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
From: "=?UTF-8?Q?Jean-No=C3=ABl?= Avila via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 21:24:43 +0000
Subject: [PATCH v3 0/4] doc: convert git-svn, git-fast-{import,export} to synopsis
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

Jean-Noël Avila (4):
  doc: apply synopsis style conversion with git-svn
  doc: git-svn: move existing configuration options in config/svn.adoc
  doc: convert git-fast-import.adoc to synopsis style
  doc: convert git-fast-export.adoc to synopsis style

 Documentation/config.adoc            |    2 +
 Documentation/config/fastimport.adoc |    2 +-
 Documentation/config/svn.adoc        |  177 +++++
 Documentation/git-fast-export.adoc   |  203 +++---
 Documentation/git-fast-import.adoc   |  441 ++++++------
 Documentation/git-svn.adoc           | 1001 ++++++++++++--------------
 6 files changed, 966 insertions(+), 860 deletions(-)
 create mode 100644 Documentation/config/svn.adoc


base-commit: f7de81456940dd6f3274e461149bba12965de609
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2324%2Fjnavila%2Fsynopsis-style-svn-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2324/jnavila/synopsis-style-svn-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2324

Range-diff vs v2:

 1:  55175c4b15 ! 1:  d0895f9f4c doc: apply synopsis style conversion with git-svn
     @@ Documentation/git-svn.adoc: If you still want the old default, you can get it by
       +
       This automatically updates the rev_map if needed (see
      -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
     -+`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).
     ++`$GIT_DIR/svn/**/.rev_map.*` in the <<FILES,FILES>> section below for details).
       
      ---localtime;;
      +`--localtime`;;
     @@ Documentation/git-svn.adoc: repository to be able to interoperate with someone e
       	`^refs/remotes/origin/(?!tags/wanted-tag|wanted-branch).*$`
       	can be used to allow only certain refs.
       +
     --[verse]
     + [verse]
      -config key: svn-remote.<name>.ignore-refs
      +config key: `svn-remote.<name>.ignore-refs`
       +
     @@ Documentation/git-svn.adoc: repository to be able to interoperate with someone e
      +	(including automatic fetches due to `clone`, `dcommit`,
      +	`rebase`, etc) on a given repository.
       +
     --[verse]
     + [verse]
      -config key: svn-remote.<name>.ignore-paths
      +config key: `svn-remote.<name>.ignore-paths`
       +
     @@ Documentation/git-svn.adoc: Examples:
      +	`rebase`, etc) on a given repository. `--ignore-paths` takes
       	precedence over `--include-paths`.
       +
     --[verse]
     + [verse]
      -config key: svn-remote.<name>.include-paths
      +config key: `svn-remote.<name>.include-paths`
       
     @@ Documentation/git-svn.adoc: When an optional Git branch name (or a Git commit ob
       +
       Note that the SVN URL of the commiturl config key includes the SVN branch.
       If you rather want to set the commit URL for an entire SVN repository use
     -@@ Documentation/git-svn.adoc: svn-remote.<name>.pushurl instead.
     +-svn-remote.<name>.pushurl instead.
     ++`svn-remote.<name>.pushurl` instead.
     + +
       Using this option for any other purpose (don't ask) is very strongly
       discouraged.
       
 2:  2f22dd541a ! 2:  8d709e6403 doc: git-svn: move existing configuration options in config/svn.adoc
     @@ Documentation/config/svn.adoc (new)
      +of the working tree for `fetch`. If _<program>_ is not found, it is
      +searched like any other command in `$PATH`.
      +
     ++`svn.brokenSymlinkWorkaround`::
     ++	Disable potentially expensive checks to workaround broken symlinks checked
     ++	into SVN by broken clients.  Set this option to `false` if you track a
     ++	SVN repository with many empty blobs that are not symlinks.  This option
     ++	may be changed while `git svn` is running and take effect on the next
     ++	revision fetched.  If unset, `git svn` assumes this option to be `true`.
     ++
     ++`svn.commiturl`::
     ++`svn-remote.<name>.commiturl`::
     ++	Specify the URL to use when committing to SVN (the full path).
     ++	`svn.commiturl` overrides the value for all `svn-remote.<name>.commiturl`
     ++	entries.  This allows repositories created with one transport method
     ++	(e.g. `svn://` or `http://` for anonymous read) to commit via an alternate
     ++	transport (e.g. `svn+ssh://` or `https://`).
     +++
     ++Note that the SVN URL of `commiturl` includes the SVN branch.  To set the
     ++commit URL for an entire SVN repository use `svn-remote.<name>.pushurl` instead.
     +++
     ++Using this option for any other purpose (don't ask) is very strongly discouraged.
     ++
      +`svn.edit`::
      +	Open an editor for the commit message before committing to SVN.
      +	This is off by default for commit objects and forced on when
     @@ Documentation/config/svn.adoc (new)
      +	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
      +	`commit-diff` commands.
      +
     -+`svn.l`::
     -+	Integer.  Pass `-l<num>` directly to
     -+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
     -+	`commit-diff` commands.
     -+
      +`svn.followparent`::
      +	Track the copy history of each tracked branch to determine a suitable
      +	parent for the first Git commit on the branch.  This is especially
     @@ Documentation/config/svn.adoc (new)
      +	repository.  Disabling this feature may speed up cloning.
      +	Enabled by default; set to `false` to disable.
      +
     ++`svn.l`::
     ++	Integer.  Pass `-l<num>` directly to
     ++	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
     ++	`commit-diff` commands.
     ++
      +`svn.noMetadata`::
      +`svn-remote.<name>.noMetadata`::
      +	Remove the `git-svn-id:` lines at the end of every commit.
     @@ Documentation/config/svn.adoc (new)
      +filter-repo also allows reformatting of metadata for ease-of-reading
      +and rewriting authorship info for non-"svn.authorsFile" users.
      +
     ++`svn.pathnameencoding`::
     ++	Recode pathnames to a given encoding.
     ++	It can be used by Windows users and by those who work in non-UTF-8
     ++	locales to avoid corrupted file names with non-ASCII characters.
     ++	Valid encodings are the ones supported by Perl's Encode module.
     ++
      +`svn.pushmergeinfo`::
      +	Cause `git svn` to attempt to automatically populate the
      +	`svn:mergeinfo` property in the SVN repository when possible.
     @@ Documentation/config/svn.adoc (new)
      +	Re-map repository URLs and UUIDs for users of the `svnsync`(1) command
      +	distributed with SVN 1.4.x and later, similar to the `useSvmProps` option.
      +
     -+`svn.brokenSymlinkWorkaround`::
     -+	Disable potentially expensive checks to workaround broken symlinks checked
     -+	into SVN by broken clients.  Set this option to `false` if you track a
     -+	SVN repository with many empty blobs that are not symlinks.  This option
     -+	may be changed while `git svn` is running and take effect on the next
     -+	revision fetched.  If unset, `git svn` assumes this option to be `true`.
     -+
     -+`svn.pathnameencoding`::
     -+	Recode pathnames to a given encoding.
     -+	It can be used by Windows users and by those who work in non-UTF-8
     -+	locales to avoid corrupted file names with non-ASCII characters.
     -+	Valid encodings are the ones supported by Perl's Encode module.
     -+
      +`svn-remote.<name>.automkdirs`::
      +	Recreate empty directories that are in the Subversion repository.
      +	Normally, the `git svn clone` and `git svn rebase` commands attempt to
     @@ Documentation/config/svn.adoc (new)
      +	directories will only be created if the `git svn mkdirs` command is run
      +	explicitly.  If unset, `git svn` assumes this option to be `true`.
      +
     -+`svn-remote.<name>.commiturl`::
     -+`svn.commiturl`::
     -+	Specify the URL to use when committing to SVN (the full path).
     -+	`svn.commiturl` overrides the value for all `svn-remote.<name>.commiturl`
     -+	entries.  This allows repositories created with one transport method
     -+	(e.g. `svn://` or `http://` for anonymous read) to commit via an alternate
     -+	transport (e.g. `svn+ssh://` or `https://`).
     -++
     -+Note that the SVN URL of `commiturl` includes the SVN branch.  To set the
     -+commit URL for an entire SVN repository use `svn-remote.<name>.pushurl` instead.
     -++
     -+Using this option for any other purpose (don't ask) is very strongly discouraged.
     -+
      +`svn-remote.<name>.ignore-paths`::
      +	Specify a Perl regular expression to skip matching paths when
      +	checking out from SVN.  The pattern is applied on every `fetch`,
 3:  2fb5b7eb26 ! 3:  dfd63893c2 doc: convert git-fast-import.adoc to synopsis style
     @@ Documentation/git-fast-import.adoc: fast-forward update, fast-import will skip u
       is not necessary for an initial import into an empty repository.
       
       
     +@@ Documentation/git-fast-import.adoc: especially when a higher level language such as Perl, Python or
     + Ruby is being used.
     + 
     + fast-import is very strict about its input.  Where we say SP below we mean
     +-*exactly* one space.  Likewise LF means one (and only one) linefeed
     ++*exactly* one space.  Likewise _LF_ means one (and only one) linefeed
     + and HT one (and only one) horizontal tab.
     + Supplying additional whitespace characters will cause unexpected
     + results, such as branch names or file names with leading or trailing
     +@@ Documentation/git-fast-import.adoc: Stream Comments
     + ~~~~~~~~~~~~~~~
     + To aid in debugging frontends fast-import ignores any line that
     + begins with `#` (ASCII pound/hash) up to and including the line
     +-ending `LF`.  A comment line may contain any sequence of bytes
     +-that does not contain an LF and therefore may be used to include
     ++ending _LF_.  A comment line may contain any sequence of bytes
     ++that does not contain an _LF_ and therefore may be used to include
     + any detailed debugging information that might be specific to the
     + frontend and useful when inspecting a fast-import data stream.
     + 
      @@ Documentation/git-fast-import.adoc: Date Formats
       ~~~~~~~~~~~~
       The following date formats are supported.  A frontend should select
     @@ Documentation/git-fast-import.adoc: Create or update a branch with a new commit,
       
       ////
      -Yes, it's intentional that the 'gpgsig' line doesn't have a trailing
     +-`LF`; the definition of `data` has a byte-count prefix, so it
     +-doesn't need an `LF` to act as a terminator (and `data` also already
      +Yes, it's intentional that the `gpgsig` line doesn't have a trailing
     - `LF`; the definition of `data` has a byte-count prefix, so it
     - doesn't need an `LF` to act as a terminator (and `data` also already
     ++_LF_; the definition of `data` has a byte-count prefix, so it
     ++doesn't need an _LF_ to act as a terminator (and `data` also already
       includes an optional trailing `LF?` just in case you want to include
       one).
       ////
     @@ Documentation/git-fast-import.adoc: one).
      -`refs/heads/RELENG-1_0` for the value of `<ref>`.  The value of
      -`<ref>` must be a valid refname in Git.  As `LF` is not valid in
      +`refs/heads/RELENG-1_0` for the value of _<ref>_.  The value of
     -+_<ref>_ must be a valid refname in Git.  As `LF` is not valid in
     ++_<ref>_ must be a valid refname in Git.  As _LF_ is not valid in
       a Git refname, no quoting or escaping syntax is supported here.
       
       A `mark` command may optionally appear, requesting fast-import to save a
     +@@ Documentation/git-fast-import.adoc: However it is recommended that a `filedeleteall` command precede
     + all `filemodify`, `filecopy`, `filerename` and `notemodify` commands in
     + the same commit, as `filedeleteall` wipes the branch clean (see below).
     + 
     +-The `LF` after the command is optional (it used to be required).  Note
     ++The _LF_ after the command is optional (it used to be required).  Note
     + that for reasons of backward compatibility, if the commit ends with a
     + `data` command (i.e. it has no `from`, `merge`, `filemodify`,
     + `filedelete`, `filecopy`, `filerename`, `filedeleteall` or
     +-`notemodify` commands) then two `LF` commands may appear at the end of
     ++`notemodify` commands) then two _LF_ commands may appear at the end of
     + the command instead of just one.
     + 
     + `author`
      @@ Documentation/git-fast-import.adoc: the fields in `author`, as they are identical to `committer`.
       The `committer` command indicates who made this commit, and when
       they made it.
     @@ Documentation/git-fast-import.adoc: the fields in `author`, as they are identica
      -`<name>` and `<email>` are free-form and may contain any sequence
      -of bytes, except `LT`, `GT` and `LF`.  `<name>` is typically UTF-8 encoded.
      +_<name>_ and _<email>_ are free-form and may contain any sequence
     -+of bytes, except `LT`, `GT` and `LF`.  _<name>_ is typically UTF-8 encoded.
     ++of bytes, except `LT`, `GT` and _LF_.  _<name>_ is typically UTF-8 encoded.
       
      -The time of the change is specified by `<when>` using the date format
      -that was selected by the --date-format=<fmt> command-line option.
     @@ Documentation/git-fast-import.adoc: or other cryptographic signature that signs
         `openpgp`, `x509`, `ssh`, or `unknown`. This is a convenience for
         tools that process the stream, so they don't have to parse the ASCII
         armor to identify the signature type.
     -@@ Documentation/git-fast-import.adoc: as the current commit on that branch is automatically assumed to
     +@@ Documentation/git-fast-import.adoc: Omitting the `from` command on existing branches is usually desired,
     + as the current commit on that branch is automatically assumed to
       be the first ancestor of the new commit.
       
     - As `LF` is not valid in a Git refname or SHA-1 expression, no
     +-As `LF` is not valid in a Git refname or SHA-1 expression, no
      -quoting or escaping syntax is supported within `<commit-ish>`.
     ++As _LF_ is not valid in a Git refname or SHA-1 expression, no
      +quoting or escaping syntax is supported within _<commit-ish>_.
       
      -Here `<commit-ish>` is any of the following:
     @@ Documentation/git-fast-import.adoc: in octal.  Git only supports the following m
      -When a `<path>` does not start with a double quote (`"`), it is an
      +When a _<path>_ does not start with a double quote (`"`), it is an
       unquoted string and is parsed as literal bytes without any escape
     - sequences. However, if the filename contains `LF` or starts with double
     +-sequences. However, if the filename contains `LF` or starts with double
     ++sequences. However, if the filename contains _LF_ or starts with double
       quote, it cannot be represented as an unquoted string and must be
      -quoted. Additionally, the source `<path>` in `filecopy` or `filerename`
      +quoted. Additionally, the source _<path>_ in `filecopy` or `filerename`
     @@ Documentation/git-fast-import.adoc: in octal.  Git only supports the following m
      +When a _<path>_ starts with a double quote (`"`), it is a C-style quoted
       string, where the complete filename is enclosed in a pair of double
       quotes and escape sequences are used. Certain characters must be escaped
     - by preceding them with a backslash: `LF` is written as `\n`, backslash
     +-by preceding them with a backslash: `LF` is written as `\n`, backslash
     ++by preceding them with a backslash: _LF_ is written as `\n`, backslash
     + as `\\`, and double quote as `\"`. Some characters may optionally be
     + written with escape sequences: `\a` for bell, `\b` for backspace, `\f`
     + for form feed, `\n` for line feed, `\r` for carriage return, `\t` for
      @@ Documentation/git-fast-import.adoc: horizontal tab, and `\v` for vertical tab. Any byte can be written with
       3-digit octal codes (e.g., `\033`). All filenames can be represented as
       quoted strings.
     @@ Documentation/git-fast-import.adoc: may have uses for this information
       ....
       
      -where `<object-identifier>` is any string not containing LF.
     -+where _<object-identifier>_ is any string not containing LF.
     ++where _<object-identifier>_ is any string not containing _LF_.
       
       `tag`
       ~~~~~
     @@ Documentation/git-fast-import.adoc: lightweight (non-annotated) tags see the `re
       corresponding ref as `refs/tags/RELENG-1_0-FINAL`.
       
      -The value of `<name>` must be a valid refname in Git and therefore
     +-may contain forward slashes.  As `LF` is not valid in a Git refname,
      +The value of _<name>_ must be a valid refname in Git and therefore
     - may contain forward slashes.  As `LF` is not valid in a Git refname,
     ++may contain forward slashes.  As _LF_ is not valid in a Git refname,
       no quoting or escaping syntax is supported here.
       
     + The `from` command is the same as in the `commit` command; see
      @@ Documentation/git-fast-import.adoc: recommended, as the frontend does not (easily) have access to the
       complete set of bytes which normally goes into such a signature.
       If signing is required, create lightweight tags from within fast-import with
     @@ Documentation/git-fast-import.adoc: branch from an existing commit without creat
      +For a detailed description of _<ref>_ and _<commit-ish>_, see above
       under `commit` and `from`.
       
     - The `LF` after the command is optional (it used to be required).
     +-The `LF` after the command is optional (it used to be required).
     ++The _LF_ after the command is optional (it used to be required).
     + 
     + The `reset` command can also be used to create lightweight
     + (non-annotated) tags.  For example:
      @@ Documentation/git-fast-import.adoc: intended for production-quality conversions should always use the
       exact byte count format, as it is more robust and performs better.
       The delimited format is intended primarily for testing fast-import.
     @@ Documentation/git-fast-import.adoc: Exact byte count format::
      +included in _<count>_ and will not be included in the imported data.
       +
      -The `LF` after `<raw>` is optional (it used to be required) but
     -+The `LF` after _<raw>_ is optional (it used to be required) but
     ++The _LF_ after _<raw>_ is optional (it used to be required) but
       recommended.  Always including it makes debugging a fast-import
       stream easier as the next command always starts in column 0
      -of the next line, even if `<raw>` did not end with an `LF`.
     -+of the next line, even if _<raw>_ did not end with an `LF`.
     ++of the next line, even if _<raw>_ did not end with an _LF_.
       
       Delimited format::
       	A delimiter string is used to mark the end of the data.
     @@ Documentation/git-fast-import.adoc: Delimited format::
       +
      -where `<delim>` is the chosen delimiter string.  The string `<delim>`
      -must not appear on a line by itself within `<raw>`, as otherwise
     +-fast-import will think the data ends earlier than it really does.  The `LF`
     +-immediately trailing `<raw>` is part of `<raw>`.  This is one of
      +where _<delim>_ is the chosen delimiter string.  The string _<delim>_
      +must not appear on a line by itself within _<raw>_, as otherwise
     - fast-import will think the data ends earlier than it really does.  The `LF`
     --immediately trailing `<raw>` is part of `<raw>`.  This is one of
     ++fast-import will think the data ends earlier than it really does.  The _LF_
      +immediately trailing _<raw>_ is part of _<raw>_.  This is one of
       the limitations of the delimited format, it is impossible to supply
     - a data chunk which does not have an LF as its last byte.
     +-a data chunk which does not have an LF as its last byte.
     ++a data chunk which does not have an _LF_ as its last byte.
       +
      -The `LF` after `<delim> LF` is optional (it used to be required).
     -+The `LF` after _<delim>_ `LF` is optional (it used to be required).
     ++The _LF_ after _<delim>_ _LF_ is optional (it used to be required).
       
       `alias`
       ~~~~~~~
     @@ Documentation/git-fast-import.adoc: save out all current branch refs, tags and m
       smaller.  During an automatic packfile switch fast-import does not update
       the branch refs, tags or marks.
       
     +@@ Documentation/git-fast-import.adoc: process access to a branch.  However given that a 30 GiB Subversion
     + repository can be loaded into Git through fast-import in about 3 hours,
     + explicit checkpointing may not be necessary.
     + 
     +-The `LF` after the command is optional (it used to be required).
     ++The _LF_ after the command is optional (it used to be required).
     + 
     + `progress`
     + ~~~~~~~~~~
      @@ Documentation/git-fast-import.adoc: on the current import, or on any of fast-import's internal state.
       	LF?
       ....
       
      -The `<any>` part of the command may contain any sequence of bytes
     +-that does not contain `LF`.  The `LF` after the command is optional.
      +The _<any>_ part of the command may contain any sequence of bytes
     - that does not contain `LF`.  The `LF` after the command is optional.
     ++that does not contain _LF_.  The _LF_ after the command is optional.
       Callers may wish to process the output through a tool such as sed to
       remove the leading part of the line, for example:
     + 
      @@ Documentation/git-fast-import.adoc: accessible from the target repository.
       	'cat-blob' SP <dataref> LF
       ....
 4:  c28c7b9f27 = 4:  9c8d7c9287 doc: convert git-fast-export.adoc to synopsis style

-- 
gitgitgadget
