Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857424;
	b=GGboE0Zzm41nMnklvSts7N0ez3RB1/cp16f67B5Hiz5dZT/ojOlbO7EoSCpTa6htLKHy
	 7yLLTdrpE4CAK9F5kQiS57QemsaFszkK6g7oavQHuGi2fqESlrbtZo4bCJOQsKT9S+z+4
	 H/Nw7Obhlj3CdaF7BfWi0iJiFngVSnpDns+EfntFNncmthj0TMYzuj+43QkXA4o3Z9ptP
	 yqyEI2Yjv1aKKgPZ/Fb46QJkwOfYl7UAKYETrn1XUVS1FDnDjeoisEFMJ/ZgSRkkbORa3
	 lWFydpxp1jnW+efnaHt+t9V4efMaUdDr6cXzCiKGqQ2Q3LlcbyStL54Rk6227q5ECMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857424;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FvzgXpCTmp2iC2ah40WH60yNKmQ2q5VSW+K+moTszrI=;
	b=W5DTdVPFvV2BmMuEL0Lx62GBxjMxi77f6504RuoPbhyLyh/ahoLgbjBOGXy9dANNH+bp
	 agYckXPkZ3fG9LWoqddWEK2fasRSRy1p/HkH+Usvvk13T5rR/AQhbFDMkieV35tBkHARu
	 J5lxqfDg6SMnpJlwINNE3SCCKsHSv79tyBJ0XErN+ViuBYv7sE6kn0FdSlwHGiG1A+g72
	 k0CWyto2OgvkApm1gDpS2iYZP1SuvGDILNrTN+gfOE7BWEnSQlxMUA/750Fmpc+BYy8ll
	 tThy+zKeMxTt9qmNICqedkrxeRqTqn3svO5gyU8pR7EIA4WfQFipgavmpt+8LT7hTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="MK8K/7gv";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MfYIAxD2;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DF5606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MK8K/7gv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MfYIAxD2
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 649667A00F1
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:50:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857423;
	 x=1797943823; bh=FvzgXpCTmp2iC2ah40WH60yNKmQ2q5VSW+K+moTszrI=; b=
	MK8K/7gvV84Hp6ig9dqULaMM09KVzZufAanJBccva2HYNtiuGxE1ht8gMvhMrPTL
	jDDmdiR5hgzleHX691iJRl6zBPfyu7+slmgSByxML6a1H8zbhN1DIOwErVcw/Mt3
	E0e8AGKoT7xYXVGfiUhVqiRKUVVjQBAWCUN0b9uhJ5fY6aCHreuyxBVydB9YQEf4
	s1iOk2mosagUIwlhmt1v4oUscyQS6jwh+39m9EooW658InrCpgvfoqb1yCy/lmQf
	USmoRcnOOBPeOnCUfp1rXeZi8wYWm1/O35JXa3vk46yRC8dOKfrP9D9huntNd88w
	VRTYHeRLcR6eTeiwRYgjIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857423; x=
	1797943823; bh=FvzgXpCTmp2iC2ah40WH60yNKmQ2q5VSW+K+moTszrI=; b=M
	fYIAxD2MkcCV/EONNEI4N2hdD/Y+sZ6GVhkSvLyIAKaqVqs5ANvQ/1hl7SF1W6O8
	RuOIbnfpG7O2DqnsfXc27Qw+tUSZCUuHSa40EkX9vssXl7PB/xTBA4pIRz2JObmm
	WAWV9huMc5Dbqzq063j3ZU6AaCOLnHuii8ivxi/twcGSQWe4DbDyA/zkkStOUe8g
	2nxtCARmk76s1z2TgCLLyjMC4VeulSG6nC0A4rE5Jcbumf7PSCJOBtjH8WIiMN98
	7lPAxmO7+Q85z3C9I1yOkw4/p2XYvx1xzb05p7Fr88S72Y023rc2CJPIe4ylTKxH
	625ocgGe6UPLlLcp2Y2mA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857423; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PxmU9cRDVY53XHRKDmVzp5bRxFk16NUxJcS/kjparj4OMXA
	mjiiGO2s9GWtYdEMb7cd4U7qpG0ZL/ewsw3W+cxUrnNnVPiSswu+lRElpMMxeOGo
	2pEpvp/nGALLiAe907H/xum0tGMQPKxkeBrEwjhrRBWLYa7wakq1lpOszGoUZNtM
	yU6IPGybmpuQh10zsrN8jukDznW6DLIyPsZ/Q8RUvsZqKvNtISqIgqrdcgxOskv8
	8Se/SseMr64kUVRtpSp8ayswGAhspGlAudzF8YpXwwR3R9VyKvQSUZBok65+JT8b
	UABKl5RLYDKf7Ag4P+t1DLHtSBnll7fnOzxCRYg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:v15uiLRDbvCEc25+HhpIMv5DSCsMsXlyKw/+dRaAPQw=:vHNZKuUZY/5AwT/FO1E0I6Dt4kMLJ5+wiq8EYKg/6sM=;
