Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399478;
	b=QkZuOmI2NIcP37RDJ3gorWAM4RN8Zg3DLIzak/72ut+DyNakK7iyuQ98+CYxDXGtCtph
	 TgKD8A5e8jQk4RU6MY0/tWFbfB4MDNJxo0K7ytB3BHpsMJbiU4xyEMHuI5ch7qGFHEg81
	 3mslxBWGIqcbKjQhZS/mFKRb4tLQ0FV2Gtq9ZmsjwnhGTLSMUlWAPWj/Iv4mUDkxueBiI
	 mjyS3qBFJXudwgB+v5poA+twLNF36N/hjSJE+0hso7TaM2e0ckZX/2ys2Qsn9RWn5mTo1
	 Utll+3QbwxmksHZG7WVYSZz9BhWwwtSqX8N1h+EGM6D54rr3jMCSHV8/OnxjBeI7kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399478;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=72yE0NVP8c/MMgWggTizv8uJi+lYstCahWOliclPbso=;
	b=3lL4tDrVZCJBY3tFaFB+kfoDyeR4nrOfTHWLZGBfLCMqgRjpjv4P3PpScS57t2Nf73J1
	 XUvMMtPKXk0hpFozpgQSfENryUcwiK8c334hAYJT9ydGNVuDIe96c9KNmg1pfeb/mXLmv
	 Dizj9ZGuwj/8dgogJkKdTWOhBWUVMXFBhFIvhm5Qy/aJUbEKniTnHyPjr3NqJ+WGBcDTo
	 dq4UnjR5Rboy164o1oJf+iZEyL5mMrdLiNTJafhr64JfoiCNnwtnG4OB3RXkyusLYJa00
	 lYhg0kyNjy+yJqYvBfAptjrQ6QSoFucKQ6dFOc4i0FSE3++GLeJ2ADUrYgtyiGC+37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KvjIcWJm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OPArwW+w;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB37606A338
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB37606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KvjIcWJm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OPArwW+w
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 99EA81400140
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Fri, 04 Dec 2026 10:51:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399476;
	 x=1796485876; bh=72yE0NVP8c/MMgWggTizv8uJi+lYstCahWOliclPbso=; b=
	KvjIcWJmpxOA8tIhDntOwGHV2Zy//VZ3q9LcVHCmiAjxZLkQhp3Y6V6xt7NhB6t9
	FvTmsMRa3Fjwq6ecM2Uxz0Ec3KcCRXxWo013xP9kKVJ+xtBG3bMejzUrF8nseI4R
	QmHCvO2WFqK6sLykKkNprqserC+LByrGWkDmhvnkQkUent17Pcm6KFrGe4a8blj/
	nCDy6d+0pwk3f+lTosjb/63QKOCUGl780xt39VaCnrsdE6wnsI0zAJJF25mc7n8n
	893oGQwQ1INkoiqLFM0qyVcud5yZVQhNeKS3Hj+gLitWBFoMmztQZj3HD+Ql8dfa
	pxmIFoAMNmvm4r5KqFSw6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399476; x=
	1796485876; bh=72yE0NVP8c/MMgWggTizv8uJi+lYstCahWOliclPbso=; b=O
	PArwW+wECYsd+bWt2U51gLpUIchBaLio4oDuzS4NArNJ7VYa7RpJ5Qwzx9gJV931
	d4bXPgNE0DNmFpwylV5j6SnGk+W5i+SvLUfnYFWR/sXOm0xPZ52ZTHonR8iiClHt
	kHmGHq6zj8JVJOiCYMWCf+qvrSC/rNafFOT+z/S1AVimm+TL6FEBdE6CXMcJ8hFS
	3ABMLhLfHhC3VsgNxRkMoGI8Dg6B+MmAi8PCJsLEwcCk4Zj9FlUMF2HY2Q6QGXfi
	0Y0b495BxKpuBQZ5e7RxTP38oXf1CVp7rL1ORzLz4Zh84UxihXK7dLkha5kOUpun
	L4hFhTCzxBS5A9oOYUhaA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399476; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:U2oGdI/T8bQHVKSpt1LQV56g8jC6KazhlOxD20h2BK518y8
	nNxFhOkuqhSgzRTDP9cJ/cURdUlfNOkj2crc/X3La1PYaiVd7st9X012bp+04C5j
	TKG9RupxWojTSFnf9mrBixov/xX+9NjXwfNRhSXsfU+CkKh7bDYe2mGAQRUCGSUV
	y3eDh14/Mx/sNXen63SeEbSkpBcKGTGFEbZCDB9ZfnbKRtOxmnVqLJuK/0jibatG
	OG5UvEyeE73Jx+6/lUKZbM9W0wsR/J002nSvfdhUKsuIfA5qU+nc9m3yy+Le9SDs
	JiFuY5viVcMl6QWr8M5zZ8n2Mr8aCErO9ufb6Dw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yYfeBas1+T2TP3m+Iq6N3787qDTWG3cCMelLa0RQAR4=:c1GYqKbyHVe1GIGKZ/varMjqFcmcayk96L3yrXb1dUg=;
