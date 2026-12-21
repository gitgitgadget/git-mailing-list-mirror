Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876577;
	b=xFShEV5H5r7tUnqEaKBReNrLtehAjoMV3ud3670BmWM3+U84m1wf646mYr9+LEpjwAXQ
	 C2vfhiOmsafxnqqtGAEfSUPY8U//ulaGOUuiy+bOWQbZapr7a54STht2PsoaXOzvtqww9
	 TatfAngx+KASTKgqtsgYq8QMdkCZBNsOJpvXswB7oDKY5V6ITUAN3u4meiJGWDnSC3a3Z
	 RZdFk6/5oBd1MrHdjN/u+17Bw4K9ArKZKiG9nPPHXzSx60/eEQDujIIzYK9sonvZdMOvq
	 h1xY8riJEyk6TwSSHZnGMTxLsLZ9J/b2oHOwPSkPEXqDHvjhzBbNzbZRpJe+5hGgx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=k7m6weLhWaAkLBXiSalT20kBCIxxrZ8UTrDqVsxWK5w=;
	b=kGrsS1MiLzycYdQz/fYAeO9GWUGP0hzsUF0CSnN48jRWomew8odnDF/Fu+DXZbIjOwZ0
	 gsJ0X1PxvEvqlLsRQE/uW+dE2KHvIWrXWZs1i6fSCXkMxN3meWtvw4BpZgA5BbkJ8UrkA
	 t/FRV4YholE2oM9A6Bv6RWGfvncqVfES0y1ngGHN1zvYgdG3pEXgBro+sXMwIyz5dDzl8
	 KGgCIpOox5wbYOV5TdFupbbmuYBgNrX34rVbIci01rOV5Am66CurNFJSWgnNg4eaInwAl
	 B7A5rVyABH8OF4f1tntVCcx/CWzGY12rRyphAB17AwLY/OY2hYwhgHa5ZZ7Iwp6o1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUxAsgr2;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150DD606A664
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150DD606A664
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUxAsgr2
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-720bbdbdbfbso19388eaf.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876576; x=1798481376; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k7m6weLhWaAkLBXiSalT20kBCIxxrZ8UTrDqVsxWK5w=;
        b=rUxAsgr2l0Qlo1Cf5rvqFZWQteoYd/TCJEYv09WPwJXh8postC7PiRn3fUEkVJpuav
         YuqegcMHGWO1w6XO6DT6x0eRp6kL/KuD39xxgdEBuqoPTufJEEfHOjO8Bc14JqaEv4LI
         3iK5efq8l8wOIlrOFWR+wA0fapm3JON/XPwFlg7C69QR6IgTnOEwZ1EJ/969URC7x/LB
         rGpnFVAi1KMT3t6JRnWo5sLdj5clQLDlz2h54KWADq4DQaFxnoEkZS7uuQVaLq/9qvw3
         eBEvjEDUJSRWdNOKNl0sGvG1rN+ZCrRJJyXGFVh9AYyxVIh8mkKJyJQGoM40+bzFtzSl
         2XEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876576; x=1798481376;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k7m6weLhWaAkLBXiSalT20kBCIxxrZ8UTrDqVsxWK5w=;
        b=N4uKuRMblDwubNhXxvyZBvBFfcuq93s/v/jyRuICiJy2QHDQgHK88uVaQtC8JXVkl9
         wlMh0eBM3v2HazqUX2Qm38puIozgHWs0FhtitchW4BcIrFRC3CcsFStFpQr3Xn0ULyne
         hBA/gqdXf+k35db99iGvqedHCiJvwGgi+Ttga7A+W9b4vRUvegXuHvyRxP9GEEqSeFZ+
         adT6LRSrlUmhQJv0wmsPdqwjPihYViyMVWnMULYJ2luo99qoE+aqZtZ4TRbZQRxEetFO
         bJVu1aq4m6/N0Rn+uRvIoByDX3gh+cCUcnkkKz1vE/swnDGIuuFFuPHrDgihgklKgLms
         01mw==
X-Gm-Message-State: AB4q+uGP6WWB/UVlpxoTKijoTF+XY40xR1+kkTLi1Lx1POIq4N8yvop4
	/3/tTX/uirk4iHPBCDUxZNUYY9gVrJMWeYd6IrP5LrRIuq+Rvvt0gD39areEig==
