Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872537;
	b=dvYs/uKiWIfBSYLTjGu6dfyaRLuOGIWY5X7THh1DLh0P7keqBfV0YlGUMZXLhH5AqjnN
	 malC7Frly1LWq1Djvpid7IWmZqBarf/PkI/fI5wDncG6R+QTATXnHLBZ97/3EcyF43Lm6
	 lUi+fmS0tPayzP1CdsUXJKXexGXPCyL8zkdTdbCgbfJ0SxeIyd+RaQJn3TWiFYqCBar49
	 coGtGvfloGMAYuaxR7bpFaXe0to8a9/0fdGSHCq+QNUDGM5NOVwLOf9T2+HstRXtPJZm1
	 9vNSlL7bVU/rbvtR8QZ9j7AC4WaBCY7CjH06+YzfyXv6i3AkSR//pXPcCPmHs6TNodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872537;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pFCNRdQ/5QJzRx/uX683GxPjSwHigTovxwXXFVlocMU=;
	b=vNygDUOuVkU5BDuBkTeSowHJM5rjphCD7YsxO6LKWWo5u/KEt9mQmc8yE3Jlza1AoR7y
	 vj9HCqgT0vd77RC2k5WDr6iK57hAUMVLKdkwoGI/QNydAyYUV9hNr7DlY3aPUQ1so/K7G
	 /4OYFiuJj43eFDf4kbJIuFz4XDNbUu95js6E0KsqK5J3nlvVrEPPTYHHcSzZuXR76AIFj
	 tfVrki4BcIDUax3RTrSMhCSPsVYw9aHhfabwohr1ooEfpLCknYQc6jRSmIowEeKi7GgeN
	 VdwyxQ66ON/x+lbpHYACBlG2MLlFU7urAb7gIvJvbUp6QR+VSUBZ6Bs/pu0P91jOThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DVJgBv46;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="dEc/VtNm";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989F7606A330
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989F7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DVJgBv46;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dEc/VtNm
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id E167AEC0950
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:02:14 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 12:02:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797872534; x=1797958934; bh=pF
	CNRdQ/5QJzRx/uX683GxPjSwHigTovxwXXFVlocMU=; b=DVJgBv46+Ictb9yD1g
	wuIxL2xKnzCOeRzwDAg/Rb2CnCAxg+HTh3O4Dn3BYrXvEQKOWmrxejovZwwwUy2g
	U+oB9Sxq7e/zn4UIpXXG5GFvT8pG69NVxqsnmCKWNUmn6bcu4VAWbR64b9upyupk
	yxRzM/TsPaD2j3R5UUlvy8+YuLIrM2UZxTjolL25H2TeqkpoOyUKICqlwxJEDrt9
	vfMj4ZikcUnh5xzmcf07mjdhjctsIetEtWJ4Gjd6ZSb+GURIBX+T1lBCapry2OXv
	43t+KrWG8Y99ED/LqoZVB/mNlZaHSkW/Y+7uqI+MWeh+jkMtULMz6S9asbSDuGj/
	c0ew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797872534; x=1797958934; bh=pFCNRdQ/5QJzRx/uX683GxPjSwHi
	gTovxwXXFVlocMU=; b=dEc/VtNmECPW4arcmoJ56KUcohQk03pVjATd1mZ0HZit
	8xg7GCcI/23AzBeMjy69cMElcNPPmjfZLjPLqnD2NES2pNlw5MVAgugApyuBWSaB
	WXueDYwMMa23zf8yX/CzZoRvJflcJ1VD3tmq7jTRn+Iym5bLffH+iby1FPB67nl5
	oS7JYjItC3ylHxMWCTdjiK8sGf/GdrvWaOpfVCA8JFCaVnxYUmXUOPrbEuWU++Cf
	/Kjzi1sueDOTX1Pu+VEYVhiROd6QMdcjAUtYRS4wTp9kgCZBMREp72BkDE//Jzvx
	C5CdQajYc5TfDc5YJ7J5A3Y5hQiCuGv6SyWRVAYdsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797872534; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VaRkE5GTpkrIb/6XHLLtNuhGNWhrvYh6DmmRuSCy0mPpJVV
	V4QFKVemdHTSm95aYvdM1v2JvetKYoLaOh9RslTrisqW/s0T/MmHcW61wAKszCVP
	wKWvMCL2wo+fgrO2pGCZLInKyQ0/pv3Khj0mDfjY9VirZZ9wNw9j73vMmrsmrVYH
	jyPfpWKfRWjeUAKv7BKi0rlbW8fjQFRAEQUIvbFqIGkGLETjUxftX1lxyH+e9zkB
	yIpnNYB9RXKSspEvhFGxX9V8eIOCpJl95Vfo6WWR08wdYxUaoduqcp31Y6KdGNX9
	5Oea8w12yx08ar8tCAYMVZvMQbRI3uGhi6j9x5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to,user-agent;
Message-Instance: m=1; h=sha256:QDvuHZmEvwmWTIHGVOj0mvJYMusF37+PBQtszoryCoA=:691NiRIP1Iqkf35gl1SOubp+4h/3aWMTSG43q63l8Lo=;
X-ME-Sender: <xms:llspa7GhOtfoc4DMEz8NKzHhOM6iZRcAYveGKp-TmQ8QlnFdmPmRHw>
    <xme:llspaxpOVcIltEkTsqQ8EH60iJTu22i716VNglNcOxHtvOEG7itiNwtMtP5QASILo
    m7elke_4OgD3VP71zUIQRdnUcAVKRUS8UZgGiaKRAosohJblg42kg>
X-ME-Received: <xmr:llspa0Zs61TlZv8OJUyzL0Vxc5WuLjWzdw9eOMT7vErLewIqrG1-oZHJqVJkMw-GELFZuRO-IxNcL6zqXG1WWS8mDVCTR9r5qw>
X-ME-Proxy-Cause: dmFkZTGvUp5JA00MQHfTo82syVk4aSBo/OAFueKG+0+WjZJDEGMGflyNcgEL/1pMaEaCmz
    DvWMDyojfSNAVJDZT7hRfke7GL5jjcVf3/5jFTZF1YY1gFzt/9nYrdfomuZpGhLaFwgRvh
    qrHg5nfNGMUCUuUK+/vxRtif9gIKqhUndAHcGf52oUazZ2IGN16AL5UPadn+HiW/irqbPK
    yjCV4x5fa207J1LhcxGWxIlKI7qCwar4FWC8flZ4Z7NZr3zkveean3bm5WdZqLAfrPT2vF
    JFsztJlyl+zmNzwm7L7NinU5+aU/4IkKri+PFBRtB9bDYfz9oOKvLdL75rJoq5LU56roRk
    zonJv2yA0WsAa8+L4+L3qUFKgTA+6LohWCSrO/GfR+GxYZILzHJevlQxcLuodd1TA8C12y
    U51MR1NlQ53BaDbKEdTsJJjovhgeYWOlg/F1xhS54KwPTVl13arkBD/H302NtMxS/Om1rG
    sR6+qqqGC53ztOTpVJtUFs1cn3O66Rh6B3gConATqpScg52A65bV3oAZOjghh9XyV1NV32
    aIwKa+xJw6UxE/S4Ps8QckJekLTMdMMr0j4QjftPZuhDrtmYoU5UF229xhfPWQvkqPGEB2
    l8yxUtb1VgsYiBFKvDrTs2h5P8YMz8iWpSA6wQB+Monriw3pEOTQF0J5kr4A
X-ME-Proxy: <xmx:llspa6UcPL_pYFk8GI_t2mPKozxrFEpX2MiPUCb00lnMik3_hhd_5Q>
    <xmx:llspa9_mePp7mwZb8O6FVAPMwuwXi-Ii57p4nI4No3_P7Olx8ztQkw>
    <xmx:llspaz-rSHuYdR3FF7xP5hJ7As6GYi7ZXkVi1cHcdIN3XKxp2finTQ>
    <xmx:llspa9RfIzMHnT-L0KFqyQLhQ8CZrL2A8_Iv4HIXpJBrcQuvUqHoHQ>
    <xmx:llspa7Z4sFHTBsJ4l6rZCv5I5BXB2g1zWch3a3KbjtSaPTfa6OTwnkcr>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:02:13 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: git@vger.kernel.org
Cc: Linux Kernel <linux-kernel@vger.kernel.org>,
    git-packagers@googlegroups.com
Subject: [ANNOUNCE] Git v2.98.0
Date: Tue, 22 Dec 2026 02:02:12 +0900
Message-ID: <xmqqa4lya7or.fsf@gitster.g>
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

The latest feature release Git v2.98.0 is now available at the
usual places.  It is comprised of 707 non-merge commits since
v2.56.0, contributed by 161 people, 83 of which are new faces [*].

The tarballs are found at:

    https://www.kernel.org/pub/software/scm/git/

The following public repositories all have a copy of the 'v2.98.0'
tag and the 'master' branch that the tag points at:

  url = https://git.kernel.org/pub/scm/git/git
  url = https://kernel.googlesource.com/pub/scm/git/git
  url = git://repo.or.cz/alt-git.git
  url = https://github.com/gitster/git

New contributors whose contributions weren't in v2.56.0 are as follows.
Welcome to the Git development community!

  Abhishek Agarwal, Alessio Attilio, Aman Ganapathy, André
  Düwel, Andrew Pleeter, Aniket Gupta, Ariel Keselman, Big Pickle,
  Christian Noé Ramos López, Christian Sagstetter, Coline Vitto,
  Coy Geek, Curtis Allen Smith, Cynthia Uche, Dominik Maier,
  Dorine Tipo, Fien Dora, Francisco Boni, Gingrspacecadet, Grant
  Moyer, Guillaume Chauvel, Haokai Ding, Hussain Sitamouwala,
  Igor Giamoniano, Igor Wiedler, Ilia K, Jakub Kulik, Jean Delvare,
  Jiri Kuncar, Josh McKinney, Julian Maurin, jyotish kumar, Kasper
  Lind Sørensen, Keryle Fondji, Khan Zimov, Laveesh Bansal, Lester
  Longley, Long 76, Lorenz Leutgeb, Maik Riechert, Marc Becker,
  Marie Claire LeBlanc Flanagan, Matthew E. Luallen, Matthias
  Goergens, Michal Koutný, Mihai Cosma, Mitja Bezenšek, Muhammed
  Dilshad A, Mustafa Bayar, Noam Cohen, Ogundipe Sola Taiwo,
  Okhuomon Ajayi, Olof Fairbrook, Ophir Bleicher, Orestis Floros,
  Patrick Ohly, Pia Park, pwn2addr, Qin ShiCheng, Ravi Mistry,
  r.norouzi, Robert Chen, Roger Koranteng, Root, Royce Remer,
  Sami Jawhar, Sean Whitton, Shashank, Shashank S Mogaveera,
  Simon Richter, Souma, Srujith A Poojary, Srujith Poojary, Sven
  Weiland, Szymon Wilczek, Tanga Joris, Tilak Kumar, tsukasa inoue,
  Tyrie Vella, Wolfgang Kritzinger, Wonseok Oh, Yongqiang Tian,
  and Yusuke Hayashi.

Returning contributors who helped this release are as follows.
Thanks for your continued support.

  Adam Dinwoodie, Adrian Ratiu, AI, by way of Jiang Xin, Aindriú
  Mac Giolla Eoin, Aleksei Sviridkin, Alexander Shopov, Anders
  Kaseorg, Andy Koppe, Arkadii Yakovets, Bagas Sanjaya, Beat
  Bolli, brian m. carlson, Brigham Campbell, Caspar Duregger,
  Christian Couder, Colin Hinton, Colin Stagner, Collin Funk,
  Daniel Pereira, D. Ben Knoble, Derrick Stolee, Dirk Gouders,
  Elia Pinto, Eli Barzilay, Elijah Newren, Emir SARI, Eric Sunshine,
  Florian Schmidt, Harald Nordgren, Hardik Kumar, Isabella Caselli,
  Jacob Keller, Jean-Noël Avila, Jeff King, Jiang Xin, Johannes
  Schindelin, Johannes Sixt, Jon Simons, Jordi Mas, Julia Evans,
  Junio C Hamano, Justin Tobler, Kaartic Sivaraam, Karthik Nayak,
  Kate Golovanova, K Jayatheerth, Koji Nakamaru, Kristofer Karlsson,
  Kristoffer Haugsbakk, lilydjwg, Lucas Seiki Oshiro, Luke Martin,
  Matt Hunter, Michele Locati, Miklos Vajna, Mirko Faina, Omri
  Sarig, Patrick Steinhardt, Paul Tarjan, Peter Krefting, Philippe
  Blain, Phillip Wood, Pushkar Singh, René Scharfe, Shardul Natu,
  Siddharth Asthana, Siddharth Shrimali, Stéfan Driaan Turvey,
  SZEDER Gábor, Tamir Duberstein, Taylor Blau, Thomas Bachem,
  Todd Zullinger, Toon Claes, Torsten Bögershausen, Tuomas Ahola,
  Yi-Jyun Pan, and Yoichi NAKAYAMA.

