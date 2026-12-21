Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857418;
	b=KixuZ8qwKr3yrMOOKSJrW/bAUUOr7NSykxIIYBYQ990tgPI2EyOMfBGKydZEkTkwxDlw
	 mGK4pPU1E5L4i/U9kpIR7c3PNTqX8bX9F+V/Qw8e+mrQEY/P2U7HKQWiZINun1NIe2OZ2
	 OWzxAWjtvhjPjmUiADPCa7yDJ/LeiihFayde6MwaD1xZIqj0uY45EWJO+dd3+izZQ1I4i
	 yB3ikXhIaSciHKDji6m4Uw5LOyg+MEGxSLcRV9+ZvQdaDqxJgwLGnquRCA7Finco8tG7p
	 Zmubc13Q1O58vqlbVoCgKGGAD227DxkV+kRlCMELP7cwTVi8D+UhSEeEmBLfofJgQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857418;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=QrpfzMPnkMoeTc6Rk/gbisHzoZAz616boFrC6Z+Cm9w=;
	b=xtrrB2ajyPmtgPsD+gPxIrhuLRFx6YC0iv22jWeoevGGFSiYc1TpFs23pO+20B+6iT6C
	 9kmC8yD6fVqjtVtpqShSbmmml/3Qj1TEFV5z0vu1Wh35wNhhFoClXNCzMWFGYAiTBg4Qt
	 j6OWK46Zt2RUprr7I7vir+EO1uGT8HZ1LEALGBqOapIUUvM6miXslLOJTExGCzdSJ7YW2
	 pIT4lHhinVtTXEidDcYJTkjbP6vN3nxZVWUFMnR7rSL2Oans/IQqzcYuPicWqMWobObjl
	 zO5PZwJbAzRpVsS0QOS0atZ1Bdkp+YY/8Rz+A4pdlBjq/jfBbM+TEYAHtMuQQfwY2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n9SfErmu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ve2FvQs6;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EAB606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EAB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n9SfErmu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ve2FvQs6
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6765B7A00F1
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 07:50:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857417;
	 x=1797943817; bh=QrpfzMPnkMoeTc6Rk/gbisHzoZAz616boFrC6Z+Cm9w=; b=
	n9SfErmud7pL0hyy0AhMg6NsmxYTCuVGYGuzgOeBgUc7YxnuC1h3GNe5VMWxSc0u
	8mo+B10gZ4INkNhZKpiA/0QuJtFXgMEJycvW+ts38E5nP0QpDlpwcvgbEUIBgoSi
	PY6O+CWOfbCTJ1KV9ZnQS08HfvfpM+obH9bEY/ws1HiopNyRppB8jxCV7RCP9tAX
	t7yHJ6BXfFmKB2FmM0VyjllJoeNuKCwuNdUo+GdlbVQcWUNv0onnaBwlmldpbyEM
	qieNTeLE1WldtRBizzwu4rCyfdjRdJEvr0DtKl7VTw0eoSTiNtQXstg2juYUA+T2
	HjTm6Pt2eKkL4upk5jQg2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857417; x=
	1797943817; bh=QrpfzMPnkMoeTc6Rk/gbisHzoZAz616boFrC6Z+Cm9w=; b=v
	e2FvQs6cSGkXwufGDLsIdhWG6ql6uLPmDjcxNh3F7dNy9J99oZVt2USKROie4FtG
	BMQgslb41Vss4HaPmrVvoxOaZhEwhpdzN8WsHLRis/PVCBxtxeH00SdKpw1Uv6DU
	c/z3ZC34g6oOx3goxsARfAByh2Z+eVepJDhjmodxwnp3Fj7oUeKm0kQGIJSemVC7
	jVXdXpoE8Udl0r0TlzOL1A4RktCkYpdbkn47RnYTzrchq+fVGqv6ObjWdFphvI1e
	b6ilzLcMLQGRORiOA95ZOhFKsWGUym0JyaUT+uq+mTLPZe97/8tGkeWAQJ7awOsm
	ZZbSYmwjDW9dGL17GmiBg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857417; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:kl7qXzYJAKhxkeetakk5YrLHP+Yx+NQ+Mf/JP66aG1BI7Yc
	I27r9GPnZ8xlNWzq7A1ZZnzdZQmiPixyW4vt25MkJQaTm4SPNIUo06qcL9JwqURj
	yXKYp9xbfB7NsTtLfn3CIVxPflyF+S/DTDgX5qwDoAdQW2dWXbveo8CT8E1EV2qT
	muPcCzDMVKF1385beopu25xMss8dBp4IZTNXpuCBa14lIBLhjK9dB1YGQ/I+V+CP
	yqImPHcEOpFd3PZvmx7KQMNzwe993EhTnC/2VZ2rjhgYOXeIwoLhUBBcJj2U3Or5
	koDOTszqlBC7GHwoRI1mOK3s7khrb2GwqvDwbKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fMI2YrpUx2SDP6dnHHBCDY9SDgokQ+VElybbZFuNmgw=:p8Igc6EwMMxY1GyQUbHyMKi90SSyhaxFcOcrv9jFKI0=;
