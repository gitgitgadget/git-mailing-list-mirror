Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244419;
	b=t+1Fo7lgX50OO4HEETEkFlq62den4S8O7rg4sW/QKFd5zyamAUOz5Q9sG59Cd92qYRA5
	 txm99veZm28J3v3Nlh6t4UJxG0RxLaIrRPJUAKE6QQP2ZakAQiaK+W3G8/CYEx5Iy4QUL
	 sqcEW9ONqmFguF/P7qf7RlQL94EdCf3hrrCFkcCgMNoLFc1LMheSmlnC85yZPZgYIK8hs
	 Zv7utbKAOtnBd24m6QCZLoQSb+vvv3MvxKxJ2PpPT4oDCZbFf3L4hDHLZtJ5hk1WewrzT
	 tSTJ3KnipG7bx9RlofUimd0C5yDg1JebLfyebWUcUK/84mPGFb5eZtegELk7+1JDdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=zrPIWpEbfrm32WRaPpMKPVE7+jefNpuAnl4oyImtE7M=;
	b=4Uq5gD/nBKY68OGf3X7lEdrHuE99dXdJTTaDw/7LkpEowFIJaWZlVFhATvd4GqiLYyIJ
	 YkBDQLtC+piTaP2ofCFEVBlPpgzr84jJwMPHXDb4A5tmz090Vt1zJ4mJFD6+Bexi8xwqV
	 65vJUdygeuPoJq//5eDUjVg1TpyQwMT4I6lcpN81PBf+k+/YMK+BpP+bBV+3we/2ejAl8
	 iUe3GtxvMMJp2KJWgcNE6obw3ktyxIjEFhIepxLA5d4FVvuTQnamlKBN5Xru97qiN03h7
	 FcKdOvEcZiF+Jk+FunMOZNW5gI3l4Tb/oBMUtH7S3kgQnPsGPj6J0f9HN8dYXLCVpWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWDOzosx;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2C5606A680
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2C5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWDOzosx
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso3552206eec.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244418; x=1797849218; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zrPIWpEbfrm32WRaPpMKPVE7+jefNpuAnl4oyImtE7M=;
        b=qWDOzosxe9uIi5YHsmdLABTqj8h42o+wBxHZTVWRU7Suv6PxFpHL2TAWlY1Voej1uI
         M1pgYh8Yc82iCg93KdXOH5NCB4Rr2wZDVpJCMlIHzxnom00vb3FiWCkmIYw8w/ENlCNK
         WrbOPX2crEVmMoRK5SkZc44uzaPAZSYn2spCb+9J5McDaWS2Mv4vzIY6J5eux9wHnBTk
         HhqWeD+3R1JwMgKFzZ8HarHLF05fFsZeSkBYg2OLJo2Di9IzP1xNUw6McBBcLDClu+XR
         vdxqkL+8dK9dTu9fTy8bDs6jtyv6GrlajU3Zjc7GcdMo33x1jFzLvmh3zhZ0E2TXdCO2
         PC5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244418; x=1797849218;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrPIWpEbfrm32WRaPpMKPVE7+jefNpuAnl4oyImtE7M=;
        b=0GjUVMgo3AmYHxpdVOAzYnvFtSRLPGiQ/fp3/gGsT3i1qWqzzdEUrrFj+WOu4gWEJB
         2OqdOrlR6Jy39jlCCWKKQRpOpuRipbakyYYOcsj0/6pj6GomqCfKSgDyA3bzhzGirjGw
         yaAOGYt9JNW32XilD0AP3tw+fVcGIMW5x7Bu6bZUIdKGjF8aVahqSaPf+6YcVHlZf6QB
         HHmsWnvYBeRPMMA0DYJJWdkNXM/dgpYn1i2+U0FKHyGdUGB6aLV6zu6J7fRLlZ8biRJz
         tq3sQL4a+gPEBlWx7ivg9gYs5C6TJUtQfikZdOAuJG7XSIqmWwk0WhzHGuqzW42DVt/0
         z74A==
X-Gm-Message-State: AB4q+uHUPFPrnrgLJnMpWYxlNPpGRjTH8k8Eb1XLpKkjJ6P22k+va+ye
	wIdKneCBoR/o32YqSh+Tvh45MfehK7qM47lAkIXUXF8IqQAEXG5tt2s7qlS7ow==
X-Gm-Gg: AZFdTZcwdv/apKGzHf4WNlk9IS2ZQdZMd+VkjjS47bhp37CQ4DFq7Uh3LwWk2TGhI31
	2GUGJ+rHBAPVgQeKGuWhoyngIR2nnMPMiRRNdi9GTiIWbrkzNKehJbZrlO4iigFcRTNjpsfqIpW
	YCTqw5cQF+zoApel7uPgPKGpAZ/0p1iZhOB2ok2qH2SO2XAZupPp0f0XzHitBByjxHPn9Ygl4vi
	V/w72pnAPFK3jMv2OKj6S7MwYmkNAXnw8lVBuJGCHAXGd+fC8UKmXjSA7fv5dOVuWC4PrCcILSM
	wnB6ZPUHnecOj/pnMZbeWKYtB/G7Etquh3SPbnsYdzXO75SogJdUEnKv1++XIqZnf2MFggQUqdi
	EVwhoQNIWf0VnxTmjLUMh8SX7/kE0fIsYp/aJQz1iCqtgwEYA580xDerlHeybyYiGLVoic0hFXf
	aEJKH07QePJVIrJqQoCEq9lgSdliJYXbgIQWdMNPdO6Nhbf23kXNNC1ZuQIIQJBUocgjwyEQ1fH
	jICJj207HwMivRUV1mQ4gkWj4YjGhzh/CZnzLo4dpazW5UlV/FDIWByqkmxMNFzCy0/+oYN1qfh
	ji5+xSqlLNZzDFPmkECsXoI9s6rabcUR
X-Received: by 2002:a05:7300:8184:b0:386:240c:19d6 with SMTP id 5a478bee46e88-389fc921435mr7136373eec.6.1797244418027;
        Mon, 14 Dec 2026 02:33:38 -0800 (PST)
Received: from [127.0.0.1] ([52.157.33.41])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm37559888eec.15.2026.12.14.02.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:33:37 -0800 (PST)
Message-Id: <b7a22e3ac0bd6de2eff7934b330761e007bdb46f.1797244413.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:33:32 +0000
Subject: [PATCH 3/3] gitdatamodel: clarify Linux NAME_MAX limit phrasing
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

POSIX defines NAME_MAX (with a smaller minimum in _POSIX_NAME_MAX),
while 255 bytes is Linux's limit. Clarify the wording accordingly.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/gitdatamodel.adoc | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/gitdatamodel.adoc b/Documentation/gitdatamodel.adoc
index 713a284d98..1a60f0e69b 100644
--- a/Documentation/gitdatamodel.adoc
+++ b/Documentation/gitdatamodel.adoc
@@ -89,8 +89,9 @@ tree::
    no fixed limit on the filename length, but such names are not portable
    across all systems: the `largePathname` check of linkgit:git-fsck[1]
    warns about names longer than 4096 bytes by default, and operating
-   systems impose lower limits (POSIX `NAME_MAX` is 255 bytes on Linux,
-   and Windows limits full paths to 260 characters by default).
+   systems impose lower limits (Linux limits a filename to 255 bytes
+   via `NAME_MAX`, and Windows limits full paths to 260 characters by
+   default).
 2. The *file type*, which must be one of these five types:
   - *regular file*
   - *executable file*
-- 
gitgitgadget
