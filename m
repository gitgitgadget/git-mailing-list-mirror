Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003018;
	b=DxgyNQ7ZYsIngaFiGq6y0qp13t25kfb7MqYBkLJolpMD7JoIrd1nFDVDWomTYY5fHB4V
	 qBEoDp5fodESm2iGas22O5U0GcQzZtcTtu0mLuM1tRJh3PVBcAkOzqGThKwfMgxoLnzT0
	 RvklmnyR0aEMOfit7mLitd32hSM5wGWs3b+YEcgl8cbYwvsLLpfODC5GJPNUNfYS9oqYS
	 lYjGT2aW/0MxFvrs6vYftMh4zLiJxNGlUv8scWxspHnaK8NIgCOi6tXw+SxO9Z2MQd195
	 1Eb7Vkp8lQlgZjgijoS2Brxm9dKlIn0X7gd0tFk9X9Xl3ahCz8MWDeeBGbRbgWWmmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=/0FpIQKZT8eUJMO1HZtfhQC75v3gXQnQP8UGodq2Tik=;
	b=Xbjuj82apcUwXYCufcDg9U2szBb1FXy7duUGKKYn2dJ49nvoUd2hjqKrW8WpYgaVBPFn
	 FMc4Q3lzs4111B6iAh1xoOLqWKehv3XxHy9gPWPAm6WNuUe0wODkj0Na/vrzqwaCkAe8T
	 kvrUWi+8CtRjb3WVXnM+YUJj6A3LznidiZPDs5Y007Q14PNnsyUukhfdSI0a9AyfpLoR/
	 OlK6u5jKssSP+28Y7cpOysiwXKFuO97tF6+88uk/mvt/IvnhmkgS6I778td0kvAi9JIrZ
	 tzk4vjDfFeLlbY583BvIsvJIV7daaxTfjiAuBhr+wuzpiQBnSkt+Vgd6zP2sXRKchxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=LSTmFmkh;
	arc=none smtp.remote-ip=91.218.175.48
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA04606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=LSTmFmkh
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uf+t4wDAUSo0kIuxh/w/zZTCvxl/jx0p4nUdaQ5rTvY=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797003015; v=1; x=1797607815;
 b=LSTmFmkhzqnt0iukat0uNm+oBK6l8BNGwqPhToN6aYxMujiLORllhUHN6TxxdkTohWBp/nuL
 jVbL8eASN6bznYduJozv4wj+tc6jmQRqAWY9GuY71pLVpfnSEKU0AVIr6+jMoFXi7YYjUYTxQTR
 i59wDxDDtXolh1IATNQt76iA=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 227369eef3da8862;
	Fri, 11 Dec 2026 15:30:15 +0000
X-Mizu-Trace-ID: 227369eef3da8862
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH 7/8] builtin/objects: introduce "optimize" subcommand
In-Reply-To: <20261204-pks-objects-builtin-v1-7-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-7-155ec19bdbae@pks.im>
Date: Fri, 11 Dec 2026 16:30:08 +0100
Message-ID: <87o6arrg1r.fsf@dev.null.iotcl.com.invalid>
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

Patrick Steinhardt <ps@pks.im> writes:

> Over the last couple years, we have significantly changed how object
> databases are getting optimized. Historically, this job was the
> responsibility of git-gc(1), but we have eventually moved away from that
> tool towards git-maintenance(1). Initially, git-maintenance(1) was
> merely a thin wrapper around git-gc(1), but we also changed that
> recently so that we by default execute fine-grained tasks, which has
> essentially deprecated git-gc(1).
>
> The other big shift is that we have moved the maintenance strategies
> into the object database layers themselves. So instead of executing the
> likes of git-repack(1), git-prune(1) and git-prune-packed(1) directly,
> we now ask the object database backend to perform the optimizations
> given a specific strategy. This allows alternative backends to have
> their own maintenance strategies.
>
> But there is still no easy way to execute those maintenance strategies
> as standalone tasks:
>
>   - The "gc" strategy can be invoked by executing git-gc(1), but that
>     will also trigger all kinds of other optimizations that the user may
>     not want to perform.
>
>   - The "geometric" strategy can be invoked by executing `git
>     maintenance run --task=geometric-repack", but that's not exactly

nit: double quote should be a backtick.

>     discoverable.
>
> Introduce a new `git objects optimize` subcommand that allows the user
> to perform optimizations of the object database directly in a backend
> agnostic way. This essentially mirrors the same subcommand that we
> already have in git-refs(1).
>
> Arguably, we should also expose the "incremental-repack" task that
> git-maintenance(1) knows about. But we haven't yet wired up that
> strategy via `odb_optimize()`, so this is left for a future patch
> series.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  Documentation/git-objects.adoc |  32 +++++++++++++
>  builtin/objects.c              |  57 ++++++++++++++++++++++
>  t/meson.build                  |   1 +
>  t/t5382-objects-optimize.sh    | 104 +++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 194 insertions(+)
>
> diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
> index 2795cb960c8..d35bbe87d9f 100644
> --- a/Documentation/git-objects.adoc
> +++ b/Documentation/git-objects.adoc
> @@ -8,6 +8,7 @@ git-objects - Low-level access to objects
>  SYNOPSIS
>  --------
>  [synopsis]
> +git objects optimize [--strategy=<strategy>] [--progress] [--auto]
>  git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
>  		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
>  		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
> @@ -21,6 +22,11 @@ This command provides low-level access to objects.
>  COMMANDS
>  --------
>  
> +`optimize`::
> +	Optimize the object database to improve repository performance and
> +	reduce disk usage. How exactly objects are optimized depends on the
> +	object database backend and on the chosen strategy.
> +
>  `pack`::
>  	Generate a packfile from the object database and write it to the
>  	standard output stream. The boundary of the object graph that shall be
> @@ -54,6 +60,32 @@ It is up to the backend to decide how the unpacked objects are stored.
>  OPTIONS
>  -------
>  
> +The following options are understood by the `optimize` subcommand:
> +
> +`--strategy=(gc|geometric)`::
> +	The strategy used to optimize objects. How the strategy is interpreted
> +	depends on the object database backend and may change in the future.
> +	Defaults to `geometric`.
> ++
> +--
> +`gc`;;
> +	Perform the optimization as git-gc(1) would. This strategy typically
> +	yields to regular full repacks and is thus generally not recommended.
> +`geometric`;;
> +	Perform the optimization by maintaining a geometric sequence. This
> +	strategy leads to less frequent full repacks while still maintaining a
> +	well-optimized database. It is generally recommended over `gc`.
> +--
> +
> +`--auto`::
> +	Let the object database backend decide whether and to what extent
> +	objects need to be optimized based on the current state. The backend
> +	may optimize fewer objects than it would without this option, or not
> +	optimize any objects at all.
> +
> +`--progress`::
> +	Report progress on standard error. By default, no progress is reported.

Why is the default here "no progress" while the default for 'pack' is
'standard'?

> +
>  The following options are understood by the `pack` subcommand:
>  
>  `--progress[=(none|standard|verbose)]`::
> diff --git a/builtin/objects.c b/builtin/objects.c
> index 48b2198c8c4..bcf63539b41 100644
> --- a/builtin/objects.c
> +++ b/builtin/objects.c
> @@ -19,6 +19,9 @@
>  #define OBJECTS_UNPACK_USAGE \
>  	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
>  
> +#define OBJECTS_OPTIMIZE_USAGE \
> +	N_("git objects optimize [--strategy=<strategy>] [--progress] [--auto]")
> +
>  static void read_pack_boundaries(struct repository *repo,
>  				 struct odb_generate_pack_options *opts)
>  {
> @@ -244,18 +247,72 @@ static int cmd_objects_unpack(int argc,
>  	return ret;
>  }
>  
> +static int parse_optimization_strategy(const struct option *opt,
> +				       const char *value, int unset)
> +{
> +	struct odb_optimize_options *opts = opt->value;
> +
> +	BUG_ON_OPT_NEG(unset);
> +
> +	if (!strcmp(value, "gc")) {
> +		opts->strategy = ODB_OPTIMIZE_GC;
> +	} else if (!strcmp(value, "geometric")) {
> +		opts->strategy = ODB_OPTIMIZE_GEOMETRIC;
> +	} else {
> +		return error(_("unknown optimization strategy '%s'"), value);
> +	}
> +
> +	return 0;
> +}
> +
> +static int cmd_objects_optimize(int argc,
> +				const char **argv,
> +				const char *prefix,
> +				struct repository *repo)
> +{
> +	const char * const objects_optimize_usage[] = {
> +		OBJECTS_OPTIMIZE_USAGE,
> +		NULL,
> +	};
> +	struct odb_optimize_options optimize_opts = {
> +		.strategy = ODB_OPTIMIZE_GEOMETRIC,
> +	};
> +	struct option opts[] = {
> +		OPT_BIT(0, "auto", &optimize_opts.flags,
> +			N_("only optimize objects as needed"), ODB_OPTIMIZE_AUTO),
> +		OPT_BIT(0, "progress", &optimize_opts.flags,
> +			N_("whether progress should be reported"), ODB_OPTIMIZE_VERBOSE),
> +		OPT_CALLBACK_F(0, "strategy", &optimize_opts, N_("strategy"),
> +			       N_("strategy to use for optimizing objects"),
> +			       PARSE_OPT_NONEG, parse_optimization_strategy),
> +		OPT_END(),
> +	};
> +
> +	argc = parse_options(argc, argv, prefix, opts, objects_optimize_usage, 0);
> +	if (argc)
> +		usage(_("command does not accept positional parameters"));
> +
> +	if ((optimize_opts.flags & ODB_OPTIMIZE_AUTO) &&
> +	    !odb_optimize_required(repo->objects, &optimize_opts))
> +		return 0;
> +
> +	return odb_optimize(repo->objects, &optimize_opts);
> +}
> +
>  int cmd_objects(int argc,
>  		const char **argv,
>  		const char *prefix,
>  		struct repository *repo)
>  {
>  	const char * const objects_usage[] = {
> +		OBJECTS_OPTIMIZE_USAGE,
>  		OBJECTS_PACK_USAGE,
>  		OBJECTS_UNPACK_USAGE,
>  		NULL,
>  	};
>  	parse_opt_subcommand_fn *fn = NULL;
>  	struct option opts[] = {
> +		OPT_SUBCOMMAND("optimize", &fn, cmd_objects_optimize),
>  		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
>  		OPT_SUBCOMMAND("unpack", &fn, cmd_objects_unpack),
>  		OPT_END(),
> diff --git a/t/meson.build b/t/meson.build
> index 1facb8268dc..a10d586d91e 100644
> --- a/t/meson.build
> +++ b/t/meson.build
> @@ -649,6 +649,7 @@ integration_tests = [
>    't5351-unpack-large-objects.sh',
>    't5380-objects-pack.sh',
>    't5381-objects-unpack.sh',
> +  't5382-objects-optimize.sh',
>    't5400-send-pack.sh',
>    't5401-update-hooks.sh',
>    't5402-post-merge-hook.sh',
> diff --git a/t/t5382-objects-optimize.sh b/t/t5382-objects-optimize.sh
> new file mode 100755
> index 00000000000..d3f2ecf4f4c
> --- /dev/null
> +++ b/t/t5382-objects-optimize.sh
> @@ -0,0 +1,104 @@
> +#!/bin/sh
> +
> +test_description='git objects optimize'
> +
> +. ./test-lib.sh
> +. "$TEST_DIRECTORY"/lib-terminal.sh
> +
> +list_all_objects () {
> +	git -C "$1" cat-file --batch-all-objects --batch-check="%(objectname)"
> +}
> +
> +setup_repo () {
> +	git init --initial-branch=main "$1" &&
> +	(
> +		cd "$1" &&
> +
> +		test_commit reachable-optimized &&
> +		git checkout -b unreachable &&
> +		test_commit unreachable-optimized &&
> +		git checkout main &&
> +		git objects optimize &&
> +		git branch -D unreachable &&
> +		git tag -d unreachable-optimized &&
> +		git reflog expire --expire=now --all &&
> +
> +		test_commit reachable-unoptimized &&
> +		echo unreachable-unoptimized >unreachable &&
> +		git hash-object -w unreachable
> +	)
> +}
> +
> +test_expect_success 'positional parameters cause an error' '
> +	test_expect_code 129 git objects optimize foobar 2>err &&
> +	test_grep "does not accept positional parameters" err
> +'
> +
> +test_expect_success 'unknown strategy causes an error' '
> +	test_expect_code 129 git objects optimize --strategy=frotz 2>err &&
> +	test_grep "unknown optimization strategy .frotz." err
> +'
> +
> +test_expect_success 'optimize in empty repository' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects optimize &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +# Tests do not make any assumptions about how exactly the backend optimizes
> +# objects. The only thing we can assert is thus that none of the objects are
> +# lost and that the object database remains intact. The actual maintenance
> +# strategies are exercised in backend-specific test suites.
> +for args in \
> +	"" \
> +	"--strategy=gc" \
> +	"--strategy=geometric" \
> +	"--auto" \
> +	"--auto --strategy=gc" \
> +	"--auto --strategy=geometric"
> +do
> +	test_expect_success "optimize ${args:+$args }retains all objects" '
> +		test_when_finished "rm -rf repo" &&
> +		setup_repo repo &&
> +		list_all_objects repo >expect &&
> +		git -C repo objects optimize $args &&
> +		list_all_objects repo >actual &&
> +		test_cmp expect actual &&
> +		git -C repo fsck
> +	'
> +
> +	test_expect_success "optimize ${args:+$args }can be run repeatedly" '
> +		test_when_finished "rm -rf repo" &&
> +		setup_repo repo &&
> +		list_all_objects repo >expect &&
> +		git -C repo objects optimize $args &&
> +		git -C repo objects optimize $args &&
> +		list_all_objects repo >actual &&
> +		test_cmp expect actual &&
> +		git -C repo fsck
> +	'
> +done
> +
> +test_expect_success TTY 'optimize is quiet by default' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_commit -C repo A &&
> +	test_terminal env GIT_PROGRESS_DELAY=0 \
> +		git -C repo objects optimize >out 2>err &&
> +	test_must_be_empty out &&
> +	test_must_be_empty err
> +'
> +
> +test_expect_success TTY 'optimize --progress shows progress' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_commit -C repo A &&
> +	test_terminal env GIT_PROGRESS_DELAY=0 \
> +		git -C repo objects optimize --progress >out 2>err &&
> +	test_must_be_empty out &&
> +	test_grep "Enumerating objects" err
> +'
> +
> +test_done
>
> -- 
> 2.98.0.rc0.245.g55e557da3a.dirty
>

-- 
Laters,
Toon
