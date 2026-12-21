Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857421;
	b=i4NhhO0ZJOicm9kVgM1X46SNYmqoYS38KUFrL35Wy3NPHuTabFNPSdAuzlFibjgZaoUL
	 f9eg657p2916GFvUl+EIWja5zoAh0MGcvKfe90sE0Q8YMd5fuTtMtoZAoloKuoaI/LOlK
	 RRb3wdhvzHXsotFpkOPk3EbMGatNg99LxIWa3AppL7g1AgvceVx5OsxE5XieXJdJAWV1E
	 urCJzMukwL8+h+m/hIZHBcLrR/kgc9f/AHm8Cl/qMTx2Kkhe5hMV9ik6RXWmGp3BD3kVV
	 pNMtJMgw8frqGO1flzo6GqZloGspN4w0VbvDuQEG54ztl9Pf1ZqOhFIFUGRYodFa5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857421;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=DPqTbWpQp8btS2HUnC3PDo4/9gRWtsLGdacWGXlFVuM=;
	b=rjGkKXOc/DZbGgASkOR7dGWju8yAVoJxKfHTfYH00V/C+7zHBfx06R4TkgSncuP1C/Yr
	 ErjzQzb5ofikYdOn1SSLPa5nHRy9wxG/q+9gFXSdu5E/0+9PdWpQclcqA2wKZx4MdXMyd
	 cP4ZcPvv34WUuAT5CxDqHDtRcfRDMSX0W7KWBQ6XKIOBgGpqWB4Xkm8Ywi4KZU7tTgFUW
	 hCdcbv4/fBo3jZb0gy2wbyjPv+TS2HRcP5/prLgoXvacXTAK9a2L7/4grRTuZrrQZ3D8C
	 XeNUJPR+AaxPYtBZ4qMHbasTDRN1Ba4KvdT8a6HY/DLbP4Y7vKfM13IllWi+SKVgFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BgiONF0A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="t/QYzlwj";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E38606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BgiONF0A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=t/QYzlwj
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id B83A71D0014E
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 07:50:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857420;
	 x=1797943820; bh=DPqTbWpQp8btS2HUnC3PDo4/9gRWtsLGdacWGXlFVuM=; b=
	BgiONF0APy70jI3pnz7518rk8JcK3jt0APGIDrzioVSz6HcQlzPuI/2PP+Il1Rvs
	4z8VDbxiDrxHFnSprFQC+hHFHbYtTPXnqDk9qYMJ7D+nlxhSxNJSOVSUY0HVR5aE
	nAo+xmn0cRYAHz4wXPdlhK6RrLjFgjoNkLojpDyP2VtOsaDYR74XP9kJRStVXcdq
	Zso3AcU7WPgJhtSM5zAcXyIEd35ji77JcYpwbnD5NaumhqhGPqkPgVdm0itKrKWo
	5bbJMX4UFTyVR9FoUk5R9HA59Hw3Isv8NYA0o4+Bx57TtkL0v8JlMO2Z0MwbcQYS
	mFJCukzTJfeZPdOOoL1fqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857420; x=
	1797943820; bh=DPqTbWpQp8btS2HUnC3PDo4/9gRWtsLGdacWGXlFVuM=; b=t
	/QYzlwjj8RrlDOdqrTF//vg82TMLqZ5Yiuk0vlbPmcneqlowf6Bg2tilyfNXnWFh
	6GXiehplPe/Kgae4wQAE2CVUYEcmCjK/fy04qrHhU0n+S533pOKC71G4R6e1TvUq
	3EZg8+vC6x9Nq7LM0aMG819sEmy6DnIxnNokH6dRQMDfH9uL3adPsrlA3d8STSTf
	VZPnJCZtgdzfVTphsTObLr4s024iJejEfRvt+dpbAgsSIfLamxbgj/erJ+np05BW
	4TZpeZDcC/R5CYLjrvsI9OJ9CmNZaDrvmtp+Ce+QQGW7lNPmYLH23CCJtm1RlZ7O
	GdlfsItV3slhU2dvn+JJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857420; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MTIYXx8wBHduEHzLm747tSwsg0mo0B4n+JqEFoCFCs8dzNJ
	8eTzD9idrSU9sU9micdu0JKerXjzqRd2hKXZxBfjkjCb+fl9StxwMsA6Hi3v0wL7
	r+1orgIPbXbTR3kk030VMUeT3wrpzU/omeF+8RVeVB/qk2t3/IkxALtIgAf0Si4p
	h21UoWMWak4NzjbabTXJNKigL/Qp33DVvAG17/GfjgHqOpRSp2NeFNlcPyk7lVzV
	DNlKOXxd90D09fLRoJLP7TnF4KwAa1ftMSjfQSQe8dtKYjjJ7I1mIqUc9NFiaFy4
	0bGvyGFKwRF6fYlXh/Gie5ztY5EE0IkvE9SxMfw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7H8DmHLdckE26r3fb35LKwtgdN9WaZ0HZE2mXXY6Bpg=:Hd2A2lEQAsfdcEokM5dCWeiR8m8qgDRSP1dud4XHc3c=;
