Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817950;
	b=SLFFb0zSJhQRV2sXCCinCvWrnC7NBC4FdhoIS8E6cxDpZHdeRfkbKPA7S06pGpl2hoEj
	 dmI+6MDYubcQeZuySYpE7xfkREHv8TWK3GomnEpBQo9GC2u4TtUWMCmESg1odMQpY7OiX
	 HtZwY/+/djhieLbPNSzxNeZPA7FLougBPuY2wbSwu3oncVSzwOODiGe1NdhER1gU/Xedd
	 GHsozFAMHfLdpT5o6UEk0Nczor0R45BHiwCDUeHVP4d9iLi2ND2gCuGMVVs+YVHqHXwJF
	 1rCjOHNirt5bkvmHWS3ft4EFTplN8Rsc2JsgupQ58ulCbJkqnlHixcjf06Te7SALq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817950;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Hm9Sm2pPVpKoIw8/tEujishuJObX6WYEfUS9ZjsLtzU=;
	b=KLTXAkU5cfvqXL1NoZeVLVKaY84zX3lGQ2s6LEW7krP82UYJwim62wvMN5iiT03alyFT
	 +8w9NH+puwtSXxJCSauRoumSkxIYqgApdStZYS8ZC0nuUi13uA4gFgN9sbWp/3o5a2yuf
	 Jnl3WkiwvpuB1+H8taTNH+Lf7pMdirjiSvwxB29Bn6akIjEe+j7mbHFGVlGCMjRlUM1Mm
	 sQCJsYiLTOAdOmkYbcltxXfbhdj0evOfmmwEMkKbfoiePbcvBr8FxbpUdH9XXbtqVxqg+
	 SnCT3re90BjeXhZqnmd1JjLjXhHMXSOa8/qNU/JNB1tCHwa0tH4ybqRiQAoSMBMSvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NniMfH7x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="E9R+/oox";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094F4606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NniMfH7x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E9R+/oox
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 7C7951D00363
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:04:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 07:04:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817884;
	 x=1796904284; bh=Hm9Sm2pPVpKoIw8/tEujishuJObX6WYEfUS9ZjsLtzU=; b=
	NniMfH7xgy49ynyfbJXySf9LPaHp+fpYSaDpLjXneBHq66ohv8FpdmjY2EDzQDDo
	LfAIhvkRHbSSE6yhCpIusjYjRPOkyUtJtmgYusBEVXTRxWIcr6pYJB2KPLjeX063
	FhZerrNPGJ3eJhGN8CafxbupOXG0Njpjn68EtIez+rXEHjzcnsL4fPNl7OxzeM3l
	nbEAr6rAGhIM9I5Ww1cw9BDuYas57er3Om0JnW+dE8T/s+qabCR3OLBJ9nr1Kjpk
	RQbygzSXcP8yXsYNBhvMUNLx8fB1mvg7gyT7HLkxlnNR5GeCTUPM8N2CaHFSUurY
	3aDlbJfZNMB0WagZ51YYSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817884; x=
	1796904284; bh=Hm9Sm2pPVpKoIw8/tEujishuJObX6WYEfUS9ZjsLtzU=; b=E
	9R+/oox28RIfOgG2rQYDct3hpX+VBAU/CDwetDl6jnwMwMBL7LGedjLUmC9s7QBX
	3svfe70TKfkoaiITj34sTmhGwa7swDCecKQLKfacUYwiEXATy5vnMvS1rUI4bQen
	BTF69jDVMYQ0yNFALk/niXepztozfeJHQqR7L3eLfGBPIs2qPmmwlUfio0DoQYcc
	8vofiEqagVvlMfJx8dh6TN0/Y7YzVXwu7UC5FhFynnivv9ocnt44N5pu+Y8+kLAU
	xJMfnYwb11o1Xz+ru+mJByrxnLfH1r3CFcJbISR6kjeYT7HNOh+DSv/4qK0VN+hQ
	nEZC/g6UsRkxLqcExCt2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817884; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RbUnAYC/iw7ALpBS0H9TM5xztkHfSFccUAzkJzb8oIQH9Av
	/36i0LU4MoxwWx+jmDqhKXBTSvuDxu5dSkWwm75QIlptOyzuaAFvM8OcJj27hfVX
	72Ce2oa+rtXKOBirwrVFXAhWcxQygfqjJt56XMcyykFXI7SM1VWWv8JxrzQ6T48t
	jRGc1WSTc1kzPSg2NBYbcjg4bDFg7tnxeMyx5w/yEIm3RED8XVhkzMITjU41P5Ci
	EQwalw/wX6Jih5V9b0AKUcZd/hdCVdy/F4cm2EAJaLyhpAlJvXhj+2k1SlwlfKOa
	PLSzXOYbSYBaoqGR8qrfm3tcXvcmv30OmmPV8BA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bApZN+4NEg0a6Ul/6FGVqA3r+FYyX7UYMWzYLoi/440=:ieZ6obC/iG7/yrJScW3xgBfdnugvNl5Rz4nkoTN0g4o=;