X-ME-Sender: <xms:iSApawIiWUk6O5eK9UY4-XS6GrEPtglQxuiew1O7tkpYtB8eYh8hXA>
    <xme:iSApa3k-Kxeo-evNYrR3vnEBIge9vwvlZkRitI95paNQMkfqyURHSarBVMcX1kkw0
    7h3hgISIlWfuL0T_Vj3rVoXCJ3Vk2E5yPj7I8nJKotvsJCrBGMtwyY>
X-ME-Received: <xmr:iSApa-FXlHHPhX6aKVQvFZe5PJBD9MCxdmbv6Cy8lX_7X8dKoq5-XA>
X-ME-Proxy-Cause: dmFkZTGEL58F0jTPClTtdq9vJA9/IulQ6tqNACSQ42PAc8zn9b68+TVexfutujg38APJO/
    LibnpRWFP7iUcz1NDXjkhYuZx4pyW2ZIvOpXX+bEtwU4pvYhyj16JhEbSO03bAi9WSxpdb
    JlCAAww2lesleoSHxLeYdwj5Q5sHIPqIZQrvXMvRmjqB0doyLAGFgXWVgHq9Xgsez1vQXV
    ptsLah+YbI8pAxT63tcmav94ozDp3CC7D3JRLh7cBqVhhRbHXb6Omnn8gI7hRiSm0i5Ext
    39Q9LKPGOcyFi31EwNAMSbDuJ8/ZmnutDVLmRW54J5g98jXatpdz5X2UxhqoNM4WLd6JjH
    8ugL847V3h1MtKMarh21N0p1MPYbHyy1nxw8ERH9qTJ9BSPuZGzRLhhXliAuII5Rp+Bo5U
    DQAbFEW5gnCZRdCjTG0lVoAll6184A8IE03ZhwjEevULHD/9IgC83TMz5P41/HJPg1FQYl
    AWsdgzKIT3atZAcJK8lMkfbfoeUJKx+OWo5xDel3w07JA0I4YagRXXAjWtshm5F6+DGeaz
    0Ale2fc5damiVN3DAKcQ5msn+KH7yUcwYChv9kZ+YchlXvbdSfIB9x7gMe7R2UzWvi/9by
    F1Ad4zbT5hDwzkSDNSKn/mA0JRNHHI+T7mv3JfTLPdoTovEzVVXge2oHBDzA
X-ME-Proxy: <xmx:iSApa3EUVK0VohWBiqMD7QnkzLfLuFI2hpKyKRPZudjUtfnwgziQzQ>
    <xmx:iSApa7O1t5eJFqHh-8uAE3vV84j4uEq50jieszEdVZ5O5rmIk00aRg>
    <xmx:iSApa2GwDGy-2QpBZYfsvVpS7do2hrnZHX-S5KlQHlTXFZOM1KoRBw>
    <xmx:iSApayNJHY0VQ4e0qC0_jhdVbQPSsE-wlr3zaXRX-9K8Likep1MTeQ>
    <xmx:iSApa4NzjUxAa0XxEX22MfDreBXN4h2ULr3pwzz_lAEa2Ln4-eJYqfTQ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:16 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a7086e9b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:15 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:54 +0100
