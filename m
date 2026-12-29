Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568130;
	b=4UXmQDVo364oa3VgKhnle+RcyPbQpqisIuAAAoAMy0z3MelcSJYWSdMFgB/VOo24CSxE
	 qtpC1HcwwK648lh8yyyk/DZs424hI1J9BQNW6H7dEEgB2msrHJCsiU4JC2qD0vL+g2+By
	 5W4eaaMoI5vzdMfC3QnFk5ulWiRI/Jj7Gv4qtTZKYFEK7B2qKHvYyyySTanU5dBgNWEdT
	 z18Pg8LVBCFeg8ZlEExdgmZXnWzdVJOt20xQS3CAD1zvDa/+onKBvjfaVh9rj4hYBFH+i
	 QXpBQMZlFBvHwC7rTkpPRTwYVkX4MaAmJYlEkpVd/p0TsVpm/WpJQT0j6FGT7rxnm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=KKdSMcdRm8RsGvBqD4ESvdQgqbHc9kCy67+17dNnwb4=;
	b=X+GMCKU+G3NHyUZdoJLRwFcoT6js4TcoBu2+ZJlDTuFyhlKHkNu+EU3UUGPlwFX8Xdea
	 fMZ7ESDrQKGNSOe9PNKXyTvjEPqo9HH7AABzkph2ckKY8yjsgsvStbUEbhVXRL4jhtyTK
	 6DwgE7Y2VJe3sBF/d+Ac1X6nbxhsleKJ0PgGJ1n6AuzaQuRsoFgFr3SzhNouL1kRh/h0t
	 6lsrU7+D+IOfvwps8rOnNN6f8S1aVKJrSzSIMdmMUTUA64lUxKp8mZ26GaDnJsEAkL47a
	 PTYqkba0RAhyGwlJNw9Y8juDgHrlqCZbWfdE9GD1T55qcll0ErywDJNBcXKij7ZP9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlFUwU0s;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD6C606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 18:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlFUwU0s
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8685a472b9bso1552965a34.1
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 10:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798568129; x=1799172929; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KKdSMcdRm8RsGvBqD4ESvdQgqbHc9kCy67+17dNnwb4=;
        b=vlFUwU0sigNHj6WjNego005fNRC/QkDgaHhHGf2ygw7tPrtm8jO5wrIC+h7Z4Lw0RI
         jU2PhUuQTA+cJqznsJaCCiu3ohUVuQPFZ7tf3CGarJtlhOQS8TaIht92ToszefEmV3Sj
         zYy1Kms6M/BzpDuY3OLt8w4aqyUgfBKU/A3HhQlZaAqc2LnGJKgfMeOw+xHeppByLCJ3
         0aERaRUY/XXhQAVYmshJgaaeZxvJ/f5YdWk39CT6cg1aOBjQh7Sa6/BVmLA/6R6UQpiQ
         ruQhJTEvJIYkkYLQlBb7KSehgHI0JGkIS+TnXyNf1rBTsSnm1Af6WGu/zKXYMVCeXRdb
         ozPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568129; x=1799172929;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKdSMcdRm8RsGvBqD4ESvdQgqbHc9kCy67+17dNnwb4=;
        b=2XHN/xi8TImEIgbi093ZrjVSClJxA9uXajCoHZPH7qZW4Lam5QTnrzApudXtxIeA3r
         wgkOKji7vVGgNirPHyZ5aWi9+mSyLWEiwmFA2BCJ17x6JKp73n3mZ6OqOl33D6wXeO7K
         1D0ZsM23qcjmgL/kA2pkr+MjWVZWiwOzxMcMLh/ffGWxUwvgKnDG2bdLCVLNMoXTzaXx
         W21snYSbUKcURa/VC/lKRLNB6PxegohtNrMqCz15TNY+FoqnUzF3QpR1M6dMtH8BnQsN
         83Heo6kaynEsTOFN46WlyWvIk1YEgjwS4mvnAf8wcJ9hFQkdp4Il2zdzhhyEStE4v2Nv
         ryyA==
