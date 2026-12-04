Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399480;
	b=wVzFGGpRdLtxzqo8RM327+JAWHjxqm1adJAfBo1sQJEfmUBuwvwYeryPLTVGSAEz08We
	 8JOucb/j6j8CzGKFxyAdMaq7f5VTXEBMeqTd1m8IObQdn19gn7JaNdpK8fkQ54K9+eK7Y
	 itJajmTw3Q7Iac+wYC1QmhZRcP4+tvkHkFXPMf6k04WTSUqjGVw+E/FubKCsestLsAorB
	 W/aP8M/ZEQeAo7RbeOP0PnOpqnnxaFk6NfV1CEFUUVnStKcpk17hmwNG0IAbhgLCtOg1o
	 qzZDdBt1HSDyqdgrvSnlDt0hHf9riYrq3pplTJnLRzquMPeclePtQaYCc14vwXBITWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399480;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=uJ2/nh5PB12n6Yc8xg2Hsgflt2lNuq0V1i7raMmc28Q=;
	b=FNzbuEn8lJge/xrOpvtOySmTxdVfTlxHlE8FNJFqKqEAS+LS+zNXK0l0Or27Z/zR9mUp
	 hFlGsleHZd9DC9idlzHm0UKkQpAUimg5y71J/EpiTvjreox1okoyOUXfSDuvEJqgDMp+u
	 8EEcJCV7eMUIoQqfKZkd3rWvrLUaX6F0NAAZlirWIE/eMOPbh811G8HwEOrf6oAhTLf0E
	 fkYIf4hJiwp5DtlximokITQkbsE3XZRvAEfFcxcqyYNxj4BUR5AJph2ukllLNETWamalc
	 XmjDdjlUa+jhHkXfXErG9xOsGa3d85pZRMGAQYPU9VT+9h7Bai/enbiXwo344L99M0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S3rPQtCp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z52JuBij;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24862606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24862606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S3rPQtCp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z52JuBij
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 530441400132
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Fri, 04 Dec 2026 10:51:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399479;
	 x=1796485879; bh=uJ2/nh5PB12n6Yc8xg2Hsgflt2lNuq0V1i7raMmc28Q=; b=
	S3rPQtCp+lrX4dklSfC7v6uCndSWlx6yI3YCGmOJP48Eb8pXPB41xVry38NZdQj+
	QNjxYGifUwqgtkPZ25FGfU9Lz+ahheCCdz2x70XH9OS3/KA3vZqgIuVYHsXmFVH2
	4gFStm9cYdp38S0NdBxoFRvp8ea6Eo5HOaQaIryjlUr1WSdpO6w2nD0/t8LNIhF3
	m1tu8kjs4g7R6Y9OlnZrQTEIQAncSmi152XLZTHO130s/91QKGoHhEdNDs8xS1CN
	ySARKM2WhgE4GrIR4PiHxGLPhhgztMCZ5rsPdhKw1smvlXxNgtEdy1jo/tkQQfkJ
	CwbbucSBqZC02/ylJduxAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399479; x=
	1796485879; bh=uJ2/nh5PB12n6Yc8xg2Hsgflt2lNuq0V1i7raMmc28Q=; b=z
	52JuBijfV03k19jioBv/8sFaLCGI/7p9SMECSjsuhsSvCIlm07bSNh/VhJT7Qtne
	UoBhMjiN2pkWM6wR3rcO49GorMCyjZnyNmgkUedilG5Bx2/3J0nHAVqvsbksCuKU
	ZEvBLAH7EAAzdBEJnS10GYWNWt39MbpnaFsGoqDJxftr8SprhfC889iPuWWBRC/J
	/+vOStgd6rsq9eLtNQofQenoiK+M8UFAbZLutqmqE7iiP0xZS7lh3Y5s23+rYuFu
	AYuikLXiX5SyOXX3Y2KDGzNN9fPDgf+fPUVVI74JeFzMMbvPYd+WRcMNBB5lzOr9
	NegnGtbCUR5SXeD6Rgk6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399479; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gDrbNemoDJrnwW3mw2ioSJTLozM3FFGPXWk3O+mvac5eEIu
	ldASnKYUtVnCIKVdrMNNZvyC3UoogOJhLBChaUH70Da5Jgk3gyAcj61AfhUAU8mj
	rUSFCw/xXA8oeewDZ7vqSrjm2tEpY0BXkhn8pfVMENlsIhpYpW2ceGYRrKss+pZw
	bBIDMwRpTeKVjGp3Kz/2ApP5XcAz5ZX+HFCiMeckjVL+Im/AakqyruDCS6SyImL/
	Dl5J0Pdf4/JXkQiGYalNC0arS3G+RdIzq+V9HL6UFPP/emAUgCDWlhvmaVCm1Tau
	KRgtoJULvMHALkZIpO96vMfXr4JNNxydwIaKYkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oAxOE4x8pq4KM74sYPwuJ6huUXR7LTfMcuyj3tVISFA=:h2jtWQmMYRzTUNJdngGlc0qCQq7+npsWn4WM7flgrcw=;
