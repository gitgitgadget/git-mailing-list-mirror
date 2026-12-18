Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606365;
	b=iX1GgcTeO6cDjk+w6smuge5cXT1E0fTNtjHeBqyMACxeZtTe00TbewZ3Hs5kwoSuxkfW
	 maBaU9sruK1WnufnJ2r9ync76/GJTEObXNpnUzHuSRyiyfZaNVS554xa4Co0MJKApWWt4
	 54Vpd9zq/ZSCyPMz3pNSIedhTYB7M1uqZ+f+x5u6S2lS/3pywhdmVzU5f4tO2svMsr+rB
	 aVB7E5qNelrdecllrLbLekYfgm9gI9EevLYe1EBL2D4Tnvi3KWCSZotgImWZ9DId0I/zQ
	 p8KwhWCcwa6WkzpYqvZ1nqOiL2ZGr37ibWoo0E4xDHMVkkLGZbT1W3sCZKPgPdOtm6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vI+pHlrlIX0EMT1yKaG/VcOPYimO3ON4FCv0EhbBzQo=;
	b=sBJ/u2tv4m/bVKbQlKksKidQqoROR2zLg41LLysmrYSzoW/tspzJQQtZWILLuytlEpji
	 7k52jPvdt2tvM7RhltdcQap6mxBoz8cQQwLtWOklojCtlWPJ9eKWxO+QrifVckAOyEcIx
	 kptMA+VHWFSqAxNhfAddTCe0s+v7FrrmAVV3PwkMWzhKv6F7+Kssbamr31RVy+bCrqXWa
	 cqNlnO+r/N64PxrWzgDGFrotpKxPY93026XuA0hdsyN9lSdzOL+Deha0F5SFlv/Xn1aBR
	 nsHfWx51EFPEgxolpXKXKsxhXGdgGFv73bPVRoNyHY0hs6HARoIJp5TlXitMDYTt5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFbrdj5e;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81265606A33B
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 15:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81265606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFbrdj5e
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so2469195eec.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606365; x=1798211165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vI+pHlrlIX0EMT1yKaG/VcOPYimO3ON4FCv0EhbBzQo=;
        b=sFbrdj5envrU3zaKg5aM3rtN7I/OOjr5odEvqG0/5sGUzJ869PSrZtyj61T+j9sPjI
         foFztaan8jVah4XYfz5RsaHG0/0GcOTsPMJkLNPXNfruwR5v0D42F04Jwx9YraGbQb3j
         Em9N9V4Mt20u4eSlDJOy2Jbfi/l/HnJATalWK7nkLqAbbY4Eq+EYSt9d/8eKn77ubOha
         O+0rlLSHcEJqIcfRdOqi5RK+NhC8RIVZlnvNUKBT51FQaRyfx8NXyHNZtm1Ln5RUgplR
         RtPL8yjiZFG9emgBCJcJdOtLn8VAoUXiZY76/0y/hcOtWLC6vH1NqntUL5VD9nVzI8tb
         /vYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606365; x=1798211165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vI+pHlrlIX0EMT1yKaG/VcOPYimO3ON4FCv0EhbBzQo=;
        b=XCdB0gWdCXdRB6/ffYex6KDioj8Yn2c5YhXFbiwqu9m7KGQInBX9nd4YQbeFVg3fQg
         MZHrDnQfr3freRTGMFD/nsr4NK0U06Qxau8uuJZx7woyQQHsQlmGRStGwFGA7r7DFTK5
         WK/58tfE/r4RiZqxuvnZIXgTXcX/gvPGJysvIobgqBrfWpaWjiUJdyFXRJ27A//he1g6
         Wq5YslPugFcUp6Bo3of44KTQBH0YnR8GpuasQN3RTwjrCy98fvpJ5N2gJ9qeXIMHjqM6
         HoF5kD9v8kXoRwsJzNqnifec096Y29TA4rLGgEBRekgLwTlj+SgYwpjssAQdvXnCPpQU
         3Qtw==
