Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003029;
	b=AE+Saho2/8/xl7cDU7MaM1FbrZcjriSNVFwrBAaDI6x/wrpM7c0AsbkderqKyYv66dRy
	 TiOWDg1tCmHySLGMYwxe9cSBL0VTTH/YmIVwibkK+NBaRllird2n+vN1nQ7jY4+yMBcKq
	 MBBW3YWN0tlnovVYImyDI70WSeatVcFRCz+G2XkzlJSRptvpkSqRQd40lA3MIO9rqE2Oc
	 HNMBzfKpshV5tgCANl7rqrcK+XAUlE9ArBJ8oWB9RkHB+N/0buP/k9RDmWZwRF5teOAf2
	 zSO5ddGx0JbB9v/0eqxBq/2EJDD0ubS6tmdgWj/ciqJzKwDoyuIGkbztV1avAQoJaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003029;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ucZmGCzvIWk+C5USJqyChnvZFxIDsDE+STvEyNp1a+E=;
	b=FcnizVSIS2J/wpENJctdAcZRQBs7a1GGJjvOi7qxNPAvepWMKC5ELIOGmiLTvDRE5Zz+
	 d2GoE3BCcyJr2x2tq22Vj8wl1xZ3nxbOgH8i5ledSI6lzwHoAZcCrzmUeFFnh8lrgoMV5
	 fFoF1RF4FprduKmjUG92ziH/B1sDpX0VchKDaiqXBgQ9/crb+BvdJCbNyIgMaUu8izpd2
	 4ZYLProlRhesrwNUZv1yzabzhp6kv3FuwlkW+6AR3cYNdsUg6psxvwBezI9LXAxuYxoQ3
	 3eb29AdKA/UicvqxVixpOs1fjFVJzlKJ84H8SpGVWj7ugqrtWnWCBWKRUxeatpdTRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b="Dgrvc/05";
	arc=none smtp.remote-ip=91.218.175.55
