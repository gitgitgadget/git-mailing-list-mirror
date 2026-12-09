Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817930;
	b=tf9PlaYVVbLw48ZmIj0RhA0w87WUqRovm1wMyAdz941dr4EAnO6pYt130ACoUXYN5BkJ
	 6BD4PTwa4QO8jFBNYaU9DFlOvy00O2OIlZoMtuoOVQCuvEh3JdacJPMnKbxGO4986cYSM
	 06u3mE0CWBeSacjBQi5y39BhqLpdRbpnj11n9hKzQyNp1YyevL1fGNYV0xzCpaBII9rxp
	 qY8nZzNN2PRIgpKi2Y5ye5CRn7pAL9AsP7Qr9cves7sxByvgEUaLj2AZTeppvMTEW4Cpl
	 3P+bHNN7DXxHDfyrYcxyTGcvGGCuiWYh6EZGncJ8X/ixU5PCNhXf59+oCyQMCl8u4KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817930;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pzfcRN4nJuR8kn5/AK/nHwwSn74Bk7ObhjdjcqBIQ10=;
	b=38Do7X/EIXkRaY+hHJR8vMXVDFwprgGXf02Pw0EHvNawkFQu+M037H5c6f1sEQig1ciz
	 Q2blBHl0go28WKbwX28D1RTbpoaKJRJ4IN3EIuwIv6OzvnS+gWp4B7I7mXlY1D+4TIyd5
	 uZecSYcWmppm7gc6Qx0O2jkCeTFR5DkkAh0I2Qrp4tntVnIeXQTAWkpnc8AV9AAgA6dKM
	 qfduACw5CxE8oMrUlH1ce9Rxf8Ra7VLFl7aoV9743A2NSlvU8nux7X97azPjE/FHf8xkI
	 DrhUFuz44O+rP/TnjOu0peNTQ0W2iEB82k/ntyJ9CpciRrSltvLtbEROpWeNjvdilNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BnDqx8B4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=shpcZINv;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B392606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B392606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BnDqx8B4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=shpcZINv
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7B9147A02EB
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:05:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 09 Dec 2026 07:05:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817928;
	 x=1796904328; bh=pzfcRN4nJuR8kn5/AK/nHwwSn74Bk7ObhjdjcqBIQ10=; b=
	BnDqx8B4i7q5xWxDhTRS+VWfELwiDh3oI389+ZVWZyQkGaPkCZHYwkB/wxV8viRA
	m/LHwL3Kajf3MADiLLHoJtM1k1/J1wqVfmPgcJqPDWalRAf04mq/ruaALTRVKwyz
	4cUEk/AmHgcEQ5iej0WWfNq+5dbfN1XaUL+dEsuacqzrzSj7mkgePLaRxnnxenuZ
	MyuWwrcA440v2xyE1eFB7zmFtivQXapICcjoknR+37XdprKRIILXcMZURWh+Xawn
	Xu55nyW3XEaXX6Jy1ZYJDO3NdmN47DGvyJFbXZr6ZdUMAvvQxx393mdLGzCpZfa2
	M5tDOJtTz6nxdmEBDG2GJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817928; x=
	1796904328; bh=pzfcRN4nJuR8kn5/AK/nHwwSn74Bk7ObhjdjcqBIQ10=; b=s
	hpcZINv0LQPc8bZZqNHfW83xtTZt90YVse75lgNX6Sa7T1+o/H+j97FrMPPrfyWU
	uwyTfpg5prjZUUTEeu6MdUShfblA5yNB6mGgV9gJS7i/bukQ5aE+aU6hqMtXRXc7
	2xMCnaNbH21D5x5Qd1JuErJCgOihSotF2GVWB87KkhI+Ux6f+PlZYiw9FbzxbMfl
	V/RExfKsHr9xiih6SpNSQgmXQBz/G9EY5yx0NczJB5T5ME0VHBWo9l23+m/kVS/R
	tDh7hypebJURgPguwi5mGVM/y29A3wTSwjedVfkKuecKwPL8OKyX4OwyNQuHRPT6
	AnbA4uTk2z7NI2aT6UncQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817928; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JmxKwu1T/5QrhTfvxKjwM6JZUJazjC476ipoZ1+Ngh3WW5b
	v73obKHF/gnkP9/77BvUgR9zSbxUaJkr6ob6FC8xaSerjDmorjhi3FU2zJxam5mF
	Ke3QJqWBD6+Nt6HDLX2RzuPUY2yXVAirePPJOijd920GYkkyA1+20GlpbfgYDRQq
	vVjoHOotUZ4p+WMfHfisi4jF51IB7wZ6hAqFhZkDmyPSx9S02KPku1koB1TYahZk
	kta+w1JK3cseQwmyImlq2NMR/SO+ZndfJS6395YXKvCOSSSXdfMl1jML59o5BeZm
	R0UZ+ydC7gCI2E397AnV9B1ITLOAdjKp0wbpheg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ABSFdG5BrT5tGpKiyOn+hmOMIkEBGapmDu3TehgeSBU=:EnM5bqVdpjawQBw/85i0bAQZDoltd5ZLRQ63KKWYOzA=;
