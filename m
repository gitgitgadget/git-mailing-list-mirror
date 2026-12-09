Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817892;
	b=Bm8R5SKOOzErXtwHt9QOxBUcnsSq6j864cyx0lKjhGEp5gV4zDAsq6VFoa8Di39N6LBg
	 Hoh7Oauu0mMvUgghGL+NKk6N4LlxhMn6fHil2gNEKcxtZ91JNHn+16fe34XtHht7ORQaK
	 2cHXmaWKO5jokSq9+2swAXLO2Q+BTKiwNPh35sHiTr3I8r6Bl2T8teqMB1LiWtpagc/Vg
	 ZEiITzgwEk+rfa/qltF0WL5/zO+z/aJZUbyrB2M6JnUVbZnUICNQ8a7UL79pj6ZcypOBr
	 rsO56Ru4gKRorZNyLvET8HIKW6RW4LV3EiL70NLe93D2MQbW7vMME32k+t9rJjzE83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817892;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Q8kRvqnklTOmRmyKZo+0NC0IdfhOmSviUzIGkdPhrx4=;
	b=DpRlKZVTF3yVGytsFhm9ZJa8N6csLZmyP+Q1DWuIPeRQSVYbdmq3/4mdIjvKYgpMd4YX
	 aknWBbuLzRuvPa3naV8x7o8+25HecJaLA58xg6WsLPP1bLeGcKfJaF/GeqN9/bIFvfOSs
	 30Ur2PWZ4s099t5THVMHIf77ggWeJO3ftkoc6jfGmTryWPnSkEnrtGbBEtl8EeA8d63Kv
	 lsAM8rQYJhcFatQhXZQbvTMvA0bJP2zoeIUxeh88qOyfbxUyjx06qxzZCSIXQ7VaIZ53Z
	 9vcrQCuhplk6jk3ZHIpXTopooXGQHEmbYDnGTA9Ma6y+7cvajJ2CJgq87xIH4BUO6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=k7NUsQ3O;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvqGh4xT;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA752606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA752606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=k7NUsQ3O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvqGh4xT
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 52EF97A02EF
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:04:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 07:04:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817891;
	 x=1796904291; bh=Q8kRvqnklTOmRmyKZo+0NC0IdfhOmSviUzIGkdPhrx4=; b=
	k7NUsQ3OU8CBjkMwj0KeX70zRawM59VO1Yt1IFBUBZqLanb5BbLa6oY9b5YeAK4e
	jjO3gg5wF17Idit3cyS59hyWayrDnUt0YVT/Bq28Wvx0sDNN6cTk6h/safemp+bB
	Sho3btc1VEjsv/F5u3TjogxskQnXKKvuJ8ceOvyLQAtvdue/ZVQsqejdnhhXaqw9
	bwGD0j/KGV2pNz4Gw/f1dqW4lTbE6Ebg3SdzJviCjjTuzvUHUlDcnMTqBFD3He49
	6SlJb0ppfWWxlt65oCTpDzuoxXSjcWS6XnuXDtKdAW/NR3j5W6ykzCGKinIB5SVR
	eI78BfPZlUKyTzAcGLt3og==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817891; x=
	1796904291; bh=Q8kRvqnklTOmRmyKZo+0NC0IdfhOmSviUzIGkdPhrx4=; b=p
	vqGh4xTFIKCoBpUVDk69Uhhw/TeMcv+WxpxjK3SU2kl1BbZVd79JsrzftbY1biQS
	zKfv9I6m0Y9RCwl0JJ0E4/u7S2Kzi4u2GE82iIS7cIkdXOY+dc3Sz+PRaTw6aehe
	2gwtwwG8CvJi+u/nKV4DIOAMuXotqOExfUB1VqWICLu8eNs9B40MRAqLT+S+vnIj
	/DvdhJL36jpIilMmPlFjZ6L/cQ22pUIET5H1xmTI2DxFmZdKj4AB/At50Ob/hMkW
	sTYYB78EHWmb9aYtel069/OAyGyjUPVLZTnEgERBrRJPIeOYx7MoJEqaZCzvklue
	+yyiUf1nRpcG8SUJGx/Qg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817891; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RfI4TS7uJARJK56u3rdIPLfSfmYroB6uKycGk3YTSseW7Li
	Rau/D3NP8YtqCPboT0WbsRflII2YbDKiqzq1vB8OcdOJ92QrPOr2Kyv4v36ii7YN
	rUkOmR4asmMOCkal6/YmfGHFsqOzo5/4YrSQb6XvIholKtMviwHs+Iv0UDabEVDe
	GMLu3FQga+IIscRM87YJW6Olnl8W4HWkzfyhXPjxYp3h+ae2kOLLZyufNGPTw7my
	FUw+GWvFPwg5P22eu2xjxVw4YV61Rr/n+hTXVpsk3Did8zJL2RHmOXKCYBAbpZle
	u7QWLVMj3bXTqKo/jqCnnR3WDssmE3zRIer68rQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XR1BpX4CtO5KCq/TAw0evFrrDZogkv+tBcAUzYPDFHI=:gq8/35vNPEZp6G5SVD5N9fO1kxwf54pVkk0q7XOXZfE=;
