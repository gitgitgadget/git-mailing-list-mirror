Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367233;
	b=tkzEeQ+Rl+9fe+StD6BRf53lDjX8k0xhGdpHSBE2BaurCV5sHzyDCFvk5e2YltBbA7f/
	 5OD7yHTB58Og9mtRTOlzOCMArTR2YMGDFKrGPT+Ucx9UEeqvGih7wUgagTR/jJYhZxK8K
	 FOaeWMRK/RNHPhdCABR17g4FDkRVnDEG5res5CmAu+6R0j3uQIKsSC7OsDqm1JRSrurkm
	 udsjumxbcn9IDEeP/QowUMcB05FAbmbCGtr9byB4jvNDbumI3JnyfRQJhIBlQ9BoqXtD1
	 OXaBzeL68QYNQsgrqKSY5BTVqoSNZjV9vcYD/hAw6W1aayiBxqGodpvGYSCXXKtZhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367233;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=EhU5+TrfZ5ifb8w1VsmrCqMB38wtIlcXT8YDET6kQH4=;
	b=COFsErGoJYpZvFED5ckwTzR5p+0ymFX9mxpNAuWc427amHqmemDK3rdz5bAm/l6i85DA
	 ULRqp17KX3yXqT0Qd5nsAQgD05rxYHJW7xEgk2YJjJdpmzJw5uM26oma2fOTkwJwSP1zb
	 g4iB2vMmKM8niMIC2gLo1ILZPJaqyveUNn43eWwLKlrjtOV8tnsx99AvOyWOP8OMkV3V/
	 SsR7zJM0d+CBSp1FLUG9frD+Cyn07SCd4fN6PSc/4gpQOQwbxbhIJGrP25wKN3aHfnCa9
	 o4b8fz5gXg01bfN32+pTwEQo5oUU/Xghfh10xaoZCpm6iYUBWzeIXGzoyPWSPdETUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b="Lkpk/ujq";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="zRf/oQxS";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C53606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=Lkpk/ujq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zRf/oQxS
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CD9B37A0187
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:53:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 01:53:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367231;
	 x=1796453631; bh=EhU5+TrfZ5ifb8w1VsmrCqMB38wtIlcXT8YDET6kQH4=; b=
	Lkpk/ujqfC/mAKjPbp6m1kOnynmaT46VTOuAPOgGGeLfWKUQ0MneMAZXNUmNGHXv
	tauIPSHjZKxdnUMIRZcvqDpfgWe4GxfV0vbAgNR6JcNcK+XyAD88TWZ1QJjvn0XL
	fgOAnpo8xwmoDMg1n2nf01NIvmFPmhQbXRjpbXa3C/3iccHBBTNfi1KIsDHVYy+s
	OkRjd2bIlqFe7qzYR7Uq9FjTfp0mZ8ROCu4WVTklEVMeYCtYOdQOCI0C3coLIlkm
	IFMtLUtapa0/0bqv4XLIbKoCGIE5U9G9shWKLsuUUUBoESjUWjZImkrgSddxVPUv
	UC4r3Bi4ESTNagrmuSuQZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367231; x=
	1796453631; bh=EhU5+TrfZ5ifb8w1VsmrCqMB38wtIlcXT8YDET6kQH4=; b=z
	Rf/oQxSTvXnSwNxubo23SRU2RT7M+Mr0kLAYYCu/nRWMzwGT6ohO8MInXzqBuI/j
	azXhinp/KJZhx20Z33fEn9SDPKLskEeb9ITgvcu+EYBbf9YmU5UMmI8CC1kofdPj
	2rFypqQuf1FaZtbK8MjOo4DdhTnPfoBZZK53dsWqKvBGfcOERfpv7Waj57qoSFwk
	yc7v8U+5MBMddiMaoqpaE9KuNMUkVi0GMVCuT+fZx0LjWQLXAiXgY4rE0yZ5K8hD
	xoni8FO3SQQAk9k4QTtTj460UptKOQuV4q7T1LcX3lWZJZuiZQeg4OoLIJcL0xIp
	gG1lOuss7Jdf6frAA7SKg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367231; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:q04WehkQ+97nw+BfxsJZRt0SPJe60BKDvncgOzPvblOcTdU
	jTm8rbk9xunaClvHL8gjJTStv3YM7S9cRYXuSVaTQ33jKIeeq+TsACJuiXqA238f
	E/jDKwT9wRLIPfMgYR5NLmhc6CVjZEtGP2cS8OhU+ywYfXfSgq62LCkvvOpHkd/P
	LSDMjKLb1ZrAkCQ3Fo8Ahu2608TSUMRJKxKfsinkrhejWIK2PHaEFt571kF+Rvmh
	Gnjm0wcoY6VyrIEZZBR6GlHgRGdP0v1wQYDnUCWqNwqbVMu65sljkV3dBfATyAAE
	qb+EnQWt+7Z0xbH469UNksNZ0NCPGmggMRhAzEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ET/q4aiZjhx7VPJ9pEZcrv/0WhDaBbx1uGUr2quNd2I=:0UE7JBLM8NmzG8OFw8+ECDmWOaMHoR/9BPQyITzzQH0=;
