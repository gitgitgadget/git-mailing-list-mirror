Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817878;
	b=I1lmoOAhnh1Yn792ZNsbQw1psB6QE6yQrg4ZBMufRDSI16UX3Lmb18nEkL4F0amU3JR7
	 lew6aTXobwrFdkPaEPOzbZNrNxNfRq8mGJoyzlbzBaynI8HMtIC58DPKyYuQA7ye6P7kC
	 oJpubze/Xf/CoGXoP3c03LAH0znDpXZ4tAcdokI3eATaFIu92aDJAHSYkRvTLidmG4TON
	 he/Xx4YgkgWolAKKTMUpvl6wOVlQtYm9fg5M2e+q3Tu2lu8nFWterZWdsX80SwdqdZkOV
	 ZxWCfwceaPWodHfUAhb07q+m34aLM5ik1xDAwLNnT7Q4vzM2W5hI8fVTdlDRqpiWlGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817878;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=YissRQbecg+51BKkYvAUxL95rjyorK3BgIIWIYYcZMI=;
	b=mqeUUlmbkeGE8+KVY8u7xnSH2/TLtNhrtw8NZlowmrsRygI/a9V+tvYcgozHNj/fnirY
	 J3xPlawkumHiYIYDcOleXbljiSmNwRFciMkiWzxKI4XMlWu9ao8mYFjcoivxUzVHeA3q9
	 MZSy58roOGoC4QBrN24U4mFe5O1TGjNt2sjA2y3d7BGRMl1WEkfAGYkMW1CgoQH6O1ORw
	 XXpU6yjD459MrazUWTCIFmdgWQY7jmH7PkeU1U3uuL1FYJgvwWvx5ITAS/U4aTiWXFYwC
	 qq2pyrr1p85wQ6IkkL9zulAEgLhnvY8fCW3S97e1mImttnKP8xO1l18RlRduRB7IPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bLUFFuqj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VhGNin4O;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F04C606A33E
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F04C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bLUFFuqj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VhGNin4O
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B9E2E7A02DF
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:04:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 07:04:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817876;
	 x=1796904276; bh=YissRQbecg+51BKkYvAUxL95rjyorK3BgIIWIYYcZMI=; b=
	bLUFFuqjmge8tp/09d5/igoGmvKZZv0gjIEp0NkvWaNNVX0DygBLXKz3ZLFkrEoH
	sErnIGse8atjgEfTIVVMN3jjaD5RYVWPSgRKmuHHZSToL4R70EY3FvCwxPXE63nU
	yJMuHLYqZaatZrUCfmJP7mO5ZieJLgo6V0ybciZpvzyKd0dg6VoVg+3XdA22MyLp
	eLTkdWGgFYngO4xP8jyd/QEVhFFYOw+g2n+b6V8l/vNoutm6l2DrDUSSxoCtalvi
	/hvI2OqkPjYGafzVjm5DpBncOIJEKshbotDVpEa40DdwciAm/qHST042M+sC6Y0e
	0S3drr5JWiC585NUovxoUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817876; x=
	1796904276; bh=YissRQbecg+51BKkYvAUxL95rjyorK3BgIIWIYYcZMI=; b=V
	hGNin4Ojcpfq56w8+mF9meAyAXDaHRhE2SdBMQBaRs4dK5XDkHGnZK263+j29Z8p
	gVwY0dD+GaSrnfIzw/8I39YwKyu4budC5Of9L/jMkC8x6gLlyUELacmzxK4Ptawp
	hCgcABVs/WefxzpfNu/W+uuLis/B68QROobyucRQd8DsugxSPW3sAmDzYpbOebz2
	XEr9AJfkVYkBySxj1DGctc6mGjvXxHB3+Ge4rB+jX1qGNNzv78bRB9+yeTIkFUBv
	/HXu96FxGCC99igdHYACa9mKFbvorqkwjli035ptmRKCLqPTpGU2wZbnKDjTpSI2
	kN0dWcfwJGSfkCBlOvs8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817876; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XpmlWSZEVGrXIn/KUhzZZ1LAAijuvgnv3LgVkv6KoRaOxDv
	B6gs/X/rcFahLZQI66Hp4vhrcpnBYcvfCgcHHwisdJiWd+1gX7M+9UCYOoPvyXLF
	vq9XXxSZo5VzP6Wyh8Lf60M9aezPp82qNz1zvlqMz7+zzHKCfXxVGfa4v+HNRYcD
	A8nxci9Yx63oIVtrVuThcfolJ9C+oJ0Ori9b5TFjC8oqVIwP29pRiTvkxeCLml6C
	668OmijUFjO5v933WfHo0sK0f048oP6ssoZSdVYHQkq1B54wa4QMGZq1c3zn+aG1
	TITvFmy0UI5+ATRe8GJw9ov5Q0TJRi77QL5GRBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TAn71eoWPStFBiqEun8+c5irjRslo2tm4NpxvwoF8ao=:XI+iN+gmvT3z1xCfWfIQUooBtmzcR/Kbdm0ATaL6gRo=;
