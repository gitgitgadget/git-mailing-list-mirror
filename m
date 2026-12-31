Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721106;
	b=c5t4qAVs72Yur0uXdIoazPeuBN+oB3H6v0lh4wEJU7jhStjk7WdEyZuVlHVQniOJgbgb
	 3Bs7d3hYjYVftut4elG0EdbumaobxN08LoPtfp8Nt10+ULOsmhH+rzB3GbW4NMCqRuQpa
	 5bd49cvbGdSHixZAMs++JEyQoboXPtvT6rl7H3rRBncVil1dZ5Z13ojC1oPbMX/c04oTS
	 yX3O1gYBaySbJ+vfj8JUj2hf+hMKSOYP6WySZQYYDYWSvqJfHnLWcyJPtSTuTwsUlkKZe
	 AWmyNwIzbmExSmuS/RxIF0SWNHEHXTbg351gC+UnSKqYVo1WZQymOyyDrTj/ez84ZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=LywDkFAvVuQ79/McqriTSp9BMI0h7UFzsBOxsQCssyI=;
	b=PVdxHNDavpz9dm15L8F1F11EVKk4e8IPJZ/T7seypABaEJBVz4vMWDDMBw9vLKxAIF3g
	 8aANOWsjiSrBHkulleRLy83jjNfuHPzr+oAvMZZCsHhm3lWE3rYaLL3XNLc24w+7JV2qL
	 PxZmDsDxs3jDLLpHMjaEte4VnxrhdG5FfJJlawXG676PQPKJzRPpQfExAOtHy1XsxxURz
	 tkbkVCZI+GGyuPKQBDp+JO2GN4bzwC5BRA/ZvBrzTS0Asn/OMboo2ffRGqb3Xcys+9rqC
	 VllvqnCTXu0Ma6hDoljbModPUKnR6S2drJpioyjKUy+706/fSkDNoNbed8MWlhmLong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pPXkEr/8";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47142606A68F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 12:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47142606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPXkEr/8
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952968a0784so859014785a.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 04:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721105; x=1799325905; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LywDkFAvVuQ79/McqriTSp9BMI0h7UFzsBOxsQCssyI=;
        b=pPXkEr/8mhqEGmQNuAVQIdCh2onHeDRO1jd6q/u5CiZ0MH2q9bt1azKhG4r5kRiqpH
         GEGh49xQgqqMLLgkxO/QmuieqdAzAhyxikgMQZ+nctMAO5yHJdxmSB4kJVzpCiE2FoVx
         ZTJjrCUErrb/R70O4R2k/gY07TQxZePsSRP2jxlslHXkr3SKsoOT00ti4jpnzite/91j
         utD4iNpDC+1Per1Y0NGq35SRx4VBoynvyeb/8Jn0NgMuc83WqyjYShrYFeDHXdwrb0zj
         S+LcQAiprp7c26736ZolpgCHKp/MmLB5efxRVp3dSfmHlDWAlFQR+KdJ30LZaFDUcvVF
         ZJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721105; x=1799325905;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LywDkFAvVuQ79/McqriTSp9BMI0h7UFzsBOxsQCssyI=;
        b=LYZqXNGUik3s/mkoNh80opbwDFbQdK3dXuVrpXWWg52fs59uHpF6BATgGA/142c6Wv
         S4opLcwB77bhcO/6uDY5WRwSPVjYP67EdL3m9G6BWSdWMWsunrV9EQCjM9B1Q7L/+McD
         mdQ+DMt0oGMhsJ0mMQ3qUYtUptaAzsvm+Hxi44upGTf+7/61kE7ZZngBzCr63Oaj1UA7
         OtKaaZIncaFd8Fdmm7EOtBtaoTvidWBHz6Q7t2ns805qstdmD71M5V62z4WRrj1kgWUW
         3zufn35gjJUoKKerhZXoeOVSdaBr94eFt95/9FmYzAt1iWR0mYRDDoTzimNaI7JS2vLg
         8q9w==
X-Gm-Message-State: AB4q+uGM1QUINmjQiYlZHeHSGZtVo3E6jBFTC7IH9efizVpzyebAChof
	Hb10f3vNmXJyDuvvcsmIEZFI7/1d3cwmOg+Ki7F7j6S47uDKvKpfeLYEJnMwxA==
X-Gm-Gg: AZFdTZelmrbOVc1n38dvPWHMi67Cev2oPy4cNOAqf71GGfsOEUHbxar172QwYOTJh6V
	RheQLQ95GrPcsqwSh4FjY8MqJVa7NdQ1jO0JHKPgqWgjvQRZB7xdI7f1MRO99xskCQ3D68ULa8s
	myCNep+RXYHASSzksP3Lo7Lx0RJlAEvybRXxGbx4/9Tv9irycu2+HBQm/xSi1hmlNPskDzdMIck
	kzb4Z8wJrCUqTnI+DOiLNAl/4dpwSqww5ZMF6gpTUj9eHQHz3PdPwvTyYtfic3psdMCyLKIL5/v
	nHzxD3UulJR6NGK6IlYEazHg1cDECQs7rb1tX3Fs2kKXFRtfAIXBBJSxWUiviWzoxH7lniNiyv2
	pAkOKqnHmmK+gLgNAd55lSqcpy+ewQB/a4ubczvZEFP4f0t8igKSaasWX3qJK+BrN2mo5tOIzF/
	CoBQ0efnbNHBUuXGxX4WhiIJjMN7faVNDRNp8wmIrBUA66zAc5ZNyrDCx7eNpdqf/ym2QtQgp0J
	bG77Q25u7+vbNaUZP4swp1aln7ei9p7ZDFQTjVy4GT6Oji9hvbiFoWoJ7eJl2kbLBdIBCPe/ZX0
	zWVAy29d+/7/Kbb76ZPS0zUpgBHnsbw5XhZauK7gxCfZQnXcwPnjvAk=
