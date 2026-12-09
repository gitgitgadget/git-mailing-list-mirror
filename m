Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817949;
	b=aFlO+p299Ss5OfOTVMT4CqDIHPg34ytOlqD0x5diN1adhsDonwvCjmrFPpwgSgyb0P7X
	 +HwGfMPn/zny+rSG9tM2x9rsHVrkAcndzMNyeWaa881TU6vnmGmN5ka8VT9i9blgLDaxT
	 nSxGFpQlXb0EwCTuj+WaksO01KnS6NbZi9ZZaRYTVb+MNsWhCrlUr2a1licrv8wxsqF7p
	 TtDCRrhyTu/6MVFLO7jM8HvjQp8iAVQeMcbgnJNq/XbRE2xn17gYOaS8L3tfuObMr8c39
	 BcQNuRs1ZTiELs3Ux4QzPF7CN8lXRQJpY7H+9Q/H49oPfVU/wZbHCNwS5RfFvxUHv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817949;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9ZmoVhXq/hjboTvPQMkmc2DeasEnRHCcnJWZkTSXFAg=;
	b=HcMYsJfAOkV3Ly+aUjKSLxzP2PmIYwZ+xjby28uyLVNFhoZOqPPtnqph/UdfFULvaxNW
	 j+MpSGA0LhdNQ9+boPtDo4ONGgt4fq5/exONInIEOgJ866geYeg0pbHSixQngIwy5+LDf
	 P9CbjK+vKAV3pJKc3Zhrt123Z98JK1XNSBd2gMpHzTxCl83R7JHSjNlLz9crNEfy68c/g
	 vDVym9BlVjLtOaol8bRTXRvhHqRxig1xX6Buhywj1ztVKtSPwAqBL7c+PXt8S8/fxciwc
	 k+9TKqopuavAiNcwEQ9nSTOmalYjFwAuD5gtrtcZSVn+yYcelEQ5Gyer9tIba0MDWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KwxdKwGQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S+I3roSJ;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0964B606A335
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0964B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=KwxdKwGQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S+I3roSJ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 605B31D00371
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:04:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 07:04:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817895;
	 x=1796904295; bh=9ZmoVhXq/hjboTvPQMkmc2DeasEnRHCcnJWZkTSXFAg=; b=
	KwxdKwGQvfPvL0/RTm8omB6SmEUMB2eDiTtQwd8tZoCryqdPGNoQNEt3h2f1soLw
	QYmGGjCkl0ppKXl/njfEgeNdvJNNmAF7BEjPq3dX3bR+RvpGBBOSWjzjdh64jEEk
	PIig5T7wuWofeTORI6cZ4xVoNVeVT+n4G7nsWo3gySQIp07yoArcgtd7vORFp6Cz
	hEq9W+1tdNEkPL8xg1LlB28rjQriyCuRqSBA3hC2KOFA/rf6R7l2vhxcnD7xqZEv
	DQvulPOLgusx9+YbN0YA3sYnRB6eIYpNWZSn0I9yaLTD5P4/xcIgdGNEl9RpU0Qu
	B9hFrZX7yCdDhW+EMzb1Zw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817895; x=
	1796904295; bh=9ZmoVhXq/hjboTvPQMkmc2DeasEnRHCcnJWZkTSXFAg=; b=S
	+I3roSJQ/8ItlVtRm1Lrb7YrMZ7/c5jiTiqAPOg08zEBUf/T49khDy+fhFrTv534
	D7QXAjr7vj2TEO387y55ZoZEppTAOEcvMgkKg2sKUSH0u/eFUOI4kaqPx6v5CkM0
	N/YUvzH2BlID3Fo01UeVQK/sJyvsEF80cSEzQmGVFtAG3Gy006D/lncFFA/avrS4
	xjQ26bFczKTUwMrRX2jujGaJlJm5CWUXjBzfSh+DlIF/PmnaDejYTBVAAnYv1i5r
	DtRqWUgHj+GmKe4Eo8+4cqBFeHXUC7ydM0fiiQfNWQ0ZQO0D42lfPsa103+m26/w
	r92ofWM6OePoNtLgFhCGg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817895; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BAO0gg2K4TGsVCQ+poIvk+QKIv4xGSrOqMd8+0jqJVV73ta
	0VA/h+W9yr3KJU464IAr4h0vcFcn2ElaNDFkS+FEIfr2B2Hepb+XLg7fIA0yJT+o
	XBTTkh3p/PzXhroGrGIBr6gh38LjS75JdJEDs/bR6iOCefzfGYzxQncetCEVHfjm
	BO9VQajMpSDdBkw+2yXWkAk9iMvX5gMICiubIJc+1W4wEqvhRCFtrHN503Wcq9w9
	CP69dSJGhB5jjajLut8wty/UW8TflbJCBjoqGklO9IRoZdsQIrGNYrRGOyf3aO3v
	j+rCSJkEG46sk6VL6YbIKAmoR2+qjsQ2hDNRbWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hLPR/nhf1ALraqSx68FrUmxcdYWuPWcPMsR1eW2kxZc=:U3CRleLjawBODJJtTKFtkSa73W6eLc2hqbAIVvaP6yU=;