X-ME-Sender: <xms:3EMZayu4hlMrQSZrV-T2gry_XXhqZVnwL7VZJUyaVv_1m0GzjaUXkQ>
    <xme:3EMZa-fMpQ6ou2jBe38cuVaF0GqAFDqgaHWRlG35jqlpg2I-WrzMK1ePr8ZqX0J6x
    EAeyxlS3wTejDMiE2DYI0aEB3f-zF8r7pgT3QFt-xwVwY62DXG7_hdu>
X-ME-Received: <xmr:3EMZayzWjddg5AnDxLk_1fhPM-YhkZcHVjlf0zaiEW-cvaJ88bDfk5bCBeUl7jHy01wOnQ>
X-ME-Proxy-Cause: dmFkZTFwTYo3Q26oVamJ80VVuf9FwcnnxZFn3TA7vQw/I8X6TYaQG12/90fpX6RgeoNjZT
    2H+Qw1ClfIn3sIJUV1cFr8J92QIiB6ENJtWuUiBPTXadXOMTBL7MHnkR3T5K9DJN59A2tb
    gwforO8Ee2iWBqbXkNvEqCsH1XgNy5eX6MUPvfdNQMwUJIpLk4PWoZA8EpIPTWa/CLpNW3
    V8Iztvsg8JFyFM3Dw/e+LJSM/33+AlbPmVwV1Poyr7M79Szi566AtrZOht3EAJ4ipxVwKr
    4UhncKJzEGmug7zjr/hd7j0vywsmikn3AjGbKfzl5WzCZYVw6YRmn63UarXWO3Bow/4ENq
    UQptleCa0zjLnfTepVIEm1XCH2p4k1vfRYYkmmCnAUEyZuhD5L1FxCSvkdahuXnPDG2t0R
    82sTI9vBy9ey1h9YoC7a+Kl4HZPZRtUYtmlRvJPzdtTQpl0T9BCaQ9joGu2+tSvUttUS1o
    sQBfHskKqq6CoX2T8ELS/stJ7tZo8P503pNnup7Y8ElLjoh/AATqu87O84M3+cHRzaeJ8X
    toMEYuW0TZoPY3S+YSkxrNRgvjNfCDf5XfJYU6t6d31FQn6jRzsZSR8dgFphun7lC/PwUU
    numFOikVPcjZM9tpowxSnjL1+zI7nO/t4vvbzD9hPz24KWNTqg+xfRp27Dtw
X-ME-Proxy: <xmx:3EMZa8HGf6cR-juR531hLLFjSdZy1xuLDLtQUrbC-SvFCF1Bc6qbSg>
    <xmx:3EMZa-w7JmOj213wpPqvp24jmpCMb5PcRLmilXGY8dp9vemM463Lpw>
    <xmx:3EMZa1vZQ8Wbka08BsZ6ivPTJdiRNCU2Rt3xVA9i18p6pYejzFaXJA>
    <xmx:3EMZaz1h-sSlIB7N5GO9bsA8BP__1twBwRLE-Ko_YdYnCeIorjTztw>
    <xmx:3EMZa2Tr3XMiVEtz-FNLJGcRN64FMfAx3cQBvhriumkhaR-RXS6rZ7Ap>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:04:43 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 74b864f9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:42 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:20 +0100
