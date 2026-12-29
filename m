Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568133;
	b=j/3+ERj5YoYyEHhH7oqQlfis/cUuVIllBEOxiLNQ6ot0FzLGH+pvViy0WL72ftbf8WbJ
	 FKKXqs8SsBHb6MFZK5hsP0WeNgG5ybm45QyNP3jAkEVQatnUyP2cifZs10fYTZPgVG06V
	 FFKfKxMNHUSwyezASuOw4/ZL+rRvpRH1OaadY4aGZH2NVr0rWMSY9QjvLOoW/anuO1fgp
	 I+7XovPFlqkFsXXkf3oEiY8JNUAkFdHK2WBo/EJnMETqWBKhrm7yzCvi0DgBOyoSWXjva
	 vSOIFS/lG9ZdjvNIoMFYaCmYEyFUE3dNkgGIkZ1wRDX9J6FAf1xHOY9rocJppB5HFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=4LdxiTiGrP9F9bSffCsAq+ZImfnQLZcGi5EWtNP4Kjo=;
	b=jyVN0RFNC03CD4SDBnAhQ8/j0vtQPlnO7e1Q0vf7ojBYZVpN67K0Sc8aBos1LMp/hvBm
	 L2wF1WEkjyVnw6j0cuDx/9XRCmqfm8T3rOeYsTMUIiSYJ9xiMmFd9VoPyKFp5kyaSgYl3
	 h6OY3/D6uI5ppXgqU6Of9dsZryicR6UmTFi7MUxfSwexvGYaRkyLnUzVvpMiMQw7wQ9bv
	 Thb4sxxT6Z5qIiBzYnaw6mDTa5cZDgtSHdmE5PiDZjlR4z5ouweLs7R4ZHCZv8GhFQRl9
	 kW7NCRtBsWQyjaor8C8aapDosNcrp1giGbuBWYTJbYTq21z6kFmLYPxu234sVLDwmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehw2YgLk;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5229C606A686
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 18:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5229C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehw2YgLk
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4911df1e196so3346566fac.1
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798568132; x=1799172932; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4LdxiTiGrP9F9bSffCsAq+ZImfnQLZcGi5EWtNP4Kjo=;
        b=ehw2YgLk1fDLpB5YwHFU0egqS1LuD7BCZH8KHYyeAhHHf5h50OCM1Sws7zp7dhEM+s
         Raht4KbKQiu4F21sGD6DKX6SAmRGWBoqmbkvvnpVEpprBNCDEBnJZLFLTt4JPn1WMLqr
         nir77SNsAL+/K+gAbofkSVwwPUZMaLimSbbp43zJbTNlIn4y77cLcGJZ+aQ8yFi2SKhH
         GEXiqdfDQkhbFVoy46fQtGY9aS4nEKhoPbdV1ikK5hF5YEz27h1Z3XX32DxZSaypTGmF
         42Za8iQ47Y5QCRIOdSw4GNE7duJDyTZbjfmbIt3Q4dymSHb7onyXXDoLv27OfmUhQG23
         l3kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568132; x=1799172932;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LdxiTiGrP9F9bSffCsAq+ZImfnQLZcGi5EWtNP4Kjo=;
        b=KZRdKmSGUuMuLiETShZB2wf4FagNp5ORymfGJI/0BDMYcwDddNrlUeFqFwwoRahvGX
         dXehUVYCf2NajTh0f7Zt+r2+ji2hsNzhz4ndBsFrrFReS2++F3+722Rvqm1q84JsZ13b
         mj4PO5dXFt9fvyGpcCFj/QroP1cgwOw6R3BCdBn+s9xApRf3akFWter7cCme3q/Cov0h
         BlPDYd4eky8Jdk15qc4OU+/sKJm962fexw6/2wOPMBkI3DkqooZKSm2oaTjcoH0UzCA/
         u0ioBtWI/7Y3VrA+WLsg15jG14lkLRwe4t0cjr0RKRdDTMjApEXJhFLcopVOQs/XZEi/
         pLxg==
X-Gm-Message-State: AB4q+uGZOcbuhEmwKxXpKnoUbKdImdP1E+LE9DwdFcngKpHuV1RQgbb3
	T+Xsgk4FBjatsmftKqdO3pqjzhF6TmeKaeCBxmztr+IryREFXOq7n/pwZmHDwupX
