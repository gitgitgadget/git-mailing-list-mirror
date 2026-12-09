Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817915;
	b=N2aH0uBCQdhm7yMR4ORXtlhTdHvUTwPuySoGB/tnySCBgRPgd2j6kP7nmWaXGoRLbq/W
	 wF7jd6sMHOrAtBQihjmA9H+LbZHQa8IdU10kjFMTLNNIINdXaE0Ggt/xrRExAX1BbpdNO
	 jYK7tZmcF7VSK2SEqOnpNBs8No7eqecjRW/yP50SM9qtBY6c7o6pDOGxs1WH2t6jCKcWp
	 QQuK7aMb52mVY3zX10CvSfg9nEGSMDcsSGcbieV2njRRFC7/l5ivAwoGDAvs+S+BDI0mF
	 0XnDGYUWb743skY5tUhU7Kn4K+SyrBsg5Wgktg/MELo7+Omb5EBtqdpd+ioLqlFYZGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817915;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=VZGtG+44caVVHdGbqfYwdnZTG3wgf+JdyEsBJTs7vAU=;
	b=ctwKpvLUfppl6hQUs6/HQMYVAGk7hBy63M7egXv8vGBMlymW/jEnSMO0LJezj4Ts9Vad
	 kXTfGW/cl/uXRYDeak78M5Xo/NziehWBcDIGpA1aO6qmp33EP4QbvO0uXAwHl0d3/49SM
	 cF1/3LsplchxQ2McrSFGSJ2LPoo8nHJEGtX7CrXyW5IZ/VvQbHqKmvKU1CPgnvsfN2MQq
	 gWxgqI05BucF8cnspTs/kYc0hfNYh0IenHLf81lRz2pDgt/6qwmcemjM0iwzf65mntLHx
	 yWPmQCJmqAetPzggFgcyzrk73xIh4HX5TyDFdGd0eT9Mng7AV8x55w8kv+LikufIJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NYkrFYnI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=y8HmMbRr;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C769606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C769606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NYkrFYnI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=y8HmMbRr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 750177A02ED
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:05:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 07:05:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817914;
	 x=1796904314; bh=VZGtG+44caVVHdGbqfYwdnZTG3wgf+JdyEsBJTs7vAU=; b=
	NYkrFYnIhe5IwCieXQfrzlGLmcgk3rqLcmRo9YpDGlC8KxtIZ1PsxiTnYkgHWydg
	uPX6bGCn9IZr/JGCM8F4bGM9LT6M/uzPf54HoS7OsE/Kjix3PbwZ9BIYXHTPO3Ki
	oCC6RHf490PcFIcb0pSfblsvxwa94hbz9MSB7wFQk1R2/2lsbAs8L/W1GVJK4BHu
	CkggFuAIOnw4Dmux+TXf8YwEPSKhrnNdePyNb1vOCq1xD5YiXLcMsSklrgofpvkx
	VwQvWVIiCoq/24GDdIc6Lmwo6co+yUMxOOf1xvo9amYX3uQPTFcwxX8F80ZtuGVL
	dWimeIwxa/fiBmXmD10UoQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817914; x=
	1796904314; bh=VZGtG+44caVVHdGbqfYwdnZTG3wgf+JdyEsBJTs7vAU=; b=y
	8HmMbRr+lB/izdcfUg0LS47rbP/bJDrPi1bfi4oiVRt5nOn1ZUez9NYK65ZN9QIO
	MwA3/pA0BJ81n+2gh8NdOPVtatH++Ig6YL+FEcYnOy1cJWaoe3yjfU6qYIxhgJmB
	tACpO7EWQmEhEdGHzUMdmzoQL3ivuIgvJUS0+/YQ23hdgxzCGsRdNifCSeFDEPf6
	u2tdJICbbkMRIgrqKTbvfPrC8rs6mPo3sbejY7tYKCvedv99CObWPbjxy9cdDobG
	RKrGuhW0dxfWIYsF2S+50uOWcHQMaAOUM6iDFeLWu25l8ClpMc7LheLUTx2aEiSP
	T7cnHKjUEtxHX2bD3rteg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817914; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QGxaBRFMdlgXJWEIxWGJ/braQH6HBYjvMpqkI0OedmdOcl4
	IpbMcP209qZCTtOM1mOCKdnAOMIMl4E/2KCI2YnUMiYtXAz+aLEtQVS+0akgzzbG
	KgPJSkaE8/yuQ6UvJslzWE6EXAQbXIhH3AL3NkAGVmWaldXWSE1epiil5xNPk1l0
	HWbekM/sVmsV2RLNMeCtYSIo8SvMptkRqDdmQyFAz/M6dWZSNfFUxpRwWb1Mzfpw
	wh95jbJbbklhyotrJgmFsKDmdoktwkbXFYd5iGvI0VKOfYa9XSk7mEYfOnduT1wI
	5Z6g+BryFlzcfvexuhY+CLPRTsCgPwVg8rcb+Zw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:G6WqDo5CzdE2iPDIyoWIID+8sH2f0OXifSZfi7t3oxY=:rDUKe/OUeOOXSyrjbSddfLioIZ1MDm86TVHFcCW82fE=;
