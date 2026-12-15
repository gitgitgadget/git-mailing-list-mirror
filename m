Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332693;
	b=QZRdVnU6RsOTlugCjJdcUBcJcqFaXv5ZPOA7Ztx77sIaujWM3keVgwiiMbB46qIkEj1b
	 rfgsztkIWuTmQ/Q9YPujD7gGXdAmkMdqjJR/aoAUJEs4FMutIEJBdIOfvtmK/2Ge3zZSn
	 OgtJFI3rl+AYeIIv29A0VkHdCVLqNF+vhi0/Pjh357d0KlzmsCMyq6V3f/1wugfB1i/fM
	 ZYTVlKGzY0YriftfRHxy2/VB5XirG35asSj0BhFgHf6KWD3GGsaoQtlPe0mQNBiJWQpma
	 /g342MiIjqGwxg3D5ElE49R/DVjb5V4Rq5YSZwHKODszGItdhvsXyrEfOj8q6KQOUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332693;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=kG3csL2Z3Qlk6Wf8z5CJXQeiUQBj35hpPLilw+ibNG8=;
	b=n8yPUk/A+LOVfaRXwUt5iXgUj37vIRJDBCT4fCd0ROvu7ckPLVuBzEYmWuZ3FCY7k/MH
	 hyn4YD2VddKEdij5BI73xE06EZof700+FOg9Sw0vFs95p+UMifVBMz67TxPQ9K0g67Lcn
	 ZJGtVxrmyE+G84iwgjMtiSaUEpyFJEsGLGRNK4bgL/BuxADlk9yM5TCuiOhL6fWg0pTwr
	 qkZADWPsmBzWSuzai7x/AM9z/gCdwEt5GHoS28KO8gk6B3jnT11hv8hhzZ4PWzzmdXQcG
	 iOMEuro82BOyEmUADr101Gap5LLO/qYktbV5e1CVNNwG4jbdazcM0OLN/8KjvmtFJ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=chsi7cXr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ebyPzR7P;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024C4606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=chsi7cXr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ebyPzR7P
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 3824BEC00C7
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:04:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:04:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332692;
	 x=1797419092; bh=kG3csL2Z3Qlk6Wf8z5CJXQeiUQBj35hpPLilw+ibNG8=; b=
	chsi7cXrj+Bmq7vyMEd27KfC9vEVeS4dF0bB5UMt+8H6GDVQximSaUtFabhehPhI
	ddZvPs+UUfdi1S438ZrGcnanxSITwiQ9Zni+SZc4GkiN5jfllACw/QgWcwOGQRHD
	bRLzklIpbgiZLdaoWg/F8El/FCqhrZA5NA9ysQsjNH6YUoLqUguv0cfQCFqBBUQ8
	3bRQ1BjWNfNveWwsyc9tvK8qWkkbQ3ZWOQSpxbGIemVb1MvpAXrbSWGFKgYJTVff
	RZQNGo8D+CzniKLMJxWYe9re5stuWTzC4ICRXji4H3T6sHkilqCvulXXm4OsFJfZ
	x3s19exbCv4ONlQXKFIddg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332692; x=
	1797419092; bh=kG3csL2Z3Qlk6Wf8z5CJXQeiUQBj35hpPLilw+ibNG8=; b=e
	byPzR7PSxzLYOo8Dfv1G73IrZiWZUUdf51BC/LSnq5+MbPjOiwS7o/MXAWhZMh1h
	PXVnychY53BvpmEIgKw60LfTyN9SFb4Ls9r/EmSImrQCYgMxMyDrsx17e2zYrZBI
	SJgZ5RjyYaLDJpCn5CL+0jSo5wID38i5LceWX6p/EeTT4L1NGFhwLsJm15ePe8Ow
	7zoE2l1pHaNryUbKJW4IH+wGgbE88yOIJvt3oIhTUxzFrdVAGOADjia0L1NRsmdD
	203oOPivZdLd+ky6zuG4WOv+aQXmz0A1/6ZsP0rQmVAdQi0t1Xekc/fc+9k3lDfP
	6q+8URYSuCjowTuzv8GCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332692; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IHs/dXgKmWbSyPEgfKLo0TQl/71onHk0kmxqWXYd2v9B9v1
	RZdnljMvpRbxZaP9FHrSc9AUFVBKyh1MtKUJeJyJ79vBijialKIv0L/Zn2FLngjh
	Wz3T7NKHzKaCdg6jq+sEzXW6JORaeWVrX33TrRNUXuvoaAyj0FXoLm28cKSiq+XM
	d0eiXc/XDo7PQ7WWOy1s6/0JkXvu/uWVqZo3ozKWzWiQA4zngE1mw5YdZP8bRw+d
	/Bs7dZ+oEK9y7V1BuSdxIqvNnBozk/wtfvZeborAWGQsPDNFfsJ65fH9FqY1Zwxb
	Oqr9X5h+CbPZThUA0oUKe8JbQvjc3FgxZW0ywgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7CCFRbPDbjosZsuXNhd5uilkkTFEK0PmWsYEF+1EhoI=:5mhhsBmu1dBsX9jzQPs2Ew1SQs4cLt4IaSKDbbQ1KWE=;
