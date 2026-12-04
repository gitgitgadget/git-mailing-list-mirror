Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367256;
	b=ODwj/SAeh+X10pgLGigh0vh25DZgSm8QGRaTywEuJMYLgOUTWhWHm3bi7C3YayEnJ3wN
	 YA/hoHaXqxNlsjGh8lX0YH1HvjLZMxgCqMUMBRh5ZuwSIE2NPNaUtQuml6I6UIgNfLgwH
	 c2a4hBHcTDTaewh0FKSOWeQlPx80VCCy9ip4c+ZCPGj0wz1yFkDE0ivvEFFLkJECG5Pvb
	 F2J2DXUkEg+hNz57TfddpXEVPKBSEbOmAgnIgso75oGczHm8RxeD1SO4XQhnD3yebo4Ne
	 WpID96JLr1azejbfMckClunztaWYRZzm0Z7wkzpNSTtCvrC8e2hFAdI8KF0ZTAoxPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367256;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=/Czby8nxqzcixh8rdE+XXVh33c1P3UT6p950YjGLSvI=;
	b=LHv0CpfFZuTDUmhR0EsdanmUBnEtkWoTO3oiS+GKYk7gAk/mQXVemIwZj/cyjPT7D/Hw
	 BSL6O1w7knTppq4iYtOZUwGWIMRyEKa1c+iYvdq99V2zw7iqUPjWfUI6NN9l32t7N5LoB
	 QyEHfd0FCWXeg/2/P0XCQG2kXZlJ1Zgb+RnjzZabgUi5rKATzq4Z2s/sAZmqEkm0jFTT2
	 1LIYmiXysYe+2/nJ7j+NrQ7NUIuuIiuqu5eOyp1tcgyne+8jRnISXOp8KMt+mZVXhyP+F
	 bOTP48/60AmS5PIo5KuYeBZEuKvzNLxBRKYua/8E4TrTa0yBcdXJn0KnjLozn00wcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=nQBJBakR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iBe1ox5y;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE861606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE861606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=nQBJBakR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iBe1ox5y
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 5C0491D00189
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Fri, 04 Dec 2026 01:54:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367255;
	 x=1796453655; bh=/Czby8nxqzcixh8rdE+XXVh33c1P3UT6p950YjGLSvI=; b=
	nQBJBakRoTHJEnQ3tzTBJOQ/7DfpYkT9ku2oaqE8fVVxYh9Oi0DOO7Md/2CSE51r
	sb523FgScI4ICSeuQ28dyS0mImAGwHZQNSPpXfU1z/J2+dPeKm48ttF5fhkEInp7
	/9QDgtr7vgWTQaLPkGGojpppAIPZtsfiEVDXP5eJdHBVaa2xLJT/Gbxf1ZJKrbrF
	f7dPv4cysQm+QERdUJQc1C2YcQHlg73a1VQlQUQ91lcnRHOluaotcUHoQqABSn4F
	0KDhi3Z5maVqHRfI6Bj2NL3Zf1gVkefmO4lbEO5l89vl4lHU+5cBhJ530UA+7Aws
	DCZv5RVJe+aYTh8u3sqTXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367255; x=
	1796453655; bh=/Czby8nxqzcixh8rdE+XXVh33c1P3UT6p950YjGLSvI=; b=i
	Be1ox5y+yL+AGhpYeM6PXy8bz5v9CcVSBeF7LF1BfYe2HFSXltMj/iLe7mjnnp5P
	Kaewj/uGMcI/PA7FZFUWFF5gJDkCyM8w3nQVm62NzBmLqhD9Gwll2khcgcHaLbMp
	p6NnjVNdQxMWt/QRIh2g16KVfiKQ2X5cSt6dBhlpS78/GxEUwplXhKK4+lOUeqE1
	SsdpckKM2jO7YXgCrYJbDBpTUpWak5dR2S0+Bsfr0qzxNtF25/+3i2ColGHY5fCi
	2BCY97mJGDuoEh6RYqhSQUCCApwj0l/fycrrOawZAYtLBfThEAMGI5TsUZFgdVAA
	3Qnrom+EldoVgM+79nBlw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367255; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MUJFFjgogMVDzHRGFQfFZ10FPAY15THc4x2v3sfsWAHkI2X
	I31aGYUHjwen7F11pbZF81Cv7DAYqrPQNa8CPOhtwfmfZTKwqwaPbygDAwMxC4wg
	uJcsbepFBpoXF9zN5tz3o+h5n+bpoyl2S6h47dNKVJnK062udDJxb+pjLhqnZbP3
	zSAjqoBqzCLcU1y5DidsNUm8zdxiE3ivohPf5ZyYgig5I9JiPGLG5ZQrkOBddDRG
	/hyxlnRugx3uYpQPHkiU89wkKbN7wDtFpGrfM+GCebncOikk69MWBfJcsP0ZQQYc
	n4avnZs94WpBmbcFuDKWfUg6IewQsTJlEMDFCeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ABCzYOa4qA380ZrVO+spaT33syeOvsZYzcJMEntUO3A=:atQ2aa06M8xMmqjDr/yuUNYnGFF4+Y+7D7fs0dUO95c=;
