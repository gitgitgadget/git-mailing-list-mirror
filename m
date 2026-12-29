Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575207;
	b=gV29V7ILA711ZXx7WKBwlgi1hcU59CE3ZGPxiHoEuZrsswEdN64k87N247umYO3ZItx6
	 /vnlEtuHOdWAmsjUQxiCiKbAPOg32xWhq5q/w8LWTqg/vBD2gcJT+UvSMj11xiNtvnmAk
	 oqKRwQv9sO9iabdOC4Mxqr+k7onxdG1cChd3+8icPwm6B1Zv/tgjysR8P1ohRcrv2zhnO
	 Z0Zw8vn/vSQ4HkzWXTyKjGs6h3CsAsfDEu8W6aduW0PWPVn4wro2caWHvf1ItCYFMbRRT
	 Gac2KcTidJXsVIHNUJCbp4zvDzsngBYmi7P9QkTS7t709BWeXP00RN7m2jxXwlWr9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hVGshPG2J7vYtiKVm9PH+Y8ivhru5s72rVXggORFW7I=;
	b=FA4vqPCvdzNXRYfN0xHIg34Nx91S8SG+Uq8iumV3RE28dN6FBPs+mCzEanhGsr/dmyhg
	 EYwRhUHslP7wU3v00Jd1r7voIo60Y1IvndB05oqfIWDBrfkA4BRSdlG5/6kHDLyv9l+no
	 9bLgLwq7eJJjMm3ilQYQtmsA4zBQtrVQoxZq12hRVQxf1BdETNGippMb9HkjwdbtItfJO
	 Lv2ICeNhZbi94b5YyKsDLdnWetzytkAjrDpmCgW/Ym5GsG2DbOXv4qUBghe7fO8wK4Nhj
	 i6XPKkEmXe227VFRv6sZWUAq03V+JrfPJtbb8ivytDbQrKbV8qzHZ6yxrL9Mvrwjoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=PTpzZXgS;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481FA606A696
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481FA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=PTpzZXgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=yg9f+RAwTDEoQaAmhCjJdkZ7UYXRuG8gHoEyyEa5Ai4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=PTpzZXgSKGeC3WJKUoSxDRjwNkoTlhNNruVTbwalVAPo7UYMbq1UEilSLSUVwG8qf
	 b3SPwP7T2xzxfLHhGK6NWkbtKpn08PHqljA2exa9bHRwJsXf0wxmXOwHMH0hdL6lJs
	 pK3gvj8enrwtQYIsNzGYP2U1C2LzB9j6UTvnPgWdHfZ/NUJ85A1RReOiwvVqJt+TuS
	 RaMps10HdNBpV4WYQOQyRwfzv8sOoX8RPyBnVC1gIbhEHeRQFhtHz05Zw+PwgeuzOK
	 dxZgy9r7fVCoykid9tN78/FGMrjO0Y6sSlC8IOeXqH51oogJLRLyn/GjidnT3Pi71g
	 dmKssIX0rWeXHScEU6xEa6JVkj6sM/+6hsJEvoa+mTWTsg4Z/f9zgglIhgH+Y5DoFs
	 Res2oqZRM3MfsF2tUcQvTM1dEiccu3ITc2RqpT5e4A6Hxmxy4Wp75+MqUGLFn0NEjH
	 5xxyFWqIn6M1TRW3k3yJb0rWxVX+meRphDBJR7Lm2tNeK9/Y1Fr
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id E5A3942AEE;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 8/8] hex: allow only lowercase object IDs in breaking changes mode
Date: Tue, 29 Dec 2026 20:13:03 +0000
Message-ID: <20261229201303.1310038-9-sandals@crustytoothpaste.net>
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

Git has historically allowed either lowercase or uppercase hex for
object IDs, but it has always emitted only lowercase.  This has caused
people to expect only lowercase and not handle uppercase.

As an example, Git's own example hooks look for "[0-9a-f]" in several
places, but there are many other Git-adjacent pieces of software,
including Gitolite, which make the assumption that object IDs are always
lowercase.  This is not to criticize the authors of these projects, but
rather to point out how common this assumption is.  In fact, it's so
common that we had only one test in our codebase that failed when we
reject uppercase object IDs.

More critically, it leads people to make security-based assumptions that
an object ID either does not contain uppercase characters or that an
object ID can be expressed uniquely in hex form, neither of which are
currently true.  Git itself normally uses binary object IDs, which
avoids many of these problems, but most other projects deal primarily in
hex object IDs, so they are more affected.

