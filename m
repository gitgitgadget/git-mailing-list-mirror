Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332708;
	b=Ms7uMKfKDU7oeEyTjJJnBDtYrSrVtEkV1Xp1hKuzRHoETKpU5Ey6e6pvN9Gq5ecZbAIi
	 33p4EFa42ihMXNNmPRjC7u2wLOCmzVb6ZubNJaX/MVLwz8vaiosnO8rLW1AcalXmiGW5D
	 0UEP+LrxR+/34mU1rgcBVRjdFhQfVYBhPXIMDaRZMI3cgDybLA2tcbqaO6a2XMb3SSUwD
	 e+NUHOC3XoH2lhzJMkNjwJoBpGs+Udik4GhRyvyhyEAUANviTGEUCGVRysJapodry1U8O
	 pUr+kkykrZjKCk/srvnCp2mMXF0jt5B3BHYTjpWUstytAtWIyGAGW1nG5j6Thn5XX3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332708;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=jFOao2EckZGtwFkDW3nEdMPthbxD7Hc1G2gUIXbn+Ko=;
	b=4nAbVt74GJ8+PsWBmlQSe0kC5mduQu2h5O5+KLNreJ1ma0xX7MLlRhH0edYAt6424H7K
	 RtnEGKtlqi9DAlZcOzdH3SeihCV/iEcf+DG9zeH7F/d0TT0Db4HPXcMULi7dUiIpGnSrY
	 t5FKUL9OkGlAbQIuB7JZRmvGbooXSokaCochLcCdXYdtRrsM3M4Zz2aGfcmtNujCabD6z
	 DnPiw+j1B1Pher57dt6aJR65Q5taVyOPF+s0VNfSrgI5XVyWuHgsUN4dtBqXB2tsQ0yfC
	 mtVy/BRnPQhKOh5q2y69tYfIv0tJCIHr4xKzOs1N7bCO8XRv1wtTKVSu+EgVUrN/Zaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n3+cdmZ4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MH5YOi7v;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D76606A338
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D76606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n3+cdmZ4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MH5YOi7v
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 82836140016F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:05:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332707;
	 x=1797419107; bh=jFOao2EckZGtwFkDW3nEdMPthbxD7Hc1G2gUIXbn+Ko=; b=
	n3+cdmZ4c8TUvs7WCxRAIrHTcooO39QCg3nWT1mwinVCbTnCIwD9dUDPpVO+gacb
	yZs4NkNboQrvW7+OC2aiDl2Wk58+JVygtYiUdeNBoRRRQT6hvoqsb0hSODaes39D
	BZi/f0KmHicf7S4tg/ygM4mjwOLV4l3X3Pyy/DfQ61VeK512EnvRdWWmCDxMFoZl
	OrwpV3/A5g7qCItXamka+ULYfxPUDdFOX5dTH/CWwoOsv7fBHfmfD/tnL5pri2TC
	+u4kX5OH5Xq1KZkB/XnUl88seqpLCQNKVRv2/w/3VFldIbwJaohWQbvUCm2tYHdO
	/tyBwW/eO7UjEnNHVJ9pkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332707; x=
	1797419107; bh=jFOao2EckZGtwFkDW3nEdMPthbxD7Hc1G2gUIXbn+Ko=; b=M
	H5YOi7vIdg8Nqx7c4N459ChFB8g5XdyJ1SRx87OYj3F4CCnG8ayU9oK3iSGFrBpo
	fPXVCq7PfURfuq5kIoV2JhYm2PzRA5nX5yQMZakfqrSaqWcYmnxojdQWMDvjqWlY
	Y1yEBAVONn9OlUcaej+jom44dcdSqz/1HuBO9plVG8Y9UpAHZp82TlFUyDvCuFAs
	uykh67oTe8oe1sfnQmfA5dDwZRKHJqPmKzaxKwZzyL9JBZxIi7s+ILKObtaorkWu
	K0ic/HtfCHil5tEvlV1MH4l0VCwKx04McCjdispFajVRZFLAXmj//e9IAhZzu9M7
	IgoWIjEIwIBQNZGDqNsKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332707; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:I77fHtPf4nb9KzawBs1NZtRfsmvY29FbvFNQBgXsseHKeLZ
	QQ1nbY+jefwDsO8hCFDg8hNPITgLU3p/0czrU5mmoFhc+PM05FaTRXrdjPeUmne6
	Vb/jqHToWcGhIqiefGC2glUUxYjXon8JDCHSMQV7xxpz7GfmQF9x697pF3z6/in0
	rEH5PRYWmN0/FJYQqHJ2N+aF0DK5iM4GC+J7sIOlaQWh278QbtuuREqsT+eQfDFc
	iatbfKpTgGxa7kP+0Xd8pWo8l60wduikctelYFNAsesYM1crOyPmf4//yUOkSNQ0
	MioM0m+k3QeX1YGfS4ibA0rETrJrh/N6yCY1cAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MbS+4T6WkOMFMQnGPrVEWnxkh/2G9pMXfDeg63n2cv4=:t8kGpjWTAXR3vZTF1Q9rB5oJL+2FJb4ECkhOxZuInns=;