X-Gm-Gg: AZFdTZe8pelE4B4lp/PrUWFDNoRj8gWyrQ52/0GLQkKjiIDctkFXRuthQzn1O5pm1/B
	4N8ZplNGp+23QC5nGgcJEVXpu6SJoqZAobe7DbS86knZwVpX089Cvnj4YgFExrJYdenzyU/rKO2
	h0wr9Ak7jrf0n9mbEgGJ4VnVUgeS7LnwNDzQclU5jfmi4tkKDJwDyyhQDeB0w+rDG+TwmuKGOSP
	cf9Y9D7XcHhRBdWYq9RetyiH9Rjlt1qJhTcPILHMDirIaomh1IaxOkEz8GWtxQDYnGsWskESPDK
	Aito1H9loPEPUgKBCkdjM3nAu98JnEb/2MDirb5ajAo17QmIu8s1YAFz/EScs8+1agbZTdmWJAy
	qWZp5DHdIRUq5hIFaAeZB+HDu0a4T7Xf/PAL6cMQkwtK3GYO/z2WyVzIWki+XrfBNa0HJ3tHH7t
	mOIqpQ5xj0My9yRJMlN8NNHPHc56En0MzquKD7hM+egdrkAf5Wm4LzP8X6ilxEQXPWZuC84yQ+i
	DPesfWvNsn58apDq3YiO1egw2f21YI+CfMGisIH3WUntdJBg2LXAH7KuMYiXzyhOn5DE5iqV0yu
	jBrvhVq5YCSSira6AmYRkSOp1c3Ku1wzdsowIWm2h38KrOhiDqefgH3b
X-Received: by 2002:a05:6871:c8c9:b0:518:dcc8:bc40 with SMTP id 586e51a60fabf-51a77afe570mr21907310fac.14.1798568131834;
        Tue, 29 Dec 2026 10:15:31 -0800 (PST)
Received: from [127.0.0.1] ([135.233.102.55])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm18185215fac.3.2026.12.29.10.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:15:31 -0800 (PST)
Message-Id: <d14ac6d92dc5e995f09a1214cc3f4d7734be4d6d.1798568124.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v4.git.1798568124.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Jean-No=C3=ABl=20Avila?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 18:15:23 +0000
Subject: [PATCH v4 4/5] doc: convert git-fast-export.adoc to synopsis style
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

 * convert synopsis section
 * convert options to `` style
 * convert _<placeholder>_ style
 * convert inline list of values to sub definition lists

Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
---
 Documentation/git-fast-export.adoc | 203 +++++++++++++++--------------
 1 file changed, 103 insertions(+), 100 deletions(-)

diff --git a/Documentation/git-fast-export.adoc b/Documentation/git-fast-export.adoc
index 0c2ce385c4..27fff28d78 100644
--- a/Documentation/git-fast-export.adoc
+++ b/Documentation/git-fast-export.adoc
@@ -8,55 +8,57 @@ git-fast-export - Git data exporter
 
 SYNOPSIS
 --------
-[verse]
-'git fast-export' [<options>] [<revision-range>] [[--] <path>...]
+[synopsis]
+git fast-export [<options>] [<revision-range>] [[--] <path>...]
 
 DESCRIPTION
 -----------
 This program dumps the given revisions in a form suitable to be piped
-into 'git fast-import'.
+into `git fast-import`.
 
 You can use it as a human-readable bundle replacement (see
 linkgit:git-bundle[1]), or as a format that can be edited before being
-fed to 'git fast-import' in order to do history rewrites (an ability
-relied on by tools like 'git filter-repo').
+fed to `git fast-import` in order to do history rewrites (an ability
+relied on by tools like `git filter-repo`).
 
 OPTIONS
 -------
---progress=<n>::
-	Insert 'progress' statements every <n> objects, to be shown by
-	'git fast-import' during import.
+`--progress=<n>`::
+	Insert `progress` statements every _<n>_ objects, to be shown by
+	`git fast-import` during import.
 
---signed-tags=(verbatim|warn-verbatim|warn-strip|strip|abort)::
+`--signed-tags=(verbatim|warn-verbatim|warn-strip|strip|abort)`::
 	Specify how to handle signed tags.  Since any transformation
 	after the export (or during the export, such as excluding
 	revisions) can change the hashes being signed, the signatures
 	may become invalid.
 +
