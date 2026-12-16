Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425790;
	b=AoDj7sMoLBNMKLtxU2Jh/cLw1Hwj20LgnUHFCgjudBMqAW8AxhVFqW3tMRjlFLpoovrd
	 Aa2/VAtQsj4ZmyOPRhZdWqhzBcDWMT2YyFC43GzUtylVcgpi8wdo4i0ERDNAoh8BgRZOh
	 lTCgW/wpGD4B6e7WXDDmO4VtkVVczHEc5PAfRp2bfSMdP+2RnZESrsvwSkLYRA3hHvXHp
	 N5xQ2qh3P9lS4aNL/SGLwDOe3gT01aQVcRfuWNvn4QVrB0yxs15mP1adzZudyGPAjBubc
	 GYGT3g7LBaRqrm5TKywyXHTaC6qUV6kEcXsGjzCOlGqL2utQTheKbcB3PsrkJVeUhtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Y5j5b1Eabq47lRBHMF5kj2gUSWfZYWHZ3ofo0VME5nQ=;
	b=DVXyTVXRJy+Q5dkXQAmaT3ob3N5LyQwoD5937Ls1lHiTxXwdifGb+nx6zgfxeElIj1uQ
	 k7zU6iqFYNrwpTVcGRZeFNj1FP2ptJXADT6dN/VMt7TDdKlgVGkOlu9LUaMKGbItZ66MW
	 GWrG7Mr1bXlfjK3muM35s9b7m2NIXy/u5Npor18d5nq7ZRuHlhQtoPDXjdCRHdcdzpg3G
	 MnWJ/+fq+nxHBARIkbyWutriF09NFIQKuM+Cx+0awpJGd7XzdCPD2b7Wv1jlHDeeZWqxK
	 /L3z61iyGzM+u6tuqzXk9PqqX8dJNZzg8zsiD5SKLT4tf2Wgnw1CCgNLVgkXOdj29rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPwK79fz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF7F606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 12:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPwK79fz
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-483c607ccb4so1057535fac.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 04:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425789; cv=none;
        d=google.com; s=arc-20260327;
        b=YlGJPbicqEUrP/uSn0w7/nPl14+s+eXCFZNuXMSI111zmq9i/oBJpTxRubtdaise4Z
         eDbC3hzV4ePn0iyST/CMPB5GR3YjHSR9y0d7guuHvvCAZvh1oLt/AmVqwwnaTHYaCeqa
         ZqlJfy63N8uQr+ERwtXEgFnJmIp6N0fS9V5xiMjUVWxIp/s5ohj+DLadarpYxC+r2EiN
         X7yejP7pfgtAgTOM6fxTRiaXz6F6gzHutozdNk1CMVPzU+peQyxu3GS4+qsUty7lMYsl
         J8PI8444oGLRe7zTCkrCUXn//eFE5Ctp6FltwQfLtkNn7XzIQaG/f7Rnqe0bym1T5ViM
         t63w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y5j5b1Eabq47lRBHMF5kj2gUSWfZYWHZ3ofo0VME5nQ=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=dz/K6iklMJ6sl72HHUbDxarqgNZh3rxvZqXiYXonOoHir3bBqvGN9aq96VL5CpF4cA
         bX2U7GWB63e7eVbAOZCLbouIdv6qWaoYnFE4TiWC+OUJO6oGVMQPfObJ4m2zhsDuXtxI
         ldJvKv/gO8Jqvkn8tXfbFw81WzfR+PK2wfNjBkZcfQuhdYdutsv9xezf7M08Q+VZrR+T
         0A5AT9zIDNafWJUxJBVrcVn0+EqshhM+3oo9/VD629Ge28YOIPLH1tjlzvNifDsz+MtY
         aIno+ZRA4pxIOri+78GpUUm35LLdvGuT8ABQ7JtQEq+XQKRYxrrSop3Eb6SbGc+qgs8+
         tM3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425789; x=1798030589; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y5j5b1Eabq47lRBHMF5kj2gUSWfZYWHZ3ofo0VME5nQ=;
        b=nPwK79fzS2SrVwUUOEIRFfuxwphOdHlrR79PJ+GW4YqTdO9bnOUCMt+jTIfrZnlZPY
         SNeotz+5Ec0oRz0f9RknpsF77MMItOcKOeIuacWs7KJ2r74vtE5bEHoRgi1hiYq05J/j
         3oQ3fR84K+MTq5HrgRxm3CW38arccmeqowADBuODJVODs6HRrGU56A2lYjHXEslJFqdQ
         5Ul9MG/WG6oCQoR2mw4H17/fUAdijoYYE2DAlSzqUYN/zQ+YlCsSZ8RX53n8FtP08HGY
         R3z+9xkkadspbkWmPTz8ZucpA3wLEaANTsweKu7RLmsas/dqmj3fN+4PBDU+MxaQU4d7
         QYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425789; x=1798030589;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5j5b1Eabq47lRBHMF5kj2gUSWfZYWHZ3ofo0VME5nQ=;
        b=FBI9WCgVKiq3dmkcnZ8DZ8tlHZIyb00HjnKR9TA12ZEHjAxE+dcCt/GZBYZ5LByv9E
         /66xG9DfkxJqNhoKSlGwsDAYlMQIL5FiFhjzm7aYN9Tf7rKzFiF7Xukha3a4Q5zalei3
         WVSniDO2onUpxriIuCDwy8X/o/O2s88BCmO3Y/Jpir36+548v04VK7rfc83oGxsjVF/V
         zAhqeCnMV+KwSf14UWdvyV/QbCyYL1rhUt966ddJcwA87K5eLVHgjzbLDI0tsRGb482j
         U2DcEj+Bp8qpxM3FOwiE+jKcSTp6oLvnBwdii6f0ciSM2CkRShsbvlLnj+yd9hL0cUNe
         MJzQ==
