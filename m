Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511389;
	b=c4oDi99vzFVAGOaLP3xwlF/4LiC9iFf9dCK9CBzYQVUmr5+HLJkNraENOITbz8hotLjH
	 R61Cmda24/t8exXL3DY417fXxBxrPkMLvC1sKb2n2Hc8576bWyBw5CDYKoMMwu4D5kiJN
	 VlNV68tpFhxjgN6YaNAPfFYx79T8uSrC+opSden/8if54zjlaQZ23cUaOn3h7QzilAGqa
	 fjJGIBCZI7O7cm238RmrEt/5CfBdLVBwLcc0zcoP8vMyayi8NLN6u1aZ0jyuenUvqZzWt
	 gkpaZC9bxJTC/0uoM+3dfjDKvO1YATtHP+vTOsL/xjcj7cHaFXKpXmQQ/XRnE2gKyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511389;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=v5pIl2MYBK3u9aPv/wlnC/UWz1BB4pefDlFKPefgIGE=;
	b=rHqMinR1kYEcBo0OimbEYmaz3eqeGA674y8zz1AhOKth/iJ8uRz2UbZayzZAubl58ChB
	 oW/PpYgW6zvqPweeQdSwMDtEtVq5OEyL10XoQb9ijQUh73pht2ouHqjgfPd6hQGijwAqN
	 YjYPF8+bGG0+jM40ScZ7NenYgyhZYO7f+9vQSXPSfqhwQqxsqw0Xk4gBMoGA5X0mO5Mtq
	 R0WENdTfVEJU7DkwH8FMZeFt3cVGgbhZc9QTc6EslyH8owNHSL5w20zZn26Sbk9/nUUQM
	 39JZTDA3YaB9jWcwNTMNRVCKOnrMDbPM3HGklnN82sAcxS7kAPjyqnNhDpnlCt7kjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IqmV5C2C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mnpLt+cD;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331BA606A33C
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 12:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331BA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IqmV5C2C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mnpLt+cD
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 514BF7A00D8
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Thu, 17 Dec 2026 07:43:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797511388;
	 x=1797597788; bh=v5pIl2MYBK3u9aPv/wlnC/UWz1BB4pefDlFKPefgIGE=; b=
	IqmV5C2CgTza4+7fLo/5271yarS4oWoFBAfmI7mog2b1j3KHOkbtw/13EJ0+ecPE
	5BItmjBoHULt8aCi+8U5Ie42kSXX/nuGEhtoY1pbO3qJ94V7BQm5O4hcqWWPksh9
	6PmYRDYq+3H3DBKZedzKIqy7KGhMqz+U6hM3hsbaVFcJC3EpLbcTdTDvnLe7hMjW
	THjsJUkN/ERFa46IRWobOEaft2ZQ8eK6IpMjGZhikDaI9C3ITU2hSVLMUFzwruxZ
	juP+yowjK7TsvRnx9Ru0UVWfqMjonM8pmDG53SD9L1ROKLTGBn5W0iUtnfcdqaVt
	3rGPnofQiiNmL/EqjyAbBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797511388; x=
	1797597788; bh=v5pIl2MYBK3u9aPv/wlnC/UWz1BB4pefDlFKPefgIGE=; b=m
	npLt+cDT2C/HGa5zaSXoPUfT05f5y1uw4mx5bvs07rHQ6k13wgSP8kThJLsSiQHT
	1xB+2uXjAyKr0wACiCE2A+NnzbOxChlYwM9XQ61z0DM5fqyWWPJPVBGhp3pvyIm+
	Dl/2YsDBeu+74+SUDW8uOYzK0y5WHfI0RbSruPLqckHLbnUwAMIbV+RGWagKqFfz
	Fk67UfS+34aTe9ZLQPsMxq2J0N0XMBs59g5ittZLuk7JJvnyqIGXocb4c97/A19M
	0PuoOkIXa4RKrhtcFG0eip2AkFiSeUVBidfpqKS39uK6pUCmKIZGkRiLDgb9R4IZ
	l1UedYvtklRyd94m5BuAg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797511388; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qSIg8Ygw+r4voO4oG66MKW9pr5fzMePU4JlciaSSNfvsc8/
	DNo0bO4hp+A57nDl6dXVG13IPpPWJoL+SFVX+OUVsjs3qs+sH05lXeC075c2uu7w
	9GAysC9xkUcTRlUxwjLoRzGCtuklXN3fluLHQ2bLUZwo1ZneEyKevVi+i1Kga4ks
	2BuPA9FDqEY9+fUqBDj6oohtfhXIo7V3OT5dFm8gvH++/Ro64zy2n9M030Iizcik
	cUYbtN3Sva26aOa/QxU4nFwW1gLM3SxJakjcfX8d+k5TCiJ7xV7Y9OkQplRk9O1J
	brw1DgEazxZjdkbgq2QYs81A4yCDxTUStFf92aw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:17qO2ZqzoAZLRYwGZrtShlFOuqbPG5S/u1zxKkwN7Zg=:Je/GVkhQXzhKYjYuQ0TFeG2LZDHm6eZCNQpBdo2Hmhw=;
