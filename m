Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709851;
	b=FVGhzW21BCxQf30rth5MwzoZ6j15FbKPU8H2JBaKb2PX7OrmvMY1reva3Ms4uxN/svhT
	 KnKX3R6zFj3a+BN4ppe7/dB8yRBPMqbam6pzPR5PFNkhzPTpmqhk0oPhDFIdwZE0o5kH1
	 CeougqEajbdTajU0ajda8gN/tfJcEJfN920EoKJ29tpv1jey1QKweqOID7iZuT8zs84vD
	 QO0AqoxIFydem8ZOWQwDlOCcJav2njzPjVvcSDBu5YYrulDT9rpIkJnZXs1TqV5k1BE1S
	 MQa/wdD2PXt8lAZ16gnf3veaQEwp6k4SpguGsvTf429lfpt+08BDi0YukFsaMOXT86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d45gJcbhVuqB8pD88CXoM6gbU2uBG1zVooMUh+WnlsE=;
	b=Q1S/nH5UppCHXv57fjKE9f12is1pnUeB/LQNCOp9PUxXFzroAQXeqk0d3sFcDLfcjzV3
	 FndPdvkvEO6dOZzYoNcMsKDHW7nQIwDZsckHgMRF3CO1clELGoqjUnIiMITc61E1pt14b
	 PrmRNloUnC6MD72FfwOh9PEyjmka3YRTq89bohZo/Vn1pHt6TSbptQflcvckcsdq7/imu
	 b98NZ7sMNmMmzPW61wHGK7WwlF/xx4B117cAJivwZHfhHIKN8SSeD341m78PiJGoRiffm
	 LV82WiSBlM3Bt0XjJMeinvrD75mUMT1uE+foPdYD3hSSErlt07R5mvSSB3aeS2cb1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA1yx03S;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1875F606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 19:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1875F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA1yx03S
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f22973cad1so1029124b3a.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 11:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709850; x=1798314650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d45gJcbhVuqB8pD88CXoM6gbU2uBG1zVooMUh+WnlsE=;
        b=HA1yx03S4wVA26/MfPlFWPG8dKhrkQYf5/pOZ8erKMWu/gyg0PsiSHiqpEAfNcQdQD
         WEtMjqK8Or+xRMAvl6sozPfqYdQYx0eLD3FY1YP8kbw7kimZLJr0W0UFVjiUG16Mp8UN
         xtwA1y7eUGKvi/Uw4w1JhzTlNMSpE0t7XQFTIJwbRSOGfMZTdQHOjAf11uXux36Duamy
         KNEjbQ0IZ4I6TNJUwm44YqF6qX3NNJxKPKMvwHyyyMIMLkIB9/27m9912jHArAUlYPOJ
         7nTalWlnZj3mL+Oq/9Ewvz3tFNJCMUULhxM5B6KCSTRmzJ0+OVgA05tSOvUb4qpa1yBL
         avig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709850; x=1798314650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d45gJcbhVuqB8pD88CXoM6gbU2uBG1zVooMUh+WnlsE=;
        b=anFvkOH4dRye2ToVEvTmAJf3KcSyPIKM1LyEj1Pzrv2YJ270HhUsTC+3gORdtCL9Nr
         3XsMpsc8pRVnp3NEeiod0lcS08uoCCZD57EdBoMSOdIvomyKx3xNBUJKkLtV4vcV2Sxj
         16kdxtIo0dNZ1nKJpHQjPc+ro1wmevrF0uSeVYwY6aZBikW1A7+AChXnyZtM7WGQFzSr
         KbYGLuTO9siza8+vlBChgWPs7XZIkpYpWjPPh1XEYyzniSmHO8F+4q9OenaAbl7R/Qur
         ZNHDnmR7mTWvVFt3lf0z0vjxKV6Tt1FI9WQp/zxz+WgNJe/+wyU0EOs2B6mDmfo9WZsD
         lGkA==
X-Gm-Message-State: AB4q+uGBnwywc8rHBQstq8hWHWV1orLEUGlkqba69oEo9kU4QCZgBq6q
	NZl5shKwtT9ueKEaLTLK/LOo+ZNchf/pjCRqC2lFMRo6cZf9vFhCREXdDrGGvA==
