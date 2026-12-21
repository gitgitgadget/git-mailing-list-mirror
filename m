Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857430;
	b=jEA32KxbsIg+ja3GdDf8bly4vXNuXUHBa1wzJdtuU3K15je7BJ6tiQHtdJ4Zh768chR0
	 OldF3KRfjaXd9fG8ofN3qPBSbXV9H6s8fnHLO7PnsY8M7J3orFWiQWrVgTxXKdmnrZC9N
	 Yd6AYerwown87FbjZmaz1ebcEQUTdT7N2maE5XxjQfrRzvXF+0tU6ops17ulYzERPnyK9
	 w3LHvxTBbLhDA/ygjlGIIT5dzGvdBQxE82xjNpN9qVdFOgCf1QDbcKS+LfNUwFaM1GWn1
	 xAq8SQPMVjlFl0HEGbjAWDNp7YP/D9oM7HmUq1NnQPESo2Wb4EqFq0b1Z0So0tZGgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857430;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=hXEiFiYWnpGkHCv58LHQvqUCx7oPO1BXYXlpVA22RFU=;
	b=M+4SBW7dB3IxKdAJYYp1/qqJFayNnsadjt0TzxypvuBxNLLpYm+89VTLVXPO5lX+0uuY
	 1xEBNiPd4k6finV+X5ye8hT3jFrhkn9/iY3OmtPGUwXs6rvZHiVedpyPrC7RFEEwTOs/5
	 4zlXjTdtw3JOr3lTERLkuWiPNemn/PUslMLaYIaU53K/Dg6O7Xb117CS1WqVQ6WxYjWG4
	 HvW3bspaBnMBbFMI59f5UOJg6izCQ6HFDzwmqZgVI6RCZiGap3Jh17giw5s8dGIrzrhpO
	 rhSzm9irqFBmNgUOvEsBCfenGJ1WfSvG4r4wVL/5Rnc5RVw0vdxFOMRoY5IgnUrNbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RYJAbAyC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H4NGTAfb;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBD3606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBD3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RYJAbAyC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H4NGTAfb
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3A7997A0066
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:50:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857429;
	 x=1797943829; bh=hXEiFiYWnpGkHCv58LHQvqUCx7oPO1BXYXlpVA22RFU=; b=
	RYJAbAyCrMxho3VzNO25HlAgY5dYYlGVKl3+AWJnPNHTGg+QZcWJC2Qrg944+Kcl
	mIT07GkreZVALzToGpnCrL2fVz9rZEGumD6QWY3JI5ZjL9cVxdUkGGbWlhSUbxSP
	RgO7TNYMuz4bVADDS+EzzcaZ+3fDXSeQxE1N6usgWufYsP6sdiEvoYXTjtbAYxmP
	pbum2ge8+XN4K7pUZCYxswxjuz/fauydhqduYhOGOVZv/cS18+AdmMhW01Gj50qO
	aNYdye7x+1zR8XIQLY309qWh0qGFjexm1PZTgz5cdr8snSQOgQ7lglOUa/MciMc8
	0ur+6K4N/gEj7xXPqiypYw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857429; x=
	1797943829; bh=hXEiFiYWnpGkHCv58LHQvqUCx7oPO1BXYXlpVA22RFU=; b=H
	4NGTAfbLPPwbpxqYeirxemOOe9WulzmUvUAFanCwrTeZzkVsTz93skx48fbtThfo
	RjKxlUq0JbxT77SuG2k0d8F7eq2did/tI2ZFgxxNCofB3dYXVQfjF0GrIj2gGIya
	aFC3rNTe5GUerhRdDpZ9dxRbdkh+DxIW8LXcF7gBpcAsuN/CC21VU/2e6/RyyIAE
	fFj9vaLBmPwThPZ8uuQfSRttVzi3JrCQV98bP1hc48pG6kWiECk/mxiox8FZgLsj
	Gv+b3YU31S4z1Ept5OazM0Hc4GanvGcLNRhOH3Pg3T+OC6cjKFRjxh1MviEZA7AC
	yRSrOnGHZ1nzPTutImqLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857429; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jb8kc93mzLOViaxGZjcfLGbwA5ae+4ZpYhtl8WqRe+fMYFj
	p0WUd05hEEsYxofYuXuGTs6pQ3x2p/mwpXCu2J0wRa2YTgyTN43rTn2AmPcqtuOx
	TCjT2R0vpoch3nZCn6Y6oWhuLJm2l7YhvdW3HkHMmjWztRXs9dyvAOp6vfGu6C4y
	B8OPn4GPDsscuWHsBjxZeIS3jFGOZu7Ag1qUnT9TjO2Rcb7v3E0gpYH92UwIT7Xf
	jbhuo/gxg8TLWWeZeuzI3Adf6DzJI98uLU36IJ1DKXgJYVLb4fgqu+EFnkUInwTW
	cbsn0s/P2KCwLCfoR8Zh4QlItZQYMrmLEMgr2bQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:I0eUmLGAp82i0VsUKvVtA+eBecYusLyRoPOqt0RdlRY=:j0WzMQPvvLsBLnbqVQtcyFL87fnmSG10kDJgyqaLks8=;
