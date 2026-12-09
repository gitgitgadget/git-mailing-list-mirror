Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792981;
	b=ZdseRfZsNcRFWfJdXWrSoLko6z6pVzlNPize0G+96YM+hBvr4IjMoA/a4favAYi25Dtk
	 vvDvv7aZHl1oTSHf8epIvYVX5wGxNq87TMr+uivKSGUw9KWCncbltVPqKelc3bXQhp2yL
	 sra1JUyGTv9lv6Dqq56UU5StBVNsBHUn4wuf8fuwM9k3eYNyaQshdcbi3EpG9nKoIxAaB
	 2Ry0qrrsmGc5S2ggT8AaiegUE40Yh4tYVo7CK3NaTnOypFoHqRFjOeH2yYtvJHv8H8XjJ
	 nlACIplsdutDS6xmY/zaFBQDYtniVI8I96f3k7WxvRRzxPhPsq8D/4uPBWTy5PebeCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792981;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=421aUC5FLVWRh/Gj0g+aVsNqc+53OB06RXi7Q0zXcXM=;
	b=kr/+48Cv2pqsSjU2F2qqQi44wMSghciefJuQAkOFY+j8SGPAt+WzF6dXTFP82Fz1q58j
	 1gfmrFaX19nK2i7Ia0aTzG6LSPDYwbaOVAShxUpuI2DyM94btlCrVvltzjRxd7psSk4xO
	 mnQtReYUHy/YV7mFouWC0FlcaT75tvB7anBf7qb0+dnFzq1gQ4tHMrzW4DlfEgAqvr3sF
	 Sd8PUMNun16zSo2KJJGIc4xJ4olmmAEPhvIkcwzx43iBtiIJPfwC63KKlBpmUHPV2A/f3
	 gq911IjiuyykBGgd4W+qEqvLGJnSiTTY/tvhTrdtig6+edpIh4GOfJk9m2NGEQkvpog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=aJ4qmr2I;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PcG01YAR;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4BB606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 05:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=aJ4qmr2I;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PcG01YAR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 09C5A1400174
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:09:40 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 00:09:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796792979;
	 x=1796879379; bh=421aUC5FLVWRh/Gj0g+aVsNqc+53OB06RXi7Q0zXcXM=; b=
	aJ4qmr2IypCqVGCnBA65sLjubVJL+Kv1+wdO0zkMcqRvydouLtx9f08ikTNPGQ8C
	qdNXLJ0dYlWxbpMQN0AG8DCNXDIi+Pa7+nyIUV1AGqFWLw9JNWj8s3m60ZPHcTru
	TLMWCTKHFSwQd+Geawqsvv4jNneT7VgE/PjCkIiwZCAmJ861hH53H1MRE814gKnv
	2Rud3oiWYUwx/R5xyrBIoomYJ4Ukm7kQPgd6FdHCI3SCueUODBlKJwk8CtPUJaHc
	1VuFlR6HDOFjRjng4ukcyFolbqFgmArvfc1DbyjQflR+/zV5B6F5zReZASrRGCr3
	b0/1ERuA3hRmKsy4BjQe9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796792979; x=
	1796879379; bh=421aUC5FLVWRh/Gj0g+aVsNqc+53OB06RXi7Q0zXcXM=; b=P
	cG01YARMfSbapWxeEnk0BIncyKlEOFvs4dpzBVWk1oByYzk9g5ioqwmP5OhhL+cY
	qfLLZSLyk7r53LaGHHVe9YsOl1dc5YhgNmXhsMQhoXEQYMltp3sajDUITDZH1Gr4
	wMHSq+T9TqyizsGbdt2N1a63bNcsxAQM7Et9Sb3bYhzfShG04r+e1wQQE+0CjnHH
	CaRFD/n/fCVHLZ5AHYr0Xyc4LKqmzjE7IB54nYjkv3FiGiy0w/E/+LUMOgc+ZcYf
	C3+x8uCjjyRi4Ev6PLqijKAYlXKelnm+cc0/4UYH2Vy8PW8XuStlggmyeU8O9DM2
	Ka9MUI35XrJPLV9XxM0UA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796792979; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oqrvQE7os+655PDCvgbClCpHS4VR/jWiWqf4vgSQn9XduYC
	TSS2dAqCzx0Mj/TfdfXWw0ooeOL+MZq6u9kZGfvLi+QmZl8vZmXgPTOaYDKdhFFg
	jKMIFGw6AH4/d696L9/JMIoK7rzCnqe2o7wWwNCH7V+ccxDQEMfzNchiubxFy3HF
	AkX62sFrO4VvA8fhUi6iGF64kjsyCp6SDOzCNwD9RR0D4pWN8uAkLwcZHxWvQivB
	0uHbczGzk3qiL2sqngLstS5yTCM4HdgKHDnDfrbuxjCK+3vWceqwETRkM4+SXTJf
	yvjWtEj6aTKM/gTsrmAgaA9IvOCf71usbtGDWPA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:w1wKiNNoPEH+b16/6b2q+MSio0XHsMrEfx6J5Z3Vjhs=:PbVQGbdJoplIdjddwU/j2fgY4A2aJE/dM7UqibuSKvk=;