X-ME-Sender: <xms:f2MSawPFTGt9r97qq1qvSE8h_Z-V1A65Q9HS-a40WjuKkYrA3e9uJw>
    <xme:f2MSa99Uo0QZfdfMHy82lMtOT8cEmmGKwU017Ci4e9u9lT-RZaFHPkd4AXBWO2RUO
    2c48HQTCdjIloarQ1iiRDJOhRTJxK8Zsho14qc3pKSwQT8m50YFKz8>
X-ME-Received: <xmr:f2MSa8SKSQXGM9SP3kJOA2QmNNDg4DpJBTW2wO90VmcW_sLsOaHy-mXNcA7fPdg3I52Rug>
X-ME-Proxy-Cause: dmFkZTEyu2NTtxUmiQ0IPi/2BIHAJM93KiABaT8UYTpIJoQD0G0wIvTFWXz6ZhozUOuz3D
    xYJoxdNa6zx6S/7vGjguTUirAL72pIFqa3JO0vaRJSLC8LtRPiGCZaI4TBG946mfho/RyP
    PqVkldGV39XPCmrdBrK9X2kSPIRoDJsYiwPd7zLJn7cRfH6uM6E1qBndY0k32MQAS6uGsk
    jkrNtGZtoKCLOxThiLHXYWsU+ZfMPJIQKFsbpEWB9/cEexw/kL2sbnK5cRacN4l96UMwHm
    w5ZsdNYgK+dgJNfyPQU6tO8TUO0B6RIgSaD2pJAzoaZEzaBm4xtmk0P9ttj0lKfOeNDKUm
    t+mHeY3wk4hcWOnOiu+Y7nE7rc6HpSDpO6GU9dKC1kqMw86AF76x0etf4oCNlY6rrYtIk2
    bm4GwIvFo3J9hAAn1bxs9R/48BTtDDHovPpWgvg0kWN5zgSwZKf6AcIBEqGLwKSWFBZ96u
    ZOousViPOqBSpvMC1mhTXsrHle4pu5gTeY1CgQF7a7aWD3nrfoY2dT98kZ4uDNkaXRo+yh
    pHnb6SloyM3Tm93TDPg7af2deTWgAnX1/WLo912MyCpvjSWj162h+ZLVpQspgqpMGVVVOj
    bCujecwkTXvKsmi0BLUPW5C0i31GzgkCnLiFzbhKBg3Vy7bV8rJKJSUuIzBQ