X-ME-Sender: <xms:lSApayV28Tnu4gtP6rvSIhn30KgsiGaf4Zx_Qxt4Abi85qMiIgv3eQ>
    <xme:lSApa2CD4k0PgRLTx4MVVANf-LK7FxKocGXB4H9_Xc6brY3JMmNRmrpGaldODBEJQ
    CrSdEJmuRp_IchMmUvfgcK6DRR56WfNVrhe60fOj9SWbjZwxPDGhQ>
X-ME-Received: <xmr:lSApazw4eDwtB02oN9BwNByX7_WkbYFzJQS8ZQteH1WMXXHdeMmZGg>
X-ME-Proxy-Cause: dmFkZTF5XxHs0msEja3UBjR8U2qpTmS82om0T082rPxAKXJoLu622BSZ89MtPzSuu1Y0oZ
    FclspGKorlidwJvtwd8++0eTlg9ATVxl+ho8FqvIKo44d1Df/NPSIb5NHxx2Cn2mMIFLhu
    Y5GyIqJp2yUReS/J5BjLY2xqdxJ9SjERO8SLIoZ2catU6njYCZVXX/ChmrNFvIt1eJn+GE
    MwGsYohd5/BjkjEqK9TlEha0Qv1ooBz9fHeSS1BQA9FXleVikmrQmckIqEBLUNtY5k2kpV
    +FmmX3NfDyKSBQvaftoOa+qAX+vQ5FzxukjKmC9OIDSNS1onK01Vp/MraCd4XuU7urLNfF
    +GHu6cDhAwjx9Qs55x9KlJ6SkaDMiIJrtTQU/n3CQur7abFuuentewiUOLJOMd9ynwBWoQ
    mnwMfd3QHqI6jFTLqoiUa5iC1O1jH3vHAcCjd21kM8uu5JDlP8W9GqSyUGw60kz/qq5NAx
    QM1TBWG0OJ4geH8ufkr1mvyN3I0MPlHV2gsyzIi2ihpuXLLFIvN/jA5VPS/8TPnnuvroLv
    ncMKWGKmeVEvdNpKqt9J9btDoVCuyl17PjnNFeWJjLbaj5GPQ5mIolVE/JmbNry7gqvyAW
    iYtuMSu0y6DSJJpe5bFGPbXKCjno39+MIQIwuofZ/Woz63GtMxDc34M3jDaQ
X-ME-Proxy: <xmx:lSApazBd0Il2wag_n4RUN_SkKmDQ6cVaxZOvc2Q5qv4TPfB4uG2LDQ>
    <xmx:lSApawZJEtRd2aOtZvqFzSMk5tXclxFCBW_90T7yutT779EytIrAqw>
    <xmx:lSApa7j8fUlbzVwkiOVSCT-og1xuFU0yBWH4y5iGkqMvMIP-7-I_0g>
    <xmx:lSApay70JHPEGOv3LnGIqnpYWENW0K4i2RGiuRbi-YPKN3dWnm1u5Q>
    <xmx:lSApazq7hOpu3Bx6ACLDpeD2aI2r-BZt2G9kYL-a2qiKS5nhWn1S1Jqw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:28 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3552b701 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:27 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:58 +0100
