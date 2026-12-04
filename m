Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399491;
	b=EBUkLWE8XpS0BCqY3H9h3c4J1qfMKKLtsp+xtIZsxcgvzmq1gqsQfgClPfWqv2ceLu63
	 kVuSfn7myN69QHjtD3yXNsasTnvt/pY6E07UZALaOc7vMhePo+jAG+ZscUq2Y82cyqvaS
	 i+uU+2Fx2vvmJL3QT35YQMdIthSdTZLWASP8D4onRJwfDZBbp7ulpCKYxHQ/GeE0zNrg3
	 f1igMXoNUflT6FzfTxHVTfbWVOuopfZCrHfwybhV6yej+4LaQ1mjBJrej4qBFk7C0rEqx
	 5qh2zEV8BgRFwFuc9MoMhYGT/+I6UbYS6W3zarJF5cWJjBoNAcXOqUrYhob/JUW8bfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=AOaYbGtb2E9KA1wnzx5Tcv6ycTAfjGf1qekpqFvATMQ=;
	b=KlNH+vXEwzSyeZNDPt2112h3rgsu9e5I4AhKQ0K84xooOmlUG3i6SF3qzDDHPN2CG/nH
	 LqZ0GpkvtDDd+X7NhEBx36SOIXPvI9cXXgOvY2b46lrunC1g1eW7V9RDjdsTxEM4aDROa
	 JyP7qSE/RBLWxWRt0J1OxwpgKzrmdtxvM9QZojJ9pYY3JQAiMUR6fwMF9C2mBVdMmGmSG
	 IzPEniT2fy02i2bQDutSpON7CVy14Q3en6MEWE5gEHkFeVid0zwy+pMHDosVhRJUSZj2e
	 RDuJD/aRTbjVv+XXvGaJeAfK7QcAH9Q8JOV5DuV3ActXcVGhlag1dRXUVrhfzYoCW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=csIMxMtP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NFICj5xM;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4D6606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=csIMxMtP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NFICj5xM
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 0DB69EC0040
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 10:51:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399490;
	 x=1796485890; bh=AOaYbGtb2E9KA1wnzx5Tcv6ycTAfjGf1qekpqFvATMQ=; b=
	csIMxMtPE7AQFpH8XaDISqU2zbUjIu9kxLf1d2YEDJTeSDM2s6H1FGGJzbv0sfOp
	qhoS0IPhBRTuYzoxXhEscS1BkqH6YybtQG7t2TIjkOUr713Sc7G0gQ9mnpRxe4zz
	xenWZMnYbJ0dGLijP/hCBJNowQ1jZ4AMZD4DBTE3KKaW19+vCOFht4l6gxOg3JS3
	8wFIr7xxRYmNpzbs6KqalQIMn6P8FLUErLsdrJRq8UKCMzIfC5P1uxV4QifBdiFI
	ZQCH3hEJrRF9OHidLqQoDjYYxG2ViO0UHluVDQ7rFkFX/iwXlW6nSTqxwb9cdsuF
	jPMnniImKHQl7lG8wY2KSQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399490; x=
	1796485890; bh=AOaYbGtb2E9KA1wnzx5Tcv6ycTAfjGf1qekpqFvATMQ=; b=N
	FICj5xM6kZVx7xtOS/jZe513WygJ3g7RzwGLIkA7IUfhuN6KA20M7Aoju+FZzOU4
	FfBjpfsrgLnDUxNDoIRcae2cCRTeCTpAE14yiGAqSSZguUGcNDHonfrzSFPt6NSB
	YgnTL+s15v2NwOAZp+zKAYTRnVJgYzmIvxAbx2p4bgsvPRJZfwutClkNi9LVnUZ/
	rFA/hbvcddCXda5L/O5exnQehjTT6CAwQ+ur5Ax3RMYASBjXw8ei3HemVpuzbgI8
	yg2PnuuAHpN+BOR32jnEEe3fR0DXk/t/8wX06sGPsjaP+OmAcygZ1PD8Pf8XMY/r
	udIWa4TW5mFTXTFVmOlmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399490; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AJYAEU84Hidu0iRRhWLO0IxjM5v2KC/r55eg3tg29XhpYbs
	FxpUOjDKwclLgq/1a1CxhSsB3KkNlD9iOHyW8bZltpniuQYvC8dnq224HnYeoQsi
	cvIFEccAeOdKsTUk3JtZsniTqmx6bmx8p3WQwSq1X+EFgQ9M7MEGmYVVifm73wHq
	bHsCRAroKWMQmi27492AoHS1l+upECvwRpR33WRDyZb+29OYq9GQ7XXsvtvM/HaV
	fBgpK/9yhS/ifIBMoKkQYdpyDKQHAghKMdkmLFtyP+CNVAcc8u0TGB9YLzDM/y4R
	37c2gXz5FZrK9oF/1brUIDsv5xQ1uHhjOEhWThQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eXVCWKDJUNOnrvljtXitLE53j7RFDNe/mv0y6hMwkHA=:JAyi0nniE3+iUXL1KYcyztmTbwDpq4eo7d1oVAz4dAg=;