X-Gm-Message-State: AB4q+uEDZCJX/qRWH8KTFeLZNx3Di5Opd77MFu7E+v/oX1hINgnaHZMg
	TkkORak630OKTE/20c3C+jA7RJeYUe8X6mdxbejK+cWzkuvQS2a01+Swq4d3dt9EGSdv2lWsXud
	wIu03pGFybAKgrzSadMLcIfhS5G6Yvwc3dg==
X-Gm-Gg: AZFdTZc6LuXa5esq2ykAkQLLiVeexTUvv55rgRNCt4AeOuaKd8m3mnt3WzKQZoU6F7u
	gw/ztgjHCKe0Wuq7+wIo4UmYdb0GYN3EiH+RDsOSd1PlOdA2JNuinRPOw7DQ2Rfa1/LH9sp1Qx/
	0fJJvIbBGsjEVNUBSG/LgpWb+535mI10iK3gC6huoRYKGpK1ZnZFuFhxnWO1G09QsZwfibcOFnx
	bSxB9pe2pUWgLNAds25KWbXak/WqeRR+NrREiRBrLRikkhvCKXCtJdAKs/gfl3rL0Zw9EEng9OR
	EVIEWMWJ0UVglNz3LyLw3uduhIld3KZPCvyyE6hTFcjB4KA2mAxc8dVcyX4kERF2cnzNG9xILS6
	ZNjmElUZ1jKq85MJ8nbgqzQKvmB/tyqsX26RxmOYblCdD3Oil0CIS70klTFmxZInqIFMMlI5ZPR
	k1DAQaymAycKM5t7jfT1dbic2loVSoCbtnbuk=
X-Received: by 2002:a05:6870:c26a:b0:4bd:f503:b009 with SMTP id
 586e51a60fabf-509243cf7d2mr2139438fac.46.1797425788707; Wed, 16 Dec 2026
 04:56:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 04:56:27 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 04:56:27 -0800
X-Gm-Features: Aa3M54rYV3uE5_85nNxg1yJdcWjfYHZsh4JJ6VoG6i_CqlhYY3CXn1tLRGl4KLQ
Message-ID: <CAFsHQ-bb3Z9rGXTRK6-BhZEd22UmurGnfcX3jdbdzP=a=D0i0Q@mail.gmail.com>
Subject: [PATCH 1/2] ls-files: limit the 'git add' hint to index lookups
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A clean tracked file fails to match with "ls-files --modified
--error-unmatch". Suggesting "git add" in that case is misleading.
With --others, adding a file even takes it out of the set of paths
we are looking for.

Give the hint when listing cached or staged entries, unless the
listing is limited to unmerged or ignored entries or already includes
untracked paths. Keep reporting each unmatched argument as before.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 builtin/ls-files.c                  | 5 ++++-
 t/t3005-ls-files-relative.sh        | 1 -
 t/t3010-ls-files-killed-modified.sh | 4 +++-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index b044520f9e..ec3435f0c2 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -781,5 +781,8 @@ int cmd_ls_files(int argc,

 	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		fprintf(stderr, "Did you forget to 'git add'?\n");
+		/* Adding a file can help only when looking for tracked paths. */
+		if ((show_cached || show_stage) && !show_unmerged &&
+		    !show_others && !(dir.flags & DIR_SHOW_IGNORED))
+			fprintf(stderr, "Did you forget to 'git add'?\n");
 		ret = 1;
 	}
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index db13aabf62..324504ac86 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -52,5 +52,4 @@ test_expect_success 'ls-files -o' '
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to
git\n" ../x* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out
2>actual.err &&
diff --git a/t/t3010-ls-files-killed-modified.sh
b/t/t3010-ls-files-killed-modified.sh
index 6e38e10219..51a4a576ac 100755
--- a/t/t3010-ls-files-killed-modified.sh
+++ b/t/t3010-ls-files-killed-modified.sh
@@ -140,5 +140,7 @@ test_expect_success 'worktree modes honor wildcard
pathspecs' '
 	test_cmp .expected .output &&

-	test_must_fail git ls-files --modified --error-unmatch -- path10
+	test_expect_code 1 git ls-files --modified --error-unmatch -- path10 2>err &&
+	test_grep "pathspec .*path10" err &&
+	test_grep ! "git add" err
 '


base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.53.0
