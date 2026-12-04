Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399497;
	b=kcwyTO+PZ5gYQNSl7fbojWgT/9KhDekPYC9R6Sc+E17FeN2I6L3LgN3Tb90tN12NQUTv
	 /v7ZJHjDcmNC/4BoKOVcd+HlwntF1nXsq0S+4fZyglNRNFC+xGqQdho5u5jafx5COB7q3
	 tIpVJ4fJ15oUiS3g/YBZvqmbRjxeA+/dCzg3zRLPzN2IcD1hLVwTFY3y6vweKuSzqBu2d
	 BQQgx8cUYfzxNlesWi3MZl/qkZsHioQH09lqdJL24Ii4ccL1lqEzWPZsdD9g7WrjyOPri
	 WZhV9fu0qA+bY/yQN2LfLbSO8fg48ykOfiOOnFDyc81+1MLhHG3pEXKg0qUk1xQS+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399497;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=+6fgqClb19oj1HHpQjFm8H03of5QJ1oXgGt7VgGriPU=;
	b=Vem83uUZuOoU6czE/4mIcRa4x7IaKP1H+PLoG6P4bmAhwoZA4QGMsmqBQgsMgMEdXYBF
	 ZgHIvnCAy7UEleuxisAnK+qktcwjwsrZflgIjzdprijvdK49/5pT3XQhyW7q9O9DpOZt9
	 4wC1meyNXWbY2coGY2rwDykSfMWA4zL29s8R0m2jj+LJLFRXwn0kc/1O1D+rahVu+jpwS
	 k2HcpGziefg2wWiGFRff2OXOQikOCEVvNqreOOAXwCFB9RbaCad9bUtTxJpXLCBL3xzat
	 kkODDRHcoNkkY/ETcgd2SaZLbilFHT8W9arWU/Dgyi2h5l2JPFAA/u3rHWq3Nt9UPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=O6wN4IKW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OXZ9kIRZ;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6455C606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6455C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=O6wN4IKW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OXZ9kIRZ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 84C12140018A
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 10:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399495;
	 x=1796485895; bh=+6fgqClb19oj1HHpQjFm8H03of5QJ1oXgGt7VgGriPU=; b=
	O6wN4IKWeAMYZZ/74s+H2qchSgi3WZpS87mGsvD+JpJT14hY9YXdKbyPHjW6zrof
	/WVA8IenvBOZIa9QFWuIzC7ks/VzkTGjkqRgtb5fQUEliv1M6tXT7wxBH68teo2e
	AhTWtAxr0pB6Tu+2iCFnfxWm+X6QrVHWpcRyKkOnMdGFhAe+v4AlLZvnXijh5IJr
	MqqpoKjmFz+6cVjnlR9AS2lNYbnGs9igrTmEDKpjCbRO4/C0Og36ftrwZHfUuPZD
	OtplhZDgkLKeH/RXWcbEuPfcLW5uVLwGi3LYscBzHYIyZKie8nHYxJQ0lb3nkq4p
	oolNpuqA7Q5Sco4tMHF1dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399495; x=
	1796485895; bh=+6fgqClb19oj1HHpQjFm8H03of5QJ1oXgGt7VgGriPU=; b=O
	XZ9kIRZJ+KQHkziiNjvV+P++diQiV9DqDmMTHMLTFXpBup+aahidrbvx1ZkbTzzI
	21y6ZHbRt9w6NUm5J18KJUYUwllR5q5ZB9IQq2JjOxZf4qDmsypX5LP45v9aH+Gz
	CWmuoY7H+p0yUAtmvlaz1ZNgnJ0MRjpJFhraffn+7VYRPeem1WQKzgxM3ObmFOJJ
	f8OtgOloWyLt98Az1Luh6qDMWpjJEOzkytWTr1FVXE0u1TnWtjenC1Hic3VHT+X8
	GurlgQDQUrDtSRnf9a3HEusReus5PPtTyTvMbDX+hASvt5RrdJDhfVl0soyzFJz/
	Iw31tYleJ1UorZaRriWuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399495; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Tlk3KDz+QW8Le2ZGMWtAwmgMOfGZr7kSO5whQ4w/91Pp0vn
	tC0h3tSxotRTlE+LHc0S+P6PKwzbxd67t+K1t3+WuWT5OYHrvR3Y8boVEyeQIGOT
	mOumsUwOqG8uFQy069uSTzT0DGH6U6YXOESAz+MyRWAuGC6ury+ZGt1hZBZMhTPK
	IvbQir+eO6SW+nn0Z1cxDYeFo2ojcfHeFR//syPOzMiwsuWGIFmupYhktMoWPD1C
	u0wOUdK3Q6omU2kk3QPcBUObAWXvUyhHwWPmWOzaNQvoa8IW6rRpngvyzlLkJvV+
	ikxC75wMSTCpyHWfBU36fn51xasQIKjes2OGhFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zp7zLQZ8eN73OtHZDxGmnqbIykxISGiVgor+vTFnDyQ=:vt/yU4ZuCaY8iW8Veu+q4qNOy5Ib5r1xgSiF8HA6oqU=;
