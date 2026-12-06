Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588796;
	b=mnZxXlxhu8R1LNU5aA9jxB/dSvXwY8qGtokSVV/5r1gbYlTrdSpvVDUxtcpHKxbD25y5
	 hPs7oB8vbB35LsVfy9pmjBXHwGziH9TycTKB9nXiSt+G3w285VGjgXVW9VANsObUvTS/7
	 tMFLw+eKHQYmw5jkqPMT/WYKREvwftEd5WCRBd7G45mUDCiimV1KdaCDj6RuuR8+cR2Ng
	 PIWDhN6sppHiXZbAVqr4rHRw4/WE2KasjKDYaN1bzuJHJdMAlLD14daOPrGDXGd9hQOA2
	 LNg/Elykd9MmiIG3n5z+NtIk4Hus0uBY5dHFlWXip8B/7imSNhnMkVTNeZ4pU6+MH9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=4r6ExWLSR5bRj7rlOtYBebd8YYDxsWhCPDHhiDheh8c=;
	b=1J1L2DfDV8vt1wLJ1caYh7lBEZDesvyTI0uhcMPbAnpRn1KH092drLV8S7FCHewLTJiB
	 R1FqxxPlkvCgWBxj9AHcsi7B8Hbv/jAQrOomWyL0vSeJqRBz9XrfCevwSMEuuZDpTM8KP
	 tW+GHng5nvxZ7QRbigtfIui1+siV1SS9l2+Mo4A7mSW7BMEWKFqmXLpFmQOQ4t9mQk68h
	 Kpw2szPTAv4+8FalWMaYP2lSSQLVIHzcliqB4YmvTePTQi8UzVYWrkt3xjEIaxPEzy1ze
	 oBu7ZomvDLEajtIDWpYhN58Gne/6ZJjkdlobR5vng+W7wBlvBtSLNKOmw4uwWjqdXzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ir1HQvrc;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73196606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73196606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ir1HQvrc
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94960131b30so244082685a.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588794; x=1797193594; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4r6ExWLSR5bRj7rlOtYBebd8YYDxsWhCPDHhiDheh8c=;
        b=ir1HQvrcAPJCIuWBypQskTzPOi9DMYktk38A/9vFfC1Dtz06GYz7RoqDsL70Xe3LKW
         NEkYoEHUTuHxrP0KnFTE8Rfmg8GzLFBHvvUBeh01mskOPRA3S2Pf4Ff+d6KOT3ycL89r
         NzcXhvUxPP44gSqTg71Yhrh+LR3BBh0Qz1sTdj8Rc6a5TcoIT6KMLVawIZuTWl6rZID1
         vrMKcaPO1/cQclrbxDLVRp9UwLK9i6wSH+Ugzz8uy/+F2urpPbOd+uD7gvUKafTVdfkO
         vTkhkOKrUoNXHI5CH+Q+7E6d+XGMulsRcU6Dbc0yyOoSMQnFTM6vCiD9TzKFwiqj+w/g
         43Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588794; x=1797193594;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4r6ExWLSR5bRj7rlOtYBebd8YYDxsWhCPDHhiDheh8c=;
        b=DRJ0m+yiyOHzWdZqH+hzvlkSoeHJocHpFIaGjDOXQlF5EE93B3z+1wrREoNILK4twN
         mI9oT/j8y8H2pPC4/yDj4L6UTgyAvLy/TNaogUz1VW+55kcbmSWgP4+I82c2BXa6IF7h
         3V81Rsv0bOV3+a1XCXjRfRcDGi8F2j8bu8eVHI5SorBggImw6Ojk7dp4gHvIgUXr/Yx5
         7Jsbc1SbmNwbKABwBYMMeVuw7Y/xZwGtKoIv40ZaNpEGzRmCYq7igtkVyJjdhHeW8Fse
         1Femn1VlHHM0opZwvpR5ZV8zMyjZ0QPYeXGqcu67xEF8pnhRXQ26l5lBrPd87ZWUfqOq
         dCPQ==
X-Gm-Message-State: APuU4Z+dzMcO2ZF1hTap+WAWp4409fGIwvpDKv9xI2GGu3SwDUvgPBop
	S0NU2InP9/Vx+gykjpwUgkX36QdYxqdy5C8Q+RW1awvqCqcvwZShes3QlIfLYw==
