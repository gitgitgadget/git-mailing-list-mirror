Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367250;
	b=Mtd7ERm5vTqtIlBsFbaHYo0cFEKZ0xHLWSs5scX0tFWsbZJJpWtMGvJeUHjfezn5QlBT
	 aMGQIhk4o3d0SP94nv2UiPe2EkBVCYNWia/0QAs9eYbrC4EqiWLGPq5SH2ntDO0drA54X
	 zGvr0y2s4jNuAazH68ByqE3vwg+nGzuMiJLj2W2BNbIp4TpIe2VFBB+BGlNbOnKymDR/P
	 qBMVQd6q31puQajMOmR2qBchTAijfI8s3rmjx0fqQkD0qD8A9CYqQiFEi9sFiWun1ASly
	 hnjQvVMv+9rxSPTkPB4Q9eZyTxT/6J4ie9CJjWdlqNeYQGjt1GLL6ZwzEDYmqrzbSGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OBEfAWssjOgPPVMvGyXMxydu9dUafULv9pA4uf4tYLw=;
	b=FOf5nRr07yeuJ5yyUbE9WUhZGy9IJdxf6A75TIt/+/k8OY7pifO0YjD3D/C0dweI3tgp
	 fqHiQuXSAHEA62iaz2rpO9vPbAI9lPD+Bh4jQBz0l8ophhiu3FktXMd8/lCBCu3gXgwMt
	 Pd559F1bM5UidtI0Ne0lUUQ3qn8OfkJP43fB2Qc+PVK2VQk90dkUwnSdEU9q+14iBEt0w
	 dGVdHQSrSbrkrnxwaerk5VCcouxVRfux1hkwFAHgWHRyOV3hcmoaXIh8cn7A7H2R9k1NH
	 0iSUoe8sx7GorFg2fJDKlTnsxaSvJep3k+VhWIQQPJ2ZnWHmtTOc12sJKBYMziNITKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=iPwVTwC0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="GIntAe/m";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D489606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D489606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=iPwVTwC0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GIntAe/m
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A1C437A0187
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:09 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 01:54:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367249;
	 x=1796453649; bh=OBEfAWssjOgPPVMvGyXMxydu9dUafULv9pA4uf4tYLw=; b=
	iPwVTwC0S0/6O0AquCkb+uTvEwSAaAWxtFppK78qdN9wBHXz65oQdPvun0shjunA
	i+JXR/nk7HF09Dvj7BwYFsEYJcqTT5wXPkfw3OM/QgSFnAFNhCt7kvoNmOpeij4f
	JUD3DwhBk4W2Ahna3ajTywRueh5898yGNV192ExYZTQMAiU/3Ap4NAIqCTNGxSzS
	Qh3arrcHAgGQPem5WNLrrlSCfmxVbHB4EBOFgU906vr1OKechXqy9WGutKw2v3ms
	eK24BdWfjOT5CdsGQVEJxY7+S+f7KXOBRqmqqA5acn76hJTl+3z7Nq03vp+6JaJG
	oHSVIOsbZf2Rf7uAplvl+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367249; x=
	1796453649; bh=OBEfAWssjOgPPVMvGyXMxydu9dUafULv9pA4uf4tYLw=; b=G
	IntAe/mCUJgBXwv8o0ZPG38GgOEStFBsp0c1vGSCGvLeXHQ/VH8gmwaCpuCUnXNT
	qgoeBURi99I7sFdzZyw1eA/ciVXZL8B+KG45APo3GFS8nfNPXnBJd34miAltVYKl
	D2vuFt1Ipy4aiMAOZJM1J+fvVf5N1suladY0OhczQt7ahrYE+43ro+beD8iw5oKs
	Kn4vU3abmsX/0FDopiFlh6+FVJKwwY5jbSc/OFcq/RmrfJeBaNprPKH/ZYMJai3d
	E6XSb82pmJPAQgaDE236BbOUUbxccHpK+LmT63GQpCqHKIAK0WXtzrBF0IKXXVu9
	0rSSSohC4TdtEckzXw9MQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367249; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:zqWvid1DBmex+s42gwxd0HvgMrUdE7UeKc/dgm9qhITzcRz
	ojA2uSRaj2euBaqR8LSYdMYwqXU9aKurBL/jAp3uw7cKRmubwbHvHS1SFKsatqga
	DTY38GOEttHbL4Kes5Ff4+xM9b7BomfIugGCkrJz7yuHkII2Q+CjPyEYvgkrZzr8
	Xzr38NlqUyAZkVqvsE0swBREq/34/i0LqifNrpo/Wj80HdOjHU193Ag+9hH/5TiT
	HKcjjWWdj0ulyX/zRpT29iEEjiOI6wV1JZq8gtDVHkqeS0HMBIqPIZfAgTT3iBHW
	t+5DVHf9AUqnhHXTZapl7DtTK7+Ds52FrfK3bow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ERee9Ecp9F0yk2xrFqizdlcmv03q6jDnc7x3YVz7A+k=:V1DgdJnWAxUDi1bwUUjKWLCJP6CjzNnJC5qWpRev71M=;
