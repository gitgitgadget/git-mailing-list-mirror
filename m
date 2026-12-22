Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955517;
	b=abo/YXg9DvjTQMjZRE86BO5LAgivUoGE/u/okbtJ2AquNiqFVvkip96ZTAcw/IETTqBA
	 FhWWp5da0QCQVsa3blbCHua41Xfnt0Ep1Zf5obFpZ535autciDyYmDRR7QUiArz4qmapR
	 MB4X9wt8gbkPadVpKbhQP8biHV3u04y18h+KmIUdVh+qn3SbSLBiyCE1Q6XH3FpDGKeHV
	 Z8T8bFyBsnhC23Pgn4Ww8lZ81/hKkWRyxcx56tfyCdYTlTBmT434UProzINkr7DQPAZoe
	 edmaSONxencYakSIN+TwYiFNyZTlHy3CplGCqNLTKYsedb5rgZ59Kw4J7IPXqjb69Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
	b=C1a1Ql8KFxO9WlGeENOtxOhmoV4XvX4O61FEmIQHPD0eSIuTffoQ9az08kDkv7ocmSI9
	 3UIWnnQmaDn6IrJgYBMiw8pVfRktgZTb5hsa06e/x9JWLAyCfZKuT3n4JqpDVZ0CEhrjB
	 ov9YmDlP1f5hMluNGxpdkX4t9QkDeFNF81EIjmV7ghjwME9otQGOSXAKnQn3d+2iR7LVV
	 Ra6Y+gpCZcoIT/9J5Ss3PLI1xYQmvghEwakMvf5FKU5JEU4BGokTfa2kU2offmCcYDjOI
	 mvappDuknpLeA19x+Sp/n8EsYicIrFmxEWA2WHMFmt+4wsey33g5p17eawO/fd2CGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFKW3uWb;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FE5606A33A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FE5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFKW3uWb
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so500737a12.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 08:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955517; x=1798560317; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
        b=FFKW3uWbHoxlhzMeikUcS/SmjO5rLOOaxucC+S2e1WqKyWIbu1Yg8rg2ZqIfkegLHq
         J/fpl71o84KbiwlWwTXmogTavDATKPk3l7xz+rzv66iGlAZZBm7z1pAupBbdKSzl9Dh7
         MLfsVWaP3qbn1Fizuprv+wzyM91U0lBYZ2r8eP36MK1hQF+Op5TIGl/hPlZp3a6ewebn
         7akLXeDwIWtDQOsprRFdcYlMlhyIpucUzGU5clqr7lxO6uAZTgX+On0xoahCfSSXwQCp
         Cw0yUGLgsgyaYWGRl7QN/kCXVJIWIgq4BfNMMjp3/8KLHjcrZQLkk1KAlzyHvBo8JugI
         /clQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955517; x=1798560317;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
        b=mJcXgtZOHSEpRkr4UA2X2htvLyQVKgrHHlcrd6ZCJp3PHJoBpA1sZZ0Ddk36WE0q7S
         kPfCFASlohk7B29iTonYQABbFmyD/sSJlAo/zO/tew1hRKFSxgXwkzllKORL4IGLcu8b
         3EXDP3uQNCHxqrYFyDarWWevcUePRosSKHq5mJhFWmClkUeaPrHvrmjHyiLx2ad8YOei
         0n5d4ialTlDROWYkf/6ehzkkhplmoYe4fBFVVTvu0HGu1Pi2kB++HXKlJccDgMz4B3z6
         sutBDPndDkZt93wiaOLY9wciKdVZ9VSJ5dEQv3QP2lW5kv00uOWy6HadFSSSWWqAaVz7
         nLIw==
X-Gm-Message-State: AB4q+uH3B5kGqzEwgm3un0dtbidsJoaNI80Vsf7V5BDa9po5OSGeKfhB
	S5lf+kcf8Sfn1D+8kD5MHfwJgTUuB0HwwL1+i1syAljbRv77snVu8zA9MVjqLHWl