X-ME-Sender: <xms:50MZa4MFUsovIofS5x8dqAKb3Bvc5CAH40eCB_f3mnvbhjxUAkJpDA>
    <xme:50MZa1_L0ufWN2jg0AbULAxa0ldSOEHbj42WYutdgpWL8kHEJTuFfRmBQK_0_79Ol
    EaAnQ5gFTP20hzEoytS76th1r4jalVHe9pPQdBMdRLys_AQnq9_1hA>
X-ME-Received: <xmr:50MZa0T_9WLGXs7nYy5Wnku6K9yAVRh7A-2z_oNAd7GgF681evpS2rz9rOPy_MhqpsPAwg>
X-ME-Proxy-Cause: dmFkZTGwnw5Bfbqpn0ElwGi+hadJKaiUxOCg+0zNEFNxs2WJrphVFzYzFqgvLJ47ys/ADh
    KL0QYROFV2gSzfA0W5uBKvKfoLloyQPagkityBRok+1bRFQFHx9sr73NlnUCA7JNeFPxdr
    JK8kHc4e06wsVTt2Bpk2yUT+Rx9csCApBnh6aZV52WEW2cNbUwerZXcwgRNKeLzXIP+GX4
    Xny5lJDt24U4PKSFQIE9pVxSF9NJt81w24hgwKAak5e/rU6ZE2NPEwSGRLsdZIpzpQ+nOz
    qWU4WIqw76/YNYB6LofC2iMB7wsGhfRc9Dx90i8HbchDqxSLC33IhhvBWRBpZlPl3kGlt7
    2WaiRXUCJ0vUoxIxiKKJ3hfJ3RGLThJ9m1Sfh6xi79x+qNmnrlTg7NYFWrTy1FlVfM86Z4
    Y3s2XnUVWVS1fxY4c/HsJ7QSALAeM/u8TJbwCC/7IAILJsO3iOxP3NYXQSUDjO2/R1g648
    L45FnoD1GSbMwnxUklqZxV6PbP4t+sxBxfYyWMyBkfEsVZICtNND6rH3LBalNzPJelToVb
    zDErNYnPJKep+reo4j/IMtYdq/SW1qEeftAgrQzE5sxDqQTXB+Vq8i2M7epEQpDH1aEGXa
    SFhoRUGLxb2FR43vIdY6iYkvtND6iO4+odACSrpRc0B0dmVb0XteYGy6cK0A
X-ME-Proxy: <xmx:50MZa_nV5EnYktS68w-10NfexOzOth480-QVWXkoR9FbyJTnmEtpmQ>
    <xmx:50MZa8QGeusHS4_kbBSy2LCZmwPBgg3jZudpvf3SWlmwChvXM9WgwA>
    <xmx:50MZa1NHT2g757yMa5lydHeQRLQ5EYrVTOxBpbEgB83DaV7TlbSkdw>
    <xmx:50MZa9UDReZ9sr7H57jpocJwfkiQxaJF7iBhkV64tsZEo2cwc-4k1w>
    <xmx:50MZa3xikzvqdtTX7G0r0a75KqMhPf3HN-BGD-7Xx47k0C9bZJKNhRVM>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:04:54 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b5266db0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:53 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:22 +0100
Subject: [PATCH v4 4/9] commit-graph: simplify linking commit graph chains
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-4-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

When we load a commit graph chain we verify for every layer that the
hash of the base commit graph matches what the current tip has in its
base graphs chunk. To do so we pass both the chain itself as well as the
array of object IDs that we have read from the commit-graph chain file
to `add_graph_to_chain()`.

But the array of object IDs is redundant information: starting with the
preceding commit we already verify that the hash of the layer matches
the hash in the chain file. And consequently, we can derive the hashes
by walking the chain of base layers.

Refactor the function to only take the new tip and base layers as input
and derive all the other information ad-hoc and make the function
public. This prepares for a subsequent commit, where we are about to
move the logic that creates commit graph chains into the object database
backend.

While at it, align on error semantics so that we return 0 on success, or
a negative error code otherwise.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 50 ++++++++++++++++++++++++++------------------------
 commit-graph.h |  8 ++++++++
 2 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 0c75939910d..9e5656992eb 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -575,44 +575,48 @@ static void validate_mixed_bloom_settings(struct commit_graph *g)
 	}
 }
 
