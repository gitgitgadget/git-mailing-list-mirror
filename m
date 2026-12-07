Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628369;
	b=oUVv9kp5c6O1ev0fjOFkP8PhaH8ouMLaISIUi51gfHxbaSA+0xOEgKTySDM4rEtz/VKi
	 y72u65uXPB7nYOiAir6hzSEJx7DQ29yaNMonbxd6IDRYeAd2vxz1wKf4Kxp1FlbfuSGPZ
	 8td1dKy0stMcS5BvoWSNSHuTPBZqPpG7npmgmHUweaAzT+l4HdONJY/wxTsVWZpWDn9+W
	 /TzEXuzqABUgwq5wj7UHjtPdHo3gW2p1jVQYnBGYVXqYPJmBkNVK4ult2jSOsq9AW5Geq
	 Pzup8OUXPJwWCetzE+eFwXoNNefv3cPZmRp39wSIDzRAIX7p15Tfj8gW83QGon8tmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628369;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=jQwEdPKcq/0bR6PPHgCQjUUHmn/dnq2E0+JftMD+QTc=;
	b=HOmjF5C3fiPhdkERYw+4X1DXu/7TbZXJ/FP9dQsr2GRwa7S2jCpgFbxkdWUVrw4NPmqa
	 7e9L6kLapnArzqR9uZX0fsrBaWzrWitFmwKbfisCmmQNVsReAXHKkp+lIgrZtqmjK3KL1
	 RFXO2nIyB4CJNygLaPY5ZSiLjWA0txjjhqf355paPkqj5PIc1UGK2DM0P98fFyxhR1OgL
	 rdhEphA5oRiH3rEWcIuoplIg8XwBV/7dsfLHMF06ltAr9O1+XR6UjBQ5CNH2IG7XHC7ag
	 /erq3BsfC7VDcM0Cub0IW0lgRkeYr9Wx0zJZGnKT3XX+8R2AkY3BJ8FxzwFARCK9Q6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VEnG0QwB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="0zW0/oUn";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DCC606A324
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DCC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VEnG0QwB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0zW0/oUn
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6B6C77A010D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:26:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 07 Dec 2026 02:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628368;
	 x=1796714768; bh=jQwEdPKcq/0bR6PPHgCQjUUHmn/dnq2E0+JftMD+QTc=; b=
	VEnG0QwBZo+cx6mMZ2JvVXZpA7HTk6q6WzpQ0/y+/CXPxyq2JtG5Xv6mH4JFgMO4
	KPSV41SeZ9QV3iyj2U9Wp2dm+SEkiA3Ljm4ydffLRR79iM1nbnG5kMPijLjJWjLp
	XdmAL37KgMrawBh2IXUzG7BCGerSkziHG8fF1fzAzR8SETFX0fw288jSTZBcXgAJ
	FYsuJWkbqdG+MGIlH+H8YwUn9FTSD+8UjDqXFvQuxjuIinU6uD9xK3RY9F5M5OX1
	T2+J1121eUaAd4/+vpt122r6ZMV66/kzZA59PTpI3oqlQG380CFJsnNOc1/XfWdo
	Fz4r80ZCNwzSgWwkI534pg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628368; x=
	1796714768; bh=jQwEdPKcq/0bR6PPHgCQjUUHmn/dnq2E0+JftMD+QTc=; b=0
	zW0/oUno075p+P2r8+00BT6QWyq1OfU+srb4TccMSxBTGu6B0pKePQ2DUYKiWqVY
	woUmqML+5wvrRq15ct2PIruwtghT1t6g8771RgaVRSb6BjpSKw1vegeTirACkI8L
	INLNwTrupUv9HfTMPg6fSUhYsp8Vde62CBqL2Me45KHj6Q9CVqN41i8K/nrCWgba
	5qzYvho+ZeqzS0nhB2vsDHuvHMtnLzuyiBGuTNyldSQbp3b8w7ms6fkGPieC8jMG
	w9SDYhWDGnk08SpuaG0gX9AUjf0GNub6VkWRpQWvXQR+R2dsgME0JMVb5jU2yKg5
	NFv9oYFuM+dcITobkWWaQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628368; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:GUYtnerk1bVmz9VOaQCH0OmvAmLmvBIFawFGdVAG26g+gSA
	a+tgGvUxEONQlDMWKeT4ZZUGQ+DTY0UmeYMwxZdmvkxY+RXSZZwbe5YhZQXNB6mE
	cSpdViV+MOCSxqw37YzcUzPKommYoHjevHzx4bKFRlIDZ40DP3sysjyewwS4pVRb
	NOh3BLpcYyqPPHq1WuhWjBduMl2vaXfdWggLGf9TgXDWjCY9Xxxmf8w7u+uTKYtM
	2uKs5dQoZCA+QI2M9R/Nv6fL2EgqV98H9iaNUahV2uRTzCxw3zPRyoYF9PZqVhgU
	SESSOD2xwN617bYQKynQuyG5BMNylZ3zYMeagjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PCQzs3BWfDpimQWRx+JN1w8W/O665aCP5wI8ehb2R+A=:I5PdoKF6A9FPybkCRN5cR6AGFhIHOhWMM6toI6PJboM=;
