Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039153;
	b=ZVbuB8ZFuqebudACQOficWh9ODsWTN+jr1TMCDZQkhGxzUm8dqwE4ekCkz4ib717d9os
	 n/tCwwU0UB9+5eNEOnyE2YplxD/O61w/A301QfKFkV4+fuOdUiRdpGb1o8/I9sy7LE8HC
	 3kZwixe0A4kY/2wpjAMexXyPcHwfmmoM3hUg3s01KEzIbLnDVl1m4N3AOK4Spc4js/bE3
	 ZpakER9z3PnI+q+Ww1NIgFbBtYqQpyyE0b/cXt9IyC3WHOGQK7kEIRm3RCpfxnKjndtBm
	 eJaouKlNyGsljCEPDcDLC663vYr8bCDNtheS5Uae+LF977x0F6Acmq9FPRX6tmbNDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039153;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=q8+16i3MxRY3P8vn/C73wJl6ZaPdPHJMoaTGvWl8uqg=;
	b=L9UgRknZT6JAqwgSUH8WIs62elioNePDCYDjcCRCf3pANlVg0K1SiqPO+bl7KwEMOfPs
	 cx40nWFbj4KL4ia/M8pmKDpbGBuvk6Z+iP4DTNDwglEjw7/4P5LBZ2U6uCrcSeopM18Il
	 lk/bSfzdLoSca0kmFMs9yog5lpTX6RfPKTMuymNgFKdSjW6kfr+FGv0NzaLTRefhGq8yG
	 0kNK/Egps9DYtwTk05drz3soq0UBD3Qvp3Kw5uUGt0ljkeRyiFg+YwCXxUVaD+yV92TEs
	 K3dXTgTn6/2FI6CHCgID1R00vKiG6dgpRq7k5ikITQ4YdIvcqdE/Q2U2ZurhscUtzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=JNUhouYE;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC05606A33D
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC05606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=JNUhouYE
Received: from smtp.soverin.net (c03cst-smtp-sov01.int.sover.in [10.103.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHz3VWCz7G
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 4jvbHz2PM6zWCY;
	Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q8+16i3MxRY3P8vn/C73wJl6ZaPdPHJMoaTGvWl8uqg=;
	b=JNUhouYESnpGDZz4yfgcxKOl826/ISlVZvXmm9OuicLXacJOJbK4Wd7T+iUIIqxCaKQaXe
	vYVPPrk0zIZkpdYVZ1DrHunHh0Vi2UYFdCunwtfHW03ZoE11Lx2Ox2ChI1oHrd+tFbgl7f
	NigalojAnBbEeTdBDZW22Ug1bWzEbjmysFgwVPUCmo8/hSMbw+B02Acy4xkn0yjgG1oOcn
	flQRAnQg5lI5i2gPVFr6NOiX3u+/aHK/rGjHLVXckgHkPrvnXVZKd7u9OHncawFb6WlcbE
	kC/61Z2kGnaEclH9X8tQqGFnX7oZTFNpsl68DbamXn6aeGsxkNQnYmheMqe4wg==
X-CM-Envelope: MS4xfLlbsuPPnnqARZpukRoAXWGenluwVdIpyl0UvMDfmo8hnl7bqswu5UbWqaIKf3DzLxGw0ScuFHHy3wgt16oO2271Zmc+ba650gfDx2xqrhPn9QhTveDI RqR2F9r7xxPOqonLHT5aTLtSAmyuMAs27vT/+nxkKkna6mACOh/RPMXQGwsGR6xFoFdCBQvp1zkMr7abqnXrIBdLQ6/mbcgAdgvHVxSVgmYxfuh4aQ6ltEzc kzJST3XI4+sSKHFU5tqYY/wNNNijT8xeNvgClgzVoShSciGuSOxO+37HabsepCftCCa412K37JNccB51F7GT/wjnwFNujxc4/mVbYq+ykSmZrWlndq446M+2 k19qwlK1
X-Soverin-Id: 01a2a37c-2198-7bcd-bb96-cc3b4f0bc602
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 07F0E180047A;
	Wed, 23 Dec 2026 16:19:11 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 16/20] t9300: make the feature and option tests self-contained
Date: Wed, 23 Dec 2026 16:19:02 +0100
Message-ID: <20261223151906.46956-6-karthik@nayak.im>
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

Similar to the previous commits, modify the tests in 'series R' which
check the 'feature' command and the command line options to make them
independent of state from previous tests.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 260 +++++++++++++++++++++++++++++------------
 1 file changed, 187 insertions(+), 73 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 0dc71648ca..5f84c66ac4 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -2636,54 +2636,90 @@ test_expect_success 'Q: deny note on empty branch' '
 ###
 
 test_expect_success 'R: abort on unsupported feature' '
-	cat >input <<-EOF &&
-	feature no-such-feature-exists
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	test_must_fail git fast-import <input
+		cat >input <<-EOF &&
+		feature no-such-feature-exists
+		EOF
+
+		test_must_fail git fast-import <input
+	)
 '
 
 test_expect_success 'R: supported feature is accepted' '