Subject: [PATCH v4 2/9] t/helper: report number of layers in "read-graph"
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-2-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

We don't have an easy way to tell how many layers the loaded commit
graph has. While it would typically match exactly the number of layers
in the commit-graph-chain file, that's not always the case. For example,
when some of the layers are corrupt then we'd only load valid layers.

Extend `test-tool read-graph` to report on the number of loaded layers
so that we can test for this and expose this via `graph_read_expect ()`.
Note that this also requires us to report on the "base_graphs" chunk, as
otherwise the number of expected chunks would be off.

Adapt tests to use the helper.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 t/helper/test-read-graph.c    |  9 +++++++++
 t/lib-commit-graph.sh         | 20 +++++++++++++++++---
 t/t5324-split-commit-graph.sh | 37 +++++--------------------------------
 3 files changed, 31 insertions(+), 35 deletions(-)

diff --git a/t/helper/test-read-graph.c b/t/helper/test-read-graph.c
index 9642e55b8c0..5c1fa9f5596 100644
--- a/t/helper/test-read-graph.c
+++ b/t/helper/test-read-graph.c
@@ -13,6 +13,12 @@
 
 static void dump_graph_info(struct commit_graph *graph)
 {
+	struct commit_graph *base;
+	size_t layers = 1;
+
+	for (base = graph->base_graph; base; base = base->base_graph)
+		layers++;
+
 	printf("header: %08x %d %d %d %d\n",
 		ntohl(*(uint32_t*)graph->data),
 		*(unsigned char*)(graph->data + 4),
@@ -20,6 +26,7 @@ static void dump_graph_info(struct commit_graph *graph)
 		*(unsigned char*)(graph->data + 6),
 		*(unsigned char*)(graph->data + 7));
 	printf("num_commits: %u\n", graph->num_commits);
+	printf("layers: %"PRIuMAX"\n", (uintmax_t)layers);
 	printf("chunks:");
 
 	if (graph->chunk_oid_fanout)
@@ -28,6 +35,8 @@ static void dump_graph_info(struct commit_graph *graph)
 		printf(" oid_lookup");
 	if (graph->chunk_commit_data)
 		printf(" commit_metadata");
+	if (graph->chunk_base_graphs)
+		printf(" base_graphs");
 	if (graph->chunk_generation_data)
 		printf(" generation_data");
 	if (graph->chunk_generation_data_overflow)
diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
index c41b7e62c79..e7ee4003d6c 100755
--- a/t/lib-commit-graph.sh
+++ b/t/lib-commit-graph.sh
@@ -47,12 +47,16 @@ graph_git_behavior() {
 #   -v <version>: Require the specified generation version.
 #
 #   -o <options>: Require the space-separated list of options to exist.
+#
+#   -l <layers>: Require the chained commit graph to have the number of
+#                specified layers.
 graph_read_expect () {
 	OPTIONAL=""
 	NUM_CHUNKS=3
 	DIR="."
 	GENERATION_VERSION=2
 	OPTIONS=
+	LAYERS=1
 	COMMITS=$1
 	shift
 
@@ -64,8 +68,8 @@ graph_read_expect () {
 			shift
 			;;
 		-c)
-			OPTIONAL=" $2"
-			NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
+			OPTIONAL="$OPTIONAL $2"
+			NUM_CHUNKS=$(($NUM_CHUNKS + $(echo "$2" | wc -w)))
 			shift
 			;;
 		-v)
@@ -76,6 +80,15 @@ graph_read_expect () {
 			OPTIONS=" $2"
 			shift
 			;;
+		-l)
+			LAYERS="$2"
+			if test "$2" -gt 1
+			then
+				OPTIONAL=" base_graphs$OPTIONAL"
+				NUM_CHUNKS=$(($NUM_CHUNKS + 1))
+			fi
+			shift
+			;;
 		*)
 			BUG "unknown argument for graph_read_expect: $1"
 			;;
@@ -89,8 +102,9 @@ graph_read_expect () {
 	fi
 
 	cat >"$DIR/expect" <<-EOF
-	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
+	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS $(($LAYERS - 1))
 	num_commits: $COMMITS
+	layers: $LAYERS
 	chunks: oid_fanout oid_lookup commit_metadata$OPTIONAL
 	options:$OPTIONS
 	EOF
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index 84ae9a202aa..ac614b5e878 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -559,14 +559,7 @@ test_expect_success 'setup repo for mixed generation commit-graph-chain' '
 		done &&
 		git -c commitGraph.generationVersion=1 commit-graph write --reachable --split=no-merge &&
 		test_line_count = 2 $graphdir/commit-graph-chain &&
-		test-tool read-graph >output &&
-		cat >expect <<-EOF &&
-		header: 43475048 1 $(test_oid oid_version) 4 1
-		num_commits: $NUM_SECOND_LAYER_COMMITS
-		chunks: oid_fanout oid_lookup commit_metadata
-		options:
-		EOF
-		test_cmp expect output &&
+		graph_read_expect $NUM_SECOND_LAYER_COMMITS -v 1 -l 2 &&
 		git commit-graph verify &&
 		cat $graphdir/commit-graph-chain
 	)
@@ -592,14 +585,7 @@ test_expect_success 'do not write generation data chunk if not present on existi
 		done &&
 		git commit-graph write --reachable --split=no-merge &&
 		test_line_count = 3 $graphdir/commit-graph-chain &&
-		test-tool read-graph >output &&
-		cat >expect <<-EOF &&
-		header: 43475048 1 $(test_oid oid_version) 4 2
-		num_commits: $NUM_THIRD_LAYER_COMMITS
-		chunks: oid_fanout oid_lookup commit_metadata
-		options:
-		EOF
-		test_cmp expect output &&
+		graph_read_expect $NUM_THIRD_LAYER_COMMITS -v 1 -l 3 &&
 		git commit-graph verify
 	)
 '