X-Received: by 2002:a05:620a:4109:b0:93e:f9ba:6902 with SMTP id af79cd13be357-95628aaaea3mr5116101385a.9.1798721105122;
        Thu, 31 Dec 2026 04:45:05 -0800 (PST)
Received: from [127.0.0.1] ([68.220.171.239])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm268967136d6.4.2026.12.31.04.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:45:04 -0800 (PST)
Message-Id: <pull.2405.git.1798721104158.gitgitgadget@gmail.com>
From: "Sreedev p via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 31 Dec 2026 12:45:04 +0000
Subject: [PATCH] t7412: use t/test-lib-functions.sh helpers for path checks
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Sreedev p <sreedevvly@gmail.com>,
    Sreedev P <sreedevvly@gmail.com>

From: Sreedev P <sreedevvly@gmail.com>

`t/t7412-submodule-absorbgitdirs.sh` uses raw `test -f`, `test -d`
and `! test -e` to verify submodule paths. These raw commands exit
without printing any error messages when they fail.

Replace them with `test_path_is_file`, `test_path_is_dir` and
`test_path_is_missing` so that failure produces clear error messages.

Signed-off-by: Sreedev P <sreedevvly@gmail.com>
---
    [GSoC] t7412: use t/test-lib-functions.sh helpers for path checks
    
    This is my GSoC microproject

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2405%2FSreedev-p%2Fgsoc-t7412-modernise-paths-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2405/Sreedev-p/gsoc-t7412-modernise-paths-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2405

 t/t7412-submodule-absorbgitdirs.sh | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/t/t7412-submodule-absorbgitdirs.sh b/t/t7412-submodule-absorbgitdirs.sh
index 0490499573..bd1c684480 100755
--- a/t/t7412-submodule-absorbgitdirs.sh
+++ b/t/t7412-submodule-absorbgitdirs.sh
@@ -34,8 +34,8 @@ test_expect_success 'absorb the git dir' '
 	git submodule absorbgitdirs 2>actual &&
 	test_cmp expect actual &&
 	git fsck &&
-	test -f sub1/.git &&
-	test -d .git/modules/sub1 &&
+	test_path_is_file sub1/.git &&
+	test_path_is_dir .git/modules/sub1 &&
 	git status >actual.1 &&
 	git -C sub1 rev-parse HEAD >actual.2 &&
 	test_cmp expect.1 actual.1 &&
@@ -47,9 +47,9 @@ test_expect_success 'absorbing does not fail for deinitialized submodules' '
 	git submodule deinit --all &&
 	git submodule absorbgitdirs 2>err &&
 	test_must_be_empty err &&
-	test -d .git/modules/sub1 &&
-	test -d sub1 &&
-	! test -e sub1/.git
+	test_path_is_dir .git/modules/sub1 &&
+	test_path_is_dir sub1 &&
+	test_path_is_missing sub1/.git
 '
 
 test_expect_success 'setup nested submodule' '
@@ -72,8 +72,8 @@ test_expect_success 'absorb the git dir in a nested submodule' '
 	EOF
 	git submodule absorbgitdirs 2>actual &&
 	test_cmp expect actual &&
-	test -f sub1/nested/.git &&
-	test -d .git/modules/sub1/modules/nested &&
+	test_path_is_file sub1/nested/.git &&
+	test_path_is_dir .git/modules/sub1/modules/nested &&
 	git status >actual.1 &&
 	git -C sub1/nested rev-parse HEAD >actual.2 &&
 	test_cmp expect.1 actual.1 &&
@@ -109,9 +109,9 @@ test_expect_success 'absorb the git dir in a nested submodule' '
 	EOF
 	git submodule absorbgitdirs 2>actual &&
 	test_cmp expect actual &&
-	test -f sub1/.git &&
-	test -f sub1/nested/.git &&
-	test -d .git/modules/sub1/modules/nested &&
+	test_path_is_file sub1/.git &&
+	test_path_is_file sub1/nested/.git &&
+	test_path_is_dir .git/modules/sub1/modules/nested &&
 	git status >actual.1 &&
 	git -C sub1/nested rev-parse HEAD >actual.2 &&
 	test_cmp expect.1 actual.1 &&
@@ -155,7 +155,7 @@ test_expect_success 'absorbing the git dir fails for incomplete submodules' '
 	test_must_fail git submodule absorbgitdirs 2>actual &&
 	test_cmp expect actual &&
 	git -C sub2 fsck &&
-	test -d sub2/.git &&
+	test_path_is_dir sub2/.git &&
 	git status >actual &&
 	git -C sub2 rev-parse HEAD >actual.2 &&
 	test_cmp expect.1 actual.1 &&

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
gitgitgadget
