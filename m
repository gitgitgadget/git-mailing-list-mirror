Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850039;
	b=ZlL7xANSoTrj17A/PjtTldtiO1emMGQmeN+VRxucQOk90Pq6v3vch8AWZf2xKy4w1Bt9
	 0hVDjxREVuRIexkLSi3elrX+sHzEXwUbJXavABbrXdWXB0EQ+3beiuEFeSsiaE25jk41q
	 8LVU7zpmPJhlqCOnOSOOQoRxBgHJ9kYNtD++eWQhMxVnbIcns4WUfZ5WKxE8M/2gZEGty
	 2/wh1Kny6lbDp8dT0rvgXOkQQLWG0nMNVHMz65eDE+lE1I4F6/MOa/sjQlGzNU7lDr/tC
	 8bpQO957flgCROfdzyhkmIsQtP8/LYOI0fQBJ1L/QDEl+aXO/e+1Vq7IppoxEFZ7Sgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Zf9W3aYB8wKVk2rjBnLPtx0BwvNsbHCWMi+IRyywWQc=;
	b=pdG5z8LxA7sJYh+m0tc87m3lhc2qIoMg/FCoJrO3rXZx5qZHxeZEhB9gyWwvtMD4uqDL
	 MG7DD2UQntw/p96ddOnOtoxlhDP6QXRbliK/GShUSVmexoKRV2uLRH9ne/2B/aWKSj4ln
	 tUcC0KjmAckzgL69zpeMh7kbB4+UEOIyzX70F/BgSDQp2pJmW5uBiHr0aFZgMB/2RZftR
	 uKiPb3ZrmX9qiOY9IB2p5vE59jiv9LR757vL18H4W5stZisY1J9LcBshMU1dZ9FMZRzmr
	 oeff2La6P8z3J8mWGitTRchhA+qx3HpmzHko4Fv2hNgTA/J+ARp6vXGPn+9cp39xhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zUI6C/uO";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44923606A335
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44923606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUI6C/uO
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f242854902so1586830b3a.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850038; x=1798454838; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zf9W3aYB8wKVk2rjBnLPtx0BwvNsbHCWMi+IRyywWQc=;
        b=zUI6C/uOVUv0UBlWoqYMTNhuPIlUFHKpVEQDjkYsJTSydJO2yluqZq426d62BoYs4X
         Rd+GFV9hdprLfT2iMTYpzmoy8xLNoIadxmAluGxkJjF0LVqJCSkBxaRt0RdCKzXP5Dtk
         gntR74WQzg4wVFYLchltXpv8fpgm+J0sKyikcm6LU04kHFSlTCDkq1NEhQHCNqOB3eAw
         vDsixKsUQFQ+73mrdFpt4NcY/0frLZzSstAe7NFgqMmCC+Wn36M0M8dG2BnCsIZMilG0
         ghPpYROC4HaRau6sSSahg1PTVz+RGXp0I3JdPc00M5XhQBL6dOfgZr+lIiU9VEYqm9FW
         g5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850039; x=1798454839;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zf9W3aYB8wKVk2rjBnLPtx0BwvNsbHCWMi+IRyywWQc=;
        b=SyTb3oUYMO7u0IrvdVhKQALcuKszhfcd1PbP/7LDrXXT5VrrMoHdkAWyncG2vhvDqj
         hhRXLEMhleB6Fxg13mPW6fANzaL7EFvbN4EVnTXn3WkQjyyi4aHCOMH6Bsa4pMffvTnm
         ofOmyg1wNWiNkOf1ToqAqK0pvgprdkJkCsoqWK8eNTrZuy0f0tngIfHD0DhpetlVvknD
         a+ukH19/bhBTHrPp8z/VKHUBEyiYTZGbxrScHWlKX6FC3eCnO834biTllVF8C+MdMom+
         wldp0/+X0sjYesXPH7LTPRZT+R2DzEFDZ56bNDQoLSt70fbPlQtaYJ7U8EKqgnC54MQE
         KKAg==
X-Gm-Message-State: AB4q+uEQ2UvgmHyXraVSMDD/WZyN96Go13jQprOlJLCPrk4hFP7tE1LP
	l8AdnZ9t7rE82Wh9CbX/2rmwhuRKwMOvasYHbYuNRPB0u3UDlBeXvavKriuoSg==