X-ME-Sender: <xms:1B4ha8WWKV0Jqa0pndDJQxByXgUOBL13Yl4QxxAValirg-E7bHr9Xw>
    <xme:1B4ha2nPWbRV0qYDFBXam1w9el2tcJQSBmmV3iQUus5QGHALJjXRazXBVHbgOYyiW
    IOUd3qvPA1KKKgpt8ccbMdE_icLqGp4BIK7U8VQFi8LmMX-AO5EbJc>
X-ME-Received: <xmr:1B4ha-CbqvHps4cf9zI43Vg6QHQVMgnPz9cUH53fSDwztfKwWbaamindY6GSLiQRCfgZ5g>
X-ME-Proxy-Cause: dmFkZTEhR2hlW/n44BcoyHr0X2bvfCmu9aNjaqyrgmDt1JMjxDC6wc3G5SDkyaGe/vY1UF
    lD50sJffzP5Ngl9EHAbKb8+gv193rpZEUU7pLcAlyziuhij1d4JxW2sddTm6eA2gmZbiFl
    iY45Iuc3YobfMFI9nEA6HuaOpBwQZI6qi3c8psfd/Xba3nvPSxrhldfuVE12ysW7x4/iBx
    rEaXWuaAkzeIeqSZD62xwhP0PbIR+bs76MCAsNvkyqONM+M2Ihdh0Qwnl+UCxGojakaYJB
    oeO/KcMrtDC9SEZ8e21OVTRRFQzDcDnLs1/TdPcZ4l60inMF9JQOwGUCzBP6SsMDqWvJsZ
    EThR+N9n+Y7dqrZHF3UVBgUwucFpa1Mx2Vfc+VzPZBo9N3Vr8dQYt/zgD4RdaQXyHmBegv
    84NK4bnPThRkiqagZSH4nOXrtB7Yu8VBtxOXE8hf5msPtBmTU+zFvmwzKYrvv0bh1Ilz/f
    6cTXIqw2hTucc7ICgNbjqtfgyGNBSfWEoOomHG9kzfS2Q7dgJeX5aUXTC9RfNsg5M67if9
    WvNY/oEorNdWd/iCiurnCiDfHdY/txDYxdZVJZQ3eNl1/JODTswmOA5/Il/lAP8vaR3OeD
    ZxxGUruGf8hFjvXbiS6rwaYjajG6Pl43eyJTNMkYGIzNuqSLCwxEoes5XsJA
X-ME-Proxy: <xmx:1B4ha2fnCUgI2TOQ-6JI7I3It3USxqOoVfPNlrTIeuZAYtulJbnkZg>
    <xmx:1B4ha5KO2CA1a8oI59OY4GOG4-u9roH_8d6opMhCXjZBeerbHSNmwg>
    <xmx:1B4ha5fLezQE5Yh_bqJbsd2_NoU61gKl4v-X8JFnG-HkgIm7NF2Avg>
    <xmx:1B4haw0MaA4FRJPcmJGNbWnF_gCFt4eKRV4_nsXGzztghT5fbY8-Ng>
    <xmx:1B4ha3trct6zTwBN22AwvzBCY9Wwf_-gwDaoE19nzb8r7znZ_KgZwnfv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:04:51 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b0505065 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:04:51 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:37 +0100
Subject: [PATCH v2 1/9] builtin: add new "objects" command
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
Message-Id: <20261215-pks-objects-builtin-v2-1-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
2.98.0.rc2.307.g244b56dba8.dirty