Subject: [PATCH v3 5/9] builtin/objects: introduce command to unpack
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
Message-Id: <20261221-pks-objects-builtin-v3-5-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Same as in the preceding commit, backends need to be able to ingest
packfiles regardless of whether or not they use packfiles on the storage
layer because we use those on the transport layer. There are two ways to
do that manually:

  - The user can call git-unpack-objects(1) on the packfile, but that
    command has the connotation that it will explode a packfile into
    loose objects for the "files" backend. It's thus not an efficient
    way to ingest large packfiles with many objects, and its semantics
    are not a good fit for alternative object database backends.

  - The user can use git-index-pack(1) and ensure that the packfile is
    installed into the repository's objects directory. But of course,
    this requires the user to know where the backend stores its packs in
    the first place, if it even stores packs in the first place.

So neither of those two commands are a good fit to generically absorb a
packfile into an arbitrary object database backend.

Introduce a new `git objects unpack` subcommand that plugs this gap.
This subcommand is essentially a thin wrapper around an object database
transaction. Consequently, this is an all-or-nothing command: when the
packfile was ingested successfully then it will become visible after we
have committed the transaction. Otherwise, we'll discard the transaction
and none of the packfile's objects will be visible.

In contrast to git-unpack-objects(1), this also means that we won't
explode objects into loose objects. Ultimately though, it is up to the
backend to decide how exactly to store the objects, and the added docs
intentionally document this as implementation-defined.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/git-objects.adoc |  34 ++++++
 builtin/objects.c              |  67 ++++++++++++
 t/meson.build                  |   1 +
 t/t5381-objects-unpack.sh      | 239 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 341 insertions(+)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 9c1a71ad51e..1af5978f9e6 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -11,6 +11,7 @@ SYNOPSIS
 git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
 		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
+git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]
 
 DESCRIPTION
 -----------
@@ -39,6 +40,17 @@ COMMANDS
 With `--no-walk`, each line instead names a single object that shall be packed.
 It is not valid to specify any edges in this case.
 
+`unpack`::
+	Read a packfile from the standard input and write all of its objects
+	into the object database. The packfile may be thin, in which case the
+	objects it omits must already exist in the object database.
++
+The objects only become available once the whole packfile has been processed
+successfully. If the command fails, none of the objects will have been
+written.
++
+It is up to the backend to decide how the unpacked objects are stored.
+
 OPTIONS
 -------
 
@@ -97,6 +109,28 @@ self-contained property.
 	contains exactly those objects that the given revisions resolve to.
 	Defaults to `--walk`.
 
+The following options are understood by the `unpack` subcommand:
+
+`--verify`::
+	Verify that the objects contained in the packfile are well-formed and
+	that all objects they refer to exist, either in the packfile itself or
+	in the object database. If any of the objects is found to be malformed
+	or refers to a missing object the command fails and none of the objects
+	are written. By default, objects are not verified.
+
+`-n`::
+`--dry-run`::
+	Check the packfile without making any of its objects available in the
+	object database. The packfile is processed in the same way as it would
+	be without this option, including any checks requested via `--verify`,
+	so the command fails in the same situations. The backend may
+	temporarily store the objects while processing the packfile.
+
+`--max-input-size=<size>`::
+	Fail if the packfile is larger than _<size>_ bytes. The size may be
+	given with a `k`, `m` or `g` suffix. A value of `0`, which is the
+	default, means that there is no limit.
+
 GIT
 ---
 Part of the linkgit:git[1] suite
diff --git a/builtin/objects.c b/builtin/objects.c
index 63cfa8e38aa..85323a2d03a 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -6,6 +6,7 @@
 #include "list-objects-filter-options.h"
 #include "object-name.h"
 #include "odb.h"
+#include "odb/transaction.h"
 #include "oid-array.h"
 #include "parse-options.h"
 #include "replace-object.h"
@@ -16,6 +17,9 @@
 	   "                 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]\n" \
 	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
 
+#define OBJECTS_UNPACK_USAGE \
+	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -180,6 +184,67 @@ static int cmd_objects_pack(int argc,
 	return ret;
 }
 
