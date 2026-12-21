Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857427;
	b=3CDf9jIMjHWTPoeI+rpmrETqA59tHW2XcasV4lB2b5LUKJgav0e30owe+bRm9Sq1pdhw
	 sckcPWfoS9hQ6vmTHGpvIghLiIW5anhaUnttC3Y3HkoidqqtmplhBvk5ji41uMmo8tOiM
	 bHn1igJSdE+m5pBXWitXqMIhFLUkscWsqUkFV9u13jxGaZhZ/134k+8wLwnKkikwOc1DD
	 tmrjoOUYg8EPLIKaQO2zh7lUfoJDDyOTaX8C0x6DzsA8y1VMKl3OLbS5uYsK6guWe8+EG
	 SkAS2FmX/B8nfXZgaD3M9BHtHAO9ENRe7RzwtX6WYbnLQedNqHNOpjuBAYEB3EYuQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857427;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=soVv+YAxp6eUfg8B7Sj9PEkiizTQ9Ol/1IuP/OvIOm0=;
	b=CZIfJJ9MISWLS9QNS1O/1GXXvjqECJjwxE7nVhoOOrJ0kyVClkKwX4y0WmF2pjbg4b5G
	 ZvKadnoy1qFKd/LuwpKpHa/0um99WzzFS+oSCEmXeTQ4maHoTL6QJGeFOdApTjs8zS0zR
	 fkkt/X301IHFugFOml78X83/97IOUmTR5j4rT5X1ec/N9fje3NEOzgAqQnC67Y/LBMnN7
	 nFe624eK0ETN5/r8fb6yBRHvgO36lsrSwxAfg418DZKyGPc2bIkWd5byTZJSOh6NkNcAg
	 CeAYEZZj46rxYUvtA3VdDBaEOtf/dXLkaw1XiWNHPFQkTkQDNN1tTa0qTMCRr3d61PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JMLlKMMD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QmBEfFb2;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD061606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD061606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JMLlKMMD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QmBEfFb2
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 122B81D00149
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 07:50:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857425;
	 x=1797943825; bh=soVv+YAxp6eUfg8B7Sj9PEkiizTQ9Ol/1IuP/OvIOm0=; b=
	JMLlKMMDPJqsKDDsfJUMZ/CGU0T3Mxa8U1kr114+MHXt3dT0ronrgcaYQvJbdn5o
	PsdrLLW3xxSA1enCBRkgEBeGfoC1SVP7kZftrqOAofwwE6ANWuTyeo3o4Xkjbx96
	gJR4EzxK7IzjFXadQDQ1a06oA8Hlt6Swg8kHHHcrhpsO7GEDw1vvs3oVekkpAnDD
	3pE1KPMoKg1e0jEdznNQEz97I9X60PUCPpuOdtxCjWXh3gRyNv4FajR53H0aJlsV
	XPebAM4lUmTrWb/7S4U6579ONHTZRtZkxo7/tRbilIJDaVevgZhP9aO5PLVTkHRV
	gFh/4cD6IIfUJLcVx8quew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857425; x=
	1797943825; bh=soVv+YAxp6eUfg8B7Sj9PEkiizTQ9Ol/1IuP/OvIOm0=; b=Q
	mBEfFb26QqfRafyQuCUwvESXTO9iTaAn1REv4qwxsa5U/zGobmeHtznK2aNv6A5L
	ABoSphdVPkyqgYxywKEIP9Or96Fqhft70oF/xD3jOx3K/tCwO3Qmj4h3Y6sRTGbG
	fuNjq4xZpDbzJrvGK0AYDc1ryGFgmC0gkhtrB4c6+ASGhKvOQRs6cWy4GzYuafCS
	1y24j7rL36JT1btHZPWvBg55JkkKVp+sFkc0Q+2CYoUpORiDPx5emENieQgqk6QT
	i/qTjkZs7fmxjKt7TtBtmAfb7TCxjCuJ1xQZAGoMmFcHL8GI2gKhR0e1ADsyHb5P
	IQZa//unf6CuGDoc1Pyww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857425; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pZ0FmLKYTiMzREFZdNaEk6JER28q66ytwCoVBuCeFvsUypW
	DyjBnO/82886w4Cw8Fd3MGi08N+ChQAuADoAr89sz7vKAKvJz/ujgp6ZNGDBVh+I
	gv8maGxWVfBnLne7kRO/vkgNC3oZYdzpEQ765THTqAf1F2v3+IiMv3f5t0M8hme4
	tQe+a4YUjI/OC6IP3/BduNpr44DLJE6WbKjgnQmhGCq+2nzL5SRJMe4isbFPDqCE
	0GCAzDH5nDBuyGk7JqkR/wJhzTFWFZTKLig7vUJxLqf5ir0rtRI9cn/1mbIKNgFQ
	obkD6zSYxmXMzpRBGPRQhKwYngOidk5NnS7y4Gw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:o+X8mZSCwPi6hHFHIPT6Riu9AD5mCgRBhg15g5A5bxs=:pFZH9ROvLLMm6wgMv1L6QuizwD5nm2Kf8FhdyvKOhyY=;