In preparation for Git 3.0, only allow lowercase hex object IDs in
breaking changes mode and document this as well.  Add new tests to
verify we reject new uppercase object IDs.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 Documentation/BreakingChanges.adoc | 5 +++++
 hex-ll.h                           | 4 ++++
 t/t1503-rev-parse-verify.sh        | 8 ++++++++
 t/t3303-notes-subtrees.sh          | 3 +++
 4 files changed, 20 insertions(+)

diff --git a/Documentation/BreakingChanges.adoc b/Documentation/BreakingChanges.adoc
index c2cef3f528..d5cb14d19a 100644
--- a/Documentation/BreakingChanges.adoc
+++ b/Documentation/BreakingChanges.adoc
@@ -171,6 +171,11 @@ JGit, libgit2 and Gitoxide need to support it.
   matches the default branch name used in new repositories by many of the
   big Git forges.
 
+* Git will accept hex object IDs only in lowercase. The fact that Git has
+  historically allowed uppercase characters in hex object IDs has been the
+  source of a variety of bugs and security problems in software using Git. We
+  don't expect most users to notice any change.
+
 * Git will require Rust as a mandatory part of the build process. While Git
   already started to adopt Rust in Git 2.49, all parts written in Rust are
   optional for the time being. This includes:
diff --git a/hex-ll.h b/hex-ll.h
index 9da76f17e8..2f9c8d7c25 100644
--- a/hex-ll.h
+++ b/hex-ll.h
@@ -6,7 +6,11 @@ enum hexkind {
 	HEX_KIND_LOWER = 1,
 };
 
+#ifdef WITH_BREAKING_CHANGES
+#define HEX_KIND_OID HEX_KIND_LOWER
+#else
 #define HEX_KIND_OID HEX_KIND_MIXED
+#endif
 
 extern const signed char hexval_table[256];
 extern const signed char hexval_lc_table[256];
diff --git a/t/t1503-rev-parse-verify.sh b/t/t1503-rev-parse-verify.sh
index 87638a4a2c..d6541e2626 100755
--- a/t/t1503-rev-parse-verify.sh
+++ b/t/t1503-rev-parse-verify.sh
@@ -60,6 +60,14 @@ test_expect_success 'works with one good rev' '
 	test "$rev_head" = "$HASH4"
 '
 
+test_expect_success WITH_BREAKING_CHANGES 'rejects uppercase revs' '
+	UC_HASH=$(echo "$HASH1" | tr a-f A-F) &&
+	test_must_fail git rev-parse --verify "$UC_HASH" &&
+	ABBREV=$(git rev-parse --short "$HASH1") &&
+	UC_HASH=$(echo "$ABBREV" | tr a-f A-F) &&
+	test_must_fail git rev-parse --verify "$UC_HASH"
+'
+
 test_expect_success 'fails with any bad rev or many good revs' '
 	test_must_fail git rev-parse --verify 2>error &&
 	test_grep "single revision" error &&
diff --git a/t/t3303-notes-subtrees.sh b/t/t3303-notes-subtrees.sh
index eac193757b..089ed17ef8 100755
--- a/t/t3303-notes-subtrees.sh
+++ b/t/t3303-notes-subtrees.sh
@@ -140,6 +140,9 @@ test_expect_success 'verify same notes in no fanout and 2/2/36-fanout' 'verify_n
 test_expect_success 'test same notes in 2/38-fanout and 2/2/36-fanout' 'test_same_notes "s|^\(..\)\(..\)|\1/\2/|" "s|^..|&/|"'
 test_expect_success 'verify same notes in 2/38-fanout and 2/2/36-fanout' 'verify_notes'
 
+test_expect_success WITH_BREAKING_CHANGES 'create uppercase note OIDs 2/2/2/34-fanout and 2/2/36-fanout' 'test_same_notes "y/abcdef/ABCDEF/;s|^\(..\)\(..\)|\1/\2/|" "y/abcdef/ABCDEF/;s|^\(..\)\(..\)\(..\)|\1/\2/\3/|"'
+test_expect_success WITH_BREAKING_CHANGES 'verify rejecting same notes in 2/2/2/34-fanout and 2/2/36-fanout' '! verify_notes'
+
 test_expect_success 'test same notes in 2/2/2/34-fanout and 2/2/36-fanout' 'test_same_notes "s|^\(..\)\(..\)|\1/\2/|" "s|^\(..\)\(..\)\(..\)|\1/\2/\3/|"'
 test_expect_success 'verify same notes in 2/2/2/34-fanout and 2/2/36-fanout' 'verify_notes'
 