X-Gm-Message-State: AB4q+uFbeEWtFYTO8k8xo+CA7Z6BlLPGEIm+N3E0SQh3b+7mXs6nDroI
	Exa3ydd+bmrrzWNIZwuuNtiQonCpsvv/DQZxVuiRsxd/YgTVqXGmZZ0mwLJFnuaa
X-Gm-Gg: AZFdTZeQJWKkyVn3bv88qAXXPlqLi2+fw/rqz6gnSJRwLrMQ2lXeGbY2YdYkcOAh9IT
	tMoHavB8pe472Q5L1ZNkzpz3pywTMMLOdrLFpBPnl8zUfomHy+J0woUOQW07LACsLUbQPuxR1Cb
	dk0wzKEXuRW66qwMOKWShvOsKIecQg/Mz3EPtP9Ai0AVGYXrj8ONbJbeFjxUxLDgypRgg9Pen+h
	mN2oiC+ctpMir9EqxvUXnP3/hpOtJCVFDhDEF2MsZYLD3Z89+QZunmv7aPcqBukdJwAOlj0NRlJ
	gw1JlC1zf+efaMHcQ64ss+XzH18iWyHgKKSfFbLhITaArh3sQSLfLKzlS1WAOQXfMhnfCPTu9mN
	PNeGYwVzfmRt0BwMKpuJdMYEC/eYOz6ACDDDBWn1WsozjsQZ1Ax0aDuhhXvJPDwNABDqFdjwzW8
	mq9rWK+gtgWR37BWhp9uSdsdAjIoUzwSVglrpRNDs4Q007P1GPfz8qcFkHE2zBtOOyZIWpZg2wn
	AmeIQ2S5QlM0xbaoyCKG4QDpXHHD6i9/vVkO5V3fgv7oZbxyPwbpPCLcGKJfgO5+I+NQ2zzen6u
	LYs3aujaE5QzaZ6RsX8uGgh0D24f7uka16qSk3/PAJihxN/2yoybszc=
X-Received: by 2002:a05:6830:7199:b0:866:781b:4816 with SMTP id 46e09a7af769-86683ee3543mr23629680a34.1.1798568128888;
        Tue, 29 Dec 2026 10:15:28 -0800 (PST)
Received: from [127.0.0.1] ([135.233.102.55])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffdf8sm30372950a34.1.2026.12.29.10.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:15:28 -0800 (PST)
Message-Id: <a5a14cb22120748abd6ee577adc89491623166f9.1798568124.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Jean-No=C3=ABl=20Avila?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 18:15:21 +0000
Subject: [PATCH v4 2/5] doc: git-svn: move existing configuration options in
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