X-ME-Sender: <xms:jCApa18NbHHxYy-GaxbR7I9-S2FjZOEghUvCH8e20CMyBL8AfbT5uA>
    <xme:jCApaxIDa8ZUF33Sq2X1RxCDFEnjqS8AQucAeA5zLHTMQ10hGHZqNOCF4nRd-u0C1
    ZeDI2L0x3RRgD8jVoqQzNq6pmAM1UDoRJNyQpJA5shU3k6tE4H8LUk>
X-ME-Received: <xmr:jCApawaDaEUN7_3yespx7z7woV0cLnf5Q0LEsO6NswUph-__FA7nYA>
X-ME-Proxy-Cause: dmFkZTGEL58F0jTPClTtdq9vJA9/IulQ6tqNACSQ42PAc8zn9b68+TVexfutujg38APJO/
    LibnpRWFP7iUcz1NDXjkhYuZx4pyW2ZIvOpXX+bEtwU4pvYhyj16JhEbSO03bAi9WSxpdb
    JlCAAww2lesleoSHxLeYdwj5Q5sHIPqIZQrvXMvRmjqB0doyLAGFgXWVgHq9Xgsez1vQXV
    ptsLah+YbI8pAxT63tcmav94ozDp3CC7D3JRLh7cBqVhhRbHXb6Omnn8gI7hRiSm0i5Ext
    39Q9LKPGOcyFi31EwNAMSbDuJ8/ZmnutDVLmRW54J5g98jXatpdz5X2UxhqoNM4WLd6JT9
    pkiM1SDPJKHrnKJ/nCoogUQbOyMZaxecvz+n6jPX3Cf7zLIwi3VC9Z5jyOCZbTtnHIgCT8
    LkxNVQYLQ26WRdA0OnPpBNA52zsURWS813O458aDuY2NpWsz4VAlFRI/qBw3b5C0x2XHaf
    aJdAau0/+/vpvvafyrxDJMwzg28ZyglLbQ2+N3QhTNuruU8vwwgKOdAsoeobtN2Gxu84Ql
    1K/UshX+ZjoymXtcWOEj88Zea68j0xJFPGQvPDo5mkwOWxIKqgdkgognlr+DvWS/8Qo4DK
    SK2XB2nKgCtCdHXf/nFN6xs3vVm9arxb9/8WzPKHX57SzyKydivuYCgzNxaQ
X-ME-Proxy: <xmx:jCApazKxiVmAZNaDYT-3GrFFFxbYG5zETVCMq7Bnk_bk6wUO9KRctg>
    <xmx:jCApa-DZTPWAifVQLZSHN8qwNtHbQkqhcYZCkj180KSTFs4jp_ZiWg>
    <xmx:jCApa4qFiaLoWN6s-hep1gImGdkbOEhpO9Ub0D55tBUu7DtWlAby8g>
    <xmx:jCApa5jhkvcgKpq8dDH8TBJfTsKyvZqrUg1jG6EKydiKMRuuvqHUdw>
    <xmx:jCApa0y93YJMwXpCNFyCukrUWgBq2nYFQ3mCYl1lF3ntTB-XITxJD-W3>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 4ca94abf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:18 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:55 +0100
Subject: [PATCH v3 6/9] odb: rename "incremental" optimization strategy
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
Message-Id: <20261221-pks-objects-builtin-v3-6-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

