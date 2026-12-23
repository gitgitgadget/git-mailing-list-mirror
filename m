Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039153;
	b=3dz9FsWx6P/F6MA0tXqey1+VT5LROrIRSZdwbZ4gwilVu3uaFdOtZdNWvxA3fLxdbnik
	 p7P8of9zTGpSYh7ALtdnN7NK0HDDkcvK2gJrgyNiLejsq9NNSi+cvImRN2T3Xx0NCRCBA
	 mrXeRTCu0105y6XW6sDibZZiKkMaekWgAGygvV5dLqzRoKOX8MIrD1nvWwurO513HJpAP
	 RndICncYDABBuoXfNsaEc7iwMB2jvzPgAiCdjJzjJJY5Mc9f60xp1g4zDQF9szXsun/fr
	 elmDZdlqZSuS5PoKovUGHcbE7GpB+t+dxtNQGgFQNfRGgbw+c9IWsveXZmjNn2PTjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039153;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=1js0G3k73jjlijg8WmoKSMilm8P5DLb1eBrqz75kj0M=;
	b=SxpntyNvPQm/j9cHoSddmSGH5K1tRb84v/14Zi9QcZ1NDxuf0RQxekG2JLtQ4B0XFxxe
	 Fn0RkGNcqy6fDD/UoAnVcrKGqx+ZDt4fvudrIOBHGpNAVoZHoEAjtCThtVGinj/yJEZhj
	 zSHg0hBmwqVhi9H/5OaOEN14L+rz1BtBjklKXrXOKGWqxFrtIaUl370jHuG1d/zfZEbhZ
	 hTstmsidXduDwqXcNw0FvDKeo7PIq7kEXHDtgST1IqQVWOAWwa6yWeSyVr/Paj/fVpnPA
	 crDulRA8P2yBr32lxUSFvqMZu0WPEz7XRQykcvHIAaOzyx4wRGhxu39l+hue1u9fdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=fPYVu+Lv;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90084606A33B
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90084606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=fPYVu+Lv
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHz12wqz77
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvbHz02FlzbdB;
	Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1js0G3k73jjlijg8WmoKSMilm8P5DLb1eBrqz75kj0M=;
	b=fPYVu+LvSDtLiE6kT0PzP4mLBdRF9PdeV9ARJpO66FDH51DeSn8ORPlokXizHqb9FCvP+o
	bufTNJ6Cq154+cai0Ty4M/kdufxUUkNrdt+N41xTZhqBoSq9YprnoO1g4OchVTCAwVjVHF
	VylzKrVeCjPZ3MmtapsT86hEIgFXlBYF+LVatT5zVtYCAjkjDQ4+2WmXi0Yb6Ti7AhWEgM
	g0OvN1GJEdt17S8ChXz+ksGWRiSqxnXbpUnGxEzQtjPfa2uep01ZA3bxDt2MuN9y55eh08
	x/6hyts9cxFF32Ww9IjSH/BgagJ7wBJFxXAAbBH1Z191sxRxO8pswusLZ2Y2Vg==
X-CM-Envelope: MS4xfNvf9b+bY3ho+iN1smSCFMOAQAHpQKv2LGCbC8slZxzYFRqPz2TcYs5Qz6K79NtztXHbmxTfHXgpQkAgpVNPG3uJyFdMxiIR/VYz9pRQbvL91OjWgnZY 49+HaHcP/T4JKRXi4duXv2ur4UGEf5KF/2QezwaQcurtmyOh20vpcCDV0vtsRoHcMwXl8XLbdJkux/qQ7/bB/t8xS023+X4Fh+XbCAautKiJnUV0oeMSbWiI vgIES90G3WDFN+Yi2nTIN22XEN49IBma9A40e92JyyPh3Y29W7UDlIIoqFlnq9GeAlTbmMbT2/46ydsTOV7uB3CyvZZ/yJwtkgoRBbump+wpcObnlSp9gXtD J2Lm4ZhZ
X-Soverin-Id: 01a2a37c-2198-7552-97a3-691811ea95f3
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id AE1581800030;
	Wed, 23 Dec 2026 16:19:10 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 12/20] t9300: make the pack edges test self-contained