-static int add_graph_to_chain(struct commit_graph *g,
-			      struct commit_graph *chain,
-			      struct object_id *oids,
-			      int n)
+int commit_graph_link_base(struct commit_graph *g,
+			   struct commit_graph *base)
 {
+	struct commit_graph *layer;
+	size_t n = 0;
+
+	for (layer = base; layer; layer = layer->base_graph)
+		n++;
+
 	if (n && !g->chunk_base_graphs) {
 		warning(_("commit-graph has no base graphs chunk"));
-		return 0;
+		return -1;
 	}
 
 	if (g->chunk_base_graphs_size / g->hash_algo->rawsz < n) {
 		warning(_("commit-graph base graphs chunk is too small"));
-		return 0;
+		return -1;
 	}
 
-	while (n) {
+	for (layer = base; layer; layer = layer->base_graph) {
 		n--;
-
-		if (!hasheq(oids[n].hash, g->chunk_base_graphs + st_mult(g->hash_algo->rawsz, n),
+		if (!hasheq(layer->oid.hash,
+			    g->chunk_base_graphs + st_mult(g->hash_algo->rawsz, n),
 			    g->hash_algo)) {
 			warning(_("commit-graph chain does not match"));
-			return 0;
+			return -1;
 		}
 	}
 
-	if (chain) {
-		if (unsigned_add_overflows(chain->num_commits,
-					   chain->num_commits_in_base)) {
+	if (base) {
+		if (unsigned_add_overflows(base->num_commits,
+					   base->num_commits_in_base)) {
 			warning(_("commit count in base graph too high: %"PRIuMAX),
-				(uintmax_t)chain->num_commits_in_base);
-			return 0;
+				(uintmax_t)base->num_commits_in_base);
+			return -1;
 		}
-		g->num_commits_in_base = chain->num_commits + chain->num_commits_in_base;
+		g->num_commits_in_base = base->num_commits + base->num_commits_in_base;
 	}
 
-	g->base_graph = chain;
+	g->base_graph = base;
 
-	return 1;
+	return 0;
 }
 
 int open_commit_graph_chain(const char *chain_file,
@@ -646,20 +650,19 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 {
 	struct commit_graph *graph_chain = NULL;
 	struct strbuf line = STRBUF_INIT;
-	struct object_id *oids;
 	int i = 0, valid = 1, count;
 	FILE *fp = xfdopen(fd, "r");
 
 	count = st->st_size / (odb->repo->hash_algo->hexsz + 1);
-	CALLOC_ARRAY(oids, count);
 
 	for (i = 0; i < count; i++) {
 		struct odb_source_files *files;
+		struct object_id oid;
 
 		if (strbuf_getline_lf(&line, fp) == EOF)
 			break;
 
-		if (get_oid_hex_algop(line.buf, &oids[i], odb->repo->hash_algo)) {
+		if (get_oid_hex_algop(line.buf, &oid, odb->repo->hash_algo)) {
 			warning(_("invalid commit-graph chain: line '%s' not a hash"),
 				line.buf);
 			valid = 0;
@@ -680,9 +683,9 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 				 * Verify that the loaded commit graph's
 				 * trailer matches the chain file.
 				 */
-				if (!oideq(&g->oid, &oids[i])) {
+				if (!oideq(&g->oid, &oid)) {
 					warning(_("commit-graph chain does not match"));
-				} else if (add_graph_to_chain(g, graph_chain, oids, i)) {
+				} else if (!commit_graph_link_base(g, graph_chain)) {
 					graph_chain = g;
 					valid = 1;
 				}
@@ -702,7 +705,6 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 	validate_mixed_generation_chain(graph_chain);
 	validate_mixed_bloom_settings(graph_chain);
 
-	free(oids);
 	fclose(fp);
 	strbuf_release(&line);
 
diff --git a/commit-graph.h b/commit-graph.h
index 2156499a688..f0e7cc93461 100644
--- a/commit-graph.h
+++ b/commit-graph.h
@@ -128,6 +128,14 @@ struct commit_graph *load_commit_graph_one_fd_st(struct repository *repo,
 struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 						   int fd, struct stat *st,
 						   int *incomplete_chain);
+
+/*
+ * Link the commit graph layer `g` on top of the chain `base`. `base` may be
+ * NULL if `g` is the root of a new chain. Returns 0 on success, a negative
+ * error code otherwise.
+ */
+int commit_graph_link_base(struct commit_graph *g,
+			   struct commit_graph *base);
 struct commit_graph *read_commit_graph_one(struct repository *repo,
 					   const char *dir);
 

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