[*] We are counting not just the authorship contribution but issue
    reporting, mentoring, helping and reviewing that are recorded in
    the commit trailers.

----------------------------------------------------------------

Git v2.98 Release Notes
=======================

This is meant to be the antepenultimate release to prepare for the
long anticipated Git 3.0 which has been vaporware for so long.


UI, Workflows & Features
------------------------

 * The experimental 'git history' command has been taught a new 'squash'
   subcommand to fold a range of commits into a single commit, with any
   descendants replayed on top.

 * A new hook 'report' is added to 'git receive-pack', which runs after
   reference updates and allows the server to filter or modify the
   packet-line status report sent back to the client.

 * The terminology regarding reference storage formats has been unified
   across command-line options, environment variables, configuration
   variables, and source code, standardizing on the phrase "ref storage
   format" (e.g., `--ref-storage-format`, `'GIT_REF_STORAGE_FORMAT'`).
   Additionally, the `--ref-storage-format` option has been updated to
   accept payloads in the form `<format>://<payload>`.

 * The build-time knob 'USE_NSEC' for nanosecond stat precision has been
   converted to a runtime configuration 'core.useNanosec', allowing
   distributions to bundle one binary that adapts to filesystem
   capabilities dynamically.

 * The command-line completion script (in 'contrib/') has been taught
   to complete the 'repair' subcommand for 'git worktree'.

 * Various documentation files have been updated to use explicit
   '<<TARGET,TARGET>>' AsciiDoc cross-references instead of plain text
   references.  This improves rendering on the web and avoids broken
   links when manual pages are included into other pages.

 * The 'git var' command has been updated to output individual components
   of the author and committer identities, take multiple keys on the
   command-line, and support NUL-delimited output with the '-z' option.

 * The 'git-contacts' program (in contrib/) has been taught to read
   patches from the standard input stream when an explicit dash ('-') is
   passed in place of a file.

 * The @{upstream} notation had short-hand @{u} from the beginning,
   and @{push} learned the corresponding @{p} to match.

 * The 'format-patch' command has been updated with options to
   configure notes specifically for range-diff output, allowing them to
   differ from the notes displayed on the patches themselves.

 * Validation of the 'fetch.followRemoteHEAD' configuration variable
   has been deferred to when it is actually used, preventing irrelevant
   warnings during 'git fetch' invocations that do not consult it.

 * "git status" now suggests using 'git merge --continue', not 'git commit',
   when done with conflicts during a 'git merge'.

 * A new 'uploadpack.lazyFetchTrusted' configuration variable has been
   introduced to allow 'upload-pack' to lazily fetch missing objects from
   configured promisor remotes when serving trusted repositories.

 * The Unicode character width table has been updated to match
   Unicode 18 announced on 2026-09-16.

 * When recreating a merge conflict using 'git checkout -m', the
   original conflict labels (such as branch names) were lost and
   replaced with generic ones.  The merge machinery has been updated to
   record the original labels in '.git/MERGE_LABELS', allowing 'git
   checkout -m' to restore them.

 * The git history command and its subcommands have been updated to
   honor the commit.gpgSign configuration variable and accept the
   --gpg-sign and --no-gpg-sign command-line options, ensuring both
   rewritten commits and their replayed descendants are
   cryptographically signed by the committer.

 * The progress message emitted by the 'delta-islands' subsystem has
   been updated to use the Q_() macro, allowing translators to properly
   handle plural forms based on the number of islands marked.

 * 'git blame' and 'git annotate' have been updated to automatically
   use the '.git-blame-ignore-revs' file from the working tree (or
   'HEAD:.git-blame-ignore-revs' in bare repositories) as the default
   ignore list if it exists, and the parser has been hardened.

 * The earliest part of 'man git' has been rewritten to explain various
   ways to use 'git help' to get help.

 * The conditional configuration inclusion mechanism via 'includeIf'
   has been extended to support matching the machine's hostname, and
   the system's hostname as seen by Git can now be queried using 'git
   var GIT_HOSTNAME'.

 * The hint printed when tracking configuration fails to be written has
   been corrected to produce a valid remote-tracking branch name.

 * The 'git switch' and 'git checkout' commands have been updated to
   complete the branch switch instead of aborting when the tracking
   configuration fails to write, matching the behavior of 'git push -u'.

 * The hook.<event>.enabled configuration variable has been extended to
   also disable traditional hookdir hooks in addition to configured
   hooks.  In addition, the hook configuration parser has been updated
   to treat missing values for boolean variables like enabled and
   parallel as true.

 * The advice subsystem has been updated to suggest using the
   '--global' option when recommending a command snippet to squelch
   future advice messages, since global configuration is generally
   more appropriate for user-level preferences than per-repository
   settings.

 * The command-line completion for 'git stash' has been updated to
   dynamically discover subcommands and to correct a Zsh-specific
   formatting issue where stash references were improperly unquoted.
   Additionally, the deprecated 'save' subcommand has been removed from
   completions and synopsis documentation.

 * A new user manual page on how to resolve merge conflicts has been
   introduced, and other commands that could encounter conflicts have
   been updated to link to it.

 * The error message given when a pathname is too long has been updated
   to use the pluralized translation function, Q_().

 * The obsolete 'gittutorial-2' documentation and all references to it
   have been removed from the documentation tree and 'command-list.txt'.

 * The output of 'git repo info' has been updated to use
   'references.storageFormat' instead of 'references.format' for
   consistency with recent ref-storage-format terminology updates.

 * The object storage format has been made configurable via the
   'extensions.objectStorage' configuration variable, allowing users
   to specify the storage backend and an optional payload, mirroring
   the design of 'extensions.refStorage'.

 * The test script 't0001-init' has been updated to avoid piping the
   output of 'git version' directly into 'sed', ensuring command failures
   are properly caught.

 * The commit-graph fuzzer has been updated to supply a placeholder
   '.gitdir' to the repository. This prevents early failures when
   prepare_repo_settings() is called, allowing the fuzzer to proceed and
   test optional chunks such as generation data and Bloom filters.

 * Test updates (in 't5300') to use the 'test_path_is_file' helper for
   checking file existence.

 * A test script has been updated to use the test_path_exists helper
   instead of a raw test -e command, improving diagnostic output on
   failure.

 * Tests for the option precedence of '--allow-onelevel' and its
   negated form have been added to 'git check-ref-format',
   establishing the current behavior before a planned migration to the
   'parse_options()' API.

 * The documentation for SSH signature verification has been updated to
   clarify that key lifetime checks depend on spoofable dates.

 * The output from 'git init' has been corrected to display the
   absolute path of the created repository, addressing a recent
   regression.

 * The beginner's tutorial in 'gittutorial.adoc' has been rewritten to
   focus on a minimal set of commands needed to create a repository,
   make commits, and push to a remote host, optimizing for a quick
   one-hour learning experience.

 * The 'simple' push resolution in 'git rev-parse @{push}' has been
   updated to mirror the behavior of 'git push'. When the configured push
   remote differs from the fetch remote, it now resolves to the branch of
   the same name on the push remote instead of failing.

 * A new document, gitsecurityboundary(7), has been added to clarify
   the security boundaries Git guarantees and the responsibilities of
   the user, aiming to provide a clear reference for what constitutes a
   security vulnerability in Git.

 * The configuration file writing machinery has been updated to inspect
   the permission bits of the original configuration file and refrain
   from overwriting a read-only file using its lockfile renaming
   mechanism.

 * The remote helper documentation for the 'pushcert' option has been
   updated to mention that it can also take 'if-asked', reflecting the
   existing implementation in the code.

 * The documentation for 'git branch' has been updated to consistently
   use 'git switch -c' instead of 'git checkout -b' in its examples,
   aligning with the earlier promotion of 'git switch'.

 * The command line completion script (in contrib/) has been taught to
   complete the '--[no-]graph-indent' and '--graph-lane-limit' options of
   'git log'.

 * The documentation on partial clone has been updated to describe the
   order in which promisor remotes are tried when fetching missing
   objects.

 * Outdated cross-references to the 'INCOMPATIBLE OPTIONS' section in the
   'git rebase' documentation have been removed, and a missing one for
   the '--onto' option has been added.

 * The 'EXAMPLES' section of the 'git diff' manual page has been
   rewritten to use a more readable cheat-sheet format, incorporating
   commonly used examples while preserving historical ones.

 * The terminology in the documentation and tests has been updated to
   consistently distinguish between root refs (like 'HEAD' and
   'ORIG_HEAD' that are stored in the ref backends) and pseudorefs
   (like 'FETCH_HEAD' and 'MERGE_HEAD' that are not).

 * The 'git repo info' command has been taught more keys to output paths
   of various repository components, such as the working tree,
   superproject working tree, index, and prefix, supporting both absolute
   and relative path formats.

 * 'git ls-remote' has been taught a new '--show-object-format' option
   to output the hash algorithm learned from the remote during the
   handshake, helping to identify the object format of empty
   repositories.

 * A few APIs around a tree object have been upgraded to use size_t
   instead of unsigned long to express its size.

 * The "files" object database transaction backend has been updated to
   create its temporary object directory eagerly when a transaction
   starts, rather than lazily on the first loose object write when
   batched fsync is enabled.

 * check_removed() in 'diff-lib.c' has been taught to return early
   after fake_lstat() when 'CE_FSMONITOR_VALID' is set, skipping the
   redundant has_symlink_leading_path() check just like preload_index()
   and refresh_cache_ent() already do.

 * The guideline in 'Documentation/CodingGuidelines' discouraging
   "clever tricks" such as using the '!!' operator with arithmetic
   constructs has been removed, as normalizing a value to 0/1 with '!!'
   is standard practice across the codebase.

 * A stale reference in 'Documentation/MyFirstContribution.adoc' has
   been updated from 'po/README' to 'po/README.md'.

 * A Markdown-formatted link has been converted to AsciiDoc URL macro
   syntax in 'Documentation/MyFirstContribution.adoc'.

 * A missing closing parenthesis in the usage example comment of
   'compat/win32/lazyload.h' has been added.

 * A code comment above verify_filename() in 'setup.c' has been
   updated to replace the incorrect word "inexisting" with
   "non-existent".

 * The configuration variable credentialStore.lockTimeoutMS has been
   renamed to credentialStore.lockTimeout because the time unit is
   redundant in the context of lock timeout variables, since all the
   other lock timeout variables consistently measure their duration in
   milliseconds.

 * A duplicated word ("will be become") in the '--no-tags' option
   description of the 'git clone' documentation has been fixed.

 * Various grammar and wording issues in the gitcli(7) manual page have
   been fixed, including pluralizing 'conventions', clarifying
   single-argument disambiguation with '--', and making the short-option
   splitting rule imperative.

 * When 'git cherry-pick' picked multiple commits onto an unborn branch,
   it left the saved HEAD OID uninitialized and wrote an empty
   abort-safety file.  Both '.git/sequencer/head' and
   '.git/sequencer/abort-safety' now record the null OID instead.

 * 'git apply' has been updated to reject empty 'diff --git' headers and
   new or deleted file headers where '---' or '+++' precedes the mode line,
   reporting them as errors instead of hitting an assertion in
   check_preimage().

 * 'git apply' now also rejects a bare 'diff --git' line with fewer than
   six bytes remaining after it in the input, such as one at the end of a
   patch, by checking for 'diff --git' in find_header() before breaking out
   on short remaining input.

 * 'transport-helper' and 'remote-curl' have been updated to forward and
   honor the 'thin' transport option so that 'git push --no-thin' disables
   thin packs when pushing over smart HTTP.

 * The HTTP retry mechanism has been enhanced to default
   'http.retryAfter' to 10 seconds, apply exponential backoff when
   'Retry-After' is absent, support configurable retryable status codes
   via 'http.retryStatusCodes', and retry read-only smart-HTTP POST
   requests in post_rpc().

 * The git manual page has been updated to mention the new beginner's
   tutorial (gittutorial) and the core data model guide (gitdatamodel) in
   its DESCRIPTION section, restoring guidance that was removed while the
   tutorial was outdated.

 * When 'git config' is given a single 'var=val' argument, the
   suggested 'git config set' command has been updated to shell-quote
   both the key and the value with sq_quote_buf_pretty() and display
   the command on its own line.

 * 'git var' has been taught a new 'GIT_COMMENT_STRING' variable so scripts
   can query the comment string configured via 'core.commentString' or
   'core.commentChar' without parsing configuration keys themselves.

 * The documentation for 'http.extraHeader' and related sections has been
   updated to warn against using that configuration variable for
   credentials, recommending credential helpers instead, and to remove it
   as an example of passing secrets via '--config-env'.

 * In 'Documentation/gitignore.adoc', the bullet explaining exclude
   sources outside the working tree has been moved below the slash-rule
   example so that the four closely related slash-rule bullets from an
   earlier change remain contiguous.

 * The documentation and short help for 'git ls-files --error-unmatch' have
   been updated to clarify that '<file>' arguments are matched against
   paths selected by the other options rather than index membership alone.