X-ME-Sender: <xms:kSApa9KIY0VHb4d5-zCeioVSn2aWXuEmk0VUCavxrGHkyxiBV6ZP0w>
    <xme:kSApawnlt-dq2IiFq-d3BvFPiXIqxGX_CzXX2MRJPMm3mmQxX86XJYalTV_580W1d
    GgptPV_wmRs9epGOOtnHydgTjvNfetZLg62gDX-ZZRJR3VpdVESt4A>
X-ME-Received: <xmr:kSApazGj3AfIbR7YFw9YsaTSi9m6vwfQ-ATrMiT58OlXT_7qsGgrzw>
X-ME-Proxy-Cause: dmFkZTGEL58F0jTPClTtdq9vJA9/IulQ6tqNACSQ42PAc8zn9b68+TVexfutujg38APJO/
    LibnpRWFP7iUcz1NDXjkhYuZx4pyW2ZIvOpXX+bEtwU4pvYhyj16JhEbSO03bAi9WSxpdb
    JlCAAww2lesleoSHxLeYdwj5Q5sHIPqIZQrvXMvRmjqB0doyLAGFgXWVgHq9Xgsez1vQXV
    ptsLah+YbI8pAxT63tcmav94ozDp3CC7D3JRLh7cBqVhhRbHXb6Omnn8gI7hRiSm0i5Ext
    39Q9LKPGOcyFi31EwNAMSbDuJ8/ZmnutDVLmRW54J5g98jXatpdz5X2UxhqoNM4WLd6JRh
    2E79xYrAUcGIR6VQy7TOZ4PczQh09IZ0UTXiAX3NjoUHUygYB75FTY4Cqa42oBpb32fhn5
    gRzgxxK/Nachc3p5i6N8sLdyynCkm6LCgahGEPn78smf6jeLHbXt8DF92/9W9X9HWtn4wo
    TEFCkPOhG7xAHcwKe75a2L4iH9opybbc04yOWXYxWePZV2fXzm6jAHUrE7w924WSw2VSF9
    ZjEk43J/N5qwoDMdbXW5rxngLUyryoO5XXpef/gESBiNt+t4M5up0XNZHSUjxC8i9e7ZyT
    nvK5yAO22/dofoGZ8Y+6P8j7qY5gJ6bnAiDkfY8z4quTnpZukYW/dkw8dRhg