+static int cmd_objects_unpack(int argc,
+			      const char **argv,
+			      const char *prefix,
+			      struct repository *repo)
+{
+	const char * const objects_unpack_usage[] = {
+		OBJECTS_UNPACK_USAGE,
+		NULL,
+	};
+	struct odb_transaction_write_pack_opts write_pack_opts = {
+		.fsck_msg_types = "",
+	};
+	int dry_run = 0;
+	struct option opts[] = {
+		OPT_BOOL(0, "verify", &write_pack_opts.fsck_objects,
+			 N_("whether to verify unpacked objects")),
+		OPT__DRY_RUN(&dry_run,
+			     N_("check the packfile without writing any objects")),
+		OPT_INTEGER(0, "max-input-size", &write_pack_opts.max_input_size,
+			    N_("maximum size of the packfile in bytes")),
+		OPT_END(),
+	};
+	struct strbuf errbuf = STRBUF_INIT;
+	struct odb_transaction *tx = NULL;
+	int ret;
+
+	argc = parse_options(argc, argv, prefix, opts, objects_unpack_usage, 0);
+	if (argc)
+		usage(_("command does not accept positional parameters"));
+
+	if (write_pack_opts.max_input_size < 0)
+		die(_("value for '%s' cannot be negative"), "--max-input-size");
+
+	ret = odb_transaction_begin(repo->objects, &tx, 0);
+	if (ret < 0)
+		goto out;
+
+	ret = odb_transaction_write_pack(tx, 0, &errbuf, &write_pack_opts);
+	if (ret < 0) {
+		error(_("could not unpack objects: %s"), errbuf.buf);
+		goto out;
+	}
+
+	/*
+	 * In dry-run mode we have fully ingested and checked the packfile by
+	 * now, but we never commit the transaction. Its objects are thus
+	 * discarded when the transaction is finalized.
+	 */
+	if (!dry_run) {
+		odb_transaction_commit_and_finalize_or_die(tx);
+		tx = NULL;
+	}
+
+	ret = 0;
+
+out:
+	odb_transaction_finalize(tx);
+	strbuf_release(&errbuf);
+	return ret;
+}
+
 int cmd_objects(int argc,
 		const char **argv,
 		const char *prefix,
@@ -187,11 +252,13 @@ int cmd_objects(int argc,
 {
 	const char * const objects_usage[] = {
 		OBJECTS_PACK_USAGE,
+		OBJECTS_UNPACK_USAGE,
 		NULL,
 	};
 	parse_opt_subcommand_fn *fn = NULL;
 	struct option opts[] = {
 		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
+		OPT_SUBCOMMAND("unpack", &fn, cmd_objects_unpack),
 		OPT_END(),
 	};
 
diff --git a/t/meson.build b/t/meson.build
index 7e270f8457c..1facb8268dc 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -648,6 +648,7 @@ integration_tests = [
   't5335-compact-multi-pack-index.sh',
   't5351-unpack-large-objects.sh',
   't5380-objects-pack.sh',
+  't5381-objects-unpack.sh',
   't5400-send-pack.sh',
   't5401-update-hooks.sh',
   't5402-post-merge-hook.sh',
diff --git a/t/t5381-objects-unpack.sh b/t/t5381-objects-unpack.sh
new file mode 100755
index 00000000000..1c0721c3dca
--- /dev/null
+++ b/t/t5381-objects-unpack.sh
@@ -0,0 +1,239 @@
+#!/bin/sh
+
+test_description='git objects unpack'
+
+. ./test-lib.sh
+
+list_all_objects () {
+	git -C "$1" cat-file --batch-all-objects --batch-check="%(objectname)"
+}
+
+test_expect_success 'setup' '
+	git init src &&
+	(
+		cd src &&
+
+		test_seq 1 1000 >file &&
+		git add file &&
+		git commit -m base &&
+		git tag base &&
+
+		echo 1001 >>file &&
+		git add file &&
+		git commit -m tip &&
+		git tag tip &&
+
+		git rev-list --objects --no-object-names base >objects.raw &&
+		sort <objects.raw >../base.objects &&
+		git rev-list --objects --no-object-names tip >objects.raw &&
+		sort <objects.raw >../tip.objects &&
+
+		git objects pack >../base.pack <<-\EOF &&
+		base
+		EOF
+
+		git objects pack >../tip.pack <<-\EOF &&
+		tip
+		EOF
+
+		git objects pack >../incomplete.pack <<-\EOF &&
+		tip
+		^base
+		EOF
+
+		# Generate a thin pack. Note that we have to disable the use of
+		# bitmaps, as the bitmap walk never generates thin packs.
+		git -c pack.useBitmaps=false objects pack --thin >../thin.pack <<-\EOF &&
+		tip
+		^base
+		EOF
+		test_must_fail git index-pack --stdin <../thin.pack &&
+
+		tree=$(git rev-parse "tip^{tree}") &&
+		cat >malformed-commit <<-EOF &&
+		tree $tree
+
+		This commit is missing its author and committer.
+		EOF
+		malformed=$(git hash-object -t commit -w --literally malformed-commit) &&
+		echo "$malformed" >../malformed.oid &&
+		git objects pack --progress=none >../malformed.pack <<-EOF
+		$malformed
+		EOF
+	)
+'
+
+test_expect_success 'positional parameters cause an error' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_expect_code 129 git -C repo objects unpack tip.pack 2>err <tip.pack &&
+	test_grep "does not accept positional parameters" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack with empty input fails' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_must_fail git -C repo objects unpack </dev/null 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack with garbage input fails' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	echo "this is not a packfile" >garbage.pack &&
+	test_must_fail git -C repo objects unpack <garbage.pack 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack with truncated pack fails' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_copy_bytes $(($(test_file_size tip.pack) / 2)) <tip.pack >repo/truncated.pack &&
+	test_must_fail git -C repo objects unpack <repo/truncated.pack 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack into empty repository' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <tip.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual &&
+	git -C src cat-file blob tip:file >expect &&
+	git -C repo cat-file blob "$(git -C src rev-parse tip:file)" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'unpack adds to already-existing objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <base.pack &&
+	list_all_objects repo >actual &&
+	test_cmp base.objects actual &&
+	git -C repo objects unpack <tip.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual
+'
+
+test_expect_success 'unpack of already-existing objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <tip.pack &&
+	git -C repo objects unpack <tip.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual
+'
+
+test_expect_success 'unpack completes thin pack' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <base.pack &&
+	git -C repo objects unpack <thin.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual &&
+	git -C src cat-file blob tip:file >expect &&
+	git -C repo cat-file blob "$(git -C src rev-parse tip:file)" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'unpack of thin pack with missing base fails' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_must_fail git -C repo objects unpack <thin.pack 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack accepts malformed objects by default' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <malformed.pack &&
+	git -C repo cat-file -e "$(cat malformed.oid)"
+'
+
+test_expect_success 'unpack --verify rejects malformed objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_must_fail git -C repo objects unpack --verify <malformed.pack 2>err &&
+	test_grep "missingAuthor" err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack --verify accepts well-formed objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack --verify <tip.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual
+'
+
+test_expect_success 'unpack --verify rejects objects with missing links' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_must_fail git -C repo objects unpack --verify <incomplete.pack 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack --dry-run does not write objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	list_all_objects repo >objects.before &&
+	git -C repo objects unpack --dry-run <tip.pack &&
+	list_all_objects repo >objects.after &&
+	test_cmp objects.before objects.after
+'
+
+test_expect_success 'unpack --dry-run does not change already-existing objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <base.pack &&
+	list_all_objects repo >objects.before &&
+	git -C repo objects unpack --dry-run <thin.pack &&
+	list_all_objects repo >objects.after &&
+	test_cmp objects.before objects.after
+'
+
+test_expect_success 'unpack --dry-run with truncated pack fails' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_copy_bytes $(($(test_file_size tip.pack) / 2)) <tip.pack >repo/truncated.pack &&
+	test_must_fail git -C repo objects unpack --dry-run <repo/truncated.pack 2>err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack --max-input-size rejects packs exceeding the limit' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	size=$(test_file_size tip.pack) &&
+	test_must_fail git -C repo objects unpack --max-input-size=$((size - 1)) <tip.pack 2>err &&
+	test_grep "pack exceeds maximum allowed size" err &&
+	test_grep "could not unpack objects" err &&
+	list_all_objects repo >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success 'unpack --max-input-size accepts packs within the limit' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	size=$(test_file_size tip.pack) &&
+	git -C repo objects unpack --max-input-size=$size <tip.pack &&
+	list_all_objects repo >actual &&
+	test_cmp tip.objects actual
+'
+
+test_done

-- 
2.98.0.rc2.307.g244b56dba8.dirty