-When asking to 'abort' (which is the default), this program will die
-when encountering a signed tag.  With 'strip', the tags will silently
-be made unsigned, with 'warn-strip' they will be made unsigned but a
-warning will be displayed, with 'verbatim', they will be silently
-exported and with 'warn-verbatim' (or 'warn', a deprecated synonym),
-they will be exported, but you will see a warning.  'verbatim' and
-'warn-verbatim' should only be used if you know that no transformation
+`abort`;; Die when encountering a signed tag. This is the default.
+`strip`;; Silently make signed tags unsigned.
+`warn-strip`;; Make signed tags unsigned and display a warning.
+`verbatim`;; Silently export signed tags.
+`warn-verbatim` (or `warn`, a deprecated synonym);; Export signed tags and
+display a warning.
++
+Use `verbatim` and `warn-verbatim` only if you know that no transformation
 affecting tags or any commit in their history will be performed by you
-or by fast-export or fast-import, or if you do not care that the
+or by `git fast-export` or `git fast-import`, or if you do not care that the
 resulting tag will have an invalid signature.
 
---signed-commits=(verbatim|warn-verbatim|warn-strip|strip|abort)::
+`--signed-commits=(verbatim|warn-verbatim|warn-strip|strip|abort)`::
 	Specify how to handle signed commits.  Behaves exactly as
-	'--signed-tags', but for commits.  Default is 'strip', which
+	`--signed-tags`, but for commits.  Default is `strip`, which
 	is the same as how earlier versions of this command without
 	this option behaved.
 +
 When exported, a signature starts with:
 +
+[synopsis]
 gpgsig <git-hash-algo> <signature-format>
 +
-where <git-hash-algo> is the Git object hash so either "sha1" or
-"sha256", and <signature-format> is the signature type, so "openpgp",
-"x509", "ssh" or "unknown".
+where _<git-hash-algo>_ is the Git object hash so either `sha1` or
+`sha256`, and _<signature-format>_ is the signature type, so `openpgp`,
+`x509`, `ssh` or `unknown`.
 +
 For example, an OpenPGP signature on a SHA-1 commit starts with
 `gpgsig sha1 openpgp`, while an SSH signature on a SHA-256 commit
@@ -70,19 +72,19 @@ Git hash algorithm in each commit.
 NOTE: This is highly experimental and the format of the data stream may
 change in the future without compatibility guarantees.
 
---tag-of-filtered-object=(abort|drop|rewrite)::
+`--tag-of-filtered-object=(abort|drop|rewrite)`::
 	Specify how to handle tags whose tagged object is filtered out.
 	Since revisions and files to export can be limited by path,
 	tagged objects may be filtered completely.
 +
-When asking to 'abort' (which is the default), this program will die
-when encountering such a tag.  With 'drop' it will omit such tags from
-the output.  With 'rewrite', if the tagged object is a commit, it will
-rewrite the tag to tag an ancestor commit (via parent rewriting; see
-linkgit:git-rev-list[1]).
-
--M::
--C::
+`abort`;; Die when encountering a tag whose tagged object is filtered out.
+This is the default.
+`drop`;; Omit filtered tags from the output.
+`rewrite`;; Rewrite a tag to tag an ancestor commit if the tagged object is a
+commit (via parent rewriting; see linkgit:git-rev-list[1]).
+
+`-M`::
+`-C`::
 	Perform move and/or copy detection, as described in the
 	linkgit:git-diff[1] manual page, and use it to generate
 	rename and copy commands in the output dump.
@@ -90,26 +92,26 @@ linkgit:git-rev-list[1]).
 Note that earlier versions of this command did not complain and
 produced incorrect results if you gave these options.
 
---export-marks=<file>::
-	Dumps the internal marks table to <file> when complete.
+`--export-marks=<file>`::
+	Dump the internal marks table to _<file>_ when complete.
 	Marks are written one per line as `:markid SHA-1`. Only marks
 	for revisions are dumped; marks for blobs are ignored.
 	Backends can use this file to validate imports after they
 	have been completed, or to save the marks table across
-	incremental runs.  As <file> is only opened and truncated
+	incremental runs.  As _<file>_ is only opened and truncated
 	at completion, the same path can also be safely given to
-	--import-marks.
+	`--import-marks`.
 	The file will not be written if no new object has been
 	marked/exported.
 
---import-marks=<file>::
-	Before processing any input, load the marks specified in
-	<file>.  The input file must exist, must be readable, and
-	must use the same format as produced by --export-marks.
+`--import-marks=<file>`::
+	Load the marks specified in _<file>_ before processing any input.
+	The input file must exist, must be readable, and
+	must use the same format as produced by `--export-marks`.
 
