Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857407;
	b=tkNyyChvC+cQcI9gfgqZPv/DhOhrQdQmTPd+EWVR1lQykbQjhfymmT1EjQnfCK0IZaRT
	 GOWyRAAP9mWvY1M5+5TT7BXixPonNQCg9AscJY+Z413vPgMiOVjspx6ExOQUNtJWaIlEE
	 ItDVoK04HEdUPNYxh1iCGcM5dUta33AEXIj249GRwrIk/HYDpRqD1DZE2LzXUVBUSx+92
	 z54FgYw7nHrs1dkgupTXjLNDH7VDAomoqhPTfVDZCrV4fJaoN15UYB5NUYiT6IbO6ouge
	 ZO0/t/nZWey90sjKKBBSQxkFbsqmU+rqni0hcM8MSn7td1yR3wxGT90xpCl5Ygj6meQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857407;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=GiEgRoKibzsqLRwLljPunPOcek+F20an4dKgGuYoEUY=;
	b=v6uDS9WziZP2wWlNyY1UMBc6Evvst4eU6ci5yb/zir/9JUbawu54Vqj8fmCNlwRHy91d
	 gg1KQTNqFBQOKqbq/QKZrF53vtdFeXFYrMORs8XVvPEgqEqhU7MUEaD/9s34U+jODoBAm
	 8A3sArMz7bUQ9tsxUexo5vg/zYjhK/+YBaEd8oFKSHW4zcomul59l7+28RCEfZmpWCIwl
	 XOLfTeYrCx5wcrzx97cTi+T7OThOr51aU8VIa3GiW4GpTjVpMES8hr5oZktmm1zXymiWy
	 3pW2Xl63lh5wUmT0CRCmPELgsPq7Ltdka7mFJMYvzxCN4yPeVq3/6tUSxkWTB0pDnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FvpUkVJ+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="QM/+ZAQh";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD8606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FD8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FvpUkVJ+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QM/+ZAQh
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7F9E37A00F1
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 21 Dec 2026 07:50:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857406;
	 x=1797943806; bh=GiEgRoKibzsqLRwLljPunPOcek+F20an4dKgGuYoEUY=; b=
	FvpUkVJ+MFnUQqytTlVpJvfiJpD2kiXOYIrCez5KbEl/RHA6U2/CmD7xWyq1Wob7
	Pjz1wEm9pckUGauwuP+EEcC47PrS7CM3OnrhYN0Qqo8Wq9S4CJKv3WXTiM0KCNEC
	A9Q9xzFUUIKsRnYUvPm4HOUgCBi0jcbqNPJK0qfeEYi5OHqB0sQVyfE7/1+lrblS
	7X3kiv3xQgkEnnOP6E3aq9d+vZMZtZ10pCD52aAW+ivMaTr1vCUdYYFPCDUi2AyS
	bjFhKV2K9RhQmBWMW6RzNoJvVi0AYpjXl8xHXVgQGYLvt6yluUn/pvCDY3pmnpVz
	L84hhm478AQV/Nf5gonBJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857406; x=
	1797943806; bh=GiEgRoKibzsqLRwLljPunPOcek+F20an4dKgGuYoEUY=; b=Q
	M/+ZAQh8LC0/hRnhraholWMyTFat98FGbTxLJ3fjpjzN24OFfv7kONeBftvUnz+L
	PTOGVwDjFPNHsTCfT3dLOw29I1qJHNioYyPhfW8jbC2w356Kn1s6Lv6BjCLUD7Oe
	cXqSEEadQwZZFWX3ON5noaqAEZ7v3lP2S37jMiD+77O6JKrGRzgh17LJH05Z5sRT
	FoVeonrP3cotK/MrtjIcnXp/mLe1m3jHse4nNoyDum4fmCgfXyl7xq3Ads6VA5il
	RAhx8YIwaklRc8WTny2BRa4e9cageo9J3xQU/H+6ixTgjfqgamzy0UtuujOQmgTB
	VNzB4lzRH3OfknSSHKFjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857406; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ke00lAGxc5ar/xzFWXuIFYAqpaqN2Cz2vB0GywhwkQwdUlO
	idVuvUDtWn+gqmgORaACZN4X4rTrUyRww031MUUa774Sa3gJNdJV1tsiU9XyLMis
	mzub9h2thPsswuqySGFmF6sn0YjfxHIxXSiL4OMSVPg/I+c/7RAi82UQ2Oe8CPrv
	fPdZMSeKkTuhv+pIGgK9oFZEZCn58b7VZdSlr62bwNPlZdZVFsOaRNsCYc/qaXZO
	34q+NthPtZrR4816cL1tYdT+o+l76VrD10sZNf9G4WJhO/Hxj5deKxBFh8uygwgV
	N66M/CTYYRSwFCKlGHqbOSDtkHX9UqYM72vD7TQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fWmJ3d38I9KhYZPoaSEkrqZkzcOGzM4Lig9Gt575kyc=:+Piu2WWSDmWmKMBZJbldY1Hc071WPAbrDo0o+iLtAvY=;
