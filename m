Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399489;
	b=egdTHNWXnRCWAEmUs8+nimcrzi5JoPGTSxKggrfG/4rYp50DsVlT+qwZlxIWSvTPe8sf
	 Le/pMtf1oA1iMzjEkDf2vf6BOYk11xNUGzcgNRp5Z4frPTLyYy7JCgjr8waSjJUuA5yhB
	 2oTlrzxnsliaay+58Oc6/e6uXjpxpAO6x+cIyz4tLSC/KYjJPpDGrsN5uvbl7Qq8Ej+w9
	 DQyHfbmuRFgq/rH6ZAuBraywF+vl/33120Co+qT+g68wtByDCrodgrPtQoyXB9Nnsvvio
	 taWudjWE3zq7/ki8KX2pwg087mOwy0u6CeVOM7E9dtLEP5JO04xYI6V+SnPznKxhY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399489;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=t2QAi888mzt9dT82JAUl1O/t7ZFjInSQjRiqjcteiZI=;
	b=Tx38qRGdWGwHe/rShkB4xbQC8GaLgrMX4dj4V6xGOwCaolT6575v7+XOrMDzn57n76E5
	 oO8sRrKyEdwOR484iTnsFH9/mZJwhJFvirUHaXZJ91Z/Azoec2YuHj/+MuLZ41JE9+6OM
	 bLf6WTAVSPz+E4U+cBb23e2p8Xz3t9+raa/N7vgFkR1Jr9U7ZdssIblAQevLnz3p8Xwwl
	 0/1F/k9pNzcXkVnwbjA1qniIKDNFHDjA2ws+9BZnYga6EGzkxjgS9JBpz3KpwK5igc4sJ
	 3Oi/nzR6iTk3FkKyjdxiKfZD/5GjrbAbd9EW927oTrV4vGqlxTI4EPB1YJn8CAICpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NL7p0zvI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AaUs6ypC;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7C4606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NL7p0zvI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AaUs6ypC
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5CB081400132
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Fri, 04 Dec 2026 10:51:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399487;
	 x=1796485887; bh=t2QAi888mzt9dT82JAUl1O/t7ZFjInSQjRiqjcteiZI=; b=
	NL7p0zvII1eQoaokKUCkNo42INS2h9aVtI3kv8R2nBIKs4jug3GhpCMj0S8Yz1ds
	8TMiXVsWLghElzv0Cg6Lc3V2IcRYBUfk61GFwtV4kDuyY4ubo5+ORrZVZhokksyC
	ZV556OxSiniwOfNnhWvSOE8uzA5BrBDglTpZGKCpkRvT7nWqodBzaRp18GQE4hsc
	qqYb3zk9cf0dGm/HUmbA++snZbSVuezG0OkgL/KukfturvAFThGy73v6Ab2DsOed
	9x0edLUbBwjJOdLnuzLNA1z2YYD2zfI1zmsmRPtHox/EydP39c8xMMMZYk3Xbh68
	WrZMlHjSWTnnp4dp17B+lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399487; x=
	1796485887; bh=t2QAi888mzt9dT82JAUl1O/t7ZFjInSQjRiqjcteiZI=; b=A
	aUs6ypCrpxPFgbOwxVv6bWHqis69naGGWUmym7ujT8oKmceeV8xpbtrSmr9t3WE3
	J+RCPRdL5rAUqXqVAXikrvIdHTM0cvmVm6YcpwqdLVFiUVU2J70zyZMT/MiWmSYU
	cHA52/e5FuEetNjhYxk/ExB2oonOICxqV/jHjrYdCVGmNOOGODx6/NmR5/m0wimQ
	w/TYnNruh2V7iM0BTIHmDWw0O/3p+fQkQaJwz7mH6LOz6lnZi7tsaoM6bauTREPH
	Vk0VT3jn63dRwblz9jiQjc09AI7lDS15CqSCTedDit+/60+8LaMaKCzeqzNIm3Lq
	z7wWEp2Qvip6lzqcDJU3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399487; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:a8SU3fAp/IRGEKPIHCY6iH7ryIhNpy6KW1xr0agUMAI30uT
	qLkvDujAwTvtLkKHGTq5tNcr1GoeuUAgnQK62PbgJaUVOk/oUH57ls4dm/L26mfK
	nhcRuGtZNSarjAFQgJcgbadVX+/fVZtgHU713algUjMfS6/B7yHKxzGg0uZWrRri
	XkTVRtTd28DGahfzTwxLp/BnqpXpIS9Sw8bzDhsvycTPYWRUahCN9rHiWaTA40PV
	X4CYGYMmLKFEqkcQsucmmN9NEihoNnxJJ6OZyX3Ur/c2hybYb5aHZKdRfad2SOf9
	oAYpu3vTE6hVLQ10Rz0i40HPXVjXwndwUEj6mZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6H+pom35iq/m9obanT+symeBBksoX5lMuCy8jvrUTro=:xYY3G1CCe/+9glM8R1YO7iznQK6Odn7Np2a8Dw+l2Rw=;