X-ME-Sender: <xms:d-ESa8fHX-mROSG6JXkwHDjomqeNj4C1BoZNRD4jdVIDp42mms_s2A>
    <xme:d-ESa1LuWM_nOzHgmBfQt0vhbCzhcQjVTKfZIGDuuyy3NCf4W0e6mg17mrqZ-SjzE
    eDm79oaFGXSgstmqH1F3Po-OoN5A6MxBzhJh0ap1zG7MO5aaYFxROY>
X-ME-Received: <xmr:d-ESazKQtXp5vUp-aZWsiTkvk5_xfBrt8tyElo5hhbvVEk9p86gzQgxYKVI22gcsptXngA>
X-ME-Proxy-Cause: dmFkZTGbgwO97OFZss+ItW9joxMs6k9UW3t7TUlqDGXTENznLbZxAD0j+o95fYKp3qMMoH
    na9sAZqzscZjALm1ba1vZjM3jeuYiTTZrg012Vm/ZSTbpZ5NeQ9B55oOjUw4LqJn7Zdweb
    SfUrqTf4krgF4Z5OM5HgJVjgXTLZyFS3vb9SflSGBV2JghUuIFIzsmZf2Hjqb8MU5eK3C5
    FXlN742EUdIAlcf/+/A+Qa/flKkGbyjpIuLh/i2OphhNn2ZcslIuFTZO6SL9vu2gJKjqCJ
    hYF+GFotnKadifC7j8CG4rE8kt3wQERxVk54z+i89Soslf57T4qm2OIdOPlPdXqFt5RArB
    Ri1LlL8WOqGFeRHTrUuS1YOo+ayDkMrfgPcShj/jkFHSEycyYz9SBQjwaaNbB9RvG0zuY5
    ojiwM9OZNL/RX9U2Cg38K1Um1oEymdiCaMd+SUjTW0mhwIkDRzleFfJzZ+96E6jw9Bov2K
    HFA1afizzJ5ZKxTDqsn158UYQglIcRjbzQnu+XiOWMh/gni62gcReP+0vH3x6E2w4ceUmV
    9dXOu5HA3xBbklbKfOIyfNYBIA8zSr/47ZT3oa7r8qB/bo0xLuy2bsQfigRcnVc2HtsRf+
    a2LosZIPc4vsQ+8nD71Vp3HV64HkSSl5RsPlmdLvnQwW82vTjLpPYAgT02+g