X-ME-Sender: <xms:l2MSaxyN__H9c24gd9t_ejQggQ3X4CBW2rT-OQMZHAuT7sPUlKdMMw>
    <xme:l2MSa4T9lGONtXSk3uz-izPx4zw1DRR-czd2UG2_680ytVSSyj_vwZbd65GBBKRDa
    oQvJXORQ7ckm6SvZChOZVbDvkFjQaP85mXXuw3qrjZ1tDnbVTUcYos>
X-ME-Received: <xmr:l2MSawWXzt3EGlaWxC-n1R2P5v18nzO_pu6D_hexkkNWdUx5IWF0tACttiLQjkPLJiJQoA>
X-ME-Proxy-Cause: dmFkZTGiquSivHrlkLe77Bt0wyu0vU2HIIyCDuJXn2PdGTKTdi3G/ucrQS7cTBdPHoq4Wb
    OPQNtNlMmmhXBYPizrcHbvIxijo8Hx8ewFULBdH/ErtsojB2YsH9L8gzbUgc8YwnvygZFx
    SCU7Mfn0kFKvrdXnLrKZ2sm3X1DL/U7Nr/UZK4grqWwG/H5xEnSyn8zMn7ik85tT8Bcex9
    kgGIQwurGcxOeXZi+2SDL/PTZXgcJjRHeAWFb+i2MrOLRT6rc1TDyEOMuY8H0rG+QMB6ar
    22sVaIkWaemFI/LYpXOOaYhwjzMYQNeTny/7z90TLFGV+U6Rv+JC4bpJixcjm5EzWHNIlN
    KY0/E1iiLkuP7+QxRJVnzGSm83s92P4MVBaEFF5v1yhQghhnOpGDHwag2CCoqdtVX+Dbm4
    KB3tZh5pJ+vFD6zWj+2esjyL9v8CmM2lkVjhsQzmFr4+acd3kgIvkMVyioZlDq3Jrpm8by
    NDd4w0w4vEgrDyEINM+NJehPX0ggcUJuWse3ffzNwtmwYOw+WnBVd93RSCxMPHy+wIuCoS
    jQiVk3LHfv/HfJuONy7muBz2OWmJDXigT+umygbFA2IyWrfQcSU6KyrRID/UGEAYNFqKt2
    x++UHhXXMh48q5fYCotB4IEhQnAN8VoncR+f0GsSJ9fWNPY9B67e1pCgeiNg
X-ME-Proxy: <xmx:l2MSaybZYHQK5Cn6ZtmxsXd_z7Pdfl3WxoJiO1sim8z6Gh44wIUE_g>
    <xmx:l2MSa-3OnWAd3kIVOMIq7yX2p5r-XQQ07jP71mzW5wTGxTgPRhOn8A>
    <xmx:l2MSa8hWLIJy7mmzuluezxnrvYyz_cxEdfLXcT1zxEINQ7tMHkmrAw>
    <xmx:l2MSa6a2IzvG1nToXAvMZuCWnie9qVU90W48syTxmkhiMpoNaUIURQ>
    <xmx:l2MSa33VzS-jbQauUguu7ODR67VxOUjZoNfblh9UbMge4bqiGWNVKt8s>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:54:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e3e1bbe7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:54:13 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:44 +0100
Subject: [PATCH v3 9/9] commit-graph: derive layer info from the passed-in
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-9-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