X-ME-Sender: <xms:jyApa9MI3lNyrXBofoMU8f5rbXVzASgwLhpXK7t3TAA6vLFCDGgLeA>
    <xme:jyApa3ZLzf-rPGCljvYeP7HHp0c5lu3YcSMXHCg9-fIeVBJJbpsG4yz3dQ9IdSjXJ
    9WaERXZ8Fiwqo-BOg0LSVfNlKsyTVyCRTTInK-V_OZhhlmqj5-2mA>
X-ME-Received: <xmr:jyApa5ote3Vs8fbDIVPVgZp-xGWZqqGP4J1JKUgucaNcLB78tFW9NA>
X-ME-Proxy-Cause: dmFkZTF9a09z2p7MLSL1aLeK+aK5U/1x3gwVEQJTCz+FSgJY4G+MKNF2JI9gMROXE03teR
    da6O0vkHThtKJsJXI5oNzp0ixpspC6INoAHvFroz/gXHK39Acig9O7rd07QhbEagJdRbs1
    yRCDQWE+fBs9CEqgb8ip0XmUtt7E4o0L365pg2bYHXZ3I8qifr7XaH07uCssoq1XKVM8ci
    wW956UVjBy7W/4ALHvSjWLBEDuiuBY2UMOPAMtphaxgIC4KfRS8InsntWGSexlMnyQhlrj
    rDJ0hat18L9+i1SDSAj9e5Bt7PomgJYAs+K7UW4/LqHsJffnIxRmCygwdlK+Jn4hFeY8VS
    MB6MpYFG465vwsFyBXBQ98H4Ujw3kyNcfAJ5gKjH8uHqTKcsUKqS5IEqThCvRjjy5GCFeg
    P9MBzosQiAl0hq9NbWLM/f2jbYuNx0GUiVuE/erOridvJuYp6hBGccBVEsytfJoz01Myj8
    pN1wyd5BLj4tuhDk74sUaPKpQbmqXx0u1yLwF+o9f9CCo1cKYJR9GUm4774N2/GSyxPi3D
    utE711JS0XKHh8YO26EdFSVdLMVjOSrqtI76mFFqgRVScTz5PI2/y5s0aNO9S2VZM2u57f
    Iw5h7xKY2XMAdqAPJ2vKxptxLkYDKNJHm3dCx5ppanHF7cjC8W0Qhta3cB+w
X-ME-Proxy: <xmx:jyApazZKLS9lZg--GBK_3lGuhhQMQl8gSxl1qYOS16eUd59mJTiLfg>
    <xmx:jyApa5SYHm-pvlHqcv8pnYrV4sNk4x0EskrAB2_A2x-Zhul6mODmmA>
    <xmx:jyApay5wHdjJdUYhnssum3uAoQaSAnOD3Ggg13V1kA7WZ2fTkS1tRg>
    <xmx:jyApa2whjTNjUo569p5ovOb9XRPj23QT35mR5dRpthAqMdbJpzDLoQ>
    <xmx:jyApa3A6X-5IxzwczaDIbTy-kETFfJl9YGdiyht29oVi-MzjRpSzwoEN>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 22eb9629 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:21 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:56 +0100
Subject: [PATCH v3 7/9] odb: introduce function to initialize optimization
 options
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
Message-Id: <20261221-pks-objects-builtin-v3-7-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Initializing the options passed to `odb_optimize()` is non-trivial, as
the caller needs to set up defaults and parse a couple of config keys.
So far we only had a single such user in "builtin/gc", so we didn't have
to make this more generally available. But we're about to add a second
caller via a new git-objects(1) builtin, and we don't want to repeat all
this logic.