X-ME-Proxy: <xmx:f2MSa3k7zBCABKXHX3_B1Jv5-0IxXPBsZFHSzWQNHr-reb3OS5PtnA>
    <xmx:f2MSa0Q-MRNECY4GXUkvoTTCG6y3kQ1E5vZz8Jg6xWD-uOcMQXh3GA>
    <xmx:f2MSa9PoLhcL_fQtJOfmXVZUkink3ZfftvHPRE5tOcAS9ZdS6prEzg>
    <xmx:f2MSa1XHlSiuMlZyh5JIrKXtuiBNzioih9UmT_b9wfpSZcwxwXP4Pg>
    <xmx:f2MSa_xN-PlZ00nnGM9gZaIr-ayXVPYHMpvYZ_85gDMQt6yhCzbZE4Ny>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:53:50 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3e5929ba (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:53:49 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:36 +0100
Subject: [PATCH v3 1/9] t: deduplicate `graph_read_expect()`
 implementations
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-1-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

The function `graph_read_expect()` is a wrapper around `test-tool
read-graph` that makes it easier to check whether the commit graph has
the expected format. Besides the number of commits covered by the graph,
it also allows us to check for optional chunks and other options.

The canonical implementation of it lives in "lib-commit-graph.sh", but
it isn't generic enough to also support use cases in t4216 and t5324.
Consequently, we have three different implementations of it that are all
very similar.

Refactor the canonical implementation so that it properly parses
arguments, which makes it more flexible, and replace the two specialized
implementations with it.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 t/lib-commit-graph.sh              | 52 +++++++++++++++++++++++++-------------
 t/t4216-log-bloom.sh               | 15 ++---------
 t/t5318-commit-graph.sh            | 34 ++++++++++++-------------
 t/t5324-split-commit-graph.sh      | 32 +++++------------------
 t/t5328-commit-graph-64bit-time.sh | 10 ++++----
 5 files changed, 64 insertions(+), 79 deletions(-)

diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
index 89b26676fbb..d3963dc89ca 100755
--- a/t/lib-commit-graph.sh
+++ b/t/lib-commit-graph.sh
@@ -39,30 +39,46 @@ graph_read_expect() {
 	OPTIONAL=""
 	NUM_CHUNKS=3
 	DIR="."
-	if test "$1" = -C
-	then
-		shift
-		DIR="$1"
-		shift
-	fi
-	if test -n "$2"
-	then
-		OPTIONAL=" $2"
-		NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
-	fi
 	GENERATION_VERSION=2
-	if test -n "$3"
-	then
-		GENERATION_VERSION=$3
-	fi
 	OPTIONS=
-	if test $GENERATION_VERSION -gt 1
+	COMMITS=$1
+	shift
+
+	while test "$#" != 0
+	do
+		case "$1" in
+		-C)
+			DIR="$2"
+			shift
+			;;
+		-c)
+			OPTIONAL=" $2"
+			NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
+			shift
+			;;
+		-v)
+			GENERATION_VERSION="$2"
+			shift
+			;;
+		-o)
+			OPTIONS=" $2"
+			shift
+			;;
+		*)
+			BUG "unknown argument for graph_read_expect: $1"
+			;;
+		esac
+		shift
+	done
+
+	if test "$GENERATION_VERSION" -gt 1
 	then
-		OPTIONS=" read_generation_data"
+		OPTIONS="$OPTIONS read_generation_data"
 	fi
+
 	cat >"$DIR/expect" <<-EOF
 	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
-	num_commits: $1
+	num_commits: $COMMITS
 	chunks: oid_fanout oid_lookup commit_metadata$OPTIONAL
 	options:$OPTIONS
 	EOF
diff --git a/t/t4216-log-bloom.sh b/t/t4216-log-bloom.sh
index f57a3d66215..94cbe9f16ea 100755
--- a/t/t4216-log-bloom.sh
+++ b/t/t4216-log-bloom.sh
@@ -6,6 +6,7 @@ export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
 
 . ./test-lib.sh
 . "$TEST_DIRECTORY"/lib-chunk.sh
+. "$TEST_DIRECTORY"/lib-commit-graph.sh
 
 GIT_TEST_COMMIT_GRAPH=0
 GIT_TEST_COMMIT_GRAPH_CHANGED_PATHS=0
@@ -43,20 +44,8 @@ test_expect_success 'setup test - repo, commits, commit graph, log outputs' '
 	EOF
 '
 
-graph_read_expect () {
-	NUM_CHUNKS=6
-	cat >expect <<- EOF
-	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
-	num_commits: $1
-	chunks: oid_fanout oid_lookup commit_metadata generation_data bloom_indexes bloom_data
-	options: bloom(1,10,7) read_generation_data
-	EOF
-	test-tool read-graph >actual &&
-	test_cmp expect actual
-}
-
 test_expect_success 'commit-graph write wrote out the bloom chunks' '
-	graph_read_expect 16
+	graph_read_expect 16 -c "generation_data bloom_indexes bloom_data" -o "bloom(1,10,7)"
 '
 
 # Turn off any inherited trace2 settings for this test.
