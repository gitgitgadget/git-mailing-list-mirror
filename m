Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367253;
	b=wmSjHcD8QYItxpfYFIX57VKh2rovtsl8B3UXJ9TYsI/VS7tS6ftWj3AfVjLTIV33oKdE
	 wHA3SKn7GPTemg+4vmRrOQPE88YYnP7OtYv7w1e25UorDhhPsFv8l3bHInPjG2riQmNnB
	 wJGIxeCfKW3LUl8I+rgj5eMAzAE2Q7GfdauumuN1D0ZFFNJlM1w4fURaEnjKffEskPvnm
	 2E6LzcLQXMQUJaYyWbutud8AOd2bj749nnzv343s0uQXVw5neClrzy735XhduCdRvFpzD
	 CJDXMNuNCt6QmVgPP/nNYVBT3Do9VgMsdXJ2uFoa4O1BBpn9xIZ8iDte/3Vh0n6uZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367253;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=UFU1MCsQtbAn8oj5kcUrKXDJFlVIYlSuqLaBAcqnH+4=;
	b=p5DrSrwCW5JKOF+dv5nxMYeh/4M5FTcq5uJ5BpYQyrMGZmg+2VVMiTrL6f/yoNWpGGT0
	 FyrLCHiAB/Jprvht/Zq4lz+wweEnAB+5Tf8Le7nrU0WgFbBXZtqWtD1YICwEcH7ADj058
	 X0fKbWRm4bE2J70dCNuSvWZULSDWktWTHpM6ZCKEfTjNDWUJoPupUKV0cjWrEEhTa8nCq
	 3FdIGX/mb1calybVlS8xJ4PZc9lyJ1CtAonZLoIS8dZfYNOhy829bMwaphj8P0Ei/SlFP
	 d25yoyuyTgI5KT18W+6RyTijZSBrlLLPI5rjUjKFPcXnpk6AwQHT5SonXLwb9Zdf4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=fbO951gJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Onhhb9Q9;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B74606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=fbO951gJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Onhhb9Q9
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B1B2B7A0187
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Fri, 04 Dec 2026 01:54:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367252;
	 x=1796453652; bh=UFU1MCsQtbAn8oj5kcUrKXDJFlVIYlSuqLaBAcqnH+4=; b=
	fbO951gJud7AWsrFmgiA79+GQ1G0Z6X6WPVionhOZbD5RVeIXTr6fCSaJ2iHPhIp
	cT0FSHG0KOoyEVaYsrmvoOKvgV7zwnFe8EsIUtaao6UoL8EfCok1zIHH7os+YdwX
	y6ACN9L22ldemAvODPJCXrQLfEYT7+JqyZkHFqDsVtHkgMF1wQJ6M9UQUMx85mn2
	+1m+INyashaD8Aj+dRX0i4+zTjYg6VIviKDFJVD+XBaU+oSelYAxiDvBX/nm1Xqs
	YvrnzW6byVrZeDgtvoP1MzVsMFAa7CKpMMDN4oFmhh/1kK/7GE0UE/a4b66ScKxf
	NtCAkmXTnTCpgpD4sz91Dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367252; x=
	1796453652; bh=UFU1MCsQtbAn8oj5kcUrKXDJFlVIYlSuqLaBAcqnH+4=; b=O
	nhhb9Q9scEeH7aQzDsEEEtNmHatLAnR+JwqiNW1/Nni5VSKV5pLT0s1MxTWLNmLR
	q+Op2DrvQf0x1esltPPeT8Spj7ZAdu7nDGYcuGtnHWH8MybdsBHq2wO/uelDDQ7P
	NmaFzSFxKouSUqygXHLF/cPVkZAoJqWF2/iLpEOaOC9K5mDJCWFvjquTr7510Bcv
	BHUlY9ve29ZX+0biRxTJhoFnoFJvhAxAK12jOAXQNGfdxLzyi4Nfc5SxaqKYZDwd
	WC8nKKKHehu+q71j8VCSYp7J4m7RbFcrp+hFHzKVEKl+03qsg7vo7GlxmHrAcY39
	XgBPo9g460k5Lv3J6GGxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367252; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:aSIMLjKYLD2YNsiXMU/MNfR5lkiVaWBWnExgzVFRvgyY43p
	aHc65rUPJQCEuD75IQH81e98NQ/eG3B0/XtO2zwKNTO8Z3zd4mfyLbrWe6CMxIuk
	GqwkD10ackMDPbKCEKHzD5stkyDZh7YimnuFn2Ob7xLmVIr0czu192T4V/33WcX8
	DXzIAwtvAKeRiMNHVwJeavY4vxFHMQRyVihfQ/RVrAPNk9RuHe+7gtrh3NSbcU+2
	BqjR6sirzTKZiInlXU75i1xYfHA2k22vto19UCGNpHrlpZDgfjqwloqhi/xlYcuf
	fSEhrSpmwaOnqC5UVqR3xPxdMOadeLkUeh4xyQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xKj6hk5VulSUUdAocQff9MOoHSa7ezh4XYXXD++PYaw=:yR7LvR8DlASJDyBg1keeGtrBZ2uqvHfHYKsZERTSHrM=;
X-ME-Sender: <xms:lGMSa3z2g8X-uWDYvRODp2cbbOM4SwKcWKb5o5LhWME7QVsa97yunA>
    <xme:lGMSa2QbIs7_wSCwnRaNUv6AX05JQR2ypgHAZw4LR3B69TTMdiVhw6_Xvugdw4Wp7
    9k4Ycwa3TawD2ZPHLDH8N7bLtbyBb3Qq1MGY3MksUBwxQIL5PKtONM>