X-ME-Sender: <xms:29gja8nDC0mamaDKqsdOoFg6S-FnqDiAHuR0Vd4HKe5wqueS1rWtgg>
    <xme:29gjaywH1R3vltiiog4jDZBsZnUWLZ-HbWaoDkQcglCzFfWkbWVsbknaAHLRQYWuN
    d00YGVKITCF3gsr4fYLCUsL8MSZiwO9akeA03baBhyFQJuccUMbXnQ>
X-ME-Received: <xmr:29gjawQB2FjSxxeTVKaN6SuHkMyLYUzlUxF4kn3GEYTXJ8qtHTAbA7v58LFjBn15sltqXKE>
X-ME-Proxy-Cause: dmFkZTFuK6a07EHsWQgzfQNQw7q6d17Qt4Lod77IYKZUSUXBNZ0xht1uymuz4Xn5dehjBB
    j2APIFunWpdCVGKprn0poIj5QIgw2P497w8xcf/GHWb2O5IW3uQhPmHNmJPsRmjo3Eq+3K
    rzvKPBtjL6x8eLUFy90dkrT0hFBV3Z8TQayw53z8wGiPCZvgtt33XsXtpvbPKBYigQIFLE
    kgnOdj8OEkXyOw3yIAE96wwf2oZZZLEWPGry5+H33N/Hqe6j1qKEVz83z6Ax9jpRgME83S
    V1m5GY6+WwqUy/JFAWLFvqu/vehF1gSaiFXVOPyZDimKk/taUMWXBfwCOKt6VgDSfGl/JK
    gaHX/wT04QI9Qor2f7yCMQZFLTOTiu+JpjN9mY9JD/oouLW4pO98IemVseC/bU8wpGrHTY
    2Zruw4Z3uMN5lzgkUcx8680Sc5c0JbFYcu2qA1FkRL1mBNb+uNKBZ2b9XmrruHoIkOgJ9P
    g1l3yPF/fMxblt83aiYN2uRFG9eyLfOO90DyplcVpzNDRZRKxFRKvADmW+qCoD37yxM7tu
    W+XuqPZ/Hb48+eBPZWZUtj743Pqmg3JVLfJpgQkvjjq77d/U92F5hGkgVQoVh4uc3DEMwX
    jJ63y0I6mY0kGrzHbcp1TIRlF/DQHKIAlcMdfrmIO+rgOD/ti0dBu0mAaKXA
