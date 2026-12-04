Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367242;
	b=4eIqQFP7b/WEexKWHG72qs53ry3G57Csyf4dX0o83IDc9xQ/RW06mQFeEhd+8NeVWa0G
	 yqAAhu6eOcBbeO7EOpCRz4tYBDfL8ImPuKfckCoNrTYSibTRsC/RBF4rooTLe/OoYdlZF
	 trIUvG0FIzWNygr/TQ9Ylo284dp7dPXpa78qXdK1r2Cl7xo5E61k8sTD8otRax1a/gQ3f
	 h09WzjbIJPJyHJriwkweAD8a8PkxDUEQjSDRY+O7h9lbWRUvZl74ldNrjBPWxrUlby7xj
	 U3c0sUGvkmOoFS6otQ0pSP4FyDS6Ddg/Z+JsG358+BNrvYOccPoKcbTjMf/43Yu32yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367242;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=wo0pk8kTrDSQoDcOFCyHV6AIEUFrQdvhMnrwkGtbsQY=;
	b=b7hCc8SR9hEmjWLuBvlJXF4sIIoR+CywRnaPDhGAGCgc9Dm55GJZzJzDRGJ2lWSs5TiA
	 fCn+4NzNYlqX/8PxBeW3f76FQKtLP33Sz3dMvPsJLb9Ev5zkaW0NzUQvstUvAN+m8j/ku
	 OHbXqzuWY/MrzgNeqk/vqSib5+0dujNFBpaq7hqbigE3WqvNDV1Tau8z/bj5EeK3lYyhV
	 qrs5fFGY9CLnH+3Kgsy7OGYTc24BkZ/YrfCaeG7a9Af4D9r0yIIIyhTBMmC0Yl16MBO5H
	 0MZc2mCY4DdFG8/gbGJ/mBhol0l6JU1S+JbqG9AewEde9l+kB3cqCjS9scc32Iw+xNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=MaVtrmXB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LQp+k58i;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A17F606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A17F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=MaVtrmXB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LQp+k58i
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 0212E1D00188
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 01:54:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367240;
	 x=1796453640; bh=wo0pk8kTrDSQoDcOFCyHV6AIEUFrQdvhMnrwkGtbsQY=; b=
	MaVtrmXBV4c/vPV+Df2WGRF/oiOV846WhAVs3f22oMK7fY+N9CnDas11a5xdfCWj
	a5ZetfYLIHUsDWf3FcHLH3J1p4kurLkEvKzCgMIV26fYV7qfa2bZK/C6t/diRvSD
	Zaaq2BrUKURNzEaP+OH5NHfKjcwk8d7fb5oriDGnTlZvrsXd2cVgzdqPtNefQEdA
	l0m6ZbPz1ECx9GXXOFa6F2e7XUWim9cSwpoSKEyY55HrNezRgadiUTjvJ+Eo4AuP
	ZGdf/7RzIW0iIVU3VXG+ItP/XSv7FT31h9XZ4cgcARvSY1stgBUcqCCSL6W/2QDO
	WYOQWDRU549CWZyr9dPP9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367240; x=
	1796453640; bh=wo0pk8kTrDSQoDcOFCyHV6AIEUFrQdvhMnrwkGtbsQY=; b=L
	Qp+k58i2UUH5669YvTpcD1eNOKvOoSKAW7n6Ff6gv0ndzSGzUQyXkNbyKk8qqNUG
	HJ6jJbMt2K8oRGr0vS2zQnxVJYrksuLPROpB7r7v7Iyklt6joVc4aKSoFUX0TfcC
	2iTlXLPYnqXurbtwxQ4BvdAtZUn0uPnXO7g8J+/gGJ5van04Y23ZDLtRDkmvVez3
	2He9dOw9ETrFnZSchTY9Dy/r/z3L3IdZb7IsLNuRnFkeBx0yV8ZjWlbi8NlbIScJ
	s6EOfZdSb/vaVA8rWTTxZxsRrhdCOLBxYbGtYIMj/E43f6fS6gCYeK1C9PjAyx5m
	BZ3fSw0sT3qkpS2t+rbpw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367240; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cesCZe+ClSI56n9WCorgA5ry6NpsxJLeKbMx2TQftFzrgRi
	6jqKqDvLAg/4vA9aWDnrFcS8KuOOAn0MBCfPmNxL5zuXxkgzljFKeIl8Coi6+8tE
	1J7KPbmmpLwcTKLm2VPwm16DL21mRQPkV78q8DAtzjT3xZpJPGfZGAGGYZz69WxP
	rncIy1xEBXvXQeevaJuNSAirmqtoAdBKc1tj5Liu5XXSGOBCwgPIlv3ORPa2Jnwy
	Zmezj73sDe33T/1yifrxlXkWPzSkNJIe6hC99sh/0V9D1diceQFOUnsrhGW9jXno
	eF8bhXUoH3RZEcrrceCsUY734Q/rQA57U5KSYzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:X8DKihUH2yIuRlPAe/i4Ec0SLy3ALAzyb0TaYMnxfAU=:TvVV3QrSYX+D617N4nkG+U/coGwHWuQKYXTLMC/2arY=;