---mark-tags::
-	In addition to labelling blobs and commits with mark ids, also
-	label tags.  This is useful in conjunction with
+`--mark-tags`::
+	Label tags with mark ids in addition to blobs and commits.
+	This is useful in conjunction with
 	`--export-marks` and `--import-marks`, and is also useful (and
 	necessary) for exporting of nested tags.  It does not hurt
 	other cases and would be the default, but many fast-import
@@ -117,21 +119,21 @@ produced incorrect results if you gave these options.
 	identifiers.
 +
 Any commits (or tags) that have already been marked will not be
-exported again.  If the backend uses a similar --import-marks file,
+exported again.  If the backend uses a similar `--import-marks` file,
 this allows for incremental bidirectional exporting of the repository
 by keeping the marks the same across runs.
 
---fake-missing-tagger::
-	Some old repositories have tags without a tagger.  The
+`--fake-missing-tagger`::
+	Fake a tagger for tags from old repositories that do not have one.  The
 	fast-import protocol was pretty strict about that, and did not
-	allow that.  So fake a tagger to be able to fast-import the
+	allow that.  This allows `git fast-import` to import the
 	output.
 
---use-done-feature::
-	Start the stream with a 'feature done' stanza, and terminate
-	it with a 'done' command.
+`--use-done-feature`::
+	Start the stream with a `feature done` stanza, and terminate
+	it with a `done` command.
 
---no-data::
+`--no-data`::
 	Skip output of blob objects and instead refer to blobs via
 	their original SHA-1 hash.  This is useful when rewriting the
 	directory structure or history of a repository without
@@ -139,84 +141,85 @@ by keeping the marks the same across runs.
 	resulting stream can only be used by a repository which
 	already contains the necessary objects.
 
---full-tree::
-	This option will cause fast-export to issue a "deleteall"
+`--full-tree`::
+	Issue a `deleteall`
 	directive for each commit followed by a full list of all files
 	in the commit (as opposed to just listing the files which are
 	different from the commit's first parent).
 
---anonymize::
+`--anonymize`::
 	Anonymize the contents of the repository while still retaining
 	the shape of the history and stored tree.  See the section on
-	<<ANONYMIZING,`ANONYMIZING`>> below.
-
---anonymize-map=<from>[:<to>]::
-	Convert token `<from>` to `<to>` in the anonymized output. If
-	`<to>` is omitted, map `<from>` to itself (i.e., do not
-	anonymize it). See the section on <<ANONYMIZING,`ANONYMIZING`>> below.
-
---reference-excluded-parents::
-	By default, running a command such as `git fast-export
-	master~5..master` will not include the commit master{tilde}5
-	and will make master{tilde}4 no longer have master{tilde}5 as
-	a parent (though both the old master{tilde}4 and new
-	master{tilde}4 will have all the same files).  Use
-	--reference-excluded-parents to instead have the stream
-	refer to commits in the excluded range of history by their
-	sha1sum.  Note that the resulting stream can only be used by a
-	repository which already contains the necessary parent
+	<<ANONYMIZING,'ANONYMIZING'>> below.
+
+`--anonymize-map=<from>[:<to>]`::
+	Convert token _<from>_ to _<to>_ in the anonymized output. If
+	_<to>_ is omitted, map _<from>_ to itself (i.e., do not
+	anonymize it). See the section on <<ANONYMIZING,'ANONYMIZING'>> below.
+
+`--reference-excluded-parents`::
+	Have the stream refer to commits in the excluded range of history by their SHA-1 object
+	name instead of rewriting their parent references. By default, running
+	a command such as `git fast-export master~5..master` will not include the
+	commit `master~5`
+	and will make `master~4` no longer have `master~5` as
+	a parent (though both the old `master~4` and new
+	`master~4` will have all the same files). Note that the resulting stream
+	can only be used by a repository which already contains the necessary parent
 	commits.
 
---show-original-ids::
+`--show-original-ids`::
 	Add an extra directive to the output for commits and blobs,
 	`original-oid <SHA1SUM>`.  While such directives will likely be
-	ignored by importers such as git-fast-import, it may be useful
+	ignored by importers such as `git fast-import`, it may be useful
 	for intermediary filters (e.g. for rewriting commit messages
 	which refer to older commits, or for stripping blobs by id).
 
---reencode=(yes|no|abort)::
-	Specify how to handle `encoding` header in commit objects.  When
-	asking to 'abort' (which is the default), this program will die
-	when encountering such a commit object.  With 'yes', the commit
-	message will be re-encoded into UTF-8.  With 'no', the original
-	encoding will be preserved.
+`--reencode=(yes|no|abort)`::
+	Specify how to handle `encoding` header in commit objects. Possible
+	values are:
++
+`abort`;; Die when encountering a commit object with an `encoding` header.
+This is the default.
+`yes`;; Re-encode the commit message into UTF-8.
+`no`;; Preserve the original encoding.
 
---refspec::
+`--refspec`::
 	Apply the specified refspec to each ref exported. Multiple of them can
 	be specified.
 
-[<git-rev-list-args>...]::
-	A list of arguments, acceptable to 'git rev-parse' and
-	'git rev-list', that specifies the specific objects and references
+`<git-rev-list-args>...`::
+	A list of arguments, acceptable to `git rev-parse` and
+	`git rev-list`, that specifies the specific objects and references
 	to export.  For example, `master~10..master` causes the
 	current master reference to be exported along with all objects
 	added since its 10th ancestor commit and (unless the
-	--reference-excluded-parents option is specified) all files
-	common to master{tilde}9 and master{tilde}10.
+	`--reference-excluded-parents` option is specified) all files
+	common to `master~9` and `master~10`.
 
 EXAMPLES
 --------
 