-	cat >input <<-EOF &&
-	feature date-format=now
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	git fast-import <input
+		cat >input <<-EOF &&
+		feature date-format=now
+		EOF
+
+		git fast-import <input
+	)
 '
 
 test_expect_success 'R: abort on receiving feature after data command' '
-	cat >input <<-EOF &&
-	blob
-	data 3
-	hi
-	feature date-format=now
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	test_must_fail git fast-import <input
+		cat >input <<-EOF &&
+		blob
+		data 3
+		hi
+		feature date-format=now
+		EOF
+
+		test_must_fail git fast-import <input
+	)
 '
 
 test_expect_success 'R: import-marks features forbidden by default' '
-	>git.marks &&
-	echo "feature import-marks=git.marks" >input &&
-	test_must_fail git fast-import <input &&
-	echo "feature import-marks-if-exists=git.marks" >input &&
-	test_must_fail git fast-import <input
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		>git.marks &&
+		echo "feature import-marks=git.marks" >input &&
+		test_must_fail git fast-import <input &&
+		echo "feature import-marks-if-exists=git.marks" >input &&
+		test_must_fail git fast-import <input
+	)
 '
 
 test_expect_success 'R: only one import-marks feature allowed per stream' '
-	>git.marks &&
-	>git2.marks &&
-	cat >input <<-EOF &&
-	feature import-marks=git.marks
-	feature import-marks=git2.marks
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	test_must_fail git fast-import --allow-unsafe-features <input
+		>git.marks &&
+		>git2.marks &&
+		cat >input <<-EOF &&
+		feature import-marks=git.marks
+		feature import-marks=git2.marks
+		EOF
+
+		test_must_fail git fast-import --allow-unsafe-features <input
+	)
 '
 
 test_expect_success 'R: export-marks feature forbidden by default' '
-	echo "feature export-marks=git.marks" >input &&
-	test_must_fail git fast-import <input
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature export-marks=git.marks" >input &&
+		test_must_fail git fast-import <input
+	)
 '
 
 test_expect_success 'R: export-marks feature results in a marks file being created' '
@@ -2728,39 +2764,69 @@ test_expect_success 'R: export-marks options can be overridden by commandline op
 '
 
 test_expect_success 'R: --allow-unsafe-features found after a value' '
-	echo "feature import-marks-if-exists=nonexistent.marks" >input &&
-	git fast-import --allow-unsafe-features <input &&
-	git fast-import --depth=5 --allow-unsafe-features <input &&
-	git fast-import --depth 5 --allow-unsafe-features <input &&
-	git fast-import --date-format raw --allow-unsafe-features <input
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature import-marks-if-exists=nonexistent.marks" >input &&
+		git fast-import --allow-unsafe-features <input &&
+		git fast-import --depth=5 --allow-unsafe-features <input &&
+		git fast-import --depth 5 --allow-unsafe-features <input &&
+		git fast-import --date-format raw --allow-unsafe-features <input
+	)
 '
 
 test_expect_success 'R: --allow-unsafe-features can be abbreviated' '
-	echo "feature import-marks-if-exists=nonexistent.marks" >input &&
-	GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=false \
-	git fast-import --allow-unsafe <input
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature import-marks-if-exists=nonexistent.marks" >input &&
+		GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=false \
+		git fast-import --allow-unsafe <input
+	)
 '
 
 test_expect_success 'R: disallowed abbreviation of --allow-unsafe-features' '
