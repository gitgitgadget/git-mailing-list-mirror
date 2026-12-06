Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588798;
	b=O4HrzOrMEOQOcMIa+NYz7LpK3ednpbET+Zul/zZJnr6t0ZTDysazO8OTYv2KTzdKfSAb
	 qNMu6up1/H2yKGNElzn1E80TWH5wfTdxuUt+8AcU5yd3w1/lzW8fbRtkB3ih+Ko7wAHGf
	 An3YID5fte43vxuXuwbvcl8U8JBxp1/u/lJ9IWPpecfQdQMn5SH8U0spVrvoPi/vSuBaM
	 6v5gYz3gHNsfWIFRuO1bsvwxIUpfD/quJ1Wr7dwKsIdP3EdG3SpfUCD4qzMgnhYXRHntE
	 tX8zPNzAT2c6Ci4XMW5/npWaf/hY+fkJQGiA9s4hy/nduRwooXpXmj31m1mnnem8pOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=ix6dtCMMTgvKarOzeP3qQ+35tEeU1mAd59X3Y71qI0A=;
	b=pKDEakMJXPQiu7IXG/gF5wdlnuKa6WACDo/+FUloiy0hJSw8YM7Wok7hsrondsXuZPVN
	 C2Ix2eY1HBXlkBWMC/ISigy+4OnRHzQnjsAXleRpCLwcpjYJkhnZyxik7zWjCVWLj8/ek
	 W/m8zhpaPO96lYzxHNiplBZcvimmQ6ckvqD6Sj2XKO7AziMKfEFdNY6Hh3UQGnWGi/MCS
	 uQvlrINWzBK53cwqzWiIQ59Ga992GfpkxHouDlTm1wdHx7U6jV1JGkOFOUJX3LQh0kW+e
	 Bna57opfwBDp9+1uSpwkkSXUhi4XWK5eksCvql95lyKK6gp+0LnCn5MSBSdrh6Ezwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a6g4D/w0";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1237B606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1237B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6g4D/w0
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e7af9a67fso19196456d6.2
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588797; x=1797193597; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ix6dtCMMTgvKarOzeP3qQ+35tEeU1mAd59X3Y71qI0A=;
        b=a6g4D/w0QoN4qsgkpwIYQ5D/a9ZYMXQ1nnHEmUWqAqzixuWtorO1VFXvjZW7fMzYNc
         CAr4SC2rBdOD1nWQ2OWNGc2a4yjSJe5XhLdvMdHLqmGUYuk0q7O4u6L93ztG3kw+RBGw
         ES3JEPyKfH2AX6IrnTBs24fyZLQ6p1i5HFUDnrguB953Uqu8m8D88dI+JRAWHhYp0C2K
         VSQC7uVyOOQ78Wk2m3l4hwXIpLUf6h+tQbewgsIZy9p0u5N67l0Z7LuWdEUctKN9kCyt
         GfjqiXaVuNK1Un5brlEBEKyteW0jc5MxfbP/sdxO89nrMPLXaEwgCH3CR9SONMY1IsKo
         3y+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588797; x=1797193597;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ix6dtCMMTgvKarOzeP3qQ+35tEeU1mAd59X3Y71qI0A=;
        b=mP7RpWekP41yplmra0o3diOj7V9aXzGugHiMg5oMkBh4y6+CZ4Jv8/NCO+f98nflAV
         hUk0txbwpvO8by2P/cNAoxcUHOZ5CFo0sP7mpP1wK0eWfFiF9bXNy93MSJZVM+KOjtDa
         P/mbVc+HpTrFg+6a8Hz9Y7WheFQF5v5bIz4BGTVHl/3z2RUNnsDI9ZvpvlgIkmnLpY6T
         zHxtwXJ/7YW+67N3lUOEoRZz8hA10JfKpgsMjQgxr4cuPJGnKNFfIzyO14Z6ivzeQnFF
         Zc7Wlk8ttWki+e9O6ioqabJQ2yeFDUIJvh9z8HFRL9mRYM3GzvNxLGFu8CSvK9spPAEK
         O23w==
X-Gm-Message-State: AB4q+uHwb1hTzbe4e+HqiIVOetFAReoyst4GntHH+PVf1eTC5al5+Mo6
	sCS+MfblU7ef4tvJtuNrBeDIS8gtjKE0hHwYlcB/P6bnvu7KmDurNGhYo7zZng==
