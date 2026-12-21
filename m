Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876578;
	b=XbYGpGAuLJTXJ/tsE/iztBCv9xkmUA0sI2tCazX5Gxuk1pAd0rqCNZDelNRh7j7HxeL4
	 zkESAfg0Y3XH+zkFBLPJTI+0bOgFf4HjkIHy1pG3Qprr83nDwkPk/JNklL0gVC6ps/kLP
	 PQCgoX7bY0y8A0b7CTh7GMHnbqFtsijnzNwS3l+xGikMTDFpFGzSn+iox1M4iKsko8t+A
	 1pPYDB8wDJdNq+T8AZx0pr9d4KAPqXV1cinD2QPTILz6SMhTM4QxCfBL+zfrg1bmuFEPT
	 rFW2moMA2bbuzawL2Z0jeoVrqCB7STp/8blY8MsqVMkTiLtJQ1Q5LbyuDihHu8ePRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
	b=jKqZAkqYxV3p7DbPh9mCNFtGIH0YjcETKOiIvf0LrukEe6X/EkAP3fJMtCucKR7igp6a
	 5e39env8avuY/Fyg4Au3H7XX7NZfzH2eM68Ac0hPuDX1h8gMfPkSHusB7WQChe4JTOzkY
	 ndgVfxmP8CqhTU6QbY8Tqc0Uubcb6h3AgjPTCvefxyviAnFxkin/noxH3O4zMrXfbhTR+
	 8JucZ5BOT0ZGeBxcImsILKCRpNCr9SXnRAurt7f/sNDAfps7nhZz3HFCBtxIIBaGNcO5a
	 Dd+iVF+QEGleYLKhN6VjarGWXLqq5ptGOf58MJiztlX/fD7YKVRw/V8iylCgKDYLDyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXlGjz8g;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0F3606E129
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0F3606E129
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXlGjz8g
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8665b74fb4fso924378a34.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876577; x=1798481377; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
        b=IXlGjz8glECPSVDhG+yuHNe9lorkhNeWco+oZga+XrO/CoQqEOaH/snoQhqrTWzSDJ
         1BNSb+T0ySok8/Fn0Rkja7BwahVUvE6nw1y5CUanO62o1qa/8brOeRu6feKnrUxdG5f+
         2+eJ4vqj5f/3TdTtPVdVnlnIEVgLHjGpzSZ8XjdOwgB8Vxenn5rmgskmn4BYWU3B1bcE
         LDehJcu3fOHqLOl11ft33Tqt9XXAIgKu19zR/mbU0GjMA37gXYZds2NVEai52joujyit
         JO1Y6fbyXIDGn8vJEUmzRlSxd+jeadSRn9xYwpouPZ3O4OMw1aLqIzlwdgz5Q7UuPlwu
         Fu9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876577; x=1798481377;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZlJvVctBdA1SpA8inBfRy46PBMkcodoKSHbpXhXjUc=;
        b=c6ZszrEFlPWZ+xyii7R5LdrQi1UMgZdY50sbTfYyYyAoT0HjpmvkEsYyIyfblEb80w
         7q4sATy2TpbnYartNHE63HbD45czMqjtmPaqPVWHhcJThpWDGMvTa2tJnfGmMhT781ph
         o+wgp5CGrmp2GDcoDRJjYtJLumpm1t8Qw37iSTiuJKG661rVQspEO6F7PLLsRWDnw+2q
         W2I/6mibXG77tD6cCKaanziM0S5kRiBdkGSjoI7658aRtyfcinvyPF88b0gChs5n1qAp
         uQo5d3yiKJfBmHa8Lx0urB684N6rWiihX3TZecXAWxT/xk0LtlAqtt2wrKp3y3C964sn
         rxcw==
X-Gm-Message-State: AB4q+uE1pLfEhhWDFtc/sJUWBh+pAcRjrYKbU+WATiPNhPiqtBuw8B1q
	FbaSxa3OP4flHHh8VLM3WeAQfWh5LgZI3TnyNvNkO7cUjR+pu+GZCvSWAk8MLQ==
X-Gm-Gg: AZFdTZek1TAn9XCejQTp1Xe+SZHRow9szmqDZ/n4oVG+era7HS/IZZHI5mSL0TwZuOJ
	q7+Ry+mdSNyhj97UyL3K+C5U93QoW9plDNkqBTs9xmOqML2B/5Cb8NI72D3D4SO+3UEZiso2JCk
	n0PDyoXIEjsKhLxe6C6v/RY8FpgPXJnbKFIJyBL1xxOLxvqiM4q1TttERAfDzYnChb5lURQ9NPc
	gKpFWB5PmkMDO9dP5f14cVM8kgGsA3Rjo9j/SipuM4q4Ab/FtBaRWuB+U0GSUVbIERpdxDPKBWd
	sG/ElGBHdjB5IsjKRzge5+VFbrNa4hCIQP5ZquPYO8qyKO3qYrQ7Acp+AfgaE+pUPCLztFVs3jX
	SSXeHBJpDDQi1XJgum/c1YWwThnwIfapByKtPWhMTFJWrR6RxmhXlCVe5yh7Y1rgWS9zmENNTQ8
	fGzxB30pvqqjX1iLvSWWKY7BNoC5ANJaVe6CXoE9kipBRzIquUZEJDE9+Cka9eqA9PzK2SPrwJl
	aTvAoCbZ5zHCvMUDAEFEvazClPQDgtTis3+smvXINzJlm1hxt3ouZy5Tqtr2+fUU56fQ9h0fcxB
	3fTX/0W1X+aNOBGIzf0CLtpSXQ0usLC10gNDCIsViAb8g45WL4zyz2Lo
X-Received: by 2002:a05:6820:c98:b0:727:4e2c:3304 with SMTP id 006d021491bc7-72edf2c8a75mr5372243eaf.43.1797876576716;
        Mon, 21 Dec 2026 10:09:36 -0800 (PST)
Received: from [127.0.0.1] ([130.131.117.216])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm9038545a34.17.2026.12.21.10.09.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:09:36 -0800 (PST)
Message-Id: <52f6e96af83902683f0bd2845426a3c74ddebad6.1797876574.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 18:09:33 +0000
Subject: [PATCH 1/2] http: log retryable HTTP status code in trace2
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

