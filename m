Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332720;
	b=gaB7qZaEqHiRvhDJpz+iIaGx1hI7Jnl1JJ4r+uKQwPQqIqjcK5m/O5xhsq0cYiqUpq5Z
	 vhCqe6TjZcZIVlR8FHrZSePZC091TKadUv5tH+lSNMSDmKbK3rbm+ghdv3eRZ2rg7XNO6
	 Sk9qIs4i5cuzifGkPipLJDB5JjdGonHgWYbPWOKnJtKopfraz+c+XQV0/gI5ok37bg4Qq
	 R0mA8zEhSlNBxPqBipcITyWU79Q5s5QJfX+2Mw6/fJ/Y+5xdClfp23cPg9QHcD9LWoz/q
	 lGft98F60tW/DG2o/276YnM5ewzjS5raNCdZp5eiPU/zpcdezCTxCI4I6nMAJFCvWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332720;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=MPigJ8iyAoPnWQDrRSCMIaj9oVVz95AgS7Gd7pnrDYw=;
	b=S7tjnfthENMBOLclIHnwPTC3rO0Ksu9Tt7t35iPM5c3NTr+MU+RNTfpZ5J+zTnYTTp6a
	 vAgyuzXHa5MPuptzPYPL4+fcY7o6HDSgBFm69MNAM8Y8hIgJPtAHikVzczn2ZRZ4P8yW4
	 1yuea3ROsEjsxnxEMKFeTyIsOavbH1Z/rbgPGWlwYw9ZLGinSFGSGK/Z2E3rTAweZZmGy
	 xoYmG3dFqNhKJboaq15VcNhoKuUY0dnUtINZzgJYQoPb/OudEKzi6guLe34oeGFtWCEy7
	 tEwrnBoVTJDfksmIXiOholWnJYO7Mh7MwiubNYHjAS73h0eFR4pyFjw1EJ6tuqSDZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ze9kcXYd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q5MSXpMA;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E5D606A331
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E5D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ze9kcXYd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q5MSXpMA
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id F1A56EC00E0
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 06:05:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332718;
	 x=1797419118; bh=MPigJ8iyAoPnWQDrRSCMIaj9oVVz95AgS7Gd7pnrDYw=; b=
	Ze9kcXYdV8QKxN6uQ2zNzJF6BHSMnYL/m7yV34PaqPEJh4rm06QWXVRUUrHy8qCK
	eSj3jZ33JfdlBt9OZAMeEIG8dwHcrfz8di6st7TUJ33ykva1zyH18SgRjsl5/qBA
	XbSTMpvIqKw0lukXbzmNQOKGEeKeI1TP+QOG/d4JjPXhUDMJ1sOzyvqANH9Nj4RV
	FvZCb2pKGDWNOIEMTBCEq60mW0wuH58m6zWEbRzkLLMZGWEt9PDT7de0wpDl1qY6
	wGFLFoovGiNCU3x2K58q6q9dVABu8bs0Z4MMoJWZmuroouG49+RAHIHxAbZz0ZT1
	VzkcU+67SJDE0SJP415BjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332718; x=
	1797419118; bh=MPigJ8iyAoPnWQDrRSCMIaj9oVVz95AgS7Gd7pnrDYw=; b=q
	5MSXpMAGKn7ggM8pu+Gq7+iDEr/sNqOLs1xBrZdzIDRp7OPh6Mx37uQZWVT7fuSU
	ap6KVPuCI27GCsLfPEkH1WTKrMaCd1cqC6Jwv2n1qFb8jkNu2aj9CbChxM4NY7WK
	3rF+0SGy8DxerPY+NWv+PTxkk8mzma5JVrVL5GL/7xYl+vti5LOtpzqYnIQqO0r3
	b6kzKK7tW5W+xJXifqoqzQO9wkh5pi0w8RMhYKkrZ2bYswjymOGhvLCzL7J1xWlW
	F+1QwSxPrH7h+yrmNakMSZRXiH6AZRa7F0LJtk41y4rj660RW7ph11x98wIilMJO
	G1Jo23L0w0dXRVRWegQhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332718; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:X5Zs+ChrQZAY7fkw06mUef+OrWbNEPiCHjKhzIgvJExvuUy
	s/3TYRop5jpbnpVlRyR/1k22Q5VV22rWfgE+TggwDjPS3VPaL5qn5Y/smrAVM3YD
	4+jQPmx0xTX8BKHdoJ5OQK13hr19AoM5v/Eki2EKQlumkThCSSKfMKF4QRlwMCUf
	rakulYP0To8QLLrcwBj5RtnaGIgA43tQ3c4LT+HmJaqvZBwooIi6XPcfsAf3vJUG
	HGxTbcdgPmZUZiwnBwC48d1MR71JviTuxVu/kundhAZi7e6OazEkgWvMdez5uNyk
	x18ttu3WPOh4o6uvQOBy7XIdIZu7xScO1lRi7+A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ug8WJvvHC2LlUjQIMFUkHYKeCvAyXFSdfN/dDCOTh8E=:P9vmvjQCCC29RKbbHNIqLtVBG3YzYKetEr+P9vZ1Hyc=;