X-ME-Sender: <xms:40MZa96YW1Yi6F0MEK5yEEpSsjIdtmuSonzbbuGsUcVv8j97dLjpig>
    <xme:40MZax5LLuSWfbaajn5qgRdlwhghfA9AMF2NZyfk1UTNRLuampKWiZjIP1eUTyXRw
    NRD2430dIimZNxh99uuT2wm--uaiHD9t3GpTagIKbW_x6uj7VAU>
X-ME-Received: <xmr:40MZa5f9xHAEdkAGIxAuCZOyFs07US-DPdXbej_AplLLFeKFHaqz-NLxjJRQIM1USwFfOQ>
X-ME-Proxy-Cause: dmFkZTFwTYo3Q26oVamJ80VVuf9FwcnnxZFn3TA7vQw/I8X6TYaQG12/90fpX6RgeoNjZT
    2H+Qw1ClfIn3sIJUV1cFr8J92QIiB6ENJtWuUiBPTXadXOMTBL7MHnkR3T5K9DJN59A2tb
    gwforO8Ee2iWBqbXkNvEqCsH1XgNy5eX6MUPvfdNQMwUJIpLk4PWoZA8EpIPTWa/CLpNW3
    V8Iztvsg8JFyFM3Dw/e+LJSM/33+AlbPmVwV1Poyr7M79Szi566AtrZOht3EAJ4ipxVwKr
    4UhncKJzEGmug7zjr/hd7j0vywsmikn3AjGbKfzl5WzCZYVw6YRmn63UarXWO3Bow/4ED3
    s5GziL6cS9NHhszdwIvMeI/fwA7zj96hLrgKaiN7KVEjaitwZKH05X7QeZj8bq1rYmmk5q
    GmzvwqyGtc3faSVVtfbZE7tBidBzvMPOvLnixdSF8s5pCGDu7C3S8ygSLFCDT12MZvE9Ye
    PB5/VXUGIji6mkyAzemQxJQCseoFfnQEm3/H1NlIq+WhJ+rbHNYrmkHILImQz/g9V1Ulqe
    y/rtbZ61oEFU4kWOuACq2lpTEroeLZjx/PAG0URlzegXUma1zpOBh+2J9EnQ9rfAGAA4Ra
    0zVjxCRCjhMQwveyrwHpJn4fw7bNeR5FwzIeRRpkyS7XHnj5SuA6zhi5Ep1Q
X-ME-Proxy: <xmx:40MZa1CxCZIlEOOl2bUXJ38TPJN-fuy4jtO_Y2Q00p1TqVRYJJ94UQ>
    <xmx:40MZa8-Ub2YQQDTxqG37eTgVuHnvjrdk9k49eYW9w4ESWJOeKRoDiQ>
    <xmx:40MZawKkntwvUczAXNEx44KA1JwctbcmgWoDud5BOt-pLCdaXI_Snw>
    <xmx:40MZa1i0qOxNBvOVf7Q9itzJI_oP2Kd8iZY8C1zuV_xym1vdPQbZwA>
    <xmx:40MZa49mfUoLnEqYcZwbyXsED8DnzjMKPf3V_sGbLBBBHhf0UjW2SFSW>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:04:50 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 5f63181e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:49 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:21 +0100
Subject: [PATCH v4 3/9] commit-graph: verify all trailer hashes against the
 chain file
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-3-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

Since 118bd570029 (commit-graph: add base graphs chunk, 2019-06-18) we
verify that the hashes in the commit-graph-chain file match the trailer
hashes of the respective layers. That check is performed in
`add_graph_to_chain()`, which is responsible for linking a layer onto a
base layer.

The fact that we perform the validation when linking means that the
check of trailer hashes is delayed: we only verify the hash of layer N
when linking layer N+1 onto it. That of course doesn't make sense, as we
will then happily use a layer with a mismatching hash while dropping all
layers built on top of that. What we should do though is to cut the
commit graph chain at the first mismatching layer.

Furthermore, this also means that we never verify the trailer hash of
the topmost layer: there is nothing to link onto that layer, and hence
we never verify it.

Fix this by verifying each layer's trailer hash against the chain file.