Performance, Internal Implementation, Development Support etc.
--------------------------------------------------------------

 * The setup of alternates has been deferred to object database
   creation time during clone, which drops the unused ad-hoc alternate
   writing API, simplifying the object database backend interface.

 * The 'Makefile' has been taught to precompile 'git-compat-util.h' to
   speed up overall compilation, while excluding sources that do not
   include the compatibility header.

 * The can_all_from_reach() and can_all_from_reach_with_flag()
   functions have been updated to accept a repository context,
   preventing bugs where submodule merging incorrectly reads from the
   superproject's commit-graph.

 * The error reporting machinery in the WinANSI compatibility layer has
   been simplified to pass the exact Windows error code and correctly
   format arguments for fatal errors.

 * The Debian 12 CI job has been updated to skip a half-auth clone test
   that occasionally fails due to a bug in the packaged curl version
   handling early HTTP/2 responses.

 * The CI script has been updated to check for one-indexed slice numbers
   when deciding to run unit tests on Windows, mirroring the behaviour in
   the modern GitHub and GitLab workflows.

 * The Windows GitLab CI job has been updated to provision and use the
   GCC-targeting Rust toolchain for MinGW builds, fixing job failures
   caused by incomplete Rust setup and missing linker support.

 * The external merge driver in 'git merge' now uses the tempfile API
   to create its temporary files.  This ensures that these temporaries
   are reliably cleaned up even when the merge driver or its parent Git
   process is terminated abruptly.

 * The performance test for `git fetch` pack-dir rescans has been
   updated to use the `--no-deref` option when cleaning up
   remote-tracking branches.  This prevents `git update-ref` from
   failing with a multiple updates error when both a symref and its
   target are deleted in the same transaction.

 * The build configurations for Meson have been optimized to avoid
   recompiling HTTP sources multiple times and to utilize precompiled
   headers for test-helpers and unit tests, reducing clean build times.
   Additionally, the shell completion tests and GitLab CI MSVC runner
   jobs have been fixed.

 * The handling of index conflicts in 'git stash apply --index' has
   been optimized.  Instead of relying on expensive external
   subprocesses using 'git diff-tree' and 'git apply', the index is now
   merged in-core using the merge-ort machinery, which fixes a
   concurrent lock file issue with autostash.

 * The parse-options API has been updated to support grouping
   subcommands, and the 'git refs' command has been updated to use this
   new feature to categorize its subcommands in its help output.

 * Fix the definition of the "--all" option to use a symbolic constant
   in the options[] array passed to the parse_options API.

 * A lazy prereq script was quoted incorrectly, allowing variables to
   be dereferenced at the wrong moment and breaking curl version
   detection.

 * The requirement for a 'SYNOPSIS' section in section 7 manual pages
   has been relaxed by updating the linter script, and dummy
   'SYNOPSIS' sections from existing section 7 documentation have been
   removed to improve the rendered output.

 * A test script (t0450) has been updated to use the test_path_is_file
   and test_path_is_missing helper functions, providing better
   diagnostic output on failure.

 * The routine that rewrites the packed-refs file has been optimized to
   directly pass unmodified reference records verbatim to the output
   via fwrite(3p), instead of redundantly re-formatting them with
   fprintf(3p).

 * The fetch.writeCommitGraph behavior has been optimized to
   incrementally update the commit graph using only the newly fetched
   commits as seeds.  This avoids a full reachability scan of all
   references and drastically reduces the post-fetch commit-graph
   update time for repositories with many references.

 * The odb_source API has been refactored to make alternates an
   implementation detail of the files backend instead of managing them
   at the core object database layer.

 * The test for verifying a signed tag with a missing key has been
   updated to point GNUPGHOME to an unused directory rather than
   deleting the active gpghome directory, working around a flaky rm
   failure caused by the background gpg-agent observed on Alpine.

 * CI on GitHub Actions gets a better annotation experience.  Leak test
   scripts are stopped at their first failure with --immediate to
   prevent flooding the log, and failures are correctly annotated with
   their file and line number.

 * The repository initialization sequence has been refactored to treat
   the repository object passed to create_repository() purely as an
   out-parameter.

 * The object database "files" backend has been optimized to check
   packfiles across all alternate object directories before falling
   back to checking loose objects, significantly reducing the number of
   'stat(3p)' system calls.  Additional refactoring drops the generic
   'local' flag from the object database source interface in favor of
   backend-specific fields, and simplifies the retry loop for missing
   objects.

 * The lazy prerequisite set-up script can be fed as a here-doc, just
   like test_expect_{success,failure} scripts these days.

 * The 'git bundle create' command has been updated to initialize the
   revs_copy structure at declaration. This prevents a potential crash
   caused by reading uninitialized stack memory during cleanup when an
   unrecognized argument is provided.

 * The macOS CI jobs have been updated to use a mixture of 'macos-15' and
   'macos-latest' images, as the 'macos-14' hosted runner image is being
   deprecated by GitHub.

 * The test in 't5301' has been modernized to use the
   'test_path_is_file' helper instead of the raw 'test -f' command.

 * The Makefile has been updated to explicitly pass '--target-dir
   target' to 'cargo' when building the 'gitcore' library, fixing a
   link error that occurs when the user has a custom target directory
   configured via 'CARGO_TARGET_DIR' or their Cargo configuration.

 * A test script ('t2104') has been updated to avoid piping the output of
   a 'git' command into another command, which would hide its exit code.

 * The creation of '.keep' lockfiles during object database
   transactions has been deferred to commit time, explicitly managing
   the lockfiles within the files backend rather than relying on
   'git-index-pack', to prevent race conditions that could lead to
   concurrent lockfiles being erroneously deleted.

 * The connectivity check in 'git fetch' and 'git receive-pack' has
   been optimized with an alternative incremental mode, available via
   'transfer.connectivityCheck=incremental'.  Instead of walking the
   full object closure of the boundary commits, it compares the trees
   of incoming commits against their trusted parent trees, skipping
   unchanged subtrees.

 * The verbose "Checking connectivity" message in 'git fsck' has been
   updated to use the pluralizing translation macro.

 * The messages 'git checkout' prints to describe orphaned commits and
   multiple references have been updated to use the Q_() macro, allowing
   translators to use the correct plural forms for numbers greater than
   one.

 * The 'rerere' subsystem has been libified to remove its dependency on
   the global 'the_repository' state and global tracking variables,
   allowing it to operate correctly in multi-repository contexts.

 * The test script 't0081-find-pack.sh' has been updated to use the
   'test_path_is_file' helper instead of the raw 'test -f' command.

 * The documentation on contributing has been updated to emphasize the
   importance of discussing review feedback before sending the next
   iteration, and the section on sending an updated version has been
   moved to appear after the discussion of the review process.

 * The global state 'the_repository' in 'diffcore-rename.c' has been
   removed by utilizing the repository pointer available within the
   'diff_options' context structure.

 * The 'unit-test' runner has been taught to safely ignore the
   '--long-tests' ('-l') option, preventing it from failing when the
   same compatibility arguments are passed to both unit and
   integration tests.  The list of ignored arguments has also been
   sorted.

 * The unused 'USE_THE_REPOSITORY_VARIABLE' macro has been removed from
   'diffcore-break.c'.

 * The coding guidelines have been updated to officially allow the use
   of C99 compound literals, as the test balloon has been flying
   without issues since late 2024.

 * A test script 't7104' has been modernized to use 'test_path_is_file'
   instead of 'test -f'.

 * The 'git status' command has been optimized to acquire the index
   lock only when writing the updated index, rather than holding it
   during the entire working tree traversal, avoiding lock
   contention. Index validation has also been improved to use stat
   data to detect concurrent modifications when 'index.skipHash' is
   enabled.

 * The 'bundle-uri' subsystem has been updated to stop using the global
   'the_repository' variable by passing down the repository context to
   helper functions, allowing the removal of the
   'USE_THE_REPOSITORY_VARIABLE' macro.

 * The tag backfilling negotiation in 'git fetch' has been updated to
   explicitly include the in-flight fetched tips as 'haves', preventing
   the server from resending objects when batched reference updates are
   used.

 * The GitLab CI configuration has been updated to disable shallow clones
   for the 'check-whitespace' and 'check-style' jobs by setting
   'GIT_DEPTH' to 0, preventing them from failing on large merge requests
   that exceed the default shallow clone depth.

 * The 'git multi-pack-index write' command has been updated to silently
   return success when there are no object entries to index. This avoids
   writing empty 'multi-pack-index' layers, which previously caused
   subsequent incremental midx writes using the '--bitmap' option to fail
   when attempting to load the missing reverse index.

 * Use of "test -e" and "! test -e" in t5402 has been updated
   to use test_path_exists and test_path_is_missing.

 * The prune_packed_objects() API and its callbacks have been updated to
   take a 'struct repository' pointer instead of relying on the global
   'the_repository' variable, moving the subsystem closer to being fully
   libified.

 * The 't1467-refs-rename.sh' test script has been updated to use the
   'test_must_fail' helper instead of the '!' operator when checking for
   expected command failures, ensuring that crashes are not silently
   ignored.

 * Various cleanups in the 'commit-graph' builtin command, removing
   global state and updating to not rely on the implicit
   'the_repository' variable, in preparation for making the
   commit-graph subsystem pluggable.

 * Various functions and data structures that no longer need to be
   globally visible, such as those exposed for the now-removed
   'recursive' merge strategy, have been made file-scope static or
   removed entirely to shrink the public API surface.

 * The 'range-diff' command has been updated to use the repository
   context pointer from 'diff_options' instead of relying on the global
   'the_repository' and 'the_hash_algo' variables, as part of the
   libification effort.

 * The test environment setup in the CI scripts has been consolidated and
   deduplicated to remove redundancies and simplify test flag management.

 * The process of parsing command-line options in commands that perform
   an early scan over their arguments has been unified using a new
   early-scan sub-API. The 'git fast-import' command has been converted
   to use this API, safely parsing and skipping known options taking
   separate values to prevent logic bugs.

 * The temporary object directory migration logic, used for batch
   fsyncing, has been updated to correctly merge the loose object index
   file ('loose-object-idx') when migrating to the primary object
   directory, fixing a migration failure when a compatibility hash is
   enabled.

 * The connectivity check algorithm has been updated to ignore
   replacement objects, aligning its behavior with operations like 'fsck'
   and 'pack-objects' that also require the original underlying objects
   to be present.

 * The 'struct repo_config_values' structure has been documented to
   explicitly discourage adding new members to it, pending a wider
   cleanup of repository configuration and settings.

 * The index loading and refreshing logic in 'git stash create' and 'git
   stash push' has been optimized by eliminating redundant change
   detection checks and preload_index() calls, saving several lstat()
   calls per changed path.

 * The 'path-walk' traversal has been corrected to allow revisiting paths
   from tagged trees by removing processed paths from the queue
   suppression set, ensuring objects introduced by tagged trees at
   previously visited paths are no longer skipped.

 * The git annotate command has been simplified to pass its arguments
   down to git blame unchanged, as the redundant string array
   manipulation was causing an issue with --git-completion-helper.

 * The 'SubmittingPatches' document has been updated to discourage the
   anti-pattern of adding a failing test in one commit and fixing it in
   a subsequent one, advising contributors to combine the test and fix
   into a single commit for easier review.

 * The object database alternate iteration code has been updated to avoid
   listing the repository's own refs as alternate refs.  This fixes a
   significant performance issue where hidden refs were being loaded
   unnecessarily during the connectivity check in 'git-receive-pack(1)'.

 * Various refactoring patches around the commit-graph writing code have
   been applied to modernize interfaces and consolidate parameters into a
   single options structure, in preparation for pluggable commit-graph
   backends.

 * CodingGuidelines has been updated to state that Perl 5.26.0 is
   required these days, which has been the case since late 2024.

 * The 'NO_PARSEOPT' macro has been removed from a few commands that have
   migrated to use the parse_options() API, so that they will be included
   in the output of 'git --list-cmds=parseopt' for shell completion, and
   'git fast-import' has been updated to handle shell completion requests
   without blocking on standard input.

 * The handling of reference and object storage formats has been enhanced
   to properly support formats carrying payloads. Leading directories are
   now created automatically when initializing storage backends on disk,
   and the testing framework has been updated to allow running tests with
   a non-default object storage format.

 * The 'unpack-objects' tool has been fixed to use 'size_t' instead of
   'unsigned long' when streaming large blobs, preventing size
   truncation on Windows.  The setup for 't5608' has also been updated
   to correctly synthesize packs larger than 2GB, with new assertions
   added to ensure the packs are indeed that large.

 * The low level functions in the unpack-trees API have been updated to
   rely on the repository instance pointed at by the 'struct
   index_state' and 'struct unpack_trees_options' variables instead of
   implicitly depending on the global 'the_repository'.

 * The test for worktree removal in 't/t2403-worktree-move.sh' has been
   modernized to use the 'test_path_is_dir' helper instead of the raw
   'test -d' shell command.

 * The 'merge.c' code has been updated to eliminate its reliance on the
   global 'the_repository' and 'the_hash_algo' variables by passing down
   the repository context already available to its entry points.

 * The merge-blobs subsystem has been updated to remove its reliance on
   the global the_repository variable by threading the repository
   context available from the index_state down to its helper functions.

 * A test script has been modernized to use 'test_path_is_file' and
   'test_path_is_missing' helpers.

 * The technical documentation for the parse-options API has been
   updated to include descriptions for various missing flags and
   macros.

 * The client-side refspec matching during 'git push' has been
   optimized by replacing linear traversals with string map lookups,
   speeding up pushes with lots of delete refspecs against a server
   with many advertised refs.

 * The index writer has been taught to check the untracked cache
   against the filesystem when an FSMonitor trivial response is
   received, preventing commands like 'git add' from saving a new token
   while leaving stale untracked cache entries intact.

 * The test helper used for generating large files with repeated bytes
   has been updated to avoid slow 'tr' performance on macOS. A new
   'test-tool genbytes' now generates repeated bytes natively, replacing
   the 'genzeros | tr' pipeline in several tests.

 * The GitLab CI and testing frameworks have been optimized to reduce
   execution time, bypassing some intermediate artifact extraction and
   redundant processes, and utilizing reftables to speed up tests
   dealing with a large number of references.

 * The test for 'git worktree prune' in 't2401' has been updated to
   avoid using 'sed' string substitution to mutate worktree paths,
   fixing a failure when the trash directory path itself contains the
   substring 'w2'.

 * The layout of 'struct commit' has been rearranged to eliminate padding
   bytes, reducing its memory footprint by 8 bytes per allocated commit
   on 64-bit platforms.

 * The unused declaration of peel_iterated_oid() and its associated
   comment have been removed from the 'refs.h' header, as the function
   itself was dropped in an earlier commit.

 * Various tests have been updated to use 'test_must_fail' instead of
   the '!' operator for git commands. This ensures that crashes are
   correctly reported as test failures rather than being treated as
   expected command failures.

 * The code in 'http-backend.c' used to make a preliminary pass to
   count the number of packs in the repository to optimize the size of
   a buffer allocation, which has been removed as the size computation
   undercounted for SHA-256 repositories and the buffer grows itself
   just fine.

 * The missing-tree test in 't0410' has been cleaned up to avoid
   dropped exit codes and hardcoded assumptions about the length of
   object names.

 * The unique_tracking_name() function in checkout.c was the only
   function that still assumed it worked on 'the_repository'; the function
   and its dependencies have been updated to take an instance of 'struct
   repository' to work on an arbitrary repository.

 * The default fetch negotiator has been updated to stop relying on the
   global 'the_repository' variable and instead use the repository
   context passed during its initialization.

 * The header-scanning loop in has_required_headers() of 'git imap-send'
   has been simplified to check for LF and CRLF empty lines uniformly
   before advancing to the next line, with no change in behaviour.

 * The '.convert' bitfield of 'struct archiver_args' has been removed and
   replaced with a local variable in write_archive_entry() and an
   'export_subst' parameter to object_file_to_archive(), clarifying how the
   'export-subst' attribute is passed.

 * The index refresh logic in ie_modified() has been updated to no longer
   trust a file size change on regular files as conclusive proof of
   modification, falling through to ce_modified_check_fs() so input
   filters and line-ending conversions are applied before reporting dirty
   paths.

 * Tree entry path lengths are now kept as 'size_t' instead of 'int'
   throughout tree-walk and its callers, preventing 32-bit wrapping on
   names of 2^31 bytes or more, widening 'fsck.largePathname' parsing to
   git_parse_size_t(), and documenting tree filename portability limits.

 * Various integer overflow and bounds-checking issues reported by
   Coverity have been addressed by guarding get_path_prefix(), adding
   read_in_full_or_error(), changing write_in_full() to return status,
   and preventing overflow in relative date parsing.

 * The CI dependency installation script 'ci/install-dependencies.sh' has
   been updated to download JGit from Google's copy of Maven Central first,
   falling back to 'repo1.maven.org' if the mirror download fails, to avoid
   HTTP 429 rate limits on GitHub Actions runners.