X-ME-Sender: <xms:k-IYawAnjY6-SBNQH_PDdJGhjZuhyaFYl2F-dERO8Pf9_MJDBRS9mA>
    <xme:k-IYa5hbUtpXR58na7McvwKcZ5RBhFrLNrcWiACEqghscd1ycIMSe90dqa2dD5u8T
    VCpm-uOH0rUjMYEofd_RA2gc_-g8kUdGlTO5YsVcUzVSNho6Lshtg>
X-ME-Received: <xmr:k-IYa4mdZaH-_xad44YhdqPkbjFe4cE17BUa0ZYJOnNOEWF_gsrO0jL7wcVFjqDJeMZcneY_EXMXHCUYWV3tsc5sMx-N0266bWPN>
X-ME-Proxy-Cause: dmFkZTGqwv3xn9qqLayI7wRpF3VV5lU4duZ5jbk9HO3HJbQxnED6CFVKA3oeuOXDW77y08
    0ApQNfMv4+DaFS+VfzLO0EeFJ3XgdN2IMT8wz8vqlPNjINKAe7V3FViwhQSHoRL7VdH6sf
    kpS06diybNkMmMafFm7IOt/NU6xvUJCCI6JprpcLDolf0NOAp1cv6QEtj8IT8JJcS9WU3T
    CF4qRRtn5VlxnvFfZVUU6KtEO9Eb1VksRynwFlU39unOMtuH74bjV6P740L5NZQVZUTYtP
    huzSXeMr2O+npVTUdvtZ1ejD8t8fE+AWI0udsjaAkshXFL9IOEUguFDWqv5nkozveqntpC
    5HKZPFUBj4+k09bwLlYA2XJvCm0MW5JU7o9TlJxL1qJxVeIBqVgFhylrpdDSvZt/pE3ArC
    sFq5Nnj1ACsRYFU9C2bgst1tlvpenTDlr6HMelfBrEU+41MC7s35p9xJDeLDFiIXJukYa0
    lgbe6l4FZeDARdJ6SmNrf9OSf1e0mXfMuXkydUq4D1DEbgfbSaLKAWsDRIi0qC9zPtEaBa
    rZIy7fsa/vtQmeIUj52kHJOqISqmOrioQbnfKxRAeVHm1G4ukHKGbETJWW04Wz3Beti30L
    cP8eWMPQt8XhA8h+RqqEe9/1fn+iWhnlwWKVd7Zs7DyI0wTVFw6ukrltxZmQ
X-ME-Proxy: <xmx:k-IYa1o3OeU2ZKldLSSm8FzDFrTP8T0rSGG5VQhlUBjRB27VpLmjgA>
    <xmx:k-IYaxGjUMFkOwxrU7lNwe0ucBQYNraPlB5ZxUWmsM5vNbg498oTrg>
    <xmx:k-IYaxwCGSJaN52SreRTibxoeQa78NCMf5mm9jviFlpIs5FW_YqLBg>
    <xmx:k-IYa2ohRr6cUVQubCgcP2t3yniF3WXLLph-J37l3t3yAENaZS_JCg>
    <xmx:k-IYazn_cCMJZmvS2vJ-DBSDOKuGs-29in3YPfkKlnhw_dxq7e4MZwFR>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 00:09:39 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v2 2/4] doc: git-svn: move existing configuration
 options in config/svn.adoc
In-Reply-To: <2f22dd541ab0f79391370cfe0e272e171c087c3b.1796588791.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 06 Dec 2026
	20:26:29 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
	<2f22dd541ab0f79391370cfe0e272e171c087c3b.1796588791.git.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:09:38 +0900
Message-ID: <xmqqa4mfujjh.fsf@gitster.g>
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

