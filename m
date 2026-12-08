Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694640;
	b=zZa5Ss3r5daRgrjRAWKMMIyQPOvblxoorL5LOciCNhwCf4sR0F7H8kfKs2xJml+Uak28
	 Tfd7V32U1RN3uCd0W9UYkkygW27MeaXBNfe43LCIte8E48tt0Ew5yiCGAEvGFzGMN+Ceg
	 rK8sjdyiUn+ePLzkrCuBbz3MO5LWVjKOeFEMWPUYFhA11YmzaoG6KvCmUj16x4zxggwOv
	 gYCQP/gCdxxxUhn2FYoX7lccoc+CpzJKxwtgJS/9TIFJRR2Blx/hulhM8UCnoozFamKMq
	 aA5x0HCNrhUJVHSGJhFjtJmVaz2ZdTjLD7jZ/34JY4mXTkUbaohM8XY1v0eltOj/m8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694640;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=3FzsvLkEuy+jyC3v1LGeq0Pl2quTCwfZL9fKQdptRU0=;
	b=DAnQa1lXTgSFAD5BU+Hcqva0JBIgKZtBwaMcvf8nucb7ceVpmNWfcEBVHSrfyT6+liPC
	 /WDu+N2efhdcJs+VyMRHmxNxzqurJa571lbBRChn6JAVuTovfwxFjs50OuC+94QV3PInQ
	 ksjtnihHyp9IpBOppzgiKVb+5r0k28BGBLSydEYO75n8nSAx7fSIoUM+xj8Dwd2q5RhxH
	 mg0EFlkc+2iLjIQoPfqk6Tdm6mT3wd/Vsy3quZQbPhH9VZ38Oid80AUbD7XweQ6Gtcz03
	 uwXgwkxiYCR5kMsNmA6nufTa+UIo1B019yFMH0XMC6w2BN76crNPTc32x9xa0gmdF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IleRmnFf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RpjBlR0t;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F92606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IleRmnFf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RpjBlR0t
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3C62814000BD
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 20:50:39 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 20:50:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796694639; x=1796781039; bh=3FzsvLkEuy
	+jyC3v1LGeq0Pl2quTCwfZL9fKQdptRU0=; b=IleRmnFfFO0az9QeKS7K7fU7fe
	ep/d+qp0JSJJKH1T/tyxgXTWl0qdbKU+UCXrk8tp6u60FW34haKRjI1/4H0v3m4x
	fZRbyzKt0iaJWaI/WRtzx02HiCro4h9C2aOVTcX0W6U8Ysky8/r4nHtF0hmxmIDO
	qvY1AsgaywqI1VUXOw+Wgd2mx+fHVec8RfdFIXBazIFXeW8LajEBus7QcqNupxog
	a9mh2Fzm2H7cyeWjuaqxKvbtr1iuYR+HhRMAHs/v4cj0pV7YS8ATyHRS6k7/ir/s
	2O56kWrocYIZKLYuu7Dn9Vosnx6N51HQ1fVvsV5tYOVqGoYBie0n6QOvOEZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796694639; x=1796781039; bh=3FzsvLkEuy+jyC3v1LGeq0Pl2quTCwfZL9f
	KQdptRU0=; b=RpjBlR0tMO+hxk2fnk9XoAbWUsty3KSAiYwC3m9DOVdPLTmsO+z
	mnPct0LhyRHABdS9bVqSZdcsO0Vh8tVCBKHmJN2zcU3aij931KZLyHJ2Rd72tEiA
	/hCnSo/rkvGzsllO/dKX+Bi0H/IGNP1CGGPEu0qzV+cQJoNmh4IBMF/4Zf9lQo1S
	XPkySKAbycmXlpkqcJrHkYd5GLiymqv9DTVPup+rm3lwiI03wEdv0gLXnzyvtyq6
	ld3GD7PCSYKcxvXpPx6xiomB9jZ34GCqeDaZEKsaPoONiOuVKTAe9Ku6E+2/I6Se
	LLUeY4X7+QCg53pligdFWjkrcPO6jLENhLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796694639; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lHq86awMSzuw9WeomHrbfl0CCyzjACkOHHECBKkBQYOUPHw
	LTTsQvAXmO+ycCtzZ4t9uRUxC62yjBhQjxulM1hBJXzNJavjkfhq0T3thXTswLiD
	i1IDsTfIEuIg8MmX/nNMbny6dssQ6rlk1kO413adnvOo8TAO6+5naiFYw1hKguW0
	j7cmE8vSzElQs7UecSQlZlArhTg2ldxR/8EtTjdXkHc/EpKLCQmdgLg6gPQtoQ+Z
	EjUapG+xYajpWN/rh3ZUIYlo08pnP9voBdGRN7PT2Bgj7wERVeCkJzRv1yxjivkn
	1VbhU/MnLGxEGR93DUJO+JGXkWTIyaSqRBz/Mbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Q99o43l+ioAtcZxBoXyexmv9d+dsJ35g2NMzukGZbhI=:/J7WHb/rMhs5qgORjDxP4I/GqteAFwS+/WNt0Iakpz8=;