@@ -634,14 +620,7 @@ test_expect_success 'do not write generation data chunk if the topmost remaining
 		done &&
 		git commit-graph write --reachable --split --size-multiple 1 &&
 		test_line_count = 3 $graphdir/commit-graph-chain &&
-		test-tool read-graph >output &&
-		cat >expect <<-EOF &&
-		header: 43475048 1 $(test_oid oid_version) 4 2
-		num_commits: $(($NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS))
-		chunks: oid_fanout oid_lookup commit_metadata
-		options:
-		EOF
-		test_cmp expect output &&
+		graph_read_expect $(($NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS)) -v 1 -l 3 &&
 		git commit-graph verify
 	)
 '
@@ -674,14 +653,8 @@ test_expect_success 'write generation data chunk if topmost remaining layer has
 		done &&
 		git commit-graph write --reachable --split --size-multiple 1 &&
 		test_line_count = 2 $graphdir/commit-graph-chain &&
-		test-tool read-graph >output &&
-		cat >expect <<-EOF &&
-		header: 43475048 1 $(test_oid oid_version) 5 1
-		num_commits: $(($NUM_SECOND_LAYER_COMMITS + $NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS + $NUM_FIFTH_LAYER_COMMITS))
-		chunks: oid_fanout oid_lookup commit_metadata generation_data
-		options: read_generation_data
-		EOF
-		test_cmp expect output
+		NUM_COMMITS=$(($NUM_SECOND_LAYER_COMMITS + $NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS + $NUM_FIFTH_LAYER_COMMITS)) &&
+		graph_read_expect "$NUM_COMMITS" -l 2 -c generation_data
 	)
 '
 

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

