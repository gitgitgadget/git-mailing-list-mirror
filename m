Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399494;
	b=QXvnp3p5938AphN750UvwbApb0HU7BWsmBBhMLFxcNmHK4ebpX/7fgNjbNE5By+4keuo
	 BjwakzRN9+3VcSQjAzhg8X1J0hsJLUergeurvj+kcc+B89Qshq8dyTw86MANWnPDdEtbv
	 XOf+r97ZQ6NuHXbbNfXBq2+THydtp+yJNWdNO/fj3v+jBo4M21RsNfbqra5WVTV3e2O5I
	 tNs65URsgzLkiNVsv1tXRzvQNm/seaHE/UHk5sdFqszL0MauB0/YRw4x1cxuOkyfPWrrr
	 B7ipqQjPgfhbUcLilY8RyQLV+TEIIBSQGXDcL2OjtwwgNBNewq2BZtrfC0R/MPjPsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399494;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=QKJFG4IERWaflinIBYgNij+uy2MoGvJCO5JIyreSIdc=;
	b=MD8QUxQkQWX6hrwFHVdc3oWm1IKVNLKOUPBHSXzR/snPt1b2POEI66E2YfDCi+SZ5Hla
	 czCb0fj5Sp5quXqqe/GB30NuX87DLsFogZPmdgfzycApdOSOwTEfT+/ENMJqh7O2CwObh
	 tDTN3nPaxMW7JxStbfgQMT4GFnF85eu4rI8k8hddh6s6Llg7CUXhV3iUNn15rOBBjPNqR
	 Z4jobVFZI9mi8NKxGu/quVZb/P2xJ4ZJTSlHzMWx4/QSjPVEHXD9nPOZP4vqrkgBkcXHJ
	 L8TJ/jOEekjCh85PZsV0b2xEBwicWxSaeFGGNZFpFz/tZiZidEs9zb6NwFvRZMGigog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=YRLGazDg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0pSYqh+O;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AD8606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=YRLGazDg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0pSYqh+O
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C93F81400152
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 10:51:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399492;
	 x=1796485892; bh=QKJFG4IERWaflinIBYgNij+uy2MoGvJCO5JIyreSIdc=; b=
	YRLGazDgp2YkhOFDeEAwNV4NjkX+AiovBkZqKInJ1jE5O53iA6yNxb6Ycr/+4gyl
	easO2Vby6cC2Nx3ZWSST/N387RnMGqGRHrV845Gerngz41oTqnEEFmpITp88XJC0
	Y9tLq9wq33eZa5vz52BEXut8x02a6+/6zL54FfSDQ7EEQCfVzFpD9Ozg3IOHzz0n
	S1zLX3bqMnqKu+3bmZxEt7QBE7AdOoA6y2xd0LC43LtGz1aYDZj9w6VOc79C50w3
	SUmC3Kq9vZKrC4bHl/qDXCmsj1tiviB/oi/qMDdzEL4D4U6sXqbSw5Nxy8fe0Yts
	6/03pwHN02A/zPS1NXDF9g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399492; x=
	1796485892; bh=QKJFG4IERWaflinIBYgNij+uy2MoGvJCO5JIyreSIdc=; b=0
	pSYqh+O+dFeCHBntAdGz9rJMJhSxDwfKIq1ECWb3iWuSZMqOTEGY5UXHoyyFoyiE
	tgWrONUgOpSAxv+92h0SzMBPqb7g50jqJ8CZKSkhsv9Y1qtxrwHW5Blva6pih8Uy
	DRJYZ3d2LSGHn7fxueFnWn2+vRLucevkV3Wegj2IIiVYV9fk0B//f7p/B7yYevIM
	MlYUrNcDEeP0kYfuLI0gNtuawy5KlvFALXwz0AAMznS8GxhWgS01rHJJSK6gxxTx
	b4mlqrxvFMzTGSE4SZKFogWBBGSmrWfhngl+PRp5O9QFKzeaIaE3kybZL2awbuiF
	k3RhwxDtWNiNgukXIFCzA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399492; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:juS7Qh12b+ymis3CieOk+d8gxz8Ejb6hq36b+/nzH4IoKFn
	UpnTiHgPyehKt/EvMX6AoHzfi/GAASitR3tulk6aHYFWoXW1QXk3NazYc2iKRCzX
	AtkBihsbGzNuYQRQpUMNFUV1It57gxmpMN9r1nR2giH3PkvI0I+U/Smwo9nOfodK
	SePrQt218bSAMmSwPeq5pGlsWiFUcJRxcn7grr2a+WvTa5/k6Ho/bGDQh87k8Wxg
	kUCGycfzxbAfoYQu1NelSD5epLMgHvVHaeS5xftUFC7LfT1lszeiByhUEsW/Zl+N
	S1XdjGL4tsqkB2jcZlytlfJpuPZJZ4KQvkMvBkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tSBEL4otzpDp34lk9I3c6+YrJ55fHki/nO4/dYp1mQQ=:2doXqMpuq8MFpC7bPPf+NFhCbl8eEIfODiNT39Cdfsw=;
X-ME-Sender: <xms:hOESa2eTq9MAIhj4yhDBKb5dcUjeL4mDWihWtZSVS1ugPgiuwGfTkw>
    <xme:hOESa3JhECK4jU4Mt9wJbi1MePEziBk-YTbfEP49iQMPjQ_DYlsbSQXybjFRx9qCh
    xXE3_Z_hGMLmRbiARcW99pU1xl7CIK2qXN5tY_JCDEmvQ0b5xN5_w>