X-ME-Sender: <xms:CEQZa0OtA0D3surfBxOvuZPOFSkeFFDCtKMxfilwuiWKv8Qso0gZAg>
    <xme:CEQZax-4LcaVcNnUPEiJQ_qOVVJbgDKD-EqSiDFX8nTxcH6CjCn6xZ6r3JX4aV3D7
    IlvRGBdPcTo3OxYFRqD1rzrAQ4RJZfYkab0ImuYeKnrhhpPiPlayZKb>
X-ME-Received: <xmr:CEQZawRNYYGrnVJBiwK8mlK1NiHktvqOIwVAfp6VO_KqM_zxCUDkz5RzjOXnNngY263ocg>
X-ME-Proxy-Cause: dmFkZTGwnw5Bfbqpn0ElwGi+hadJKaiUxOCg+0zNEFNxs2WJrphVFzYzFqgvLJ47ys/ADh
    KL0QYROFV2gSzfA0W5uBKvKfoLloyQPagkityBRok+1bRFQFHx9sr73NlnUCA7JNeFPxdr
    JK8kHc4e06wsVTt2Bpk2yUT+Rx9csCApBnh6aZV52WEW2cNbUwerZXcwgRNKeLzXIP+GX4
    Xny5lJDt24U4PKSFQIE9pVxSF9NJt81w24hgwKAak5e/rU6ZE2NPEwSGRLsdZIpzpQ+nOz
    qWU4WIqw76/YNYB6LofC2iMB7wsGhfRc9Dx90i8HbchDqxSLC33IhhvBWRBpZlPl3kGlUl
    tdk2n4mIY4s1PRCMf6yvcVEQti8V46Dy98LX4KG5WUI6huaczh1OyvcEsuMQRSbzNpToFW
    VgQH5m79N4TKolPQNcCNOmJv2TCvMAJ+B0Z9Wn9Rm/dcOdZwD648xlNwx6hTpP7OQsGVBW
    3z1QzBQhDmkmb/FV7cHKUN9TC91WmnDKnVc5OMb1aFE5gyC4l9DVdgPQbb42EvzXr4GQ4n
    JYAC+fe/FQ4QxWyV0Nu6sqLbvkS48otwvjas8Tt8GRThgfWIXPqaKBJ+4rQiHG+RNhtU0U
    IPxWpMMbpbmg/RLZ1IU1WNN6PnOrnrPqzvxQdNHtcosPwEQD+mHfCa6wMxSA
X-ME-Proxy: <xmx:CEQZa7lwb9LF1Vcddwl6-3ff0GmabW9gbYUPEUa7bNKE0-YvBPVHCg>
    <xmx:CEQZa4Rqhr4KWDfqoSgDZoqKfJ9wA5M2tx_KoOuTfeTVHewjGnJ3gg>
    <xmx:CEQZaxNANNvIvPAjHwU8DG66yf6ex_pte8D8CCaqMC8Kst25W0yBCQ>
    <xmx:CEQZa5VtP1qZsKyDjA4XxCgagrhvT-xTxR_XHrx2NK_DdT49W2BWoA>
    <xmx:CEQZazxgQe4wt6XorXRrz2nmLGkZEjMz7AygIzQU2AFIQ9c58Z07RrUD>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:05:27 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 42f6b468 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:05:26 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:27 +0100