X-ME-Sender: <xms:-kMZa8g5ic29M0SdQKlxIHNMhJSryTGbJeAxbDOO0nHtGSK_YTB4sA>
    <xme:-kMZa8AK5uQ8ICrAVmtttQaxWUWhg9RnM9FnS-k0bDija7frZ2qxZrsuqaaieXxB-
    QtkqT0e2Gi7oF0OAw5LH6D86Bg0RSyipS7UUGBkkv-K0nhxQcFa>
X-ME-Received: <xmr:-kMZa5EhhfrJ4wwISZ6vfvqWtf1kiJpqtLMbpdF6EQIt-cWIXh2PYEWz48LB_ocPmXj2Cg>
X-ME-Proxy-Cause: dmFkZTFNh/tCZTVkOstk15VksY5nErUxIFZ/XTOi7UYFn9Gzm3FrclmuYZAhASYwHhSJpD
    nM38gGbWT1IU4CrOeuQYRKe0yf/beIu5yyqL8rlKfNG8j7NUiZ4B2/NKeN+RfQ4Gp+tTja
    vh/IihYK96b+0o0DPxvo/I3GhJ/GhyNzmd4mnLLPuEdWBXTEqcsrXs+QooZIjJmuA/sC7P
    LoUQKp55L2MBpafTKz+sIAe5LMvcMi9TSk/0RrAiNFM6x8AGBX4T/P941aaxPBZD8wSQx/
    ZVJPbhF73H9tLTfBPZvCezurE5j4QoT0zBdOXMXbq//I+0/sORIPKe0OQ2TMVRji+gK8KX
    pj07xHdxFdw3o00CM/zD4B35f/xbbJLS0tEUUtMJY7blCZ9yBu+PPW0cxMnP/nyAyuM3cs
    P8N16I3Qn6OFYnk+0RBTRpZ522Ys8Dahjy/VEyEzA5dOk2LRXWDjdui4oYMD7di/HBTaAY
    8hSyPUgljvl+ph00hl76FQdDguCNE+AFjuP1zfw9DV9hzvAr+vdNQBZp3IA1cA2pXJzEOJ
    T/RM1T6FSyLROgMM1mfMGTjHzreHI+QPE/lItUeFnjCeTmmiAeL8YZG+5rGG87AKkM2mKR
    i7loVuRUADXWj/izuFMj/EkTDELTf73HgLsLSCM0ARE12U0Lc7sOacUZHekw
X-ME-Proxy: <xmx:-kMZa8Keo8_2hCb8zXw1h57Ko19y82o7l1k0Bug9EFL1N9znfhNpsA>
    <xmx:-kMZa1kaZq2Ss7yv_WrHZ_vHoQPSMyZNSnp8cI-kDJ87E_nDLKPHwg>
    <xmx:-kMZa8R7x1Z94hpscJPCTSuIHhGE8BekLSPiMTazQSVdFx64GoSZ3w>
    <xmx:-kMZa_LdvMSzKZ64uped0TNu3LXgG8yeluUjAMQP0tfP9UH30WT5ig>
    <xmx:-kMZawmHGiTfPjJaXBcGLzM5KrCNSbq6vtxJ1fRLRHhR5vYOV6anUfZZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:05:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2473f1e8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:05:12 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:25 +0100
Subject: [PATCH v4 7/9] commit-graph: decide mergeable and chainable layers
 by depth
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-7-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

When writing a split commit graph, `split_graph_merge_strategy()`
decides which layers of the existing chain get merged into the new
layer and which layer the new one builds upon. This is decided on two
simple rules:

  - A layer may be merged into the new layer only if it is local,
    that is, it lives in the object directory we are writing to.

  - A layer may be kept as a base of the new layer if it is a split
    commit-graph layer, whether it is local or comes from an
    alternate. A non-split commit-graph may also be kept, but only if
    it is local, because we have to convert it into a split layer
    first.