When passing `ODB_OPTIMIZE_INCREMENTAL` to `odb_optimize()` we select
the strategy used by the old and venerable git-gc(1): we pack loose
objects into packfiles, and eventually do an all-into-one repack when we
have accumulated too many packfiles. The name for this strategy is
misleading in multiple ways though:

  - There isn't really anything incremental about this strategy, as we
    perform full repacks very often.

  - The strategy is used by the "gc" task of git-maintenance(1), but
    there isn't really anything indicating that.

  - Even more confusingly, the "incremental-repack" task of
    git-maintenance(1) does _not_ use this strategy at all but instead
    uses an entirely different strategy.

So overall, the status quo is very confusing.

Rename `ODB_OPTIMIZE_INCREMENTAL` to `ODB_OPTIMIZE_GC` to clarify this.
The new name creates the connection to git-gc(1) and disambiguates it
from the "incremental-repack" task. This is purely a code refactoring,
the change does not have any user-facing consequences.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/gc.c       | 6 +++---
 odb.h              | 8 +++++++-
 odb/source-files.c | 4 ++--
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/builtin/gc.c b/builtin/gc.c
index 68cb04a672d..c6d98427205 100644
--- a/builtin/gc.c
+++ b/builtin/gc.c
@@ -550,7 +550,7 @@ static int maintenance_task_odb(struct maintenance_run_opts *opts,
 				int aggressive)
 {
 	struct odb_optimize_options odb_opts = {
-		.strategy = ODB_OPTIMIZE_INCREMENTAL,
+		.strategy = ODB_OPTIMIZE_GC,
 		.keep_largest_pack = keep_largest_pack,
 		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, aggressive),
 	};
@@ -639,7 +639,7 @@ int cmd_gc(int argc,
 
 	if (opts.auto_flag) {
 		struct odb_optimize_options optimize_opts = {
-			.strategy = ODB_OPTIMIZE_INCREMENTAL,
+			.strategy = ODB_OPTIMIZE_GC,
 			OPTIMIZE_FIELDS_FROM_GC_CONFIG(&cfg, 0),
 		};
 
@@ -956,7 +956,7 @@ static int maintenance_task_gc_background(struct maintenance_run_opts *opts,
 static int gc_condition(struct gc_config *cfg)
 {
 	struct odb_optimize_options opts = {
-		.strategy = ODB_OPTIMIZE_INCREMENTAL,
+		.strategy = ODB_OPTIMIZE_GC,
 		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, 0),
 	};
 	return odb_optimize_required(the_repository->objects, &opts);
diff --git a/odb.h b/odb.h
index 06ff7b8d3d0..3cb2c7dc483 100644
--- a/odb.h
+++ b/odb.h
@@ -119,7 +119,13 @@ struct object_database *odb_new(struct repository *repo,
 void odb_free(struct object_database *o);
 
 enum odb_optimize_strategy {
-	ODB_OPTIMIZE_INCREMENTAL,
+	/* Perform optimizations as git-gc(1) does. */
+	ODB_OPTIMIZE_GC,
+
+	/*
+	 * Perform optimizations trying to maintain a geometric sequence for
+	 * data structures.
+	 */
 	ODB_OPTIMIZE_GEOMETRIC,
 };
 
diff --git a/odb/source-files.c b/odb/source-files.c
index ce2a70c73df..e6056cdbeb2 100644
--- a/odb/source-files.c
+++ b/odb/source-files.c
@@ -848,7 +848,7 @@ bool odb_source_files_optimize_required(struct odb_source *source,
 	struct repository *repo = source->odb->repo;
 
 	switch (opts->strategy) {
-	case ODB_OPTIMIZE_INCREMENTAL: {
+	case ODB_OPTIMIZE_GC: {
 		int gc_auto_threshold = 6700;
 		int gc_auto_pack_limit = 50;
 
@@ -967,7 +967,7 @@ int odb_source_files_optimize(struct odb_source *source,
 	 *   - Otherwise we perform an incremental repack.
 	 */
 	switch (opts->strategy) {
-	case ODB_OPTIMIZE_INCREMENTAL:
+	case ODB_OPTIMIZE_GC:
 		if (!(opts->flags & ODB_OPTIMIZE_AUTO)) {
 			struct string_list keep_pack = STRING_LIST_INIT_NODUP;
 

-- 
2.98.0.rc2.307.g244b56dba8.dirty

