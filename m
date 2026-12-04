Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367238;
	b=qvbJd8ZApl+UQTGnhcom9sxz62es8yl/EaUk5XcLnb9/hDXPZwzbGCWdW7ZMsZ8/QaLU
	 jR5xtcVBrjW94JfYc52u4XPDA65GUGNbP0J1LPa9MOGYnrp+aU+g6fIAaoF0TA7t54xy2
	 sorLrfGdHU0m9d9oXVd8YgiQskNZxbZMdsEBwOw2umYbO52VJs973zEzdNl4pUbl8+k/H
	 KnC75J+WveeCEOxgkPN/qqL6GjTaCSuAqm5ZSN7apLfMLJuGD+5uX36n8wBcG1DDlZAX6
	 S/mVfSHVY5vCRQwhFKwpzvHY9b1lFOJ09EVdiDZFLSUQk2vVXEI7hVpcU8GlFo95wjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367238;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=d6np1kOtB4FhOBP/X8Kpw2gIbqjyjYQhabFJEMlhLj8=;
	b=1NGaUBViRHkOQU8tTLegsPZclbFN7Yb7pVAzPH+Piou9ikqQsY7W2wIxrgZfYa1QSBf4
	 WOEIPUbQgJzYvr04d4/NFUjIsFI5m/rrtcfeCZ2fFiXN6z1n+X1E4sFgdo7PKVMwFxbcZ
	 n3QIU3Tvu8DKdwj5Bb8IqtltHxOyUBORjkM1XeXKMFxI6pFPSbUsF67YvSIuINi/yZq6W
	 6zut4n7qfQlEOGmynjA4tr52ShaUsDpPD0hkOM+/LVlrwy2pmYxx4vIVBk550X7ZxfSnu
	 c+QoAnrgQqDFyyE77p0HcNJNw9yCr99hyzmFD2T7I2RBHtT/4RGtRvjj7Ky83zOXfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=S3D9aWkP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=23cfjFrM;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE643606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE643606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=S3D9aWkP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=23cfjFrM
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 0F1E51D00189
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:53:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Fri, 04 Dec 2026 01:53:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367236;
	 x=1796453636; bh=d6np1kOtB4FhOBP/X8Kpw2gIbqjyjYQhabFJEMlhLj8=; b=
	S3D9aWkPL7UvfDXBNKx3BHt1MYRaAds6Frtfg4VEZuSoJuI8ejzZujabcsmmBfrn
	67F6ebMbSij7QVBAjHN2dwWTWPUKA1CH/C4yKOi0ALr7oUDzGpLT8fbjegGHjSQi
	ZnvToGS3EDRotxsl4M+DqpkCuBZvII9TyAifn9tkfjWakEd2P+COXddTUxfs7TSE
	xWSKzJb6mHl+UxVnwgCPrKyTOgfPjx60ozHPn+HYHmM81zX0SBdJ+1P6JAjz25aB
	i4vGZ4uw6fv+/c7UXZ2+9A3CP/141xzQNFxbLf7AEWOONSuFdCMLbd5glKOgkQYY
	zOeDz5KudhmbLHotyvF32g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367236; x=
	1796453636; bh=d6np1kOtB4FhOBP/X8Kpw2gIbqjyjYQhabFJEMlhLj8=; b=2
	3cfjFrMtGPyKGP4Y7r+95z7blkGvtQIomd2R2Pctc0xKd3UcRZ0fDBbR1bLtt/Es
	e7Fxd7GQpvdvSH4oEnr7wCmLJPES73M1d7vh8FKpxER+VxBG5++TdP2865joa5JB
	SvNHsMmmcLYUiyZ0vvixyHZNxgfXuZY7r8PAR7iIyIMIBgmQNwDljogGObuQdzW2
	r1Lysrsd6BSWO4fXWgJwHEvcV+3bpm8wcTLijYxiT507Y1ni4qmbjOlgFERhaO+s
	35qucS0FgMKl423azMl8f7oxy/IqOFOH6Y3LCt9cK8T0NU2Ny3mMlELKttjUhXxA
	kjXMaPA4MzEenT1ihv/lA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367236; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:m4hBKRykzY2ExXtUtJlAc/v7sPQwMBpi8sA0B4zx96HKBhN
	eH0RegjshkUeeTD/Qcvck3TXclVpxnvJ6Zp7Ek8qs1TZPbgyuvmSjBnthkP7GGYn
	qlu6SyEfariVT0z4y1M9wBe39q4/tFxAKluLG+Fs8DRt7tNNOzdapOfbpKwzvN4A
	0UW6xfJMl+pvXtVrDPZ341qMPWSz6bLsbA0MraJ5bdb3yCpdaqfabywd9XtTGPDJ
	48RmzuRuXVqZg4wfdg4FEQ5ZSdJmfkzJvbHXDU1OKe686rMHBXSkKR//Ed7gXeSG
	Egsq1gG8icNPxn8scLWv+8VvumlsdMXuxOog0ew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UMyaKyA+LvQ7+br0Y0RJyFvT6KEK9O0pDPy7iKFuCKA=:Lo6DqsLq4EKxARdbF87l2aidTd/6JBTGPwjNsD8W4pE=;