These checks require us to know about where exactly these commit graphs
are stored on disk as we compare directories of the respective files
with one another to figure out whether or not a layer is local. So as a
consequence, this policy becomes backend-specific once the backend
controls where exactly commit graphs are stored.

Refactor the code so that we instead tell the merge strategy how many of
the topmost layers are mergeable and chainable, respectively, which will
let the backends decide on that property.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 62 ++++++++++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 50 insertions(+), 12 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 8ba7aadce0c..1ef7c7805ef 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1157,6 +1157,15 @@ struct write_commit_graph_context {
 	uint64_t progress_cnt;
 
 	char *base_graph_name;
+
+	/*
+	 * Number of topmost layers of the existing chain that may be merged
+	 * into the new layer, and that the new layer may be built on top of,
+	 * respectively.
+	 */
+	size_t mergeable_layers;
+	size_t chainable_layers;
+
 	int num_commit_graphs_before;
 	int num_commit_graphs_after;
 	char **commit_graph_filenames_before;
@@ -2289,6 +2298,7 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 	enum commit_graph_split_flags flags = ctx->opts->split_flags;
 	int max_commits = ctx->opts->max_commits;
 	int size_mult = 2;
+	size_t depth = 0;
 	uint32_t i;
 
 	if (ctx->opts->size_multiple)
@@ -2305,7 +2315,7 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 	    flags != COMMIT_GRAPH_SPLIT_REPLACE) {
 		while (g && (g->num_commits <= st_mult(size_mult, num_commits) ||
 			    (max_commits && num_commits > max_commits))) {
-			if (strcmp(g->dir, ctx->dir))
+			if (depth >= ctx->mergeable_layers)
 				break;
 
 			if (unsigned_add_overflows(num_commits, g->num_commits))
@@ -2315,6 +2325,7 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 				    (uintmax_t)g->num_commits);
 			num_commits += g->num_commits;
 			g = g->base_graph;
+			depth++;
 
 			ctx->num_commit_graphs_after--;
 		}
@@ -2326,16 +2337,13 @@ static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,
 		BUG("split_graph_merge_strategy: num_commit_graphs_after "
 		    "should be 1 with --split=replace");
 
-	if (ctx->num_commit_graphs_after == 2) {
-		char *old_graph_name = get_commit_graph_filename(g->dir);
-
-		if (!strcmp(g->filename, old_graph_name) &&
-		    strcmp(g->dir, ctx->dir)) {
-			ctx->num_commit_graphs_after = 1;
-			ctx->new_base_graph = NULL;
-		}
-
-		free(old_graph_name);
+	/*
+	 * If we cannot add the new base to our chain we instead merge it and
+	 * all of its base layers.
+	 */
+	if (ctx->new_base_graph && depth >= ctx->chainable_layers) {
+		ctx->num_commit_graphs_after = 1;
+		ctx->new_base_graph = NULL;
 	}
 
 	CALLOC_ARRAY(ctx->commit_graph_filenames_after, ctx->num_commit_graphs_after);
@@ -2622,8 +2630,38 @@ int commit_graph_write(struct repository *r,
 	bloom_settings.hash_version = bloom_settings.hash_version == 2 ? 2 : 1;
 
 	if (ctx.opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
-		for (struct commit_graph *chain = g; chain; chain = chain->base_graph)
+		bool mergeable = true, chainable = true;
+
+		for (struct commit_graph *layer = g; layer; layer = layer->base_graph) {
+			char *path = get_commit_graph_filename(layer->dir);
+			bool is_split = !!strcmp(layer->filename, path);
+			bool is_local = !strcmp(layer->dir, ctx.dir);
+
+			free(path);
+
+			/*
+			 * We only consider layers mergeable that belong to our
+			 * own object directory because we don't want to delete
+			 * them from an alternate.
+			 */
+			if (!is_local)
+				mergeable = false;
+
+			/*
+			 * All layers are chainable, except a non-split commit
+			 * graph part of an alternate because we would have to
+			 * convert that layer into a split commit graph layer.
+			 * And again, we don't want to touch an alternate.
+			 */
+			if (!is_local && !is_split)
+				chainable = false;
+
+			if (mergeable)
+				ctx.mergeable_layers++;
+			if (chainable)
+				ctx.chainable_layers++;
 			ctx.num_commit_graphs_before++;
+		}
 
 		if (ctx.num_commit_graphs_before) {
 			ALLOC_ARRAY(ctx.commit_graph_filenames_before, ctx.num_commit_graphs_before);

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