X-ME-Received: <xmr:lGMSa2WPO8-FfsTKQeEIf7IV4kDqsQReAyljWjDazlOl4g4MvqHEDcQJ9Yo1nSIROpWYyQ>
X-ME-Proxy-Cause: dmFkZTEyu2NTtxUmiQ0IPi/2BIHAJM93KiABaT8UYTpIJoQD0G0wIvTFWXz6ZhozUOuz3D
    xYJoxdNa6zx6S/7vGjguTUirAL72pIFqa3JO0vaRJSLC8LtRPiGCZaI4TBG946mfho/RyP
    PqVkldGV39XPCmrdBrK9X2kSPIRoDJsYiwPd7zLJn7cRfH6uM6E1qBndY0k32MQAS6uGsk
    jkrNtGZtoKCLOxThiLHXYWsU+ZfMPJIQKFsbpEWB9/cEexw/kL2sbnK5cRacN4l96UMwHm
    w5ZsdNYgK+dgJNfyPQU6tO8TUO0B6RIgSaD2pJAzoaZEzaBm4xtmk0P9ttj0lKfOeNDKPA
    N+ejPtWKN7LV0so+U76R8GDKERxhxKpIM1dnQmv9URsbMut5K6yeeMY9PNWGTTyqN7Q0Hv
    vbCZq49354zwGYpETqxT1b4gyrXoqPxGCmzLEDgrG1RDMuobX/X5DcGlGS8fH/enG3BDUu
    8Yx+2893RbqiS/J46fvMzo+H4QCA6YLEOA5TzeA/2BiRgYv5FFDSeBPA0y+3L3SdrTmFBr
    kQbotE52MaXpKAogexuWkaAMN7wSzhi/OW18hExwnyDi+lvEDhk/0o4bq39b9ZlQ5oWP73
    daWsMq1xAoLvlHCyWuvagpVTj3h7/Ef9T8o2FnFbsYnou8SnJPaM1PnD7fPQ
X-ME-Proxy: <xmx:lGMSawbabF9UOuTiH0CGhNzAyvnJLFADoB5_JWwhsaSTNiUda6tdOA>
    <xmx:lGMSa01uA0yy5FmCT5TB8WR465Eac6yii11XNXvW2qh-ieytlOpxCg>
    <xmx:lGMSa6hyITbe0Xuo7MpG1bvV-zYx_gGWq0upr5CajEwUat_EVar1KQ>
    <xmx:lGMSawbVCwReXaDWiiLb6jlFvtmq08WB7isKaj9f0hWblERuGAanog>
    <xmx:lGMSa90FoVkbalUGYzPbFEt48xTcL6JMvCEIxDwXOhcr-9eJHU08eOAS>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:54:11 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 59719e26 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:54:10 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:43 +0100
Subject: [PATCH v3 8/9] commit-graph: introduce common exit for
 `write_commit_graph_file()`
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-8-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

In the next commit we're going to refactor `write_commit_graph_file()`.
As part of that refactoring we'll perform a couple more allocations in
this function that need to be cleaned up on exit.

Prepare for this by introducing a common exit path now already, as that
will make the diff a tiny bit easier to read. This also allows us to
proactively delete the lockfile, which previously happened on process
exit, only.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 1ef7c7805ef..3d7011ee95c 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -2112,6 +2112,7 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 	struct strbuf progress_title = STRBUF_INIT;
 	struct chunkfile *cf;
 	unsigned char file_hash[GIT_MAX_RAWSZ];
+	int ret;
 
 	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
 		struct strbuf tmp_file = STRBUF_INIT;
@@ -2125,9 +2126,9 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 	}
 
 	if (safe_create_leading_directories(ctx->r, ctx->graph_name)) {
-		error(_("unable to create leading directories of %s"),
-			ctx->graph_name);
-		return -1;
+		ret = error(_("unable to create leading directories of %s"),
+			    ctx->graph_name);
+		goto out;
 	}
 
 	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
@@ -2139,14 +2140,14 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 
 		graph_layer = mks_tempfile_m(ctx->graph_name, 0444);
 		if (!graph_layer) {
-			error(_("unable to create temporary graph layer"));
-			return -1;
+			ret = error(_("unable to create temporary graph layer"));
+			goto out;
 		}
 
 		if (adjust_shared_perm(ctx->r, get_tempfile_path(graph_layer))) {
-			error(_("unable to adjust shared permissions for '%s'"),
-			      get_tempfile_path(graph_layer));
-			return -1;
+			ret = error(_("unable to adjust shared permissions for '%s'"),
+				    get_tempfile_path(graph_layer));
+			goto out;
 		}
 
 		f = hashfd(ctx->r->hash_algo,
@@ -2240,8 +2241,8 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 		int result;
 
 		if (!chainf) {
-			error(_("unable to open commit-graph chain file"));
-			return -1;
+			ret = error(_("unable to open commit-graph chain file"));
+			goto out;
 		}
 
 		if (ctx->base_graph_name) {
@@ -2256,8 +2257,8 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 				result = rename(ctx->base_graph_name, dest);
 
 				if (result) {
-					error(_("failed to rename base commit-graph file"));
-					return -1;
+					ret = error(_("failed to rename base commit-graph file"));
+					goto out;
 				}
 			}
 		} else {
@@ -2280,14 +2281,17 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 			fprintf(get_lock_file_fp(&lk), "%s\n", ctx->commit_graph_hash_after[i]);
 
 		if (result) {
-			error(_("failed to rename temporary commit-graph file"));
-			return -1;
+			ret = error(_("failed to rename temporary commit-graph file"));
+			goto out;
 		}
 	}
 
 	commit_lock_file(&lk);
+	ret = 0;
 
-	return 0;
+out:
+	rollback_lock_file(&lk);
+	return ret;
 }
 
 static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,

-- 
2.98.0.rc0.245.g55e557da3a.dirty

