Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332712;
	b=GMhepONAC0pjeBJokHcJFYxee0KIFOcVqEGIo/ZxfzFwPfthE5dE6FvQ1S41BmaGoSUg
	 MEfEHnPyj/YOZ+9aB3EMJHgywu/jCOmhOFY1wJreEmHjH94jLd4BLAtHuF+5z/gk0qMXk
	 S47MUQECpI346Q0N931SYHz6YRavoXAkKZoNUIBH6+SwobHQI6YcItDOYSIBeNE8bKEMJ
	 muli8ieXWCieXfK8HB8jb7MP0xD46OU+8nCDclpIw9SI02Nn5hbJ+nN/i/wMii6B2rLdw
	 jREdK6XsNMBjDJ8FpWd7QmjiaBfHHgeXyoaApJYZ0lPmcroBm+QFMzxzEs9w2CfefJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332712;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ew+XlqO00xNv7d2Fx0KbtRCx+dtnh4QxjgyMzx4iPcA=;
	b=pONXtQiooUvQtnmIl6vDAiRjJ8Ww7iEb9FMEL65KZOqFK/IfRq01WsYyxQOBQxzPiKME
	 ftZ2fOr16/g4e9XUrjeN+BqetbHN2rgmInG4t2LYWvT+RgL/YsyDW2/H+2bUjJKvoxLCQ
	 mvN0Es5Rt5lY1B1tOSAQhEus8LH0AQOH94pfdVbAN6hAp8z9tUcQPoTEgYPj9HnQPGPZ7
	 DNgxWYch5YBq+i7EqMJW7cuDSSrSw6LP19LYc/szDXYonBPN7qbtkUOsfmkukKQmy8CiB
	 L+piCAsrYiZMePEn8eNCrMsxcGNCM7eqLYOS617HEHc1CikkaUmgEE5tAe7tdMiy9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=iFMAw0m2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AWeO+kOJ;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BDD606A332
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BDD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=iFMAw0m2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AWeO+kOJ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 53B7EEC01A4
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:05:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332711;
	 x=1797419111; bh=ew+XlqO00xNv7d2Fx0KbtRCx+dtnh4QxjgyMzx4iPcA=; b=
	iFMAw0m22l2xc3QJh2PRaKwNnfV8IPj/1hNsaccFDv8l7/KCFT4tEEut5vofvwF2
	Ir4I3haGCQGSbdi2ngr0NN+lbxOBDdTNFuuTuC7DCpA/hzLTvg1K/LVYpaLhy3hF
	PhKL88gNhEWaRVCcC6Qkp1Z89CU9N4LpRynb9KDo6PtVrR5zEeXdJUKHtf3cGIjR
	UDDc7smE6aygov/dIFScOgSYeAsb3KHBE2nbAuvEAgewGEV4Iqx/j54KNLpsNJoV
	qPwp2F/z8GBv4lqmiFeZU+Dc5rdUYfLbdhsTwcJQwsCCMQIBmRHVMjmY0ap1MevQ
	4EXyBUW9HCUjYJDBLzFV9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332711; x=
	1797419111; bh=ew+XlqO00xNv7d2Fx0KbtRCx+dtnh4QxjgyMzx4iPcA=; b=A
	WeO+kOJM4wPITrgMQKZlPoUruWH9Fa1+3xOVDLcEmlMXWYcoBFSE0t75G5LCaXul
	neED8D3jJ9zLiashCQh9DA0ofHSGbZoA+MfwmsTFCT6ZvpXqeY3Omh5Z7LLfpJU0
	gBLyqrHlhh8RxYUro7MLkSEfdez73GPhf7z5IMxsTzwe7rTBmIG2fqosB7Tpmvq4
	FVYL1I63nyzuslTp7xS5eqy7Vue05pv0xKramS2EtGCJtKcIRtgrWeotO0DoQdM3
	4/RwrjxMwkisv7UbXu/skA4/d3vch9KjPPe3mDgHs48ZXRVouGsjeC3pa3P8HRLh
	35MJgBjVJEtzkHGjgpA4Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332711; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OvLUdTG0yFu8idhB5B/rqeoZyyHVyIWM9u8zE2vHZ1X32FQ
	hT8JZz88s+fNtBY1GAH5roTg+T91esDsUUT2oPuvn1T+akyhuHcXwOtYfhYqq4Uv
	bY07Z1XRepK8vlm87ZoYeVpmAs0mJ8n7olOIXN7UplQPS6ixVWWudDtebonbhZ8y
	EGvYb6rcF0kAgQa3MnWEsgwRxgRdVtRX6IseVj5VXymq2tPNHYupghW7rDP7xQcB
	ffWBhEDyPOMhuDuoROlxMtQkLH8q/b9E4VIjSE62Utf9d9DTbi+j1m9C41KXVW8K
	Fdk+y8AiUOnv98YU1ZGWlFArKvhv+qkEIWhqT5A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vuk3sui0BHFiIRCrflc1xdGqFUtnJLlZmuDwJB+kycE=:qNiEJKl+5SN6NlE4q4XOtBHh/PZ1c7AX2JbiaQRahKs=;
