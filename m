Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367235;
	b=4m2Da7ZEmyo9R3/fPfIZMakm/7W6Ss2REB5fSNXw33LUTJc9/yBwZvDMsQPJjJIQjqkZ
	 u8Z9ms6tQat6eWnkBP6r1AZIvmePanGXO7/gbR2Iql/8rRleQzs06MjKq4kV8M2T/JCt+
	 V2iS6HBK4Sv4AdfE288k90jWXtaT9Ft8bxzhhK+EnlS7+h+6pT2Z4cLhYizG59Ot/HxsR
	 WSUJem48KfNSDdNuuJvSszv/LqTqex/9LzLbsMSsDT9oxaXh+KEfXcowDLDW5GoaAYdJ9
	 59Jx9ITVjG+9zdzQL/ysGi3ba47RVR1Cee1VyHZTxgSuFDpd92dRNW5PpdJazZS9q+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367235;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=q8twRmXgggFMZOQhPji2tSeS4MbXxtMFr1WTv207FGk=;
	b=hCb/QgyZztncN+Iec1qTgAMPd3DprimR7sZZ6NUDEihqrqNWwE6tK6jIm3DiBNqp0S/S
	 sGPIH06eM42bnQQ7yNtRkr28AYkBuekNzr6FcWhnV6UQnhQzURFnq35Ueb3Td3g6fneNs
	 Hro/C4v4+4hbpeQukHVXfjcdq929M8DSp8yZnvUmbR4VM/oD2b3WD+uZYBmuczeHhizOD
	 iUddQvAv3Dv1KtOcwIcDh4asr33zq0I3vWIowHNkjV5EQ1tg+6pfcdfwi507McneGarg4
	 rkByAzoEm7y/0sCapSaLweybK+x9u/az6gJBXt0IUh1uaYXBcATEhMVQlQDQBXBv8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=MtQ4GzY6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fMJNxaQg;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F858606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F858606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=MtQ4GzY6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fMJNxaQg
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 6AA0D1D00187
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:53:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 01:53:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367234;
	 x=1796453634; bh=q8twRmXgggFMZOQhPji2tSeS4MbXxtMFr1WTv207FGk=; b=
	MtQ4GzY696M1ai3NAGXKqbSLViIZHuGK1LTVexFrqq77YceeJtgW1kjQM6EgTLN/
	fxqOPeeeXCDP2i7AWOxfw9PW97lT+MVJKJ6zkBHuK80w2hK2seXP5ZHy9vQ6MJ7X
	iytjcb3dDalF2SnuqmoO+8+STVDzuZ+36+BSwFGwoRGvCEg9hq9gcGBJ47oeSGiw
	NZFXBa+KUJEo5NiYdK303a/emN8s2UY8CZhUmY8Gj01NC45TfmQdKTAI5/Bpu0vV
	grgsAPiPl5+7b1Rdp7rzRp6iHkrraYw5gfSaIudb+C/IM4h9PBzE4ZLuG4LxOaSb
	jDw5V3Co22Swe/Y1CSfQNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367234; x=
	1796453634; bh=q8twRmXgggFMZOQhPji2tSeS4MbXxtMFr1WTv207FGk=; b=f
	MJNxaQgCc6vz8yRHSONBGwc5kPL/U691+7EanfJGLQBdgkuPwowqJrj40DqzPKbl
	foiL7W1PuLE6ZGlD/onk8DIheU/wni/4c+XjlA+zF6djU4TCgIOoZrPPmmLJ8b36
	H9GwT/MIr2EIHXonQVJNnK12wEfoQUCp00j72NxU+fR5BiGww0S4W1vxD+Z7QEo6
	IVFBTP7Zojoh4HXyrK3gzzdcgGDLedz/PniBNoIxOrol0LDu/kAbDlkisjA8oReJ
	QxBoe0mRBnfoBzrCKBEWD8K2JaUM90nJm0UhFfFrF8GPpmacMvxG4ioN9eCwsta2
	WlCeY84uuNMc26oFyW+NA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367234; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f6I6AeaZJKbaRXjYLFp9N7rFgt0gq0O/hbMEFP6J2lrdKvC
	vKajkrGIBCWLgO8DuigKSllimRCyn+E5vaasR6S6uGkIm5/tboXcCX6Z4qIiPrDe
	FyuknX2WSJbZr7xdkaywTmlWkf1ZfFDKXKd4qhfVA7/8PxNEOo/+soU1f0hW48I7
	aq9OA4ZN06Jz623t8lKpv3mWNMTlH8slzYD37ssZvm/4c55lNwEvzffYsEJLEoMD
	Ym/0V5y3Ra3Lqz5jP5VQ8rYAn8Org+YpXsYbgPOkxgxqGCBidr2wht+0sBjqXRJZ
	SrEweS1ZLNuWtY0M7ikVMPwmPmfQFIMhxV1yzxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4WkJNQXp47MIT/2hv1jo6MpC4LW6fKnTuA04hh+TMkQ=:zUmFbcSwaKVwbstZ/b5ptLtCg5MI8PrM+yXF84Oa2BA=;