X-ME-Sender: <xms:7h4ha3L880_Gxrrva5EbJFEoGqnrqD-m7kesG7NAkVtBAeI3ksBZYw>
    <xme:7h4haxKIXK36ON2-3f4Bw03l5Zad6s15gkh6B2cF-zQagfGHLm_iLt2fNOcOdQakM
    r9acSG6tp5i6rRNCkFVUA0n-dWcN19VabJvFWRIReq6ZlIjquCS-A>
X-ME-Received: <xmr:7h4ha9URhzMP7rcpZJmd0GyVIufl9ZLyk_uGLvfsHOaY7ddWYgpp2DuA2kZbqaisr4RsjQ>
X-ME-Proxy-Cause: dmFkZTEPXUlmv/X45mAxxlb9GrUJ0/as37B6Bxq7sxpq+OQIQpDRk0XNBkhwt7Fv7nTBmu
    CZguMekiYWX75U5hnOHROGwvUhUodhcCA50ol5x/VI5KwQ9iUxF6a7mpAPiBkAgMFjs4SZ
    vEVXCxifiwmkAx5Vn2OU9c7OByJlNyEmGKe3boLh4XncAh+NBjJJyZ+GhATr7nz2/1ZHPX
    lxaHG7eHM4SZApPVC8qXIkvmQB1F02pUm1QYpEvbtk/ge0+btlvLyYWprCpbqDbl/wBeiz
    f47g7E4piL2U0nCbFdNCVcozCEYOzcsbSDPtYLfKr/SCZTavbYeoCFrTLh/pbjlXzf4hXV
    YIceNyPJ7uT14xwhYgkKdd0DSZQNpudiYSBuUQdtP0X3Fktnstx7YZRdV8ZPvBJfDu6563
    5geMdpyHItrSHCu4dP9Ww6ZiHDNS04u3JUwsabESK0fhzhupS+jVDnahe0PMEMwB/Yp+nY
    Zx33qnTo+9+llqnOdjuSDkVBfMuT69E7FAnm6PfIgIKm1MVbTZuZgIyTRxFqRL+oMiDozp
    DJHF7ai6TTzbXqPRmIFYg8aaXVgu70C2AZyo8LMRnx8G5WwXa07bNDMGTdvCDOfH/KiHtS
    vFAimlkwp9uKKpZSaQ+F3Ub2BPu51oQpFEN7LE+vqsLAR9pyQ3xkXBLksPQQ
X-ME-Proxy: <xmx:7h4ha7g-vpgJ0YfICNeBivnVrwuo1JR2vvroqCAI9U3tmB0VytTC_g>
    <xmx:7h4haw-CwECWeOXlVCH4Jy8npdenssLQTamicynrgX-8XJ_joU2iYQ>
    <xmx:7h4ha9DFPAyy98Rm9jKvdmSB11aeOJZFuvy4_ZFYyDAbAgu-74s6Sw>
    <xmx:7h4ha1LM7WbgCIlmbAEnst356C0hHLyHUGhAhTGYApB7G31_NlwKHQ>
    <xmx:7h4ha6griqn_XkMlzwXYKIf6sTXowN20rWgAXx24b-9V72Z2zif6oL8F>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:18 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2f8bb459 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:18 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:44 +0100
Subject: [PATCH v2 8/9] builtin/objects: introduce command to optimize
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
Message-Id: <20261215-pks-objects-builtin-v2-8-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
index 62b45ec8b52..6bb595906ea 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -19,6 +19,9 @@
 #define OBJECTS_UNPACK_USAGE \
 	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
 
+#define OBJECTS_OPTIMIZE_USAGE \
+	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -244,18 +247,81 @@ static int cmd_objects_unpack(int argc,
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