X-ME-Sender: <xms:iGMSa64H4qSNTJW9Rlhuf_Tvhv-iRo4I5tH_Oz3_ID0KOt_pu7b8sA>
    <xme:iGMSa-emda2rhosgi0yMmhsInFQeSPFaARedBQtcfG8wFe4a4RnB7mqINYOAJtPyU
    vyb9k-s2jQhM3xHQqB9Af8HRHN_N3XRAuWKfVPO6k00Rfv5-oWuu9Wm>
X-ME-Received: <xmr:iGMSa2CoH5fO_X_kNUFgTx6CQpI-HWuqhbLPXQAdig8ZVkbuIKaM1PA5oRaa0Lrc8HS87A>
X-ME-Proxy-Cause: dmFkZTFvr01eycwI6LWlUeGtmf32fPhO3wLEQ2xNN1hsduRcpFtmDFpO1qwsC0uv6hizU4
    hBvgT9kL3rNZXay8ilGUhkqF9JYMVgkT7wsrApJqE0KYRbz+OA5zuS+arGh34YyZ/igl3m
    +SpykLj5H1jgB/Ms17PON0gBJQFm0Koww99WzElMUYwg2ljQTbGcK8RtmuCIAUg+Prm5bn
    Yd4VecqJN4Oup+Vh7mxur7s4n3BUroH9dt6FQhpmn+mHQiBiewM2pp9jPDtaIz16Anmk4g
    IRpQMY7OgpS+c72dCbcZvCdl85eq52L0OuIn5l7njXcgc03BkCoL6Uct4kPeO08JaBqCSr
    0TKKnN8bI6QqRIux0uV5p0mtRQDdOk9ep2tTeB/rD17wD7v2PpeQUn6G23u4lzW8Vdff6y
    wH8ACtJpzlKApPzqmTuKzBraSwyjWkBrZl2C69X2eabmNMGqWNRRM7p0AW+qfwKbRz3i7I
    UCrNzIfDpZPdAg/7jWXRr4ZIPiy3AvJ0vFzkShlAstqplfrjKOVozXOZ96vTcPmxXQSV/m
    SIrQaCQh5dlevVr7YwyYFnJe0mRsbchuXQqhQrZyAP47lBhAyMsOHxbd9cwMAgqvcBHCvR
    mAPRkL4b6ob2W10WLq0tlExEJNUlnzewqtqq+x/yd3cjdUlhfyIl9GNH7hcg
X-ME-Proxy: <xmx:iGMSa58mgu_MzhBQGopeJqo-hFOX9ThP1Pg1jnz1dMy6eLuTqkK70w>
    <xmx:iGMSa5KZR7SN2FG429oHZya8CSvKhGEUpj35Hml9AcscrCbh02ij8Q>
    <xmx:iGMSa6ii-MxI2Tq9jf70nWv1u65yKYIIM6-ocGfrswNs7V7rRsqXjg>
    <xmx:iGMSax4YDWZioT5RUTBaDWBBF4GUMmWHHSSstKi-rA-e2nr4ryunWw>
    <xmx:iGMSayoOEap1PgHiZpuyT69jfd_mGdixtUdbqW-q35ZfEuRSRMSdbiiu>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:53:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3fda1b2c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:53:59 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:39 +0100
Subject: [PATCH v3 4/9] commit-graph: simplify linking commit graph chains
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-4-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