X-ME-Proxy: <xmx:29gja9uHB7XqORj_kZBur9PAhdxPJpVbXt0lDy563DeH28xTqNazwg>
    <xmx:29gja6uPTKEf5_M2jyz6LrZ6d772rK2bAsKWEGjJ-wlMRoya7Lm_6A>
    <xmx:29gja7y6-_Pc8v9WcnrDzq46Hb7oCV1w3oPAicQqhVa0j6p-RednnQ>
    <xmx:29gja4hzQkhVC_BFHhFBae71oFGL69EW2jKHyLK_jUAUd41NLNbD3A>
    <xmx:3Ngjaw2EKRcsK9ot3X7IdPv3r9bWdv6wX5ISp6cUz5sVfMjKh5o1ZJ2g>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:07 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b812b4c7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Thu, 17 Dec 2026 12:43:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 17 Dec 2026 13:42:51 +0100
Subject: [PATCH 1/2] builtin/index-pack: fix deferred object checks with
 "--verify"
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
Message-Id: <20261217-pks-index-pack-fix-deferred-checks-v1-1-ccdca1b1d3a6@pks.im>
References: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
In-Reply-To: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

When git-index-pack(1) is invoked with "--strict" or "--fsck-objects" we
verify that all objects in the processed pack are well-formed. While
most of the objects can be checked while streaming the packfile
contents, some of the checks have to be deferred. This is the case when
a tree object refers to a blob that is called either ".gitattributes" or
".gitmodules" because we have special checks to verify that their
contents are well-formed. But as we may not yet have seen the tree that
refers to such a blob at the time we process the blob itself, we queue
those blobs and verify them after we have processed the whole packfile.

These queued checks read the blobs via the object database, but that of
course assumes that the packfile is accessible via it in the first
place. That may not be the case though when processing a pack that's
stored elsewhere.

With "--strict" we work around that issue by loading the packfile into
the object database directly. But we don't do the same with "--verify",
and hence we cannot find those objects. The result is that we instead
silently succeed even though the objects are corrupt.

Fix this issue by adding a new option to `struct fsck_options` that lets
the caller install a custom object database source. This allows us to
create an ad-hoc "packed" source that we can install the packfile into.

Note that we could have solved this the same way as "--strict" does, by
loading the packfile into the object database directly. But that assumes
that we're using the "files" backend, so it doesn't work in the context
of pluggable object databases. This will be fixed in the next commit.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/index-pack.c        | 31 +++++++++++++++++++++++++++++--
 fsck.c                      | 13 +++++++++++--
 fsck.h                      |  7 +++++++
 t/t7450-bad-git-dotfiles.sh |  9 +++++++++
 4 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 0264c18c5f8..7e13ad2cc03 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -21,6 +21,7 @@
 #include "pack-revindex.h"
 #include "object-file.h"
 #include "odb.h"
+#include "odb/source-packed.h"
 #include "odb/streaming.h"
 #include "oid-array.h"
 #include "oidset.h"
@@ -1604,6 +1605,25 @@ static void rename_tmp_packfile(const char **final_name,
 	}
 }
 