X-ME-Sender: <xms:f-ESa2Pk5wbE3GblndgxsQuprdMoXElSdakRxTLMCum8FUrttQB3Lw>
    <xme:f-ESa75E0VOVWxX6LHKCmOdraEp53mji98GFS8Gsp74YQHZCQI6KAciVEmexEXeMg
    eaJ3cGNqOe9LtdiwgD-AwJJhlPcOOK3lvE-J0czpzJh_ubClc9b_Ls>
X-ME-Received: <xmr:f-ESay5kJ1ORQ1xYXOKn4ipXzbNFI1VlbUbMdwhLeCDj9sEz0XLdUum0L13YEiV6DYMoZA>
X-ME-Proxy-Cause: dmFkZTGbgwO97OFZss+ItW9joxMs6k9UW3t7TUlqDGXTENznLbZxAD0j+o95fYKp3qMMoH
    na9sAZqzscZjALm1ba1vZjM3jeuYiTTZrg012Vm/ZSTbpZ5NeQ9B55oOjUw4LqJn7Zdweb
    SfUrqTf4krgF4Z5OM5HgJVjgXTLZyFS3vb9SflSGBV2JghUuIFIzsmZf2Hjqb8MU5eK3C5
    FXlN742EUdIAlcf/+/A+Qa/flKkGbyjpIuLh/i2OphhNn2ZcslIuFTZO6SL9vu2gJKjqCJ
    hYF+GFotnKadifC7j8CG4rE8kt3wQERxVk54z+i89Soslf57T4qm2OIdOPlPdXqFt5RAUp
    lNyln7g+gvZRSCab8PuR81HKzbPfbFkqCorXuuhVgwvSXdbpqESnIw9MLCRhGjEt7mfbts
    M3teEtPfk0trL/ecEyAQXlnUXUwPdjeTUECuRDk93MFD6gOJbaBxttJuVEpLM61+KxUv7q
    pS631nqWhEDjJXr7aziNYX+mk5Akl+X+nWYLh6fwnIxa1byctteDzR0hhJm9daBswTTMJh
    zGSqtMXJMGkjs+KahxkAi7uORfyumAGLv8F0RVfhOKHa2Rrkg1sqNRLICd0re+Mkdg3wNN
    AGCmv6ECX3urbZ6m677gRHGohlap82ZufeybGfCh7y/uAleWre1XHkySdcgg
X-ME-Proxy: <xmx:f-ESa718pHKbT2lp2_l1_Xe66HenyCIxaElxqQe91elq_2pKRJIc4w>
    <xmx:f-ESa-Xfex1hVo_8TlxHr43A13l5QbK_cqOs7kQ_hIa2XPM67aZNPg>
    <xmx:f-ESa27_rJeyaIQoAyhxWBeHo5qJyU5_voeAmL0kVwy3PCy4DTWxJQ>
    <xmx:f-ESa1KfjO4bw7EU6v-K5xW5rpJYX0rBeMQ9TTqaj-kfjYE7pQhqIQ>
    <xmx:f-ESa291VSz_eLZ9ypQikiZ_o-XH_0cZtMxXDObeiUcTKSN1PurpyQ36>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:26 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 59ff306d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:26 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:08 +0100
Subject: [PATCH 5/8] builtin/objects: introduce command to unpack objects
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
Message-Id: <20261204-pks-objects-builtin-v1-5-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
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
 t/t5381-objects-unpack.sh      | 237 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 339 insertions(+)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 32569627055..2795cb960c8 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -11,6 +11,7 @@ SYNOPSIS
 git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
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
index fc2a9759da6..48b2198c8c4 100644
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
 	   "                 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]\n" \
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
index 00000000000..cc342208603
--- /dev/null
+++ b/t/t5381-objects-unpack.sh
@@ -0,0 +1,237 @@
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
+		git objects pack --thin >../thin.pack <<-\EOF &&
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
+	find repo -type f | sort >files.before &&
+	git -C repo objects unpack --dry-run <tip.pack &&
+	find repo -type f | sort >files.after &&
+	test_cmp files.before files.after
+'
+
+test_expect_success 'unpack --dry-run does not change already-existing objects' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo objects unpack <base.pack &&
+	find repo -type f | sort >files.before &&
+	git -C repo objects unpack --dry-run <thin.pack &&
+	find repo -type f | sort >files.after &&
+	test_cmp files.before files.after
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
2.98.0.rc0.245.g55e557da3a.dirty