Subject: [PATCH v3 9/9] builtin/objects: introduce command to verify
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
Message-Id: <20261221-pks-objects-builtin-v3-9-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

git-fsck(1) can be used to verify whether a repository is well-formed.
And while it supports several flags that allow the user to specify which
parts should or should not be checked, it does not have a way to very
specifically only verify one data structure. Doing so can be helpful in
several contexts though, which is why we have introduced commands that
allow us to only verify specific parts of a repository. This comes in
the form of "verify" subcommands for git-refs(1), git-commit-graph(1)
and other commands.

We don't have this ability for the object database yet though, which is
also because we didn't have a proper home for this functionality. Now
that we have git-objects(1) though it's an obvious place to put it.

Introduce a new `git objects verify` subcommand to plug this gap. This
command verifies both the consistency of all of the data structures that
belong to the object database and consistency of the object contents
itself.

What this command explicitly doesn't verify is whether the repository is
fully connected. While it may seem like this should be part of our
checks, it's ultimately not a good fit here because this is a property
that involves both refs and objects. Consequently, this functionality
remains part of `git fsck --connectivity-only`.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/git-objects.adoc |  28 ++++++++
 builtin/objects.c              |  60 +++++++++++++++++
 t/meson.build                  |   1 +
 t/t5383-objects-verify.sh      | 150 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 239 insertions(+)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 8bd30214602..7a91b9b0c3a 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -13,6 +13,7 @@ git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
 		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
 git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]
+git objects verify [--strict] [--[no-]progress]
 
 DESCRIPTION
 -----------
@@ -57,6 +58,21 @@ written.
 +
 It is up to the backend to decide how the unpacked objects are stored.
 
+`verify`::
+	Verify the consistency of the object database and of the objects it
+	contains. This checks that all objects can be read, that their contents
+	match their object names and that they are well-formed. Furthermore,
+	this checks that any auxiliary data structures that the object database
+	backend uses to store objects are intact.
++
+Objects are subject to the same checks as with linkgit:git-fsck[1], and the
+severity of the individual checks can be configured in the same way via
+`fsck.<msg-id>` and `fsck.skipList`.
++
+This command only verifies objects on their own. In contrast to
+linkgit:git-fsck[1], it does not verify connectivity, that is whether all
+objects that are referenced by other objects or by references exist.
+
 OPTIONS
 -------
 
@@ -164,6 +180,18 @@ The following options are understood by the `unpack` subcommand:
 	given with a `k`, `m` or `g` suffix. A value of `0`, which is the
 	default, means that there is no limit.
 
+The following options are understood by the `verify` subcommand:
+
+`--strict`::
+	Enable stricter checking of objects. This causes issues that would
+	otherwise only be reported as a warning to be treated as an error.
+
+`--progress`::
+`--no-progress`::
+	Whether or not to report progress on the standard error stream.
+	Progress is reported by default, even if the standard error stream is
+	not connected to a terminal.
+
 GIT
 ---
 Part of the linkgit:git[1] suite
diff --git a/builtin/objects.c b/builtin/objects.c
index f40348f7a32..ef65f4f7f13 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -1,6 +1,8 @@
 #include "builtin.h"
+#include "commit.h"
 #include "config.h"
 #include "environment.h"
+#include "fsck.h"
 #include "gettext.h"
 #include "hex.h"
 #include "list-objects-filter-options.h"
@@ -23,6 +25,9 @@
 #define OBJECTS_OPTIMIZE_USAGE \
 	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
 
+#define OBJECTS_VERIFY_USAGE \
+	N_("git objects verify [--strict] [--[no-]progress]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -309,6 +314,59 @@ static int cmd_objects_optimize(int argc,
 	return ret;
 }
 
