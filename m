Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740138;
	b=rA2IEdxKnfQ9caZhygCfgGiEJimNvy7MPPDkT2pPpmkvOoPS95eTLE13O2MNre0E15g1
	 ySuS8o9U/kVFM36ijdPi1/XnOokO5pPilM6Emf9DYQRixBaXqjWFFcolzKx+l9i54Go0e
	 gmU0LVk/gZEAKofv7md5pmhSYO8b9jNScZj9hcuTjG0o2fqECXI6GVHBDYnckJbH+ySp6
	 y8RYk5nLDiaLi/vNx9NZkVnw2T0hsnPxhRfEzYYBrakkVigCrX2oLB1osjnuVpuxOKy58
	 n1MTh3a9tHSGvoRBba7m+wkIxq0EoRkMm+sYWatzhcUYAp4sIMgzWJuLMlw0H45aoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=VZUfz+iwH/kfA4eegYlk6OiwDcTJCkCNpSZWXnRM1+U=;
	b=1e5D/RtDHfRLxr8xydnlXRrrtuYNdd2LBkkSNeD+0tEuas5Bp+lQSpH1FQ5/EZeIOPDe
	 AfQ4kwV3hZxhF3EH8WPl1/dxn2aOBuYnafaBRVJEbXsQyKU4RswAEhtNh0xBaCeO6E72+
	 KK20v69ysR2o+vxEU+/p+fYJMGo4JV4YU9icwC9xug9lErhbSophhYCVgHNISDhDlLdXz
	 w6Q4Q0MiPWJu/CwV4cRcQRertPwSE3hJR5WNZ1pUnf5tWF1tYgZrHxZDyf+a5jRx3Qhhb
	 RU7JxWMKrvnb26nxUyOfhmx1eVMQOw1cF95Lj/K9Mv0K+GOzrYAoxTk85YmAcaRV9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s71Ty2ZQ;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76BC606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s71Ty2ZQ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7d0db49c8so29643617b3.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740137; x=1798344937; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZUfz+iwH/kfA4eegYlk6OiwDcTJCkCNpSZWXnRM1+U=;
        b=s71Ty2ZQ2yr3nXJIku4oEDhJBz0O4Ul2ESkCbozcIPSUFsvw+svPXRFumHuiDX/O9b
         KTuTSJurp56IAy1W7aFz5+DrV9L3ikFiYZxUIOs034f6nOGkMULhAxdnmr+Yc6tymQz1
         lbHJL4glM29rwfPFW7ZbShuXVhJQ2Web12hBjEJa0SGn5PpkfIiYq1Ss+w9bqD9S1Hsc
         571bajRCW8DhPlYof7OtpQ+ZfyEUEhWhrkpGvhKq8WjlciCCXs5PLL/aW04WK2Jg4Isb
         UDeTmuPTghMcW6rBJoZWFP8Ura9HKD7FF+QDvqHwmVoN0XilKli52DhO5j8chc+/P21c
         7cEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740137; x=1798344937;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZUfz+iwH/kfA4eegYlk6OiwDcTJCkCNpSZWXnRM1+U=;
        b=vaPEj0bPnIM1hGy+8zNK3htocVP/SGWt4q5kz7h3F4WNJog7YueCOamjhV/7EoBkt4
         7pcN4nmr4AyFVh8UaVUmdkaNlQ6j41gdDyVvFxZPZHVzU7pqv8pE4tVm7XakVlvY2qRQ
         uww+3Hze2gUFvunvAmpGSEzJhGh6yhdSLKTIc8IWU5s0lq9AxldYpF/dYOI56nK8tt1D
         0Z3tKtTJxr2nPSfddBBhHvOOdjJ4j+pIp0DJWjb9eGIFSXhraT9q1NGenz3KKL0xbCiQ
         tnr7kVkjQdquTQDtjK9mew/e6K+t2k74/m8b0AWWKaO3o7RGKMtjFuzlZZMRGK2DHfoA
         y1RQ==