X-ME-Sender: <xms:geESaxonMOGPDH5pSLIHKVSHa6PnVcQjEqleVH2OPA7naQ5It3cr0A>
    <xme:geESa6kWOmODEvwnaaAoMDlqZPg14vPXs1TUS_XE9XuO3nmjvVJuYnaobdNfRxaY-
    gey07qcr_r6ML23wxbenPdp6lqy1xo1TXKjv_zgpWNv2Ha-xqb6r-c>
X-ME-Received: <xmr:geESaz3nBV4nBJ_AjwvGrUjwTVBWfo1N4Maz6csVVL2wh4oBTrNE5tvsGLTRSogKt446uA>
X-ME-Proxy-Cause: dmFkZTGbgwO97OFZss+ItW9joxMs6k9UW3t7TUlqDGXTENznLbZxAD0j+o95fYKp3qMMoH
    na9sAZqzscZjALm1ba1vZjM3jeuYiTTZrg012Vm/ZSTbpZ5NeQ9B55oOjUw4LqJn7Zdweb
    SfUrqTf4krgF4Z5OM5HgJVjgXTLZyFS3vb9SflSGBV2JghUuIFIzsmZf2Hjqb8MU5eK3C5
    FXlN742EUdIAlcf/+/A+Qa/flKkGbyjpIuLh/i2OphhNn2ZcslIuFTZO6SL9vu2gJKjqCJ
    hYF+GFotnKadifC7j8CG4rE8kt3wQERxVk54z+i89Soslf57T4qm2OIdOPlPdXqFt5RArm
    SGT5ZK+8D5JCdT2BakjI1LKPHtj7qNa5U+eu6ZBC635U0ozxDUSXhuGN7RkAYKvukyuE+I
    dLFxajicSnxdqzMxSH45FVHDyLBEY+W4KsSkxgOnRgcOlPBAY2rdNwYDAiDJ29MhH2+7Kw
    xMpU3rSDpsRm2bVMt+S/kXlXsOxZ86MMwuzSJzzzKnvILc2motSjfEHujgGtAqgagvEGf+
    EnERqdsDgJIEoFlzz2ixzHpBg6Qt0l6r/y53Y5xnvfHAQcals4vmoc1vGtUwB0YWzAT21T
    lqz/84AWrsb1S5gAoBHWW3BpNGSnu9jcADGOETHGUgwmlVFkn+323Gw8v79w
X-ME-Proxy: <xmx:geESayDE9dA2zU99jtaM3nHcmWYks1TK_Y2Vnoth_IVEX292BDaOZQ>
    <xmx:geESaww3fvUaMeBi7ZNKFe7vrK1nSydifjBheEzBBpnJZD4moepvKw>
    <xmx:geESawkl7dTjaJGldZHKG5xtMRzVe0aCGoSNwkvsubPvDp7xJlwxvg>
    <xmx:geESa1HkibneTmEuhPnkRgmI10kPA0F3l1gS05OpctfQ64joRtPpaA>
    <xmx:guESa5JbYzrvEjHE8yB5tEW8_jI7IhO95Wk6SS-r2RLtkKOClSJ66MVS>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:29 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c1d7f7bd (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:28 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:09 +0100
Subject: [PATCH 6/8] odb: rename "incremental" optimization strategy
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
Message-Id: <20261204-pks-objects-builtin-v1-6-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

The "incremental" strategy that can be passed to `odb_optimize()` is
essentially the algorithm used by the old and venerable git-gc(1): we
pack loose objects into packfiles, and eventually do an all-into-one
repack when we have accumulated too many packfiles. The name for this
strategy is misleading in multiple ways though:

  - There isn't really anything incremental about this strategy, as we
    perform full repacks very often.

  - The strategy is used by the "gc" task of git-maintenance(1), but
    there isn't really anything indicating that.

  - Even more confusingly, the "incremental-repack" task of
    git-maintenance(1) does _not_ use this strategy at all but instead
    uses an entirely different strategy.

So overall, the status quo is very confusing.

Rename the strategy to "gc" to create the connection to git-gc(1) and to
disambiguate it from the "incremental-repack" task. This is purely a
code refactoring, the change does not have any user-facing consequences.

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
2.98.0.rc0.245.g55e557da3a.dirty