Subject: [PATCH v4 9/9] commit-graph: derive layer info from the passed-in
 chain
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-9-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

In addition to writing the new commit-graph layer, we also need to do a
bit of bookkeeping when writing a split commit graph.

  - We track the list of hashes that the new chain is supposed to
    consist of.

  - We track the list of filenames part of the new chain so that we
    don't prune them.

  - We track the list of filenames that will be merged so that we can
    bump their mtime.

  - We track the name of the old non-split commit-graph so that we can
    rename it in case it is being converted into a split commit-graph.

All of this information is passed in by the caller via a couple of
arrays in the write context, but it is in fact redundant: we already
have all information available via the passed-in commit graph.

Refactor the code accordingly. This will make it easier to move this
logic into the "files" backend as we can now cleanly split out the
path-dependent logic from `write_commit_graph_file()`.

While the logic should be mostly equivalent, there's one change in
behaviour: in the preimage, we call `expire_commit_graphs()` regardless
of whether or not writing the new commit graph file succeeds, but now we
only do so on success. This is arguably an improvement though, as
expiring commit graphs even when we haven't written any new ones is
somewhat puzzling.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 228 ++++++++++++++++++++++++---------------------------------
 1 file changed, 97 insertions(+), 131 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 3d7011ee95c..27d17a1161e 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -25,6 +25,7 @@
 #include "bloom.h"
 #include "commit-slab.h"
 #include "shallow.h"
+#include "string-list.h"
 #include "json-writer.h"
 #include "trace2.h"
 #include "tree.h"
@@ -1156,8 +1157,6 @@ struct write_commit_graph_context {
 	int progress_done;
 	uint64_t progress_cnt;
 
-	char *base_graph_name;
-
 	/*
 	 * Number of topmost layers of the existing chain that may be merged
 	 * into the new layer, and that the new layer may be built on top of,
@@ -1168,9 +1167,6 @@ struct write_commit_graph_context {
 
 	int num_commit_graphs_before;
 	int num_commit_graphs_after;
-	char **commit_graph_filenames_before;
-	char **commit_graph_filenames_after;
-	char **commit_graph_hash_after;
 	uint32_t new_num_commits_in_base;
 	struct commit_graph *new_base_graph;
 
@@ -2102,14 +2098,24 @@ static int write_graph_chunk_base(struct hashfile *f,
 	return 0;
 }
 
+static void mark_commit_graphs(struct commit_graph *tip,
+			       struct commit_graph *base);
+static void expire_commit_graphs(const char *dirpath,
+				 struct string_list *kept,
+				 timestamp_t expire_time);
+
 static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 {
-	uint32_t i;
 	struct hashfile *f;
-	struct tempfile *graph_layer; /* when COMMIT_GRAPH_WRITE_SPLIT is non-zero */
+	struct tempfile *graph_layer = NULL; /* when COMMIT_GRAPH_WRITE_SPLIT is non-zero */
 	struct lock_file lk = LOCK_INIT;
 	const unsigned hashsz = ctx->r->hash_algo->rawsz;
 	struct strbuf progress_title = STRBUF_INIT;
+	struct string_list chain_hashes = STRING_LIST_INIT_DUP;
+	struct string_list kept = STRING_LIST_INIT_DUP;
+	struct commit_graph *base = ctx->new_base_graph, *chain;
+	char *base_rename_from = NULL, *base_rename_to = NULL;
+	char *new_path = NULL;
 	struct chunkfile *cf;
 	unsigned char file_hash[GIT_MAX_RAWSZ];
 	int ret;
@@ -2219,78 +2225,102 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 	stop_progress(&ctx->progress);
 	strbuf_release(&progress_title);
 
-	if ((ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) &&
-	    ctx->base_graph_name && ctx->num_commit_graphs_after > 1) {
-		char *new_base_hash = xstrdup(oid_to_hex(&ctx->new_base_graph->oid));
-		char *new_base_name = get_split_graph_filename(ctx->new_base_graph->dir, new_base_hash);
+	finalize_hashfile(f, file_hash, FSYNC_COMPONENT_COMMIT_GRAPH,
+			  CSUM_HASH_IN_STREAM | CSUM_FSYNC);
+	free_chunkfile(cf);
+
+	/*
+	 * Snapshot everything we need from the current chain before closing
+	 * it, as we must not have any layers mapped when replacing them.
+	 */
+	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
+		const char *new_hash = hash_to_hex_algop(file_hash, ctx->r->hash_algo);
+
+		new_path = get_split_graph_filename(ctx->dir, new_hash);
+
+		string_list_append(&chain_hashes, new_hash);
+		for (chain = base; chain; chain = chain->base_graph)
+			string_list_append(&chain_hashes, oid_to_hex(&chain->oid));
+
+		/*
+		 * In case we have a non-split commit graph we need to convert
+		 * it into the base layer of the new split commit graph by
+		 * renaming it.
+		 */
+		if (base) {
+			base_rename_to = get_split_graph_filename(base->dir, oid_to_hex(&base->oid));
+			if (strcmp(base->filename, base_rename_to))
+				base_rename_from = xstrdup(base->filename);
+			else
+				FREE_AND_NULL(base_rename_to);
+		}
+
+		for (chain = base; chain; chain = chain->base_graph) {
+			if (chain == base && base_rename_to)
+				string_list_append(&kept, base_rename_to);
+			else
+				string_list_append(&kept, chain->filename);
+		}
+		string_list_append(&kept, new_path);
 
-		free(ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2]);
-		free(ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2]);
-		ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2] = new_base_name;
-		ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2] = new_base_hash;
+		mark_commit_graphs(ctx->r->objects->commit_graph, base);
 	}
 
 	commit_graph_close(ctx->r->objects);
