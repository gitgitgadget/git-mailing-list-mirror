Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740135;
	b=H0bra+ZCBZoaM/5/axGFtRp3e5mR+twAelPUUrxxZ3/iMkAgvBnrp0CPGGsGsAlguMbI
	 lGrjLbDiTP68xtoKzKuRezEs45baSMl55TP6pF5OWpAC3LBnt3nZBLuq6GZkGCYlVeCaD
	 53KuLw34SvzicP9alKvONwxOuzwgK49qmWzWsarxYK9aldIAkkVGW3FUGPTAMMkhzOrR8
	 VgAgHp4oA4KBi2sT0VjTvqzkK4rH0d9wXvSjlozTsVPjiOB6ZEl7OIG0xa+nUEIX75/Fj
	 OQZ+8S3s/vM7elFkqpAyFR9bPe2PK/3UYou6cq6RC1YWUIUf8xveprMbkw97ZiWqjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=4tGkXWis8g3YxmX5ppsU8pG5dBF6G59ddm834iz1GlM=;
	b=BuIzyzRc2wMEcESsYn6xxr9RepknJ7eXikvQrrrPZNBd9nH3/+6LBnsz1HXLpeJbkgLI
	 JlyzSeGPywcnNkyXdf+uVbpSo4KHqlNiji1BcHbm9rBNdU8zRWnBBWygAMKsXl4G4P939
	 RbcFSL8D1IUhvh4OgqiIb5ujGZtca/zzxqfB21IbsO/zAh/Z7MXOJDFcnbOmRDR5Bv+De
	 5ngCw3wPNqmDu/yQ/qD/XfxZ6YZvru4PuHYQj/5LbWdfX3X6bsUkj+WmSPjvKUeaDDZdi
	 KOwN/y0yn5wLr2xzse/8g7qW6JNl2ddsVk3mcHTjkChaJoV870gdRBF0sfL5gLTMqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfbDvhJI;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D83606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfbDvhJI
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b7d25a7276so29610757b3.3
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740134; x=1798344934; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4tGkXWis8g3YxmX5ppsU8pG5dBF6G59ddm834iz1GlM=;
        b=xfbDvhJIUwAvfDqPri2wuoc+zUF2wsuR7MmRXKaRi+Hh1aYeDD9a54zqgKAptZx83Q
         82h7JSmRJWiaH0H1mTjSwIxWknP9LAyAxFGsU4fd5m/xCU98HolsCDQW64s7EJui92I9
         oSalXoIiUdm41hZMWoCtCzDW1bSPxMTWtzW8zXH8x0CjA9BmKYG0i9HIiUpKYDgYLaF8
         rsW0kQOf+jLLu5lRLeepGK/6O4FSYvPS7vipEG+OSCgTJQgB8Pci3dKilhDFeMGgsYO5
         c2npX9C1llchDN/mXhyX4+0F3kboMaGGa/hSCW9lpUeKRoc64PfYZKV8rh90LdF1sCnc
         yUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740134; x=1798344934;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4tGkXWis8g3YxmX5ppsU8pG5dBF6G59ddm834iz1GlM=;
        b=L9MYzxMBu1xIIMIQGsL4N9s6KXFVJac18fFkVo9KdOgorBmU4BLZL7fTKCLLEFDs1h
         kA7s9bOJDXtajLkA4P16ENs+iIEdFEHgiGB3fsX19WBv4gBIOQ1uqGRTCKDWlZyG/uer
         J2kOX61SFu6U4NMnGn7s/BZ0xoVzsolnnhkwwRB0YtJUSfO+GvdAMuc4egX0KS7c1B4c
         BWZ8dgAvjGC8Icv++/I8bqMq3w2lGkfGw3y2AN9CaZ0SXoyVzcOkCEzX8CbVsvW3kuHJ
         1YHiLkI2o/Qe93NtpJsmYCuLR5tK7YMgPM2uf+wTQ6HXexgFAHMFrc5L/t6Nlpjs6Xmf
         QATg==