X-Gm-Gg: AZFdTZfsO0cnZ3OKl/zj34QFRH0WP6DRxko4KsPn4eV7YQoqSluCyPHfXFBdlpZqww4
	Mp9/eOq7QlSbbZsg53hfGaDRtMfhWXpqmctbJ5MkP3E1NsdL7EtMzeGYvUZlzgwJsQS+tc51wOd
	rjeRTF6mfdh5RVYrtO5YCeD8Yg4Lob0bRLISVPzTdGUqUvp5nKyUL8eLVTzmlg4KAfPy2Jm3RqO
	CG4FcWdhaEx18EtMsoswczQP7QGBp82dkoUu2NaUG5LwSfaCNG60+jEUSF2RQsBXGxLZax2veto
	X1mrZCOe3IdhfZ8AACEh6OrdGxt15rdtDgZoXRc7V2WtCiuN/9EttcTvcb4jKJss+cs5AYizUdM
	cq0KqbPolkSKked1OZVRH/8SQy4/35lqSoPTFvW+1r53FaUm8aUkfE1Bz7J82P1BonVEFr6CxSn
	/zjVkrREBxKscV8YErhTlqHN+v6ZPlo/nePOv2QBW8CUNOaWPpLKL0cInOnkvji32WsWoISVHCB
	p+CYlRUJ/9BTDZ/g6f134l9wt92WZHSqO1XnG5K6Ya+k7zKXbnHGYFW7Kw4yjUF6w0Zzise+nZd
	IeSjuuZ9YYGqkWDvU/DIxFJzLsHxQM0=
X-Received: by 2002:a05:620a:19a8:b0:93e:c12c:f128 with SMTP id af79cd13be357-94a82f34c97mr1251532785a.67.1796588793880;
        Sun, 06 Dec 2026 12:26:33 -0800 (PST)