-	echo "feature import-marks-if-exists=nonexistent.marks" >input &&
-	test_must_fail env GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=true \
-		git fast-import --allow-unsafe <input 2>err &&
-	test_grep "forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature import-marks-if-exists=nonexistent.marks" >input &&
+		test_must_fail env GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=true \
+			git fast-import --allow-unsafe <input 2>err &&
+		test_grep "forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'R: --allow-unsafe-features as the value of an abbreviation' '
-	echo "feature import-marks-if-exists=nonexistent.marks" >input &&
-	test_must_fail env GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=false \
-		git fast-import --quiet --export-pack \
-		--allow-unsafe-features <input 2>err &&
-	test_grep "forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature import-marks-if-exists=nonexistent.marks" >input &&
+		test_must_fail env GIT_TEST_DISALLOW_ABBREVIATED_OPTIONS=false \
+			git fast-import --quiet --export-pack \
+			--allow-unsafe-features <input 2>err &&
+		test_grep "forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'R: --allow-unsafe-features after a non-option' '
-	echo "feature import-marks-if-exists=nonexistent.marks" >input &&
-	test_must_fail git fast-import --depth 5 extra \
-		--allow-unsafe-features <input 2>err &&
-	test_grep "forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature import-marks-if-exists=nonexistent.marks" >input &&
+		test_must_fail git fast-import --depth 5 extra \
+			--allow-unsafe-features <input 2>err &&
+		test_grep "forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'R: catch typo in marks file name' '
@@ -3034,17 +3100,35 @@ test_expect_success 'R: feature no-relative-marks should be honoured' '
 
 
 test_expect_success 'R: feature ls supported' '
-	echo "feature ls" |
-	git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature ls" |
+		git fast-import
+	)
 '
 
 test_expect_success 'R: feature cat-blob supported' '
-	echo "feature cat-blob" |
-	git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "feature cat-blob" |
+		git fast-import
+	)
 '
 
 test_expect_success 'R: cat-blob-fd must be a nonnegative integer' '
-	test_must_fail git fast-import --cat-blob-fd=-1 </dev/null
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		test_must_fail git fast-import --cat-blob-fd=-1 </dev/null
+	)
 '
 
 test_expect_success !MINGW 'R: print old blob' '
@@ -3399,38 +3483,68 @@ test_expect_success 'R: terminating "done" within commit' '
 '
 
 test_expect_success 'R: die on unknown option' '
-	cat >input <<-EOF &&
-	option git non-existing-option
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	test_must_fail git fast-import <input
+		cat >input <<-EOF &&
+		option git non-existing-option
+		EOF
+
+		test_must_fail git fast-import <input
+	)
 '
 
 test_expect_success 'R: unknown commandline options are rejected' '\
-	test_must_fail git fast-import --non-existing-option < /dev/null
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		test_must_fail git fast-import --non-existing-option < /dev/null
+	)
 '
 
 test_expect_success 'R: feature-only names are rejected on the command line' '
-	for opt in --alias --get-mark --ls --notes
-	do
-		test_must_fail git fast-import "$opt" </dev/null || return 1
-	done
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		for opt in --alias --get-mark --ls --notes
+		do
+			test_must_fail git fast-import "$opt" </dev/null || return 1
+		done
+	)
 '
 
 test_expect_success 'R: die on invalid option argument' '
-	echo "option git active-branches=-5" |
-	test_must_fail git fast-import &&
-	echo "option git depth=" |
-	test_must_fail git fast-import &&
-	test_must_fail git fast-import --depth="5 elephants" </dev/null
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "option git active-branches=-5" |
+		test_must_fail git fast-import &&
+		echo "option git depth=" |
+		test_must_fail git fast-import &&
+		test_must_fail git fast-import --depth="5 elephants" </dev/null
+	)
 '
 
 test_expect_success 'R: ignore non-git options' '
-	cat >input <<-EOF &&
-	option non-existing-vcs non-existing-option
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	git fast-import <input
+		cat >input <<-EOF &&
+		option non-existing-vcs non-existing-option
+		EOF
+
+		git fast-import <input
+	)
 '
 
 test_expect_success 'R: corrupt lines do not mess marks file' '
-- 
2.98.0-rc2

