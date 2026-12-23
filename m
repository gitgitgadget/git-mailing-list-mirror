Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039153;
	b=AZ/W5E8occu7Nu8Y2TYtVO4ZzvTlLGE5PD9dt5Q1PZBEVe1BsUx+OAX7+1ZlCkqWZg/y
	 pa8AsNmnG3lzCj801FTpRY9fgPJNHcJOn0RATfpRZof0HhzXlVsezq8VxA23usO4TrgwU
	 iDS3xLljrKf8ESmG+Dide30+RVPeURZZSkn2GS3sYm6zI1e/7mOVNjvanXkb1JmzNVOJz
	 cjQElJh8ZVCeVeGePG880tnyqgO+/GUhYVobT20yyK8g+aWkbyZIKwBwRI8n2/wsWr9id
	 Nske77m87uxnfLiTzo390KG3vue0E1vrplaMPHfzNumteZ6uB46s9j0jhkGV8rLd4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039153;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=iQM+erVgs+3dsT4cb50yAEhMTYQ+K/XaBDFJRKUqeWg=;
	b=U6KlmS8gmUf8ucMIke0maC5ej3DD3jlinrf2Gq7X9N9Bzh5lf1UmbjYBu8NLf9Os7sxU
	 X/BtEnTB3jcJXF+0rj/yDP31cQKSKyVuMfCd+MRPVP/fImGO6lkEYc1kWhhqe0W34OmNv
	 0VTEInouv3pEQNO7RaInE7/wf9D0d4ouYKmUbdakKL2wkzCHsZYf59srM85C+fDSg/hvD
	 LGogaV2ArZH/20X+yx7YjZbFk2i6tu1rvDE0BudJ8AuBf8jrXKuzBjcesCR6aLMmFnAyB
	 8VrhTWTqon/pE1Lno92T7nug7TBFRE4OyhT6T9//f7fCQ8j1sqknYxGMeHXn3LYZiuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=cVt9kTzi;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8A606A680
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A8A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=cVt9kTzi
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHz5h7dz7L
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvbHz3ZVPzbdH;
	Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iQM+erVgs+3dsT4cb50yAEhMTYQ+K/XaBDFJRKUqeWg=;
	b=cVt9kTzi0dtT7/Oga5am+ua6gvufaMi8I0KzuOXNegqBtC8G+Z4NniM8mp4waKQBnKpzwu
	J74xtAEIlN5gO8kaRQWIfzyFqCQd1aWmbYKGNnDGjXpA2IONk3fSkR4iuT99j1WgbZleaL
	dhjvSFL1W5Wyo1YU8u9DLqHmRzpMj2Mz8jAdJ07ivAtNPGFKsQdKx5PPARlFvrsF34leBr
	gNsiUmN5yrv5PTDq77IANpEk2PxHpt2bd3hWSLrDAFKOmP97xnfVcUO9SeKng6JU+u1Utr
	HTzp951oNchzMsf/bLU8E1cYLSaozBPKG8v+w4nE2i3u14LF4Oj/++YgOyAHtw==
X-CM-Envelope: MS4xfNq8V7mtN73WD511uSOmeSCBalbmigMZLpzyCfjrqnsGNR1jVU+6App7bjI4yLkL6B/zlRFIPXiGjoSsFgU8oBzJNgf9wnScllH731AThBgfzxU1DAkI aOicEfZlajKIUAEbs7C3dj4XrT5dCMy9vfVZ++XCB1xKOuX+q2prSpJBHf9WcMoge410tYbb74TTuDAPPb3IungJ5msKvz2yBWccot6wLJ7ijYwDJMmSPuYC OyEpfVxqBW+IBp7VStVv+V74tHFLy/H2jV9ivHCB68mOOxKOMxoTUO+fxHGE5xpj
X-Soverin-Id: 01a2a37c-2198-7d5d-b052-74adcf682d38
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 2DBC6180047B;
	Wed, 23 Dec 2026 16:19:11 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 18/20] t9300: make the get-mark and encoding tests self-contained
Date: Wed, 23 Dec 2026 16:19:04 +0100
Message-ID: <20261223151906.46956-8-karthik@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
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
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the tests in 'series W' and 'X:
handling encoding' to make them independent of state from previous
tests.