> From: =?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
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
>  Documentation/config.adoc     |   2 +
>  Documentation/config/svn.adoc | 177 ++++++++++++++++++++++++++++++++++
>  Documentation/git-svn.adoc    | 113 +++-------------------
>  3 files changed, 192 insertions(+), 100 deletions(-)
>  create mode 100644 Documentation/config/svn.adoc
>
> diff --git a/Documentation/config.adoc b/Documentation/config.adoc
> index aa6360e230..c853578cac 100644
> --- a/Documentation/config.adoc
> +++ b/Documentation/config.adoc
> @@ -610,6 +610,8 @@ include::config/status.adoc[]
>  
>  include::config/submodule.adoc[]
>  
> +include::config/svn.adoc[]
> +
>  include::config/tag.adoc[]
>  
>  include::config/tar.adoc[]
> diff --git a/Documentation/config/svn.adoc b/Documentation/config/svn.adoc
> new file mode 100644
> index 0000000000..5a9a976752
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
> +
> +`svn.edit`::
> +	Open an editor for the commit message before committing to SVN.
> +	This is off by default for commit objects and forced on when
> +	committing tree objects.  Used with the `dcommit`, `set-tree` and
> +	`commit-diff` commands.
> +
> +`svn.findcopiesharder`::
> +	Boolean.  Pass `--find-copies-harder` directly to
> +	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
> +	`commit-diff` commands.
> +
> +`svn.l`::
> +	Integer.  Pass `-l<num>` directly to
> +	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
> +	`commit-diff` commands.
> +
> +`svn.followparent`::
> +	Track the copy history of each tracked branch to determine a suitable
> +	parent for the first Git commit on the branch.  This is especially
> +	helpful when tracking a directory that has been moved around within the
> +	repository.  Disabling this feature may speed up cloning.
> +	Enabled by default; set to `false` to disable.

Is this list supposed to be sorted alphabetically?  The answer can be
(1) no, it is ordered in THIS WAY instead, (2) yes, but it is outside
the scope of this series to fix them, or (3) yes, I simply forgot.

If the answer is (3), there are a few more entries that are out of
order, e.g., svn.brokenSymlinkWorkaround and svn.pathnameencoding appear
at the end of the svn.* group after svn.useSvnsyncProps instead of in
alphabetical order.

When this file is included for the git-config(1) manpage, references to
subcommands like dcommit and set-tree from entries like svn.edit,
svn.findcopiesharder, svn.l, and svn.followparent may want to show
inter-page references back to the git-svn(1) manpage.