X-ME-Sender: <xms:4x4ha0CzgfFLGaNSxMhybFTf7Pjh1GUzmcnv6S6SnketVkZFk3XYTg>
    <xme:4x4ha8hx2PKpEnS38xMBgSGYWUbqW-xnc_1qZVFQUODNR4Cf8fwwuRty-00BgFFNL
    bN7WclQ8CPOuKSQb-Mho9pgYCG6RyZ-OmN33Kc_fCfTr8GBbPSdHKo>
X-ME-Received: <xmr:4x4ha1MYC2VaHewb8JUsAeeFWXXtZq8i5Te_4olJUtjpbOp56OgwiB4SASfEva9FsaeM8Q>
X-ME-Proxy-Cause: dmFkZTGOPnYmW1MFTZV87Xa51icUuu0oz+Lv4Z0ZcYFzEzCx45z0kzyQgoPOaZbqJav9yX
    TpzMT+/tLOQijyapv30sygYW4Sr1+K2rj6BQYYyeWSRva9RvrvbgLyOR1unMlBdbw1uFAz
    rmcnDYQHb8c/j/qLUBUqLqmLcSMARlXb8ItYBF3cc4qAjzLZyX+NHG059mThqgnS2gOQGG
    3dDb/TBkNky7hOLPO+hL5dQjSu13kiNLoEpmgiaw8QcJNWRwINEyvVgPSYmTmazaYthlx+
    QOpeDoc/aYZ21beB7YtenwYEHOyOZGbwswAo0BDAqIgywiO3gf2W3dZsAbKjPWbP1GDCjf
    wPfb5w6YU2omHzPcYU2HqifqA+Go8gB6jct7s1ogKCkocBUXJLKBLRTuGCTr4AyFsbZqYv
    0n1ym3D13rg3RmT/42rmsE1g+k4tYz1fybb1XVFujmGxCjZukI0NpQ4mE3d2UPmAHq6nOM
    OeqlNoDhzJfbNK/+13pDn4PeDvKD9tkI/Sx7eFu8MqmHg/X/cXhzvfAViqnJarjxGz+naa
    hJDPoMe/fGBhNl1qO6w+/SHA0wEUmm4sE4tu655Wtv1RvCqD6NSD58nrwIHmcCjKiWP+hf
    9uq8CEtF+uOMMLPhc6lQgUQ4SPSnN/g9dHWtzsDGx4PRRrVvR4kgKNOdiXAA
X-ME-Proxy: <xmx:4x4ha1428osUWFbPsi0H1AmaUYZg7fND7qwNpDK3YwC1PUWNOqr3nQ>
    <xmx:4x4ha70XaL8hdbaKjFaOLlQWDjtvlmTOAa1PUVqCaS0TnWXFFrYP7A>
    <xmx:4x4ha-bUeWpG9TL_okKBGUhoHiZWc-T6Aonuzyqi4J7004PQ56eJsQ>
    <xmx:4x4ha7D8wl6rdP9ePjpomPumA_uFR0jt9HeLJ5wWEANaiE3Ye_DQBg>
    <xmx:4x4ha3Zh8ezgOkGfbGkP-thRFOxDKLsalDheL2S1AjDDOYwMC9f9EgNy>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d8890134 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:41 +0100
Subject: [PATCH v2 5/9] builtin/objects: introduce command to unpack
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
Message-Id: <20261215-pks-objects-builtin-v2-5-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
index 9fde7b808f2..62b45ec8b52 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -5,6 +5,7 @@
 #include "list-objects-filter-options.h"
 #include "object-name.h"
 #include "odb.h"
+#include "odb/transaction.h"
 #include "oid-array.h"
 #include "parse-options.h"
 #include "replace-object.h"
@@ -15,6 +16,9 @@
 	   "                 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]\n" \
 	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
 
+#define OBJECTS_UNPACK_USAGE \
+	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -179,6 +183,67 @@ static int cmd_objects_pack(int argc,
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
@@ -186,11 +251,13 @@ int cmd_objects(int argc,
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