The 'W' tests read the 'W-input' file written at the top level of the
script, Turn it into a 'w_input()' function which prints the stream and
use that throughout.

'X: replace ref that becomes useless is removed' changes its working
directory and doesn't change back, so the tests after it, run in that
repository. Move the 'cd' into the subshell, and cleanup when the test
completes.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 81 +++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 24 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 45720ed003..07bd48d2e8 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -4626,7 +4626,8 @@ test_expect_success PIPE 'V: checkpoint updates tags after tag' '
 ### series W (get-mark and empty orphan commits)
 ###
 
-cat >>W-input <<-W_INPUT_END
+w_input () {
+	cat <<-W_INPUT_END
 	commit refs/heads/W-branch
 	mark :1
 	author Full Name <user@company.tld> 1000000000 +0100
@@ -4635,28 +4636,53 @@ cat >>W-input <<-W_INPUT_END
 	Intentionally empty commit
 	LFsget-mark :1
 	W_INPUT_END
+}
 
 test_expect_success !MINGW 'W: get-mark & empty orphan commit with no newlines' '
-	sed -e s/LFs// W-input | tr L "\n" | git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		w_input | sed -e s/LFs// | tr L "\n" | git fast-import
+	)
 '
 
 test_expect_success !MINGW 'W: get-mark & empty orphan commit with one newline' '
-	sed -e s/LFs/L/ W-input | tr L "\n" | git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		w_input | sed -e s/LFs/L/ | tr L "\n" | git fast-import
+	)
 '
 
 test_expect_success !MINGW 'W: get-mark & empty orphan commit with ugly second newline' '
-	# Technically, this should fail as it has too many linefeeds
-	# according to the grammar in fast-import.txt.  But, for whatever
-	# reason, it works.  Since using the correct number of newlines
-	# does not work with older (pre-2.22) versions of git, allow apps
-	# that used this second-newline workaround to keep working by
-	# checking it with this test...
-	sed -e s/LFs/LL/ W-input | tr L "\n" | git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		# Technically, this should fail as it has too many linefeeds
+		# according to the grammar in fast-import.txt.  But, for whatever
+		# reason, it works.  Since using the correct number of newlines
+		# does not work with older (pre-2.22) versions of git, allow apps
+		# that used this second-newline workaround to keep working by
+		# checking it with this test...
+		w_input | sed -e s/LFs/LL/ | tr L "\n" | git fast-import
+	)
 '
 
 test_expect_success !MINGW 'W: get-mark & empty orphan commit with erroneous third newline' '
-	# ...but do NOT allow more empty lines than that (see previous test).
-	sed -e s/LFs/LLL/ W-input | tr L "\n" | test_must_fail git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		# ...but do NOT allow more empty lines than that (see previous test).
+		w_input | sed -e s/LFs/LLL/ | tr L "\n" | test_must_fail git fast-import
+	)
 '
 
 ###
@@ -4664,25 +4690,32 @@ test_expect_success !MINGW 'W: get-mark & empty orphan commit with erroneous thi
 ###
 
 test_expect_success ICONV 'X: handling encoding' '
-	test_tick &&
-	cat >input <<-INPUT_END &&
-	commit refs/heads/encoding
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	encoding iso-8859-7
-	data <<COMMIT
-	INPUT_END
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	printf "Pi: \360\nCOMMIT\n" >>input &&
+		test_tick &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/encoding
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		encoding iso-8859-7
+		data <<COMMIT
+		INPUT_END
 
-	git fast-import <input &&
-	git cat-file -p encoding | grep $(printf "\360") &&
-	git log -1 --format=%B encoding | grep $(printf "\317\200")
+		printf "Pi: \360\nCOMMIT\n" >>input &&
+
+		git fast-import <input &&
+		git cat-file -p encoding | grep $(printf "\360") &&
+		git log -1 --format=%B encoding | grep $(printf "\317\200")
+	)
 '
 
 test_expect_success 'X: replace ref that becomes useless is removed' '
+	test_when_finished "rm -rf testrepo" &&
 	git init -qb main testrepo &&
-	cd testrepo &&
 	(
+		cd testrepo &&
 		test_commit test &&
 
 		test_commit msg somename content &&
-- 
2.98.0-rc2

