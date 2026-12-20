Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801892;
	b=smkM4q7xyb0NlZm7NXyrUB2r/VdldVTqeOfSPHjjnjSq+v7h+dcgDStDZ0CXIHf7usLC
	 BdNsjjyU7GbjbTxVpD704BtLz+112640RSKUAAtuoHy1+8UBj6Ur1u3lqnskpD4GIAEYT
	 B7wcyhywIaWYU9v+2t6JxRo8OLEMfvE9pEzl2uFLxm8d45idgcihIDRfjLwnu2lDE8IDG
	 IVClMavP3WmzlRzZPtYZfASPHBYL4G0XYNh7CaTgGGR55ePY5kLA8rO3UViovQwB8dRvX
	 KTWWzghAAvObR6aG5R4HH7hGbYKQIQB1Hg1E3I47bGyrv+QlDrcTeM+64d35vewaxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=JzGAHHo3xyn9RInDwYqlkquX634Jdmbw4SC98uZqgAE=;
	b=nAfCmYqvQGDYsJjJ4wN/G3ruRTG2tafH9uss1OVMI4cK49mwEIWWZ8AAxxaj2w3CYUde
	 /1QH+B2P9sDz314XsXhWfIgt4PF+0iRnNxXXswYQQAmfEhztvBsHq6C3yHHcuq4TZU2ou
	 yH5bmdEY0jLY+QL3ppm0v4vnuFT9Q1GWlQSZdNPF6uoYvimFCtpSdJOZaYraZLBuFZqzj
	 QZ/chCbyxpd1aTJ3KfBckHEB84SQyZKZ+5uON6+CjO81VBSsNnWpv/WMMqz26rpPLHX31
	 IlMXZ0nEeofDMkGJ8iIi7eyhX2BsmvoQfsAzwEpE5zuj9dTCtCjIBVLpWYBnUcb9l9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMozJFF9;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321E8606A32F
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMozJFF9
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f23e273f34so720859b3a.1
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 13:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801891; x=1798406691; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JzGAHHo3xyn9RInDwYqlkquX634Jdmbw4SC98uZqgAE=;
        b=pMozJFF9JB/EmDZGU+3NqGHYbT6CTIx6xYD5nv49H5AHSr+Yq2tqa8RAZP/SFR8SlW
         pwDvQRuOPgF0zugog+zhJdSazPGYWGS2eM6IwyYQ0mwuZZf8APZqyB9CSXsuC3Ne2IHt
         j0SSDnLNJA6v6vvUDNWBmzUKCelcAQRiRJXSZWSY8zcoeoHi9nPJRggT8fA1NtgJ01mx
         TIYZVHHW+le7JURxD6bDKptXoPpR4DoeVn+/q+3/Z8yxuXX7c5+SEf6uDAm6YLtGoyfd
         1pYUdEpMNk9rOf/q2Q/7DGwrzT+JcaS+Yxb09dGcZtD4DRXN+tQyUwOjjvw80xeAPAB3
         6TAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801891; x=1798406691;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzGAHHo3xyn9RInDwYqlkquX634Jdmbw4SC98uZqgAE=;
        b=aOiSZEHg5911hnlMt4rhu6mf48NC/fwTDJFODkMfCLXP+BVeeWHhyGwL9NeUTXpKqL
         Z97Ka7y+Ah5dgAiPU3u66X51yn+AquvQHSbFvY2SsaUd6Wz5ycGf3dumvAU8ckKLOQyb
         QDH2bN7FPEsyk2IRzum9/mcGILFZtlATUmD7VxwQIgv+pHY79sWMoYydA3TAmhnjv+kM
         nY4lZgOp2U8/tUsaLkRoCqSprzrJwTDxMeBZB+6d4ILHUazVCD8eXaNANBItPgO0lX0s
         F6h3Ipw/9fIBKg8eGYqwl718qdRF1RAXW7Hk8EbIq2lvJc7v36nfYoRj3XcKK39igWNI
         lOeg==
X-Gm-Message-State: AB4q+uGdrMtmObj/gtt3N4ho7FcZTPIyUEuFCFNnCsOIxZ8AOpyY9VV7
	qt89gzw13fC//HeYecX/Iw4EvZR79svq34/YrBAI+0ctfqNixNQOLuhCGOMdNmXz
X-Gm-Gg: AZFdTZfKiKC5XGwpMXiFp8VngQOzoWNzBnAhSkY59PZjy+sKa5G0QFBCZbRAtV/EO3/
	IR5WL2gNeLUqIB/tJwRDtkRe42kJpz59uTRDUMq9s47Sm3oAshJlTR184ZOEq5eMWMa1ihBh8Ld
	rutyGgm4Zzow4x442YlmoJkyhsqkZXnLvSqZU1rJSEejU7DRwPXXeKI2YbB7OppYl/MNtIsUWhV
	gGjbC3a9UonEsBnOMB2QopSDvUYOkw5Gv6Z1nComm7W1+dSjMmrLy3C7QbYVxmOT5muNgANLu0e
	9seIeblkJ8TUfBKhDbNc/qWPaVWMLdQRMlvR1Dff6/TTZfwtczLVsEjNtmR+XLTnksnVra0BMFg
	q0Js4sE4cRR8hqhYAplo2VoUaH9LZIP43MvyC5r44mQrYLXsKkxDT6IgCTUNP0jgPz7w4+uzTJf
	gEo7CV2t6LLfrzLZU9VslTDzRCU6V3+SdyaKi6MWEyvysakX+COJGpARTTO/fR6DBgwY7U/qTw8
	P5Y5N5n8j7A13jp344Mp0kYDifBKmg2HRM8GteDfEr9PFseYjKf3z7xdSAgwL0d8hRtcxmOYNOq
	WSJrUoZxaeBTFaHWCxphjoL4FoN0xP/C3G1q6lw/5cLi6lvkjYOoP8nIdny+tqm0bI83K5/0WcQ
	=
X-Received: by 2002:a05:6a00:b89:b0:855:eb7b:5804 with SMTP id d2e1a72fcca58-8f246c5447dmr3780326b3a.4.1797801891217;
        Sun, 20 Dec 2026 13:24:51 -0800 (PST)
Received: from [127.0.0.1] ([20.80.174.116])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm3802222b3a.37.2026.12.20.13.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:24:50 -0800 (PST)
Message-Id: <8d709e64032efe5c68e2714d5a35158d8155f0b7.1797801887.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Jean-No=C3=ABl=20Avila?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 21:24:45 +0000
Subject: [PATCH v3 2/4] doc: git-svn: move existing configuration options in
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
index 0000000000..7e78f636fa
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
+	committing tree objects.  Used with the `dcommit`, `set-tree` and
+	`commit-diff` commands.
+
+`svn.findcopiesharder`::
+	Boolean.  Pass `--find-copies-harder` directly to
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
+`svn.l`::
+	Integer.  Pass `-l<num>` directly to
+	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
+	`commit-diff` commands.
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
+`svn-remote.<name>.automkdirs`::
+	Recreate empty directories that are in the Subversion repository.
+	Normally, the `git svn clone` and `git svn rebase` commands attempt to
+	do this automatically.  If this option is set to `false`, then empty
+	directories will only be created if the `git svn mkdirs` command is run
+	explicitly.  If unset, `git svn` assumes this option to be `true`.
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
index 899881e29c..3a5185de9c 100644
--- a/Documentation/git-svn.adoc
+++ b/Documentation/git-svn.adoc
@@ -756,106 +756,6 @@ ADVANCED OPTIONS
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
 
@@ -1072,6 +972,19 @@ with different name spaces.  For example:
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