X-ME-Sender: <xms:b2IXa26IfBk8jjbtlFy1FbvV0Pvtmb-bWC7V3SdSP3reD88E13IZeg>
    <xme:b2IXa2zRLQG9Ve0AK5blcp_g6LSigTDF5xjWJNlr09C3_ahIARBOCxE2Kazq-SQnP
    PuwNnMW39lih9oxFYnSa9BfxGRmdwlvbQp6AxmBtoSHOAJXBYTHIjc>
X-ME-Received: <xmr:b2IXa9zFSwWIKNis8BnphZP6CdFS6gRbiskqmLqOQnIKUE5YlX68UuRvgvblhuMZkNGli0mUAwpoSv84aiCtpaYtEAbpW1bRRslL>
X-ME-Proxy-Cause: dmFkZTEVBBRXn2b7e+mooXLZL8AxKeMw0JRYgwMO9CP+IW0ZsUdJnhGXnlDN9Bo4LfLwu6
    yoP/KeyBF/EcpJqDKs7A1xlv8PqnZi+SPbN72pBzAIKa2mRgO4oagutXrLPnC4YUfQHrGF
    N6d897aSxIc2Atdo09jbdAa4608VXBy2knZcMIKgSEnfpTgTYGrpunqdXgUunT4vlyJCDu
    KAyB4OhL3VPzGNQ2d7umnIv9U3H7ZS9696BhaTzCvNTKLPtT2OlcqKfV34zK1wIPnuAQMx
    wFa/lZHqPpS5V9lBJolf5wNU3t9Xb5x6hjSicjmzLYWBTl43a5ZCy247xcEAXnkXibCTja
    5ZnSxLLHHFOQTm+lBywC0PJTTUOQxzhWcmb5SYaqJv7kTexCBqN0CjdF6aKaXzhETQ28Fi
    ZCgaTydzBP9aGCSsfnTxvWzStbz0SkK8wY99l6VohSBTsAbqDf1Lu/jXHf9I21+3ylRMWW
    uK4GqPuVBoLUzCkH524d9VCXHTV6TTWpaiOD9JkGMZDN/M5DCg2DPeAVrpmuxmvFnN8Jbz
    5NWZtCxC9fv4MGA3ChT5H8wKPGrfYNsIBCFUtdTXVMfRIBZ8+taszI0l7uRpzLz/w5ySNs
    DYKIZOoBg6m7jNI+wwJ0V+waMOZIgkVuxNbmMYTNWHWdHlTE9BxOEd4/HC2w
X-ME-Proxy: <xmx:b2IXa-wQeAnZ6SceBxVvgSRkBQ7BoBnUPsfzpiY2AJf-fpLA9cxheg>
    <xmx:b2IXa3b5-F2ml5SsdE6onwCEsy8RGaSyMbR37p4thSwK4p-AJqs13A>
    <xmx:b2IXa_WU5gNkbJhgllorXSq62GohSJehfdqynlBKxVRG1KUEQYKoJA>
    <xmx:b2IXa1jSFvE7C_WRWGV-w4fx3MsJLKJY1kYIpIqGs4vJC73GU5gY3Q>
    <xmx:b2IXayMRPlLd5amJ6YaxR8H_eQHkXChuZ7xub3Jx8oGL_CyefA1zVhZx>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 20:50:38 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: git@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,  Patrick Steinhardt
 <ps@pks.im>,
    Kristofer Karlsson <krka@spotify.com>
Subject: Re: [PATCH] describe: count the distance correctly when commit
 dates are skewed