X-Gm-Gg: AZFdTZeOUVWERUuU9ha3JJ8aBhX5iHa8TnawGE1isOnteGVQvF+ArniyYpysJxCNJjU
	b/noVUkVJzgNYIOg/LI96Xc8rlGvma9dJwBonQwgGjh6us4IiZ8s1S/B4t0pA3aRY28PfvC5liY
	LDrWPHU+XWAupGvJzVWS8nm8nHTOj/uahkg1dLV47CP9VVI9LYxinAV4nXxV4zRQ+fScX9LTyV1
	fxgdiuBI5lZjJ/GQD2bK/+PCaQjLjVePtwK41V9Ufc1PBO2PytkSANQlcSot/kgAoyukHLb0EFs
	D0J/C24nyV8h/BStmNhRv1hsT4JJ/VuWPCOy5PITCyVJXgMl3ISlShfjNszWiDY3EREzRYg9R6q
	jQzD5o6o9hHatqwIrQqjurCl60ZUXj5V/cqKJT6ohKfmIygIHa3tDnzbfqkD7Ej7bOmaBYRHOtb
	7zYAElFXu4l+SQxw1ONztZCpdh3UfPZN6hwVoTCOGzAjHjOPY4LUsDj1K40u5fx9wC7x9cfuL4c
	+mCVT+ICrCgg2fwd2Ms+jej6ogLTSJmuz/oqyP8FSHoi/jCMnL3H0QBFqDH/G9qquqMBr0wR0Jx
	NvAB+OKkzfQaSPynJVgAJn8/Q5XdvDc=
X-Received: by 2002:a05:6214:3014:b0:921:3766:8307 with SMTP id 6a1803df08f44-921e244e2b6mr123471116d6.10.1796588796471;
        Sun, 06 Dec 2026 12:26:36 -0800 (PST)