diff --git a/t/t5318-commit-graph.sh b/t/t5318-commit-graph.sh
index 6cecfbeaa1d..156324da977 100755
--- a/t/t5318-commit-graph.sh
+++ b/t/t5318-commit-graph.sh
@@ -77,13 +77,13 @@ test_expect_success 'exit with correct error on bad input to --stdin-commits' '
 	# valid commit and tree OID
 	git -C full rev-parse HEAD HEAD^{tree} >in &&
 	git -C full commit-graph write --stdin-commits <in &&
-	graph_read_expect -C full 3 generation_data
+	graph_read_expect 3 -C full -c generation_data
 '
 
 test_expect_success 'write graph' '
 	git -C full commit-graph write &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 3 generation_data
+	graph_read_expect 3 -C full -c generation_data
 '
 
 test_expect_success POSIXPERM 'write graph has correct permissions' '
@@ -182,7 +182,7 @@ test_expect_success 'commit-graph verify with the --no-progress option' '
 test_expect_success 'write graph with merges' '
 	git -C full commit-graph write &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 10 "generation_data extra_edges"
+	graph_read_expect 10 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'merge 1 vs 2' full merge/1 merge/2
@@ -215,7 +215,7 @@ graph_git_behavior 'mixed mode, commit 8 vs merge 2' full commits/8 merge/2
 test_expect_success 'write graph with new commit' '
 	git -C full commit-graph write &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 11 "generation_data extra_edges"
+	graph_read_expect 11 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'full graph, commit 8 vs merge 1' full commits/8 merge/1
@@ -224,7 +224,7 @@ graph_git_behavior 'full graph, commit 8 vs merge 2' full commits/8 merge/2
 test_expect_success 'write graph with nothing new' '
 	git -C full commit-graph write &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 11 "generation_data extra_edges"
+	graph_read_expect 11 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'cleared graph, commit 8 vs merge 1' full commits/8 merge/1
@@ -233,7 +233,7 @@ graph_git_behavior 'cleared graph, commit 8 vs merge 2' full commits/8 merge/2
 test_expect_success 'build graph from latest pack with closure' '
 	git -C full commit-graph write --stdin-packs <new-idx &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 9 "generation_data extra_edges"
+	graph_read_expect 9 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'graph from pack, commit 8 vs merge 1' full commits/8 merge/1
@@ -245,7 +245,7 @@ test_expect_success 'build graph from commits with closure' '
 	git -C full rev-parse merge/1 >>commits-in &&
 	git -C full commit-graph write --stdin-commits <commits-in &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 6 "generation_data"
+	graph_read_expect 6 -C full -c "generation_data"
 '
 
 graph_git_behavior 'graph from commits, commit 8 vs merge 1' full commits/8 merge/1
@@ -255,7 +255,7 @@ test_expect_success 'build graph from commits with append' '
 	git -C full rev-parse merge/3 >in &&
 	git -C full commit-graph write --stdin-commits --append <in &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 10 "generation_data extra_edges"
+	graph_read_expect 10 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'append graph, commit 8 vs merge 1' full commits/8 merge/1
@@ -264,7 +264,7 @@ graph_git_behavior 'append graph, commit 8 vs merge 2' full commits/8 merge/2
 test_expect_success 'build graph using --reachable' '
 	git -C full commit-graph write --reachable &&
 	test_path_is_file full/$objdir/info/commit-graph &&
-	graph_read_expect -C full 11 "generation_data extra_edges"
+	graph_read_expect 11 -C full -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'append graph, commit 8 vs merge 1' full commits/8 merge/1
@@ -280,7 +280,7 @@ graph_git_behavior 'bare repo, commit 8 vs merge 2' bare commits/8 merge/2
 test_expect_success 'write graph in bare repo' '
 	git -C bare commit-graph write &&
 	test_path_is_file bare/objects/info/commit-graph &&
-	graph_read_expect -C bare 11 "generation_data extra_edges"
+	graph_read_expect 11 -C bare -c "generation_data extra_edges"
 '
 
 graph_git_behavior 'bare repo with graph, commit 8 vs merge 1' bare commits/8 merge/1