X-ME-Sender: <xms:dOESa2xftMNObOOZfUaou7HHufbKsRZyWqTDzSN_hwW1PEvTghdPAg>
    <xme:dOESa5O9t6fKNLRUB2tHAt42LAdtn4IoWzye-H3jRes5mDA8pA_WJUN1m2KBmAUAi
    Y4hlbm4UuXkgVXiJT1UeikzMLVQ9ACjtbPO6C_xGjhj7fuiWPgyaBU>
X-ME-Received: <xmr:dOESa980NDdAbSJijs75Srfi_5xKudbE1-fOjO02TLEhayvcVlSGXUr_-SOmfgMMyIKH0A>
X-ME-Proxy-Cause: dmFkZTGbgwO97OFZss+ItW9joxMs6k9UW3t7TUlqDGXTENznLbZxAD0j+o95fYKp3qMMoH
    na9sAZqzscZjALm1ba1vZjM3jeuYiTTZrg012Vm/ZSTbpZ5NeQ9B55oOjUw4LqJn7Zdweb
    SfUrqTf4krgF4Z5OM5HgJVjgXTLZyFS3vb9SflSGBV2JghUuIFIzsmZf2Hjqb8MU5eK3C5
    FXlN742EUdIAlcf/+/A+Qa/flKkGbyjpIuLh/i2OphhNn2ZcslIuFTZO6SL9vu2gJKjqCJ
    hYF+GFotnKadifC7j8CG4rE8kt3wQERxVk54z+i89Soslf57T4qm2OIdOPlPdXqFt5RAGx
    EnsF6ni5Gau3xDaFUHLD+gW4I0BxAGl9/iVbg8pHmXt0UN2GJeoW2CYyL4gxTwCKEAI2WL
    +O15M7QABJmBuqPpmyGcbyh/0uGVUJM6Ob+9EbIi/bEy0L2Le5qSPuanGEbLvzvm8Du3+M
    mqJ7rJIFUHpuBZX6sLbpt9ydAxOxfx23XwOz/uTXohNE1QCXOjZIhR5S3HVff1egDLMv3b
    Tq6ZRc5+CVIfHllizy2S6An2z4PDydAHeE5UuMfFJDSEcvjCDGG0mL7LhsWen2tWRqnbb/
    KMAtaOAF9EOELY224hfXUbpysBklQY+rS6wFQctkNlVtcxoipK7u/yScqR1Q