-	finalize_hashfile(f, file_hash, FSYNC_COMPONENT_COMMIT_GRAPH,
-			  CSUM_HASH_IN_STREAM | CSUM_FSYNC);
-	free_chunkfile(cf);
 
 	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
 		FILE *chainf = fdopen_lock_file(&lk, "w");
-		char *final_graph_name;
-		int result;
 
 		if (!chainf) {
 			ret = error(_("unable to open commit-graph chain file"));
 			goto out;
 		}
 
-		if (ctx->base_graph_name) {
-			const char *dest;
-			int idx = ctx->num_commit_graphs_after - 1;
-			if (ctx->num_commit_graphs_after > 1)
-				idx--;
-
-			dest = ctx->commit_graph_filenames_after[idx];
-
-			if (strcmp(ctx->base_graph_name, dest)) {
-				result = rename(ctx->base_graph_name, dest);
-
-				if (result) {
-					ret = error(_("failed to rename base commit-graph file"));
-					goto out;
-				}
+		if (base_rename_from) {
+			if (rename(base_rename_from, base_rename_to)) {
+				ret = error(_("failed to rename base commit-graph file"));
+				goto out;
 			}
-		} else {
+		} else if (!base) {
 			char *graph_name = get_commit_graph_filename(ctx->dir);
 			unlink(graph_name);
 			free(graph_name);
 		}
 
-		free(ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 1]);
-		ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 1] =
-			xstrdup(hash_to_hex_algop(file_hash, ctx->r->hash_algo));
-		final_graph_name = get_split_graph_filename(ctx->dir,
-					ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 1]);
-		free(ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 1]);
-		ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 1] = final_graph_name;
-
-		result = rename_tempfile(&graph_layer, final_graph_name);
-
-		for (i = 0; i < ctx->num_commit_graphs_after; i++)
-			fprintf(get_lock_file_fp(&lk), "%s\n", ctx->commit_graph_hash_after[i]);
-
-		if (result) {
+		if (rename_tempfile(&graph_layer, new_path)) {
 			ret = error(_("failed to rename temporary commit-graph file"));
 			goto out;
 		}
+
+		/*
+		 * Chain hashes are ordered newest-first, but the chain file is
+		 * oldest-first so we iterate in reverse.
+		 */
+		for (size_t i = chain_hashes.nr; i; i--)
+			fprintf(chainf, "%s\n", chain_hashes.items[i - 1].string);
 	}
 
 	commit_lock_file(&lk);
