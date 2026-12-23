Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039154;
	b=piZgLR/d1h2XZg3g9ZK/XKLMXEtbDGwQrJFYpr05vi20xP+aOTCRNBOfbqdPJiSQeSNM
	 aR65Pi4dbwWHdZFgUKNyLP8fb650hiu8jeDlCXBTGoPYMHNiBp6cHSgzB2pDEKGtqC7KF
	 Pd4r/Qxv7Tf4xW7CrcsO3joRUpNEK8GIyE97zbRIQnXa/iT/5z0eh8F7Bo7XWI2b7jrGb
	 CQw9wKgv6u6Xlf3Oiee0cCDXfMTXbQdbe+IiMNTW+2Jj0j8tMkhPRO3vUXm2p/g1lItW2
	 GEqQK5dcPg4Nrs/ibRxptsjVoCK1Nt+Xf2XJZ1z6nJi48V+BYut5QSqv6GzQZRvb7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039154;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=lhVKEt0dEW1fk2U8AiU3bV+jlxmzWZ+8xeVKlEJY5tA=;
	b=pd+mr3z5W/dFAuAuMmPloH6uxHp3tD2bE9UHeCBNHNbYy6hDBoluQ53F65yAPjvrPX0F
	 CArqJhY184DcPF9WkU1vyYLQWFoCUxaGo/Dtm93TNJY4ohPTalQLuB45eMRlEhaYn5Pau
	 iabkYUnnPz4wro7lLQ+kjneHx9B9eqBGEyQnWMAt9VXWRr8odLlP5MzLVK7ZDahD6Z1j/
	 1T54J/Jd/XvaEwRAhF+DnvRs1jJJr6QBQxHcJQfPllTRDEqXK89PZQ02Igxc0KHh6aI36
	 svGATgwWkKfeI/uM05hhEiz6rLJt7n0l7V7rVjRLcxG6wMWLpP5i1Zo7v6aSSa0m7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=Qumch6IK;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F55C606A33A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F55C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=Qumch6IK
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHz2DM5z79
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvbHz1NpfzbdD;
	Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lhVKEt0dEW1fk2U8AiU3bV+jlxmzWZ+8xeVKlEJY5tA=;
	b=Qumch6IK3311Cw3zxJy5QzpXk3St+olqr1hynO6jKOTur3BSvWm9ZH+kVRidzV9JznQyLN
	I799a8BMN4wyyqWzuvSln+HhnrthdK9bVOz3bCYk9l7267GrX5QGwXCVAltRCjioGnjVVB
	NM9OSbZhWROmqzCng/CKUhMGYqcD2t6LFGKgVPJomyftX3ZGzzikOaXP0mgUBlMPCkMNVa
	0n2IREet0G37yrMUwfCHdUV5G1rsG/0gqRFoZ4kgofT50Zy3y1JLfpnOhdVkstIV0UVefY
	S971ZfbZQLBWxw6lOdqvQz2PgkNGRLIt9v1Sb4FGsSqg6GNxfNN6tZFcTThaYA==
X-CM-Envelope: MS4xfNq8V7mtN73WD511uSOmeSCBalbmigMZLpzyCfjrqnsGNR1jVU+6App7bjI4yLkL6B/zlRFIPXiGjoSsFgU8oBzJNgf9wnScllH731AThBgfzxU1DAkI aOicEfZlajKIUAEbs7C3dj4XrT5dCMy9vfVZ++XCB1xKOuX+q2prSpJBHf9WcMoge410tYbb74TTuDAPPb3IungJ5msKvz2yBWccot6wLJ7ijYwDJMmSPuYC OyEpfVxqBW+IBp7VStVv+V74tHFLy/H2jV9ivHCB68mOOxKOMxoTUO+fxHGE5xpj
X-Soverin-Id: 01a2a37c-2198-75f3-9ccf-00a472cd6f08
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id DA7661800443;
	Wed, 23 Dec 2026 16:19:10 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 14/20] t9300: make the series Y tests self-contained
Date: Wed, 23 Dec 2026 16:19:00 +0100
Message-ID: <20261223151906.46956-4-karthik@nayak.im>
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

Similar to the previous commits, modify the 'series Y' tests to make
them independent of state from previous tests.

The 'Y: setup' test only fills the OID cache for 'Y: rewrite
submodules', so merge it into that test. Also clean up the
repositories created by the tests.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 40 +++++++++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 1022299b7d..7b755d8de1 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -4579,27 +4579,35 @@ cat >Y-marks <<\Y_INPUT_END
 :4 ff729f5e62f72c0c3978207d9a80e5f3a65f14d7
 Y_INPUT_END
 
-test_expect_success 'Y: setup' '
-	test_oid_cache <<-EOF
-	Ymain sha1:9afed2f9161ddf416c0a1863b8b0725b00070504
-	Ymain sha256:c0a1010da1df187b2e287654793df01b464bd6f8e3f17fc1481a7dadf84caee3
-	EOF
-'
-
 test_expect_success 'Y: rewrite-submodules-to feature forbidden by default' '
-	echo "feature rewrite-submodules-to=sub:sub2-marks" >input &&
-	test_must_fail git fast-import <input 2>err &&
-	test_grep "feature ${SQ}rewrite-submodules-to${SQ} forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		echo "feature rewrite-submodules-to=sub:sub2-marks" >input &&
+		test_must_fail git fast-import <input 2>err &&
+		test_grep "feature ${SQ}rewrite-submodules-to${SQ} forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'Y: rewrite-submodules-from feature forbidden by default' '
-	echo "feature rewrite-submodules-from=sub:../Y-marks" >input &&
-	test_must_fail git fast-import <input 2>err &&
-	test_grep "feature ${SQ}rewrite-submodules-from${SQ} forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		echo "feature rewrite-submodules-from=sub:../Y-marks" >input &&
+		test_must_fail git fast-import <input 2>err &&
+		test_grep "feature ${SQ}rewrite-submodules-from${SQ} forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'Y: rewrite submodules' '
 	test_when_finished "rm -rf main1" &&
+	test_oid_cache <<-EOF &&
+	Ymain sha1:9afed2f9161ddf416c0a1863b8b0725b00070504
+	Ymain sha256:c0a1010da1df187b2e287654793df01b464bd6f8e3f17fc1481a7dadf84caee3
+	EOF
+
 	git init main1 &&
 	(
 		cd main1 &&
@@ -4619,6 +4627,7 @@ test_expect_success 'Y: reference pending tag or commit' '
 	pending_tag sha256:85edc5eac315bc680677b2fc71622bd77476f057eb8dc8ed6a497803a24f1f46
 	EOF
 
+	test_when_finished "rm -rf reference-pending" &&
 	git init reference-pending &&
 	(
 		cd reference-pending &&
@@ -4656,6 +4665,11 @@ test_expect_success 'Y: reference pending tag or commit' '
 
 test_expect_success 'Y: rewrite submodules via stdin' '
 	test_when_finished "rm -rf main1" &&
+	test_oid_cache <<-EOF &&
+	Ymain sha1:9afed2f9161ddf416c0a1863b8b0725b00070504
+	Ymain sha256:c0a1010da1df187b2e287654793df01b464bd6f8e3f17fc1481a7dadf84caee3
+	EOF
+
 	git init main1 &&
 	(
 		cd main1 &&
-- 
2.98.0-rc2