X-Gm-Gg: AZFdTZf8hWqECufTef5xHgsBSqeQApdjtpeFORaqnwgTCFF0F5Nnvh2E39YR9yg17uI
	zsWYmzdh9aheYyokH7HSTDgEzqVt1IdlPNACy1bbyjbt7/xHFE4BEcNGL+KujIEXQOfm302led6
	2PibKgF+tkjIdx7KrTA50g/XeGn2rFPlzHQH/snOT6DbfV9S8nIGjTdU00Z/vwvg5iisVwid80/
	Xrjitcc4LgqcZfLg7pEq6G6F2N2upSAMInVj2zarqmLwG4DBpcayhybfuFT/PtoBjNdp6YqJNj4
	1yzX8EGgSiFeqFCDxiz/yreFwaqNhL9gbSk5cyDhS/cEWnFDlwY6R273K6/A6gNuhFIerw1v3Vc
	3ZDNMmMjGzp+Yblq9IbRxV/eJuTEGGqY+RW6PvEesvGd2y9nHUHYi2gpZ2MZQvcn5MkfqrOKvMm
	EBWjb2ln2QYgIT+2RBqkU2ndIFUHCsAA3zFRO0xd2aY1qZ0vNC84Rad4Zdf7AX8K187Fbb26zK3
	1ToCLEtAavySfwQXt9MUbgogdeD9iHJzfV7Y3MAJeiTMBrzERHIXDvaXmcB+k4gTwbPZCUAQ9rg
	ttAJHmHkvybsTgkFoVSUx0eE52euEe7qgAtwtCh4+g/qwH/9DkE=
X-Received: by 2002:a05:6a21:2c17:b0:42d:5e45:b2c4 with SMTP id adf61e73a8af0-430ddd088b9mr2395485637.66.1797955516621;
        Tue, 22 Dec 2026 08:05:16 -0800 (PST)
Received: from [127.0.0.1] ([4.242.45.55])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm9150188a12.6.2026.12.22.08.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:05:16 -0800 (PST)
Message-Id: <52f6e96af83902683f0bd2845426a3c74ddebad6.1797955513.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
	<pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 16:05:12 +0000
Subject: [PATCH v2 1/2] http: log retryable HTTP status code in trace2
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
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

When handling a retryable HTTP response, handle_curl_result() logs
"http/429-retry-after" and returns HTTP_RATE_LIMITED, so the trace2
event stream does not record which status code triggered the retry
once multiple codes are configured via http.retryStatusCodes.

Log "http/retry-status-code" alongside "http/429-retry-after" so trace2
consumers can distinguish 429 from configured 5xx responses, including
when http.maxRetries is 0, and cover it in t5584.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 http.c                    |  3 +++
 t/t5584-http-429-retry.sh | 23 +++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/http.c b/http.c
index 7839234b30..2991d629a9 100644
--- a/http.c
+++ b/http.c
@@ -2052,6 +2052,9 @@ static int handle_curl_result(struct slot_results *results)
 	} else if (is_retryable_http_code(results->http_code)) {
 		trace2_data_intmax("http", the_repository, "http/429-retry-after",
 			results->retry_after);
+		trace2_data_intmax("http", the_repository,
+				   "http/retry-status-code",
+				   results->http_code);
 		return HTTP_RATE_LIMITED;
 	} else {
 		if (results->http_connectcode == 407)
diff --git a/t/t5584-http-429-retry.sh b/t/t5584-http-429-retry.sh
index 8fc44ad11f..f934754811 100755
--- a/t/t5584-http-429-retry.sh
+++ b/t/t5584-http-429-retry.sh
@@ -478,4 +478,27 @@ test_expect_success 'POST /git-receive-pack (git push) is not retried on 429 or
 	test_grep "RPC failed; HTTP 502" err
 '
 
+test_expect_success 'Trace2 logs triggering HTTP status code on retryable responses' '
+	test_when_finished "rm -f trace-code-429.event trace-code-502.event trace-code-post.event" &&
+	test_when_finished "rm -rf clone-trace-502" &&
+	test_config http.maxRetries 0 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-code-429.event" \
+		git ls-remote "$HTTPD_URL/http_429/trace-status-429/none/repo.git" 2>err &&
+	test_grep "\"key\":\"http/retry-status-code\",\"value\":\"429\"" trace-code-429.event &&
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 0 &&
+	test_config http.retryStatusCodes "429,502" &&
+	GIT_TRACE2_EVENT="$(pwd)/trace-code-502.event" \
+		git ls-remote "$HTTPD_URL/http_429/trace-status-502/none/repo.git" >output 2>err &&
+	test_grep "\"key\":\"http/retry-status-code\",\"value\":\"502\"" trace-code-502.event &&
+	test_config_global protocol.version 2 &&
+	test_config_global http.maxRetries 2 &&
+	test_config_global http.retryAfter 0 &&
+	test_config_global http.retryStatusCodes "429,502" &&
+	GIT_TRACE2_EVENT="$(pwd)/trace-code-post.event" \
+		git clone "$HTTPD_URL/http_429/trace-post-only-status-502/none/repo.git" \
+			clone-trace-502 2>err &&
+	test_grep "\"key\":\"http/retry-status-code\",\"value\":\"502\"" trace-code-post.event
+'
+
 test_done
-- 
gitgitgadget