X-ME-Received: <xmr:hOESa9JUwGURLImbfg_Va2E8-Dd0qAXaQ957DsbgroG5f5v_EmHFV2pRh8DxwwNpTEIY6g>
X-ME-Proxy-Cause: dmFkZTFuRdIQmWKJxVqXcFT2mDFsxx/Cd0pNjdGejAUYkZsN4UxabEA/SkSEDDL6Izmxgh
    K0Pakjj4FwRwuRjVPFPM9xTekI9dAGW7/Vr3FseyndyKDHSObwp+knJxz/HdfILX6j+S5M
    3S1Gc8bhjyk1qaxF2qpUHeZtMPC8JBWZGo+9b4ttOEKzjU7jzpXuSoupI5xnjEmCMVQsVr
    RbcXneMNdjloMNpnBJXlLZrUs+rL3LH0q/wzSq9L2DQAIEm16znMcCODeSdRmHEHfzEuN1
    wTNE7/i/TeshJ2Yf31PVIdv595nuwfQ0uh3PYvjPjkHLQYgyfRHytnkkrT6Rz6/PAFgiD5
    xfclxaZyY11cHU9b4mv/L7PnL+a4AUWAhR7oIT6Ld+05eIJUtWxTBgL11+gjbug68IslHA
    Sd+UBfu+k5VIJGspdVVQb2k5/rQmZLi0WmVjfbmOmyUYXReqisH15MaBTDmNt2Y9N7+mSV
    J0sjuumcAj+rHSxEy0abRb3sidpUh2DslZ5ucAqST/xVO/+4PS9l8BVNM5DvPwS7kK7uE6
    eG/oTQdgnjAQHVLyOeVwRi+4WpTeFVzVSdhbiOCq4xUUIbH5E69WbRsmHk35oa5wPmm3q4
    XbZ4Ays0KWTeExUA8wSPAmRu0Q+XUf40nDjr+acp0PZftQIU2d5R0vyBQbJw
X-ME-Proxy: <xmx:hOESa5FKJtUAFbAAvZpGP9Hvpnrw5fIrlwxz3HvJHGNv0iK2c1ondg>
    <xmx:hOESayn7HEUcNSfLZWyxR0blIuUdE9DPnrmtuedTGsw6VVG5fhx1XQ>
    <xmx:hOESa2KzdFAYnEaoR_Mw4KD7_m11DAZ8fMWAk0pnoEF2MyIkj8MifQ>
    <xmx:hOESazZ2MYSebW75whYNz-YVPXIdU-kWwmg39mQZ5x8rqXXtacolsw>
    <xmx:hOESa0Ng9vYu4z-fC99MgKTjADHiAtuYJZZPhXKQETWZEbPsJAgpRemz>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c300ea67 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:10 +0100
Subject: [PATCH 7/8] builtin/objects: introduce "optimize" subcommand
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
Message-Id: <20261204-pks-objects-builtin-v1-7-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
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
    maintenance run --task=geometric-repack", but that's not exactly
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
 Documentation/git-objects.adoc |  32 +++++++++++++
 builtin/objects.c              |  57 ++++++++++++++++++++++
 t/meson.build                  |   1 +
 t/t5382-objects-optimize.sh    | 104 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 194 insertions(+)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 2795cb960c8..d35bbe87d9f 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -8,6 +8,7 @@ git-objects - Low-level access to objects
 SYNOPSIS
 --------
 [synopsis]
+git objects optimize [--strategy=<strategy>] [--progress] [--auto]
 git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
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
@@ -54,6 +60,32 @@ It is up to the backend to decide how the unpacked objects are stored.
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
+	yields to regular full repacks and is thus generally not recommended.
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
+	Report progress on standard error. By default, no progress is reported.
+
 The following options are understood by the `pack` subcommand:
 
 `--progress[=(none|standard|verbose)]`::
diff --git a/builtin/objects.c b/builtin/objects.c
index 48b2198c8c4..bcf63539b41 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -19,6 +19,9 @@
 #define OBJECTS_UNPACK_USAGE \
 	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
 
+#define OBJECTS_OPTIMIZE_USAGE \
+	N_("git objects optimize [--strategy=<strategy>] [--progress] [--auto]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -244,18 +247,72 @@ static int cmd_objects_unpack(int argc,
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
+	struct odb_optimize_options optimize_opts = {
+		.strategy = ODB_OPTIMIZE_GEOMETRIC,
+	};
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
+
+	argc = parse_options(argc, argv, prefix, opts, objects_optimize_usage, 0);
+	if (argc)
+		usage(_("command does not accept positional parameters"));
+
+	if ((optimize_opts.flags & ODB_OPTIMIZE_AUTO) &&
+	    !odb_optimize_required(repo->objects, &optimize_opts))
+		return 0;
+
+	return odb_optimize(repo->objects, &optimize_opts);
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
index 00000000000..d3f2ecf4f4c
--- /dev/null
+++ b/t/t5382-objects-optimize.sh
@@ -0,0 +1,104 @@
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
+test_expect_success TTY 'optimize is quiet by default' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	test_terminal env GIT_PROGRESS_DELAY=0 \
+		git -C repo objects optimize >out 2>err &&
+	test_must_be_empty out &&
+	test_must_be_empty err
+'
+
+test_expect_success TTY 'optimize --progress shows progress' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	test_terminal env GIT_PROGRESS_DELAY=0 \
+		git -C repo objects optimize --progress >out 2>err &&
+	test_must_be_empty out &&
+	test_grep "Enumerating objects" err
+'
+
+test_done

-- 
2.98.0.rc0.245.g55e557da3a.dirty