+
+	if (!(ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT)) {
+		char *chain_name = get_commit_graph_chain_filename(ctx->dir);
+		unlink(chain_name);
+		free(chain_name);
+	}
+
+	expire_commit_graphs(ctx->dir, &kept,
+			     ctx->opts->expire_time ? ctx->opts->expire_time : time(NULL));
+
 	ret = 0;
 
 out:
 	rollback_lock_file(&lk);
+	delete_tempfile(&graph_layer);
+	string_list_clear(&chain_hashes, 0);
+	string_list_clear(&kept, 0);
+	free(base_rename_from);
+	free(base_rename_to);
+	free(new_path);
 	return ret;
 }
 
@@ -2303,7 +2333,6 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 	int max_commits = ctx->opts->max_commits;
 	int size_mult = 2;
 	size_t depth = 0;
-	uint32_t i;
 
 	if (ctx->opts->size_multiple)
 		size_mult = ctx->opts->size_multiple;
@@ -2350,30 +2379,12 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 		ctx->new_base_graph = NULL;
 	}
 
-	CALLOC_ARRAY(ctx->commit_graph_filenames_after, ctx->num_commit_graphs_after);
-	CALLOC_ARRAY(ctx->commit_graph_hash_after, ctx->num_commit_graphs_after);
-
-	for (i = 0; i < ctx->num_commit_graphs_after &&
-		    i < ctx->num_commit_graphs_before; i++)
-		ctx->commit_graph_filenames_after[i] = xstrdup(ctx->commit_graph_filenames_before[i]);
-
-	i = ctx->num_commit_graphs_before - 1;
-	g = graph_to_merge;
-
-	while (g) {
-		if (i < ctx->num_commit_graphs_after)
-			ctx->commit_graph_hash_after[i] = xstrdup(oid_to_hex(&g->oid));
-
-		/*
-		 * If the topmost remaining layer has generation data chunk, the
-		 * resultant layer also has generation data chunk.
-		 */
-		if (i == ctx->num_commit_graphs_after - 2)
-			ctx->write_generation_data = !!g->chunk_generation_data;
-
-		i--;
-		g = g->base_graph;
-	}
+	/*
+	 * If the topmost remaining layer has generation data chunk, the
+	 * resultant layer also has generation data chunk.
+	 */
+	if (ctx->new_base_graph)
+		ctx->write_generation_data = !!ctx->new_base_graph->chunk_generation_data;
 }
 
 static void merge_commit_graph(struct write_commit_graph_context *ctx,
@@ -2477,48 +2488,37 @@ static void merge_commit_graphs(struct write_commit_graph_context *ctx,
 		ctx->new_num_commits_in_base = g->num_commits + g->num_commits_in_base;
 	}
 
-	if (ctx->new_base_graph)
-		ctx->base_graph_name = xstrdup(ctx->new_base_graph->filename);
-
 	sort_and_scan_merged_commits(ctx);
 }
 
