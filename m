Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850043;
	b=qDs8tNTAezuBeIscqykcNbakGNa69vfn/AFA2LoNw0I3cLo7USRAhbFkFd45bB1QZUut
	 q0vklbKilUUpyfsRv0DKxun+KlRnrbvpdVUKOEfNygppes9dG+fAn+aBtLV0OV3LQV2I1
	 mMrbnMkwkjXlln45QPsmDX+3mzL1dRowLwNqoKmBpA98aYbPX08OuOcsoQDhPqwkAlBm8
	 l9FELy6/TO5qgmFqu0sEm+slLzvoMj5K1n9nZHxgO5GaTMa3Koj2I5YqM/dkQfpxP0BO+
	 4u0SDgTNQNdyVNfvO+vcEz+P9BiCCV8MVMD8EjJiEI6uo15du1xEuA8ycIATstmFD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2NtCI+mfXwvbEJzaNLGexfedbzlMEHRZwLU7ZUJVP1U=;
	b=EsE8yvSxPbECadTe+aQBZhfIPh/Fl+UE3VD/aiA/DBhO3k8GxaCei2rqtKTanOfVStIg
	 xldc+VXFY/pUxf5vOCK0Cw+udCKuot0TByZlTvWDOOpLsPb6tpH0+5/naw13r3epUIsZ+
	 PJ9AtnC3XIOwxxh5vlXjqKycl948lYcjL6PZ4CdpPSldahP05hSNvgYBzJf08jWuDWGDb
	 pdi5v9j0hSpYwv+qKch2f8qIr8tBFifxkazKgAV8SaZRkMSRnL1QgiS0v6ZwDI9FDakdh
	 5BVbKjfN4VtDstQ7GTzVgx2fdgag3lslSJ90qSMWypDbc5fdFGjBAAJLk8lXLMEiD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHtMF2uS;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF80606A337
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF80606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHtMF2uS
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1919232b3a.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850043; x=1798454843; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NtCI+mfXwvbEJzaNLGexfedbzlMEHRZwLU7ZUJVP1U=;
        b=nHtMF2uSRtfqV7qnpmv9lS01oXZBlgGazHHuwCja8rfx8EIi08b9tUxrifSisBB4tP
         yns4iGHqsdzOjwXaQEpYDoNCExSjtg4E7hRlPE8ZQt4bx38RMyY8JAaRWtS2Zn0Xmoh3
         0OE84SdlmX8dWcA7qAK8t3Qns/NlaOJzwX++IuCYu6Giwh+lwmeqsoJiIYiNhQwi2mJV
         qojmHzYb+Z9iDzFCTGLFXGmZLnAHrBhCn+2MAvl2MTtMGCj4nuqXkjHz5AFEQnEdH80B
         U4vC2t83Q3AX2CTrr5b86out+vo6G9a/mQ6rErrqVuSP4+4u9hTgnpiopvBdxO4EQrEI
         2WwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850043; x=1798454843;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NtCI+mfXwvbEJzaNLGexfedbzlMEHRZwLU7ZUJVP1U=;
        b=dQge9DgzhW6djuteDRQjtDWgkG0lHM4QL5oJFu45mIUjXPJ84B1sjBk5axrpaUgUo8
         Oh5EUxDk2/3LMricr0+0AXNXZQoJGLlo7yGTU+Ns3jVsTPhxl0jhLvzrs14WzMwlUh1e
         5DA5mqMMCfZyLpVppb3i7jcO+8OiKoSSsuWv7QWhI6iou5T8aRNRXFATeQ5uxw4VNFc3
         g71d9mtYgqC3BD3KB+iRDtpbm1ezp1zW75671tKbgEqdjAC7u8YPJPXW/uMQ3G9uAoU6
         gZLx35m4c8KRBnbCyPGz9jks0zhDcqmmiJXphrIXoXXUOJbWe2SUZwKEqWDSPguvqZBy
         BaKA==
X-Gm-Message-State: AB4q+uEi5ynxth13ZxCADZ4+l8ew4O9vtls72AviM4Pn80Y+j99rO6tX
	MxeYwwj47zPVwi6INJMqMDmpyeM3LCFrKRQRidVbHwailx8X2drNveHSCTzDSw==
X-Gm-Gg: AZFdTZeMyEYuCN0guLEsxbR1UnqV6gdMv6aQZJNfUhoHZwfOlsgA62eTQ7GuefNtvrB
	ZozRamkHFZCZ7XrIkAbUf6AYA690Df9VoF359k4OpMxatTlNo4ovRnXTprKDjjSte6zTXVnzh/s
	waurpKOLmuqiJMkzBl1BfTt02agrmvRjiGoc3KJ/h5F9CFY/0ddnVhXONeIwRgPB2gpZZRQZnvm
	RjqTKMFVSVVgA7CLp+faqm6arfJU+cd30rEuV9uIKGjjKMtLD7Jx1UT187o1VrbxYAADLj5ybLJ
	Vrh/XSC9o8hPgfzU2CpZcraTqesGs9RJkk3yhf1hOr+z5eQnjmW+G7W9hmpw2aufIudYOXCxYOT
	kF00OxTSGCVJxjVigDZENIuO8770znoBSD2/R2MAL0HatE/rpLRUL85B56vXq+H4m6mCD32QlJg
	SuhYmn4Fgqi3TFkr4S3LYH4Yv/Rt8oT6gZlVjcYFDMGVRRrbWW4ASUlP7kqR+Wa3H8uO9erIBQK
	NqXM4VieRDRC9vDvMxtEcFFwt+SypZd0tac42EXCHS80GApkgMcF9XobF3n89dp80rxA5SIzMOc
	eWsQLO/Am+lsATLZ3fUfT582jQGCYcCgpC+aDoSVBf5agA+UB7A/LxrwH1FW
X-Received: by 2002:a05:6a00:4389:b0:8e1:3ccf:bc48 with SMTP id d2e1a72fcca58-8f246258f5dmr4510743b3a.55.1797850042466;
        Mon, 21 Dec 2026 02:47:22 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm5279197b3a.8.2026.12.21.02.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:47:22 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Mon, 21 Dec 2026 16:17:05 +0530
Subject: [PATCH v2 3/3] test-lib: use test_declared_prereq to spot
 EXPENSIVE tests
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
Message-Id: <20261221-ks-expensive-lock-setup-test-v2-3-1884aa0b429e@gmail.com>
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jeff King <peff@peff.net>
X-Mailer: b4 0.16.0

test_run_ checks whether a test declares the EXPENSIVE prerequisite
with an open-coded "case" on $test_prereq.  test_declared_prereq
already does exactly that check; use it instead.

No change in behaviour.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
---
 t/test-lib.sh | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/t/test-lib.sh b/t/test-lib.sh
index 96b0498272..337d59e720 100644
--- a/t/test-lib.sh
+++ b/t/test-lib.sh
@@ -1195,11 +1195,10 @@ test_run_ () {
 		fi
 	fi
 
-	case ",$test_prereq," in
-	*,EXPENSIVE,*)
+	if test_declared_prereq EXPENSIVE
+	then
 		acquire_expensive_lock_
-		;;
-	esac
+	fi
 
 	setup_malloc_check
 	test_eval_ "$1"

-- 
2.98.0.rc2.309.g53c45e8dc2