X-ME-Sender: <xms:h-ESa7K8XrIH3o7fi9rShhunF5x5TEoFPXbK0FpdlEavBznbii-qug>
    <xme:h-ESa2FYlgZhOl30wbxV8vDniRtkQIDKsZK2StALSMp02Zh1TGZC5z-VfDxbAJX7m
    M8fIcOIm8MfkA1OE16QU9NUvZDdct-H9G-VeVeIFylSk_wSUaCkXj8>
X-ME-Received: <xmr:h-ESa5Uy-fSMT4EpzI4XpO4MaxWDmoRXv_PKvXT7PhB9Iz453n34NHtxUigxhXmz3zWslA>
X-ME-Proxy-Cause: dmFkZTEyaDYV9KqiS7OHRx5vnrFsD2QY28WL7iY0n91Yhat6/RHQ8xVwf3DKSZXjprO+rO
    kkWNtmav1i88akDV2R/5EfN6TIoaX+f2IPHHMQ0Pw4iGrphqLCKmczb3kCmh5BRS8ADouS
    RB9UwOnqrQkmWWWF18cGUz8FeB/2+/6lrk6cLj3IEY8GAqXGlCt7HgYIDY+RQbZDdjdkh3
    KU3mSuZWac7UZPnjZf1bCp3tm5LQ0ayz22MFL6qsq8aNdJWvhJoBEeRKHUTxYhemOwCidw
    iFnag/sj86EIxCdcn1ZqH8mptcqTKrTCSjgkL6s9M06sh8ZkyhoGxr45lOJMhAyk5EJtKG
    c3L9iB0YWhnoqXt0C8nfl4fus0aeknXMrFc2DG+UE2RrcvvHgto5cIX19DmeIGefDhibXk
    pxJsDs9qUSz9muuMkRp6k4DfIyziuSjH+M1lZR0voy7IV+MYEJJDS7X0rxQ0+rsdPK5Xob
    EBsC0wH/3TBEjEFBrXmJUCDzknyhx6l2mlg7SQGCZWniYQlOxTr70DvvJkY1sQ/O5J/J0F
    qr0V0gu4J9LGa3F0XLpNWtLTvpeDPEJmArsa1qkCiDCubmA2VUjKdgObR1WUw1wgB99wOZ
    qdRUyHw68K880afK9D0eoHO7WZIFBEXNhG9/ow618ZN5LAdt6X8ool00IglA
X-ME-Proxy: <xmx:h-ESa5joXXGyntctY2sutNPPJm_yPhujyLO8mLrAKgS5d0cShi40-w>
    <xmx:h-ESaySOOYF8Mgr4kNBmm-jDwv8mvVYSsywXbeNWDxJxcRI0perGCA>
    <xmx:h-ESa0HKEL6WFGZrT_uRGS7-GiJyli2DbR9bDfshwCHcIq65g1h_aA>
    <xmx:h-ESaymNx-ORmU_Sfoh99mcmxDUGtXS00eHRlyIiEmlTRVDtbv6fzg>
    <xmx:h-ESawqOfUt_zAGFV46PWm6s58_VQihLyoLhW0UBceWfpBWgICJUJJQ7>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:34 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c32139f0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:34 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:11 +0100
Subject: [PATCH 8/8] builtin/objects: introduce "verify" subcommand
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
Message-Id: <20261204-pks-objects-builtin-v1-8-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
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
index d35bbe87d9f..b1e5eb2077f 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -13,6 +13,7 @@ git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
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
 
@@ -163,6 +179,18 @@ The following options are understood by the `unpack` subcommand:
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
index bcf63539b41..3b39df22722 100644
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
 	N_("git objects optimize [--strategy=<strategy>] [--progress] [--auto]")
 
+#define OBJECTS_VERIFY_USAGE \
+	N_("git objects verify [--strict] [--[no-]progress]")
+
 static void read_pack_boundaries(struct repository *repo,
 				 struct odb_generate_pack_options *opts)
 {
@@ -299,6 +304,55 @@ static int cmd_objects_optimize(int argc,
 	return odb_optimize(repo->objects, &optimize_opts);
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
@@ -308,6 +362,7 @@ int cmd_objects(int argc,
 		OBJECTS_OPTIMIZE_USAGE,
 		OBJECTS_PACK_USAGE,
 		OBJECTS_UNPACK_USAGE,
+		OBJECTS_VERIFY_USAGE,
 		NULL,
 	};
 	parse_opt_subcommand_fn *fn = NULL;
@@ -315,6 +370,7 @@ int cmd_objects(int argc,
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
2.98.0.rc0.245.g55e557da3a.dirty