@@ -408,12 +408,12 @@ test_expect_success TIME_IS_64BIT,TIME_T_IS_64BIT 'lower layers have overflow ch
 	test_commit -C full extra &&
 	git -C full commit-graph write --reachable --split=no-merge &&
 	git -C full commit-graph write --reachable &&
-	graph_read_expect -C full 16 \
-		"generation_data generation_data_overflow extra_edges" &&
+	graph_read_expect 16 -C full \
+		-c "generation_data generation_data_overflow extra_edges" &&
 	mv full/.git/objects/info/commit-graph commit-graph-upgraded &&
 	git -C full commit-graph write --reachable &&
-	graph_read_expect -C full 16 \
-		"generation_data generation_data_overflow extra_edges" &&
+	graph_read_expect 16 -C full \
+		-c "generation_data generation_data_overflow extra_edges" &&
 	test_cmp full/.git/objects/info/commit-graph commit-graph-upgraded
 '
 
@@ -448,7 +448,7 @@ test_expect_success 'git commit-graph verify' '
 	git -C full -c commitGraph.generationVersion=1 commit-graph write \
 		--stdin-commits <in &&
 	git -C full commit-graph verify >output &&
-	graph_read_expect -C full 9 extra_edges 1
+	graph_read_expect 9 -C full -c extra_edges -v 1
 '
 
 NUM_COMMITS=9
@@ -796,7 +796,7 @@ test_expect_success 'set up and verify repo with generation data overflow chunk'
 		test_commit 2 &&
 		test_commit --date "$UNIX_EPOCH_ZERO" 3 &&
 		git commit-graph write --reachable &&
-		graph_read_expect 3 generation_data &&
+		graph_read_expect 3 -c generation_data &&
 		test_commit --date "$FUTURE_DATE" 4 &&
 		test_commit 5 &&
 		test_commit --date "$UNIX_EPOCH_ZERO" 6 &&
@@ -809,7 +809,7 @@ test_expect_success 'set up and verify repo with generation data overflow chunk'
 		git reset --hard 3 &&
 		test_merge M left right &&
 		git commit-graph write --reachable &&
-		graph_read_expect 10 "generation_data generation_data_overflow" &&
+		graph_read_expect 10 -c "generation_data generation_data_overflow" &&
 		git commit-graph verify
 	)
 '
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index bf7ba0e5580..84ae9a202aa 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -4,6 +4,7 @@ test_description='split commit graph'
 
 . ./test-lib.sh
 . "$TEST_DIRECTORY"/lib-chunk.sh
+. "$TEST_DIRECTORY"/lib-commit-graph.sh
 
 GIT_TEST_COMMIT_GRAPH=0
 GIT_TEST_COMMIT_GRAPH_CHANGED_PATHS=0
@@ -27,27 +28,6 @@ test_expect_success 'setup repo' '
 	EOM
 '
 
-graph_read_expect() {
-	NUM_BASE=0
-	if test ! -z $2
-	then
-		NUM_BASE=$2
-	fi
-	OPTIONS=
-	if test -z "$3"
-	then
-		OPTIONS=" read_generation_data"
-	fi
-	cat >expect <<- EOF
-	header: 43475048 1 $(test_oid oid_version) 4 $NUM_BASE
-	num_commits: $1
-	chunks: oid_fanout oid_lookup commit_metadata generation_data
-	options:$OPTIONS
-	EOF
-	test-tool read-graph >output &&
-	test_cmp expect output
-}
-
 test_expect_success POSIXPERM 'tweak umask for modebit tests' '
 	umask 022
 '
@@ -60,7 +40,7 @@ test_expect_success 'create commits and write commit-graph' '
 	done &&
 	git commit-graph write --reachable &&
 	test_path_is_file $infodir/commit-graph &&