Received: from [127.0.0.1] ([20.65.86.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm74986876d6.20.2026.12.06.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:26:36 -0800 (PST)
Message-Id: <2f22dd541ab0f79391370cfe0e272e171c087c3b.1796588791.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Jean-No=C3=ABl=20Avila?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 06 Dec 2026 20:26:29 +0000
Subject: [PATCH v2 2/4] doc: git-svn: move existing configuration options in
 config/svn.adoc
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
Cc: =?UTF-8?Q?Jean-No=C3=ABl?= Avila <jn.avila@free.fr>,
    =?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>

From: =?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>

The configuration options of git-svn are not treated like the
configuration options of other commands: they are not listed in
config.adoc and they are not documented in a dedicated file.

Create Documentation/config/svn.adoc, include it from config.adoc, and
move the descriptions of the svn.* and svn-remote.<name>.* options
there, expanding the ones that were only mentioned with a "config key:"
line in git-svn.adoc so that they are fully described in
git-config(1).  git-svn.adoc now includes config/svn.adoc from its
CONFIGURATION section instead of carrying its own copy.

This is not yet an attempt to document every configuration variable
read by git-svn.perl and perl/Git/SVN.pm; options such as svn.repack,
svn.localtime and svn-remote.<name>.url remain undocumented for now.

Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
---
 Documentation/config.adoc     |   2 +
 Documentation/config/svn.adoc | 177 ++++++++++++++++++++++++++++++++++
 Documentation/git-svn.adoc    | 113 +++-------------------
 3 files changed, 192 insertions(+), 100 deletions(-)
 create mode 100644 Documentation/config/svn.adoc

diff --git a/Documentation/config.adoc b/Documentation/config.adoc
index aa6360e230..c853578cac 100644
--- a/Documentation/config.adoc
+++ b/Documentation/config.adoc
@@ -610,6 +610,8 @@ include::config/status.adoc[]
 
 include::config/submodule.adoc[]
 
+include::config/svn.adoc[]
+
 include::config/tag.adoc[]
 
 include::config/tar.adoc[]
diff --git a/Documentation/config/svn.adoc b/Documentation/config/svn.adoc
new file mode 100644
index 0000000000..5a9a976752
--- /dev/null
+++ b/Documentation/config/svn.adoc
@@ -0,0 +1,177 @@
+`svn.addAuthorFrom`::
+	Append a `From:` line based on the Git commit's author string when
+	committing to SVN from Git (as part of `set-tree` or `dcommit`
+	operations), if the existing log message doesn't already have a `From:`
+	or `Signed-off-by` trailer.  Using this together with `svn.useLogAuthor`
+	will retrieve a valid author string for all commits.
+
+`svn.authorsfile`::
+	Specify the path to the authors file used to map SVN committer names to
+	Git author identities.  The file uses the same syntax as `git cvsimport`,
+	with an optional empty email address written as `<>`.  If set and `git svn`
+	encounters an SVN committer name not present in the file, the operation
+	is aborted until the entry is added.
+
+`svn.authorsProg`::
+	Specify a program to execute for each SVN committer name not found in
+	the authors file.  The committer name is passed as the first argument;
+	the program must return a single line of the form "`<name> <<email>>`" or
+	"`<name> <>`", which is treated as if it were an entry in the authors
+	file.
++
+Due to historical reasons a relative _<program>_ is first searched relative
+to the current directory for `init` and `clone` and relative to the root
+of the working tree for `fetch`. If _<program>_ is not found, it is
+searched like any other command in `$PATH`.
+
+`svn.edit`::
+	Open an editor for the commit message before committing to SVN.
+	This is off by default for commit objects and forced on when
+	committing tree objects.  Used with the `dcommit`, `set-tree` and
+	`commit-diff` commands.
+
+`svn.findcopiesharder`::
+	Boolean.  Pass `--find-copies-harder` directly to
+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
+	`commit-diff` commands.
+
+`svn.l`::
+	Integer.  Pass `-l<num>` directly to
+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
+	`commit-diff` commands.
+
+`svn.followparent`::
+	Track the copy history of each tracked branch to determine a suitable
+	parent for the first Git commit on the branch.  This is especially
+	helpful when tracking a directory that has been moved around within the
+	repository.  Disabling this feature may speed up cloning.
+	Enabled by default; set to `false` to disable.
+
+`svn.noMetadata`::
+`svn-remote.<name>.noMetadata`::
+	Remove the `git-svn-id:` lines at the end of every commit.
++
+This option can only be used for one-shot imports as `git svn`
+will not be able to fetch again without metadata. Additionally,
+if you lose your `$GIT_DIR/svn/**/.rev_map.*` files, `git svn` will not
+be able to rebuild them.
++
+The `git svn log` command will not work on repositories using
+this, either.  Using this conflicts with the `useSvmProps`
+option for (hopefully) obvious reasons.
++
+This option is NOT recommended as it makes it difficult to track down
+old references to SVN revision numbers in existing documentation, bug
+reports, and archives.  If you plan to eventually migrate from SVN to
+Git and are certain about dropping SVN history, consider
+https://github.com/newren/git-filter-repo[git-filter-repo] instead.
+filter-repo also allows reformatting of metadata for ease-of-reading
+and rewriting authorship info for non-"svn.authorsFile" users.
+
+`svn.pushmergeinfo`::
+	Cause `git svn` to attempt to automatically populate the
+	`svn:mergeinfo` property in the SVN repository when possible.
+	Currently this can only be done when dcommitting non-fast-forward
+	merges where all parents but the first have already been pushed into SVN.
+
+`svn.rmdir`::
+	Remove directories from the SVN tree when they contain no files.
+	SVN can version empty directories; they are not removed by default
+	when all files are deleted.  Since Git cannot track empty directories,
+	enabling this flag makes commits to SVN behave more like Git.
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
+
+`svn.useLogAuthor`::
+	Use the first `From:` line or `Signed-off-by` trailer found in the
+	log message as the author string when retrieving SVN commits into Git
+	(as part of `fetch`, `rebase`, or `dcommit` operations).
+
+`svn.useSvmProps`::
+`svn-remote.<name>.useSvmProps`::
+	Re-map repository URLs and UUIDs from mirrors created using SVN::Mirror
+	(or svk) for metadata.
++
+If an SVN revision has a property, `svm:headrev`, it is likely
+that the revision was created by SVN::Mirror (also used by SVK).
+The property contains a repository UUID and a revision.  We want
+to make it look like we are mirroring the original URL.
+
+`svn.useSvnsyncProps`::
+`svn-remote.<name>.useSvnsyncprops`::
+	Re-map repository URLs and UUIDs for users of the `svnsync`(1) command
+	distributed with SVN 1.4.x and later, similar to the `useSvmProps` option.
+
+`svn.brokenSymlinkWorkaround`::
+	Disable potentially expensive checks to workaround broken symlinks checked
+	into SVN by broken clients.  Set this option to `false` if you track a
+	SVN repository with many empty blobs that are not symlinks.  This option
+	may be changed while `git svn` is running and take effect on the next
+	revision fetched.  If unset, `git svn` assumes this option to be `true`.
+
+`svn.pathnameencoding`::
+	Recode pathnames to a given encoding.
+	It can be used by Windows users and by those who work in non-UTF-8
+	locales to avoid corrupted file names with non-ASCII characters.
+	Valid encodings are the ones supported by Perl's Encode module.
+
+`svn-remote.<name>.automkdirs`::
+	Recreate empty directories that are in the Subversion repository.
+	Normally, the `git svn clone` and `git svn rebase` commands attempt to
+	do this automatically.  If this option is set to `false`, then empty
+	directories will only be created if the `git svn mkdirs` command is run
+	explicitly.  If unset, `git svn` assumes this option to be `true`.
+
+`svn-remote.<name>.commiturl`::
+`svn.commiturl`::
+	Specify the URL to use when committing to SVN (the full path).
+	`svn.commiturl` overrides the value for all `svn-remote.<name>.commiturl`
+	entries.  This allows repositories created with one transport method
+	(e.g. `svn://` or `http://` for anonymous read) to commit via an alternate
+	transport (e.g. `svn+ssh://` or `https://`).
++
+Note that the SVN URL of `commiturl` includes the SVN branch.  To set the
+commit URL for an entire SVN repository use `svn-remote.<name>.pushurl` instead.
++
+Using this option for any other purpose (don't ask) is very strongly discouraged.
+
+`svn-remote.<name>.ignore-paths`::
+	Specify a Perl regular expression to skip matching paths when
+	checking out from SVN.  The pattern is applied on every `fetch`,
+	including automatic fetches triggered by `clone`, `dcommit`,
+	`rebase`, etc.  If both this key and the `--ignore-paths` command-line
+	option are given, both regular expressions are applied.
+
+`svn-remote.<name>.ignore-refs`::
+	Specify a Perl regular expression to ignore matching branch or tag refs
+	when fetching.  A negative look-ahead assertion such as
+	`^refs/remotes/origin/(?!tags/wanted-tag|wanted-branch).*$`
+	can be used to allow only certain refs.  If both this key and the
+	`--ignore-refs` command-line option are given, both regular expressions
+	are applied.
+
+`svn-remote.<name>.include-paths`::
+	Specify a Perl regular expression so that only matching paths are
+	included when checking out from SVN.  The pattern is applied on every
+	`fetch`, including automatic fetches triggered by `clone`, `dcommit`,
+	`rebase`, etc.  `svn-remote.<name>.ignore-paths` takes precedence over
+	this key.
+
+`svn-remote.<name>.pushurl`::
+	Provide an alternate read/write transport for the SVN repository,
+	similar to Git's `remote.<name>.pushurl`.  This key is designed
+	to be used in cases where `url` points to an SVN repository
+	via a read-only transport. It is assumed that both keys point to the same
+	repository. Unlike `commiturl`, `pushurl` is a base path. If
+	either `commiturl` or `pushurl` could be used, `commiturl`
+	takes precedence.
+
+`svn-remote.<name>.rewriteRoot`::
+	Create repositories from alternate URLs.  For example, an administrator
+	could run `git svn` on the server locally (accessing via `file://`) but
+	wish to distribute the repository with a public `http://` or `svn://` URL
+	in the metadata so users of it will see the public URL.
+
+`svn-remote.<name>.rewriteUUID`::
+	Remap the UUID manually, similar to the `useSvmProps` option.
+	This may be useful in situations where the original UUID is not available
+	via either `useSvmProps` or `useSvnsyncProps`.
diff --git a/Documentation/git-svn.adoc b/Documentation/git-svn.adoc
index 2c9e234c2a..6857d12d9c 100644
--- a/Documentation/git-svn.adoc
+++ b/Documentation/git-svn.adoc
@@ -753,106 +753,6 @@ ADVANCED OPTIONS
 [verse]
 config key: `svn.followparent`
 
-CONFIG FILE-ONLY OPTIONS
-------------------------
-
-`svn.noMetadata`::
-`svn-remote.<name>.noMetadata`::
-	Remove the `git-svn-id:` lines at the end of every commit.
-+
-This option can only be used for one-shot imports as `git svn`
-will not be able to fetch again without metadata. Additionally,
-if you lose your `$GIT_DIR/svn/\**/.rev_map.*` files, `git svn` will not
-be able to rebuild them.
-+
-The `git svn log` command will not work on repositories using
-this, either.  Using this conflicts with the `useSvmProps`
-option for (hopefully) obvious reasons.
-+
-This option is NOT recommended as it makes it difficult to track down
-old references to SVN revision numbers in existing documentation, bug
-reports, and archives.  If you plan to eventually migrate from SVN to
-Git and are certain about dropping SVN history, consider
-https://github.com/newren/git-filter-repo[git-filter-repo] instead.
-filter-repo also allows reformatting of metadata for ease-of-reading
-and rewriting authorship info for non-"svn.authorsFile" users.
-
-`svn.useSvmProps`::
-`svn-remote.<name>.useSvmProps`::
-	Re-map repository URLs and UUIDs from
-	mirrors created using SVN::Mirror (or svk) for metadata.
-+
-If an SVN revision has a property, `svm:headrev`, it is likely
-that the revision was created by SVN::Mirror (also used by SVK).
-The property contains a repository UUID and a revision.  We want
-to make it look like we are mirroring the original URL, so
-introduce a helper function that returns the original identity
-URL and UUID, and use it when generating metadata in commit
-messages.
-
-`svn.useSvnsyncProps`::
-`svn-remote.<name>.useSvnsyncprops`::
-	Re-map repository URLs and UUIDs for users
-	of the `svnsync`(1) command distributed with SVN 1.4.x and
-	later, similar to the useSvmProps option.
-
-`svn-remote.<name>.rewriteRoot`::
-	Create repositories from alternate
-	URLs.  For example, an administrator could run `git svn` on the
-	server locally (accessing via `file://`) but wish to distribute
-	the repository with a public `http://` or `svn://` URL in the
-	metadata so users of it will see the public URL.
-
-`svn-remote.<name>.rewriteUUID`::
-	Remap the UUID manually, similar to the useSvmProps option.
-	This may be useful in situations
-	where the original UUID is not available via either useSvmProps
-	or useSvnsyncProps.
-
-`svn-remote.<name>.pushurl`::
-
-	Provide an alternate read/write transport for the SVN repository,
-	similar to Git's `remote.<name>.pushurl`.  This key is designed
-	to be used in cases where `url` points to an SVN repository
-	via a read-only transport. It is assumed that both keys point to the same
-	repository. Unlike `commiturl`, `pushurl` is a base path. If
-	either `commiturl` or `pushurl` could be used, `commiturl`
-	takes precedence.
-
-`svn.brokenSymlinkWorkaround`::
-	Disable potentially expensive checks to workaround
-	broken symlinks checked into SVN by broken clients.  Set this
-	option to "false" if you track a SVN repository with many
-	empty blobs that are not symlinks.  This option may be changed
-	while `git svn` is running and take effect on the next
-	revision fetched.  If unset, `git svn` assumes this option to
-	be "true".
-
-`svn.pathnameencoding`::
-	Recode pathnames to a given encoding.
-	It can be used by windows users and by those who work in non-utf8
-	locales to avoid corrupted file names with non-ASCII characters.
-	Valid encodings are the ones supported by Perl's Encode module.
-
-`svn-remote.<name>.automkdirs`::
-	Recreate empty directories that are in the
-	Subversion repository.  Normally, the `git svn clone` and
-	`git svn rebase` commands
-	attempt to do this automatically.  If this option is set to "false", then
-	empty directories will only be created if the `git svn mkdirs`
-	command is run explicitly.  If unset, `git svn` assumes this
-	option to be "true".
-
-Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
-options all affect the metadata generated and used by `git svn`; they
-*must* be set in the configuration file before any history is imported
-and these settings should never be changed once they are set.
-
-Additionally, only one of these options can be used per svn-remote
-section because they affect the `git-svn-id:` metadata line, except
-for `rewriteRoot` and `rewriteUUID` which can be used together.
-
-
 BASIC EXAMPLES
 --------------
 
@@ -1069,6 +969,19 @@ with different name spaces.  For example:
 CONFIGURATION
 -------------
 
+include::includes/cmd-config-section-all.adoc[]
+
+include::config/svn.adoc[]
+
+Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
+options all affect the metadata generated and used by `git svn`; they
+*must* be set in the configuration file before any history is imported
+and these settings should never be changed once they are set.
+
+Additionally, only one of these options can be used per svn-remote
+section because they affect the `git-svn-id:` metadata line, except
+for `rewriteRoot` and `rewriteUUID` which can be used together.
+
 `git svn` stores [svn-remote] configuration information in the
 repository `$GIT_DIR/config` file.  It is similar the core Git
 [remote] sections except `fetch` keys do not accept glob
-- 
gitgitgadget