X-ME-Proxy: <xmx:kSApa4EFhmsg4LxqNgTf8Qe8JEwk7y10yBum4fgqlx8vF5MISf2ZuA>
    <xmx:kSApa4O5T4yz26s_y5TkcmYG9hWO-CFEAXnq8b79uYDTw_5piUPyzg>
    <xmx:kSApa_Ev8wdQqPh9jZCiUdZBlTwmoaRdSnqr7xniC7NYZyP5s-ZUbw>
    <xmx:kSApa3P5nH3nx7x41utJNTCr8MrG2e1qThwUUOQNCEJ5896rsMNG3A>
    <xmx:kSApaxNdrtLd0Y9mWBcpWxIBO8-lVYf2y0i88kW46yZge8vGLQC1MUSE>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:24 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 19834a29 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:24 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:57 +0100
Subject: [PATCH v3 8/9] builtin/objects: introduce command to optimize
 objects
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-pks-objects-builtin-v3-8-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Over the last couple years, we have significantly changed how object
databases are getting optimized. Historically, this job was the
responsibility of git-gc(1), but we have eventually moved away from that
tool towards git-maintenance(1). Initially, git-maintenance(1) was
merely a thin wrapper around git-gc(1), but we also changed that
recently so that we by default execute fine-grained tasks, which has
essentially deprecated git-gc(1).

The other big shift is that we have moved the maintenance strategies
into the object database layers themselves. So instead of executing the
likes of git-repack(1), git-prune(1) and git-prune-packed(1) directly,
we now ask the object database backend to perform the optimizations
given a specific strategy. This allows alternative backends to have
their own maintenance strategies.

But there is still no easy way to execute those maintenance strategies
as standalone tasks:

  - The "gc" strategy can be invoked by executing git-gc(1), but that
    will also trigger all kinds of other optimizations that the user may
    not want to perform.

  - The "geometric" strategy can be invoked by executing `git
    maintenance run --task=geometric-repack`, but that's not exactly
    discoverable.

Introduce a new `git objects optimize` subcommand that allows the user
to perform optimizations of the object database directly in a backend
agnostic way. This essentially mirrors the same subcommand that we
already have in git-refs(1).

Arguably, we should also expose the "incremental-repack" task that
git-maintenance(1) knows about. But we haven't yet wired up that
strategy via `odb_optimize()`, so this is left for a future patch
series.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/git-objects.adoc |  33 +++++++++++++
 builtin/objects.c              |  66 +++++++++++++++++++++++++
 t/meson.build                  |   1 +
 t/t5382-objects-optimize.sh    | 109 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 209 insertions(+)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 1af5978f9e6..8bd30214602 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -8,6 +8,7 @@ git-objects - Low-level access to objects
 SYNOPSIS
 --------
 [synopsis]
+git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]
 git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
 		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
@@ -21,6 +22,11 @@ This command provides low-level access to objects.
 COMMANDS
 --------
 
+`optimize`::
+	Optimize the object database to improve repository performance and
+	reduce disk usage. How exactly objects are optimized depends on the
+	object database backend and on the chosen strategy.
+
 `pack`::
 	Generate a packfile from the object database and write it to the
 	standard output stream. The boundary of the object graph that shall be
@@ -54,6 +60,33 @@ It is up to the backend to decide how the unpacked objects are stored.
 OPTIONS
 -------
 
+The following options are understood by the `optimize` subcommand:
+
+`--strategy=(gc|geometric)`::
+	The strategy used to optimize objects. How the strategy is interpreted
+	depends on the object database backend and may change in the future.
+	Defaults to `geometric`.
++
+--
+`gc`;;
+	Perform the optimization as git-gc(1) would. This strategy typically
+	leads to regular full repacks and is thus generally not recommended.
+`geometric`;;
+	Perform the optimization by maintaining a geometric sequence. This
+	strategy leads to less frequent full repacks while still maintaining a
+	well-optimized database. It is generally recommended over `gc`.
+--
+
+`--auto`::
+	Let the object database backend decide whether and to what extent
+	objects need to be optimized based on the current state. The backend
+	may optimize fewer objects than it would without this option, or not
+	optimize any objects at all.
+
+`--progress`::
+`--no-progress`::
+	Report progress on standard error. By default, progress is reported.
+
 The following options are understood by the `pack` subcommand:
 
 `--progress[=(none|standard|verbose)]`::