X-Gm-Message-State: AB4q+uEmJTZjlUIlihoT91RgKH5HTdO0lVSkmODxJVP7P5nqYnU3tEhx
	5umJ0D+eKnz6ZRQdIzi1zol94IRIFZXqueBZ8eSi0msbgZrHX5NSStpEEyluSA==
X-Gm-Gg: AZFdTZfrxMNqwgpaaw/rwJ9WmDT4r78YJUPRMInJij69yk8HjvvSz2COD5IYV/XdXio
	+IG2CYrlH1LWnYud6vVq0QB6LyHbRMWOfVhP0zSYTsM6tY7ERv+v+5zv+G6iHi+MZsOq/E2l1Dy
	dgVeTFmp0m2FlvQeRfD0P40gC92BSvmxqRCwcTY/eY7TAvyQtYzLVaNadbm9ORekpZXUz2DYqwn
	ECx5+RosYQRG1ZUAexhjq+Ma4AFKqLwOV4mh9GwM6yVK/XwaNoFbYSAsfY6omEX4TWCrEt5Qirk
	fy8rLx4El5LbvOHqdFjfwFwVpMMtjeMB0j1g7S8QuQxxmFw7x9DkGZUfejYjDPmsyU3L15DfWx8
	rn501r5sm8qiEkwgRq+KIakBIGu0guc3ic3pXt0F66na/tf07z1JmvsvDfmX1dV2D4XFz2uFr44
	aHWUPCmYQTnvabXP1DeloqVQCYG4x3gbATjAkMRD6MpHNilmvox8UVspHVpQQTGrBkGaFNb4XkO
	O0yKqm0ts8FCIQQm63LF6kWrCZsMtofzUaA+wG7LDzXOhI+584DITWUirgDWY3QvFKIeEyv/2hd
	NhiWwe8HuM/2kJaUaxsqrfd/NWGVO5OhXCOl+bCMJ0td8tcOUHG0J/Q1BDiK
X-Received: by 2002:a05:7300:8c15:b0:387:7161:6326 with SMTP id 5a478bee46e88-38a84da6cf4mr3162907eec.18.1797606364460;
        Fri, 18 Dec 2026 07:06:04 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm30803768eec.26.2026.12.18.07.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:06:04 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Fri, 18 Dec 2026 20:35:49 +0530
Subject: [PATCH 1/2] t0000: move EXPENSIVE lock setup into its own test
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
Message-Id: <20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
In-Reply-To: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.16.0

The subtest that plants a stale EXPENSIVE lock carrying its own PID
did the planting at the top level of the generated script, with an
&&-chain that stopped right before the test_expect_success.  That is
valid shell, but it reads like a broken &&-chain. Further, if the
setup failed there's no hint at the moment; only the outer test noticed
it later, indirectly.

Do the setup in a "setup" test of its own instead.  It still runs
before the EXPENSIVE test takes the lock, and a failure now shows up
as a failed test.

Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
---
 t/t0000-basic.sh | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
index adc22efe17..cfaf3666f2 100755
--- a/t/t0000-basic.sh
+++ b/t/t0000-basic.sh
@@ -771,9 +771,11 @@ test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
 
 test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
 	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
-	mkdir -p "$TEST_RESULTS_DIR" &&
-	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
-	echo $$ >"$TEST_RESULTS_DIR/pid"
+	test_expect_success "setup" "
+		mkdir -p \"$TEST_RESULTS_DIR\" &&
+		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
+		echo $$ >\"$TEST_RESULTS_DIR/pid\"
+	"
 	test_expect_success EXPENSIVE "takes the lock" "true"
 	test_done
 	EOF
@@ -781,9 +783,10 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
 	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
 	check_sub_test_lib_test_err expensive-lock-own-pid \
 		<<-\EOF_OUT 3<<-EOF_ERR &&
-	> ok 1 - takes the lock
-	> # passed all 1 test(s)
-	> 1..1
+	> ok 1 - setup
+	> ok 2 - takes the lock
+	> # passed all 2 test(s)
+	> 1..2
 	EOF_OUT
 	> # removed stale EXPENSIVE lock left by PID $pid
 	EOF_ERR

-- 
2.98.0.rc2.309.g53c45e8dc2