X-Gm-Gg: AZFdTZeH60q5V58vHIxv79tNIbRsX8rxrpAwJlJJPcU8ONqy/XPJ6D0V4773d8dcGYP
	4fu/GNRc2hLXMzrxK1OyL5z1Eo5xFE/xzQrCK2eYPnt0pZT2qf4bCUGkMoyStaKivBaSPO34n1M
	2o5AYVyv8uCcCuFsSOP4NX6MznhUkhZiwzi2O6n9g6iuSvRsK7JAp+Zp4oYdUhvWVZJ2GPill12
	P0k5mmhD8H2ev61Hs2gjbPhsgrgI+LN/Vha7lVohJwHPgPsjAJ1mTkWjEpW84wGAXHWc6CYpnSZ
	kjdvXkw40dRlyA0nkyv2PKye8+j6ZOb+1tJuKmD3Vx9TmRu9B/p0oGAGnW1KmtB1bP3B8Aa9OGK
	A08xXW45SaYnK5yRmKyKWYaEV0xrzjaUAK07t0Ud/bJUvnPeDFMDP776IK/Y313IewR75KjskuV
	9dXTFkinoQikxhrpyEJhxrXny180wFWNjpR40qVOMb9CtUxHSt8hARarwQVmrI/NAK0HZb+V+mp
	ax7QoCK2Ovrc70MN7JQkoa/XeA4ZUCx2pmPkYRMGcnqA8cM5Xki4IzAXFLe+M5LAU95hghNXBuy
	YyOeunhY3XnkV9hXgvI2fgksgxwvrp/X/YvqwrySCDtxe7jbnlXOXwxsHhp8XSPJrW9swIbfZ3W
	W5g==
X-Received: by 2002:a05:6820:189b:b0:71b:7bb3:9443 with SMTP id 006d021491bc7-72ec9ab75d7mr6316919eaf.19.1797876575795;
        Mon, 21 Dec 2026 10:09:35 -0800 (PST)
Received: from [127.0.0.1] ([130.131.117.216])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18ab35sm7881018fac.10.2026.12.21.10.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:09:35 -0800 (PST)
Message-Id: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 18:09:32 +0000
Subject: [PATCH 0/2] http: log retry status code and add http.maxTotalRetryTime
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
Cc: Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>,
    "brian m. carlson" <sandals@crustytoothpaste.net>,
    Patrick Steinhardt <ps@pks.im>,
    Ravi Mistry <rmistry@google.com>

This follow-up to 18369fe38b (Merge branch 'rm/http-retry-improvements',
2026-12-06) addresses two remaining gaps when retrying HTTP status codes
such as 429, 502, and 504:

 1. Once http.retryStatusCodes enables more than 429, trace2 events no
    longer show which status code triggered a retry.
 2. http.maxRetryTime caps only the delay before an individual retry, so a
    slow request that stalls before returning 502 or 504 can still be
    retried and multiply the overall wait.

Patches:

 * Patch 1/2 logs the triggering HTTP status code in trace2
   ("http/retry-status-code") alongside "http/429-retry-after" so trace2
   consumers can distinguish 429 from configured 5xx responses.
 * Patch 2/2 adds http.maxTotalRetryTime (and
   GIT_HTTP_MAX_TOTAL_RETRY_TIME), defaulting to 0 (unlimited), to bound the
   total elapsed time spent retrying a single HTTP request. Before each
   retry, Git checks elapsed time plus the planned delay and fails
   immediately if it exceeds the budget, without aborting an in-flight
   request.

Ravi Mistry (2):
  http: log retryable HTTP status code in trace2
  http: add http.maxTotalRetryTime config option

 Documentation/config/http.adoc |  28 ++++--
 http.c                         |  45 +++++++++-
 http.h                         |   9 +-
 remote-curl.c                  |  20 ++++-
 t/lib-httpd/apache.conf        |   2 +-
 t/lib-httpd/http-429.sh        |   4 +
 t/t5584-http-429-retry.sh      | 153 +++++++++++++++++++++++++++++++++
 7 files changed, 242 insertions(+), 19 deletions(-)


base-commit: 853bdae27a93482a3a1a93da3d4aff6e287877b3
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2385%2Frmistry%2Fhttp-retry-deadline-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2385/rmistry/http-retry-deadline-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2385
-- 
gitgitgadget