In-Reply-To: <xmqq5wyd4epv.fsf@gitster.g> (Junio C. Hamano's message of "Tue,
	03 Nov 2026 16:34:04 -0800")
References: <20261031065525.19883-2-torvalds@kernel.org>
	<auiGP4XhObUzC9vD@pks.im>
	<CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
	<aumKXUS7_x0i7ZU1@pks.im> <xmqq5wyd4epv.fsf@gitster.g>
Date: Tue, 08 Dec 2026 10:50:37 +0900
Message-ID: <xmqqo6awzgk2.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Junio C Hamano <gitster@pobox.com> writes:

> FWIW, one (out of two) tests that are expected to fail in
> t6120-describe.sh started failing in the feature-testbed CI job
> started failing.  I think GIT_TEST_COMMIT_GRAPH is the culprit.

The test failure was holding the topic from moving forward, and in the
thread follows the message I am responding to unfortunately petered out
without producing any applyable patch, after we discussed possible way
out and forward.

So here is a 'better late than never' patch.

----- >8 -----
Subject: [PATCH] t6120: mark test that fails without commit-graph

The previous commit by Linus improves "git describe" to pay attention to
the generation numbers, and accidentally introduces a regression to a
test that we expect to fail by "fixing" it to pass, but only when the
commit-graph is enabled.

The setup for the disjoint1 repository creates all commits with the same
committer timestamp.  Without the commit-graph, they tie-break in
insertion order, so 'B' is popped before 'o' and 'A', and under the
'--candidates=2' limit, we fail to find A-3-gHASH.

As "describe" did not take advantage of the commit-graph, when the test
was run with GIT_TEST_COMMIT_GRAPH=1 (like some CI jobs do), this was
expected to fail.  With Linus's fix, it no longer is the case.

Mark the test as "this is expected to fail without commit graph", and
run such a test with "-c core.commitGraph=false" to always have it run
without the commit-graph.

Signed-off-by: Junio C Hamano <gitster@pobox.com>
---
 t/t6120-describe.sh | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/t/t6120-describe.sh b/t/t6120-describe.sh
index a75f9227d9..dbb72922a4 100755
--- a/t/t6120-describe.sh
+++ b/t/t6120-describe.sh
@@ -18,7 +18,7 @@ export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
 
 check_describe () {
 	indir= &&
-	outcome=success &&
+	outcome=success env_override= &&
 	while test $# != 0
 	do
 		case "$1" in
@@ -29,6 +29,10 @@ check_describe () {
 		--expect-failure)
 			outcome=failure
 			;;
+		--expect-failure-wo-commit-graph)
+			outcome=failure
+			env_override="-c core.commitGraph=false"
+			;;
 		*)
 			break
 			;;
@@ -40,6 +44,7 @@ check_describe () {
 	shift
 	describe_opts="$@"
 	test_expect_${outcome} "describe $describe_opts" '
+		$env_override \
 		git ${indir:+ -C "$indir"} describe $describe_opts >raw &&
 		sed -e "s/-g[0-9a-f]*\$/-gHASH/" <raw >actual &&
 		echo "$expect" >expect &&
@@ -700,6 +705,14 @@ test_expect_success 'name-rev --annotate-stdin works with commitGraph' '
 #  o-----o---o----x
 #        A
 #
+# All of these commits are created with the same committer date.  Under
+# the '--candidates=2' limit, describing 'x' fails to find A-3-gHASH,
+# as commits of the same age tie-break on insertion order, and 'B' is
+# popped before 'o' and 'A', and 'B' wins the depth-3 tie.
+#
+# Use of the commit-graph changes the picture, so the second test
+# expects failure only when the commit-graph is not in use.
+
 test_expect_success 'setup: describe commits with disjoint bases' '
 	git init disjoint1 &&
 	(
@@ -719,7 +732,7 @@ test_expect_success 'setup: describe commits with disjoint bases' '
 '
 
 check_describe -C disjoint1 "A-3-gHASH" HEAD
-check_describe -C disjoint1 --expect-failure "A-3-gHASH" --candidates=2 HEAD
+check_describe -C disjoint1 --expect-failure-wo-commit-graph "A-3-gHASH" --candidates=2 HEAD
 
 #       H   B
 #   o---o---o------------.
-- 
2.98.0-rc1-69-gf8515e072e