X-ME-Sender: <xms:1EMZa0D9hQ_LxXrXz30iPQrj7r9_0Tg1kWspoL5Bm5dWTgVT4CMmtQ>
    <xme:1EMZa9gUw1foWf1pADWVQH9BTz8Xs-TwcGh9O2fTJh7WugeVC3s77g3hI09JAv-PY
    piVCWfRnRCW9iT75dVw0CcDyWQVvPCmPUZXx_0bguxbOSf7x5Hiaw>
X-ME-Received: <xmr:1EMZa8n905cfWi0BTWCTX3LmsBm249b51TmZzOAfawshaRLVvUmn8hQn34viiK9rvEnjPA>
X-ME-Proxy-Cause: dmFkZTF2Zbdb1339jdvixe3zrHjlQOhYX7z+/QtnOE+eK39aBD9+jKbwO6scntLUW84UT/
    a8OBMAzYgj0scTqPw4SBAGVxNoJ70sXYnELnXWdZ5CnSw2ePXcPX3uTlnq3OSlqXVlJV8I
    hHLXGAQtJaZgsBDfRD+kq4HhQD/LD+EzYZTtCi+CTNxRWnTUkEo3e3wNTWCk+kTb5Fkf1w
    9L9u9s5J8WUuSWGo4/YcR8rhQLN27jxsLdL3ObCdv0Sd/vOkWNk92vqbGTw9Ev3cYSYVvW
    RFIVILgT3V2zoXFt6piwEMTQJKVS/J023aGKFNlcjcjeNh8i+em/p3x0rU4pDZakc6lspI
    JYMtb0KBy7JsAqHe9X+KwRX2uM7A7vDy8EElRPs+2gtt/95qnZuTG/UwsIxBszAkg36yY9
    OHlRaSRURmZgEeBxuZ91n1IcxI4q3Nj6ml56OD5SmP4BQ77zQlzTB8nfedhlVRk0AX7Lri
    Fele1Jnw0x/AgRUgPYY7TS7Zd8oVAJzNEToMqU5TY7cutLApbnQROPax/MbdHGBM0O8UGx
    hqAYJwxXjlgFPGMCI/3JIxOCvbwVLBqv0YZAcmUGFf7RR8tzSmdoJRUAU15g+wkF5q3Koz
    C9P8zO3+ei5rmy9TDRgGIRoJmBRkskc+l76MTGt54qAoUkXGJlGtL0em0pLw
X-ME-Proxy: <xmx:1EMZa5qysTf8mHXHEwN7QhSq36LqzDDPVm-66GD71p6MYj4FnTmIwQ>
    <xmx:1EMZa1GdWDymPoMOBS6Syp1-eYz7fF7VhjzJ4LUMemxUS1fwb2eG0Q>
    <xmx:1EMZa1wPVOKgc34nYXhMxnZSpWl5ObiJe5oTMRmqXViuEYzrgDsZUg>
    <xmx:1EMZa6pFUlw5YYpSDX7kguPwdNsjUZfegYlfR7PSlVLN2e2Zz_ZGqQ>
    <xmx:1EMZa0HZyfbhBeVnUV1BEnEpavPJgD15RWhgZNTARMoKGYaLQX8VJ_P2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:04:35 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ecfdb9f1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:35 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:19 +0100
Subject: [PATCH v4 1/9] t: deduplicate `graph_read_expect()`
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-1-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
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
 t/lib-commit-graph.sh              | 66 +++++++++++++++++++++++++++-----------
 t/t4216-log-bloom.sh               | 15 ++-------
 t/t5318-commit-graph.sh            | 34 ++++++++++----------
 t/t5324-split-commit-graph.sh      | 32 ++++--------------
 t/t5328-commit-graph-64bit-time.sh | 10 +++---
 5 files changed, 77 insertions(+), 80 deletions(-)

diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
index 89b26676fbb..c41b7e62c79 100755
--- a/t/lib-commit-graph.sh
+++ b/t/lib-commit-graph.sh
@@ -35,34 +35,62 @@ graph_git_behavior() {
 	'
 }
 
-graph_read_expect() {
+# graph_read_expect <commits> [<options>...]
+#
+# Ensure that the commit graph exists and that it contains the specified number
+# of commits. Supported options:
+#
+#   -C <path>: Read the commit graph from the given repository.
+#
+#   -c <chunks>: Require the space-separated list of chunks to exist.
+#
+#   -v <version>: Require the specified generation version.
+#
+#   -o <options>: Require the space-separated list of options to exist.
+graph_read_expect () {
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
2.98.0.rc0.336.g4424ad2c13.dirty