X-ME-Sender: <xms:kWMSay2HSM9PpMsxk_T_hXOZiTO9T506eRjgrDSj9t6LagPtJuxxRg>
    <xme:kWMSa8G8_nEyAuxea5rvtpRn_OREBXjc-iFcT2w7uaJ1BXP5ggYYcGp6lq0khqG-w
    EGNQ3BgcywS8O0LWgfXJK55beDPhKxN7x3_F2niSeriB1EbAvIbxas>
X-ME-Received: <xmr:kWMSa_7R4TQ7a4tXtczkYPt1G69imxKN5tm1aec1iMuPJdLtd1UeBWUipexvhEEmGOP0nA>
X-ME-Proxy-Cause: dmFkZTGiquSivHrlkLe77Bt0wyu0vU2HIIyCDuJXn2PdGTKTdi3G/ucrQS7cTBdPHoq4Wb
    OPQNtNlMmmhXBYPizrcHbvIxijo8Hx8ewFULBdH/ErtsojB2YsH9L8gzbUgc8YwnvygZFx
    SCU7Mfn0kFKvrdXnLrKZ2sm3X1DL/U7Nr/UZK4grqWwG/H5xEnSyn8zMn7ik85tT8Bcex9
    kgGIQwurGcxOeXZi+2SDL/PTZXgcJjRHeAWFb+i2MrOLRT6rc1TDyEOMuY8H0rG+QMB6ar
    22sVaIkWaemFI/LYpXOOaYhwjzMYQNeTny/7z90TLFGV+U6Rv+JC4bpJixcjm5EzWHNIY5
    Dh3M7aaUmzhmF0iCf7lJClW+D4aC3Mqb/MUT4J/c+4SyybFnwKLBNoJCN8ZQToPXgvzkpK
    F4L6z8kyJQ3vXR7Pu/H5z/qOF6lyev7x86kV5H70C+LmNL6baBK2bjQRBLi3Qdb9CzStDX
    9L98uXU9NqeFWcx/dx7pseL5rHWu7tectXbWAhtYN/PI0796CUo/mIdpy7W+UGhGOvOwov
    9Q+7JsQRdk6zghtsylvTUMxihDZF2ZFb2SnkWZ+RdQXN6pFvXdvqIMWNRxcrLp5rAC6Zyf
    u/zRti6FDGQ7cQ56B8VMCKKNThS7dRPJoDgaQga/NRiy4lWtnZTQKJ1xP85Q
X-ME-Proxy: <xmx:kWMSayurGBq0ZPhtQ04ixIZc6-WkrBGW3OmlZBH2VNiVhPmydhOGzQ>
    <xmx:kWMSaw65LgkONLtFgAVdK8h04_cNoMj_rONdczvGoxp5XxAVoHLRBQ>
    <xmx:kWMSa9Wspe5dfk9qcRL54DP_40UlemHwFbm-QvdkQlAQT7e-YgdpSw>
    <xmx:kWMSay8IGQiFEhFsGf4uoyR1UGc4CfR7DvgZ1kffnYf04t3zIoAWYw>
    <xmx:kWMSa7YhgoDk0bhk0DdEJGsES5SnexmThdVnFmAJ_tldsIUEWOaWslY1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:54:08 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d71086af (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:54:07 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:42 +0100
Subject: [PATCH v3 7/9] commit-graph: decide mergeable and chainable layers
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-7-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