X-Gm-Message-State: AB4q+uE+BF7K49GFXDb2QZNPtPahuIt9IIJGn/Dq7oN40VlU8Y/BbBCn
	vCjyPiqa5StsuaCW6s7mEwkYTevsPwA29COyEckD+UWdF+6okhzYjAbcL+yWneHw
X-Gm-Gg: AZFdTZcNu/gMSUEtB0hS74cnlEstqhzHEmPFlXjfsSEPwBrLUuoHUbeSP6pXu0JzJ2m
	arKfCdEyQwa2Yh/G+yc13qrc0MoHDAc+ZUcHQE9V5TL35dXcDsm6yG2dvSzEU1JMOMvYOh9G9VG
	DOvnG7tK9YCgSbuHvfxKGvuC9VbTBxEUqpdqXMTijhICtKo3zH+ibmOgHNI0RWHmvZar603ylt6
	0gzOz1Ie4byBljS6kB9yxXvx3z0rXGZWCDtIqi8zEIBDoyHkjYu4G9uJxDZsgciMUAM02ZrIErf
	jSD9TsV7r+/BWGn4I6jvlvpH+mXgTYzN+uBaHjvL25TDy/fWwRAkRmD9jm7g/7Yo36a1f1aQ3nh
	eHPSzSJ/NLK/icPHjSthyFxvu67QOjW2yqB+MqsO3NFNY5pV2g6+dYBReXYg9T5MUad+im55ky4
	rMpsx2eHnorEiMIkofqY84/lA0EPqqFkv/237Y5vBW8Hpk6TctW1yobi6GFYljJg7/IBt+3uvw3
	5ePqIAAnFOgBzrHr//6DFOTGDDZ1pOvoO4/O/WY2JTdSrwKe9GeBrrjhhyLfn8zNbt50TwlKCIi
	9ns3fdCwJh9RZwJwMlZtceTBnEA8/rPHCSlu22WCypfj0Ao0E1L6GA==
X-Received: by 2002:a05:690c:998d:b0:8b3:6d4e:3f60 with SMTP id 00721157ae682-8b8e4e78b4bmr8791577b3.61.1797740134261;
        Sat, 19 Dec 2026 20:15:34 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm16591207b3.24.2026.12.19.20.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:33 -0800 (PST)
Message-Id: <72acca367ee113ac8cffe64c0566f7ec6527c399.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:23 +0000
Subject: [PATCH 1/7] RelNotes: remove duplicate entries from the 2.98 release
 notes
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
Cc: Elijah Newren <newren@gmail.com>,
    Elijah Newren <newren@gmail.com>

From: Elijah Newren <newren@gmail.com>

The Coccinelle and large-object pack-objects entries each appear in
two sections. Remove their earlier copies and retain the ones in the
fixes section, which carry the maintenance merge annotations.

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index e41bab9980..de57c04a0a 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -331,10 +331,6 @@ Performance, Internal Implementation, Development Support etc.
    creation time during clone, which drops the unused ad-hoc alternate
    writing API, simplifying the object database backend interface.
 
- * Updates to Coccinelle semantic patches to correctly handle the
-   'FREE_AND_NULL()' macro and avoid generating broken transformations
-   for negated pointer checks.
-
  * The 'Makefile' has been taught to precompile 'git-compat-util.h' to
    speed up overall compilation, while excluding sources that do not
    include the compatibility header.
@@ -596,11 +592,6 @@ Performance, Internal Implementation, Development Support etc.
    explicitly discourage adding new members to it, pending a wider
    cleanup of repository configuration and settings.
 
- * The code in 'git pack-objects' used to truncate object sizes on
-   platforms where 'long' is 32-bit but 'size_t' is larger (like 64-bit
-   Windows) when handling large objects exceeding 4GiB, which has been
-   corrected by using 'size_t' and 'off_t' appropriately.
-
  * The index loading and refreshing logic in 'git stash create' and 'git
    stash push' has been optimized by eliminating redundant change
    detection checks and preload_index() calls, saving several lstat()
-- 
gitgitgadget