Received: from mta0.migadu.com (out-55.mta0.migadu.com [91.218.175.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C36606A335
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C36606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=Dgrvc/05
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8i/a2mkLD7T+MW49+DOmGhSlaLHcqYIRM3RPCGcvK+0=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797003026; v=1; x=1797607826;
 b=Dgrvc/056o13d2JagD9uxDT2BT+ar+m3HBBI1TDTgDQvAeuLafBjzmUcFvBIkwGXE4hrV8+f
 XGDVTb2r8Gr0YVYdH+t/VjSk5sF0PoeDA9abde0f4nNFHzZlQvf/kiTY92yixd6m9nMTum+pwoE
 5JXwXEUter5mluKP+k9DKx7A=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d4733c3068a9b49b;
	Fri, 11 Dec 2026 15:30:25 +0000
X-Mizu-Trace-ID: d4733c3068a9b49b
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH 5/8] builtin/objects: introduce command to unpack objects
In-Reply-To: <20261204-pks-objects-builtin-v1-5-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-5-155ec19bdbae@pks.im>
Date: Fri, 11 Dec 2026 16:30:19 +0100
Message-ID: <87mrqbrg1g.fsf@dev.null.iotcl.com.invalid>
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

> Same as in the preceding commit, backends need to be able to ingest
> packfiles regardless of whether or not they use packfiles on the storage
> layer because we use those on the transport layer. There are two ways to
> do that manually:
>
>   - The user can call git-unpack-objects(1) on the packfile, but that
>     command has the connotation that it will explode a packfile into
>     loose objects for the "files" backend. It's thus not an efficient
>     way to ingest large packfiles with many objects, and its semantics
>     are not a good fit for alternative object database backends.
>
>   - The user can use git-index-pack(1) and ensure that the packfile is
>     installed into the repository's objects directory. But of course,
>     this requires the user to know where the backend stores its packs in
>     the first place, if it even stores packs in the first place.
>
> So neither of those two commands are a good fit to generically absorb a
> packfile into an arbitrary object database backend.
>
> Introduce a new `git objects unpack` subcommand that plugs this gap.
> This subcommand is essentially a thin wrapper around an object database
> transaction. Consequently, this is an all-or-nothing command: when the
> packfile was ingested successfully then it will become visible after we
> have committed the transaction. Otherwise, we'll discard the transaction
> and none of the packfile's objects will be visible.
>
> In contrast to git-unpack-objects(1), this also means that we won't
> explode objects into loose objects. Ultimately though, it is up to the
> backend to decide how exactly to store the objects, and the added docs
> intentionally document this as implementation-defined.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  Documentation/git-objects.adoc |  34 ++++++
>  builtin/objects.c              |  67 ++++++++++++
>  t/meson.build                  |   1 +
>  t/t5381-objects-unpack.sh      | 237 +++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 339 insertions(+)
>
> diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
> index 32569627055..2795cb960c8 100644
> --- a/Documentation/git-objects.adoc
> +++ b/Documentation/git-objects.adoc
> @@ -11,6 +11,7 @@ SYNOPSIS
>  git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
>  		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
>  		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
> +git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]
>  
>  DESCRIPTION
>  -----------
> @@ -39,6 +40,17 @@ COMMANDS
>  With `--no-walk`, each line instead names a single object that shall be packed.
>  It is not valid to specify any edges in this case.
>  
> +`unpack`::
> +	Read a packfile from the standard input and write all of its objects
> +	into the object database. The packfile may be thin, in which case the
> +	objects it omits must already exist in the object database.
> ++
> +The objects only become available once the whole packfile has been processed
> +successfully. If the command fails, none of the objects will have been
> +written.
> ++
> +It is up to the backend to decide how the unpacked objects are stored.
> +
>  OPTIONS
>  -------
>  
> @@ -97,6 +109,28 @@ self-contained property.
>  	contains exactly those objects that the given revisions resolve to.
>  	Defaults to `--walk`.
>  
> +The following options are understood by the `unpack` subcommand:
> +
> +`--verify`::
> +	Verify that the objects contained in the packfile are well-formed and
> +	that all objects they refer to exist, either in the packfile itself or
> +	in the object database. If any of the objects is found to be malformed
> +	or refers to a missing object the command fails and none of the objects
> +	are written. By default, objects are not verified.
> +
> +`-n`::
> +`--dry-run`::
> +	Check the packfile without making any of its objects available in the
> +	object database. The packfile is processed in the same way as it would
> +	be without this option, including any checks requested via `--verify`,
> +	so the command fails in the same situations. The backend may
> +	temporarily store the objects while processing the packfile.
> +
> +`--max-input-size=<size>`::
> +	Fail if the packfile is larger than _<size>_ bytes. The size may be
> +	given with a `k`, `m` or `g` suffix. A value of `0`, which is the
> +	default, means that there is no limit.

In contrary to some other subcommands, this one doesn't have a
`--progress` option. Is that on purpose?