Note that this breaks two tests, which both implicitly rely on this old
behaviour. Adapt those so that we observe the expected error and add two
more tests which verify that we detect invalid trailer hashes in the
lowest and topmost layers.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c                | 20 ++++++++---------
 t/t5324-split-commit-graph.sh | 51 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 53 insertions(+), 18 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index da65cd3deb9..0c75939910d 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -580,8 +580,6 @@ static int add_graph_to_chain(struct commit_graph *g,
 			      struct object_id *oids,
 			      int n)
 {
-	struct commit_graph *cur_g = chain;
-
 	if (n && !g->chunk_base_graphs) {
 		warning(_("commit-graph has no base graphs chunk"));
 		return 0;
@@ -595,15 +593,11 @@ static int add_graph_to_chain(struct commit_graph *g,
 	while (n) {
 		n--;
 
-		if (!cur_g ||
-		    !oideq(&oids[n], &cur_g->oid) ||
-		    !hasheq(oids[n].hash, g->chunk_base_graphs + st_mult(g->hash_algo->rawsz, n),
+		if (!hasheq(oids[n].hash, g->chunk_base_graphs + st_mult(g->hash_algo->rawsz, n),
 			    g->hash_algo)) {
 			warning(_("commit-graph chain does not match"));
 			return 0;
 		}
-
-		cur_g = cur_g->base_graph;
 	}
 
 	if (chain) {
@@ -682,13 +676,19 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 			free(graph_name);
 
 			if (g) {
-				if (add_graph_to_chain(g, graph_chain, oids, i)) {
+				/*
+				 * Verify that the loaded commit graph's
+				 * trailer matches the chain file.
+				 */
+				if (!oideq(&g->oid, &oids[i])) {
+					warning(_("commit-graph chain does not match"));
+				} else if (add_graph_to_chain(g, graph_chain, oids, i)) {
 					graph_chain = g;
 					valid = 1;
-				} else {
-					commit_graph_free(g);
 				}
 
+				if (!valid)
+					commit_graph_free(g);
 				break;
 			}
 		}
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index ac614b5e878..22138af38ef 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -17,9 +17,6 @@ test_expect_success 'setup repo' '
 	infodir="$objdir/info" &&
 	graphdir="$infodir/commit-graphs" &&
 	test_oid_cache <<-EOM
-	shallow sha1:2132
-	shallow sha256:2436
-
 	base sha1:1408
 	base sha256:1528
 
@@ -255,13 +252,17 @@ corrupt_file() {
 	printf "$data" | dd of="$file" bs=1 seek="$pos" conv=notrunc
 }
 
-test_expect_success 'verify hashes along chain, even in shallow' '
+corrupt_trailer() {
+	corrupt_file "$1" $(($(test_file_size "$1") - 7)) "corrupt"
+}
+
+test_expect_success PERL_TEST_HELPERS 'verify --shallow detects corrupt tip layer' '
 	git clone --no-hardlinks . verify &&
 	(
 		cd verify &&
 		git commit-graph verify &&
-		base_file=$graphdir/graph-$(head -n 1 $graphdir/commit-graph-chain).graph &&
-		corrupt_file "$base_file" $(test_oid shallow) "\01" &&
+		tip_file=$graphdir/graph-$(tail -n 1 $graphdir/commit-graph-chain).graph &&
+		corrupt_chunk_file "$tip_file" OIDL 0 ff &&
 		test_must_fail git commit-graph verify --shallow 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "incorrect checksum" err
@@ -321,6 +322,40 @@ test_expect_success 'warn on base graph chunk incorrect' '
 	)
 '
 
+test_expect_success 'tip layer trailer must match chain file' '
+	git clone --no-hardlinks . tip-trailer &&
+	(
+		cd tip-trailer &&
+		test_line_count = 2 $graphdir/commit-graph-chain &&
+		graph_read_expect 5 -l 2 -c generation_data &&
+
+		tip_file=$graphdir/graph-$(tail -n 1 $graphdir/commit-graph-chain).graph &&
+		corrupt_trailer "$tip_file" &&
+		graph_read_expect 12 -c generation_data &&
+
+		git -c core.commitGraph=false log >expect &&
+		git -c core.commitGraph=true log >actual 2>err &&
+		test_cmp expect actual &&
+		cat >expect <<-\EOF &&
+		warning: commit-graph chain does not match
+		warning: unable to find all commit-graph files
+		EOF
+		test_cmp expect err
+	)
+'
+
+test_expect_success 'base layer trailer must match chain file' '
+	git clone --no-hardlinks . base-trailer &&
+	(
+		cd base-trailer &&
+		test_line_count = 2 $graphdir/commit-graph-chain &&
+		base_file=$graphdir/graph-$(head -n 1 $graphdir/commit-graph-chain).graph &&
+		corrupt_trailer "$base_file" &&
+		test_must_fail test-tool read-graph 2>err &&
+		test_grep "commit-graph chain does not match" err
+	)
+'
+
 test_expect_success 'verify after commit-graph-chain corruption (base)' '
 	git clone --no-hardlinks . verify-chain-base &&
 	(
@@ -363,7 +398,7 @@ test_expect_success 'verify notices too-short chain file' '
 	)
 '
 
-test_expect_success 'verify across alternates' '
+test_expect_success PERL_TEST_HELPERS 'verify across alternates' '
 	git clone --no-hardlinks . verify-alt &&
 	(
 		cd verify-alt &&
@@ -374,7 +409,7 @@ test_expect_success 'verify across alternates' '
 		test_commit extra &&
 		git commit-graph write --reachable --split &&
 		tip_file=$graphdir/graph-$(tail -n 1 $graphdir/commit-graph-chain).graph &&
-		corrupt_file "$tip_file" 1500 "\01" &&
+		corrupt_chunk_file "$tip_file" OIDL 0 ff &&
 		test_must_fail git commit-graph verify --shallow 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "incorrect checksum" err

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

