Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036662;
	b=UZOCDk6NdwlwLM+sfG2wpwppwNU52eWLnT6t6TbSH7k8Pg1M9k/tuOS0nln0rE5CT2ME
	 0MPmZYiwnm4ZhHw+dkVNR1wX+KzEojVSHxMNYToaYlU/IS8w7mVYjvPt43mTgKdcrgEFN
	 Nv5wmCgOFEE576z1l4IoT1RapI2LUS1rV961zg4s0vNayZa8IXVLR/eW3cLA17/59rMx+
	 S2PMxf0wM8nLbZXZ7Wp73rwV+owPX7iDurEwqicNbdNZ4fONrGmUFVkEjy/01w2036pWo
	 UhFOVva8j4YeOIuQGuDgLbXQhbvle4El5KRGO79o2J5nQpaKN44xD/+2JzYC93f+Y8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036662;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Spampanel-Class;
	bh=dDVZ4egP217VCg+wL25cMGbK1C5xOCDX04cVE95z3JI=;
	b=0zRmncikFXsnmwrcCqK1R5jnsWJh0Rc+B0t4uEAlQ/5+Y3oW5QQ6k5PiiPAjv8gDfa3K
	 VQT4J1IhrWaEzZ3oZ7QAgI5hAr0XeuMGgaRoeCKqDNr3norY7YiU5MJBdtU4kPUqEof0j
	 SfYBJ23HAE9SRYTqUmllJPX0mpfmyB7BxD4lMyX/YanXD0s4/tI8GQEvBD0w/tjX6ofYd
	 QjWkx5qEe+na9VNzisfvdyWcuLKMZ/C3n3Jn8EOnHbby5qbOGF2iLzKDkAqZrJoXRqD83
	 9yJQGbOw7KsQWJsgPMRCZBgAf4E2A/kn9YQ7pEDctdO4gIi+WpSfuo2ZGDhioQUNPrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=nNPHJ2wq;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A08606A33A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A08606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=nNPHJ2wq
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy32t7z1hjk
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvZMy27R3zZst;
	Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDVZ4egP217VCg+wL25cMGbK1C5xOCDX04cVE95z3JI=;
	b=nNPHJ2wqMQIsUsIaHwN37GpbPT+FlQPuDu7+hc8ic6gloK/GJ7hTbfUOm7ye2Axex4OJfz
	vMCAzTU7EJH7oNaPrlLjSdvhvEBrtIESvxoT43Vf76q9taRCJuTbxtgmKe1+r2rG5XSzbS
	svRXDpiN+JZkUZCLida2gCTJMMyN5svtHvJ8tWmiExHyrN1VeQy8GR3PEZ+XySSm5nkASL
	Q6IGj2+1zvpCWQu+9kZ9PjIpRH6l2R4vtc22t30CtlHltOoqupAJX/k6+85H3dJ92/Srix
	yPRZzx6NcvLtYFcSIooZBKICgep9Qqvokxs4NchmrMlfjQbMfJUN7Y/Qm43RTw==
X-CM-Envelope: MS4xfPzqBfazP3PutxkJZpahI8keMUsYv9Ajl6xHo13VGiWBp4kJm/VnHwMIglVixHIasaB+vQ/a3qG+18I1IsRLnifkzC+zfli9Z0TrEP056bO6au5ss3YS wM0Mkn2GKNcZnsHEJb8PWp7xX+Ds6mwCz9TXJ30Q+OZsYmk1XP5hRmAWyh5dLb8jiwNwOVpki1+IJAEi1xQMWgTRvoJAlHl12HdS1ftIkXKb8APdbcr9eghi SaIsxYQhn8b8WByLmu4tqoNpC44fCugNOH3MtDDTgoCuRgOkoKLubFMJQCIkJNPTTEO34JFdqhsEGnnhRHFbPg==
X-Soverin-Id: 01a2a356-07b0-7283-afba-99263e7426b1
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 98C391800468;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 23 Dec 2026 15:37:35 +0100
Subject: [PATCH v3 09/20] t9300: make the big blob tests self-contained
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
Message-Id: <20261223-kn-fast-import-tests-1-v3-9-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the big blob tests in 'series R'
to make them independent of state from previous tests.

'R: blob bigger than threshold' imports the blobs, and the tests after
it inspect the result. Fold them into a single test, which does the
import and checks the pack, the blob contents and that the blob is
stored only once.

Set 'fastimport.unpackLimit' to 0 for the import so that a pack is
written, and verify it with an inline loop in place of 'verify_packs()',
which won't be available once the test is moved to another file.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 79 ++++++++++++++++++++++++--------------------------
 1 file changed, 38 insertions(+), 41 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index e0b9663452..2231e1bdab 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -3198,51 +3198,48 @@ test_expect_success 'R: corrupt lines do not mess marks file' '
 ## R: very large blobs
 ##
 test_expect_success 'R: blob bigger than threshold' '
-	blobsize=$((2*1024*1024 + 53)) &&
-	test-tool genrandom bar $blobsize >expect &&
-	cat >input <<-INPUT_END &&
-	commit refs/heads/big-file
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	R - big file
-	COMMIT
-
-	M 644 inline big1
-	data $blobsize
-	INPUT_END
-	cat expect >>input &&
-	cat >>input <<-INPUT_END &&
-	M 644 inline big2
-	data $blobsize
-	INPUT_END
-	cat expect >>input &&
-	echo >>input &&
-
-	test_create_repo R &&
-	git --git-dir=R/.git config fastimport.unpackLimit 0 &&
-	git --git-dir=R/.git fast-import --big-file-threshold=1 <input
-'
-
-test_expect_success 'R: verify created pack' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
 	(
-		cd R &&
-		verify_packs -v > ../verify
+		cd repo &&
+
+		blobsize=$((2*1024*1024 + 53)) &&
+		test-tool genrandom bar $blobsize >expect &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/big-file
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		R - big file
+		COMMIT
+
+		M 644 inline big1
+		data $blobsize
+		INPUT_END
+		cat expect >>input &&
+		cat >>input <<-INPUT_END &&
+		M 644 inline big2
+		data $blobsize
+		INPUT_END
+		cat expect >>input &&
+		echo >>input &&
+
+		git -c fastimport.unpackLimit=0 fast-import --big-file-threshold=1 <input &&
+
+		for p in .git/objects/pack/*.pack
+		do
+			git verify-pack -v "$p" || return 1
+		done >verify &&
+
+		git cat-file blob big-file:big1 >actual &&
+		test_cmp_bin expect actual &&
+		a=$(git rev-parse big-file:big1) &&
+		b=$(git rev-parse big-file:big2) &&
+		test $a = $b &&
+		n=$(grep $a verify | wc -l) &&
+		test 1 = $n
 	)
 '
 
-test_expect_success 'R: verify written objects' '
-	git --git-dir=R/.git cat-file blob big-file:big1 >actual &&
-	test_cmp_bin expect actual &&
-	a=$(git --git-dir=R/.git rev-parse big-file:big1) &&
-	b=$(git --git-dir=R/.git rev-parse big-file:big2) &&
-	test $a = $b
-'
-
-test_expect_success 'R: blob appears only once' '
-	n=$(grep $a verify | wc -l) &&
-	test 1 = $n
-'
-
 test_expect_success 'R: --git-completion-helper does not read from stdin' '
 	find .git/objects/pack -name "tmp_pack_*" >before &&
 	echo garbage | git fast-import --git-completion-helper >out &&

-- 
2.98.0-rc2

