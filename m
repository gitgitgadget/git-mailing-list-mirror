Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332726;
	b=sbbXlZxWYmXR20L+4a+uhhW6UjgBwQ9Fo1epswKm1pmVq/nwczZnBgXh8FaeGtxIlg/z
	 VAy9olD3GocyLDErCFNBSF7pICI6tlJ2QuKv38ioN+cYI8V+b6WyrVvOdb93Lb48jAn2s
	 YYtru7rYxG4FO5hCSQ7pQsb/iMN2pnUUPZX2uf7vWFi461fDx43zar8++5p2+H2022tb7
	 uCRNccUHKjL5E0PNPde6am/fkq1f0cz3lcdUgrfI+DLE8/wb/QC/vS48IcbMw5BShWayA
	 fko9kgMeFRptSZHA+ll1dIxH1AAtuslbyPC9U9StDL4PR8DtlXHXKr9g8xYP4VQClnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332726;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=JTZ3kvMBR7f0VT6hT4tXC8H3LxJ1HEiB9SW4d256GU4=;
	b=xhFDPdzY2HWROeb0V6MkD7QB/wb7+SfagiB2WKQYKzsFE5HwQ+BD1umplxI5oL6tJOXS
	 itBiiUy6LhVvwJdNjODNcO4pjUO53CZxE6kwRntB2ZW3qazxPgJdLovTuA+xgp9+ynMuS
	 mzKX/p3W9gJeIBJX9R2A86oriBa+ZMlK3UGnJkbjffg7keTJa3HRKn91cghJZ3mQeWmHi
	 ugiqH/HtK0A3uPueICcl3WREbLNNMqK0k562mGXVjmIpHpEF0hJtCrzxld4CU3jqT7kFG
	 Ob4zb4w3kzHtClmRa6SkAWRHSYl9WR6pfZCeAz24v1OVWyAG/FDH/8AdmUvNyC37nLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="BfoV4iP/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AT33sKDh;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846CE606A332
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BfoV4iP/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AT33sKDh
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BDF001400045
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:05:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332724;
	 x=1797419124; bh=JTZ3kvMBR7f0VT6hT4tXC8H3LxJ1HEiB9SW4d256GU4=; b=
	BfoV4iP/IXQnRJpofMIIWLMLOWCrtRVe9tI3sUmLwReM4kj/jrSF0aoiXAtc+Ow1
	wc/YnQOlQj68kdGJdZfuEq//dmTsMkHgUhfM71VkZ5nq+rxD2tAh1sFeS00xIc1D
	VumhZJDASO+Fb/PNwFps1m2Z6lJVQA07eZ2YOq/67LYl5QLvyUQdf0Py3o8retKP
	jU6aV4ApRHy1XgLTZ5S+ba2OPrfAR/fHmWeLlDwOJ/JsYvkRmfIfcb/h+Woimsrv
	IIX6wSVNE2Gl49ZGdxvgkpoA9rfkLeOMKrj/Xx7NeF+SKsWNGdunFJpbTM7Q3/u1
	eCWbba3HRKAYqcy78w5EqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332724; x=
	1797419124; bh=JTZ3kvMBR7f0VT6hT4tXC8H3LxJ1HEiB9SW4d256GU4=; b=A
	T33sKDhQE+f3TktbZFTZT3HjzHykHme4KoyTVEeo9KEZhRRYnXnUitOFwEjJy7m1
	EhvKYuGlxAdv8Hw2nmCeZHriwUcRoptm0JD7n6Opc+zkN/mHx9zvYz++ULUvr+r4
	uAMqyXjPSaJayMdGEym4aGjB8jbdLkhfrobMpF0QoxFKxR6KAUlNPY+Fy9CB0qaZ
	zqyvZdV7gAwXsBCy9SLzRcHtSu9bujj3HO6IgcJWLV9GDRu3XL4HMphfDvTGja9Z
	U+JWUIholkro+sHjxjE3Umu/d++Gdbwji6M4zHQ+CyyxNxb+hhfT4Ldg32BL2ylC
	sdYmwnA6BG5tU99zcOz7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332724; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:kJyn9HcvP4u5AX/1+LTU7d2k+E8SQFS64A+7OHK+F/R+0L/
	6Exy0heRder/y6SSyNntd/GNtTjKqf4b1zgKYy8s93eq+ONI5Ac1zhE8NsOfxwNF
	OIUFQf+uK3BKJU+7m2nme6EAkwLOk/znVLBa6n+SJAagPri2QCDlT7Qy18Iu8z7q
	1N471It/D2pG75/agPN2FIz4nieCals+nyLVif8e3AV81hjENw8v8cIsu12i8Ojb
	0oEcR/qPt1tmK2Wjn0jHuZC3TseBE0RHn22IXJmTUNDGa+FaZSbV4yVcdEQYm9Ud
	tCceAtBFO9baBGrf3VxCpIIvwxSR1U/T9eY50/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DxplTZBg0TukNvlFddFCqkaorLnoGl8JCex8sgtla6Q=:2sJghoGcplAdOu8y0QDpFY384JJqvyUPWtXZSxfRsJA=;