X-ME-Proxy: <xmx:dOESaxpexPBGQctPABO-ajmEUguQGh0yG_nbrEoNsE5RziDglEBXtA>
    <xmx:dOESa35iRN2La97UPwlu6X3XW7sSRvTXE_V7-E8WT3rBVlCU_-HhcQ>
    <xmx:dOESa5MQbniMJFaV8Tdr7AiSiCLgU4cFo0Ee4hNgVh-yN30RLlZzeQ>
    <xmx:dOESaxMqRPpuewjvuEiY2Jw2GkI-alUtEyXYXeJLm2LLj6uxuLubDw>
    <xmx:dOESawxoVHBqdKtitYEQPXtmqhaBclWArWqpuCH8C5B3zVwkFl26Ools>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:16 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 76683c8b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:15 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:04 +0100
Subject: [PATCH 1/8] builtin: add new "objects" command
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
Message-Id: <20261204-pks-objects-builtin-v1-1-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

Back when introducing the ref storage extension we also introduced a new
"refs" command. The intent of that command is to provide a single entry
point for everything related to references, but also to provide a home
to new functionality that is required in the context of pluggable ref
storage.

We have recently introduced an object storage extension that is the
counterpart for objects. And same as with "refs" we will over time grow
functionality required to properly manage pluggable object databases in
cases where we don't yet provide high-level commands that can work
generically across different backends:

  - Commands like git-pack-objects(1), git-unpack-objects(1),
    git-repack(1) and git-prune-packed(1) have lots of options that are
    highly specific to the "files" backend. There is not really much
    hope to port them over into a world where a generic backend can
    support them, and raising an error on every option not supported by
    a backend is not a good user experience.

  - Functionality is only accessible via other commands and either hard
    to discover (like `git maintenance run --task=geometric`) or not
    accessible at all as a standalone operation (like git-fsck(1), which
    also performs lots of other checks).

  - Some functionality simply does not exist yet, like the ability to
    migrate between two different object storage formats.

  - Overall, functionality is distributed across probably a dozen
    different commands in general.

So same as with git-refs(1), introduce a new git-objects(1) command that
allows us to give a new home for all of the above use cases. This makes
it obvious where to put new functionality, allows us to consolidate
existing functionality into a single location, and gives us the ability
to expose existing functionality so that it can be backend-agnostic.

Note that this is of course only a starting point. It is expected that
this command will grow subcommands over time.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 .gitignore                     |  1 +
 Documentation/git-objects.adoc | 31 +++++++++++++++++++++++++++++++
 Documentation/meson.build      |  1 +
 Makefile                       |  1 +
 builtin.h                      |  1 +
 builtin/objects.c              | 22 ++++++++++++++++++++++
 command-list.txt               |  1 +
 git.c                          |  1 +
 meson.build                    |  1 +
 9 files changed, 60 insertions(+)

diff --git a/.gitignore b/.gitignore
index 0209bd16f20..43a6da537db 100644
--- a/.gitignore
+++ b/.gitignore
@@ -118,6 +118,7 @@
 /git-mv
 /git-name-rev
 /git-notes
+/git-objects
 /git-p4
 /git-pack-redundant
 /git-pack-objects
diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
new file mode 100644
index 00000000000..23422b5bd24
--- /dev/null
+++ b/Documentation/git-objects.adoc
@@ -0,0 +1,31 @@
+git-objects(1)
+==============
+
+NAME
+----
+git-objects - Low-level access to objects
+
+
+SYNOPSIS
+--------
+[synopsis]
+git objects
+
+DESCRIPTION
+-----------
+
+This command provides low-level access to objects.
+
+COMMANDS
+--------
+
+No commands are supported yet.
+
+OPTIONS
+-------
+
+No options are supported yet.
+
+GIT
+---
+Part of the linkgit:git[1] suite
diff --git a/Documentation/meson.build b/Documentation/meson.build
index c7469df1f84..9d5b573db59 100644
--- a/Documentation/meson.build
+++ b/Documentation/meson.build
@@ -98,6 +98,7 @@ manpages = {
   'git-mv.adoc' : 1,
   'git-name-rev.adoc' : 1,
   'git-notes.adoc' : 1,
+  'git-objects.adoc' : 1,
   'git-p4.adoc' : 1,
   'git-pack-objects.adoc' : 1,
   'git-pack-refs.adoc' : 1,
diff --git a/Makefile b/Makefile
index 4c84eea6e2e..14197f564f5 100644
--- a/Makefile
+++ b/Makefile
@@ -1467,6 +1467,7 @@ BUILTIN_OBJS += builtin/multi-pack-index.o
 BUILTIN_OBJS += builtin/mv.o
 BUILTIN_OBJS += builtin/name-rev.o
 BUILTIN_OBJS += builtin/notes.o
+BUILTIN_OBJS += builtin/objects.o
 BUILTIN_OBJS += builtin/pack-objects.o
 ifndef WITH_BREAKING_CHANGES
 BUILTIN_OBJS += builtin/pack-redundant.o
diff --git a/builtin.h b/builtin.h
index 4e47a4ebd30..954c0f93f76 100644
--- a/builtin.h
+++ b/builtin.h
@@ -224,6 +224,7 @@ int cmd_multi_pack_index(int argc, const char **argv, const char *prefix, struct
 int cmd_mv(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_name_rev(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_notes(int argc, const char **argv, const char *prefix, struct repository *repo);
+int cmd_objects(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_pack_objects(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_pack_redundant(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_patch_id(int argc, const char **argv, const char *prefix, struct repository *repo);
diff --git a/builtin/objects.c b/builtin/objects.c
new file mode 100644
index 00000000000..2af0f65dacc
--- /dev/null
+++ b/builtin/objects.c
@@ -0,0 +1,22 @@
+#include "builtin.h"
+#include "parse-options.h"
+
+int cmd_objects(int argc,
+		const char **argv,
+		const char *prefix,
+		struct repository *repo UNUSED)
+{
+	const char * const objects_usage[] = {
+		N_("git objects"),
+		NULL,
+	};
+	struct option opts[] = {
+		OPT_END(),
+	};
+
+	argc = parse_options(argc, argv, prefix, opts, objects_usage, 0);
+	if (argc)
+		usage(_("too many arguments"));
+
+	return 0;
+}
diff --git a/command-list.txt b/command-list.txt
index bc361aac8c1..9101659fe28 100644
--- a/command-list.txt
+++ b/command-list.txt
@@ -147,6 +147,7 @@ git-multi-pack-index                    plumbingmanipulators
 git-mv                                  mainporcelain           worktree
 git-name-rev                            plumbinginterrogators
 git-notes                               mainporcelain
+git-objects                             ancillarymanipulators           complete
 git-p4                                  foreignscminterface
 git-pack-objects                        plumbingmanipulators
 git-pack-redundant                      plumbinginterrogators
diff --git a/git.c b/git.c
index 2d27ad4175b..29ea07b02a2 100644
--- a/git.c
+++ b/git.c
@@ -621,6 +621,7 @@ static struct cmd_struct commands[] = {
 	{ "mv", cmd_mv, RUN_SETUP | NEED_WORK_TREE },
 	{ "name-rev", cmd_name_rev, RUN_SETUP },
 	{ "notes", cmd_notes, RUN_SETUP },
+	{ "objects", cmd_objects, RUN_SETUP },
 	{ "pack-objects", cmd_pack_objects, RUN_SETUP },
 #ifndef WITH_BREAKING_CHANGES
 	{ "pack-redundant", cmd_pack_redundant, RUN_SETUP | NO_PARSEOPT | DEPRECATED },
diff --git a/meson.build b/meson.build
index b5ac4403c83..6e905349d4d 100644
--- a/meson.build
+++ b/meson.build
@@ -678,6 +678,7 @@ builtin_sources = [
   'builtin/mv.c',
   'builtin/name-rev.c',
   'builtin/notes.c',
+  'builtin/objects.c',
   'builtin/pack-objects.c',
   'builtin/pack-refs.c',
   'builtin/patch-id.c',

-- 
2.98.0.rc0.245.g55e557da3a.dirty