X-ME-Sender: <xms:5x4ha3JiO6uVghTD65eTT3oHL-6-OC2Mr3WGdV5w_D4tSnwQKR8K2g>
    <xme:5x4haxL2ZrjivU-kSBo-qkPavVSJ_jDDBocCMBFS3PSyKsVIQrP0gByIyXczx-0KL
    nfaqbjLjO8ON0MVLtjo8RtyuyDgiaGphEncazMdulpC0EGiNaOBjPg>
X-ME-Received: <xmr:5x4ha9Xny62JQ0tsvuR0kpk0lzYXDXndYYU_NO9mXmXkxCgE4fkP5AOeZiWeUtgPd0F0ng>
X-ME-Proxy-Cause: dmFkZTF/QHrEO/TNmJJu58WMTnAI+1sQTuBm0Mz1QUrgeRa0/vZUiyq3xhX0mCLAhpUsuV
    5weJaW/g1uOYtuC8ONxIrBM5G2ogJsQdGK0FexhL/N5BsW9AUeGI78uqR0k/EEum1YvwgB
    45azXhjGHhUgxBW6WqYkVV7vJjUlw7Akr5Wz2ZWhHYl8SmhuOWdvbxZ+rnEpK6uyS5JJ/Z
    b5zgha0sNZVYiaisFmzB7TkfGVMmImYxpFpwzU43UAbO7WU+StWbiHrvvvXY8xzBOn5eX2
    13/7NF/hhW7FCwX6a8Q43DmA+GaPXM2+BG+QD8hiarxooN/hvRfEtCRTOOXBz0iLVrb1LA
    44BWpZP7ul//Y48Fbejqe2Slh3nU3BrZif4oGZviwViVq1TEv56N9nYT7AovFpZN+lPL4U
    TBKqJZ4/OFVfprmJ1MBMKu6GwWkfxhD4jSqkA77WR3Q8G/LNe2nNiogTcxYGha135OkX/T
    Dvt1MldQXcuJYVbz02ncp1trHrdC/iblAYTkHzFxILwpuNcVnKPY4XPwM2FMEffrWowjrq
    92059cEKVsZQXUp399g0Cqpo4gNggLo6lc06QsMR86CoS3ka6lE/lrOi9TdCcy8ZO0EVb8
    ty3vdNJycwrm7RrcnGIRacstsQ0mmzY/FTJ4e6f7+NaWfNVpYcT0Kg+yGNLQ
X-ME-Proxy: <xmx:5x4ha7hcUch3R3MO3rdcV7A4x1ijIGVxqCXvZNOBpbj1gUYZZfbjpw>
    <xmx:5x4haw9IWFf6l-B5Zg6y1WmrSdZyZ12kr7DWG_KjTzPenZH9WluTUA>
    <xmx:5x4ha9ATwI7kM1tud44xct60prRczs1oqeZCPa86waJom9C7KvIZdg>
    <xmx:5x4ha1IC6ti7i1nDbfJVIAoz_pdhITIHes3WrTd23baeHEvOQwZxZw>
    <xmx:5x4ha6iRfKrCMHR5NvknmhpvZGtr49JRSfti5Zz1p484TBg0ozzCnzG1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:10 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ce8c1195 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:09 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:42 +0100
Subject: [PATCH v2 6/9] odb: rename "incremental" optimization strategy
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
Message-Id: <20261215-pks-objects-builtin-v2-6-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
index d0947a08e10..39a6259a33b 100644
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