X-Gm-Gg: AZFdTZeGdQeIaPUGGanT/NSTDZATUdGiNpQ5sR1Lpoqr03BwQm4lwZqcWJerAM6UZ9h
	rUjsOeMCt1HOD88tAS0aXarye0pIXhtCrdZHnpFcAP/E2oRukbF8yruUaba/bknT4FLaQIG6pax
	kins7kyylZ11FjX/Qvjg/A8sLi8aUWKYGAuG38oEElS9evvZaFTetsNXavvERXDnlIb+gDVnM+T
	S8oK/0JONnaE4T7syYO7blVyuV6JRtuK8pt0xZITDBifH23DZYRMEjj94efM0m2HkhW81iHklvn
	dU8B7Ui1+t9lUz9ecUOwD76hvnSERDtz5r7XZ05vpQyPMMFABE92pw+iLgew9T/Ae27SAFKtR1l
	gyA5vFLV4Mdh1HoEWHDGbuGFRVA+8HLgP+ZkkG0QMl3wu80C9jH1LYW/JQtYlx3PElFOoHVPeg3
	RcR+k3mebCQgdQxNCXVLBL3nGOQ4/eUSVV/0soLnhvVe82U9muTHKh7ptR2mmaJVc4GOuXX36Vu
	vEFybViyiDOR81SDqoSCSlcuU/JgaFd7JK01HYZYKIbtmDkADXgfcDiIsboH9YL1mLy/dy2k/4R
	xTS2QvHJsmYL03uUHj23oeezs9P6+EBhCSgVrnjagV3FE0kdyEt+D15hGzMZ
X-Received: by 2002:a05:6a00:4305:b0:8dd:171c:77b9 with SMTP id d2e1a72fcca58-8f246dd26aamr4853903b3a.45.1797850038504;
        Mon, 21 Dec 2026 02:47:18 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm5279197b3a.8.2026.12.21.02.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:47:18 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Mon, 21 Dec 2026 16:17:03 +0530
Subject: [PATCH v2 1/3] t0000: use here-doc snippets to improve readability
 of subtests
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
Message-Id: <20261221-ks-expensive-lock-setup-test-v2-1-1884aa0b429e@gmail.com>
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jeff King <peff@peff.net>
X-Mailer: b4 0.16.0

The subtests in t0000 aimed at verifying the behaviour of expensive
locks were a bit difficult to comprehend because they use double-quotes
to wrap the sub-test body in place of the usually recommended
single-quotes. Further, they also had the caveat that the tests would
fail when TEST_RESULTS_DIR had any metachars in it. This is possible
for instance when running the test using a command such as:

  TEST_OUTPUT_DIRECTORY='/tmp/$I_AM_A_HORRIBLE_PERSON' ./t0000-basic.sh

Improve this by using here-doc snippets for those tests. No change in
behaviour intended.

Suggested-by: Jeff King <peff@peff.net>
Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
---
 t/t0000-basic.sh | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
index adc22efe17..ec9b0a2afc 100755
--- a/t/t0000-basic.sh
+++ b/t/t0000-basic.sh
@@ -746,12 +746,12 @@ test_expect_success 'subtest: lazy prereqs do not turn off tracing' '
 	test_grep "echo trace" lazy-prereq-and-tracing/err
 '
 
-test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
+test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' - <<\EOT
 	write_sub_test_lib_test expensive-lock-dead <<-\EOF &&
-	test_expect_success EXPENSIVE "holds the lock" "
+	test_expect_success EXPENSIVE 'holds the lock' '
 		echo $$ >expect &&
-		test_cmp expect \"$TEST_RESULTS_DIR/expensive.lock\"
-	"
+		test_cmp expect "$TEST_RESULTS_DIR/expensive.lock"
+	'
 	test_done
 	EOF
 	mkdir expensive-lock-dead/test-results &&
@@ -767,9 +767,9 @@ test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
 	> # removed stale EXPENSIVE lock left by PID $pid
 	EOF_ERR
 	test_path_is_missing expensive-lock-dead/test-results/expensive.lock
-'
+EOT
 
-test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
+test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
 	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
 	mkdir -p "$TEST_RESULTS_DIR" &&
 	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
@@ -788,20 +788,20 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
 	> # removed stale EXPENSIVE lock left by PID $pid
 	EOF_ERR
 	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
-'
+EOT
 
-test_expect_success 'subtest: EXPENSIVE lock is released when exiting mid-test' '
+test_expect_success 'subtest: EXPENSIVE lock is released when exiting mid-test' - <<\EOT
 	write_sub_test_lib_test expensive-lock-exit <<-\EOF &&
-	test_expect_success EXPENSIVE "exits holding the lock" "
-		test_path_is_file \"$TEST_RESULTS_DIR/expensive.lock\" &&
+	test_expect_success EXPENSIVE 'exits holding the lock' '
+		test_path_is_file "$TEST_RESULTS_DIR/expensive.lock" &&
 		exit 1
-	"
+	'
 	test_done
 	EOF
 	run_sub_test_lib_test_err expensive-lock-exit --long &&
 	test_grep "FATAL: Unexpected exit" expensive-lock-exit/out &&
 	test_path_is_missing expensive-lock-exit/test-results/expensive.lock
-'
+EOT
 
 test_expect_success 'subtest: tests clean up after themselves' '
 	write_and_run_sub_test_lib_test cleanup <<-\EOF &&

-- 
2.98.0.rc2.309.g53c45e8dc2