X-ME-Sender: <xms:kF8Wa7Mu7-cdZDIj5ie321d_V1uoImgXTmGxvJTmPdJvWHF2O6kZtQ>
    <xme:kF8Wa79TY8QVwr9N29BWsbSwvUUKXlZNJPd4OlS1gBcjdo1pgpL2M2v_h8H2-x5GX
    n6O23zF_Gl7_OQil7opPh464DhLSNOXlSDACyl5d2_U2BCf8ZVdJ0I>
X-ME-Received: <xmr:kF8Wa3445eVlOnUpRABf8R5PRp9MhSSwLaW5Hdb4OQYGRG3jF2aUFVXSXyRKKzseONDIFQc>
X-ME-Proxy-Cause: dmFkZTFd2AP/9SeYBh7iLQ835/yMaGrNFULKwZlIkeU15VreMLHnZPdZDFYcQDmP69Y5pj
    K0+cw/gsfjgZx1Ho/AUYpabuvblBFpX73Q+CzpBxtNUZAO4MvxltQGR+og8wJyqhXy0ttp
    TE+/S3SwdFEvWz7T+F/JB+YiYamRnmudVuL2A1WWA5w6+gBByRVTrTKhIRGeRNWJXP21qI
    rHZFMVpPUXrpPy86/GPLj0r6/O5IfAt/RrusFT1Q5h5vNNuhYrtNWsQYOhMt+EcHjVTVrJ
    k5PhYjTOOXYHLEHiqqXJ7I9+CwsM+thYPW/vjYkLc/X1mej4tveiMKHGaGxgLGFylV2cie
    uSCs+gDtIEO9iIss8zxLNdR20qRQ50ezpAw1tVLcXI8W23P/bzUkID+Y7sYsmz8jhvPY9U
    BtXwhMKwcS87MIsoVOKPFsqzZHEMxP5G18faIQaX5V/CQmE1HXCKzDJF+GDf2w6cxAUtgc
    D5EfQLCT8o23McYiWkrH9fYDRBxVZJizl3cZMrjdHjefOtSDhAI9XKSbLvPN0yIcQ+m2jk
    VWl3kIo+Mljvgd4sdg3ZoTfh/M6WeRt1ix48dwSZxqhCtezrdvepqxW+93dGNPK4pUJWua
    itQIaUdvTrxN32pr93ZryYsVUXoKq2MC7yu20YmFxRV+b5yTeEMrnYDdR14g