X-Gm-Gg: AZFdTZeL+2mKSLX6dHBQPotKHYfGM0SG5jBBCeSOLY7LbPV65JOZGlew1dB1xdZ+6H0
	vljhauBLtiQ3+3QzaerHypP3PhPm83VL2wCD61po43v21LzT2FftdEAkNXKgVBlb0waWDXLAZoE
	1l8EXWqSodQTExUqVLGD1mwawk+mSZOtHaMiyVmTXvrl0V540R6DpZz0f0s5Pp1uhQ/O4gKSXkr
	g6nk5hu0IOQCUtfU/VgmMjslO/ZE6VWVm0VDd0XBa5G5Faz1GFY0cMbkwl4h5dNGidSM0bD42cF
	T3OmX0xvcLep5QKMT3SSZ422D+a/2SSspyPx4aLnAyToOhZ2xzA0Pulf2Cw+/LwcITk8dRnR0Oh
	CC2gcqSwX3ePurMxWf7RsVwfOlDVA2TdNQ5ittS/CP8f/63dVVUgETknDY3Oi+hyH/2uXwUPPUO
	M5UTreu9UsO3LZDP3a2lgMIHo5BQh2KIIxv7mJ/K7M58BJGls9uMhCK2NfihG+SwK0BwNdxehWH
	k7UMGz654yNTysz9zM4I065E7ymcAoCfU+vZqNWWAMwELdAY6eM23eaN0wPBANETXg/C3wYNBet
	QX7J2SwcdBux5AgDV8O5NMNIJucVv25Wu6dnW08x36dUame46YzlaULugPw9sb4K0N0cKXtd3fB
	8fdmgCSknWfsi
X-Received: by 2002:aa7:8881:0:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8f2460d5907mr1819407b3a.21.1797709849806;
        Sat, 19 Dec 2026 11:50:49 -0800 (PST)
Received: from fedora ([2409:40c2:1230:f1f4:25be:db37:b9e5:7bdf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm1829366b3a.37.2026.12.19.11.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:50:49 -0800 (PST)
From: Ritesh Pandit <riteshpandit1708@gmail.com>
To: git@vger.kernel.org
Cc: Ritesh Pandit <riteshpandit1708@gmail.com>
Subject: [Newcomer PATCH] t6137: avoid suppressing git's exit code
Date: Sun, 20 Dec 2026 01:20:14 +0530
Message-ID: <20261219195014.13676-1-riteshpandit1708@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When "git ls-files" or "git ls-tree" is on the left-hand side of a
pipe, the shell only reports the exit status of "sort" on the right.
If git crashes or fails, the test would not notice and might still
pass.

Write the output of git to a file first and sort that file instead,
so that a failure of git makes the test fail.

Signed-off-by: Ritesh Pandit <riteshpandit1708@gmail.com>
---
This is my microproject. I announced it here:
https://lore.kernel.org/git/CAEMJv2oFo8-pAL+OTCtHjX3Dot_v0U9zedOxGJbW354TJonyZA@mail.gmail.com/

 t/t6137-pathspec-wildcards-literal.sh | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/t/t6137-pathspec-wildcards-literal.sh b/t/t6137-pathspec-wildcards-literal.sh
index 17a03085ef..1e75a511d0 100755
--- a/t/t6137-pathspec-wildcards-literal.sh
+++ b/t/t6137-pathspec-wildcards-literal.sh
@@ -88,7 +88,8 @@ test_expect_success 'add wildcard ?' '
 		?
 		a
 		EOF
-		git ls-files | sort >actual &&
+		git ls-files >output &&
+		sort output >actual &&
 		test_cmp expect actual
 	)
 '
@@ -103,7 +104,8 @@ test_expect_success 'add wildcard [abc]' '
 		[abc]
 		a
 		EOF
-		git ls-files | sort >actual &&
+		git ls-files >output &&
+		sort output >actual &&
 		test_cmp expect actual
 	)
 '
@@ -120,7 +122,8 @@ test_expect_success 'add wildcard f*' '
 		f?z
 		foo*bar
 		EOF
-		git ls-files | sort >actual &&
+		git ls-files >output &&
+		sort output >actual &&
 		test_cmp expect actual
 	)
 '
@@ -151,7 +154,8 @@ test_expect_success 'add wildcard f**' '
 		f?z
 		foo*bar
 		EOF
-		git ls-files | sort >actual &&
+		git ls-files >output &&
+		sort output >actual &&
 		test_cmp expect actual
 	)
 '
@@ -373,7 +377,8 @@ test_expect_success 'commit: wildcard ?' '
 		?
 		a
 		EOF
-		git ls-tree -r --name-only HEAD | sort >actual &&
+		git ls-tree -r --name-only HEAD >output &&
+		sort output >actual &&
 		sort expect >expect.sorted &&
 		test_cmp expect.sorted actual
 	)
@@ -405,7 +410,8 @@ test_expect_success 'commit: wildcard hello?world' '
 		hello?world
 		hello_world
 		EOF
-		git ls-tree -r --name-only HEAD | sort >actual &&
+		git ls-tree -r --name-only HEAD >output &&
+		sort output >actual &&
 		sort expect >expect.sorted &&
 		test_cmp expect.sorted actual
 	)
--
2.56.1