+static int verify_object_cb(const struct object_id *oid, enum object_type type,
+			    unsigned long size, void *buf, int *eaten UNUSED,
+			    void *payload)
+{
+	struct fsck_options *opts = payload;
+	if (fsck_buffer(oid, type, buf, size, opts))
+		return -1;
+	return 0;
+}
+
+static int cmd_objects_verify(int argc,
+			      const char **argv,
+			      const char *prefix,
+			      struct repository *repo)
+{
+	const char * const objects_verify_usage[] = {
+		OBJECTS_VERIFY_USAGE,
+		NULL,
+	};
+	struct fsck_options object_opts;
+	struct odb_fsck_options fsck_opts = {
+		.flags = ODB_FSCK_FULL | ODB_FSCK_PROGRESS,
+		.object_cb = verify_object_cb,
+		.object_payload = &object_opts,
+	};
+	struct option opts[] = {
+		OPT_BOOL(0, "strict", &object_opts.strict, N_("enable stricter checking")),
+		OPT_BIT(0, "progress", &fsck_opts.flags,
+			N_("show a progress meter"), ODB_FSCK_PROGRESS),
+		OPT_END(),
+	};
+	int ret;
+
+	fsck_options_init(&object_opts, repo, FSCK_OPTIONS_DEFAULT);
+
+	argc = parse_options(argc, argv, prefix, opts, objects_verify_usage, 0);
+	if (argc)
+		usage(_("command does not accept positional parameters"));
+
+	disable_replace_refs();
+	repo->fetch_if_missing = 0;
+	save_commit_buffer = 0;
+
+	repo_config(repo, git_fsck_config, &object_opts);
+
+	ret = odb_fsck(repo->objects, &fsck_opts);
+	if (fsck_finish(&object_opts))
+		ret = -1;
+
+	fsck_options_clear(&object_opts);
+	return ret;
+}
+
 int cmd_objects(int argc,
 		const char **argv,
 		const char *prefix,
@@ -318,6 +376,7 @@ int cmd_objects(int argc,
 		OBJECTS_OPTIMIZE_USAGE,
 		OBJECTS_PACK_USAGE,
 		OBJECTS_UNPACK_USAGE,
+		OBJECTS_VERIFY_USAGE,
 		NULL,
 	};
 	parse_opt_subcommand_fn *fn = NULL;
@@ -325,6 +384,7 @@ int cmd_objects(int argc,
 		OPT_SUBCOMMAND("optimize", &fn, cmd_objects_optimize),
 		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
 		OPT_SUBCOMMAND("unpack", &fn, cmd_objects_unpack),
+		OPT_SUBCOMMAND("verify", &fn, cmd_objects_verify),
 		OPT_END(),
 	};
 
diff --git a/t/meson.build b/t/meson.build
index a10d586d91e..997a44c1c37 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -650,6 +650,7 @@ integration_tests = [
   't5380-objects-pack.sh',
   't5381-objects-unpack.sh',
   't5382-objects-optimize.sh',
+  't5383-objects-verify.sh',
   't5400-send-pack.sh',
   't5401-update-hooks.sh',
   't5402-post-merge-hook.sh',
diff --git a/t/t5383-objects-verify.sh b/t/t5383-objects-verify.sh
new file mode 100755
index 00000000000..94dfc855973
--- /dev/null
+++ b/t/t5383-objects-verify.sh
@@ -0,0 +1,150 @@
+#!/bin/sh
+
+test_description='git objects verify'
+
+. ./test-lib.sh
+
+test_expect_success 'positional parameters cause an error' '
+	test_expect_code 129 git objects verify foobar 2>err &&
+	test_grep "does not accept positional parameters" err
+'
+
+test_expect_success 'verify in empty repository' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects verify
+'
+
+test_expect_success 'verify with objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	git -C repo objects verify
+'
+
+test_expect_success 'verify shows progress by default' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	git -C repo objects verify 2>err &&
+	test_grep "100%.*done" err
+'
+
+test_expect_success 'verify --no-progress disables progress' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	git -C repo objects optimize &&
+	test_commit -C repo B &&
+	git -C repo objects verify --no-progress 2>err &&
+	test_must_be_empty err
+'
+
+test_expect_success 'verify --progress overrides --no-progress' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	git -C repo objects verify --no-progress --progress 2>err &&
+	test_grep "100%.*done" err
+'
+
+test_expect_success 'setup repo with malformed commit' '
+	git init malformed-commit &&
+	(
+		cd malformed-commit &&
+		test_commit A &&
+		cat >malformed-commit <<-EOF &&
+		tree $(git rev-parse "HEAD^{tree}")
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> 1234567890 +0000
+
+		This commit is missing its author.
+		EOF
+		git hash-object -t commit -w --literally malformed-commit >oid
+	)
+'
+
+test_expect_success 'verify detects malformed object' '
+	test_must_fail git -C malformed-commit objects verify 2>err &&
+	test_grep "object $(cat malformed-commit/oid): missingAuthor" err
+'
+
+test_expect_success 'verify honors fsck.<msg-id>' '
+	git -C malformed-commit -c fsck.missingAuthor=ignore objects verify --no-progress 2>err &&
+	test_must_be_empty err &&
+	git -C malformed-commit -c fsck.missingAuthor=warn objects verify 2>err &&
+	test_grep "warning: object $(cat malformed-commit/oid): missingAuthor" err
+'
+
+test_expect_success 'verify honors fsck.skipList' '
+	git -C malformed-commit -c fsck.skipList=oid objects verify --no-progress 2>err &&
+	test_must_be_empty err
+'
+
+test_expect_success 'verify --strict treats warnings as errors' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	git -C repo cat-file commit HEAD >commit &&
+	printf "NUL byte: \0\n" >>commit &&
+	oid=$(git -C repo hash-object -t commit -w --literally ../commit) &&
+
+	git -C repo objects verify --no-progress 2>err &&
+	test_grep "warning: object $oid: nulInCommit" err &&
+	test_must_fail git -C repo objects verify --no-progress --strict 2>err &&
+	test_grep "error: object $oid: nulInCommit" err
+'
+
+test_expect_success 'verify detects malformed .gitmodules' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	cat >repo/.gitmodules <<-\EOF &&
+	[submodule "../../escape"]
+		path = submodule
+		url = https://example.com/submodule.git
+	EOF
+	git -C repo add .gitmodules &&
+	git -C repo commit -m "add malformed .gitmodules" &&
+
+	test_must_fail git -C repo objects verify 2>err &&
+	test_grep "gitmodulesName" err
+'
+
+test_expect_success 'verify does not check object connectivity' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo A &&
+	missing=$(echo missing | git -C repo hash-object --stdin) &&
+	cat >disconnected-commit <<-EOF &&
+	tree $missing
+	author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> 1234567890 +0000
+	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> 1234567890 +0000
+
+	This commit refers to a tree that does not exist.
+	EOF
+	commit=$(git -C repo hash-object -t commit -w ../disconnected-commit) &&
+	git -C repo update-ref refs/heads/disconnected "$commit" &&
+	test_must_fail git -C repo fsck &&
+	git -C repo objects verify
+'
+
+test_expect_success 'verify does not lazy-fetch missing promisor objects' '
+	test_when_finished "rm -rf server client" &&
+	git init server &&
+	git -C server config set uploadpack.allowFilter true &&
+	cat >server/.gitmodules <<-\EOF &&
+	[submodule "sub"]
+		path = sub
+		url = https://example.com/sub.git
+	EOF
+	git -C server add .gitmodules &&
+	git -C server commit -m "add .gitmodules" &&
+
+	git clone --filter=blob:none --no-checkout --no-local ./server client &&
+	git -C client rev-list --objects --missing=print HEAD >expect &&
+	test_grep "^?" expect &&
+	git -C client objects verify &&
+	git -C client rev-list --objects --missing=print HEAD >actual &&
+	test_cmp expect actual
+'
+
+test_done

-- 
2.98.0.rc2.307.g244b56dba8.dirty

