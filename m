Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740145;
	b=dc8sv6Uu+LTFBXlNiNwwL1v0ADp16QShRGbbuiH/5004mH3RRlkyNvDvY8FFSg8BjDRN
	 BBhJ3ZpW1ngE6mIx1FYTJEo/EWibxEIc4Twjb3BvaBNnymTz0hfNqoOuSbDxRGBpYk2dK
	 av+DcHWH8LLvYM960Cv09mOy3dXAVL56z0e8Gpf/T/p+B4rh4nXvkkeE/ubNPzAiYotN8
	 bVgIT+YkB8imJJwSQ8Er5CZ1brb48LatzfgQGVcYn530TXM4DHt5R/nV4+gyvuZu/7nHu
	 6gUkJZeiPDykMno9jENkL8j12LygX9XXGbBQbuNEKk+sdJ9f0qaXZ/hhqFHvNviW1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=+oVjTuy7//mWjOQ6jQuoPtuDEFxAqViMfunlSR77uoM=;
	b=tovNk5DKy9gYeMgZ29BYV2hvdh8qQn0m5Hejnc5vGhZgNmR/NMio+CTxkO4Rr2KqErnc
	 CsQJ7QFlVVgeKZxiBaQG0YUO9ZTaorTSEiin9OdebaHiuqVRuTrk4CT0lArC14Nhv9Ckm
	 O7nhnzZeXVBSRYSfu+H0+PuTPZQO9cNNfHO3cZBRliS1O+pDVeSQ5teTBQkN4N4cwdHR/
	 hF7SVX30ssb8Z0DFcIK9FVhWNZPfySGKMxQ+FJni7JdpTObwORyyIi20akS+HJpaRmnEt
	 1yRSBAQtSJHApMEiX0/NhqpPCwI2GuqUzhQ39+3HlKP0eFHMTEDx2+snuuFfjRTItcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNz2Vwhq;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2606606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2606606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNz2Vwhq
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5c0d8a835so29779747b3.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740144; x=1798344944; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+oVjTuy7//mWjOQ6jQuoPtuDEFxAqViMfunlSR77uoM=;
        b=DNz2Vwhq1z+DsaWXW+lU35xtCa/d/266KFrTWg56gBD6s/h2kTL+NyyUzjP4qwhHv7
         o+NIWSKKOzr5Y4r/rsPWcorZQCfc4Mkp+gBmgMvM66ZpMfboLtcPz/1I8V59qwGvK4AW
         Ayq3+ShT5zkVIQQjFfT95CmG+TBowxoIiFKtXxRDYmezXBxEVH+oW8qDQqbwwlur0q7O
         9bzSPKYInUa92sG5r2bb9cz9YjPURT/mINVgNkLr8E1bkE9zimolx8xWCjfg7gBzzNgC
         106pi3R9iNKwUZ00mc4tt6tyb6X7HV5o3TwZYdSCUsSIN7FDp6BBD75yI/2hyBZM0u0i
         7yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740144; x=1798344944;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+oVjTuy7//mWjOQ6jQuoPtuDEFxAqViMfunlSR77uoM=;
        b=IRroyXQnLMbT75WLffS+Fr8I7RWS1F5RH5T08CaiM/QGv5mZTEARcmbxeiGvPU9UsE
         IKnaljjRNGRzvMvjxvv758yrK9lTOrnd+qwvrM0rtqY+6b9Z/n4H3vlzs8fUrQzVj8sd
         MVBed5f6JNnl7X6fUVZYoTuSghga0p+wRJJ+dRaugvPYhFKii/F2/VgxdUXCp4hpG7sx
         o8iA61enYcGv2fdnsW03Znu6E3LfsGrZjt0gVnHSBMkLy0lTswwoifzQnrMvDHqCj7zR
         sW5k3w9Jr8dbyaefwUTtK/KVdFnSNIStH01orYcquQNX0/uv3jeCuXpQONDk/qmoC8q7
         YMtA==
