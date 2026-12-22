Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955516;
	b=Q9eG8pghKsDrGN3chxJ/CsGrH/0CUu+UiV5OqM9OSoO27SLhz7XuhvYPZ3qRL5TrFVXO
	 heIVBZ3LaMU6jzQXcZ566fpsAHkNmMfNZ8o0jIafg1MPYWACUETr0T7kV+DJYYgcqQcpR
	 TzxdYkdSO1irKqAhvSxha+xpCGe4uxYI+S3FyXMtT+fkcr/OyPERi3roAFDefL1ui+AL9
	 Vd4yRcMWFzo6HcEdEnOWLYUM6qa3kmgwjwyC2SK7z/yLEgbtEJxPJEVdMnP0VdNeOWfF1
	 ytH9aEvZNBXBYK2327+b8dwiLcScB9+OnV3KqcADZHtQy5qkPDfVnGTFn9uAgc+qzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=rhzpjp+6GoNIL3UYSYq/9uREDo49NXO42VO0TKDiEww=;
	b=qVscDJBJA0HZae7a0/YU0bNIxdH+nJVn5Zl0F9IP/KqeOFpAojFlevOnwK5XKjfMRo7T
	 7oVytfD47nNjPoaFhMq66dmdXPsjx279u56aDpFVj5cB7c1K9AfxkDKqmd49aPZsw7khq
	 snybQvq1hQnQqyR7qCnsKtiC0bzcReXlAwz5TlawpLsyr2yj+cRwq5TCC/BLh022cyKfw
	 oHyRtz0B+3ivpS7he5Rjzlj2zyrBoi2L6VnDJvEhluLQ7XggbX5wzQ27cM/V8lBs/DRu+
	 TOq1gX0gWcdkKAfitvbDAuONppESru9C60ZF4QlrDumYwONQ0gp38BoofB7pSkyGnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj9XOKZs;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA88606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj9XOKZs
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b931543721so541870a91.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 08:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955516; x=1798560316; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rhzpjp+6GoNIL3UYSYq/9uREDo49NXO42VO0TKDiEww=;
        b=tj9XOKZsHjUn811aQJG6lSCJO5eKsZ7LSDDI9hvCcynzSomsULFxTxz6zzJXq64FMp
         8CsLr7WwimXubGz5iUBuLZAwURUYrguqZj02X9A72Wxi2gMuY0CY7ZmARpjHdkNatmXN
         aFjlsE6cBub2ufAbIjc9UFxD4Y189gsd+hEplgJtyWwBbVWlrMLMn8bFr0zXmS9y3PZO
         PmTViKlk4haJqwFEHKrFhVuFNmCF4liMTj79xsEcj53fwwqj5UHbRbLTwrQi+fqrOYZ6
         WB/ykq10Of4kWlM+35sX71UO3aIyVhVyODE5CYPaC80g4yDbXOhnWjUTahvCaY6kkBST
         866w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955516; x=1798560316;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhzpjp+6GoNIL3UYSYq/9uREDo49NXO42VO0TKDiEww=;
        b=yG/c10e1MjEXYo/mOZIQDIi+a8I4Buw4M4oPjhdjTdu4hyXIu0uH5nn5+oyAm5dFzy
         8jsWzywkWqpLNkNKduXDALnt/bTDBQyFW3nfsQ5WF3yE6FjHfvmfVJOiTwyZlM5qFoMm
         akA95nXviea0YlDFJ8HZH7SnJXIT1rSdPdTEi44Q15tB9+DHX+Qc/wcF4jwx5/pQ1BYm
         5716iVfftrdcDbOxbO1DDz2InCfcrz8twlp7W9/n6vcj/hPPh0tFhvL4jW8NVQYzxiSt
         /Ew8oHiVAjrgEol70zSYU8uClP9NQFjfdkWU4KkU0HL1bgfLRjxRibsG5bd93hGGPjjq
         o0Ug==
X-Gm-Message-State: AB4q+uHED8bGsuRZllkPquFKEe4KCTPiS1LEn0qcxn8mGCQ6CHt1TDh+
	ki4xSztvoDDC/4PVrRaIJt0S8+weEv5C1WAjYpHDC9usNGqRWJOcp5hNfy+6Cw==