Extract the logic to initialize the options and make it generally
available. This replaces our approach of first parsing the config into
`struct gc_config` only to then propagate them via a macro, which was
kind of awkward anyway. Instead, we now populate an options struct that
is directly embedded into `struct gc_config`.

As the options are now populated from the configuration, the structure
needs to also own its strings. Consequently, we also add a corresponding
release function to free the memory again.

This refactoring is not expected to result in a change in behaviour.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/gc.c | 83 ++++++++++++++++++++++++------------------------------------
 odb.c        | 19 ++++++++++++++
 odb.h        |  8 ++++--
 3 files changed, 58 insertions(+), 52 deletions(-)

diff --git a/builtin/gc.c b/builtin/gc.c
index c6d98427205..b37de61cd1e 100644
--- a/builtin/gc.c
+++ b/builtin/gc.c
@@ -119,35 +119,30 @@ static int gc_config_is_timestamp_never(const char *var)
 }
 
 struct gc_config {
+	struct odb_optimize_options odb_opts;
 	int pack_refs;
 	int prune_reflogs;
-	int cruft_packs;
-	unsigned long max_cruft_size;
 	int aggressive_depth;
 	int aggressive_window;
 	int detach_auto;
 	char *gc_log_expire;
-	char *prune_expire;
 	char *prune_worktrees_expire;
-	char *repack_expire_to;
 };
 
 #define GC_CONFIG_INIT { \
 	.pack_refs = 1, \
 	.prune_reflogs = 1, \
-	.cruft_packs = 1, \
 	.aggressive_depth = 50, \
 	.aggressive_window = 250, \
 	.detach_auto = 1, \
 	.gc_log_expire = xstrdup("1.day.ago"), \
-	.prune_expire = xstrdup("2.weeks.ago"), \
 	.prune_worktrees_expire = xstrdup("3.months.ago"), \
 }
 
 static void gc_config_release(struct gc_config *cfg)
 {
+	odb_optimize_options_release(&cfg->odb_opts);
 	free(cfg->gc_log_expire);
-	free(cfg->prune_expire);
 	free(cfg->prune_worktrees_expire);
 }
 
@@ -156,6 +151,8 @@ static void gc_config(struct gc_config *cfg)
 	const char *value;
 	char *owned = NULL;
 