X-Gm-Message-State: AB4q+uEovc4d1PKS89EI2W7IIzKzZxMwwotGoiLQKb9iaXCRNYBLSQCJ
	ltD4Isbr26eHScI8ieBGXJ5ycDpZJKf8fmkef4Dr/SeObKyISGGgbqbkQE0UwMST
X-Gm-Gg: AZFdTZfKw8wk4wUCPa+NNv+jgujgTfxD2luX/uk2UQzt7cnHRikgH0JMxSKV1VUo5+N
	i/pCFVwTGbFXQOH7Jw20lFVC+VHpDe974hnvppppDcZ02uYGBZEk9NSkPvEN8CHn8J0v9CeKBK9
	YskIKs77Y0/R7iSdQI/GaUCKJmkl7y9oaerymJqhGAnhLu9CRVmuZaWvzouZG1kg0wHm1eXZ+xA
	k7esu4Z4vjan8Stm6MG7MRNW32guC4VJlJY5OFEq7mvybIbkLfK9QC+Vfz2kRB4YniNpsJ7XdZI
	SGHSMKLiCNSOo2iQiCKd4u6tpTZ+KOwEpoG4bGdCb0xv0zKhJqi8OByMyZo8M5AP0g/X9XMHy8B
	o6pCIAWeKsliX3zQqOa37rQJwdB/0NdfttGvmGYJJpditYSghJELjrRXfQdue0GnTT7ELrL2o77
	HBsr8whUJOANKKLh7r9VLmKac9bSX0Oey1JO1d/2GjbwnFI0OTyxrH6ZRLRvyAz26z8DxSvzASJ
	Fih0N2zfVwuurGBj4HiDDzB3suyGyBXqyuUvvzS+3ZCn3dppzG97rAVSOLiaCBjRR0/dFFJnYqM
	vp6GESXM/pH5q0Pp8atU8re+VPvAKuBlY/CS0VLrLmBgLB0vfdVTPA==
X-Received: by 2002:a05:690c:45c9:b0:8b7:cd4f:ada0 with SMTP id 00721157ae682-8b8e339e59cmr11116217b3.23.1797740143935;
        Sat, 19 Dec 2026 20:15:43 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm16489337b3.5.2026.12.19.20.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:42 -0800 (PST)
Message-Id: <4da40816d945a9f15961b165b27cc6ff57c609b7.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:27 +0000
Subject: [PATCH 5/7] RelNotes: fix number agreement in the 2.98 release notes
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

Three entries mix singular and plural forms.  Fix them.

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index ea83daffc4..1e58169750 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -225,7 +225,7 @@ UI, Workflows & Features
    handshake, helping to identify the object format of empty
    repositories.
 
- * A few API around a tree object have been upgraded to use size_t
+ * A few APIs around a tree object have been upgraded to use size_t
    instead of unsigned long to express its size.
 
  * The "files" object database transaction backend has been updated to
@@ -540,7 +540,7 @@ Performance, Internal Implementation, Development Support etc.
    subsequent incremental midx writes using the '--bitmap' option to fail
    when attempting to load the missing reverse index.
 
- * Use of "test -e" and "! test -e" in t5402 have been updated
+ * Use of "test -e" and "! test -e" in t5402 has been updated
    to use test_path_exists and test_path_is_missing.
 
  * The prune_packed_objects() API and its callbacks have been updated to
@@ -758,7 +758,7 @@ Fixes since v2.56
    (merge 32814b69d0 jc/cocci-free-updates later to maint).
 
  * The files backend has been updated to avoid unconditionally locking
-   the 'packed-refs' file when deleting a root ref (which are never
+   the 'packed-refs' file when deleting root refs (which are never
    packed).
    (merge d8e4585822 ak/refs-files-root-ref-lock later to maint).
 
-- 
gitgitgadget

