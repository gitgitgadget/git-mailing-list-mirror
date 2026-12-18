Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606367;
	b=JWewrrrJXgEfAV/UYdhpFajBtBw6pADOW+BaIkJHzzC2icBbtPcXA2oSqLXM7SUfAdbY
	 uA1pMd/3mBSUDEw4Tl7VPM+RsjKDzNTbq3cb2rZEgLyBspVS0Io4VTgqDeamRPVcdyNKS
	 WqY1GSDoc4+VeI8fIbJGCQYuvRjKAQ+N4AOM2YLe9tzZyBeKSAipziyCAgYfv239yNPQt
	 RTWputYg6mUw6zSj/7aRan27IExKcRyPgAsj11DA9s6nvEQsyiCU65oLS3BnGrWthBD1Q
	 TaTmzo8js7STRNqGHPDmNYRWiDVZyjBv30hv2YQou8wCye+hc30F0W/zROUSujJz6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7pqYvvrmbOdjT5eO3rD9x7uXaiqDB2lT+PlCxCj93vE=;
	b=ZGlfeMOGyvFKzbnjcLk/spMdxh8WYNN0+C4W9PMnnkgxF44/3tsFS4L6inhj8pTf7v3n
	 yzwCDgJQBTLcb5NNc/WeoJkvth1oNYRLZ4X1vcrldmGELBMNZ81+8uIpxYNbKwhT2BVfq
	 2wZfyl99shxGI+9i93yzCsM1fagvwXCsAkULKJXNcvKT6YplXO8fIz+ZWdI1RwBgYqtb9
	 Kix1iUwbkjJqbeTSI7JoeDAYFLEjN0rl9urh1d+O9b9QI4+YG2iAYRgOF1RlWQcs2lL0N
	 /aOEvOy8hH0FmqV8Hc/EHK6iLA8J+hA9WXEOXCpFeW4E4Tjlh1++e6x5Q2lr0rD9i8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eADFJ5YG;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37113606A332
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 15:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37113606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eADFJ5YG
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387609bc451so562391eec.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606366; x=1798211166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pqYvvrmbOdjT5eO3rD9x7uXaiqDB2lT+PlCxCj93vE=;
        b=eADFJ5YGBj8g7WZv/rg0Skx3r/dTfVLs2ot4MnEw9Z3y+V4k+GFG77GWgazcyMiTcg
         WbJi+Z81djtx0GfsryW8hvWx7jz/Y+yn3fTadVD2z+KLc+YDOCuJMRPnzbYZ/hY0qqtI
         P8TZEjM5a5xQtZWSpYkjApvK00uiCMFQNhQmfUlgPNYASVDUvT3WDf+Pkyqom/yYmJTr
         5YGNsQ8dZjb1z/t59buuChvsH7/dr9uiDRzJ95gRc12LUuCllPsWDpI0marmrv6KCmmN
         fR1JkWc4CDEYo9MhX+mjILEQGVy6EFkd1oofAoekWe+Ovrmq1eYr47vNL86z3gnIpj0z
         oQ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606366; x=1798211166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7pqYvvrmbOdjT5eO3rD9x7uXaiqDB2lT+PlCxCj93vE=;
        b=d7lgjIXlVx51afHdZpk7I6j4SV0oxMeV5BAodgdylMb4eETc8KZtGnJN0G+PhAQjKx
         HHfwHKLTor22hTlDmWgnhZsAGUpvRdjcurhGAy/iqzFuEeejaq1qkGu0dBrCfseeWdt+
         OPRzB2zGBRJrEL0eEneKZ0A/0Dd6lUppFrlvsryqCtWjXIdtL4N+ZpPVsNd3IxXxNapg
         +lIwkwrPaZKMR4oNc6GYiUkROlP3Q7XnHV6iilc3zCN7k2OQZ6rrdfi1rLUUhNJwKWga
         CQxaiLdW14N4eMFqZccCgblTQgBqHrGhP61xOSk5mMFszuwEWHKTw6h2YKnHbspFOhHf
         B3Iw==
X-Gm-Message-State: AB4q+uGu0QdIQGhSvHIf4MpTkxqBF4q0/lc1kc+fvSkF3jjTM4lgsnG0
	PSTdxeHav5PTQv4VbzksUMuLnOi+5yvo1lBT6bb7Lr5mEjPP6RL3xPpX
X-Gm-Gg: AZFdTZd0HELnyOqDw4o87Y8FL80s1EkyaOMvVyF5R8LSJD1SAw6mucbE5dRwuTMJtJ/
	bhkuPn9e0aNgAiuAJ9Sh5rI+/ILz6Ex3oSGGgjOS6g2Dg//wJimhTnQRZOyWemkiNWMtS1+mZQj
	9kRYgkg4Sraot7vLpRN+4WhPp6VMyEnD3wQ0bdPOaCeMRITxapmQsNtc4Vj1vqP08wITbEoxfjq
	UwHO3hACFjsAI5YNmkipwZADRC1qlOcEvCYv1JE936vH10kC/k/ClLeQAf12Eg0xwcN96EmfVRu
	jeEDHO5NoGkzquMjsZRg63K2UbzbGCGU4CwMsa0zyOhtOIlK5XHKF62O2rIUoOayRD+w2BH/FQD
	9X645pZrCRuAHGu9ulVD0ovV7bDRphhX5XPacWYCVsY0LtpgmPfrrFr2OZOFdXyzaF4PO3Xk8U6
	e+RKt7SlIOcdI4K8vnOTDzu02LUPXBgHSUnmIpDZpT2g3x4NoDCx7eKhOoAGM/6QcjL+a1QGUtl
	ogvvXPwrIsk1UfkVwCBZ5oAgIc4DHQVGLPb2BnczfkvGAY+QYEGsSxZJuIPRUZgwJHvEAU5tPPF
	npMAA3pA+7qcFm/xoiG0MtFm60wKFtB0fl5crScYA8oHpz9y9071LbVGQK7O
X-Received: by 2002:a05:7300:fd07:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a920370d9mr235487eec.1.1797606366270;
        Fri, 18 Dec 2026 07:06:06 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm30803768eec.26.2026.12.18.07.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:06:06 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Fri, 18 Dec 2026 20:35:50 +0530
Subject: [PATCH 2/2] test-lib: use test_declared_prereq to spot EXPENSIVE
 tests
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
Message-Id: <20261218-ks-expensive-lock-setup-test-v1-2-1e93d4638f24@gmail.com>
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
In-Reply-To: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.16.0

test_run_ checks whether a test declares the EXPENSIVE prerequisite
with an open-coded "case" on $test_prereq.  test_declared_prereq
already does exactly that check; use it instead.

No change in behaviour.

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