X-ME-Proxy: <xmx:kF8Wa62KXFOe2SDI_hlgam1r72WVTRg_piyw_RQ8NkJx-oeHQwJPHg>
    <xmx:kF8Wa2D3QGqIEl-kqD3NDgFYC0oQ5yvaNvHzDBZw9nrId7Mq1JMuWg>
    <xmx:kF8Wa01_AYbstjox9kynFxvU-clan12Z5Io8utuYBN3SCCJsRKC4RA>
    <xmx:kF8Wa4sUk2MNGPyb2yEm9fH-zSLKhvhimUUOmMpZ_KOvTmyDKxA4_A>
    <xmx:kF8Wa9-cHrkxHlOQ3uGkaBIdWg5Iupv-ttUZ9xH5u0xkLm7atd7f_CkH>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:26:07 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id aa41b5ba (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:26:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 08:25:50 +0100
Subject: [PATCH v2 3/6] object-file: move iteration over loose files into
 backend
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
Message-Id: <20261207-pks-odb-loose-cleanups-v2-3-7783957b8d65@pks.im>
References: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

The logic to iterate over files part of the "loose" backend is contained
in "object-file.c" even though it's an implementation detail of the
backend itself. Move the logic into the backend accordingly.

Note that the function is a bit on the weird side: it accepts a generic
`struct odb_source` as input and doesn't cast it down to its backend at
all. This is because all it requires access to is the `path` member of
the source, and from thereon it knows how to iterate the subdirectories
of the "loose" backend.

We should adapt this function to accept `struct odb_source_loose` to
properly reflect that it expects a path to a loose object database. But
that would require changes to a bunch of callers without much benefit.
So for now, the function signature is left as-is. But eventually we may
want to change it once we have reworked a couple of its callers.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/count-objects.c |  2 +-
 builtin/gc.c            |  2 +-
 builtin/prune.c         |  2 +-
 object-file.c           | 92 -------------------------------------------------
 object-file.h           | 44 -----------------------
 odb/source-loose.c      | 92 +++++++++++++++++++++++++++++++++++++++++++++++++
 odb/source-loose.h      | 33 ++++++++++++++++++
 prune-packed.c          |  2 +-
 8 files changed, 129 insertions(+), 140 deletions(-)

diff --git a/builtin/count-objects.c b/builtin/count-objects.c
index 3f7b20fde53..d9fac0ac689 100644
--- a/builtin/count-objects.c
+++ b/builtin/count-objects.c
@@ -13,7 +13,7 @@
 #include "parse-options.h"
 #include "quote.h"
 #include "packfile.h"
-#include "object-file.h"
+#include "odb/source-loose.h"
 
 static unsigned long garbage;
 static off_t size_garbage;
diff --git a/builtin/gc.c b/builtin/gc.c
index 68cb04a672d..8f1087fae24 100644
--- a/builtin/gc.c
+++ b/builtin/gc.c
@@ -29,8 +29,8 @@
 #include "commit.h"
 #include "commit-graph.h"
 #include "packfile.h"
-#include "object-file.h"
 #include "odb.h"
+#include "odb/source-loose.h"
 #include "path.h"
 #include "reflog.h"
 #include "rerere.h"
diff --git a/builtin/prune.c b/builtin/prune.c
index d543c3ad2d0..7dfd5936faf 100644
--- a/builtin/prune.c
+++ b/builtin/prune.c
@@ -14,9 +14,9 @@
 #include "progress.h"
 #include "prune-packed.h"
 #include "replace-object.h"
-#include "object-file.h"
 #include "object-name.h"
 #include "odb.h"
+#include "odb/source-loose.h"
 #include "shallow.h"
 
 static const char * const prune_usage[] = {
diff --git a/object-file.c b/object-file.c
index 980fd18659f..6bc4f0ddaee 100644
--- a/object-file.c
+++ b/object-file.c
@@ -12,7 +12,6 @@
 #include "git-compat-util.h"
 #include "config.h"
 #include "convert.h"
-#include "dir.h"
 #include "environment.h"
 #include "fsck.h"
 #include "gettext.h"
@@ -816,97 +815,6 @@ int read_pack_header(int fd, struct pack_header *header)
 	return 0;
 }
 
-int for_each_file_in_obj_subdir(unsigned int subdir_nr,
-				struct strbuf *path,
-				const struct git_hash_algo *algop,
-				each_loose_object_fn obj_cb,
-				each_loose_cruft_fn cruft_cb,
-				each_loose_subdir_fn subdir_cb,
-				void *data)
-{
-	size_t origlen, baselen;
-	DIR *dir;
-	struct dirent *de;
-	int r = 0;
-	struct object_id oid;
-
-	if (subdir_nr > 0xff)
-		BUG("invalid loose object subdirectory: %x", subdir_nr);
-
-	origlen = path->len;
-	strbuf_complete(path, '/');
-	strbuf_addf(path, "%02x", subdir_nr);
-
-	dir = opendir(path->buf);
-	if (!dir) {
-		if (errno != ENOENT)
-			r = error_errno(_("unable to open %s"), path->buf);
-		strbuf_setlen(path, origlen);
-		return r;
-	}
-
-	oid.hash[0] = subdir_nr;
-	strbuf_addch(path, '/');
-	baselen = path->len;
-
-	while ((de = readdir_skip_dot_and_dotdot(dir))) {
-		size_t namelen;
-
-		namelen = strlen(de->d_name);
-		strbuf_setlen(path, baselen);
-		strbuf_add(path, de->d_name, namelen);
-		if (namelen == algop->hexsz - 2 &&
-		    !hex_to_bytes(oid.hash + 1, de->d_name,
-				  algop->rawsz - 1)) {
-			oid_set_algo(&oid, algop);
-			memset(oid.hash + algop->rawsz, 0,
-			       GIT_MAX_RAWSZ - algop->rawsz);
-			if (obj_cb) {
-				r = obj_cb(&oid, path->buf, data);
-				if (r)
-					break;
-			}
-			continue;
-		}
-
-		if (cruft_cb) {
-			r = cruft_cb(de->d_name, path->buf, data);
-			if (r)
-				break;
-		}
-	}
-	closedir(dir);
-
-	strbuf_setlen(path, baselen - 1);
-	if (!r && subdir_cb)
-		r = subdir_cb(subdir_nr, path->buf, data);
-
-	strbuf_setlen(path, origlen);
-
-	return r;
-}
-
-int for_each_loose_file_in_source(struct odb_source *source,
-				  each_loose_object_fn obj_cb,
-				  each_loose_cruft_fn cruft_cb,
-				  each_loose_subdir_fn subdir_cb,
-				  void *data)
-{
-	struct strbuf buf = STRBUF_INIT;
-	int r;
-
-	strbuf_addstr(&buf, source->path);
-	for (int i = 0; i < 256; i++) {
-		r = for_each_file_in_obj_subdir(i, &buf, source->odb->repo->hash_algo,
-						obj_cb, cruft_cb, subdir_cb, data);
-		if (r)
-			break;
-	}
-
-	strbuf_release(&buf);
-	return r;
-}
-
 static int write_pack_lockfile(struct odb_source *source, const char *pack_name,
 			       const char *keep_msg, struct tempfile **out)
 {
diff --git a/object-file.h b/object-file.h
index d43cc4714b8..dcb643d9176 100644
--- a/object-file.h
+++ b/object-file.h
@@ -23,50 +23,6 @@ int index_path(struct index_state *istate, struct object_id *oid, const char *pa
 
 struct odb_source;
 
-/*
- * Iterate over the files in the loose-object parts of the object
- * directory "path", triggering the following callbacks:
- *
- *  - loose_object is called for each loose object we find.
- *
- *  - loose_cruft is called for any files that do not appear to be
- *    loose objects. Note that we only look in the loose object
- *    directories "objects/[0-9a-f]{2}/", so we will not report
- *    "objects/foobar" as cruft.
- *
- *  - loose_subdir is called for each top-level hashed subdirectory
- *    of the object directory (e.g., "$OBJDIR/f0"). It is called
- *    after the objects in the directory are processed.
- *
- * Any callback that is NULL will be ignored. Callbacks returning non-zero
- * will end the iteration.
- *
- * In the "buf" variant, "path" is a strbuf which will also be used as a
- * scratch buffer, but restored to its original contents before
- * the function returns.
- */
-typedef int each_loose_object_fn(const struct object_id *oid,
-				 const char *path,
-				 void *data);
-typedef int each_loose_cruft_fn(const char *basename,
-				const char *path,
-				void *data);
-typedef int each_loose_subdir_fn(unsigned int nr,
-				 const char *path,
-				 void *data);
-int for_each_loose_file_in_source(struct odb_source *source,
-				  each_loose_object_fn obj_cb,
-				  each_loose_cruft_fn cruft_cb,
-				  each_loose_subdir_fn subdir_cb,
-				  void *data);
-int for_each_file_in_obj_subdir(unsigned int subdir_nr,
-				struct strbuf *path,
-				const struct git_hash_algo *algop,
-				each_loose_object_fn obj_cb,
-				each_loose_cruft_fn cruft_cb,
-				each_loose_subdir_fn subdir_cb,
-				void *data);
-
 /**
  * format_object_header() is a thin wrapper around s xsnprintf() that
  * writes the initial "<type> <obj-len>" part of the loose object
diff --git a/odb/source-loose.c b/odb/source-loose.c
index 977c7143005..b84e4424a96 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -1,6 +1,7 @@
 #include "git-compat-util.h"
 #include "abspath.h"
 #include "chdir-notify.h"
+#include "dir.h"
 #include "gettext.h"
 #include "hex.h"
 #include "loose.h"
@@ -39,6 +40,97 @@ const char *odb_loose_path(struct odb_source_loose *loose,
 	return buf->buf;
 }
 
+static int for_each_file_in_obj_subdir(unsigned int subdir_nr,
+				       struct strbuf *path,
+				       const struct git_hash_algo *algop,
+				       each_loose_object_fn obj_cb,
+				       each_loose_cruft_fn cruft_cb,
+				       each_loose_subdir_fn subdir_cb,
+				       void *data)
+{
+	size_t origlen, baselen;
+	DIR *dir;
+	struct dirent *de;
+	int r = 0;
+	struct object_id oid;
+
+	if (subdir_nr > 0xff)
+		BUG("invalid loose object subdirectory: %x", subdir_nr);
+
+	origlen = path->len;
+	strbuf_complete(path, '/');
+	strbuf_addf(path, "%02x", subdir_nr);
+
+	dir = opendir(path->buf);
+	if (!dir) {
+		if (errno != ENOENT)
+			r = error_errno(_("unable to open %s"), path->buf);
+		strbuf_setlen(path, origlen);
+		return r;
+	}
+
+	oid.hash[0] = subdir_nr;
+	strbuf_addch(path, '/');
+	baselen = path->len;
+
+	while ((de = readdir_skip_dot_and_dotdot(dir))) {
+		size_t namelen;
+
+		namelen = strlen(de->d_name);
+		strbuf_setlen(path, baselen);
+		strbuf_add(path, de->d_name, namelen);
+		if (namelen == algop->hexsz - 2 &&
+		    !hex_to_bytes(oid.hash + 1, de->d_name,
+				  algop->rawsz - 1)) {
+			oid_set_algo(&oid, algop);
+			memset(oid.hash + algop->rawsz, 0,
+			       GIT_MAX_RAWSZ - algop->rawsz);
+			if (obj_cb) {
+				r = obj_cb(&oid, path->buf, data);
+				if (r)
+					break;
+			}
+			continue;
+		}
+
+		if (cruft_cb) {
+			r = cruft_cb(de->d_name, path->buf, data);
+			if (r)
+				break;
+		}
+	}
+	closedir(dir);
+
+	strbuf_setlen(path, baselen - 1);
+	if (!r && subdir_cb)
+		r = subdir_cb(subdir_nr, path->buf, data);
+
+	strbuf_setlen(path, origlen);
+
+	return r;
+}
+
+int for_each_loose_file_in_source(struct odb_source *source,
+				  each_loose_object_fn obj_cb,
+				  each_loose_cruft_fn cruft_cb,
+				  each_loose_subdir_fn subdir_cb,
+				  void *data)
+{
+	struct strbuf buf = STRBUF_INIT;
+	int r;
+
+	strbuf_addstr(&buf, source->path);
+	for (int i = 0; i < 256; i++) {
+		r = for_each_file_in_obj_subdir(i, &buf, source->odb->repo->hash_algo,
+						obj_cb, cruft_cb, subdir_cb, data);
+		if (r)
+			break;
+	}
+
+	strbuf_release(&buf);
+	return r;
+}
+
 static int append_loose_object(const struct object_id *oid,
 			       const char *path UNUSED,
 			       void *data)
diff --git a/odb/source-loose.h b/odb/source-loose.h
index 8d4cdac0d50..20f6ec7fa08 100644
--- a/odb/source-loose.h
+++ b/odb/source-loose.h
@@ -57,4 +57,37 @@ const char *odb_loose_path(struct odb_source_loose *source,
 			   struct strbuf *buf,
 			   const struct object_id *oid);
 
+/*
+ * Iterate over the files in the loose-object parts of the object
+ * directory "path", triggering the following callbacks:
+ *
+ *  - loose_object is called for each loose object we find.
+ *
+ *  - loose_cruft is called for any files that do not appear to be
+ *    loose objects. Note that we only look in the loose object
+ *    directories "objects/[0-9a-f]{2}/", so we will not report
+ *    "objects/foobar" as cruft.
+ *
+ *  - loose_subdir is called for each top-level hashed subdirectory
+ *    of the object directory (e.g., "$OBJDIR/f0"). It is called
+ *    after the objects in the directory are processed.
+ *
+ * Any callback that is NULL will be ignored. Callbacks returning non-zero
+ * will end the iteration.
+ */
+typedef int each_loose_object_fn(const struct object_id *oid,
+				 const char *path,
+				 void *data);
+typedef int each_loose_cruft_fn(const char *basename,
+				const char *path,
+				void *data);
+typedef int each_loose_subdir_fn(unsigned int nr,
+				 const char *path,
+				 void *data);
+int for_each_loose_file_in_source(struct odb_source *source,
+				  each_loose_object_fn obj_cb,
+				  each_loose_cruft_fn cruft_cb,
+				  each_loose_subdir_fn subdir_cb,
+				  void *data);
+
 #endif
diff --git a/prune-packed.c b/prune-packed.c
index 00a770795fd..f79bfc4f5e8 100644
--- a/prune-packed.c
+++ b/prune-packed.c
@@ -1,6 +1,6 @@
 #include "git-compat-util.h"
 #include "gettext.h"
-#include "object-file.h"
+#include "odb/source-loose.h"
 #include "packfile.h"
 #include "progress.h"
 #include "prune-packed.h"

-- 
2.98.0.rc0.245.g55e557da3a.dirty