+	odb_optimize_options_init(&cfg->odb_opts, the_repository);
+
 	if (!repo_config_get_value(the_repository, "gc.packrefs", &value)) {
 		if (value && !strcmp(value, "notbare"))
 			cfg->pack_refs = -1;
@@ -170,13 +167,6 @@ static void gc_config(struct gc_config *cfg)
 	repo_config_get_int(the_repository, "gc.aggressivewindow", &cfg->aggressive_window);
 	repo_config_get_int(the_repository, "gc.aggressivedepth", &cfg->aggressive_depth);
 	repo_config_get_bool(the_repository, "gc.autodetach", &cfg->detach_auto);
-	repo_config_get_bool(the_repository, "gc.cruftpacks", &cfg->cruft_packs);
-	repo_config_get_ulong(the_repository, "gc.maxcruftsize", &cfg->max_cruft_size);
-
-	if (!repo_config_get_expiry(the_repository, "gc.pruneexpire", &owned)) {
-		free(cfg->prune_expire);
-		cfg->prune_expire = owned;
-	}
 
 	if (!repo_config_get_expiry(the_repository, "gc.worktreepruneexpire", &owned)) {
 		free(cfg->prune_worktrees_expire);
@@ -409,14 +399,6 @@ static int rerere_gc_condition(struct gc_config *cfg UNUSED)
 	return rerere_gc_needed(the_repository, (size_t)limit);
 }
 
-#define OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, aggressive) \
-	.prune_expire = (cfg)->prune_expire, \
-	.expire_to = (cfg)->repack_expire_to, \
-	.cruft_packs = (cfg)->cruft_packs, \
-	.max_cruft_size = (cfg)->max_cruft_size, \
-	.window = (aggressive) ? (cfg)->aggressive_window : 0, \
-	.depth = (aggressive) ? (cfg)->aggressive_depth : 0
-
 /* return NULL on success, else hostname running the gc */
 static const char *lock_repo_for_gc(int force, pid_t* ret_pid)
 {
@@ -549,12 +531,14 @@ static int maintenance_task_odb(struct maintenance_run_opts *opts,
 				int keep_largest_pack,
 				int aggressive)
 {
-	struct odb_optimize_options odb_opts = {
-		.strategy = ODB_OPTIMIZE_GC,
-		.keep_largest_pack = keep_largest_pack,
-		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, aggressive),
-	};
+	struct odb_optimize_options odb_opts = cfg->odb_opts;
 
+	odb_opts.strategy = ODB_OPTIMIZE_GC;
+	odb_opts.keep_largest_pack = keep_largest_pack;
+	if (aggressive) {
+		odb_opts.depth = cfg->aggressive_depth;
+		odb_opts.window = cfg->aggressive_window;
+	}
 	if (opts->auto_flag)
 		odb_opts.flags |= ODB_OPTIMIZE_AUTO;
 	if (!opts->quiet)
@@ -582,6 +566,7 @@ int cmd_gc(int argc,
 	struct gc_config cfg = GC_CONFIG_INIT;
 	const char *prune_expire_sentinel = "sentinel";
 	const char *prune_expire_arg = prune_expire_sentinel;
+	const char *expire_to = NULL;
 	int ret;
 	struct option builtin_gc_options[] = {
 		OPT__QUIET(&opts.quiet, N_("suppress progress reporting")),
@@ -594,8 +579,9 @@ int cmd_gc(int argc,
 			.flags = PARSE_OPT_OPTARG,
 			.defval = (intptr_t)prune_expire_arg,
 		},
-		OPT_BOOL(0, "cruft", &cfg.cruft_packs, N_("pack unreferenced objects separately")),
-		OPT_UNSIGNED(0, "max-cruft-size", &cfg.max_cruft_size,
+		OPT_BOOL(0, "cruft", &cfg.odb_opts.cruft_packs,
+			 N_("pack unreferenced objects separately")),
+		OPT_UNSIGNED(0, "max-cruft-size", &cfg.odb_opts.max_cruft_size,
 			     N_("with --cruft, limit the size of new cruft packs")),
 		OPT_BOOL(0, "aggressive", &aggressive, N_("be more thorough (increased runtime)")),
 		OPT_BOOL_F(0, "auto", &opts.auto_flag, N_("enable auto-gc mode"),
@@ -607,7 +593,7 @@ int cmd_gc(int argc,
 			   PARSE_OPT_NOCOMPLETE),
 		OPT_BOOL(0, "keep-largest-pack", &keep_largest_pack,
 			 N_("repack all other packs except the largest pack")),
-		OPT_STRING(0, "expire-to", &cfg.repack_expire_to, N_("dir"),
+		OPT_STRING(0, "expire-to", &expire_to, N_("dir"),
 			   N_("pack prefix to store a pack containing pruned objects")),
 		OPT_HIDDEN_BOOL(0, "skip-foreground-tasks", &skip_foreground_tasks,
 			   N_("skip maintenance tasks typically done in the foreground")),
@@ -630,19 +616,22 @@ int cmd_gc(int argc,
 	if (argc > 0)
 		usage_with_options(builtin_gc_usage, builtin_gc_options);
 
+	if (expire_to) {
+		free(cfg.odb_opts.expire_to);
+		cfg.odb_opts.expire_to = xstrdup(expire_to);
+	}
 	if (prune_expire_arg != prune_expire_sentinel) {
-		free(cfg.prune_expire);
-		cfg.prune_expire = xstrdup_or_null(prune_expire_arg);
+		free(cfg.odb_opts.prune_expire);
+		cfg.odb_opts.prune_expire = xstrdup_or_null(prune_expire_arg);
 	}
-	if (cfg.prune_expire && parse_expiry_date(cfg.prune_expire, &dummy))
-		die(_("failed to parse prune expiry value %s"), cfg.prune_expire);
+	if (cfg.odb_opts.prune_expire &&
+	    parse_expiry_date(cfg.odb_opts.prune_expire, &dummy))
+		die(_("failed to parse prune expiry value %s"), cfg.odb_opts.prune_expire);
 
 	if (opts.auto_flag) {
-		struct odb_optimize_options optimize_opts = {
-			.strategy = ODB_OPTIMIZE_GC,
-			OPTIMIZE_FIELDS_FROM_GC_CONFIG(&cfg, 0),
-		};
+		struct odb_optimize_options optimize_opts = cfg.odb_opts;
 
+		optimize_opts.strategy = ODB_OPTIMIZE_GC;
 		if (cfg.detach_auto && opts.detach < 0)
 			opts.detach = 1;
 
@@ -955,10 +944,8 @@ static int maintenance_task_gc_background(struct maintenance_run_opts *opts,
 
 static int gc_condition(struct gc_config *cfg)
 {
-	struct odb_optimize_options opts = {
-		.strategy = ODB_OPTIMIZE_GC,
-		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, 0),
-	};
+	struct odb_optimize_options opts = cfg->odb_opts;
+	opts.strategy = ODB_OPTIMIZE_GC;
 	return odb_optimize_required(the_repository->objects, &opts);
 }
 
@@ -1248,11 +1235,9 @@ static int maintenance_task_incremental_repack(struct maintenance_run_opts *opts
 static int maintenance_task_geometric_repack(struct maintenance_run_opts *opts,
 					     struct gc_config *cfg)
 {
-	struct odb_optimize_options odb_opts = {
-		.strategy = ODB_OPTIMIZE_GEOMETRIC,
-		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, 0),
-	};
+	struct odb_optimize_options odb_opts = cfg->odb_opts;
 
+	odb_opts.strategy = ODB_OPTIMIZE_GEOMETRIC;
 	if (!opts->quiet)
 		odb_opts.flags |= ODB_OPTIMIZE_VERBOSE;
 
@@ -1261,10 +1246,8 @@ static int maintenance_task_geometric_repack(struct maintenance_run_opts *opts,
 
 static int geometric_repack_auto_condition(struct gc_config *cfg)
 {
-	struct odb_optimize_options opts = {
-		.strategy = ODB_OPTIMIZE_GEOMETRIC,
-		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, 0),
-	};
+	struct odb_optimize_options opts = cfg->odb_opts;
+	opts.strategy = ODB_OPTIMIZE_GEOMETRIC;
 	return odb_optimize_required(the_repository->objects, &opts);
 }
 
diff --git a/odb.c b/odb.c
index 361f790799f..cab1b469e72 100644
--- a/odb.c
+++ b/odb.c
@@ -750,6 +750,25 @@ int odb_write_object_stream(struct object_database *odb,
 	return odb_source_write_object_stream(odb->source, stream, oid);
 }
 
+void odb_optimize_options_init(struct odb_optimize_options *opts,
+			       struct repository *repo)
+{
+	memset(opts, 0, sizeof(*opts));
+
+	opts->keep_largest_pack = -1;
+	if (repo_config_get_bool(repo, "gc.cruftpacks", &opts->cruft_packs))
+		opts->cruft_packs = 1;
+	repo_config_get_ulong(repo, "gc.maxcruftsize", &opts->max_cruft_size);
+	if (repo_config_get_expiry(repo, "gc.pruneexpire", &opts->prune_expire))
+		opts->prune_expire = xstrdup("2.weeks.ago");
+}
+
+void odb_optimize_options_release(struct odb_optimize_options *opts)
+{
+	free(opts->prune_expire);
+	free(opts->expire_to);
+}
+
 int odb_optimize(struct object_database *odb,
 		 const struct odb_optimize_options *opts)
 {
diff --git a/odb.h b/odb.h
index 3cb2c7dc483..5bdbe128cc9 100644
--- a/odb.h
+++ b/odb.h
@@ -143,8 +143,8 @@ enum odb_optimize_flags {
 struct odb_optimize_options {
 	enum odb_optimize_strategy strategy;
 	enum odb_optimize_flags flags;
-	const char *prune_expire;
-	const char *expire_to;
+	char *prune_expire;
+	char *expire_to;
 	int depth;
 	int window;
 
@@ -154,6 +154,10 @@ struct odb_optimize_options {
 	unsigned long max_cruft_size;
 };
 
+void odb_optimize_options_init(struct odb_optimize_options *opts,
+			       struct repository *repo);
+void odb_optimize_options_release(struct odb_optimize_options *opts);
+
 /*
  * Optimize the object database. Returns 0 on success, a negative error code
  * otherwise.

-- 
2.98.0.rc2.307.g244b56dba8.dirty

