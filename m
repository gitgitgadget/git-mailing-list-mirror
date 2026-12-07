Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687009;
	b=RWinnMwQA+sQOTllkezHRWDaJbSWVQsOBb6OtYzi5CqQD11xRRZ0wqM45lLYgMelgZ+Y
	 SA5xc+T8gbjY2UD6LQjwX2zyM5RGUQpCnYOJO5lYD0r5GqLt/it81phOFIy0Fe+sKWkQy
	 cb6yXvhUGL28kqraomif6C42nVo7zteCujxEVdITxF/uqCB/AcsgZcdwCoXCg212cHngV
	 IUj7JS8nrPbV0zFSDtO38ZGcCUdCwJalNj/2FkuSbVxOV6uRmb5ZNuH7N6ntvNkgxg3He
	 jE6n7PxsUkPL7aAr2WYCJal8J28QDgBmQtrDajGstxh1aXFWDZvh98NSFrC0BRQztvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687009;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LiIqJLFD7izq1TOvYaslRQp6IjnPjKQaIMP9q3NCq/o=;
	b=sAtChXva0YF6LOpNraAdtN7ZZSJICLJY2gpj8Zd7FsmLfudy4sZ2ZhjRmViiQlOtDWdy
	 U83BLNqYw5M7dUvukD35NHoIixPtm4hvidpm5MTm3mZqGRQwcNWzpaVg9JKxDtPgcSgN9
	 XQlv3cM3GZgG2TWVUJ1RRS4PHl2Td7VxyDNdDFdhljN9is4EVK15VDeavL/IZxZfq8zhh
	 DbJBxzjv1i9/AyFJRBo58qikfafDzCqM0VZ586UlJXhlUBbgB2VJraZWI1xXtE7yjdrq9
	 V/sdGEUgvf3RMGBx/kzDndHfduv9sDWWKVleqOFEprNXVc2/ScFctPvb4MWkuMvpXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lnSjMkRs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=11ZwPejm;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A874606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 23:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A874606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lnSjMkRs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=11ZwPejm
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 5D756EC0101
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:43:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 18:43:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796687008; x=1796773408; bh=LiIqJLFD7i
	zq1TOvYaslRQp6IjnPjKQaIMP9q3NCq/o=; b=lnSjMkRs8RYhN5vEBsW9oyBglb
	6LWwz6MekkOJe8chv3TCQusgjf2g4R5Z6oTIzXae8OhcuVFYRmmw9jWtLlt2ZMct
	K0mKqEuUYLEdlnLalFrcwHpUb0TAIIEGgmDs8KJKBVYMNWAm/WNtHmxDStGVNCm7
	Rx2m4ubuoS3nuVsYpjGnofFT4qWwDlHn2aeTNlAFarblkRyzKgxoJlDonPXsevZk
	UPz9SW2bMlG5rAZXyHacJhzGsFZ9YmIdzbZGv6D57w5bqtPrgpZA4XQZ5CCMBiR/
	1uOHY3NhawQZPWeY1JpGI5CRnHsuOb+WqHZhzpS0maJGPI8uxg1K181isxAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796687008; x=1796773408; bh=LiIqJLFD7izq1TOvYaslRQp6IjnPjKQaIMP
	9q3NCq/o=; b=11ZwPejmb/PXP9RdmnmEYmRNyXJ57s1sYwe7+xfyrxqOrSEqgDw
	Vhh6+sDXqn9hC4QrVadjfrY/FZcNWwFoWmEEaboqBlUImQytDrojIIciqWxPNhi2
	V/tOr6ypWAfb3VVRSMACmf02zlZHd7yKN8zgad1+9npBuYK+ykqleIVV0qD30c9V
	u93ENaZLSDcQwxaASo9Hy2kk9jW0qMR+gseve1BjZdclNDNPwj7jjMnaK2j3vwU+
	7VDD20El0Ih2nuhM7Oy90xgBo2qzQdiKDDng/QEbEEQEHkwt2WG7t16eUsICBrsw
	QtaHtizYJrwiTFlwLYS/afGYTuemSTOlhRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796687008; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UzjON2jm39y6zWnCHw6Cos1WOdh4jkjQxQzS5w1BofNDftS
	qPtyEhqYVME3K5KZuPjJ1eLJuAFz5fRedqNspCerXkIwoUUq9/sNvJ/NZTNhj9In
	f/R+l9Smm2bNJPCOJTV+L1QHeRzp6B9K8LTWbnfMLmsfB5vFZidLwCK7Lief+deJ
	81SCZWpSHzhOI8Qj/OLzlyyb+YZPhqFHJYOrfugv5xbAIvYHjYb/0VGSKM5s0Grx
	vA8g8gKcdGUOArLiquCsEOIwRdaX5KXA8bfWvkUcPKDsiap/Gd8HySA9j1n5ac/p
	2D3YXZqivUUf9B2IUUekvgPLwQo3vz4X7JuSwag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:qPMppvMIfjoov+30Vz4hOG8xPzjnNHNmYlM7TyMO1I8=:VpeFF7fHzRmQCh2wOUBuMizxXS3QoQqfH0EX5nkCayQ=;
