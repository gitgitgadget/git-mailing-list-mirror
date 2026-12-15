Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332716;
	b=CVVzp/053oGsdFktw4iWETPfAMmnIOGefUg0TE4cd1aa/KluTNP5EoaqrnXAZ/WsC/Q2
	 RkznJ3DP4ms7LZNGcAFj495h7W4SOtR3GO1aJLLjHfJWcfAlRMsPiXHnYh2yeN2eg+u82
	 9RJIxUUvQygcRmZ/wGnj7aTX2x3zrerrqW4p/nX3srsy4BYvd5CJEOT1R5DG+hyBIQcmA
	 yVleV4cpTWvilTVQ19hnb5ap8iUSLgZztNsFTPpna7XG/TuFmTA1Oy+ox2Rx2PFbD0EPr
	 oLOHPtYdISqdI9GJ4h4qoOD/xi7Gpj9eMUYwGQJ8T1xupRWxlc5iPIKDZGqxURi75bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332716;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=qBvMHa+08LY+SjMkgbnUbm1aWPWYqmomgnQ4hidn0bM=;
	b=YPUEltgxxGwRLeACU7xOvUVRmkdEDFHu9MWsQvw5tacdAO38U+CDf2iN6/+bcCrKzRMv
	 nGuCsiCU29hdl/c3euz/v5HvWbjvaRWC6LHBGA6xsvtsEi4hOQcyjZhqeZbHtCxHtWvSv
	 9ZGsYSgmY66rmHdkXotlwCbOGqZH32rxPxk/bmRL4t//AUY7T3SSbVUIoNl5nmapHUIms
	 dZPEFZjBQWuvd0pjNfYz087UKzTRAhDEIdw4foKFhw8XWMQujMZLErzIkSCvDPVcprTao
	 WukdXB25CVAytHrsjF3jqQHxMpQSZqePDoi6ZqM7d6Cr/rQJy5Uez5FRuCSXYPhS++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CRExNJsw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DoT5xufR;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D26606A684
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D26606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CRExNJsw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DoT5xufR
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 2C01EEC0187
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 06:05:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332715;
	 x=1797419115; bh=qBvMHa+08LY+SjMkgbnUbm1aWPWYqmomgnQ4hidn0bM=; b=
	CRExNJswg5vceGjuQ8gMR1rvcu9uUwtMrLsxh8FtQsBKP2aIUWdDjcOqc/Uq9u4H
	BUioA1EYrSOp0VJrL4no7czebUBQxXf6Fn/4sQKqnFi/IB68njWyaGIOUReC51nR
	iKlGe9KnIRvidnrxV+Jf+IY3Ifzn2+Jv/huJEAR/YIrU0sx+tlXbxqDNLfYLL5Q4
	4n1MhKArkecahCiqWB+6TLvFL4nrn89ofWfBXJHNA7xCcgzZ5/UY4YLO6unt0jVi
	flLPce6ukEFXZY4IMkFLbUgOwu7DzruAKcW2c04DKueWOxIFevjn52waOMvd+tyW
	MI2nuGCiDpMpl2eQBDhxfw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332715; x=
	1797419115; bh=qBvMHa+08LY+SjMkgbnUbm1aWPWYqmomgnQ4hidn0bM=; b=D
	oT5xufRMpJVRwCkRe2tGfAHqCvDjRAicrY0b85rJYOwzDTwmhKKy6s26P8Cg4MNu
	KTlbedf96G2tKZ+6k8ap5xio7rKcFf04d1koyGcSwtMY9ZYqQXuqKuQH4pOyKk9G
	dLmtL7KqoLJ64QfmbleRn0aUV+huUv3LvU+QaiTpXvtjpVHEGRfUpe2mlbZCcuWx
	MvGQZPl4K3IzDYkLzmPBuq88QDNofKr2QJ4RbBqUeoATBPCMEwnrxkTc3E29quYq
	HSqD6CMRZWdgnTmB3oYR8ZH662tJRN5oVrEYJ8Ap+OrgfWarrtTH/+CY/6rxjEQa
	BtYkjtibAH8B37hSEXVAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332715; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SKYW8Aofy3J8b1m1ugytNP10Jp0aIVP5JmWZYqFLVZwCiXt
	KfCqjmLpIe7Ibnm/sAocAbLm3uzkz5DCw1PNxdvmR+C71XR6E2QTPPuwS9ZzuvmJ
	uj6TuJXGdZFKTwgG+uGQoRCZPYSMheA0IzsEWWIUMN2Gi0fbPbTI0lZladaZ+bqV
	EmYwbSVIfQC9wKfeO1eLN5QOg0H0h4pSwYR3k3lZEtoYmvaa9spp94aTQh0oWkWw
	y5veHWa70SbO/FcZnUTvMvy+wa5xM71NoFattgY5O1zawsZ9lf/aTuWYZJkhynXk
	t2vrRoK3xQJR2OsCxlICren2ZQ3PLxEd1HCHegg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tmXEgIfkafRXU1cNSoUN1mXtu89fN9vBr9W5iDIuHKc=:3fhfN0wCB4tFF4g2/F7fttn21vokobQ8rFdAnV5cKtI=;