-	graph_read_expect 3
+	graph_read_expect 3 -c generation_data
 '
 
 graph_git_two_modes() {
@@ -112,7 +92,7 @@ test_expect_success 'add more commits, and write a new base graph' '
 	git merge commits/6 &&
 	git branch merge/2 &&
 	git commit-graph write --reachable &&
-	graph_read_expect 12
+	graph_read_expect 12 -c generation_data
 '
 
 test_expect_success 'fork and fail to base a chain on a commit-graph file' '
@@ -471,7 +451,7 @@ test_expect_success '--split=replace replaces the chain' '
 	ls $graphdir/graph-*.graph >graph-files &&
 	test_line_count = 1 graph-files &&
 	verify_chain_files_exist $graphdir &&
-	graph_read_expect 2
+	graph_read_expect 2 -c generation_data
 '
 
 test_expect_success ULIMIT_FILE_DESCRIPTORS 'handles file descriptor exhaustion' '
@@ -570,7 +550,7 @@ test_expect_success 'setup repo for mixed generation commit-graph-chain' '
 			git branch commits/$i || return 1
 		done &&
 		git -c commitGraph.generationVersion=2 commit-graph write --reachable --split &&
-		graph_read_expect $NUM_FIRST_LAYER_COMMITS &&
+		graph_read_expect $NUM_FIRST_LAYER_COMMITS -c generation_data &&
 		test_line_count = 1 $graphdir/commit-graph-chain &&
 		for i in $(test_seq $SECOND_LAYER_SEQUENCE_START $SECOND_LAYER_SEQUENCE_END)
 		do
@@ -713,7 +693,7 @@ test_expect_success 'write generation data chunk when commit-graph chain is repl
 		test_path_is_file $graphdir/commit-graph-chain &&
 		test_line_count = 1 $graphdir/commit-graph-chain &&
 		verify_chain_files_exist $graphdir &&
-		graph_read_expect $(($NUM_FIRST_LAYER_COMMITS + $NUM_SECOND_LAYER_COMMITS)) &&
+		graph_read_expect $(($NUM_FIRST_LAYER_COMMITS + $NUM_SECOND_LAYER_COMMITS)) -c generation_data &&
 		git commit-graph verify
 	)
 '
diff --git a/t/t5328-commit-graph-64bit-time.sh b/t/t5328-commit-graph-64bit-time.sh
index 09194176053..883bd39dc2f 100755
--- a/t/t5328-commit-graph-64bit-time.sh
+++ b/t/t5328-commit-graph-64bit-time.sh
@@ -29,10 +29,10 @@ test_expect_success 'lower layers have overflow chunk' '
 	test_commit extra &&
 	git commit-graph write --reachable --split=no-merge &&
 	git commit-graph write --reachable &&
-	graph_read_expect 5 "generation_data generation_data_overflow" &&
+	graph_read_expect 5 -c "generation_data generation_data_overflow" &&
 	mv .git/objects/info/commit-graph commit-graph-upgraded &&
 	git commit-graph write --reachable &&
-	graph_read_expect 5 "generation_data generation_data_overflow" &&
+	graph_read_expect 5 -c "generation_data generation_data_overflow" &&
 	test_cmp .git/objects/info/commit-graph commit-graph-upgraded
 '
 
@@ -46,7 +46,7 @@ test_expect_success 'set up and verify repo with generation data overflow chunk'
 		test_commit 2 &&
 		test_commit --date "$UNIX_EPOCH_ZERO" 3 &&
 		git commit-graph write --reachable &&
-		graph_read_expect 3 generation_data &&
+		graph_read_expect 3 -c generation_data &&
 		test_commit --date "$FUTURE_DATE" 4 &&
 		test_commit 5 &&
 		test_commit --date "$UNIX_EPOCH_ZERO" 6 &&
@@ -59,7 +59,7 @@ test_expect_success 'set up and verify repo with generation data overflow chunk'
 		git reset --hard 3 &&
 		test_merge M left right &&
 		git commit-graph write --reachable &&
-		graph_read_expect 10 "generation_data generation_data_overflow" &&
+		graph_read_expect 10 -c "generation_data generation_data_overflow" &&
 		git commit-graph verify
 	)
 '
@@ -70,7 +70,7 @@ test_expect_success 'single commit with generation data exceeding UINT32_MAX' '
 	git init repo-uint32-max &&
 	test_commit -C repo-uint32-max --date "@4294967297 +0000" 1 &&
 	git -C repo-uint32-max commit-graph write --reachable &&
-	graph_read_expect -C repo-uint32-max 1 "generation_data" &&
+	graph_read_expect 1 -C repo-uint32-max -c "generation_data" &&
 	git -C repo-uint32-max commit-graph verify
 '
 

-- 
2.98.0.rc0.245.g55e557da3a.dirty