diff --git a/builtin/objects.c b/builtin/objects.c
index 85323a2d03a..f40348f7a32 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -20,6 +20,9 @@
 #define OBJECTS_UNPACK_USAGE \
 	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
 
+#define OBJECTS_OPTIMIZE_USAGE \
+	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -245,18 +248,81 @@ static int cmd_objects_unpack(int argc,
 	return ret;
 }
 
+static int parse_optimization_strategy(const struct option *opt,
+				       const char *value, int unset)
+{
+	struct odb_optimize_options *opts = opt->value;
+
+	BUG_ON_OPT_NEG(unset);
+
+	if (!strcmp(value, "gc")) {
+		opts->strategy = ODB_OPTIMIZE_GC;
+	} else if (!strcmp(value, "geometric")) {
+		opts->strategy = ODB_OPTIMIZE_GEOMETRIC;
+	} else {
+		return error(_("unknown optimization strategy '%s'"), value);
+	}
+
+	return 0;
+}
+
+static int cmd_objects_optimize(int argc,
+				const char **argv,
+				const char *prefix,
+				struct repository *repo)
+{
+	const char * const objects_optimize_usage[] = {
+		OBJECTS_OPTIMIZE_USAGE,
+		NULL,
+	};
+	struct odb_optimize_options optimize_opts;
+	struct option opts[] = {
+		OPT_BIT(0, "auto", &optimize_opts.flags,
+			N_("only optimize objects as needed"), ODB_OPTIMIZE_AUTO),
+		OPT_BIT(0, "progress", &optimize_opts.flags,
+			N_("whether progress should be reported"), ODB_OPTIMIZE_VERBOSE),
+		OPT_CALLBACK_F(0, "strategy", &optimize_opts, N_("strategy"),
+			       N_("strategy to use for optimizing objects"),
+			       PARSE_OPT_NONEG, parse_optimization_strategy),
+		OPT_END(),
+	};
+	int ret;
+
+	odb_optimize_options_init(&optimize_opts, repo);
+	optimize_opts.flags = ODB_OPTIMIZE_VERBOSE;
+	optimize_opts.strategy = ODB_OPTIMIZE_GEOMETRIC;
+
+	argc = parse_options(argc, argv, prefix, opts, objects_optimize_usage, 0);
+	if (argc)
+		usage(_("command does not accept positional parameters"));
+
+	if ((optimize_opts.flags & ODB_OPTIMIZE_AUTO) &&
+	    !odb_optimize_required(repo->objects, &optimize_opts)) {
+		ret = 0;
+		goto out;
+	}
+
+	ret = odb_optimize(repo->objects, &optimize_opts);
+
+out:
+	odb_optimize_options_release(&optimize_opts);
+	return ret;
+}
+
 int cmd_objects(int argc,
 		const char **argv,
 		const char *prefix,
 		struct repository *repo)
 {
 	const char * const objects_usage[] = {
+		OBJECTS_OPTIMIZE_USAGE,
 		OBJECTS_PACK_USAGE,
 		OBJECTS_UNPACK_USAGE,
 		NULL,
 	};
 	parse_opt_subcommand_fn *fn = NULL;
 	struct option opts[] = {
+		OPT_SUBCOMMAND("optimize", &fn, cmd_objects_optimize),
 		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
 		OPT_SUBCOMMAND("unpack", &fn, cmd_objects_unpack),
 		OPT_END(),
diff --git a/t/meson.build b/t/meson.build
index 1facb8268dc..a10d586d91e 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -649,6 +649,7 @@ integration_tests = [
   't5351-unpack-large-objects.sh',
   't5380-objects-pack.sh',
   't5381-objects-unpack.sh',
+  't5382-objects-optimize.sh',
   't5400-send-pack.sh',
   't5401-update-hooks.sh',
   't5402-post-merge-hook.sh',
diff --git a/t/t5382-objects-optimize.sh b/t/t5382-objects-optimize.sh
new file mode 100755
index 00000000000..c03f4b6e01f
--- /dev/null
+++ b/t/t5382-objects-optimize.sh
@@ -0,0 +1,109 @@
+#!/bin/sh
+
+test_description='git objects optimize'
+
+. ./test-lib.sh
+. "$TEST_DIRECTORY"/lib-terminal.sh
+
+list_all_objects () {
+	git -C "$1" cat-file --batch-all-objects --batch-check="%(objectname)"
+}
+
+setup_repo () {
+	git init --initial-branch=main "$1" &&
+	(
+		cd "$1" &&
+
+		test_commit reachable-optimized &&
+		git checkout -b unreachable &&
+		test_commit unreachable-optimized &&
+		git checkout main &&
+		git objects optimize &&
+		git branch -D unreachable &&
+		git tag -d unreachable-optimized &&
+		git reflog expire --expire=now --all &&
+
+		test_commit reachable-unoptimized &&
+		echo unreachable-unoptimized >unreachable &&
+		git hash-object -w unreachable
+	)
+}
+
+test_expect_success 'positional parameters cause an error' '
+	test_expect_code 129 git objects optimize foobar 2>err &&
+	test_grep "does not accept positional parameters" err
+'
+
+test_expect_success 'unknown strategy causes an error' '
+	test_expect_code 129 git objects optimize --strategy=frotz 2>err &&
+	test_grep "unknown optimization strategy .frotz." err
+'
+
+test_expect_success 'optimize in empty repository' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects optimize &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+# Tests do not make any assumptions about how exactly the backend optimizes
+# objects. The only thing we can assert is thus that none of the objects are
+# lost and that the object database remains intact. The actual maintenance
+# strategies are exercised in backend-specific test suites.
+for args in \
+	"" \
+	"--strategy=gc" \
+	"--strategy=geometric" \
+	"--auto" \
+	"--auto --strategy=gc" \
+	"--auto --strategy=geometric"
+do
+	test_expect_success "optimize ${args:+$args }retains all objects" '
+		test_when_finished "rm -rf repo" &&
+		setup_repo repo &&
+		list_all_objects repo >expect &&
+		git -C repo objects optimize $args &&
+		list_all_objects repo >actual &&
+		test_cmp expect actual &&
+		git -C repo fsck
+	'
+
+	test_expect_success "optimize ${args:+$args }can be run repeatedly" '
+		test_when_finished "rm -rf repo" &&
+		setup_repo repo &&
+		list_all_objects repo >expect &&
+		git -C repo objects optimize $args &&
+		git -C repo objects optimize $args &&
+		list_all_objects repo >actual &&
+		test_cmp expect actual &&
+		git -C repo fsck
+	'
+done
+
+setup_unoptimized_repo () {
+	test_when_finished rm -rf "$1" &&
+	git init "$1" &&
+	git -C "$1" config set maintenance.auto false &&
+	test_commit -C "$1" A &&
+	test_commit -C "$1" B &&
+	test_commit -C "$1" C
+}
+
+test_expect_success TTY 'optimize shows progress by default' '
+	setup_unoptimized_repo repo &&
+	test_terminal env GIT_PROGRESS_DELAY=0 \
+		git -C repo objects optimize >out 2>err &&
+	test_must_be_empty out &&
+	test_grep "Enumerating objects" err
+'
+
+test_expect_success TTY 'optimize is quiet with --no-progress' '
+	setup_unoptimized_repo repo &&
+	test_terminal env GIT_PROGRESS_DELAY=0 \
+		git -C repo objects optimize --no-progress >out 2>err &&
+	test_must_be_empty out &&
+	test_must_be_empty err
+'
+
+test_done

-- 
2.98.0.rc2.307.g244b56dba8.dirty