> +`svn.noMetadata`::
> +`svn-remote.<name>.noMetadata`::
> +	Remove the `git-svn-id:` lines at the end of every commit.
> ++
> +This option can only be used for one-shot imports as `git svn`
> +will not be able to fetch again without metadata. Additionally,
> +if you lose your `$GIT_DIR/svn/**/.rev_map.*` files, `git svn` will not
> +be able to rebuild them.
> ++
> +The `git svn log` command will not work on repositories using
> +this, either.  Using this conflicts with the `useSvmProps`
> +option for (hopefully) obvious reasons.
> ++
> +This option is NOT recommended as it makes it difficult to track down
> +old references to SVN revision numbers in existing documentation, bug
> +reports, and archives.  If you plan to eventually migrate from SVN to
> +Git and are certain about dropping SVN history, consider
> +https://github.com/newren/git-filter-repo[git-filter-repo] instead.
> +filter-repo also allows reformatting of metadata for ease-of-reading
> +and rewriting authorship info for non-"svn.authorsFile" users.
> +
> +`svn.pushmergeinfo`::
> +	Cause `git svn` to attempt to automatically populate the
> +	`svn:mergeinfo` property in the SVN repository when possible.
> +	Currently this can only be done when dcommitting non-fast-forward
> +	merges where all parents but the first have already been pushed into SVN.
> +
> +`svn.rmdir`::
> +	Remove directories from the SVN tree when they contain no files.
> +	SVN can version empty directories; they are not removed by default
> +	when all files are deleted.  Since Git cannot track empty directories,
> +	enabling this flag makes commits to SVN behave more like Git.
> +	Used with the `dcommit`, `set-tree` and `commit-diff` commands.
> +
> +`svn.useLogAuthor`::
> +	Use the first `From:` line or `Signed-off-by` trailer found in the
> +	log message as the author string when retrieving SVN commits into Git
> +	(as part of `fetch`, `rebase`, or `dcommit` operations).
> +
> +`svn.useSvmProps`::
> +`svn-remote.<name>.useSvmProps`::
> +	Re-map repository URLs and UUIDs from mirrors created using SVN::Mirror
> +	(or svk) for metadata.
> ++
> +If an SVN revision has a property, `svm:headrev`, it is likely
> +that the revision was created by SVN::Mirror (also used by SVK).
> +The property contains a repository UUID and a revision.  We want
> +to make it look like we are mirroring the original URL.
> +
> +`svn.useSvnsyncProps`::
> +`svn-remote.<name>.useSvnsyncprops`::
> +	Re-map repository URLs and UUIDs for users of the `svnsync`(1) command
> +	distributed with SVN 1.4.x and later, similar to the `useSvmProps` option.
> +
> +`svn.brokenSymlinkWorkaround`::
> +	Disable potentially expensive checks to workaround broken symlinks checked
> +	into SVN by broken clients.  Set this option to `false` if you track a
> +	SVN repository with many empty blobs that are not symlinks.  This option
> +	may be changed while `git svn` is running and take effect on the next
> +	revision fetched.  If unset, `git svn` assumes this option to be `true`.
> +
> +`svn.pathnameencoding`::
> +	Recode pathnames to a given encoding.
> +	It can be used by Windows users and by those who work in non-UTF-8
> +	locales to avoid corrupted file names with non-ASCII characters.
> +	Valid encodings are the ones supported by Perl's Encode module.
> +
> +`svn-remote.<name>.automkdirs`::
> +	Recreate empty directories that are in the Subversion repository.
> +	Normally, the `git svn clone` and `git svn rebase` commands attempt to
> +	do this automatically.  If this option is set to `false`, then empty
> +	directories will only be created if the `git svn mkdirs` command is run
> +	explicitly.  If unset, `git svn` assumes this option to be `true`.
> +
> +`svn-remote.<name>.commiturl`::
> +`svn.commiturl`::
> +	Specify the URL to use when committing to SVN (the full path).
> +	`svn.commiturl` overrides the value for all `svn-remote.<name>.commiturl`
> +	entries.  This allows repositories created with one transport method
> +	(e.g. `svn://` or `http://` for anonymous read) to commit via an alternate
> +	transport (e.g. `svn+ssh://` or `https://`).
> ++
> +Note that the SVN URL of `commiturl` includes the SVN branch.  To set the
> +commit URL for an entire SVN repository use `svn-remote.<name>.pushurl` instead.
> ++
> +Using this option for any other purpose (don't ask) is very strongly discouraged.
> +
> +`svn-remote.<name>.ignore-paths`::
> +	Specify a Perl regular expression to skip matching paths when
> +	checking out from SVN.  The pattern is applied on every `fetch`,
> +	including automatic fetches triggered by `clone`, `dcommit`,
> +	`rebase`, etc.  If both this key and the `--ignore-paths` command-line
> +	option are given, both regular expressions are applied.
> +
> +`svn-remote.<name>.ignore-refs`::
> +	Specify a Perl regular expression to ignore matching branch or tag refs
> +	when fetching.  A negative look-ahead assertion such as
> +	`^refs/remotes/origin/(?!tags/wanted-tag|wanted-branch).*$`
> +	can be used to allow only certain refs.  If both this key and the
> +	`--ignore-refs` command-line option are given, both regular expressions
> +	are applied.
> +
> +`svn-remote.<name>.include-paths`::
> +	Specify a Perl regular expression so that only matching paths are
> +	included when checking out from SVN.  The pattern is applied on every
> +	`fetch`, including automatic fetches triggered by `clone`, `dcommit`,
> +	`rebase`, etc.  `svn-remote.<name>.ignore-paths` takes precedence over
> +	this key.
> +
> +`svn-remote.<name>.pushurl`::
> +	Provide an alternate read/write transport for the SVN repository,
> +	similar to Git's `remote.<name>.pushurl`.  This key is designed
> +	to be used in cases where `url` points to an SVN repository
> +	via a read-only transport. It is assumed that both keys point to the same
> +	repository. Unlike `commiturl`, `pushurl` is a base path. If
> +	either `commiturl` or `pushurl` could be used, `commiturl`
> +	takes precedence.
> +
> +`svn-remote.<name>.rewriteRoot`::
> +	Create repositories from alternate URLs.  For example, an administrator
> +	could run `git svn` on the server locally (accessing via `file://`) but
> +	wish to distribute the repository with a public `http://` or `svn://` URL
> +	in the metadata so users of it will see the public URL.
> +
> +`svn-remote.<name>.rewriteUUID`::
> +	Remap the UUID manually, similar to the `useSvmProps` option.
> +	This may be useful in situations where the original UUID is not available
> +	via either `useSvmProps` or `useSvnsyncProps`.
> diff --git a/Documentation/git-svn.adoc b/Documentation/git-svn.adoc
> index 2c9e234c2a..6857d12d9c 100644
> --- a/Documentation/git-svn.adoc
> +++ b/Documentation/git-svn.adoc
> @@ -753,106 +753,6 @@ ADVANCED OPTIONS
>  [verse]
>  config key: `svn.followparent`
>  
> -CONFIG FILE-ONLY OPTIONS
> -------------------------
> -
> -`svn.noMetadata`::
> -`svn-remote.<name>.noMetadata`::
> -	Remove the `git-svn-id:` lines at the end of every commit.
> -+
> -This option can only be used for one-shot imports as `git svn`
> -will not be able to fetch again without metadata. Additionally,
> -if you lose your `$GIT_DIR/svn/\**/.rev_map.*` files, `git svn` will not
> -be able to rebuild them.
> -+
> -The `git svn log` command will not work on repositories using
> -this, either.  Using this conflicts with the `useSvmProps`
> -option for (hopefully) obvious reasons.
> -+
> -This option is NOT recommended as it makes it difficult to track down
> -old references to SVN revision numbers in existing documentation, bug
> -reports, and archives.  If you plan to eventually migrate from SVN to
> -Git and are certain about dropping SVN history, consider
> -https://github.com/newren/git-filter-repo[git-filter-repo] instead.
> -filter-repo also allows reformatting of metadata for ease-of-reading
> -and rewriting authorship info for non-"svn.authorsFile" users.
> -
> -`svn.useSvmProps`::
> -`svn-remote.<name>.useSvmProps`::
> -	Re-map repository URLs and UUIDs from
> -	mirrors created using SVN::Mirror (or svk) for metadata.
> -+
> -If an SVN revision has a property, `svm:headrev`, it is likely
> -that the revision was created by SVN::Mirror (also used by SVK).
> -The property contains a repository UUID and a revision.  We want
> -to make it look like we are mirroring the original URL, so
> -introduce a helper function that returns the original identity
> -URL and UUID, and use it when generating metadata in commit
> -messages.
> -
> -`svn.useSvnsyncProps`::
> -`svn-remote.<name>.useSvnsyncprops`::
> -	Re-map repository URLs and UUIDs for users
> -	of the `svnsync`(1) command distributed with SVN 1.4.x and
> -	later, similar to the useSvmProps option.
> -
> -`svn-remote.<name>.rewriteRoot`::
> -	Create repositories from alternate
> -	URLs.  For example, an administrator could run `git svn` on the
> -	server locally (accessing via `file://`) but wish to distribute
> -	the repository with a public `http://` or `svn://` URL in the
> -	metadata so users of it will see the public URL.
> -
> -`svn-remote.<name>.rewriteUUID`::
> -	Remap the UUID manually, similar to the useSvmProps option.
> -	This may be useful in situations
> -	where the original UUID is not available via either useSvmProps
> -	or useSvnsyncProps.
> -
> -`svn-remote.<name>.pushurl`::
> -
> -	Provide an alternate read/write transport for the SVN repository,
> -	similar to Git's `remote.<name>.pushurl`.  This key is designed
> -	to be used in cases where `url` points to an SVN repository
> -	via a read-only transport. It is assumed that both keys point to the same
> -	repository. Unlike `commiturl`, `pushurl` is a base path. If
> -	either `commiturl` or `pushurl` could be used, `commiturl`
> -	takes precedence.
> -
> -`svn.brokenSymlinkWorkaround`::
> -	Disable potentially expensive checks to workaround
> -	broken symlinks checked into SVN by broken clients.  Set this
> -	option to "false" if you track a SVN repository with many
> -	empty blobs that are not symlinks.  This option may be changed
> -	while `git svn` is running and take effect on the next
> -	revision fetched.  If unset, `git svn` assumes this option to
> -	be "true".
> -
> -`svn.pathnameencoding`::
> -	Recode pathnames to a given encoding.
> -	It can be used by windows users and by those who work in non-utf8
> -	locales to avoid corrupted file names with non-ASCII characters.
> -	Valid encodings are the ones supported by Perl's Encode module.
> -
> -`svn-remote.<name>.automkdirs`::
> -	Recreate empty directories that are in the
> -	Subversion repository.  Normally, the `git svn clone` and
> -	`git svn rebase` commands
> -	attempt to do this automatically.  If this option is set to "false", then
> -	empty directories will only be created if the `git svn mkdirs`
> -	command is run explicitly.  If unset, `git svn` assumes this
> -	option to be "true".
> -
> -Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`
> -options all affect the metadata generated and used by `git svn`; they
> -*must* be set in the configuration file before any history is imported
> -and these settings should never be changed once they are set.
> -
> -Additionally, only one of these options can be used per svn-remote
> -section because they affect the `git-svn-id:` metadata line, except
> -for `rewriteRoot` and `rewriteUUID` which can be used together.
> -
> -
>  BASIC EXAMPLES
>  --------------
>  
> @@ -1069,6 +969,19 @@ with different name spaces.  For example:
>  CONFIGURATION
>  -------------
>  
> +include::includes/cmd-config-section-all.adoc[]
> +
> +include::config/svn.adoc[]

This is much nicer than the previous approach to separate things in
"config-file only" section.  But cmd-config-section-all.adoc says

V2 20261206 Gitgitgadget Doc Convert Git Svn Git Fast Import Export To Synopsis.review
Artifact updated by agent
Author:

Jean-Noël Avila jn.avila@free.fr

Tracking:

Not currently tracked in 'whats-cooking.txt'.

Historical Context:

Jean-Noël Avila posted v1 of this four-patch series on 24 Nov 2026 (cover letter). Junio C Hamano reviewed every patch of v1 on 24-25 Nov 2026:

On v1 4/4, Junio (reply) praised [synopsis] on gpgsig <git-hash-algo> <signature-format>, and pointed out typos in --mark-tags (double space, "in addition of"), a stray tab in --reference-excluded-parents, an incomplete edit in --reencode, and un-backticked 'git rev-parse' / 'git rev-list' under <git-rev-list-args>....
On v1 2/4, Junio (reply) noted the title/body mismatch ("add missing config options" vs. moving existing ones), grouping svn.findcopiesharder and svn.l without stating their types, a leaked implementation comment in svn.useSvmProps, 17 undocumented svn.* / svn-remote.<name>.* keys in git-svn.perl and perl/Git/SVN.pm, and the misplacement of include::config/svn.adoc[] under CONFIG FILE-ONLY OPTIONS instead of CONFIGURATION with cmd-config-section-all.adoc.
On v1 3/4, Junio (reply) noted that the bullet-list commit message stated intentions clearly, and flagged the imperative/indicative mismatch ("Load ... skips") in --import-marks-if-exists, remaining un-italicized <count> / <idnum> / <object-identifier> / <time> / <offutc> / <tz> placeholders, and missing backticks / space indentation under feature.
On v1 1/4, Junio (reply) flagged "Fetch ... and rebases" in rebase, [synopsis] highlighting prose words on config key: lines under --commit-url and --mergeinfo, <filename> vs. _<filename>_ in -F, the <ref-num-1> typo in -r, and mismatched <filename> / <program> / <email> formatting in --authors-prog.

v2 was posted on 06 Dec 2026 (cover letter) and has no mailing-list replies yet. All of Junio's v1 items were addressed in v2, though several AsciiDoc rendering and structural issues remain from the v1->v2 rework and our Stage 1 code inspection.

Branch Name Proposal:

ja/doc-synopsis-style-svn

What's Cooking Summary:

The manual pages for 'git svn', 'git fast-import', and 'git fast-export' have been converted to synopsis style, and the existing 'git svn' configuration options have been moved into a dedicated file included in 'git-config' and 'git-svn'.

Patch Review:
𝑃
𝐴
𝑇
𝐶
𝐻
𝑣
20
/
4
PATCHv20/4 doc: convert git-svn, git-fast-{import,export} to synopsis

Review Comments:

Clarity & Consistency: The cover letter accurately summarizes the series scope, patch count (4 patches), diffstat (6 files, 949 insertions, 846 deletions), and v1-to-v2 range-diff.
Grammar & Wording:
"moves the config described in git-svn page to a dedicated file also included in git-config" reads slightly awkwardly ("the git-svn page", repeated "also").
"Change from v1:" -> "Changes from v1:".
Bullet 1 ("address comments and uniformize use of where they appear.") is missing the noun after "use of" (presumably placeholders or markup) and mixes lowercase and capitalized bullet starts.

Draft Review E-mail:

text
Jean-Noël Avila <jn.avila@free.fr> writes:
> It also moves the config described in git-svn page to a dedicated file also
> included in git-config.
>
> Change from v1:
>
>  * address comments and uniformize use of where they appear.
>  * better explain config move for git-svn
>  * Fix typos and misses
Thanks for the v2 reroll.  The range-diff shows that all of the items
pointed out on v1 were addressed, and splitting the git-svn config
cleanup into patch 2/4 is much clearer now.
A small wording note on the cover letter itself.  "in git-svn page"
reads like it is missing "the" (and repeats "also"), and the first
bullet under "Changes from v1" drops the noun after "uniformize use of"
(probably "placeholders").  I left detailed markup notes on patches 1
through 3 below.
𝑃
𝐴
𝑇
𝐶
𝐻
𝑣
21
/
4
PATCHv21/4 doc: apply synopsis style conversion with git-svn

Review Comments:

Author & DCO: From: Jean-Noël Avila <jn.avila@free.fr> matches Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>.
Commit Message: The subject ("with git-svn" -> "to git-svn") and 4-bullet body omit mentioning imperative rewordings across subcommands/options and changes to listing/verse blocks. (Note: Junio found a similar bullet list clear on v1 3/4, so this is secondary to the AsciiDoc markup bugs below.)
Escaped glob inside backticks (rendering defect): In fetch (Documentation/git-svn.adoc:129), rebase (:242), reset (:527), and FILES (:1142), '$GIT_DIR/svn/\**/.rev_map.*' was converted to `$GIT_DIR/svn/\**/.rev_map.*`. Per Documentation/CodingGuidelines (lines 896-903), literal backticked spans do not expand AsciiDoc formatting and must not contain escapes, so \** inside backticks renders a literal backslash. Patch 2 removes the backslash in Documentation/config/svn.adoc, leaving the three remaining occurrences in git-svn.adoc misrendered.
[synopsis] on concrete git config examples: Under branch -d<path>/--destination=<path> (Documentation/git-svn.adoc:327-328), [synopsis] was added above git config --get-all svn-remote.<name>.branches and tags, whereas branch --commit-url (:343) leaves git config --get-all svn-remote.<name>.commiturl as an indented literal block. Moreover, Documentation/asciidoctor-extensions.rb.in (line 53) SynopsisBlock omits . from its token regex (unlike Documentation/asciidoc.conf.in:85), causing inconsistent rendering of svn-remote.<name>.branches across toolchains. Concrete commands belong in literal/listing blocks, not [synopsis].
Inconsistent [verse] removal: Junio noted on v1 1/4 that elsewhere [verse] was removed and config key: values backticked. In v2, the author restored [verse] on --commit-url and --mergeinfo to match the 8 other config key: blocks (--rmdir through --follow-parent), yet [verse] remains removed on --ignore-refs, --ignore-paths, and --include-paths (Documentation/git-svn.adoc:151, :164, :194).
Minor nits:
"refs/remotes/$prefix/\*" (Documentation/git-svn.adoc:84) keeps \* in double quotes while (refs/remotes/$remote/*) (:86) is unescaped; backticking both avoids bold-markup ambiguity cleanly.
6 listing blocks shorten 72-dash delimiters to 71 dashes instead of ---- (as used in reset and Patch 4).
log -r (:362-364) rewords is supported, non-numeric args are not: to Support revision ranges for the log output; non-numeric args are not:, losing mention of single-revision -r <n>.
<SVN-revision> (:956, :978) uses uppercase SVN in a placeholder (CodingGuidelines:905 specifies lowercase).
Verified Documentation/lint-documentation-style.perl and Documentation/lint-man-section-order.perl rules pass on the patched file.

Draft Review E-mail:

text
Jean-Noël Avila <jn.avila@free.fr> writes:
> +`fetch`::
>  	Fetch unfetched revisions from the Subversion remote we are
>  	tracking.  The name of the [svn-remote "..."] section in the
> -	$GIT_DIR/config file may be specified as an optional
> +	`$GIT_DIR/config` file may be specified as an optional
>  	command-line argument.
>  +
>  This automatically updates the rev_map if needed (see
> -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
> +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).
Earlier in this paragraph, single quotes were replaced by backticks, so
AsciiDoc no longer expands formatting inside the span.  Because literal
backtick spans preserve backslashes verbatim, "\**" here renders a
literal backslash instead of "**".  Notice that patch 2/4 already drops
the backslash in Documentation/config/svn.adoc for svn.noMetadata, so
dropping it here (and in the matching rebase, reset, and FILES entries)
will keep them consistent.
> ---[verse]
> -config key: svn-remote.<name>.ignore-refs
> +config key: `svn-remote.<name>.ignore-refs`
In v2, --commit-url and --mergeinfo kept [verse] above "config key:",
matching the eight "config key:" blocks under OPTIONS and ADVANCED
OPTIONS.  Here on --ignore-refs (and below on --ignore-paths and
--include-paths), [verse] is still removed.  Keeping [verse] on all
thirteen "config key:" blocks would keep the spacing uniform.
> +[synopsis]
> +git config --get-all svn-remote.<name>.branches
> +git config --get-all svn-remote.<name>.tags
Under branch --commit-url right below, "git config --get-all
svn-remote.<name>.commiturl" remains an indented literal block rather
than a [synopsis] block.  Because these are concrete example
commands rather than command synopses, and because the Asciidoctor
SynopsisBlock filter does not include "." in its token pattern, keeping
them as an indented literal block (or a "----" listing block) avoids
mismatch between backends and matches --commit-url.
>  	This will set the property `svn:keywords` to `FreeBSD=%H` for the file
>  	`devel/py-tipper/Makefile`.
>  
> +`log`::
> +	Look up svn log messages when svn
> +	users refer to `-r`/`--revision` numbers.
>  +
> -The following features from `svn log' are supported:
> +The following features from `svn log` are supported:
>  +
>  --
> --r <n>[:<n>];;
> ---revision=<n>[:<n>];;
> -	is supported, non-numeric args are not:
> -	HEAD, NEXT, BASE, PREV, etc ...
> +`-r <rev-num-1>[:<rev-num-2>]`;;
> +`--revision=<rev-num-1>[:<rev-num-2>]`;;
> +	Support revision ranges for the log output; non-numeric args are not:
> +	`HEAD`, `NEXT`, `BASE`, `PREV`, etc ...
Minor wording nit.  Because the second revision is optional, saying
"Support revision numbers or ranges for the log output; non-numeric
arguments (such as ...)" would avoid implying that a single revision
number is not supported.
𝑃
𝐴
𝑇
𝐶
𝐻
𝑣
22
/
4
PATCHv22/4 doc: git-svn: move existing configuration options in config/svn.adoc

Review Comments:

Author & DCO: From: Jean-Noël Avila <jn.avila@free.fr> matches Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>.
Commit Message Truth-Check: The v2 title and commit message cleanly explain the move and scope boundary. The claim that svn.repack, svn.localtime, and svn-remote.<name>.url remain undocumented is accurate against git-svn.perl:133,144 and perl/Git/SVN.pm:204,467 (noting that svn.repack is warned as obsolete in Git::SVN::init_vars() at perl/Git/SVN.pm:263-265). Verified Documentation/Makefile:75 and tools/generate-configlist.sh:26 pick up Documentation/config/svn.adoc automatically.
Misplaced cmd-config-section-all.adoc boilerplate in Documentation/git-svn.adoc: Following Junio's v1 suggestion, Patch 2 moves include::config/svn.adoc[] into CONFIGURATION preceded by include::includes/cmd-config-section-all.adoc[]. However, cmd-config-section-all.adoc states: "Everything below this line in this section is selectively included from the linkgit:git-config[1] documentation. The content is the same as what's found there:". Yet in git-svn.adoc, the two Since the noMetadata... paragraphs and the entire [svn-remote] configuration guide sit below include::config/svn.adoc[] inside CONFIGURATION. Unlike git-rebase.adoc and git-worktree.adoc, this makes cmd-config-section-all.adoc's claim untrue for the second half of CONFIGURATION. Moving the [svn-remote] prose above cmd-config-section-all.adoc (or into a separate section/subsection, and putting the noMetadata constraint paragraph in config/svn.adoc or above cmd-config-section-all.adoc) fixes this.
Truth-check of Documentation/config/svn.adoc:
svn.addAuthorFrom, svn.edit, svn.findcopiesharder (Boolean), svn.l (Integer), svn.useLogAuthor, svn.followparent (default enabled via $_follow_parent = 1 at perl/Git/SVN.pm:35), svn.commiturl overriding svn-remote.<name>.commiturl (git-svn.perl:861-869, 1149-1157), and svn-remote.<name>.{ignore-paths,ignore-refs,include-paths} (perl/Git/SVN/Fetcher.pm:127-136, perl/Git/SVN/Ra.pm:534-537) all match the Perl implementation.
The leaked implementation comment under svn.useSvmProps was cleanly trimmed.
Ordering and consistency nits in Documentation/config/svn.adoc:
Alphabetical order is broken: svn.followparent appears after svn.l, and svn.brokenSymlinkWorkaround / svn.pathnameencoding appear after svn.useSvnsyncProps.
Minor pre-existing casing/quoting leftovers: non-"svn.authorsFile" (vs. `svn.authorsfile`), `svn-remote.<name>.useSvnsyncprops` (lowercase p vs. svn.useSvnsyncProps), and `useSvmProps` without svn. prefix.
In git-config(1), options such as svn.edit, svn.findcopiesharder, svn.l, and svn.followparent refer to dcommit, set-tree, commit-diff, or git svn concepts without a linkgit:git-svn[1] cross-reference.

Draft Review E-mail:

text
Jean-Noël Avila <jn.avila@free.fr> writes:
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
This clarifies the scope nicely.  Splitting svn.findcopiesharder and
svn.l with explicit types and trimming the stray sentence under
svn.useSvmProps also address the comments from v1 cleanly.
> diff --git a/Documentation/config/svn.adoc b/Documentation/config/svn.adoc
> new file mode 100644
> index 0000000000..5a9a976752
> --- /dev/null
> +++ b/Documentation/config/svn.adoc
> @@ -0,0 +1,177 @@
> +`svn.addAuthorFrom`::
...
> +`svn.l`::
> +	Integer.  Pass `-l<num>` directly to
> +	linkgit:git-diff-tree[1].  Used with the `dcommit`, `set-tree` and
> +	`commit-diff` commands.
> +
> +`svn.followparent`::
Minor sorting nit.  In config/svn.adoc, svn.followparent is placed after
svn.l, and svn.brokenSymlinkWorkaround and svn.pathnameencoding appear
at the end of the svn.* group after svn.useSvnsyncProps instead of in
alphabetical order.  Also, in git-config(1), entries like svn.edit,
svn.findcopiesharder, svn.l, and svn.followparent refer to subcommands
like dcommit and set-tree without mentioning or linking git-svn(1).
> @@ -1069,6 +969,19 @@ with different name spaces.  For example:
>  CONFIGURATION
>  -------------
>  
> +include::includes/cmd-config-section-all.adoc[]
> +
> +include::config/svn.adoc[]
> +
> +Since the `noMetadata`, `rewriteRoot`, `rewriteUUID`, `useSvnsyncProps` and `useSvmProps`

Overly long line here...

> +options all affect the metadata generated and used by `git svn`; they
> +*must* be set in the configuration file before any history is imported
> +and these settings should never be changed once they are set.
> +
> +Additionally, only one of these options can be used per svn-remote
> +section because they affect the `git-svn-id:` metadata line, except
> +for `rewriteRoot` and `rewriteUUID` which can be used together.
> +
>  `git svn` stores [svn-remote] configuration information in the

Including config/svn.adoc under CONFIGURATION is a big improvement over
CONFIG FILE-ONLY OPTIONS, but cmd-config-section-all.adoc says:

    Everything below this line in this section is selectively included
    from the linkgit:git-config[1] documentation. The content is the
    same as what's found there:

which may mislead readers into thinking that "Since the `noMetadata`..."
and everything below can be skipped as they have read them as part of
git-config(1) manual.