--------------------------------------------------------------------
+----
 $ git fast-export --all | (cd /empty/repository && git fast-import)
--------------------------------------------------------------------
+----
 
 This will export the whole repository and import it into the existing
 empty repository.  Except for reencoding commits that are not in
 UTF-8, it would be a one-to-one mirror.
 
------------------------------------------------------
+----
 $ git fast-export master~5..master |
 	sed "s|refs/heads/master|refs/heads/other|" |
 	git fast-import
------------------------------------------------------
+----
 
-This makes a new branch called 'other' from 'master~5..master'
-(i.e. if 'master' has linear history, it will take the last 5 commits).
+This makes a new branch called `other` from `master~5..master`
+(i.e. if `master` has linear history, it will take the last 5 commits).
 
 Note that this assumes that none of the blobs and commit messages
 referenced by that revision range contains the string
-'refs/heads/master'.
+`refs/heads/master`.
 
 
 [[ANONYMIZING]]
@@ -245,20 +248,20 @@ files will be replaced.
 If you think you have found a git bug, you can start by exporting an
 anonymized stream of the whole repository:
 
----------------------------------------------------
+----
 $ git fast-export --anonymize --all >anon-stream
----------------------------------------------------
+----
 
 Then confirm that the bug persists in a repository created from that
 stream (many bugs will not, as they really do depend on the exact
 repository contents):
 
----------------------------------------------------
+----
 $ git init anon-repo
 $ cd anon-repo
 $ git fast-import <../anon-stream
 $ ... test your bug ...
----------------------------------------------------
+----
 
 If the anonymized repository shows the bug, it may be worth sharing
 `anon-stream` along with a regular bug report. Note that the anonymized
@@ -266,9 +269,9 @@ stream compresses very well, so gzipping it is encouraged. If you want
 to examine the stream to see that it does not contain any private data,
 you can peruse it directly before sending. You may also want to try:
 
----------------------------------------------------
+----
 $ perl -pe 's/\d+/X/g' <anon-stream | sort -u | less
----------------------------------------------------
+----
 
 which shows all of the unique lines (with numbers converted to "X", to
 collapse "User 0", "User 1", etc into "User X"). This produces a much
@@ -281,12 +284,12 @@ anonymized. You can ask for a particular token to be left as-is or
 mapped to a new value. For example, if you have a bug which reproduces
 with `git rev-list sensitive -- secret.c`, you can run:
 
----------------------------------------------------
+----
 $ git fast-export --anonymize --all \
       --anonymize-map=sensitive:foo \
       --anonymize-map=secret.c:bar.c \
       >stream
----------------------------------------------------
+----
 
 After importing the stream, you can then run `git rev-list foo -- bar.c`
 in the anonymized repository.
@@ -303,7 +306,7 @@ final pathname would be `publicdir/bar.c`.
 LIMITATIONS
 -----------
 
-Since 'git fast-import' cannot tag trees, you will not be
+Since `git fast-import` cannot tag trees, you will not be
 able to export the linux.git repository completely, as it contains
 a tag referencing a tree instead of a commit.
 
-- 
gitgitgadget