Fixes since v2.56
-----------------

 * Updates to Coccinelle semantic patches to correctly handle the
   'FREE_AND_NULL()' macro and avoid generating broken transformations
   for negated pointer checks.
   (merge 32814b69d0 jc/cocci-free-updates later to maint).

 * The files backend has been updated to avoid unconditionally locking
   the 'packed-refs' file when deleting root refs (which are never
   packed).
   (merge d8e4585822 ak/refs-files-root-ref-lock later to maint).

 * The server-side protocol v2 response order for 'wanted-refs' and
   'shallow-info' has been swapped to match the client's expectation,
   fixing a fetch failure when the server has 'uploadpack.allowRefInWant'
   enabled and the client performs a shallow fetch.
   (merge 191740edaa rr/upload-pack-swap-shallow-wanted-ref later to maint).

 * Assorted fixes for code paths that are not careful with boundary and
   error conditions.
   (merge c88341b7e1 js/coverity-fixes later to maint).

 * A bug in git diff --no-index that mishandled reverse (-R) output
   when conflicts existed between a file and a directory has been
   fixed.
   (merge 9a13b3742b hd/diff-no-index-reverse-fix later to maint).

 * 'git pull' has been taught to fail more gracefully instead of
   segfaulting when lookup_commit_reference() fails on unparseable
   objects.
   (merge 38bdda17dd jk/pull-null-merge-head later to maint).

 * The sequencer machinery (used by 'git rebase', 'git cherry-pick', and
   'git revert') has been updated to defer automatic maintenance tasks
   until the end of the operation, preventing nested 'git commit', 'git
   merge', and 'exec' commands from triggering GC operations that could
   contend for locks or delete open packs while the sequence is in
   progress.
   (merge eba1a1c5dd tb/rerere-lock-grace later to maint).

 * When 'core.fsyncMethod' is set to 'batch', the ODB transaction
   failed to properly flush large blob packfiles residing in the
   temporary directory before migrating the directory's contents to the
   main object store.  The execution sequence has been corrected by
   performing the packfile flush before the temporary directory
   migration, averting failure.
   (merge ef7faa6350 jt/object-file-batch-fsync-fix later to maint).

 * The default expiry periods for both reachable and unreachable reflog
   entries have been corrected from a past regression that swapped
   them.
   (merge 60cf500551 ps/reflog-expiry-fix later to maint).

 * The directory traversal logic has been updated to correctly evaluate
   pathspecs for ignored directories containing nested repositories,
   and has been fortified to gracefully handle null pathspecs during
   checkout operations.
   (merge ebc067f3cc rs/dir-skip-nested-repo-fix later to maint).

 * The command-line parsing of revision options has been updated to
   properly distinguish between malformed and unknown options, and to
   correctly report the name of unknown options after they have been
   moved during the option parsing process.
   (merge da2926c8f5 jk/parse-revision-opt-fixes later to maint).

 * The documentation for 'git-name-rev' has been updated to refer to
   object IDs instead of SHA-1, to more accurately reflect that the
   active hash algorithm is used.
   (merge b2ab8fccc3 jk/name-rev-update-hash-descriptions later to maint).

 * The HTTP transport has been updated to handle changes in recent curl
   versions that strip credentials from the effective URL, preventing
   unnecessary credential prompts during redirects.
   (merge 76524c2604 jk/http-curl-strip-creds later to maint).

 * The timestamp used for checking the reflog of a remote-tracking
   branch during 'git push --force-if-includes' was left uninitialized
   when the reflog was completely empty, which has been corrected.
   (merge c84ed3a0ab as/push-force-if-includes-no-reflog later to maint).

 * CI resource exhaustion during test runs on GitHub Actions has been
   mitigated by switching a comparison of a huge output to use a binary
   comparison, and by capping the parallel jobs on Linux to the number
   of available CPUs.
   (merge 4f956cf43a td/ci-large-test-resources later to maint).

 * The `t5520` test script has been updated to disable reflog expiration.
   This prevents test flakiness caused by the auto-maintenance
   reflog-expire task, which would otherwise immediately expire the
   test's reflogs due to them carrying hardcoded timestamps from 2005.
   (merge a68cca9953 tb/t5520-reflog-expire later to maint).

 * The internal representation of timezones in the reflog for the
   reftable format has been fixed to match the specification, which
   dictates an offset in minutes rather than the parsed "+HHMM" integer
   representation.
   (merge e14e2b6cf2 ps/reftable-reflog-timezone later to maint).

 * The internal diff and merge machinery has been updated to use
   standard size_t types rather than signed longs for buffer
   allocations and offsets, preventing subtle overflow issues on LLP64
   architectures, and plugging uninitialized memory leaks along error
   paths.
   (merge 5b0456361d jk/xdiff-size_t later to maint).

 * The documentation for 'git remote set-head' has been updated to
   clarify that it only modifies the local repository's remote-tracking
   symbolic reference, and does not alter the target remote
   repository's own 'HEAD'.
   (merge c5f8f60719 mg/doc-remote-set-head later to maint).

 * The commit map populated from the state branch in 'git
   filter-branch' has been corrected to parse the map using the
   original-to-rewritten order.
   (merge 4811dabed7 gm/filter-branch-state-map-fix later to maint).

 * The documentation for core.pager has been updated to provide
   examples of overriding the LESS environment variable for custom
   pagers by prefixing the pager command in the configuration.
   (merge c7860da7db tz/doc-override-less-env later to maint).

 * Closing a packfile did not evict the entries belonging to it from
   the delta base cache, which could lead to data corruption when a
   newly allocated packfile happened to reuse the same memory address.
   The cache eviction logic has been updated to remove these stale
   entries upon closing a pack.
   (merge 8d596ea8e7 ps/packfile-stale-delta-base-cache-fix later to maint).

 * A boundary check in 'git fsck' against the big file threshold has
   been corrected to prevent bogus corruption reports on packed objects
   whose sizes exactly match the threshold.
   (merge a9456705f1 ps/pack-check-bigfile-threshold later to maint).

 * The 'from' command in 'git fast-import' has been updated to
   correctly resolve references to newly created commits and tags by
   checking the internal object table, preventing a crash when the
   objects are not yet available in the object database.
   (merge c1cdd3151e mb/fast-import-reference-pending later to maint).

 * The branch decoration logic in the sequencer has been updated to use
   an allocated buffer for the HEAD reference name, preventing it from
   being clobbered when evaluating branches checked out in other
   worktrees.
   (merge 56e490a9b5 ak/sequencer-head-refdup later to maint).

 * Various CI jobs have been updated to use modern OS images, drop dead
   code, and remove redundant jobs. Support for Python 2 in CI has been
   removed, and the linux-TEST-vars job has been renamed to
   linux-feature-testbed.
   (merge 3fff230cf5 ps/ci-housekeeping-and-modernizations later to maint).


 * Instead of failing to record conflicts to be resolved immediately,
   wait while "rerere gc" is ongoing.
   (merge 5f6b6aa3ab tb/rerere-wait-for-merge-rr-lock later to maint).

 * The '--dry-run' option of 'git repack --drop-filtered' used to
   actually rebuild packs and delete redundant ones, which has been
   corrected to only list the candidates without making changes.
   (merge facedc705c ss/repack-drop-filtered-dry-run later to maint).

 * The internal write_index_as_tree() function has been updated to
   take the index lock gently. This allows it to skip the optional
   cache-tree write-back when the lock is held by another process,
   preventing commands like 'git rebase' from dying due to background
   tasks holding the lock.
   (merge 440b7035bb sw/cache-tree-ignore-locked-index later to maint).

 * The internal config file parser has been updated to treat the
   content read from a blob as a sequence of unsigned bytes, preventing
   bytes with the high bit set from being mistakenly interpreted as
   'EOF'.
   (merge 074aaaf4f0 of/config-buf-fgetc-unsigned later to maint).

 * The ZIP archive creation code has been updated to omit the 'UT'
   extended timestamp extra field when the commit time exceeds the
   32-bit positive signed integer limit, avoiding integer wraparound
   for dates past the year 2038.
   (merge 24e00cde86 rs/archive-zip-omit-out-of-range-mtime later to maint).

 * The loose refs cache in the files backend has been updated to avoid
   caching root refs (like 'HEAD'), preventing them from being omitted
   from subsequent iterators that explicitly request them when a
   previous iterator populated the cache without them.
   (merge 7f4e8cd956 ak/refs-files-root-refs-cache later to maint).

 * The --dry-run option of git reflog expire has been corrected to
   report "would prune" instead of "prune" when refs are named on the
   command line, bringing it in line with the behavior of the --all
   option.

 * A test in 't1450-fsck.sh' failed on older macOS when overwriting a
   read-only loose object, which has been corrected by using 'mv -f'.
   (merge 830758c33a tb/t1450-use-mv-f later to maint).

 * The CI workflow has been updated to pin GitHub Actions to their full
   commit IDs rather than version tags, which secures the CI
   environment against potential supply-chain attacks.
   (merge 10df2126aa tb/ci-pin-actions later to maint).

 * The CI scripts have been updated to fail the build immediately when
   optional dependencies like Perforce, Git-LFS, or JGit fail to
   install, instead of silently skipping their tests.
   (merge 266e43f1f7 hn/ci-fail-on-missing-deps later to maint).

 * The sequencer has been fixed to ensure that the 'REBASE_HEAD' and
   'AUTO_MERGE' refs are properly removed after a rebase finishes,
   even when the final pick stops for conflicts and is later resumed
   or skipped.

 * The post-fetch connectivity check in 'git fetch' has been corrected
   to avoid passing alternate refs as positive revisions during a
   deepening fetch, plugging a severe performance bug.
   (merge c741c37a4a iw/connected-deepen-fetch-no-alternate-refs later to maint).

 * The object database files backend has been updated to reload
   alternates when an object lookup fails on retry. This restores a lost
   capability to find objects moved to a newly added alternate during a
   concurrent repository rewrite, with caching and deduplication
   optimizations to avoid performance regressions.

 * The configuration parsing in the 'merge-ort' backend has been updated
   to accept valueless settings for 'diff.renames', 'merge.renames', and
   'merge.directoryRenames', which are now properly treated as true.
   (merge 95694f2cf1 tb/merge-ort-valueless-rename-config later to maint).

 * Tests in 't5702' that grep the output of 'env' to check for the
   'GIT_PROTOCOL' environment variable have been updated to explicitly
   echo the variable instead, making them resilient to quoting changes
   introduced in newer GNU coreutils.
   (merge a861abbd6d jk/test-env-quoting-fix later to maint).

 * The code in 'git pack-objects' used to truncate object sizes on
   platforms where 'long' is 32-bit but 'size_t' is larger (like 64-bit
   Windows) when handling large objects exceeding 4GiB, which has been
   corrected by using 'size_t' and 'off_t' appropriately.
   (merge 87c2c94614 ep/pack-objects-streamed-large-blobs later to maint).

 * The GitHub Actions CI jobs have been updated to fix breakages caused
   by the move to Ubuntu 26.04 runner images, including using 'apt-get'
   instead of 'apt' for stable CLI output, elevating permissions when
   replacing system binaries, and temporarily pinning the 'linux32' job
   to Ubuntu 24.04 to avoid seccomp-related networking failures.
   (merge 0efc4612a5 hn/ci-ubuntu-26.04-fixes later to maint).

 * The graph drawing logic has been updated to avoid indenting visual
   roots when there are columns to their right, which prevents rendering
   artifacts.
   (merge c967b353c0 cd/shift-root-in-graph-fix later to maint).

 * Various corner cases in the cruft-less MIDX feature have been fixed
   to ensure reachability closure when writing reachability bitmaps,
   such as properly retaining cruft packs after incremental repacks or
   when kept packs are present.
   (merge 407e999528 tb/repack-cruft-less-midx-corner-cases later to maint).

 * Error handling in the object file writing paths has been polished to
   properly surface failures when 'index-pack' exits abnormally, and to
   issue a warning rather than failing silently when the cleanup of
   temporary lockfiles fails.

 * The Cirrus CI configuration file has been deleted, as the service
   was shut down and the configuration is no longer functional.

 * The abbreviation of commit IDs in submodule diff headers has been
   corrected to use the submodule's object database instead of the
   superproject's, avoiding potential ambiguity.
   (merge 96909c142c sp/submodule-abbrev-fix later to maint).

 * The configuration parser for 'sideband.allowControlCharacters' has
   been updated to correctly advance past unrecognized values,
   preventing an infinite loop when an unknown control character
   keyword is encountered.

 * A regression where 'git grep --recurse-submodules' failed to read
   nested trees in a submodule has been fixed by passing the correct
   repository context pointer instead of relying on the global
   'the_repository' variable. Additional latent bugs where grep_cache()
   and grep_objects() incorrectly referenced the global state have also
   been corrected.
   (merge 8fa399d6f2 ps/grep-recurse-submodules-fix later to maint).

 * The 'git imap-send' command has been updated to accept message
   headers in any order and to match header names case-insensitively,
   allowing it to properly process messages saved by 'git send-email'.
   A memory leak in the IMAP tunnel initialization has also been
   plugged.
   (merge adb109c851 hn/imap-send-header-fix later to maint).

 * Various commands have been updated to check for missing configuration
   values (where a config key is provided without an '=' sign) to prevent
   NULL pointer dereferences in config callbacks.
   (merge 7d792a2562 tb/config-null-values later to maint).

 * The loose object cache has been updated to track newly written loose
   objects to prevent stale cache entries from causing existence checks
   to fail, which previously caused issues when lazy-fetching missing
   objects during a partial clone.
   (merge 6fc023ccfb ps/odb-loose-stale-cache later to maint).

 * The command-line parser for 'git for-each-ref' has been updated to
   assign the default format string after parsing options instead of
   before, preventing a segmentation fault when the '--no-format'
   option clears the format.
   (merge 4011cc6242 aa/for-each-ref-no-format-fix later to maint).

 * When a ref points to a missing object, 'git for-each-ref' could
   abort with a double free if a previous iteration had successfully
   parsed an object.  This has been corrected by resetting the buffer
   pointer to NULL at the start of each iteration.
   (merge b20f82b0fb mb/ref-filter-missing-object-double-free later to maint).

 * The performance of 'git log --follow' was severely degraded by a
   recent enhancement to follow renames across non-linear history.
   The expensive per-parent rename detection has been made opt-in,
   enabled via '--follow=merges' or 'log.follow=merges'.
   (merge 1f8ddba9df mv/log-follow-merge-opt-in later to maint).

 * The object graph traversal in 'git repo structure' unnecessarily
   parsed blobs and tags, and cached fully parsed tree objects in
   memory.  The object counting logic has been optimized to only parse
   needed objects and read raw tree buffers for entry counting,
   drastically reducing its memory footprint and runtime.
   (merge f5959787cb ps/repo-count-objects-speedup later to maint).

 * get_uname_info() assumed any non-zero return from uname(2) was an
   error, which has been corrected to diagnose only negative returns
   as errors.
   (merge eb02a1f84a jk/uname-errors-are-negative later to maint).

 * Two variable redirection targets in 't1017' have been double-quoted
   and formatted without a space after '>' to follow the coding
   guidelines and fix failures under non-POSIX shells caused by the
   whitespace in the trash directory path.
   (merge 7d78739eee jk/t1017-quote-redirection-target later to maint).

 * 'git ls-tree --format' has been updated to honor '-z' and emit the
   '%(path)' placeholder verbatim instead of C-quoting it, matching
   'git ls-files --format' and the documented behavior.
   (merge 70da19118c nc/ls-tree-format-z later to maint).

 * Teach the t1501 test script that object names for EMPTY_BLOB and
   EMPTY_TREE are already available from the test framework and it should
   not have to define its own.
   (merge f8fde77c97 rs/t1501-use-lib-supplied-empty-object-names later to maint).

 * When running under '-W', 'git cvsexportcommit' has been updated to chomp
   the saved HEAD target and invoke 'git' using list-form system() calls
   instead of shell command strings, preventing shell metacharacters in
   branch names from executing when restoring HEAD.
   (merge 7961b84693 dm/cvsexportcommit-avoid-shell later to maint).

 * The stat() check for '--add-file' in 'git archive' has been deferred
   until after option parsing so '--no-add-file' can cancel earlier
   entries, '--add-file' with '--remote' fails before probing the server,
   and '--add-virtual-file' works remotely; zip prefix stripping is fixed.
   (merge 181270b488 dm/archive-add-file-fixes later to maint).

 * A counted variant display_mode_esc_sequence_len_counted() has been
   added, utf8_strnwidth() has been fixed to respect string boundaries
   when skipping ANSI escape sequences and decoding UTF-8 characters, its
   doc comment has been corrected, and unit tests have been added.
   (merge 26fbc2e806 dg/utf8-strnwidth-bounds later to maint).

 * Left-skewed octopus merges in 'git log --graph' have been fixed so that
   graph_insert_into_new_columns() no longer fuses a merge parent with the
   column to its left, preventing lost edges in 3-parent merges and
   out-of-bounds reads in graph_draw_octopus_merge() for 4+ parents.
   (merge 7de7f6164c dm/graph-left-skewed-merge later to maint).

 * 'git submodule update --jobs=' (and 'git clone --recurse-submodules
   --jobs=') have been updated to map 0 to online_cpus() and reject
   negative values instead of hitting BUG() or failing allocation, matching
   'submodule.fetchJobs' semantics.
   (merge 5d6ad3960b aa/submodule-update-jobs later to maint).

 * The hash algorithm detection logic in repository_format_configure()
   has been restructured to correctly apply the default hash for new
   repositories, preventing re-initialization from inadvertently
   modifying the hash format of existing repositories.

 * cache_tree_update() has been updated to avoid starting an ODB
   transaction when invoked with 'WRITE_TREE_REPAIR', preventing
   unnecessary temporary object directory creation that could hit
   Windows path-length limits during repair-only checkouts.

 * Tests marked with the 'EXPENSIVE' prerequisite have been serialized
   across parallel test scripts via a shared lock file in
   'TEST_RESULTS_DIR', preventing concurrent multi-gigabyte test runs
   from exhausting memory on CI runners.
   (merge d6aae19ed7 ks/serialize-expensive-tests later to maint).

 * reftable_writer_close() has been updated to write the table footer
   before invoking the flush callback, so that syncing a new or compacted
   table covers its footer as well.

 * Other code cleanup, docfix, build fix, etc.
   (merge e638de60bc kz/doc-add-rm-typofix later to maint).
   (merge 778c73948a kz/doc-user-manual-typo later to maint).
   (merge 42017ff979 kh/doc-trailers-cmd-examples later to maint).
   (merge 49e646f1c9 dk/fix-shattered-io-link later to maint).
   (merge 154a141f20 hk/config-log-typofix later to maint).
   (merge 9f825c8f84 cu/doc-api-parse-options later to maint).

----------------------------------------------------------------

Changes since v2.56.0 are as follows:

Abhishek Agarwal (2):
      for-each-ref: avoid segfault on --no-format
      submodule--helper: check 'update --jobs' like submodule.fetchJobs

Adrian Ratiu (1):
      ls-remote: add --show-object-format

Aindriú Mac Giolla Eoin (1):
      l10n: ga.po: update for Git 2.98

Aleksei Sviridkin (1):
      push: fix --force-if-includes when remote-tracking ref has no reflog

Alessio Attilio (3):
      tree-walk: preserve large entry path lengths
      tree-diff: keep saved base length as size_t in emit_path()
      grep: keep tree name length as size_t

Alexander Shopov (3):
      gitk i18n: Update Bulgarian translation (329t)
      git-gui i18n: Update Bulgarian translation (562t)
      l10n: bg.po: Updated Bulgarian translation (6557t)

Aman Ganapathy (1):
      reftable/writer: fsync table after writing its footer

Anders Kaseorg (1):
      t2401: fix misfiring substitution when path contains w2

Andrew Pleeter (4):
      var: represent multi-valued variables with a string_list
      var: add "-z" output mode
      var: accept more than one variable
      var: add broken-out identity variables

Andy Koppe (8):
      sequencer: don't clobber HEAD ref name in worktree lookup
      Makefile: pin cargo --target-dir to ./target
      refs/files: keep root refs out of loose ref cache
      doc: glossary: add root ref and clarify pseudorefs
      doc: glossary: update per-worktree refs
      doc: stop calling root refs pseudorefs
      refs: stop calling root refs pseudorefs
      t: stop calling root refs pseudorefs

Aniket Gupta (1):
      fsck: use Q_() for the verbose connectivity message

Ariel Keselman (1):
      refs/files: avoid packed-refs lock for root ref deletion

Arkadii Yakovets (1):
      l10n: uk: add 2.98 translation

Bagas Sanjaya (1):
      l10n: po-id for 2.98

Beat Bolli (4):
      unicode: update the width tables to Unicode 18
      imap-send: use the OpenSSL API to access the subject alternative names
      imap-send: use the OpenSSL API to access the subject common name
      imap-send: move common code into function host_matches()

Brigham Campbell (1):
      git-contacts: allow inputting patch via stdin

Caspar Duregger (1):
      graph: do not indent visual roots with columns to their right

Christian Couder (9):
      promisor-remote: factor out lazy_fetch_objects()
      setup: extract path_allowlist_apply()
      upload-pack: read uploadpack.lazyFetchTrusted
      promisor-remote: prevent infinite recursion when lazy fetching
      builtin/upload-pack: don't disable lazy fetching on trusted repo
      parse-options: add parse_options_takes_argument()
      parse-options: extract lookup_long_opt() from parse_long_opt()
      parse-options: add early_scan_options()
      fast-import: use early_scan_options() for --allow-unsafe-features

Christian Noé Ramos López (1):
      doc: gpg: say which date SSH key lifetimes are checked against

Christian Sagstetter (1):
      ls-files: clarify what --error-unmatch matches

Colin Hinton (1):
      fetch.c: defer fetch.followRemoteHEAD validation

Colin Stagner (1):
      ci: ubuntu: use GNU coreutils for dirname

Coline Vitto (4):
      git-gui: update Japanese translation
      gitk: update Japanese translation
      l10n: add Japanese language support to TEAMS file
      l10n: add Japanese translation

Collin Funk (4):
      global: constify some pointers that are not written to
      gpg-interface: remove an unnecessary NULL initialization
      bloom: remove a misleading const qualifier
      dir: avoid -Wdiscarded-qualifiers in remove_path()

Curtis Allen Smith (1):
      read-cache: do not trust a size change when conversion is active

Cynthia Uche (2):
      t2104: avoid suppressing git's exit code
      api-parse-options.adoc: restore a dropped word

D. Ben Knoble (13):
      meson: expose knob for xmlto relative links in manuals
      environment: align repo_config_values_init with struct declaration
      core: convert build-time USE_NSEC into runtime core.useNanosec
      builtin/stash: remove unused header
      stash: prepare merge options earlier
      t3903: test failed "stash apply --index"
      builtin/stash: merge index in-core
      doc: fix shattered.io link
      completion: simplify stash subcommand completion
      Completion: extract common stash listing code
      completion: fix Zsh handling of stash names
      doc: drop usage mentions of "git stash save"
      completion: drop "stash save" completion altogether

Daniel Pereira (3):
      l10n: pt_BR: glossary and quality fixes
      l10n: pt_BR: update for new messages
      l10n: pt_BR: update translation for Git 2.98

Derrick Stolee (1):
      path-walk: allow revisiting paths from tagged trees

Dirk Gouders (4):
      doc/gitcli: minor fixes
      utf8: fix comment for utf8_strnwidth()
      utf8: respect string boundaries after skipping ANSI escape sequences
      utf8: use bound for utf8_width() calls in utf8_strnwidth()

Dominik Maier (4):
      cvsexportcommit: avoid shell in -W git calls
      archive-zip: fix prefix stripping for extra and virtual files
      archive: defer --add-file stat() until after option parsing
      graph: do not fuse merge parents with the column to their left

Dorine Tipo (2):
      t0410: use rev-parse to get the subtree OID
      t0410: keep git's exit code in test_grep calls

Elia Pinto (4):
      pack-objects: use size_t for streamed large blobs
      pack-objects: use size_t for streamed large blobs
      tree-walk: use size_t for the size of tree buffers
      tree: use size_t for the size of parsed trees

Elijah Newren (8):
      read-cache: reject cache entries with over-long names
      RelNotes: remove duplicate entries from the 2.98 release notes
      RelNotes: fix tense in the 2.98 release notes
      RelNotes: add missing articles to the 2.98 release notes
      RelNotes: fix a test helper name in the 2.98 release notes
      RelNotes: fix number agreement in the 2.98 release notes
      RelNotes: add missing full stops in the 2.98 release notes
      RelNotes: miscellaneous wording improvements in the 2.98 release notes

Emir SARI (1):
      l10n: tr: Update Turkish translations

Fien Dora (1):
      t1402: test --no-allow-onelevel option precedence

Grant Moyer (1):
      filter-branch: fix commit map init from state branch

Haokai Ding (1):
      diff --no-index: fix -R with file/directory conflicts

Harald Nordgren (25):
      history: extract helper for a commit's parent tree
      history: give commit_tree_ext a message template
      sequencer: share the squash message marker helpers and flags
      history: add skeleton for squash subcommand
      history: validate squash revision ranges
      history: protect branches when squashing a range
      history: create squashed commits without editing
      history: support editing squashed commit messages
      object-name: accept @{p} as short for @{push}
      ci: annotate leaks and stop a leak-sanitizer script at its first failure
      ci: point test failures and fixed known breakages at their file and line
      t7004: check a missing key without deleting gpghome
      ci: drop quarantine removal for macos perforce binaries
      ci: fail the build if perforce, git-lfs, or JGit fail to install
      imap-send: wait for the tunnel command to finish
      imap-send: accept messages with Subject before Date
      imap-send: check git send-email copies like other messages
      imap-send: match header names case insensitively
      remote: move "simple" @{push} resolution into a helper
      remote: resolve "simple" @{push} when pushing to another remote
      ci: use apt-get in the linux32 job
      install-dependencies: work around a permission problem
      ci: pin linux32 to ubuntu-24.04 to restore networking
      imap-send: make the header loop easier to read
      config: make the suggested "set" command safe to paste

Hardik Kumar (3):
      t/t1467: use test_must_fail in place of NOT operator
      doc: config/log: fix typo in git config docs
      t: use test_must_fail instead of NOT operator

Hussain Sitamouwala (1):
      doc: describe promisor remote fetch order

Igor Giamoniano (1):
      l10n: pt_BR: translate remaining 'shallow' terms

Igor Wiedler (2):
      connected: negate alternate refs in deepening fetches too
      odb: ignore refs of shallow and grafted alternates

Ilia K (1):
      fsmonitor: check the untracked cache after a trivial response

Isabella Caselli (3):
      var: add GIT_HOSTNAME
      t6500: get hostname from "git var"
      config: learn the "hostname:" includeIf condition

Jakub Kulik (2):
      t1017: add missing quotes
      version: accept positive uname(2) return values

Jean-Noël Avila (1):
      l10n: fr: update translation for v2.98

Jeff King (45):
      revision: avoid reporting known options as unknown on error
      revision: handle argv movement in parse_revision_opt()
      http: handle curl stripping creds from effective url
      merge-ll: catch close() errors when writing external tempfiles
      merge-ll: use tempfile API for external driver files
      xdiff: clean up read_mmfile() allocations on error
      xdiff: replace mmbuffer_t with mmfile_t
      xdiff: use size_t for buffer sizes
      xdiff: NUL-terminate buffers read by read_mmfile()
      merge-ll: use read_mmfile() to read external merge results
      merge-ll: handle external driver status before reading result
      merge-ll: report an error when reading external merge results fails
      t5551: fix quoting in curl version bug prereq
      test-lib: allow lazy prerequisite snippets as here-docs
      revision: make handle_dotdot() interface less confusing
      convert: add const to fix strchr() warnings
      http: add const to fix strchr() warnings
      transport-helper: drop const to fix strchr() warnings
      pager: explicitly cast away strchr() constness
      run-command: explicitly cast away constness when assigning to void
      pseudo-merge: fix disk reads from find_pseudo_merge()
      rev-parse: simplify dotdot parsing
      skip_prefix(): check const match between in and out params
      revision: avoid writing to const string for parent marks
      pkt-line: make packet_reader.line non-const
      rev-parse: avoid writing to const string for parent marks
      range-diff: drop const to fix strstr() warnings
      config: store allocated string in non-const pointer
      http: drop const to fix strstr() warning
      ref-filter: factor out refname component counting
      refs/files-backend: drop const to fix strchr() warning
      ref-filter: simplify lstrip_ref_components() memory handling
      git-compat-util: fix CONST_OUTPARAM typo and indentation
      ref-filter: simplify rstrip_ref_components() memory handling
      ref-filter: avoid strrchr() in rstrip_ref_components()
      ref-filter: clarify lstrip/rstrip component counting
      find_last_dir_sep(): convert inline function to macro
      ci: bump debian-11 job to debian-12
      test-lib: allow lazy prerequisite snippets as here-docs
      t5551: handle trailing slashes in expected cookies output
      t5563: add missing end-of-line in HTTP header
      revert: initialize const value
      curl: add support for curl_global_trace() components
      http: handle curl stripping creds from effective url
      t5702: be more resilient to env quoting

Jiang Xin (11):
      ci: isolate l10n concurrency by pull request
      ci: report each l10n check attempt
      ci: pass l10n inputs to the shell safely
      ci: isolate l10n PR comment permissions
      ci: skip l10n checks for deleted refs
      ci: set timeouts for l10n checks and PR comments
      ci: post l10n reports with GitHub CLI
      ci: install git-po-helper from release assets
      ci: speed up gettext setup for l10n checks
      l10n: explain path-scoped gettext clean filters
      ci: retest PRs with the l10n-retest label

Jiri Kuncar (1):
      pull: avoid segfault when commit lookup fails

Johannes Schindelin (38):
      wrapper: guard writev_in_full() against signed overflow
      gpg-interface: make signature-prefix matching length-aware
      midx: validate incremental MIDX pack IDs
      rerere: do not record failed conflict resolution data
      t/unit-tests: check reftable iterator initialization
      oss-fuzz: handle reftable iterator initialization failures
      test-read-midx: check midx_fill_entry() result
      ci(gitlab,windows): provision GNU Rust for SDK-based MinGW builds
      ci(gitlab,windows): preserve exclusions during dependency setup
      ci(gitlab,windows): fix Rust setup for GitLab's MinGW build
      ci(gitlab,windows): provide GNU Rust's host-linker support
      ci: work around Debian 12's HTTP/2 authentication failures
      ci(dockerized): raise the PID limit for private repositories
      ci: work around Debian 12's HTTP/2 authentication failures
      ci(vs-build): adapt to Visual Studio 2026 default on windows-latest
      mingw: drop the -D_USE_32BIT_TIME_T option
      mingw: stop using nedmalloc
      mingw: only use -Wl,--large-address-aware for 32-bit builds
      t5564: use a short path for the SOCKS proxy socket
      checkout: use size_t and st_add() for cache entry length in update_some()
      read-cache: use size_t and st_add() for cache entry size in read_one_entry_opt()
      cmake: stop trying to build the reftable and xdiff libraries
      t1600-index: add expensive tests for over-long tree paths
      ci(vs-build) make the VS-built git.exe adjust MSYSTEM/PATH
      Git 2.50.2
      Git 2.51.3
      Git 2.52.1
      Git 2.53.1
      Git 2.54.1
      Git 2.55.1
      Git 2.56.1
      cache-tree: do not start an ODB transaction for repair-only updates
      archive-tar: guard get_path_prefix against zero-length input
      http: use `size_t` for byte position in fwrite_sha1_file
      wrapper: avoid byte-count overflow in write_in_full()
      wrapper: add read_in_full_or_error()
      date: avoid overflow in approxidate relative-time multiplication
      ci: download JGit from Google's copy of Maven Central first

Johannes Sixt (1):
      gitk: include Afrikaans language in meson.build

Jon Simons (14):
      p5551: fix repeated runs with update-ref --no-deref
      SubmittingPatches: avoid add-failing-test-then-fix anti-pattern
      remote: validate --force-with-lease <refname> argument
      t/perf: add explicit delete refspec matching test
      refs: stop using mkpath() in refname_match()
      remote: use strmap for check_push_refs()
      send-pack: plug leak upon match_push_refs failure
      t5408, t5410: test duplicate updates without relying on the client
      t5408: check refspec order with distinct destinations
      remote: reject duplicate destinations on an empty remote
      remote: use strmap for match_explicit_refs()
      t/perf: measure --force-with-lease in p5516
      remote: restructure apply_push_cas() loops
      remote: use strmap for apply_push_cas()

Jordi Mas (1):
      l10n: Update Catalan translation

Julia Evans (16):
      doc: add more AsciiDoc cross-references
      doc: don't require a SYNOPSIS in section 7
      status: suggest `git merge --continue`, not `git commit`
      doc: use `man git` to teach users how to navigate the docs
      doc: add new gitmergeconflicts man page
      doc: git-merge: link to new merge conflicts guide
      doc: git-rebase: link to new merge conflicts guide
      doc: git-revert: link to new merge conflicts guide
      doc: git-cherry-pick: link to new merge conflicts guide
      doc: git-pull: link to new merge conflicts guide
      doc: remove gittutorial-2
      doc: remove references to gittutorial-2
      doc: remove gittutorial
      doc: add new Git tutorial for beginners
      doc: git-diff: rewrite EXAMPLES section
      doc: mention the tutorial in 'man git'

Julian Maurin (1):
      remote-curl: honor --no-thin when pushing

Junio C Hamano (53):
      cocci: remove risky "if (!E) free(E)" conversion
      cocci: FREE_AND_NULL(E) is safe to call on NULL
      receive-pack: coccinelle fix
      advice: give cut-and-pasteable advice to squelch
      Start Git 2.98 cycle
      The 2nd batch
      The 3rd batch
      The 4th batch
      checkout -m <path>: cache merge settings
      The 5th batch
      The 6th batch
      GitHub CI: macos-13 images are no more
      ci: skip CVS and P4 tests in leaks job, too
      The 7th batch
      github-ci: update macos jobs from macos-14
      The 8th batch
      MyFirstContribution: move "how to send v2" after discussing reviews
      MyFirstContribution: clarify that "reviewing" is a discussion
      The 9th batch
      config: honor file permission bits
      The 10th batch
      The 11th batch
      ident: remove unused author_ident_sufficiently_given()
      The 12th batch
      The 13th batch
      add -i: hide init/clear_add_i_state() functions
      read-cache: hide refresh_cache_entry()
      unpack-trees: hide verify_uptodate()
      The 14th batch
      repo_config_values: freeze the structure for now
      The 15th batch
      branch doc: consistently promote 'switch'
      The 16th batch
      The 17th batch
      unpack-trees: lose USE_THE_REPOSITORY
      unpack-trees: consistently use "struct index_state *istate"
      The 18th batch
      The 19th batch
      The 20th batch
      The 21st batch
      The 22nd batch
      The 23rd batch
      CodingGuidelines: !! is not all that exotic
      The 24th batch
      utf8: add display_mode_esc_sequence_len_counted()
      The 25th batch
      The 26th batch
      Git 2.98-rc0
      The 27th batch
      The 28th batch
      Git 2.98-rc1
      Git 2.98-rc2
      Git 2.98

Justin Tobler (18):
      object-file: lift ODB reprepare out of packfile flush
      object-file: flush transaction packfile before migrating objects
      pack-write: make index-pack output comment hash agnostic
      pack-write: lift and expose index-pack report parsing
      object-file: explicitly write ".keep" lockfile
      object-file: write ".keep" lockfiles during transaction commit
      loose: use finite timeout when locking "loose-object-idx" file
      loose: lift loose object index parsing logic into helper
      loose: lift loose object index writing logic into helper
      tmp-objdir: merge loose object index when migrating tmpdir
      object-file: warn on failed unlink
      object-file: return error on index-pack abnormal exit
      object-file: rename default transaction prefix
      object-file: only flush batched fsync writes when enabled
      tmp-objdir: inline `setup_tmp_objdir()`
      tmp-objdir: preserve errno when directory creation fails
      odb/transaction: avoid "ODB" in error messages
      object-file: create ODB transaction temporary directory eagerly

K Jayatheerth (5):
      repo: add path.workingtree with absolute and relative suffix formatting
      submodule: use repository to find superproject
      repo: add path.superprojectworkingtree with absolute and relative suffixes
      repo: add path.index with absolute and relative suffixes
      repo: add path.prefix

Kaartic Sivaraam (6):
      git-compat-util: add st_add5() helper to detect size_t overflow
      xdiff: use size_t for merge buffer size computations
      xdiff: check for overflow when computing merge buffer size
      unit-tests: reshuffle NOOP arguments to maintain order
      unit-tests: ignore --long-tests
      test-lib: run EXPENSIVE tests one at a time

Karthik Nayak (19):
      doc: add proc-receive hook info in 'git-receive-pack.adoc'
      receive-pack: drop static variables to track report status version
      receive-pack: move message generation to separate function
      hook: introduce the receive-report hook
      ci: fix unit tests not running on windows
      packed-refs: use `fwrite()` when passing refs verbatim
      base85: cleanup unused debug code
      base85: introduce a new `chunk_and_encode85()` function
      test-tool: add command to encode-chunk base85
      apply: reject binary patches greater than MAX_APPLY_SIZE
      apply: add tests mismatch in binary patch size
      commit: rewrite `remove_signature()` to work with multiple signatures
      fast-import: add safeguard around rewrite-submodules features
      fast-import: add safeguard around 'export-pack-edges'
      t5510: cover upstream info update on fetch failure
      transport: add `transport_options_release()`
      fetch: advertise fetched refs when backfilling tags
      api-parse-options: add missing flags and macros
      mailmap: change primary address for Karthik Nayak

Kasper Lind Sørensen (1):
      doc: fix typo in git-clone --no-tags description

Keryle Fondji (1):
      archive-zip: refactor 'path too long' error message to use Q_()

Khan Zimov (2):
      doc: remove unnecessary commas in git-add and git-rm documentation
      doc: fix typo in user manual

Kristofer Karlsson (14):
      test-tool read-graph: add commit-info subcommand
      fetch: write commit-graph using updated refs only
      Documentation: describe connectivity checking
      p5413: add perf tests for connectivity check
      connected: drop dependency on `the_repository`
      connected: add transfer.connectivityCheck config
      connected: add incremental connectivity check via rev-list
      connected: add "auto" connectivity check mode
      rev-list: ignore replacements in the connectivity check
      odb: do not list our own refs as alternate refs
      unpack-objects: pass the size of a streamed blob as size_t
      t5608: assert that the packs involved really are that large
      t: add "test-tool genbytes" to avoid slow tr(1) on macOS
      commit: remove padding from struct commit

Kristoffer Haugsbakk (3):
      doc: interpret-trailers: fix cmd examples
      format-patch: simplify get_notes_arg parameters
      format-patch: learn --[no-]range-diff-notes

Laveesh Bansal (1):
      builtin/reflog: say "would prune" for named refs with --dry-run

Lorenz Leutgeb (1):
      doc: remote-helpers: option pushcert if-asked

Maik Riechert (1):
      diff-lib: skip leading path check for fsmonitor-valid entries

Marc Becker (1):
      fast-import: allow 'from' to reference new commits and tags by oid

Matt Hunter (2):
      init: show absolute path of (re)initialized repository
      doc: gitignore: rejoin related paragraphs

Matthias Goergens (1):
      doc: remote: say that it only affects the local repository

Mihai Cosma (2):
      read-cache: verify skipHash index by stat data
      status: lock the index only to write it

Miklos Vajna (1):
      log: make --follow following renames for non-linear history optional

Mirko Faina (1):
      completions: add some missing options for git log

Muhammed Dilshad A (1):
      t0450: use test_path_is_file and test_path_is_missing

Mustafa Bayar (1):
      ref-filter: fix double free when an object is missing

Noam Cohen (1):
      ls-tree: do not quote %(path) with -z

Ogundipe Sola Taiwo (1):
      t5300: modernize test path checks in t5300

Okhuomon Ajayi (11):
      delta-islands: use Q_() for island count
      merge: stop using the_repository
      merge-blobs: stop using the_repository
      diffcore-rename: stop using the_repository
      diffcore-break: remove USE_THE_REPOSITORY_VARIABLE
      bundle-uri: stop using the_repository
      range-diff: use diffopt->repo instead of the_repository
      remote: add repo_for_each_remote()
      checkout: pass the repository to unique_tracking_name()
      negotiator/default: stop using the_repository
      credential-store: add lockTimeout config option

Olof Fairbrook (2):
      bundle: do not free uninitialized memory on bad arguments
      config: read the bytes of a blob as unsigned characters

Omri Sarig (1):
      doc: git-rebase: update incompatible options

Ophir Bleicher (4):
      doc: update README file name in my first contribution
      doc: fix AsciiDoc syntax
      setup: fix incorrect word in code comment
      lazyload: fix typo in comment

Orestis Floros (1):
      commit-reach: parse commits in the given repository

Patrick Steinhardt (153):
      parse-options: allow for hidden aliases
      builtin/init: rename "--ref-format=" to "--ref-storage-format="
      builtin/clone: rename "--ref-format=" to "--ref-storage-format="
      builtin/refs: rename "--ref-format=" to "--ref-storage-format="
      builtin/submodule: rename "--ref-format=" to "--ref-storage-format="
      builtin/rev-parse: rename "--show-ref-format" to "--show-ref-storage-format"
      help: rename "default-ref-format" to "default-ref-storage-format"
      refs: expose function to parse reference URIs
      setup: refactor how we configure the ref storage format
      setup: rename ref storage format environment variables
      t: rename GIT_TEST_DEFAULT_REF_FORMAT
      setup: rename "init.defaultRefFormat" to "init.defaultRefStorageFormat"
      setup: allow "--ref-storage-format=" to specify a payload
      setup: split up concerns of `init_db()`
      builtin/clone: defer setup of the object database
      builtin/clone: move around `setup_reference()`
      builtin/clone: refactor handling of "--reference{,-if-able}"
      builtin/clone: move setup of alternates for shared local clones
      builtin/clone: move setup of alternates for non-shared local clones
      odb/source: support writing alternates when creating the database
      builtin/clone: write alternates via `odb_create_on_disk()`
      odb/source: remove the ability to write alternates
      meson: avoid recompiling HTTP sources several times
      meson: don't recompile git-remote-http(1) multiple times for tests
      meson: use precompiled headers for our test-helper
      meson: use precompiled headers for unit tests
      meson: fix outdated completion helpers
      meson: update wrappers
      gitlab-ci: fix hanging MSVC jobs
      path: drop useless `safe_create_leading_directories_1()`
      path: introduce `safe_create_leading_directories_no_share_const()`
      builtin/init: refactor messy creation of leading directories
      builtin/init: move handling of "core.sharedRepository" into "setup.c"
      builtin/clone: don't apply "core.sharedRepository" to leading dirs
      repository: adapt `repo_clear()` to fully reset the repository
      setup: enforce that passed-in repo does not carry relevant state
      date: add helpers to convert between "+HHMM" timezones and minutes
      t/helper: fix segfault in "dump-reftable -t"
      refs/reftable: fix on-disk representation of reflog timezones
      parse-options: fix completion format when first option is skipped
      parse-options: extract functions to print single option
      parse-options: allow grouping subcommands
      builtin/refs: introduce subcommand groups
      builtin/repo: rename "references.format" to "references.storageFormat"
      packfile: move around `close_pack()`
      packfile: fix corruption due to stale delta base cache entries
      commit-graph: require resolved packfile paths for `stdin_packs`
      commit-graph: stop depending on `struct odb_source`
      odb/source-files: introduce `struct odb_files_dir`
      odb: refactor `odb_for_each_alternate()` to yield dirs
      odb: refactor `odb_find_source()` to yield dirs
      odb/source-files: add the ability to have multiple object dirs
      tmp-objdir: absorb logic to set and restore primary sources
      tmp-objdir: manage quarantine as an object directory
      tmp-objdir: replace primary source at creation time
      odb/source: make `will_destroy` an implementation detail
      odb/source-files: extract reading alternates
      odb/source-files: move alternates into the backend
      odb/source: drop `read_alternates` callback
      pack-check: fix bogus corruption report with core.bigFileThreshold
      odb/source-files: fix performance when reading objects with alternates
      odb/source-files: fix performance when streaming objects with alternates
      odb/source-files: make the second read an implementation detail
      odb: remove read loop for found objects
      odb: don't try re-fetching corrupt objects
      odb/source: drop `local` flag
      t5004: fix test creating an archive with large objects under SHA256
      ci: fix "fedora-breaking-changes-meson" job
      ci: drop unused "linux-clang" logic
      ci: switch away from unsupported i386/ubuntu image
      ci: rename linux-TEST-vars job
      ci: switch away from EOL'd Ubuntu version in linux-feature-testbed
      ci: drop now-dead Python 2 coverage
      ci: improve reftable test coverage
      build: tolerate use of _Generic from glibc 2.43 with Clang
      ci: fix broken jobs on Ubuntu 25.10 caused by switch to sudo-rs(1)
      gitlab-ci: fix "check" jobs with large merge requests
      t7528: work around ETOOMANY in OpenSSH 10.1 and newer
      meson: simplify iconv-emits-BOM check
      meson: detect broken iconv that requires ICONV_RESTART_RESET
      gitlab-ci: update to macOS 15 images
      README: add GitLab CI badge to make it more discoverable
      t0021: skip EXPENSIVE test that is broken without SIZE_T_IS_64BIT
      t4141: fix inefficient use of dd(1)
      t5608: reduce maximum disk usage
      t7508: skip EXPENSIVE test that is broken without SIZE_T_IS_64BIT
      t7900: clean up large EXPENSIVE repository
      t: use `test_bool_env` to parse GIT_TEST_LONG
      gitlab-ci: disable RAM disk on macOS jobs
      gitlab-ci: enable "GIT_TEST_LONG"
      rerere: stop using `the_repository` in `rerere_path()`
      rerere: stop using `the_repository` in internal helpers
      rerere: remove redundant calls to `repo_config()`
      rerere: cache result of `is_rerere_enabled()`
      rerere: stop using `the_repository`
      rerere: bundle global state into a struct
      rerere: get rid of global rerere cache state
      loose: drop unused `repo_write_loose_object_map()`
      odb/source-files: rename alternates-related functions
      odb/source-files: always load alternates via primary object directory
      odb/source-files: reload alternates on retry
      odb/source-files: simplify directory duplication detection
      odb/source-files: avoid stat'ing already-known alternates
      odb/source-files: only reload alternates when the file has changed
      builtin/commit-graph: rename subcommand functions
      builtin/commit-graph: drop declaration for `read_replace_refs`
      builtin/commit-graph: get rid of `the_repository`
      builtin/commit-graph: drop global "--object-dir=" switch
      builtin/commit-graph: simplify how we wire up common options
      builtin/commit-graph: de-globalize write options handling
      builtin/commit-graph: de-globalize options handling
      setup: introduce object storage extension
      setup: allow overriding object storage format via environment
      builtin: expose the object storage format
      builtin/init: introduce handling of object storage format
      builtin/clone: introduce "--object-storage-format="
      builtin/submodule: propagate "--object-storage-format="
      ci: consolidate setup of test environment
      ci/lib: always set GIT_TEST_USE_SET_E on Linux jobs
      ci/lib: deduplicate test variables by pattern matching
      ci/lib: merge switches for specific job names
      t: honor default ref storage format
      ci/lib: add another NO_RUST build using glibc
      ci: don't override initial branch name in testbed job
      builtin/grep: read submodule trees via their repository
      builtin/grep: read sparse directory trees via passed-in repository
      builtin/grep: read ".gitmodules" via passed-in repository
      odb/source-loose: extract logic to retrieve subdirectory bitmap
      odb/source-loose: fix existence checks for newly written objects
      commit-graph: rename `struct commit_graph_opts`
      commit-graph: pass writer flags via options
      commit-graph: drop `NULL` checks for write options
      commit-graph: drop redundant flags in write context
      commit-graph: merge the two commit graph writers
      commit-graph: move remaining write parameters into options
      commit-graph: fix mixup of write/verify flags
      builtin/commit-graph: set flags directly
      odb/source-files: verify commit-graphs as part of fsck
      commit-graph: modernize function names
      refs: create leading directories
      odb/files: create leading directories
      setup: allow speciyfing payloads with default storage formats
      builtin/rev-parse: print payload for the ref storage format
      t: allow testing with a non-default object storage format
      gitlab-ci: speed up installation of Git for Windows SDK
      gitlab-ci: exclude intermediate outputs from Windows artifacts
      ci: build optimized binaries with Meson
      t0027: optimize how we reset repository state
      t0027: cache expected output files
      t1092: set up repositories from templates
      t5551: use reftables for repositories with many refs
      builtin/repo: only parse objects as needed
      builtin/repo: don't fully parse trees

Paul Tarjan (1):
      t7800: fix racy "difftool --dir-diff syncs worktree" test

Peter Krefting (1):
      l10n: sv.po: Update Swedish translation

Phillip Wood (15):
      stash: use named constant when parsing "--all"
      remove_branch_state: convert boolean argument to flags
      merge: remember conflict labels
      stash: use an enum for create status
      stash create: remove duplicate changes detection
      stash push: remove duplicate changes detection
      stash push: avoid duplicate calls to preload_index()
      stash create: rework temporary index creation
      stash create: remove unnecessary index load and refresh
      stash: simplify reset_tree() function signature
      CodingGuidelines: allow compound literals
      test_ref_missing(): improve error message
      sequencer: remove REBASE_HEAD at the end of a rebase
      sequencer: remove AUTO_MERGE at the end of a rebase
      var: add GIT_COMMENT_STRING

Pia Park (1):
      midx-write: skip writes with no object entries

Pushkar Singh (1):
      reflog: fix default expiry periods

Ravi Mistry (7):
      blame: harden ignore-revs parser and tag peeling
      blame: ignore revs in .git-blame-ignore-revs by default
      http: fix retry count and Retry-After timing
      http: add exponential backoff without Retry-After
      http: add http.retryStatusCodes config option
      remote-curl: retry transient HTTP errors in post_rpc()
      http: default http.retryAfter to 10 seconds

René Scharfe (6):
      dir: skip excluded directory with nested repo on prefix match
      macOS: make Homebrew use configurable
      macOS: use iconv from Homebrew if needed and present
      archive-zip: omit UT extra field if mtime is out of range
      t1501: don't reassign EMPTY_BLOB and EMPTY_TREE
      archive: pass export-subst attribute value as parameter

Roger Koranteng (1):
      t5301: use test_path_is_file instead of test -f

Royce Remer (1):
      upload-pack: swap wanted-ref/shallow-info responses

SZEDER Gábor (4):
      Makefile: remove XDIFF_OBJS initialization
      cmake: remove any "$(*_OBJS)" variables when parsing Makefile for sources
      Makefile: reintroduce REFTABLE_OBJS
      Makefile: precompile "git-compat-util.h"

Sami Jawhar (1):
      oss-fuzz: set a gitdir in the commit-graph fuzzer

Shashank (2):
      t2403: modernize test for directory existence
      t0081: modernize the code testing whether a file exists

Shashank S Mogaveera (1):
      prune-packed: remove USE_THE_REPOSITORY_VARIABLE

Siddharth Shrimali (1):
      repack: do not rebuild packs on --dry-run

Souma (2):
      replay: allow callers to sign commits
      history: sign rewritten commits

Srujith A Poojary (1):
      submodule: use the submodule repository to abbreviate commits

Srujith Poojary (2):
      t2030: modernize test path checks
      t0001: avoid pipes in test scripts

Stéfan Driaan Turvey (2):
      gitk: add Afrikaans translation
      git-gui: add Afrikaans translation

Szymon Wilczek (1):
      cache-tree: do not die when the index is locked

Tamir Duberstein (4):
      t4205: compare huge output without diff
      ci: use twice the CPU count on both providers
      t4205: compare huge output without diff
      ci: use twice the CPU count on both providers

Tanga Joris (8):
      checkout: use Q_() for messages with counts
      annotate: pass the arguments to blame unchanged
      parse-options: answer --git-completion-helper before command runs
      git.c: drop NO_PARSEOPT from builtins that use parse-options
      t0012: catch builtins that keep NO_PARSEOPT after conversion
      apply: reject an empty "diff --git" header
      apply: reject new and deleted files that have both names
      apply: reject a "diff --git" line at the end of the input

Taylor Blau (9):
      pack-objects: introduce `stdin_packs_context` struct
      pack-objects: ensure tree/tag closure with '--stdin-packs=follow'
      repack: retain cruft packs in MIDXs after incremental repacks
      repack: use a sorted list for explicitly kept packs
      repack: follow kept packs when omitting cruft from the MIDX
      repack: track the preferred pack explicitly in MIDX write steps
      repack: defer allocating the append plan's write step
      repack: include required packs in incremental MIDX writes
      ci: pin actions in the main workflow to full commit IDs

Thomas Bachem (25):
      config: add git_config_append_parameter()
      rebase, cherry-pick, revert: run auto maintenance when done
      sequencer: disable auto maintenance in spawned commands
      t5520: don't expire reflogs where it matters
      rerere: wait for MERGE_RR.lock before giving up
      rerere: add "gc --skip-locked" for auto maintenance
      sideband: skip unrecognized allowControlCharacters keywords
      hook: make hook.<event>.enabled cover the hookdir hook
      hook: accept .enabled and .parallel given without a value
      merge-ort: accept rename settings given without a value
      rebase -i: handle NULL value for rebase.missingCommitsCheck
      odb: handle NULL values for core.alternateRefs* config
      add-patch: handle NULL value for color slots
      bundle-uri: handle NULL value for fetch.bundleCreationToken
      grep: handle NULL value for grep.patternType
      remote: handle NULL value for remote.<name>.tagOpt
      blame: handle NULL values for color.blame.* config
      merge: handle NULL value for branch.<name>.mergeOptions
      remote: handle NULL value for remotes.<group>
      setup: handle NULL value for safe.bareRepository
      pseudo-merge: handle NULL value for bitmapPseudoMerge.<name>.pattern
      scalar: handle NULL value for scalar.repo
      config: handle NULL value for remote URLs in hasconfig includes
      bundle-uri: handle NULL values in bundle lists
      config: handle NULL values when listing colors and expiry dates

Tilak Kumar (3):
      t7104: use test_path_is_file instead of test -f
      t0410: use test_path_exists instead of test -e
      t5402: use test_path_* helpers instead of test -e and test -f

Todd Zullinger (1):
      doc: add more examples of overriding LESS in core.pager

Toon Claes (7):
      meson: ignore subprojects/.wraplock
      meson: only detect ICONV_OMITS_BOM if possible
      meson: use is_cross_build() where possible
      connect: validate unborn HEAD symref-target in protocol v2
      connect: validate born ref symref-target in protocol v2
      connect: validate ref names in protocol v2 ls-refs response
      Documentation: clarify Git's security boundary

Torsten Bögershausen (3):
      utf8.c: prepare workaround for iconv under macOS 14/15
      utf8.c: enable workaround for iconv under macOS 14/15
      t1450: use 'mv -f' when overwriting a read-only file

Tuomas Ahola (2):
      ci: delete defunct Cirrus CI configuration
      CodingGuidelines: update the required Perl version

Wonseok Oh (2):
      sequencer: clear saved HEAD OID when picking onto an unborn branch
      sequencer: save the null OID in abort-safety on an unborn branch

Yi-Jyun Pan (2):
      ci: report passing l10n checks in PR comments
      l10n: zh_TW: Update translation for Git 2.98

Yoichi NAKAYAMA (1):
      completion: complete 'git worktree repair'

Yongqiang Tian (1):
      compat/winansi: fix die_lasterr() argument formatting

Yusuke Hayashi (2):
      refs: drop unused `peel_iterated_oid()` declaration
      http-backend: drop strbuf pre-sizing from get_info_packs()

brian m. carlson (2):
      docs: indicate clearly that http.extraHeader is not for creds
      setup: fix hash algorithm detection

jyotish kumar (1):
      name-rev: update hash descriptions

lilydjwg (2):
      l10n: zh_CN: updated translation for 2.98
      l10n: zh_CN: add a new member

tsukasa inoue (3):
      branch: strip refs/heads/ from the --set-upstream-to hint
      branch: return an error from setup_tracking()
      checkout: finish switching when the tracking config cannot be written