X-ME-Sender: <xms:oEQXa9G5C4t6VqDBXOr5mm5yFTe6sW6CJ31zqGHvEZPO7gt9hn89zQ>
    <xme:oEQXa5Wkyqq0kL4gxg78zO7joEuOfM4w6uVpM881u5dQwOmxHUHHivOvh-pKbMjWI
    x6Zl5lu9yadz8We6_Znnqe3YmFFw70uPWN9sNJY-slb0SFXU4CLleg>
X-ME-Received: <xmr:oEQXa0L_ayWDRrTNjNeNLbQotnXkfSd50pYcDXamnd3-2ncmkYPSgBrX2vqls5gs3uvhBn659xsTEMgvDWwB1LnnvYTviL22DHCi>
X-ME-Proxy-Cause: dmFkZTFpzNg/NmckhKEZCTuGVrcVkrlKn6K3TormOlkgjwMy1aRdul7fSIJYI+4MflXtTd
    1Zv1g1blrBQ09VEI2lOS3+/NBiQi3SrNaOx9I5D3DiM4PzW3o6BMLJKUC6Fpzvz09naH/0
    hOgqmGwOeeI71Zw3lU5K0Jhng6uvHRiKdeqNTkg9nq5loPnFUiy8DNUD1r0QciJSW77Z8N
    d71jWfQQ2/mWfWrAT2+DStLDyGN9yLYBq3T//U8BR/E3hTsLyhuyjxuBMQN0c46hdO/ib2
    4hPDYMwv4ocVePLWOe6BW6kOTwKoBsgO2vusG61WeaI6zSkEOSUmMdMVL0FU+lS3Z60JSJ
    iCbvueQC+XKpv7VNh/629e6P3GzhZcIf3jFzF5nnv23OIUwVwcU8nTTp0HrhH+DII0eMhA
    C/SB1Vlpc1Q96J9+G/jNfnj4de3V/5e2kvN1w7mr3b89tBT/2a9o7ZClPjUdyWr7qJxXXk
    p1wRIz8/6nPYKPf/scubfnkX19KAkt0/eBvU+OqVjz3/4GVCeRklEyYFMHcEo+Nr9xLuIa
    4EjbchB2ExdafiLO/KoS7ITf/S/O9Q6sj4bUEIzU4AfZyNSANiVU24P6HVC8U+mQzM/0PE
    5vfYqRr4uwqSERr0rd8cnZOhN3vMTGUsgCbhSLmGomrLc9d4LBv9d3FqpgjA