X-ME-Sender: <xms:6x4hawd1tU-dw1jidjG3tSKDt0-9Zo9XGFJBOfUDKreUhBTnN1_cWA>
    <xme:6x4ha4O9bsTImPLI5d66QOd2fZC3i_A-epI_Jx8CleE873C8O_eNdJdUJdptnF7eY
    JuXtKH8NGBYLTEPf8OTVNDH2WtPW3ZjGJ_S4tCo5t99f-6Dyo1AUA>
X-ME-Received: <xmr:6x4ha_JYd6TyhjCeTDHi43UQwfSqvID0_qapG1BsG96Vv9WHtwpipVyFVHrVADDENgkuaQ>
X-ME-Proxy-Cause: dmFkZTEhR2hlW/n44BcoyHr0X2bvfCmu9aNjaqyrgmDt1JMjxDC6wc3G5SDkyaGe/vY1UF
    lD50sJffzP5Ngl9EHAbKb8+gv193rpZEUU7pLcAlyziuhij1d4JxW2sddTm6eA2gmZbiFl
    iY45Iuc3YobfMFI9nEA6HuaOpBwQZI6qi3c8psfd/Xba3nvPSxrhldfuVE12ysW7x4/iBx
    rEaXWuaAkzeIeqSZD62xwhP0PbIR+bs76MCAsNvkyqONM+M2Ihdh0Qwnl+UCxGojakaYJB
    oeO/KcMrtDC9SEZ8e21OVTRRFQzDcDnLs1/TdPcZ4l60inMF9JQOwGUCzBP6SsMDqWvJbn
    RkK4LWEMltNy5++/RodCgQwKcpqA7tWdMxdT3m+q5n+zuhJS46opAJmkNxaHiYAtUiNhKO
    hcXIJOxZqN2sVLRTxgwnJeZLBrP+PUBHVJvCv33VRWxN2NYSSWzZv5jChxwNhtHP0Hw3Hz
    33gLh6pbaim6f3Rn8fH39c9y5AjmLLiryLQ0bPpZ0fcPXaL6/miu0ctwBoeSm574JT15+I
    HzkmFxYp5KkSDPAPL4yUeKYNxRxaVMmCE4teVJiWZd/+JdgqLN+QhTFCqSzxb/nRU+Cstt
    CAENMo3nD62xwSa2lW8eTKOBoeNUN3mpPLQAmNOQ1kaCJ6/x5lHFNxY57tvA
X-ME-Proxy: <xmx:6x4haxGUrEPV8aklkc5aqSYdEzZf52B_rvZ01ziGzHZmcx0aTKAkrA>
    <xmx:6x4ha_TO9ARjmtBVJhPyHVSXKWSK0h545pM00NWqUwPRbnxt_TQ8Mw>
    <xmx:6x4ha1FBswzW_AiHudHIrXUknVzgwZ1XpDKM5HE8CzbHRv5W3EuHxQ>
    <xmx:6x4haz9IQsVJBa_l7ZkTl9abP7Ki6Aji--5_ij1Zbz-nrT_4u8GLyQ>
    <xmx:6x4ha72SZNufwS7IQebrZ8U72Ykymz61sXaMGxa8cmOrKt2QTfp5bO4U>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id bea65a14 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:43 +0100
Subject: [PATCH v2 7/9] odb: introduce function to initialize optimization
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
Message-Id: <20261215-pks-objects-builtin-v2-7-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
index 4d4fc4a571d..c7235db268f 100644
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