X-Gm-Gg: AZFdTZdJqSjE/TcxDguVHe9Z2D34bcUqa19pHrFkGKGgFsyYiiRo5C6BPoyV8z6v1hD
	HEt1r2w/z0EnCcJ7hHmwTM0RH6PSaxF8Bob1qIQhxTUDuJOXpqGAYMat8VVGtJp6EyKTr/QjrZ9
	A8ziYFm3Vj3pd/uhQfaslTYjAk9V+nD2Jk0yblBh47wGVplSVzQ4lZ9Qi7Uk28zWi8RJHRR8jMa
	z8PeBzCZ+aAGEgurQMSRRkSuwkbxNuBJcYYRLk5odP1jk+1PgN5BjZBC/JrKmOgaucqaIRNpEEP
	DtUyVQY26Um8+0oSdvm3+rBmNA/Y7/2E/z6HgiMZI52STEVKgOw/GSV6JRT7Uz+xZqClYDiJDqU
	jA26mGoFASNpdz8VrQtUaXe8APbkLjXsprMU3TIPVKbK965sZX+TEW7DJVgzPkji71QxG+oyRbk
	axTnvq9mCWGDvnxq4izTV1Q/FJbXF3BHMaeDO7CDahmNUu205MGz9b65qslzjfPrwVZXnDV9ts7
	vgyM5KHAE79hd6xmBTIYr6dYnL8CLk4+PeXQgfgxXj2SbNbOs/39YiKSy/6tilI03FyLyhVh8AT
	qcRbhNzzg+t5MByir/N39B4i85LcidQqkV47l4S/likpAqwC6IjVVKRG7pI2XYiC0NIxRvIc
X-Received: by 2002:a17:90b:1a88:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3bbbadf5e43mr2543048a91.0.1797955515500;
        Tue, 22 Dec 2026 08:05:15 -0800 (PST)
Received: from [127.0.0.1] ([4.242.45.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm17294181a91.2.2026.12.22.08.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:05:14 -0800 (PST)
Message-Id: <pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
In-Reply-To: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 16:05:11 +0000
Subject: [PATCH v2 0/2] http: log retry status code and add http.maxTotalRetryTime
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

Changes since v1:

 * Patch 1/2: Unchanged from v1.
 * Patch 2/2: Added a parenthetical note to http.maxTotalRetryTime in
   Documentation/config/http.adoc clarifying that initial authentication is
   excluded from the timer.

Ravi Mistry (2):
  http: log retryable HTTP status code in trace2
  http: add http.maxTotalRetryTime config option

 Documentation/config/http.adoc |  29 +++++--
 http.c                         |  45 +++++++++-
 http.h                         |   9 +-
 remote-curl.c                  |  20 ++++-
 t/lib-httpd/apache.conf        |   2 +-
 t/lib-httpd/http-429.sh        |   4 +
 t/t5584-http-429-retry.sh      | 153 +++++++++++++++++++++++++++++++++
 7 files changed, 243 insertions(+), 19 deletions(-)


base-commit: 853bdae27a93482a3a1a93da3d4aff6e287877b3
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2385%2Frmistry%2Fhttp-retry-deadline-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2385/rmistry/http-retry-deadline-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2385

Range-diff vs v1:

 1:  52f6e96af8 = 1:  52f6e96af8 http: log retryable HTTP status code in trace2
 2:  2070c150af ! 2:  747b5141e4 http: add http.maxTotalRetryTime config option
     @@ Documentation/config/http.adoc: http.maxRetryTime::
      +
      +http.maxTotalRetryTime::
      +	Maximum total time in seconds to spend retrying a single HTTP request,
     -+	measured from the start of the initial attempt, before giving up on a
     -+	retryable HTTP status code. Before each retry, Git checks the elapsed
     -+	time since the first attempt began plus the planned delay; if that sum
     -+	exceeds this limit, Git fails immediately without retrying. This does
     -+	not abort an attempt that is already in flight. Set to 0 or a negative
     -+	value (the default is 0) to disable this limit.
     ++	measured from the start of the initial attempt (excluding initial
     ++	authentication), before giving up on a retryable HTTP status code.
     ++	Before each retry, Git checks the elapsed time since the first attempt
     ++	began plus the planned delay; if that sum exceeds this limit, Git fails
     ++	immediately without retrying. This does not abort an attempt that is
     ++	already in flight. Set to 0 or a negative value (the default is 0) to
     ++	disable this limit.
      +	Can be overridden by the `GIT_HTTP_MAX_TOTAL_RETRY_TIME` environment
      +	variable. See also `http.retryAfter`, `http.maxRetries`,
      +	`http.maxRetryTime`, and `http.retryStatusCodes`.

-- 
gitgitgadget