X-ME-Sender: <xms:hGMSa2rs1aafB8RnBdKHQI-RRdFwRBP4D7JlDAqnguGYgFYDCb_ZHQ>
    <xme:hGMSa7qlY3zbeWymIDhi9uDF6sxoxsl3OWxQijt4wfpqflvfLzPRO2wqFh98vEHH7
    JchfA0c5i1iIuiiEefV2o4goapka0O4fxRDmkr2B2lK6ueyhGx56qA>
X-ME-Received: <xmr:hGMSawO6tP4YUoa6Ab3Yc7yC2pochOzETwakBxRiExjCcwvuZ7lXgPYXKWL2qmW7B5N8Hg>
X-ME-Proxy-Cause: dmFkZTFwBmw99zSoLckL66grNTPYxg9RIg4KO1p7ga4+6vjpKDS+9O3kDWB1as1nbqb6Np
    Ju4q72xvPAez2bVhsNW/q7mEZOoJz++XWEkgsKjueg3SJ75YAB8mXeTOWFggJhxyI7CusQ
    Qhs7SmgX9fmzX0eA6E6Z7HQIHXEP2K7qoa4zIXl4Rv98NHarHohZkTE2TDg54oAwye6s/K
    2Jl+4dHKgSsausTB8BW2v6jAgbAABu1MQWMf9/Dg7YmEee604u3lOqtfyViYoGim3HXWi1
    9SgnpEdYdyyUpYMcTOk/mbuFd/ZTeoF1gTq0RoVgcA2FM9OJxPRX2R+WXiK6Y1r+L5JFKB
    YLxZDSF7yJoYNtPIHFy9fgw+uu88SDGe6WxE2bcwj7xDaRFGb6zUSfjr4xKvtkO243aDof
    rqJIXkYxN8KLB+z6687CIKb751/Mvq4PTXHiTNP/E0P2YUsSVJpDuoRNzeyVZi0I+LhNbL
    mmjUorw91rsTYd9DNK7Fb8OK2SPm3v4gAbPtJjoRalgKm8MdNOOVjtbnp7scOl4Z66YTRr
    X0rmo+w8rHimUqyVAFiyceMaNeDqs92hY6/58eIv3UV6yMLWWoM44LbBNj9Re4gUR7dxbl
    VxfcV9sFIyn9oIEI9SHu+a2jwo8X2DXs+ITlQTPrX7Gv1d3C3ehiBTcr8JiQ
X-ME-Proxy: <xmx:hGMSa0zz9b9q5anp0YXkaYXEJrZ7-Pi40rwdH1SkxE86AGZ_EV7Tfg>
    <xmx:hGMSaxsVoJNSsDoqUGi2U6QojYO2wTnsYsvBk3Ha9OmfLvJ-wpCzfA>
    <xmx:hGMSa16MmdtHu3JT_flY5jkPQu01AAzfgK4cEFuG_QCdx98OcDC-fg>
    <xmx:hGMSa4RLEOdexY1SdOE2e4BqYt0deZ-rcXn4U26eogZXBxwaWSTBNg>
    <xmx:hGMSa_th4OKugdblFlLSRcEqa7fbKFJsZSgfFvaF9xkdiKuij7CHIoVw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:53:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f9351244 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:53:55 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:38 +0100
Subject: [PATCH v3 3/9] commit-graph: verify all trailer hashes against the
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-3-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