-static void mark_commit_graphs(struct write_commit_graph_context *ctx)
+static void mark_commit_graphs(struct commit_graph *tip,
+			       struct commit_graph *base)
 {
-	uint32_t i;
 	time_t now = time(NULL);
 
-	for (i = ctx->num_commit_graphs_after - 1; i < ctx->num_commit_graphs_before; i++) {
+	for (struct commit_graph *g = tip; g && g != base; g = g->base_graph) {
 		struct stat st;
 		struct utimbuf updated_time;
 
-		if (stat(ctx->commit_graph_filenames_before[i], &st) < 0)
+		if (stat(g->filename, &st) < 0)
 			continue;
 
 		updated_time.actime = st.st_atime;
 		updated_time.modtime = now;
-		utime(ctx->commit_graph_filenames_before[i], &updated_time);
+		utime(g->filename, &updated_time);
 	}
 }
 
-static void expire_commit_graphs(struct write_commit_graph_context *ctx)
+static void expire_commit_graphs(const char *dirpath,
+				 struct string_list *kept,
+				 timestamp_t expire_time)
 {
 	struct strbuf path = STRBUF_INIT;
 	DIR *dir;
 	struct dirent *de;
 	size_t dirnamelen;
-	timestamp_t expire_time = time(NULL);
-
-	if (ctx->opts->expire_time)
-		expire_time = ctx->opts->expire_time;
-	if (!(ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT)) {
-		char *chain_file_name = get_commit_graph_chain_filename(ctx->dir);
-		unlink(chain_file_name);
-		free(chain_file_name);
-		ctx->num_commit_graphs_after = 0;
-	}
 
-	strbuf_addstr(&path, ctx->dir);
+	strbuf_addstr(&path, dirpath);
 	strbuf_addstr(&path, "/info/commit-graphs");
 	dir = opendir(path.buf);
 
@@ -2529,7 +2529,6 @@ static void expire_commit_graphs(struct write_commit_graph_context *ctx)
 	dirnamelen = path.len;
 	while ((de = readdir(dir)) != NULL) {
 		struct stat st;
-		uint32_t i, found = 0;
 
 		strbuf_setlen(&path, dirnamelen);
 		strbuf_addstr(&path, de->d_name);
@@ -2542,20 +2541,12 @@ static void expire_commit_graphs(struct write_commit_graph_context *ctx)
 		if (path.len < 6 || strcmp(path.buf + path.len - 6, ".graph"))
 			continue;
 
-		for (i = 0; i < ctx->num_commit_graphs_after; i++) {
-			if (!strcmp(ctx->commit_graph_filenames_after[i],
-				    path.buf)) {
-				found = 1;
-				break;
-			}
-		}
-
-		if (!found)
+		if (!unsorted_string_list_has_string(kept, path.buf))
 			unlink(path.buf);
 	}
 
 out:
-	if(dir)
+	if (dir)
 		closedir(dir);
 	strbuf_release(&path);
 }
@@ -2667,14 +2658,6 @@ int commit_graph_write(struct repository *r,
 			ctx.num_commit_graphs_before++;
 		}
 
-		if (ctx.num_commit_graphs_before) {
-			ALLOC_ARRAY(ctx.commit_graph_filenames_before, ctx.num_commit_graphs_before);
-			i = ctx.num_commit_graphs_before;
-
-			for (struct commit_graph *chain = g; chain; chain = chain->base_graph)
-				ctx.commit_graph_filenames_before[--i] = xstrdup(chain->filename);
-		}
-
 		replace = ctx.opts->split_flags & COMMIT_GRAPH_SPLIT_REPLACE;
 	}
 
@@ -2742,14 +2725,8 @@ int commit_graph_write(struct repository *r,
 	if (ctx.changed_paths)
 		deinit_bloom_filters();
 
-	if (ctx.opts->flags & COMMIT_GRAPH_WRITE_SPLIT)
-		mark_commit_graphs(&ctx);
-
-	expire_commit_graphs(&ctx);
-
 cleanup:
 	free(ctx.graph_name);
-	free(ctx.base_graph_name);
 	free(ctx.dir);
 	commit_stack_clear(&ctx.commits);
 	oidset_clear(&reachable_commits);
@@ -2765,17 +2742,6 @@ int commit_graph_write(struct repository *r,
 		}
 	}
 
-	for (i = 0; i < ctx.num_commit_graphs_before; i++)
-		free(ctx.commit_graph_filenames_before[i]);
-	free(ctx.commit_graph_filenames_before);
-
-	for (i = 0; i < ctx.num_commit_graphs_after; i++) {
-		free(ctx.commit_graph_filenames_after[i]);
-		free(ctx.commit_graph_hash_after[i]);
-	}
-	free(ctx.commit_graph_filenames_after);
-	free(ctx.commit_graph_hash_after);
-
 	return res;
 }
 

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