X-ME-Proxy: <xmx:oEQXax8JSVxP9T35ODwe4XBA54KnVCVQ-ByaVkBVxOYXhVDsy77UWQ>
    <xmx:oEQXa_LxH-HRA9z6KyJRDm-mHRbgA06vI39wxyCfr6QWpuD-M36Hsw>
    <xmx:oEQXa-m9p8MsSrwp14jIPVniMrhopO5tZx4PIGJ8Amxs-pRjkJvxBg>
    <xmx:oEQXa7NFwqstzofFTKcHHnADNnd-aC8dU6rhX5jjjVthIWZxXTutCw>
    <xmx:oEQXaxiZ97YI1Wao2eql4jogxmhNpl_lqM9GidDvFUFShizPGnLHXGMi>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:43:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Fox via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Daniel Fox <danudey@me.com>
Subject: Re: [PATCH] clone: pass work tree to repack child of --dissociate
In-Reply-To: <pull.2346.git.1796244340074.gitgitgadget@gmail.com> (Daniel Fox
	via GitGitGadget's message of "Wed, 02 Dec 2026 20:45:40 +0000")
References: <pull.2346.git.1796244340074.gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 08:43:26 +0900
Message-ID: <xmqqbj6w1wtd.fsf@gitster.g>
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
Content-Type: text/plain

"Daniel Fox via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Daniel Fox <danudey@me.com>
>
> After "git clone --dissociate" copies the borrowed objects,
> dissociate_from_references() runs "git repack -a -d" in a child
> process. init_db() exports GIT_DIR, so the child inherits it.
> GIT_WORK_TREE is not exported. With GIT_DIR set and no
> GIT_WORK_TREE, the child treats its current directory as the top of
> the work tree. That directory is the one clone was run from, which
> is usually the parent of the new work tree.

Yeah, the description is accurate.

A bit of historical background is that in the beginning there was only
GIT_DIR, and you were supposed to always work from the top of the
working tree.  Much later, GIT_WORK_TREE was invented so you wouldn't
always have to be at the top when working with a relocated GIT_DIR,
but that was way before the worktree feature (which is totally
unrelated) came along, so a wrong name stuck---if we were naming the
variable today, it would be called GIT_WORKING_TREE instead.  Anyway,
enough digression, back to the topic.

In cmd_clone(), dissociate_from_references() runs before checkout()
calls setup_work_tree(), so the current working directory is still the
directory 'clone' was invoked from.  Because GIT_DIR is exported and
GIT_WORK_TREE is not, repo_discover_explicit_gitdir() in setup.c falls
back to treating "." as the work tree when core.bare is not set.

As a minor note if you reroll on top of newer 'master', init_db() was
recently renamed to create_repository() in setup.c, though it still
exports GIT_DIR without exporting GIT_WORK_TREE in the same way.

> Repack itself does not care about the work tree, but it reads the
> index. When core.fsmonitor is enabled, reading the index can start
> the fsmonitor daemon implicitly. That daemon then watches the wrong
> directory and never sees the cookie files that clients create in
> the real work tree. As a result, every fsmonitor query in the new
> clone waits for the cookie timeout.

"git repack -a -d" passes "--indexed-objects" to pack-objects, which
triggers add_index_objects_to_pending() and repo_read_index().

Even though the index file does not exist yet before checkout(),
read_index_from() still calls post_read_index_from() and
tweak_fsmonitor(), which sends a query via fsmonitor_ipc__send_query()
and spawns "git fsmonitor--daemon start".

Because the daemon inherits GIT_DIR pointing to "<new_clone>/.git"
without GIT_WORK_TREE, it watches the parent directory as its work tree
and adds <new_clone>/.git as a second watched path.

When a client query creates a cookie file inside
<new_clone>/.git/fsmonitor--daemon/cookies/,
fsmonitor_classify_path_absolute() checks the worktree prefix first,
sees "<new_clone>/.git/..." inside the parent directory rather than
".git/..." at its root, classifies it as IS_WORKDIR_PATH, and returns
early before checking the separate gitdir watch.  The listener never
recognizes the cookie, so every query waits out the one-second cookie
timeout.

> diff --git a/builtin/clone.c b/builtin/clone.c
> index ac40250d25..f10f95e017 100644
> --- a/builtin/clone.c
> +++ b/builtin/clone.c
> @@ -851,6 +851,17 @@ static void dissociate_from_references(void)
 >  
>  		cmd.git_cmd = 1;
>  		cmd.no_stdin = 1;
> +		/*
> +		 * We export GIT_DIR but not GIT_WORK_TREE, so without this
> +		 * the child would treat our cwd (the parent of the new
> +		 * work tree) as its work tree.  That matters because
> +		 * "repack" reads the index, which can auto-start the
> +		 * fsmonitor daemon, and it would then watch the wrong
> +		 * directory.
> +		 */
> +		if (the_repository->worktree)
> +			strvec_pushf(&cmd.env, "%s=%s", GIT_WORK_TREE_ENVIRONMENT,
> +				     the_repository->worktree);
>  		strvec_pushl(&cmd.args, "repack", "-a", "-d", NULL);

Checking the '.worktree' member of the_repository guards against bare
and mirror clones, where cmd_clone() sets work_tree to NULL and leaves
'.worktree' unset.

For non-bare clones (including --no-checkout and --separate-git-dir),
create_repository() populates the_repository->worktree via
repo_set_worktree(), which normalizes the path with real_pathdup().
Even if bundle URI handling re-initializes the_repository earlier in
cmd_clone(), repo_init() sets '.worktree' again when work_tree is
non-NULL.  Passing GIT_WORK_TREE only through '.env' of cmd scopes it to
the repack child and leaves the parent process environment untouched for
checkout().  Good.

> diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
> index 86195770e9..a49511945b 100755
> --- a/t/t7527-builtin-fsmonitor.sh
> +++ b/t/t7527-builtin-fsmonitor.sh
> @@ -304,6 +304,30 @@ test_expect_success MINGW,SHORTNAMES 'implicit daemon stop (rename GIT~2)' '
>  	verify_implicit_shutdown test_implicit_1s2
>  '
>  
> +test_expect_success 'clone --dissociate starts daemon on the new work tree' '
> +	test_when_finished "stop_daemon_delete_repo dissociate/clone; rm -rf dissociate dissociate.trace" &&

This line is overly long.

> +	git init dissociate/src &&
> +	test_commit -C dissociate/src file &&
> +	git clone dissociate/src dissociate/ref &&
> +
> +	# "--dissociate" runs "git repack" in a child process, which
> +	# reads the index and so implicitly starts the daemon.  That
> +	# daemon must watch the new work tree, not the directory clone
> +	# was run from; otherwise it never sees its own cookie files
> +	# and every query waits for the cookie timeout.
> +	(
> +		cd dissociate &&
> +		GIT_TRACE_FSMONITOR="$TRASH_DIRECTORY/dissociate.trace" &&
> +		export GIT_TRACE_FSMONITOR &&
> +		git -c core.fsmonitor=true clone --reference ref --dissociate \
> +			"file://$TRASH_DIRECTORY/dissociate/src" clone &&
> +		git -C clone fsmonitor--daemon status &&
> +		test-tool -C clone fsmonitor-client query --token 0 >/dev/null
> +	) &&
> +	test_grep ! "cookie_wait timed out" dissociate.trace
> +'

The clone needs to run with a relative destination from a parent
directory outside the new work tree and with core.fsmonitor enabled so
the repack child starts the daemon.

Using "file://$TRASH_DIRECTORY/dissociate/src" prevents a local hardlink
clone and exercises the --reference and --dissociate path, while
confirming the daemon is running and querying it with test-tool forces
cookie creation.

Because do_handle_client() in builtin/fsmonitor--daemon.c still exits 0 
and falls back to a trivial "/" response when a cookie times out, the
test-tool query alone would succeed either way.  Checking
dissociate.trace with "test_grep !" for "cookie_wait timed out" catches
the failure mode directly while still requiring the trace file to exist.

Looking good.