Date: Wed, 23 Dec 2026 16:18:58 +0100
Message-ID: <20261223151906.46956-2-karthik@nayak.im>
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

Similar to the previous commits, modify the pack-edges tests to make
them independent of state from previous tests.

Pack edges are only recorded for packs which are kept, so set
'fastimport.unpackLimit' to 0 for the import.

Create the repository with 'git init -b main', as the import builds on
'main' and t9302, where this test ends up, doesn't set
'GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME'.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 90 ++++++++++++++++++++++++++----------------
 1 file changed, 56 insertions(+), 34 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 54394c892b..5b8550584e 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -1030,50 +1030,72 @@ test_expect_success 'H: verify file' '
 ###
 
 test_expect_success 'I: export-pack-edges option forbidden by default' '
-	echo "option git export-pack-edges=edges.list" >input &&
-	test_must_fail git fast-import <input 2>err &&
-	test_grep "option ${SQ}export-pack-edges${SQ} forbidden in input without --allow-unsafe-features" err
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		echo "option git export-pack-edges=edges.list" >input &&
+		test_must_fail git fast-import <input 2>err &&
+		test_grep "option ${SQ}export-pack-edges${SQ} forbidden in input without --allow-unsafe-features" err
+	)
 '
 
 test_expect_success 'I: export-pack-edges' '
-	test_when_finished "rm edges.list" &&
-	cat >input <<-INPUT_END &&
-	commit refs/heads/export-boundary
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	we have a border.  its only 40 characters wide.
-	COMMIT
+	test_when_finished "rm -rf repo" &&
+	git init -b main repo &&
+	(
+		cd repo &&
+		test_commit one &&
 
-	from refs/heads/branch
+		cat >input <<-INPUT_END &&
+		commit refs/heads/export-boundary
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		we have a border.  its only 40 characters wide.
+		COMMIT
 
-	INPUT_END
-	git fast-import --export-pack-edges=edges.list <input &&
-	cat >expect <<-EOF &&
-	.git/objects/pack/pack-.pack: $(git rev-parse --verify export-boundary)
-	EOF
-	sed -e s/pack-.*pack/pack-.pack/ edges.list >actual &&
-	test_cmp expect actual
+		from refs/heads/main
+
+		INPUT_END
+		git -c fastimport.unpackLimit=0 fast-import \
+			--export-pack-edges=edges.list <input &&
+
+		# verify edge list
+		cat >expect <<-EOF &&
+		.git/objects/pack/pack-.pack: $(git rev-parse --verify export-boundary)
+		EOF
+		sed -e s/pack-.*pack/pack-.pack/ edges.list >actual &&
+		test_cmp expect actual
+	)
 '
 
 test_expect_success 'I: export-pack-edges via stdin' '
-	test_when_finished "rm edges.list" &&
-	cat >input <<-INPUT_END &&
-	option git export-pack-edges=edges.list
-	commit refs/heads/export-boundary-2
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	one more similar commit
-	COMMIT
+	test_when_finished "rm -rf repo" &&
+	git init -b main repo &&
+	(
+		cd repo &&
+		test_commit one &&
 
-	from refs/heads/branch
+		cat >input <<-INPUT_END &&
+		option git export-pack-edges=edges.list
+		commit refs/heads/export-boundary
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		one more similar commit
+		COMMIT
 
-	INPUT_END
-	git fast-import --allow-unsafe-features <input &&
-	cat >expect <<-EOF &&
-	.git/objects/pack/pack-.pack: $(git rev-parse --verify export-boundary-2)
-	EOF
-	sed -e s/pack-.*pack/pack-.pack/ edges.list >actual &&
-	test_cmp expect actual
+		from refs/heads/main
+
+		INPUT_END
+
+		git -c fastimport.unpackLimit=0 fast-import \
+			--allow-unsafe-features <input &&
+		cat >expect <<-EOF &&
+		.git/objects/pack/pack-.pack: $(git rev-parse --verify export-boundary)
+		EOF
+		sed -e s/pack-.*pack/pack-.pack/ edges.list >actual &&
+		test_cmp expect actual
+	)
 '
 
 ###
-- 
2.98.0-rc2