X-Gm-Message-State: AB4q+uEqq/JOK3wFqhH7MNpszi1oNrqiNeWltZ5gB3JTeut0AsPX4cGZ
	k+LZgluGfOunQ5fMvepBp/GJ3d+hCZsH5fimCcywiCjh63CHtUu6zoLGOpMKGly+
X-Gm-Gg: AZFdTZcdJD/DXeWl1RxIL317bbqu6gjFrFKNcxUDHDv9aXe1pbRzseSZv8q4o/tA5+7
	JTJgETLKmExBGr8HvPS5q1SwpEj4o2jQQr0zsgyws9oJtfT+pL/9ubUcDECxj7SOt616BQuI44a
	tkDAHWoKqQycr8PWm/yBadiLJPnOSxR3o9kvtDTGfE8T9m1dEEQpazLitOXAr/jzxU39Uw5SaKg
	JNYF+AQEpvC3UlTCjHm4E3rKTfBRh7wx0Tr8D6DIvRGu8mWJZePopu3GBNMiArN1ZKVSrtJucaT
	k7YTNKEgcbB74wIRASgfOlBzT+UJvQjFZJ+YYKPBAkXEKcOnM4pJG7J7c0lG7ZHszmkK7Mk5ffT
	9q3legGvMzuJdynFHQ2k5+DBUdQbqIaPB3unLVE5PkFr5CbpUlOR8HXwhunHeRBGSQsaQx9tXVK
	inRDlObvu66CdPS9bhiohjyiVtHXkhB04BHokUzMdh6dPR9KabsgJoDdcWkkx1J1TX+w75vK/ff
	ml7MmzjmIuWVT/wD5JOIRj7M65e6Pl55J3Lmlu+5GaWdZdyozuoqI8Mnayj6DjeOiML3lkU3P8V
	0H1JJ61ZEuorZHtal21LwPAxCbJgxmnWzSBfeZd3UdZ3cqNdcHfANYcGyOknxa8O8IZ/TAjlP3M
	=
X-Received: by 2002:a05:690c:388:b0:8b4:dc54:1d2d with SMTP id 00721157ae682-8b8e2f01bb1mr10157597b3.1.1797740136726;
        Sat, 19 Dec 2026 20:15:36 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm16508927b3.34.2026.12.19.20.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:35 -0800 (PST)
Message-Id: <270e147ca8c4ac6ed087f5735f30cd407a4c109f.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:24 +0000
Subject: [PATCH 2/7] RelNotes: fix tense in the 2.98 release notes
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

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index de57c04a0a..f60e4468de 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -270,7 +270,7 @@ UI, Workflows & Features
    single-argument disambiguation with '--', and making the short-option
    splitting rule imperative.
 
- * When 'git cherry-pick' picks multiple commits onto an unborn branch,
+ * When 'git cherry-pick' picked multiple commits onto an unborn branch,
    it left the saved HEAD OID uninitialized and wrote an empty
    abort-safety file.  Both '.git/sequencer/head' and
    '.git/sequencer/abort-safety' now record the null OID instead.
@@ -622,7 +622,7 @@ Performance, Internal Implementation, Development Support etc.
    backends.
 
  * CodingGuidelines has been updated to state that Perl 5.26.0 is
-   required these days, which is the case since late 2024.
+   required these days, which has been the case since late 2024.
 
  * The 'NO_PARSEOPT' macro has been removed from a few commands that have
    migrated to use the parse_options() API, so that they will be included
@@ -715,7 +715,7 @@ Performance, Internal Implementation, Development Support etc.
    object names.
 
  * The unique_tracking_name() function in checkout.c was the only
-   function that still assumed it works on 'the_repository'; the function
+   function that still assumed it worked on 'the_repository'; the function
    and its dependencies have been updated to take an instance of 'struct
    repository' to work on an arbitrary repository.
 
-- 
gitgitgadget