X-ME-Proxy: <xmx:d-ESa3HSaBGzsX2S0mJtw1ETyX1v_WMmrEFJga3w4WjvZxw8eP74nw>
    <xmx:d-ESa4kVBDb7Ns0aoFxhhDyQnTSeIKLTZFi6yM4fp29BvupdOIVH5g>
    <xmx:d-ESa0IuDRX6XF2g-ZWxg7e6TAk1w2BpSY6-vI6drcMKF9ZYc9ss5w>
    <xmx:d-ESa5YHA774DKNdW4dJKvuJLhrK1MQe2fHByJL2cEJ8TSmzZBlOMQ>
    <xmx:d-ESa7iuc7MuolAtu5BAYLbeZy5jDbVJyL0aKLarJD_0w6fc8diJFeO9>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:18 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d63428aa (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:18 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:05 +0100
Subject: [PATCH 2/8] odb: convert `generate_pack()` bitfields into flags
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
Message-Id: <20261204-pks-objects-builtin-v1-2-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

A bunch of the options that can be passed to `generate_pack()` are
defined as bitfield. This is rather uncustomary, as we usually use a
flags enum for such cases. Besides being out of the ordinary though,
this also makes it impossible to set those opitons via `OPT_*()`
directly because it's not possible to take the address of such a
bitfield.

Convert these fields into an enum-based flag set and adapt callers
accordingly. This is not expected to result in a change in behaviour.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/send-pack.c |  4 +---
 bundle.c            |  3 +--
 odb.h               | 38 +++++++++++++++++++++-----------------
 odb/source-files.c  | 12 ++++++------
 send-pack.c         | 16 ++++++++--------
 send-pack.h         |  7 +++----
 transport.c         |  3 ++-
 upload-pack.c       | 25 +++++++++++--------------
 8 files changed, 53 insertions(+), 55 deletions(-)

diff --git a/builtin/send-pack.c b/builtin/send-pack.c
index 4e6a45ba30b..d99bb66b870 100644
--- a/builtin/send-pack.c
+++ b/builtin/send-pack.c
@@ -173,7 +173,6 @@ int cmd_send_pack(int argc,
 	unsigned quiet = 0;
 	int push_cert = 0;
 	struct string_list push_options = STRING_LIST_INIT_NODUP;
-	unsigned use_thin_pack = 0;
 	unsigned atomic = 0;
 	unsigned stateless_rpc = 0;
 	int flags;
@@ -199,7 +198,7 @@ int cmd_send_pack(int argc,
 				N_("server-specific"),
 				N_("option to transmit")),
 		OPT_BOOL(0, "progress", &progress, N_("force progress reporting")),
-		OPT_BOOL(0, "thin", &use_thin_pack, N_("use thin pack")),
+		OPT_BIT(0, "thin", &args.pack_flags, N_("use thin pack"), ODB_GENERATE_PACK_THIN),
 		OPT_BOOL(0, "atomic", &atomic, N_("request atomic transaction on remote side")),
 		OPT_BOOL(0, "stateless-rpc", &stateless_rpc, N_("use stateless RPC protocol")),
 		OPT_BOOL(0, "stdin", &from_stdin, N_("read refs from stdin")),
@@ -232,7 +231,6 @@ int cmd_send_pack(int argc,
 	args.quiet = quiet;
 	args.push_cert = push_cert;
 	args.progress = progress;
-	args.use_thin_pack = use_thin_pack;
 	args.atomic = atomic;
 	args.stateless_rpc = stateless_rpc;
 	args.push_options = push_options.nr ? &push_options : NULL;
diff --git a/bundle.c b/bundle.c
index 672051287ff..cb94748120f 100644
--- a/bundle.c
+++ b/bundle.c
@@ -339,8 +339,7 @@ static int write_pack_data(int bundle_fd, struct rev_info *revs, int progress)
 	int ret = 0;
 	int i;
 
-	opts.thin = 1;
-	opts.ofs_delta = 1;
+	opts.flags = ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_OFS_DELTA;
 	if (progress)
 		opts.progress = ODB_GENERATE_PACK_PROGRESS_VERBOSE;
 	if (revs->filter.choice)
diff --git a/odb.h b/odb.h
index 857637f9805..72d322b3b2f 100644
--- a/odb.h
+++ b/odb.h
@@ -654,6 +654,26 @@ int odb_write_object_stream(struct object_database *odb,
 			    struct odb_stream *stream,
 			    struct object_id *oid);
 
+enum odb_generate_pack_flags {
+	/* Allow the pack to contain deltas against unpacked objects. */
+	ODB_GENERATE_PACK_THIN = (1 << 0),
+
+	/* Use offset deltas instead of reference deltas. */
+	ODB_GENERATE_PACK_OFS_DELTA = (1 << 1),
+
+	/* Include unasked-for annotated tags of packed objects. */
+	ODB_GENERATE_PACK_INCLUDE_TAG = (1 << 2),
+
+	/* The generated pack is destined for a shallow consumer. */
+	ODB_GENERATE_PACK_SHALLOW = (1 << 3),
+
+	/* Allow objects that may be missing due to a promisor remote. */
+	ODB_GENERATE_PACK_MISSING_ALLOW_PROMISOR = (1 << 4),
+
+	/* Do not use bitmap indices when computing reachability. */
+	ODB_GENERATE_PACK_DISABLE_BITMAPS = (1 << 5),
+};
+
 /*
  * Options for generating a packfile via `odb_generate_pack()`.
  */
@@ -730,23 +750,7 @@ struct odb_generate_pack_options {
 		ODB_GENERATE_PACK_PROGRESS_VERBOSE,
 	} progress;
 
-	/* Allow the pack to contain deltas against unpacked objects. */
-	unsigned thin:1;
-
-	/* Use offset deltas instead of reference deltas. */
-	unsigned ofs_delta:1;
-
-	/* Include unasked-for annotated tags of packed objects. */
-	unsigned include_tag:1;
-
-	/* The generated pack is destined for a shallow consumer. */
-	unsigned shallow:1;
-
-	/* Allow objects that may be missing due to a promisor remote. */
-	unsigned missing_allow_promisor:1;
-
-	/* Do not use bitmap indices when computing reachability. */
-	unsigned disable_bitmaps:1;
+	enum odb_generate_pack_flags flags;
 };
 
 #define ODB_GENERATE_PACK_OPTIONS_INIT { \
diff --git a/odb/source-files.c b/odb/source-files.c
index e2b7b3e334b..8b1df3e559f 100644
--- a/odb/source-files.c
+++ b/odb/source-files.c
@@ -1153,17 +1153,17 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
 	strvec_push(&cp->args, "pack-objects");
 	strvec_push(&cp->args, "--revs");
 	strvec_push(&cp->args, "--stdout");
-	if (opts->thin)
+	if (opts->flags & ODB_GENERATE_PACK_THIN)
 		strvec_push(&cp->args, "--thin");
-	if (opts->shallow)
+	if (opts->flags & ODB_GENERATE_PACK_SHALLOW)
 		strvec_push(&cp->args, "--shallow");
-	if (opts->ofs_delta)
+	if (opts->flags & ODB_GENERATE_PACK_OFS_DELTA)
 		strvec_push(&cp->args, "--delta-base-offset");
-	if (opts->include_tag)
+	if (opts->flags & ODB_GENERATE_PACK_INCLUDE_TAG)
 		strvec_push(&cp->args, "--include-tag");
-	if (opts->missing_allow_promisor)
+	if (opts->flags & ODB_GENERATE_PACK_MISSING_ALLOW_PROMISOR)
 		strvec_push(&cp->args, "--missing=allow-promisor");
-	if (opts->disable_bitmaps)
+	if (opts->flags & ODB_GENERATE_PACK_DISABLE_BITMAPS)
 		strvec_push(&cp->args, "--no-use-bitmap-index");
 	switch (opts->progress) {
 	case ODB_GENERATE_PACK_PROGRESS_NONE:
diff --git a/send-pack.c b/send-pack.c
index f20460fbf48..bf006a37f57 100644
--- a/send-pack.c
+++ b/send-pack.c
@@ -69,12 +69,11 @@ static int pack_objects(struct repository *r,
 
 	trace2_region_enter("send_pack", "pack_objects", r);
 
-	opts.thin = args->use_thin_pack;
-	opts.ofs_delta = args->use_ofs_delta;
+	opts.flags = args->pack_flags;
 	if (args->progress)
 		opts.progress = ODB_GENERATE_PACK_PROGRESS_VERBOSE;
-	opts.shallow = is_repository_shallow(r);
-	opts.disable_bitmaps = args->disable_bitmaps;
+	if (is_repository_shallow(r))
+		opts.flags |= ODB_GENERATE_PACK_SHALLOW;
 
 	/*
 	 * The pack is either written directly to the remote's descriptor, or,
@@ -523,8 +522,9 @@ int send_pack(struct repository *r,
 		trace2_region_leave("send_pack", "push_negotiate", r);
 	}
 
-	if (!repo_config_get_bool(r, "push.usebitmaps", &use_bitmaps))
-		args->disable_bitmaps = !use_bitmaps;
+	if (!repo_config_get_bool(r, "push.usebitmaps", &use_bitmaps) &&
+	    !use_bitmaps)
+		args->pack_flags |= ODB_GENERATE_PACK_DISABLE_BITMAPS;
 
 	repo_config_get_bool(r, "transfer.advertisesid", &advertise_sid);
 
@@ -536,7 +536,7 @@ int send_pack(struct repository *r,
 	if (server_supports("delete-refs"))
 		allow_deleting_refs = 1;
 	if (server_supports("ofs-delta"))
-		args->use_ofs_delta = 1;
+		args->pack_flags |= ODB_GENERATE_PACK_OFS_DELTA;
 	if (server_supports("side-band-64k"))
 		use_sideband = 1;
 	if (server_supports("quiet"))
@@ -546,7 +546,7 @@ int send_pack(struct repository *r,
 	if (!server_supports("session-id"))
 		advertise_sid = 0;
 	if (server_supports("no-thin"))
-		args->use_thin_pack = 0;
+		args->pack_flags &= ~ODB_GENERATE_PACK_THIN;
 	if (server_supports("atomic"))
 		atomic_supported = 1;
 	if (server_supports("push-options"))
diff --git a/send-pack.h b/send-pack.h
index 13850c98bb0..5bff2eca755 100644
--- a/send-pack.h
+++ b/send-pack.h
@@ -1,6 +1,7 @@
 #ifndef SEND_PACK_H
 #define SEND_PACK_H
 
+#include "odb.h"
 #include "string-list.h"
 
 struct child_process;
@@ -20,20 +21,18 @@ struct send_pack_args {
 	const char *url;
 	const struct string_list *negotiation_include;
 	const struct string_list *negotiation_restrict;
+	enum odb_generate_pack_flags pack_flags;
 	unsigned verbose:1,
 		quiet:1,
 		porcelain:1,
 		progress:1,
 		send_mirror:1,
 		force_update:1,
-		use_thin_pack:1,
-		use_ofs_delta:1,
 		dry_run:1,
 		/* One of the SEND_PACK_PUSH_CERT_* constants. */
 		push_cert:2,
 		stateless_rpc:1,
-		atomic:1,
-		disable_bitmaps:1;
+		atomic:1;
 	const struct string_list *push_options;
 };
 
diff --git a/transport.c b/transport.c
index 4491443b28f..7385e2c4258 100644
--- a/transport.c
+++ b/transport.c
@@ -957,7 +957,8 @@ static int git_transport_push(struct transport *transport, struct ref *remote_re
 	memset(&args, 0, sizeof(args));
 	args.send_mirror = !!(flags & TRANSPORT_PUSH_MIRROR);
 	args.force_update = !!(flags & TRANSPORT_PUSH_FORCE);
-	args.use_thin_pack = data->options.thin;
+	if (data->options.thin)
+		args.pack_flags |= ODB_GENERATE_PACK_THIN;
 	args.verbose = (transport->verbose > 0);
 	args.quiet = (transport->verbose < 0);
 	args.progress = transport->progress;
diff --git a/upload-pack.c b/upload-pack.c
index 11a8073f116..ee7a0545505 100644
--- a/upload-pack.c
+++ b/upload-pack.c
@@ -101,6 +101,7 @@ struct upload_pack_data {
 
 	struct packet_writer writer;
 
+	enum odb_generate_pack_flags pack_flags;
 	char *pack_objects_hook;
 
 	unsigned stateless_rpc : 1;				/* v0 only */
@@ -108,10 +109,7 @@ struct upload_pack_data {
 	unsigned daemon_mode : 1;				/* v0 only */
 	unsigned filter_capability_requested : 1;		/* v0 only */
 
-	unsigned use_thin_pack : 1;
-	unsigned use_ofs_delta : 1;
 	unsigned no_progress : 1;
-	unsigned use_include_tag : 1;
 	unsigned wait_for_done : 1;
 	unsigned allow_filter : 1;
 	unsigned allow_filter_fallback : 1;
@@ -311,9 +309,10 @@ static void create_pack_file(struct upload_pack_data *pack_data,
 	ssize_t sz;
 	int i;
 
+	opts.flags = pack_data->pack_flags;
 	if (pack_data->shallow_nr) {
 		for_each_commit_graft(append_one_shallow, &opts.shallows);
-		opts.shallow = 1;
+		opts.flags |= ODB_GENERATE_PACK_SHALLOW;
 	}
 	for (i = 0; i < pack_data->want_obj.nr; i++)
 		oid_array_append(&opts.wants,
@@ -325,12 +324,10 @@ static void create_pack_file(struct upload_pack_data *pack_data,
 		oid_array_append(&opts.haves,
 				 &pack_data->extra_edge_obj.objects[i].item->oid);
 
-	opts.thin = pack_data->use_thin_pack;
 	if (!pack_data->no_progress)
 		opts.progress = ODB_GENERATE_PACK_PROGRESS_STANDARD;
-	opts.ofs_delta = pack_data->use_ofs_delta;
-	opts.include_tag = pack_data->use_include_tag;
-	opts.missing_allow_promisor = repo_has_accepted_promisor_remote(the_repository);
+	if (repo_has_accepted_promisor_remote(the_repository))
+		opts.flags |= ODB_GENERATE_PACK_MISSING_ALLOW_PROMISOR;
 	if (pack_data->filter_options.choice)
 		opts.filter_spec = expand_list_objects_filter_spec(&pack_data->filter_options);
 	opts.uri_protocols = uri_protocols;
@@ -1096,9 +1093,9 @@ static void receive_needs(struct upload_pack_data *data,
 		if (parse_feature_request(features, "no-done"))
 			data->no_done = 1;
 		if (parse_feature_request(features, "thin-pack"))
-			data->use_thin_pack = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_THIN;
 		if (parse_feature_request(features, "ofs-delta"))
-			data->use_ofs_delta = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_OFS_DELTA;
 		if (parse_feature_request(features, "side-band-64k"))
 			data->use_sideband = LARGE_PACKET_MAX;
 		else if (parse_feature_request(features, "side-band"))
@@ -1106,7 +1103,7 @@ static void receive_needs(struct upload_pack_data *data,
 		if (parse_feature_request(features, "no-progress"))
 			data->no_progress = 1;
 		if (parse_feature_request(features, "include-tag"))
-			data->use_include_tag = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_INCLUDE_TAG;
 		if (data->allow_filter &&
 		    parse_feature_request(features, "filter"))
 			data->filter_capability_requested = 1;
@@ -1631,11 +1628,11 @@ static void process_args(struct packet_reader *request,
 
 		/* process args like thin-pack */
 		if (!strcmp(arg, "thin-pack")) {
-			data->use_thin_pack = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_THIN;
 			continue;
 		}
 		if (!strcmp(arg, "ofs-delta")) {
-			data->use_ofs_delta = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_OFS_DELTA;
 			continue;
 		}
 		if (!strcmp(arg, "no-progress")) {
@@ -1643,7 +1640,7 @@ static void process_args(struct packet_reader *request,
 			continue;
 		}
 		if (!strcmp(arg, "include-tag")) {
-			data->use_include_tag = 1;
+			data->pack_flags |= ODB_GENERATE_PACK_INCLUDE_TAG;
 			continue;
 		}
 		if (!strcmp(arg, "done")) {

-- 
2.98.0.rc0.245.g55e557da3a.dirty

