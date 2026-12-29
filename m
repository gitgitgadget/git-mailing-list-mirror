Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575207;
	b=IryXxK3GQJpOhC/nB3ZgolrEoES0ABOLjKRZqVeMRwlHUP1IbqCgouoxpVmaY1/LOD34
	 DKsnFo6rv69LyM4GrMgYhEXOa9mMt0sK4XuN3x7Aduu0YcAYQ7R9Ojl8sWWBfWYuG5zcK
	 oYHZYGu0gTNk8MN+zk55wvpA0SBzu1NKDJRIso9b7EUPPF2BxbfrZb0i1goQr7LuweVQa
	 9tRCWbgh6zaD1LV4r8U295O3T+K241XHLFctHpAJnnuc1x9VS4po6Sy+5Idtad2EVjGMG
	 LJcchthH9EYNojhKoriJ5PQuCRf2zwB5xHZmj61Arw90927ey74hrzmKZVzLXH76PWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h57gQLxgy3T6dUv+cmhq8Ac1pHpJxb6BY/ubJ0i8i4E=;
	b=fHa/xX2ObTy3ViWh0C7nnLzyXSouy9LTy3gDmNMujQftpkhi597bhY4RG77+5DKHVnIY
	 qY7+EClZmN6qsojGy4VcvfV/VE/7kE1RXGsUA/cDRTqqaOMcZ+cJt+AIitDMIzA1Ye9DI
	 WmBpP6T3EFdzynsEn3AGK/t5bWiypb8ik4gv0zPP37ZQVUgiGq7Gp55nDK9SsR8CSRQy3
	 txEWsMJJL3RVh+Pega3QssA9n18hjwbPWaHxaKtKIjjwp8RlZUFwWLoCe28w8x3Utj5XH
	 hM40qdA+32/kA+SGD3JAA1B4vu3JLsA9ipAzq01SQ5vzmwGyc7gu4x0c+ucVUWOc+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=VzE2etd2;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47742606A695
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47742606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=VzE2etd2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=YqfSkbOrK1uNpeBgJjAs2W2lpzUQFVP9LkCb59gVCf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=VzE2etd2eoTjNg4JogJWtAw3m+iCtRcape14ihT8yEEnqUnrX3c5KY0UFvJ2GAk2g
	 Bs83LGFQ8zWDyHS0buRP91QF+C8kiYshRqQktKZdo4mkg7c1OhwrI/SXljAt/a1vD1
	 MJRIPjwGFEE18YguinEdktdpz9QJ2UNXO6GCPJhWYQ1xJCAVmiTu2x0Ny6sWGxQN/b
	 QVAgxPg73NILIoVss2Yr0r4MjGE0gq1Nx7cwTnFd0GKFA4Z9XSEt/VlFF8lhVNgVZ+
	 yEZPOMRpmTyMn6Oqkrwna9hmiTivUlq2f7DfpXJP3/BjPRTPr5TeCzEAS2L3sQX80m
	 4qDdDA5/O5Zj4EgNcdHSroDT2bEnYD/TbVnJK3WQAPy/aQwPFLjbikMzv4GuX7F8JT
	 229PXsnyKhEVTp6FzgIQJoX7Ne1hGX4xqUyU3P7uD+w9HU7RBKnjeDMiayhcxCNP7t
	 giqJBEYrjWr2vz43iANpRAtODKwK033tfcKaj9Oq8KQn0Y7sFHo
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id D9B4B42AED;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 7/8] t5324: adjust tests for corrupt commit-graph
Date: Tue, 29 Dec 2026 20:13:02 +0000
Message-ID: <20261229201303.1310038-8-sandals@crustytoothpaste.net>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261229201303.1310038-1-sandals@crustytoothpaste.net>
References: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
 <20261229201303.1310038-1-sandals@crustytoothpaste.net>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In a future commit, we'll no longer allow uppercase object IDs.  When
that happens, t5324 will fail because the error message from corrupting
commit-graph files will be different.  The current test looks for an
error message that occurs when the commit-graph file has a name that is
parseable as a valid object ID but is not a valid commit-graph file
(which, on case-sensitive systems, is of course checked case
sensitively).

However, in the future, we need the object ID to continue to be valid,
and that means that the hex character we use must be lowercase.  In
SHA-256, though, one of the characters we want to corrupt is
legitimately already an "a", so switch to using the character "b" in
both of these cases, which is the correct character for neither SHA-1
nor SHA-256.  If we adopt another hash algorithm in the future, we may
need to adjust these values again.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 t/t5324-split-commit-graph.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index bf7ba0e558..53cddfe437 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -349,7 +349,7 @@ test_expect_success 'verify after commit-graph-chain corruption (base)' '
 		test_must_fail git commit-graph verify 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "invalid commit-graph chain" err &&
-		corrupt_file "$graphdir/commit-graph-chain" 30 "A" &&
+		corrupt_file "$graphdir/commit-graph-chain" 30 "b" &&
 		test_must_fail git commit-graph verify 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "unable to find all commit-graph files" err
@@ -364,7 +364,7 @@ test_expect_success 'verify after commit-graph-chain corruption (tip)' '
 		test_must_fail git commit-graph verify 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "invalid commit-graph chain" err &&
-		corrupt_file "$graphdir/commit-graph-chain" 70 "A" &&
+		corrupt_file "$graphdir/commit-graph-chain" 70 "b" &&
 		test_must_fail git commit-graph verify 2>test_err &&
 		grep -v "^+" test_err >err &&
 		test_grep "unable to find all commit-graph files" err