X-ME-Sender: <xms:fSApawc1fYbVLs0FQoOF-SMeNrvK0bgu8Qr6Z86Oq_1tVL8licHaHw>
    <xme:fSApa5rVOWc8c5zZGb_eYDgMosgmX66mtQJbvLckYvp0Icit-zNEc37M4LhnvX5wG
    VpsDlGL7ytRwt0QZ0YP4cTEC99Ja0JM3K4adG7CkdNfZNCehTxdtQ>
X-ME-Received: <xmr:fSApa-5W_pO3EIsDD7dBRxP7umZ5XkLsnx3etkamwTZ9c_6r0fsHXw>
X-ME-Proxy-Cause: dmFkZTGEL58F0jTPClTtdq9vJA9/IulQ6tqNACSQ42PAc8zn9b68+TVexfutujg38APJO/
    LibnpRWFP7iUcz1NDXjkhYuZx4pyW2ZIvOpXX+bEtwU4pvYhyj16JhEbSO03bAi9WSxpdb
    JlCAAww2lesleoSHxLeYdwj5Q5sHIPqIZQrvXMvRmjqB0doyLAGFgXWVgHq9Xgsez1vQXV
    ptsLah+YbI8pAxT63tcmav94ozDp3CC7D3JRLh7cBqVhhRbHXb6Omnn8gI7hRiSm0i5Ext
    39Q9LKPGOcyFi31EwNAMSbDuJ8/ZmnutDVLmRW54J5g98jXatpdz5X2UxhqoNM4WLd6Jdr
    KVRGE2M1It1F7fHYVGE0/8zNHrylrGoojiEi0136VyAjTzcSLunrAwDXumNX5C8ABkVJIe
    yqMWxhC5hxWKJXdhZyE227agtSgB916t0V6zf9fvR7+2lJJdkpeLeZCU+4Ya9Oh//tt3+0
    B6oLfCP+1EKQDyAjcy4tAjjN/9zeOBJAZLnX3+hDzwCvyA0IdIdPYsRV/SnmB+U99Hfulm
    h7qBnYXpU9bXMkLQZIhxTTKAnfq2lD9Rx6wOqWzIySCL2hGg4vWvpuKt95nuAhL5+dMNfr
    shDsUni2yVTP6VcGtdBeAYyiOROqnYSPwM2HybBOPPEaHP0etPR0nxQBmjvQ
X-ME-Proxy: <xmx:fSApa_pal_VZkpkyggE9DipDmzpNYSCFNpBzIOZ0XhYGg8ujtgRuXw>
    <xmx:fSApawjUB6JqKbj9-vT71xZaGue37-Fn04Z7PKBPmjvi8lPxuBH10Q>
    <xmx:fSApa5L4xXdZvrUR2PxCap7JUxEHIAlx8kS_IbpUU7UkLBwgXp61Mg>
    <xmx:fSApawAMCQ3F78u7jIjFPJo7LMhAMJXuKf4CXUObiH2dP6ySomCxng>
    <xmx:fiApa1QtAWlW3dUypb44wjd2FwZD7QCrgDk3wriZJU45YhPKWdSuiCeS>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 525f3abe (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:50 +0100
Subject: [PATCH v3 1/9] builtin: add new "objects" command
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
Message-Id: <20261221-pks-objects-builtin-v3-1-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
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
 builtin/objects.c              | 25 +++++++++++++++++++++++++
 command-list.txt               |  1 +
 git.c                          |  1 +
 meson.build                    |  1 +
 9 files changed, 63 insertions(+)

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
index 00000000000..f919abb96f3
--- /dev/null
+++ b/builtin/objects.c
@@ -0,0 +1,25 @@
+#include "builtin.h"
+#include "config.h"
+#include "parse-options.h"
+
+int cmd_objects(int argc,
+		const char **argv,
+		const char *prefix,
+		struct repository *repo)
+{
+	const char * const objects_usage[] = {
+		N_("git objects"),
+		NULL,
+	};
+	struct option opts[] = {
+		OPT_END(),
+	};
+
+	repo_config(repo, git_default_config, NULL);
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
2.98.0.rc2.307.g244b56dba8.dirty