X-ME-Sender: <xms:gmMSa2IhegaKIHb0j2Kn7kidoehUQ1ldhZurDzuAw9J1cBsrBn3RAQ>
    <xme:gmMSa1IDhaGBsrKdQSU8OhKqEByhV09-JM9Kh5I7jZFLsWhGVVLSNJYE1rZIYa11A
    3t6PXfLinQxqgkFpv1efpx1Fremu2PV8C2cqwySe5d7lB89EEY76D0>
X-ME-Received: <xmr:gmMSa7sjIOBiyXdIRX5bQDhBrYXWoAGy__Pss4d4qqsg0uC5WbXjOp4IO3Qe_hnWUMtQuA>
X-ME-Proxy-Cause: dmFkZTGiquSivHrlkLe77Bt0wyu0vU2HIIyCDuJXn2PdGTKTdi3G/ucrQS7cTBdPHoq4Wb
    OPQNtNlMmmhXBYPizrcHbvIxijo8Hx8ewFULBdH/ErtsojB2YsH9L8gzbUgc8YwnvygZFx
    SCU7Mfn0kFKvrdXnLrKZ2sm3X1DL/U7Nr/UZK4grqWwG/H5xEnSyn8zMn7ik85tT8Bcex9
    kgGIQwurGcxOeXZi+2SDL/PTZXgcJjRHeAWFb+i2MrOLRT6rc1TDyEOMuY8H0rG+QMB6ar
    22sVaIkWaemFI/LYpXOOaYhwjzMYQNeTny/7z90TLFGV+U6Rv+JC4bpJixcjm5EzWHNIgk
    9LbLazb5KGQ9thE/QnTDnLsi04KSinUmPpT+jvDZKi69/jTA7CwnOrzFPe+24DDrn8Zg5z
    yWj5GFMcC0n8CV/IiavJHqKoY4ABtPI/3jFS+/HiaHbiRBb9JCYZ9hVsrUfMRg+FEVlAsy
    zox5/mXE5rmQI7jd1GRQFsi8DOuA3AuRDbjRAPpP+pZAZyzyxiirhPqmwFFBQoYuspVu2J
    Uf3r6YuEhSFkw6m21v/X12SZL1l9El0Bgb7zDyzZXpnlxhuM0wBojZsQzDDZkXNB8JFIvN
    DeUx2wINUW8pP/Xwxtg1X/jCyAOlN2GiayfTkl6ovYbOq9HDCtZL46zkUbFA
X-ME-Proxy: <xmx:gmMSa6RGTUEEIyMDMCxDHbVTe-0zI0VrzR9fKWwxKigt-iugRRjwMw>
    <xmx:gmMSa5Ohzz8DICLQYOwugQUfwGoilLZYJVdi5XosLZQZE9lTWvki_w>
    <xmx:gmMSa3YrrHJnuNmy07kOPay_7bIHyO7LXY8IkfobTOMmG_a2LlO0gQ>
    <xmx:gmMSa7yYDW_Oc70PScaaL1xcm6rKoBG1IXmTcxgqga6UO8ABV8chJA>
    <xmx:gmMSa7MhVIjte1za64ZXtMoIdJKt9ucwEXKjiYYa6UfAs-o1GgnRa7kn>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:53:53 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 002eda08 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:53:52 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:37 +0100
Subject: [PATCH v3 2/9] t/helper: report number of layers in "read-graph"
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-2-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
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
 t/lib-commit-graph.sh         | 17 ++++++++++++++---
 t/t5324-split-commit-graph.sh | 37 +++++--------------------------------
 3 files changed, 28 insertions(+), 35 deletions(-)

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
index d3963dc89ca..dade9d3ce59 100755
--- a/t/lib-commit-graph.sh
+++ b/t/lib-commit-graph.sh
@@ -41,6 +41,7 @@ graph_read_expect() {
 	DIR="."
 	GENERATION_VERSION=2
 	OPTIONS=
+	LAYERS=1
 	COMMITS=$1
 	shift
 
@@ -52,8 +53,8 @@ graph_read_expect() {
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
@@ -64,6 +65,15 @@ graph_read_expect() {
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
@@ -77,8 +87,9 @@ graph_read_expect() {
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
2.98.0.rc0.245.g55e557da3a.dirty