+/*
+ * Queued object checks may have to read objects that are contained in the
+ * packfile we are processing. That packfile is not necessarily accessible via
+ * the object database, so we make its objects available via a standalone
+ * source that we pass to the fsck machinery.
+ */
+static void setup_packfile_for_queued_checks(const char *idx_path)
+{
+	struct odb_source_packed *packed;
+
+	if (!do_fsck_object || !startup_info->have_repository)
+		return;
+
+	packed = odb_source_packed_new(the_repository->objects, "", false);
+	packed->initialized = true;
+	packfile_store_load_pack(packed, idx_path, 0);
+	fsck_options.queued_checks_source = &packed->base;
+}
+
 static void final(const char *final_pack_name, const char *curr_pack_name,
 		  const char *final_index_name, const char *curr_index_name,
 		  const char *final_rev_index_name, const char *curr_rev_index_name,
@@ -2108,14 +2128,16 @@ int cmd_index_pack(int argc,
 						pack_hash, opts.flags);
 	free(idx_objects);
 
-	if (!verify)
+	if (!verify) {
 		final(pack_name, curr_pack,
 		      index_name, curr_index,
 		      rev_index_name, curr_rev_index,
 		      keep_msg, promisor_msg,
 		      pack_hash);
-	else
+	} else {
 		close(input_fd);
+		setup_packfile_for_queued_checks(index_name);
+	}
 
 	if (do_fsck_object) {
 		/*
@@ -2133,6 +2155,11 @@ int cmd_index_pack(int argc,
 
 		if (fsck_finish(&fsck_options))
 			die(_("fsck error in pack objects"));
+
+		if (fsck_options.queued_checks_source) {
+			odb_source_free(fsck_options.queued_checks_source);
+			fsck_options.queued_checks_source = NULL;
+		}
 	}
 
 	free(opts.anomaly);
diff --git a/fsck.c b/fsck.c
index 8f68112b6da..e6bb40a5352 100644
--- a/fsck.c
+++ b/fsck.c
@@ -4,6 +4,7 @@
 #include "environment.h"
 #include "hex.h"
 #include "odb.h"
+#include "odb/source.h"
 #include "path.h"
 #include "repository.h"
 #include "object.h"
@@ -1327,14 +1328,22 @@ static int fsck_blobs(struct oidset *blobs_found, struct oidset *blobs_done,
 
 	oidset_iter_init(blobs_found, &iter);
 	while ((oid = oidset_iter_next(&iter))) {
+		struct object_info oi = OBJECT_INFO_INIT;
 		enum object_type type;
 		size_t size;
-		char *buf;
+		void *buf = NULL;
 
 		if (oidset_contains(blobs_done, oid))
 			continue;
 
-		buf = odb_read_object(options->repo->objects, oid, &type, &size);
+		oi.typep = &type;
+		oi.sizep = &size;
+		oi.contentp = &buf;
+
+		if (!options->queued_checks_source ||
+		    odb_source_read_object_info(options->queued_checks_source,
+						oid, &oi, 0, NULL))
+			buf = odb_read_object(options->repo->objects, oid, &type, &size);
 		if (!buf) {
 			if (is_promisor_object(options->repo, oid))
 				continue;
diff --git a/fsck.h b/fsck.h
index e77935c8a9f..a246d9d5b8b 100644
--- a/fsck.h
+++ b/fsck.h
@@ -166,6 +166,7 @@ struct fsck_ref_report {
 	const char *path;
 };
 
+struct odb_source;
 struct repository;
 
 struct fsck_options {
@@ -181,6 +182,12 @@ struct fsck_options {
 	struct oidset gitattributes_found;
 	struct oidset gitattributes_done;
 	kh_oid_map_t *object_names;
+
+	/*
+	 * An additional source to consider when reading objects. This can be
+	 * used to verify objects that are not part of the object database.
+	 */
+	struct odb_source *queued_checks_source;
 };
 
 /* descend in all linked child objects
diff --git a/t/t7450-bad-git-dotfiles.sh b/t/t7450-bad-git-dotfiles.sh
index 72c7f6f73be..cf4d9631aa1 100755
--- a/t/t7450-bad-git-dotfiles.sh
+++ b/t/t7450-bad-git-dotfiles.sh
@@ -170,6 +170,15 @@ test_expect_success 'index-pack --strict works for non-repo pack' '
 	test_grep gitmodulesName output
 '
 
+test_expect_success 'index-pack --verify --strict works for non-repo pack' '
+	rm -rf dst.git &&
+	git init --bare dst.git &&
+	cp odd.pack dst.git &&
+	git -C dst.git index-pack odd.pack &&
+	test_must_fail git -C dst.git index-pack --verify --strict odd.pack 2>output &&
+	test_grep gitmodulesName output
+'
+
 check_dotx_symlink () {
 	fsck_must_fail=test_must_fail
 	fsck_prefix=error

-- 
2.98.0.rc2.307.g244b56dba8.dirty