Received: from [127.0.0.1] ([20.65.86.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm754910685a.31.2026.12.06.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:26:33 -0800 (PST)
Message-Id: <pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
From: "=?UTF-8?Q?Jean-No=C3=ABl?= Avila via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 06 Dec 2026 20:26:27 +0000
Subject: [PATCH v2 0/4] doc: convert git-svn, git-fast-{import,export} to synopsis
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
 Documentation/git-fast-import.adoc   |  409 +++++------
 Documentation/git-svn.adoc           | 1002 ++++++++++++--------------
 6 files changed, 949 insertions(+), 846 deletions(-)
 create mode 100644 Documentation/config/svn.adoc


base-commit: f7de81456940dd6f3274e461149bba12965de609
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2324%2Fjnavila%2Fsynopsis-style-svn-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2324/jnavila/synopsis-style-svn-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2324

Range-diff vs v1:

 1:  7d5ab0faa0 ! 1:  55175c4b15 doc: apply synopsis style conversion with git-svn
     @@ Documentation/git-svn.adoc: Examples:
       
      -'rebase'::
      -	This fetches revisions from the SVN parent of the current HEAD
     +-	and rebases the current (uncommitted to SVN) work against it.
      +`rebase`::
      +	Fetch revisions from the SVN parent of the current HEAD
     - 	and rebases the current (uncommitted to SVN) work against it.
     ++	and rebase the current (uncommitted to SVN) work against it.
       +
      -This works similarly to `svn update` or 'git pull' except that
      -it preserves linear history with 'git rebase' instead of
     @@ Documentation/git-svn.adoc: When an optional Git branch name (or a Git commit ob
       	reused if a user is later given access to an alternate transport
       	method (e.g. `svn+ssh://` or `https://`) for commit.
       +
     --[verse]
     -+[synopsis]
     - config key: svn-remote.<name>.commiturl
     - config key: svn.commiturl (overwrites all svn-remote.<name>.commiturl options)
     + [verse]
     +-config key: svn-remote.<name>.commiturl
     +-config key: svn.commiturl (overwrites all svn-remote.<name>.commiturl options)
     ++config key: `svn-remote.<name>.commiturl`
     ++config key: `svn.commiturl` (overwrites all `svn-remote.<name>.commiturl` options)
       +
     + Note that the SVN URL of the commiturl config key includes the SVN branch.
     + If you rather want to set the commit URL for an entire SVN repository use
      @@ Documentation/git-svn.adoc: svn-remote.<name>.pushurl instead.
       Using this option for any other purpose (don't ask) is very strongly
       discouraged.
     @@ Documentation/git-svn.adoc: svn-remote.<name>.pushurl instead.
       	(e.g. `--mergeinfo="/branches/foo:1-10"`). All svn server versions can
       	store this information (as a property), and svn clients starting from
      @@ Documentation/git-svn.adoc: discouraged.
     - 	branches, use a single space character between the branches
       	(`--mergeinfo="/branches/foo:1-10 /branches/bar:3,5-6,8"`)
       +
     --[verse]
     -+[synopsis]
     - config key: svn.pushmergeinfo
     + [verse]
     +-config key: svn.pushmergeinfo
     ++config key: `svn.pushmergeinfo`
       +
       This option will cause git-svn to attempt to automatically populate the
      -svn:mergeinfo property in the SVN repository when possible. Currently, this can
     @@ Documentation/git-svn.adoc: discouraged.
      -	Take the commit message from the given file. This option
      +`-F <filename>`;;
      +`--file=<filename>`;;
     -+	Take the commit message from the file `<filename>`. This option
     ++	Take the commit message from the file _<filename>_. This option
       	disables the `--edit` option.
       
      -'info'::
     @@ Documentation/git-svn.adoc: be incomplete in the first place.  Then:
      -This allows revision ranges for partial/cauterized history
      -to be supported.  $NUMBER, $NUMBER1:$NUMBER2 (numeric ranges),
      -$NUMBER:HEAD, and BASE:$NUMBER are all supported.
     -+`<rev-num>`, `<ref-num-1>:<rev-num-2>` (numeric ranges),
     ++`<rev-num>`, `<rev-num-1>:<rev-num-2>` (numeric ranges),
      +`<rev-num>:HEAD`, and `BASE:<rev-num>` are all supported.
       +
       This can allow you to make partial mirrors when running fetch;
     @@ Documentation/git-svn.adoc: be incomplete in the first place.  Then:
       +
       [verse]
      -config key: svn.authorsfile
     -+config key: `svn.authorsfile`
     - 
     +-
      ---authors-prog=<filename>::
      -	If this option is specified, for each SVN committer name that
      -	does not exist in the authors file, the given file is executed
      -	with the committer name as the first argument.  The program is
      -	expected to return a single line of the form "Name <email>" or
     +-	"Name <>", which will be treated as if included in the authors
     ++config key: `svn.authorsfile`
     ++
      +`--authors-prog=<program>`::
     -+	Execute `<program>` for each SVN committer name that
     ++	Execute _<program>_ for each SVN committer name that
      +	does not exist in the authors file, with the committer name as the
      +	first argument.  The program is
     -+	expected to return a single line of the form "Name _<email>_" or
     - 	"Name <>", which will be treated as if included in the authors
     ++	expected to return a single line of the form "`<name> <<email>>`" or
     ++	"`<name> <>`", which will be treated as if included in the authors
       	file.
       +
      -Due to historical reasons a relative 'filename' is first searched
      -relative to the current directory for 'init' and 'clone' and relative
      -to the root of the working tree for 'fetch'. If 'filename' is
      -not found, it is searched like any other command in '$PATH'.
     -+Due to historical reasons a relative `filename` is first searched
     ++Due to historical reasons _<program>_ is first searched
      +relative to the current directory for `init` and `clone` and relative
     -+to the root of the working tree for `fetch`. If `filename` is
     ++to the root of the working tree for `fetch`. If _<program>_ is
      +not found, it is searched like any other command in `$PATH`.
       +
       [verse]
 2:  b6063c41e5 ! 2:  2f22dd541a doc: git-svn: add missing config options to the documentation
     @@ Metadata
      Author: Jean-Noël Avila <jn.avila@free.fr>
      
       ## Commit message ##
     -    doc: git-svn: add missing config options to the documentation
     +    doc: git-svn: move existing configuration options in config/svn.adoc
      
     -    The configuration options of git-svn are not treated like the other
     -    configuration options in the documentation. They are not listed in the
     -    config.adoc file and they are not documented in a dedicated file.
     +    The configuration options of git-svn are not treated like the
     +    configuration options of other commands: they are not listed in
     +    config.adoc and they are not documented in a dedicated file.
     +
     +    Create Documentation/config/svn.adoc, include it from config.adoc, and
     +    move the descriptions of the svn.* and svn-remote.<name>.* options
     +    there, expanding the ones that were only mentioned with a "config key:"
     +    line in git-svn.adoc so that they are fully described in
     +    git-config(1).  git-svn.adoc now includes config/svn.adoc from its
     +    CONFIGURATION section instead of carrying its own copy.
     +
     +    This is not yet an attempt to document every configuration variable
     +    read by git-svn.perl and perl/Git/SVN.pm; options such as svn.repack,
     +    svn.localtime and svn-remote.<name>.url remain undocumented for now.
      
          Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
      
     @@ Documentation/config/svn.adoc (new)
      +`svn.authorsProg`::
      +	Specify a program to execute for each SVN committer name not found in
      +	the authors file.  The committer name is passed as the first argument;
     -+	the program must return a single line of the form `Name <email>` or
     -+	`Name <>`, which is treated as if it were an entry in the authors file.
     ++	the program must return a single line of the form "`<name> <<email>>`" or
     ++	"`<name> <>`", which is treated as if it were an entry in the authors
     ++	file.
      ++
     -+Due to historical reasons a relative filename is first searched relative
     ++Due to historical reasons a relative _<program>_ is first searched relative
      +to the current directory for `init` and `clone` and relative to the root
     -+of the working tree for `fetch`. If the filename is not found, it is
     ++of the working tree for `fetch`. If _<program>_ is not found, it is
      +searched like any other command in `$PATH`.
      +
      +`svn.edit`::
     @@ Documentation/config/svn.adoc (new)
      +	`commit-diff` commands.
      +
      +`svn.findcopiesharder`::
     ++	Boolean.  Pass `--find-copies-harder` directly to
     ++	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
     ++	`commit-diff` commands.
     ++
      +`svn.l`::
     -+	Pass `--find-copies-harder` and `-l<num>` directly to
     ++	Integer.  Pass `-l<num>` directly to
      +	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
      +	`commit-diff` commands.
      +
     @@ Documentation/config/svn.adoc (new)
      +If an SVN revision has a property, `svm:headrev`, it is likely
      +that the revision was created by SVN::Mirror (also used by SVK).
      +The property contains a repository UUID and a revision.  We want
     -+to make it look like we are mirroring the original URL, so
     -+introduce a helper function that returns the original identity
     -+URL and UUID, and use it when generating metadata in commit
     -+messages.
     ++to make it look like we are mirroring the original URL.
      +
      +`svn.useSvnsyncProps`::
      +`svn-remote.<name>.useSvnsyncprops`::
     @@ Documentation/config/svn.adoc (new)
      +	via either `useSvmProps` or `useSvnsyncProps`.
      
       ## Documentation/git-svn.adoc ##
     -@@ Documentation/git-svn.adoc: config key: `svn.followparent`
     - CONFIG FILE-ONLY OPTIONS
     - ------------------------
     +@@ Documentation/git-svn.adoc: ADVANCED OPTIONS
     + [verse]
     + config key: `svn.followparent`
       
     +-CONFIG FILE-ONLY OPTIONS
     +-------------------------
     +-
      -`svn.noMetadata`::
      -`svn-remote.<name>.noMetadata`::
      -	Remove the `git-svn-id:` lines at the end of every commit.
     @@ Documentation/git-svn.adoc: config key: `svn.followparent`
      -	empty directories will only be created if the `git svn mkdirs`
      -	command is run explicitly.  If unset, `git svn` assumes this
      -	option to be "true".
     -+include::config/svn.adoc[]
     +-
     +-Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
     +-options all affect the metadata generated and used by `git svn`; they
     +-*must* be set in the configuration file before any history is imported
     +-and these settings should never be changed once they are set.
     +-
     +-Additionally, only one of these options can be used per svn-remote
     +-section because they affect the `git-svn-id:` metadata line, except
     +-for `rewriteRoot` and `rewriteUUID` which can be used together.
     +-
     +-
     + BASIC EXAMPLES
     + --------------
       
     - Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
     - options all affect the metadata generated and used by `git svn`; they
     +@@ Documentation/git-svn.adoc: with different name spaces.  For example:
     + CONFIGURATION
     + -------------
     + 
     ++include::includes/cmd-config-section-all.adoc[]
     ++
     ++include::config/svn.adoc[]
     ++
     ++Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
     ++options all affect the metadata generated and used by `git svn`; they
     ++*must* be set in the configuration file before any history is imported
     ++and these settings should never be changed once they are set.
     ++
     ++Additionally, only one of these options can be used per svn-remote
     ++section because they affect the `git-svn-id:` metadata line, except
     ++for `rewriteRoot` and `rewriteUUID` which can be used together.
     ++
     + `git svn` stores [svn-remote] configuration information in the
     + repository `$GIT_DIR/config` file.  It is similar the core Git
     + [remote] sections except `fetch` keys do not accept glob
 3:  a50bc32d0b ! 3:  2fb5b7eb26 doc: convert git-fast-import.adoc to synopsis style
     @@ Documentation/git-fast-import.adoc: Options for Frontends
       
      ---import-marks-if-exists=<file>::
      -	Like --import-marks but instead of erroring out, silently
     +-	skips the file if it does not exist.
      +`--import-marks-if-exists=<file>`::
      +	Load marks like `--import-marks` but, instead of erroring out, silently
     - 	skips the file if it does not exist.
     ++	skip the file if it does not exist.
       
      ---relative-marks::
      ---no-relative-marks::
     @@ Documentation/git-fast-import.adoc: Date Formats
      +	It is also fast-import's default format, if `--date-format` was
       	not specified.
       +
     - The time of the event is specified by `<time>` as the number of
     -@@ Documentation/git-fast-import.adoc: written as an ASCII decimal integer.
     +-The time of the event is specified by `<time>` as the number of
     ++The time of the event is specified by _<time>_ as the number of
     + seconds since the UNIX epoch (midnight, Jan 1, 1970, UTC) and is
     + written as an ASCII decimal integer.
       +
     - The local offset is specified by `<offutc>` as a positive or negative
     +-The local offset is specified by `<offutc>` as a positive or negative
     ++The local offset is specified by _<offutc>_ as a positive or negative
       offset from UTC.  For example EST (which is 5 hours behind UTC)
      -would be expressed in `<tz>` by ``-0500'' while UTC is ``+0000''.
     -+would be expressed in `<tz>` by `-0500` while UTC is `+0000`.
     - The local offset does not affect `<time>`; it is used only as an
     +-The local offset does not affect `<time>`; it is used only as an
     ++would be expressed in _<tz>_ by `-0500` while UTC is `+0000`.
     ++The local offset does not affect _<time>_; it is used only as an
       advisement to help formatting routines display the timestamp.
       +
       If the local offset is not available in the source material, use
     @@ Documentation/git-fast-import.adoc: and some sanity checks on the numeric values
       received from email.
       +
       Some malformed strings may be accepted as valid dates.  In some of
     +@@ Documentation/git-fast-import.adoc: ambiguity in parsing.
     + 
     + `now`::
     + 	Always use the current time and time zone.  The literal
     +-	`now` must always be supplied for `<when>`.
     ++	`now` must always be supplied for _<when>_.
     + +
     + This is a toy format.  The current time and time zone of this system
     + is always copied into the identity string at the time it is being
      @@ Documentation/git-fast-import.adoc: time zone.
       This particular format is supplied as it's short to implement and
       may be useful to a process that wants to create a new commit
     @@ Documentation/git-fast-import.adoc: the fields in `author`, as they are identica
       their syntax.
       
       `gpgsig`
     +@@ Documentation/git-fast-import.adoc: or other cryptographic signature that signs the commit data.
     + 
     + The `gpgsig` command takes two arguments:
     + 
     +-* `<git-hash-algo>` specifies which Git object format this signature
     ++* _<git-hash-algo>_ specifies which Git object format this signature
     +   applies to, either `sha1` or `sha256`. This allows to know which
     +   representation of the commit was signed (the SHA-1 or the SHA-256
     +   version) which helps with both signature verification and
     +   interoperability between repos with different hash functions.
     + 
     +-* `<signature-format>` specifies the type of signature, such as
     ++* _<signature-format>_ specifies the type of signature, such as
     +   `openpgp`, `x509`, `ssh`, or `unknown`. This is a convenience for
     +   tools that process the stream, so they don't have to parse the ASCII
     +   armor to identify the signature type.
      @@ Documentation/git-fast-import.adoc: as the current commit on that branch is automatically assumed to
       be the first ancestor of the new commit.
       
     @@ Documentation/git-fast-import.adoc: as the current commit on that branch is auto
       
       * The name of an existing branch already in fast-import's internal branch
         table.  If fast-import doesn't know the name, it's treated as a SHA-1
     +   expression.
     + 
     +-* A mark reference, `:<idnum>`, where `<idnum>` is the mark number.
     ++* A mark reference, `:<idnum>`, where _<idnum>_ is the mark number.
     + +
     + The reason fast-import uses `:` to denote a mark reference is this character
     + is not legal in a Git branch name.  The leading `:` makes it easy
      @@ Documentation/git-fast-import.adoc: Marks must be declared (via `mark`) before they can be used.
       * A complete 40 byte or abbreviated commit SHA-1 in hex.
       
     @@ Documentation/git-fast-import.adoc: Inline data format::
       expressions also accepted by `from` (see above).
       
       `mark`
     -@@ Documentation/git-fast-import.adoc: where `<object-identifier>` is any string not containing LF.
     +@@ Documentation/git-fast-import.adoc: command the `mark` command appears within.  This can be `commit`,
     + 	'mark' SP ':' <idnum> LF
     + ....
     + 
     +-where `<idnum>` is the number assigned by the frontend to this mark.
     +-The value of `<idnum>` is expressed as an ASCII decimal integer.
     ++where _<idnum>_ is the number assigned by the frontend to this mark.
     ++The value of _<idnum>_ is expressed as an ASCII decimal integer.
     + The value 0 is reserved and cannot be used as
     + a mark.  Only values greater than or equal to 1 may be used as marks.
     + 
     + New marks are created automatically.  Existing marks can be moved
     +-to another object simply by reusing the same `<idnum>` in another
     ++to another object simply by reusing the same _<idnum>_ in another
     + `mark` command.
     + 
     + `original-oid`
     +@@ Documentation/git-fast-import.adoc: may have uses for this information
     + 	'original-oid' SP <object-identifier> LF
     + ....
     + 
     +-where `<object-identifier>` is any string not containing LF.
     ++where _<object-identifier>_ is any string not containing LF.
     + 
     + `tag`
     + ~~~~~
       Creates an annotated tag referring to a specific commit.  To create
       lightweight (non-annotated) tags see the `reset` command below.
       
     @@ Documentation/git-fast-import.adoc: Exact byte count format::
      -where `<count>` is the exact number of bytes appearing within
      -`<raw>`.  The value of `<count>` is expressed as an ASCII decimal
      -integer.  The `LF` on either side of `<raw>` is not
     +-included in `<count>` and will not be included in the imported data.
      +where _<count>_ is the exact number of bytes appearing within
      +_<raw>_.  The value of _<count>_ is expressed as an ASCII decimal
     -+integer.  The `LF` on either side of _<raw>_ is not
     - included in `<count>` and will not be included in the imported data.
     ++integer.  The _LF_ on either side of _<raw>_ is not
     ++included in _<count>_ and will not be included in the imported data.
       +
      -The `LF` after `<raw>` is optional (it used to be required) but
      +The `LF` after _<raw>_ is optional (it used to be required) but
     @@ Documentation/git-fast-import.adoc: it does not.
      -import-marks-if-exists::
      -	Like --import-marks except in two respects: first, only one
      -	"feature import-marks" or "feature import-marks-if-exists"
     +-	command is allowed per stream; second, an --import-marks=
     +-	or --import-marks-if-exists command-line option overrides
     +-	any of these "feature" commands in the stream; third,
     +-	"feature import-marks-if-exists" like a corresponding
      +
      +`import-marks`::
      +`import-marks-if-exists`::
      +	Use the corresponding marks option with two differences: first, only one
     -+  `feature import-marks` or `feature import-marks-if-exists`
     - 	command is allowed per stream; second, an --import-marks=
     --	or --import-marks-if-exists command-line option overrides
     --	any of these "feature" commands in the stream; third,
     --	"feature import-marks-if-exists" like a corresponding
     -+  or the `--import-marks-if-exists` command-line option overrides
     -+  any of these `feature` commands in the stream; third,
     -+  `feature import-marks-if-exists` like a corresponding
     ++	`feature import-marks` or `feature import-marks-if-exists`
     ++	command is allowed per stream; second, an `--import-marks=`
     ++	or the `--import-marks-if-exists` command-line option overrides
     ++	any of these `feature` commands in the stream; third,
     ++	`feature import-marks-if-exists` like a corresponding
       	command-line option silently skips a nonexistent file.
       
      -get-mark::
 4:  814dfdddf6 ! 4:  c28c7b9f27 doc: convert git-fast-export.adoc to synopsis style
     @@ Documentation/git-fast-export.adoc: linkgit:git-rev-list[1]).
      -	In addition to labelling blobs and commits with mark ids, also
      -	label tags.  This is useful in conjunction with
      +`--mark-tags`::
     -+	Label tags  with mark ids in addition of blobs and commits.
     ++	Label tags with mark ids in addition to blobs and commits.
      +	This is useful in conjunction with
       	`--export-marks` and `--import-marks`, and is also useful (and
       	necessary) for exporting of nested tags.  It does not hurt
     @@ Documentation/git-fast-export.adoc: by keeping the marks the same across runs.
      +	and will make `master~4` no longer have `master~5` as
      +	a parent (though both the old `master~4` and new
      +	`master~4` will have all the same files). Note that the resulting stream
     -+	can only be used by a repository which 	  already contains the necessary parent
     ++	can only be used by a repository which already contains the necessary parent
       	commits.
       
      ---show-original-ids::
     @@ Documentation/git-fast-export.adoc: by keeping the marks the same across runs.
       	which refer to older commits, or for stripping blobs by id).
       
      ---reencode=(yes|no|abort)::
     -+`--reencode=(yes|no|abort)`::
     - 	Specify how to handle `encoding` header in commit objects.  When
     +-	Specify how to handle `encoding` header in commit objects.  When
      -	asking to 'abort' (which is the default), this program will die
      -	when encountering such a commit object.  With 'yes', the commit
      -	message will be re-encoded into UTF-8.  With 'no', the original
      -	encoding will be preserved.
     -+	asking to one of the following values:
     ++`--reencode=(yes|no|abort)`::
     ++	Specify how to handle `encoding` header in commit objects. Possible
     ++	values are:
      ++
      +`abort`;; Die when encountering a commit object with an `encoding` header.
      +This is the default.
     @@ Documentation/git-fast-export.adoc: by keeping the marks the same across runs.
       	be specified.
       
      -[<git-rev-list-args>...]::
     +-	A list of arguments, acceptable to 'git rev-parse' and
     +-	'git rev-list', that specifies the specific objects and references
      +`<git-rev-list-args>...`::
     - 	A list of arguments, acceptable to 'git rev-parse' and
     - 	'git rev-list', that specifies the specific objects and references
     ++	A list of arguments, acceptable to `git rev-parse` and
     ++	`git rev-list`, that specifies the specific objects and references
       	to export.  For example, `master~10..master` causes the
     -@@ Documentation/git-fast-export.adoc: by keeping the marks the same across runs.
     + 	current master reference to be exported along with all objects
     + 	added since its 10th ancestor commit and (unless the
     +-	--reference-excluded-parents option is specified) all files
     +-	common to master{tilde}9 and master{tilde}10.
     ++	`--reference-excluded-parents` option is specified) all files
     ++	common to `master~9` and `master~10`.
     + 
       EXAMPLES
       --------
       

-- 
gitgitgadget