X-ME-Sender: <xms:9B4ha-gY3tXdXggZvK3DtbnRe-kZcmmgBlRTsdR6fD0YURvSUNuF1w>
    <xme:9B4ha1CqZJg_az7pZR_ftZDXLk1oz-utxMUc_Xs-41e_i3g6LYOO84iJSbkYgtHja
    -T30XfK6NhwJWizpLU1d8RCX9fPfUhDJYCSg4juJ_b1EWyFZ97ery8>
X-ME-Received: <xmr:9B4hazta6elCMJhR8FCHwaxPQKrDQCGrJLU3EJhgvc1ByUAbfjrEWQ8PaY18jU8_rNhtCw>
X-ME-Proxy-Cause: dmFkZTGlhcuw5irzTaJJTojCY5Pk4fv6JyhAthX/Fl7vCZpNs8S09bSE5hpQO9/zoXvzbN
    kWkOtAzkLa9quQyIjtYENUtHsYSToXmipnis9SlIlm6mM12ymJh6HLBbIjfugWDC1G5yqg
    uQo3GdXIV7x26wX3c7L39zo14GeNUCWPm8qMd0rhoIzLkOKNYSvN1yY8On/15tglzUpFZJ
    hOMXLM3VUyY/jUDlQQPbpSMNGTcIQ1fHGF5zpN7HriYfmM/kraBEbqXwDi5hTAtMzvyHRf
    B0IsvYRS6X7yHjDwRR3/olGiRkFwrwgFPG0R+sm/6XLDUnMQfw/3ePF6pqe29sCJ8VhqjO
    dtaCUF+jCFAHmIFLyBgHfcs+sDIqZe3yOBkk6m/cf6fYaBwHVGs28Z5iW2HacLK3cMECEo
    ziPlvqbmClfvcBZqD1blOTpay8Oy2GGpF7BrDX/Io56npEJZ09RoSImNZ5LdtnciSleJiO
    FmhPUfltbtRd0WObc224JOJRM+fjLFLXrDQpqqo/weP15yAuVySPD97yVcMwzZuwhmHUia
    PMdFtLp3VUGjk2Pv4RHLCrUHSxVV8wyc8pNMVhUL7jyTvCl7TVHBw1rSGLtmTxrOk46B68
    MaWu9Dx+p4zNrLnoUjkPRn0QCMhtDUyI1MHNcKqMzDInY7ZKucND2B3BT0+A
X-ME-Proxy: <xmx:9B4haya2qr_3Y_-qW-h_ydsrJ4HZiCdYQHcZAAN01x8xYeL3usK3Ig>
    <xmx:9B4ha-UvJMT6P1yiLn68eZl2RvMPGs7khbkM-kQ05QtwWjhAEb2sjA>
    <xmx:9B4ha-4NJGE6PLS3Jv21tvBoN4tTmzQT0w3rDbL0pmalkBFPCdEh0w>
    <xmx:9B4haxh12tcTZc_AOGiQycWTTA3rVC71B9PYSmukg8cIxiVyXijtRA>
    <xmx:9B4hax67-eNuX77e1Vhca4fEDgK0RRXJB_9AsTI2FcHM_QR78WeSkZ6y>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:24 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e60f4666 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:23 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:45 +0100
Subject: [PATCH v2 9/9] builtin/objects: introduce command to verify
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
Message-Id: <20261215-pks-objects-builtin-v2-9-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
X-Mailer: b4 0.15.2

git-fsck(1) can be used to verify whether a repository is well-formed.
And while it supports several flags that allow the user to specify which
parts should or should not be checked, it does not have a way to very
specifically only verify one data structure. Doing so can be helpful in
several contexts though, which is why we have introduced commands that
allow us to verify specific parts of a repository, only, This comes in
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
 Documentation/git-objects.adoc |  28 +++++++++
 builtin/objects.c              |  56 ++++++++++++++++++
 t/meson.build                  |   1 +
 t/t5383-objects-verify.sh      | 130 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 215 insertions(+)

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
index 6bb595906ea..149c285b659 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -1,5 +1,7 @@
 #include "builtin.h"
+#include "config.h"
 #include "environment.h"
+#include "fsck.h"
 #include "gettext.h"
 #include "hex.h"
 #include "list-objects-filter-options.h"
@@ -22,6 +24,9 @@
 #define OBJECTS_OPTIMIZE_USAGE \
 	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
 
+#define OBJECTS_VERIFY_USAGE \
+	N_("git objects verify [--strict] [--[no-]progress]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -308,6 +313,55 @@ static int cmd_objects_optimize(int argc,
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
@@ -317,6 +371,7 @@ int cmd_objects(int argc,
 		OBJECTS_OPTIMIZE_USAGE,
 		OBJECTS_PACK_USAGE,
 		OBJECTS_UNPACK_USAGE,
+		OBJECTS_VERIFY_USAGE,
 		NULL,
 	};
 	parse_opt_subcommand_fn *fn = NULL;
@@ -324,6 +379,7 @@ int cmd_objects(int argc,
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
index 00000000000..cb6f19cd392
--- /dev/null
+++ b/t/t5383-objects-verify.sh
@@ -0,0 +1,130 @@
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
+test_done

-- 
2.98.0.rc2.307.g244b56dba8.dirty