> +
>  GIT
>  ---
>  Part of the linkgit:git[1] suite
> diff --git a/builtin/objects.c b/builtin/objects.c
> index fc2a9759da6..48b2198c8c4 100644
> --- a/builtin/objects.c
> +++ b/builtin/objects.c
> @@ -5,6 +5,7 @@
>  #include "list-objects-filter-options.h"
>  #include "object-name.h"
>  #include "odb.h"
> +#include "odb/transaction.h"
>  #include "oid-array.h"
>  #include "parse-options.h"
>  #include "replace-object.h"
> @@ -15,6 +16,9 @@
>  	   "                 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]\n" \
>  	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
>  
> +#define OBJECTS_UNPACK_USAGE \
> +	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
> +
>  static void read_pack_boundaries(struct repository *repo,
>  				 struct odb_generate_pack_options *opts)
>  {
> @@ -179,6 +183,67 @@ static int cmd_objects_pack(int argc,
>  	return ret;
>  }
>  
> +static int cmd_objects_unpack(int argc,
> +			      const char **argv,
> +			      const char *prefix,
> +			      struct repository *repo)
> +{
> +	const char * const objects_unpack_usage[] = {
> +		OBJECTS_UNPACK_USAGE,
> +		NULL,
> +	};
> +	struct odb_transaction_write_pack_opts write_pack_opts = {
> +		.fsck_msg_types = "",
> +	};
> +	int dry_run = 0;
> +	struct option opts[] = {
> +		OPT_BOOL(0, "verify", &write_pack_opts.fsck_objects,
> +			 N_("whether to verify unpacked objects")),
> +		OPT__DRY_RUN(&dry_run,
> +			     N_("check the packfile without writing any objects")),
> +		OPT_INTEGER(0, "max-input-size", &write_pack_opts.max_input_size,
> +			    N_("maximum size of the packfile in bytes")),
> +		OPT_END(),
> +	};
> +	struct strbuf errbuf = STRBUF_INIT;
> +	struct odb_transaction *tx = NULL;
> +	int ret;
> +
> +	argc = parse_options(argc, argv, prefix, opts, objects_unpack_usage, 0);
> +	if (argc)
> +		usage(_("command does not accept positional parameters"));
> +
> +	if (write_pack_opts.max_input_size < 0)
> +		die(_("value for '%s' cannot be negative"), "--max-input-size");
> +
> +	ret = odb_transaction_begin(repo->objects, &tx, 0);
> +	if (ret < 0)
> +		goto out;
> +
> +	ret = odb_transaction_write_pack(tx, 0, &errbuf, &write_pack_opts);
> +	if (ret < 0) {
> +		error(_("could not unpack objects: %s"), errbuf.buf);
> +		goto out;
> +	}
> +
> +	/*
> +	 * In dry-run mode we have fully ingested and checked the packfile by
> +	 * now, but we never commit the transaction. Its objects are thus
> +	 * discarded when the transaction is finalized.
> +	 */
> +	if (!dry_run) {
> +		odb_transaction_commit_and_finalize_or_die(tx);
> +		tx = NULL;
> +	}
> +
> +	ret = 0;
> +
> +out:
> +	odb_transaction_finalize(tx);
> +	strbuf_release(&errbuf);
> +	return ret;
> +}
> +
>  int cmd_objects(int argc,
>  		const char **argv,
>  		const char *prefix,
> @@ -186,11 +251,13 @@ int cmd_objects(int argc,
>  {
>  	const char * const objects_usage[] = {
>  		OBJECTS_PACK_USAGE,
> +		OBJECTS_UNPACK_USAGE,
>  		NULL,
>  	};
>  	parse_opt_subcommand_fn *fn = NULL;
>  	struct option opts[] = {
>  		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
> +		OPT_SUBCOMMAND("unpack", &fn, cmd_objects_unpack),
>  		OPT_END(),
>  	};
>  
> diff --git a/t/meson.build b/t/meson.build
> index 7e270f8457c..1facb8268dc 100644
> --- a/t/meson.build
> +++ b/t/meson.build
> @@ -648,6 +648,7 @@ integration_tests = [
>    't5335-compact-multi-pack-index.sh',
>    't5351-unpack-large-objects.sh',
>    't5380-objects-pack.sh',
> +  't5381-objects-unpack.sh',
>    't5400-send-pack.sh',
>    't5401-update-hooks.sh',
>    't5402-post-merge-hook.sh',
> diff --git a/t/t5381-objects-unpack.sh b/t/t5381-objects-unpack.sh
> new file mode 100755
> index 00000000000..cc342208603
> --- /dev/null
> +++ b/t/t5381-objects-unpack.sh
> @@ -0,0 +1,237 @@
> +#!/bin/sh
> +
> +test_description='git objects unpack'
> +
> +. ./test-lib.sh
> +
> +list_all_objects () {
> +	git -C "$1" cat-file --batch-all-objects --batch-check="%(objectname)"
> +}
> +
> +test_expect_success 'setup' '
> +	git init src &&
> +	(
> +		cd src &&
> +
> +		test_seq 1 1000 >file &&
> +		git add file &&
> +		git commit -m base &&
> +		git tag base &&
> +
> +		echo 1001 >>file &&
> +		git add file &&
> +		git commit -m tip &&
> +		git tag tip &&
> +
> +		git rev-list --objects --no-object-names base >objects.raw &&
> +		sort <objects.raw >../base.objects &&
> +		git rev-list --objects --no-object-names tip >objects.raw &&
> +		sort <objects.raw >../tip.objects &&
> +
> +		git objects pack >../base.pack <<-\EOF &&
> +		base
> +		EOF
> +
> +		git objects pack >../tip.pack <<-\EOF &&
> +		tip
> +		EOF
> +
> +		git objects pack >../incomplete.pack <<-\EOF &&
> +		tip
> +		^base
> +		EOF
> +
> +		git objects pack --thin >../thin.pack <<-\EOF &&
> +		tip
> +		^base
> +		EOF
> +		test_must_fail git index-pack --stdin <../thin.pack &&
> +
> +		tree=$(git rev-parse "tip^{tree}") &&
> +		cat >malformed-commit <<-EOF &&
> +		tree $tree
> +
> +		This commit is missing its author and committer.
> +		EOF
> +		malformed=$(git hash-object -t commit -w --literally malformed-commit) &&
> +		echo "$malformed" >../malformed.oid &&
> +		git objects pack --progress=none >../malformed.pack <<-EOF
> +		$malformed
> +		EOF
> +	)
> +'
> +
> +test_expect_success 'positional parameters cause an error' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_expect_code 129 git -C repo objects unpack tip.pack 2>err <tip.pack &&
> +	test_grep "does not accept positional parameters" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack with empty input fails' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_must_fail git -C repo objects unpack </dev/null 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack with garbage input fails' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	echo "this is not a packfile" >garbage.pack &&
> +	test_must_fail git -C repo objects unpack <garbage.pack 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack with truncated pack fails' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_copy_bytes $(($(test_file_size tip.pack) / 2)) <tip.pack >repo/truncated.pack &&
> +	test_must_fail git -C repo objects unpack <repo/truncated.pack 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack into empty repository' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <tip.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual &&
> +	git -C src cat-file blob tip:file >expect &&
> +	git -C repo cat-file blob "$(git -C src rev-parse tip:file)" >actual &&
> +	test_cmp expect actual
> +'
> +
> +test_expect_success 'unpack adds to already-existing objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <base.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp base.objects actual &&
> +	git -C repo objects unpack <tip.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual
> +'
> +
> +test_expect_success 'unpack of already-existing objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <tip.pack &&
> +	git -C repo objects unpack <tip.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual
> +'
> +
> +test_expect_success 'unpack completes thin pack' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <base.pack &&
> +	git -C repo objects unpack <thin.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual &&
> +	git -C src cat-file blob tip:file >expect &&
> +	git -C repo cat-file blob "$(git -C src rev-parse tip:file)" >actual &&
> +	test_cmp expect actual
> +'
> +
> +test_expect_success 'unpack of thin pack with missing base fails' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_must_fail git -C repo objects unpack <thin.pack 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack accepts malformed objects by default' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <malformed.pack &&
> +	git -C repo cat-file -e "$(cat malformed.oid)"
> +'
> +
> +test_expect_success 'unpack --verify rejects malformed objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_must_fail git -C repo objects unpack --verify <malformed.pack 2>err &&
> +	test_grep "missingAuthor" err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack --verify accepts well-formed objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack --verify <tip.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual
> +'
> +
> +test_expect_success 'unpack --verify rejects objects with missing links' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_must_fail git -C repo objects unpack --verify <incomplete.pack 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack --dry-run does not write objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	find repo -type f | sort >files.before &&
> +	git -C repo objects unpack --dry-run <tip.pack &&
> +	find repo -type f | sort >files.after &&
> +	test_cmp files.before files.after
> +'
> +
> +test_expect_success 'unpack --dry-run does not change already-existing objects' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	git -C repo objects unpack <base.pack &&
> +	find repo -type f | sort >files.before &&
> +	git -C repo objects unpack --dry-run <thin.pack &&
> +	find repo -type f | sort >files.after &&
> +	test_cmp files.before files.after
> +'
> +
> +test_expect_success 'unpack --dry-run with truncated pack fails' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	test_copy_bytes $(($(test_file_size tip.pack) / 2)) <tip.pack >repo/truncated.pack &&
> +	test_must_fail git -C repo objects unpack --dry-run <repo/truncated.pack 2>err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack --max-input-size rejects packs exceeding the limit' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	size=$(test_file_size tip.pack) &&
> +	test_must_fail git -C repo objects unpack --max-input-size=$((size - 1)) <tip.pack 2>err &&
> +	test_grep "pack exceeds maximum allowed size" err &&
> +	test_grep "could not unpack objects" err &&
> +	list_all_objects repo >actual &&
> +	test_must_be_empty actual
> +'
> +
> +test_expect_success 'unpack --max-input-size accepts packs within the limit' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	size=$(test_file_size tip.pack) &&
> +	git -C repo objects unpack --max-input-size=$size <tip.pack &&
> +	list_all_objects repo >actual &&
> +	test_cmp tip.objects actual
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