From: Jean-Noël Avila <jn.avila@free.fr>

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
 Documentation/config/svn.adoc | 261 ++++++++++++++++++++++++++++++++++
 Documentation/git-svn.adoc    | 117 +++------------
 3 files changed, 280 insertions(+), 100 deletions(-)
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
index 0000000000..e7fa21baea
--- /dev/null
+++ b/Documentation/config/svn.adoc
@@ -0,0 +1,261 @@
+`svn.addAuthorFrom`::
+	Append a `From:` line based on the Git commit's author string when
+	committing to SVN from Git (as part of `set-tree` or `dcommit` operations),
+	if the existing log message doesn't already have a `From:`
+	or `Signed-off-by` trailer.  Using this together with `svn.useLogAuthor`
+	will retrieve a valid author string for all commits.
+ifndef::git-svn[]
+	See  linkgit:git-svn[1] for explanations on `set-tree` or `dcommit` operations.
+endif::git-svn[]
+
+`svn.authorsFile`::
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
+ifdef::git-svn[]
+Due to historical reasons the program is first searched relative to the current directory
+for `init` and `clone` and relative to the root of the working tree for `fetch`.
+endif::git-svn[]
+ifndef::git-svn[]
+Due to historical reasons the program is first searched relative to the current directory
+for the `init` and `clone` commands and relative to the root of the working tree for
+the `fetch` (see linkgit:git-svn[1]).
+endif::git-svn[]
+If the program is not found, it is searched like any other command in `$PATH`.
+
+`svn.brokenSymlinkWorkaround`::
+	Disable potentially expensive checks to workaround broken symlinks checked
+	into SVN by broken clients.  Set this option to `false` if you track a
+	SVN repository with many empty blobs that are not symlinks.  This option
+	may be changed while `git svn` is running and take effect on the next
+	revision fetched.  If unset, `git svn` assumes this option to be `true`.
+
+`svn.commiturl`::
+`svn-remote.<name>.commiturl`::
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
+`svn.edit`::
+	Open an editor for the commit message before committing to SVN.
+	This is off by default for commit objects and forced on when
+	committing tree objects.
+ifdef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
+endif::git-svn[]
+ifndef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands of
+	linkgit:git-svn[1].
+endif::git-svn[]
+
+`svn.findcopiesharder`::
+	Boolean.  Pass `--find-copies-harder` directly to
+	linkgit:git-diff-tree[1].
+ifdef::git-svn[]
+	Used with the `dcommit`, `set-tree` and	`commit-diff` commands.
+endif::git-svn[]
+ifndef::git-svn[]
+	Used with the `dcommit`, `set-tree` and	`commit-diff` commands of
+	linkgit:git-svn[1].
+endif::git-svn[]
+
+`svn.followparent`::
+	Track the copy history of each tracked branch to determine a suitable
+	parent for the first Git commit on the branch.  This is especially
+	helpful when tracking a directory that has been moved around within the
+	repository.  Disabling this feature may speed up cloning.
+	Enabled by default; set to `false` to disable.
+
+`svn.l`::
+	Integer.  Pass `-l<num>` directly to
+	linkgit:git-diff-tree[1].
+ifdef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
+endif::git-svn[]
+ifndef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands
+	of linkgit:git-svn[1].
+endif::git-svn[]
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
+and rewriting authorship info for non-`svn.authorsFile` users.
++
+Since this option affects the repository URL and UUID, it is important
+to set it before the first fetch.  If you have already fetched, you
+can use `git svn reset` to clear the metadata and then fetch
+again. This option cannot be set while setting `svn.rewriteRoot`,
+`svn.rewriteUUID`, `svn.svmProps`, or `svn.useSvnsyncProps`
+
+`svn.pathnameencoding`::
+	Recode pathnames to a given encoding.
+	It can be used by Windows users and by those who work in non-UTF-8
+	locales to avoid corrupted file names with non-ASCII characters.
+	Valid encodings are the ones supported by Perl's Encode module.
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
+ifdef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
+endif::git-svn[]
+ifndef::git-svn[]
+	Used with the `dcommit`, `set-tree` and `commit-diff` commands
+	of linkgit:git-svn[1].
+endif::git-svn[]
+
+`svn.useLogAuthor`::
+ifdef::git-svn[]
+	Use the first `From:` line or `Signed-off-by` trailer found in the
+	log message as the author string when retrieving SVN commits into Git
+	(as part of `fetch`, `rebase`, or `dcommit` operations).
+endif::git-svn[]
+ifndef::git-svn[]
+	Use the first `From:` line or `Signed-off-by` trailer found in the
+	log message as the author string when retrieving SVN commits into Git
+	(as part of the `fetch`, `rebase`, or `dcommit` operations of linkgit:git-svn[1]).
+endif::git-svn[]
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
++
+Since this option affects the repository URL and UUID, it is important
+to set it before the first fetch.  If you have already fetched, you
+can use `git svn reset` to clear the metadata and then fetch
+again. This option cannot be set while setting `svn.noMetadata`,
+`svn.rewriteRoot`, `svn.rewriteUUID`, or `svn.useSvnsyncProps`
+
+`svn.useSvnsyncProps`::
+`svn-remote.<name>.useSvnsyncprops`::
+	Re-map repository URLs and UUIDs for users of the `svnsync`(1) command
+	distributed with SVN 1.4.x and later, similar to the `useSvmProps` option.
++
+Since this option affects the repository URL and UUID, it is important
+to set this option before the first fetch.  If you have already
+fetched, you can use `git svn reset` to clear the metadata and then
+fetch again. This option cannot be set while setting `svn.noMetadata`,
+`svn.rewriteRoot`, `svn.rewriteUUID`, or `svn.svmProps`
+
+`svn-remote.<name>.automkdirs`::
+	Recreate empty directories that are in the Subversion repository.
+	Normally, the `git svn clone` and `git svn rebase` commands attempt to
+	do this automatically.  If this option is set to `false`, then empty
+	directories will only be created if the `git svn mkdirs` command is run
+	explicitly.  If unset, `git svn` assumes this option to be `true`.
+
+`svn-remote.<name>.ignore-paths`::
+	Specify a Perl regular expression to skip matching paths when
+	checking out from SVN.
+ifdef::git-svn[]
+	The pattern is applied on every `fetch`, including automatic fetches
+	triggered by `clone`, `dcommit`, `rebase`, etc.
+endif::git-svn[]
+ifndef::git-svn[]
+	The pattern is applied on every `fetch`, including automatic fetches
+	triggered by `clone`, `dcommit`, `rebase`, etc. of linkgit:git-svn[1].
+endif::git-svn[]
+	If both this key and the `--ignore-paths` command-line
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
+	included when checking out from SVN.
+ifdef::git-svn[]
+	The pattern is applied on every `fetch`, including automatic fetches
+	triggered by `clone`, `dcommit`, `rebase`, etc.
+endif::git-svn[]
+ifndef::git-svn[]
+	The pattern is applied on every `fetch`, including automatic fetches
+	triggered by `clone`, `dcommit`, `rebase`, etc. of linkgit:git-svn[1].
+endif::git-svn[]
+	`svn-remote.<name>.ignore-paths` takes precedence over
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
+	in the metadata so users of it will see the public URL
++
+Since this option affects the repository URL, it is important to set
+it before the first fetch.  If you have already fetched, you can use
+`git svn reset` to clear the metadata and then fetch again. This
+option cannot be set while setting `svn.noMetadata`,
+`svn.svmProps`, or `svn.useSvnsyncProps`.
+
+`svn-remote.<name>.rewriteUUID`::
+	Remap the UUID manually, similar to the `useSvmProps` option.
+	This may be useful in situations where the original UUID is not available
+	via either `useSvmProps` or `useSvnsyncProps`.
++
+Since this option affects the repository UUID, it is important to set
+it before the first fetch.  If you have already fetched, you can use
+`git svn reset` to clear the metadata and then fetch again. This
+option cannot be set while setting `svn.noMetadata`,
+`svn.svmProps`, or `svn.useSvnsync`.
diff --git a/Documentation/git-svn.adoc b/Documentation/git-svn.adoc
index 053a2609a3..ba8afce42d 100644
--- a/Documentation/git-svn.adoc
+++ b/Documentation/git-svn.adoc
@@ -757,106 +757,6 @@ ADVANCED OPTIONS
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
 
@@ -1073,6 +973,16 @@ with different name spaces.  For example:
 CONFIGURATION
 -------------
 
+Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`,
+`useSvnsyncProps` and `useSvmProps` options all affect the metadata
+generated and used by `git svn`; they *must* be set in the
+configuration file before any history is imported and these settings
+should never be changed once they are set.
+
+Additionally, only one of these options can be used per svn-remote
+section because they affect the `git-svn-id:` metadata line, except
+for `rewriteRoot` and `rewriteUUID` which can be used together.
+
 `git svn` stores [svn-remote] configuration information in the
 repository `$GIT_DIR/config` file.  It is similar the core Git
 [remote] sections except `fetch` keys do not accept glob
@@ -1143,6 +1053,13 @@ or tag has appeared. If the subset of branches or tags is changed after
 fetching, then `$GIT_DIR/svn/.metadata` must be manually edited to remove
 (or reset) branches-maxRev and/or tags-maxRev as appropriate.
 
+
+include::includes/cmd-config-section-all.adoc[]
+
+:git-svn: 1
+include::config/svn.adoc[]
+
+
 [[FILES]]
 FILES
 -----
-- 
gitgitgadget

