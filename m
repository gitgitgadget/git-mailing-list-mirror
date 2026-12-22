Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955519;
	b=EyuqpAGE2Wp7kbTWkIuHi/REl1lCVb9p4OE1hv7wjpZ/pMbgsGR7JIlSU1D3UbEIvz9C
	 9JAUBeucG5xYI3bJVmrxCEsrxK2xN8bpaLiQcMgccHUH+ANfks7kzeXKi/Xr2kaUfmQa3
	 aidquSZVPfmbnlwIAEftY557HueBzfzlZPZcafFYF4V+lShLrm9SJex9IZv7dGjudXEO3
	 HzXeF6xc0oldDeOaSkOOyBvCYtFOPnoOpPVK8xAhMF0d21KXQN3hXHZgW5BSSBeTkD2sR
	 kVriLa5T8oKjAFKApTLVrlRq7hZP0TYg5GS1cEwhSU5nyPTDIo9O0EwFdzmvtp6TCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=OosnaYcHFnhaq11bGtmaSZ1nQrG28D3YqrTDDGpSooA=;
	b=mqsuUWcCC4BNRH0hsYhE0EIToi+nqvLxsMqr/YUy1CWy8EnYZuMluYQnQxbCqPj2cgoW
	 RQtB/JhFORDVMWYQJkoNhp7HD5wETImKFPO+MU3b+69NkuBNQTuO7F+6Wra0EliD7v+t5
	 2Ad0HreyDlEAyDDl71+n8MImJXvrt/u+0eL666z7/2QPGfTygiJZrd/sl+itqVJqYwID1
	 9mBdqGzLdt0w1p8cKFK6qRs8lLwqxOwnVIxQ+azbHYENMKEFeHShbBmqgqAD5LHspYoy3
	 BAjci8/sRG/JNXRn49Wq0ynw14uwlVIMDMU0NKvbfY+Nn5OBRg5N9W52/9YnKjhmlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ieg1bp1h;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B9F606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B9F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ieg1bp1h
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso85871a91.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 08:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955518; x=1798560318; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OosnaYcHFnhaq11bGtmaSZ1nQrG28D3YqrTDDGpSooA=;
        b=Ieg1bp1hv0pc1CKY8FGS76xxV31d4t9VrkIX0ZPxnGkk48GgHCXBA+UhsNAiDc2BHZ
         uQVoCgGltkz8f2gJh1vNzV396ThheE2D5YU1Gc1B3XazBvzZqK6w5GOTOHOEt8FHxHNm
         a0YVN597+k2JfJ3pMoLvbdU0U4X0bjKli5h2kAfOonVb8AkqwAy6wsGlLbA5vPetN0Oy
         HzO9edCESlsjE24uRgZgm+DOyftFHrTV5vENu4ftUfg4eSyLc6cOdac7/F6SqjWDil0n
         JfRebg4WkKTzbdqX2Mm4cYZC8M7R4fmIVB52gyemnZo6Woy0VXZXFCm/67lr2Z9WYmzR
         oLsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955518; x=1798560318;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OosnaYcHFnhaq11bGtmaSZ1nQrG28D3YqrTDDGpSooA=;
        b=RMea9AvFmL7gTU6ns1d90XRD6lqAJtjwr3ZMi8cT9pX2Baa4bjnfKCUos80GvH5iTO
         OI8w63XwEZD8TOIqNNV56VIgy+TT8rZ3uTdaxhyQrNOKeSWyX/OijnFiTYdO5lzCEMA8
         oGhSKpY3N1lfdQolhLq+ZxXtL0qhQxG1rr3c+lcYgC+M9MrQDNUlFwoNSwZuPpokKKEi
         Zz+zPvikdV0xtcUVclZryMPXy61Lg6IDeSAwFAyfxOLw1+bGNIiLJPGq51UDeQsLK+rP
         KAnfSMhtCisHIv7L3VrroJ4aiIH/BjtUlYKKQt3/tE6/66uW1fu8uo/nxEeCHBK9x2MI
         7UaA==
X-Gm-Message-State: AB4q+uHt7aVZD36VVlpj0WDfMDYlWTXj+klEfben9wSAjcVZRYKnGlny
	bpsiEOJX+OqZPyHJRdD4PXiMs9PxqJ4C/zwWqEXCPtpaLud16Xde/wh5GiVzFG8e
X-Gm-Gg: AZFdTZeH/0Nc44pKlq6m8vLNxl8MB7M7OzUB5BINi+w4QEs0oYuZk+kWwprvQVBhXrw
	XSG8+Yw4DUzudXqqPEQvK31rmXvVQxDqfpP0XFDGKwqob7Uu0AAetp1gJtrzH7CDpQRUDoeZysR
	QW/fCkX3GkSCxbSzYs3dSJjEgCau6wu7lvxv6D++TiYsgCvhW8Q1EGqMPQRgimlFGvLzPDLX4CB
	L/0xEzqNYGZjC82ilZRDSA4psNiXhJb8VeDY/tFYxbIPbzpL3mV/4bb3C3DqoLhwVsS22OuTIZp
	p8WeI2ERLqQHE2w/FUnRlDiSJJsxZR6CierCcyGO80CmR6OIzuummc4HVbrlzRnT0L9nmNibQc8
	XhzNv7CTeg+vzggAsAlAQsufdVQX6ltrBk1A6IDwiXY0idgENEVLN5Bpxzo1RlNhwJ01xFojWZO
	nOcOyQhNqfma1CCMEG72S9/p9eBr8TMBKtj6BTJ0/5GggjnBjabuvgXB2q8Yfig/KHGSSqD4NyZ
	jzDmsPh25o8cOA+hKkMpQUD6lJmLlhbUwSp6e9soMkufpWx07/fEw6f83lcEbPjCTpagFElaPtC
	W5D3xxut4aRVstEHuA1TZ27lkSVjJFa6PT7UxOpPV1kMySWQykM=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr2456223a91.61.1797955517988;
        Tue, 22 Dec 2026 08:05:17 -0800 (PST)
Received: from [127.0.0.1] ([4.242.45.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939a3casm11080524a91.0.2026.12.22.08.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:05:17 -0800 (PST)
Message-Id: <747b5141e4b01052998136faab5024ab559264ee.1797955513.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
	<pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 16:05:13 +0000
Subject: [PATCH v2 2/2] http: add http.maxTotalRetryTime config option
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

http.maxRetryTime caps only the delay before a single retry, not time
spent waiting on a slow failed attempt or across multiple retries. When
a request stalls before returning 502 or 504, retrying it can multiply
the wait even when http.maxRetryTime is small.

Add http.maxTotalRetryTime (and GIT_HTTP_MAX_TOTAL_RETRY_TIME),
defaulting to 0 (unlimited), to bound total elapsed time spent retrying
a single HTTP request from the start of the initial attempt (excluding
initial reactive 401 authentication). Before each retry, compare elapsed
time plus the planned delay against the budget; if exceeded, fail
immediately rather than clamping backoff, log
"exceeds-max-total-retry-time" under "http/429-error", and stop retrying
without aborting in-flight requests.

Document the option in Documentation/config/http.adoc and add tests in
t5584 (with a delayed-response helper in http-429.sh and FollowSymlinks
for http-429.sh in apache.conf to test /auth/).

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/config/http.adoc |  29 ++++++--
 http.c                         |  42 ++++++++++-
 http.h                         |   9 ++-
 remote-curl.c                  |  20 ++++-
 t/lib-httpd/apache.conf        |   2 +-
 t/lib-httpd/http-429.sh        |   4 +
 t/t5584-http-429-retry.sh      | 130 +++++++++++++++++++++++++++++++++
 7 files changed, 217 insertions(+), 19 deletions(-)

diff --git a/Documentation/config/http.adoc b/Documentation/config/http.adoc
index 9c8828afed..ba657ac136 100644
--- a/Documentation/config/http.adoc
+++ b/Documentation/config/http.adoc
@@ -354,8 +354,8 @@ http.retryAfter::
 	`Retry-After` headers are ignored and `http.retryAfter` is always
 	used. Can be overridden by the
 	`GIT_HTTP_RETRY_AFTER` environment variable.
-	See also `http.maxRetries`, `http.maxRetryTime`, and
-	`http.retryStatusCodes`.
+	See also `http.maxRetries`, `http.maxRetryTime`,
+	`http.maxTotalRetryTime`, and `http.retryStatusCodes`.
 
 http.maxRetries::
 	Maximum number of times to retry after receiving a retryable HTTP
@@ -365,8 +365,8 @@ http.maxRetries::
 	read-only smart-HTTP POST requests (`git-upload-pack` and
 	`git-upload-archive`). Set to 0 (the default) to disable retries.
 	Can be overridden by the `GIT_HTTP_MAX_RETRIES` environment variable.
-	See also `http.retryAfter`, `http.maxRetryTime`, and
-	`http.retryStatusCodes`.
+	See also `http.retryAfter`, `http.maxRetryTime`,
+	`http.maxTotalRetryTime`, and `http.retryStatusCodes`.
 
 http.maxRetryTime::
 	Maximum time in seconds to wait for a single retry attempt when
@@ -380,8 +380,21 @@ http.maxRetryTime::
 	capped at this maximum rather than causing an immediate failure.
 	Default is 300 seconds (5 minutes).
 	Can be overridden by the `GIT_HTTP_MAX_RETRY_TIME` environment
-	variable. See also `http.retryAfter`, `http.maxRetries`, and
-	`http.retryStatusCodes`.
+	variable. See also `http.retryAfter`, `http.maxRetries`,
+	`http.maxTotalRetryTime`, and `http.retryStatusCodes`.
+
+http.maxTotalRetryTime::
+	Maximum total time in seconds to spend retrying a single HTTP request,
+	measured from the start of the initial attempt (excluding initial
+	authentication), before giving up on a retryable HTTP status code.
+	Before each retry, Git checks the elapsed time since the first attempt
+	began plus the planned delay; if that sum exceeds this limit, Git fails
+	immediately without retrying. This does not abort an attempt that is
+	already in flight. Set to 0 or a negative value (the default is 0) to
+	disable this limit.
+	Can be overridden by the `GIT_HTTP_MAX_TOTAL_RETRY_TIME` environment
+	variable. See also `http.retryAfter`, `http.maxRetries`,
+	`http.maxRetryTime`, and `http.retryStatusCodes`.
 
 http.retryStatusCodes::
 	Comma- or whitespace-separated list of HTTP status codes (in the
@@ -393,8 +406,8 @@ http.retryStatusCodes::
 	does not restore the default. HTTP 401 and 404 are handled
 	separately (as authentication and "not found" responses), so
 	listing them has no effect.
-	See also `http.maxRetries`, `http.retryAfter`, and
-	`http.maxRetryTime`.
+	See also `http.maxRetries`, `http.retryAfter`,
+	`http.maxRetryTime`, and `http.maxTotalRetryTime`.
 +
 Service providers are expected to return HTTP 429 when rate-limiting or
 overloaded. Configuring additional status codes (for example,
diff --git a/http.c b/http.c
index 2991d629a9..2d38683e2e 100644
--- a/http.c
+++ b/http.c
@@ -156,6 +156,7 @@ static int http_schannel_check_revoke = 1;
 static long http_retry_after = 10;
 static long http_max_retries = 0;
 static long http_max_retry_time = 300;
+static long http_max_total_retry_time;
 static char *http_retry_status_codes;
 
 /*
@@ -648,6 +649,12 @@ static int http_options(const char *var, const char *value,
 		return 0;
 	}
 
+	if (!strcmp("http.maxtotalretrytime", var)) {
+		http_max_total_retry_time =
+			git_config_int(var, value, ctx->kvi);
+		return 0;
+	}
+
 	if (!strcmp("http.retrystatuscodes", var)) {
 		FREE_AND_NULL(http_retry_status_codes);
 		return git_config_string(&http_retry_status_codes, var, value);
@@ -1564,6 +1571,8 @@ void http_init(struct remote *remote, const char *url, int proactive_auth)
 	set_long_from_env(&http_retry_after, "GIT_HTTP_RETRY_AFTER");
 	set_long_from_env(&http_max_retries, "GIT_HTTP_MAX_RETRIES");
 	set_long_from_env(&http_max_retry_time, "GIT_HTTP_MAX_RETRY_TIME");
+	set_long_from_env(&http_max_total_retry_time,
+			  "GIT_HTTP_MAX_TOTAL_RETRY_TIME");
 	set_from_env(&http_retry_status_codes, "GIT_HTTP_RETRY_STATUS_CODES");
 
 	curl_default = get_curl_handle();
@@ -2522,7 +2531,8 @@ static long handle_rate_limit_retry(long slot_retry_after, size_t attempt)
 	}
 }
 
-int http_retry_wait(long http_code, long slot_retry_after, size_t attempt)
+int http_retry_wait(long http_code, long slot_retry_after, size_t attempt,
+		    uint64_t start_ns)
 {
 	long retry_delay;
 
@@ -2536,6 +2546,26 @@ int http_retry_wait(long http_code, long slot_retry_after, size_t attempt)
 	retry_delay = handle_rate_limit_retry(slot_retry_after, attempt);
 	if (retry_delay < 0)
 		return -1;
+	if (http_max_total_retry_time > 0) {
+		uint64_t now = getnanotime();
+		uint64_t elapsed_ns = now > start_ns ? now - start_ns : 0;
+		/* Round up so fractional seconds count against the budget. */
+		uint64_t elapsed_sec = elapsed_ns / 1000000000ULL +
+				       !!(elapsed_ns % 1000000000ULL);
+		uint64_t budget_sec = (uint64_t)http_max_total_retry_time;
+
+		if (elapsed_sec > budget_sec ||
+		    (uint64_t)retry_delay > budget_sec - elapsed_sec) {
+			error(Q_("retry would exceed http.maxTotalRetryTime (%ld second)",
+				 "retry would exceed http.maxTotalRetryTime (%ld seconds)",
+				 http_max_total_retry_time),
+			      http_max_total_retry_time);
+			trace2_data_string("http", the_repository,
+					   "http/429-error",
+					   "exceeds-max-total-retry-time");
+			return -1;
+		}
+	}
 	if (retry_delay > 0) {
 		if (http_code == 429)
 			warning(_("rate limited, waiting %ld seconds before retry"),
@@ -2558,6 +2588,7 @@ static int http_request_recoverable(const char *url,
 	int i = 3;
 	int ret;
 	size_t attempt = 0;
+	uint64_t retry_start;
 
 	if (!options)
 		options = &empty_opts;
@@ -2565,6 +2596,7 @@ static int http_request_recoverable(const char *url,
 	if (always_auth_proactively())
 		credential_fill(the_repository, &http_auth, 1);
 
+	retry_start = getnanotime();
 	ret = http_request(url, result, target, options);
 
 	if (ret != HTTP_OK && ret != HTTP_REAUTH && ret != HTTP_RATE_LIMITED)
@@ -2580,7 +2612,8 @@ static int http_request_recoverable(const char *url,
 
 	while ((ret == HTTP_REAUTH && --i) ||
 	       (ret == HTTP_RATE_LIMITED &&
-		!http_retry_wait(options->http_code, options->retry_after, ++attempt))) {
+		!http_retry_wait(options->http_code, options->retry_after,
+				 ++attempt, retry_start))) {
 		/*
 		 * The previous request may have put cruft into our output stream; we
 		 * should clear it out before making our next request.
@@ -2605,8 +2638,11 @@ static int http_request_recoverable(const char *url,
 		default:
 			BUG("Unknown http_request target");
 		}
-		if (ret == HTTP_REAUTH)
+		if (ret == HTTP_REAUTH) {
 			http_reauth_prepare(1);
+			if (!attempt)
+				retry_start = getnanotime();
+		}
 
 		ret = http_request(url, result, target, options);
 	}
diff --git a/http.h b/http.h
index ec96b6d2c7..9e64aff802 100644
--- a/http.h
+++ b/http.h
@@ -202,10 +202,13 @@ int http_get_file(const char *url, const char *filename,
 		  struct http_get_options *options);
 
 /*
- * Wait before retrying a transient HTTP error (1-based attempt count).
- * Returns 0 if the caller should retry, or -1 to stop retrying.
+ * Wait before retrying a transient HTTP error (1-based attempt count),
+ * given the getnanotime() timestamp (monotonic where supported) when
+ * the first attempt started. Returns 0 if the caller should retry, or
+ * -1 to stop retrying.
  */
-int http_retry_wait(long http_code, long slot_retry_after, size_t attempt);
+int http_retry_wait(long http_code, long slot_retry_after, size_t attempt,
+		    uint64_t start_ns);
 
 int http_fetch_ref(const char *base, struct ref *ref);
 
diff --git a/remote-curl.c b/remote-curl.c
index 7e5917493d..a4908e2c20 100644
--- a/remote-curl.c
+++ b/remote-curl.c
@@ -22,6 +22,7 @@
 #include "setup.h"
 #include "protocol.h"
 #include "quote.h"
+#include "trace.h"
 #include "trace2.h"
 #include "transport.h"
 #include "url.h"
@@ -924,6 +925,7 @@ static int post_rpc(struct rpc_state *rpc, int stateless_connect, int flush_rece
 	int needs_100_continue = 0;
 	int can_retry = can_retry_rpc(rpc);
 	size_t attempt = 0;
+	uint64_t retry_start;
 	struct rpc_in_data rpc_in_data;
 
 	/* Try to load the entire request, if we can fit it into the
@@ -945,15 +947,21 @@ static int post_rpc(struct rpc_state *rpc, int stateless_connect, int flush_rece
 		}
 	}
 
+	retry_start = getnanotime();
+
 	if (large_request) {
 		do {
 			err = probe_rpc(rpc, &results);
-			if (err == HTTP_REAUTH)
+			if (err == HTTP_REAUTH) {
 				http_reauth_prepare(0);
+				if (!attempt)
+					retry_start = getnanotime();
+			}
 		} while (err == HTTP_REAUTH ||
 			 (can_retry && err == HTTP_RATE_LIMITED &&
 			  !http_retry_wait(results.http_code,
-					   results.retry_after, ++attempt)));
+					   results.retry_after, ++attempt,
+					   retry_start)));
 		if (err != HTTP_OK) {
 			report_rpc_error(&results);
 			return -1;
@@ -1080,9 +1088,13 @@ retry:
 	if (!large_request && !rpc->any_written &&
 	    (err == HTTP_REAUTH ||
 	     (can_retry && err == HTTP_RATE_LIMITED &&
-	      !http_retry_wait(results.http_code, results.retry_after, ++attempt)))) {
-		if (err == HTTP_REAUTH)
+	      !http_retry_wait(results.http_code, results.retry_after,
+			       ++attempt, retry_start)))) {
+		if (err == HTTP_REAUTH) {
 			http_reauth_prepare(0);
+			if (!attempt)
+				retry_start = getnanotime();
+		}
 		curl_slist_free_all(headers);
 		goto retry;
 	}
diff --git a/t/lib-httpd/apache.conf b/t/lib-httpd/apache.conf
index 4149fc1078..9276d31c0b 100644
--- a/t/lib-httpd/apache.conf
+++ b/t/lib-httpd/apache.conf
@@ -192,7 +192,7 @@ ScriptAliasMatch /custom_auth/(.*) nph-custom-auth.sh/$1
 	Options ExecCGI
 </Files>
 <Files http-429.sh>
-	Options ExecCGI
+	Options ExecCGI FollowSymlinks
 </Files>
 <Files ${GIT_EXEC_PATH}/git-http-backend>
 	Options ExecCGI
diff --git a/t/lib-httpd/http-429.sh b/t/lib-httpd/http-429.sh
index 4e23a0007d..f2834281e7 100644
--- a/t/lib-httpd/http-429.sh
+++ b/t/lib-httpd/http-429.sh
@@ -97,6 +97,10 @@ then
 	cat >/dev/null
 fi
 
+case "$test_context" in
+*-sleep-2*) sleep 2 ;;
+esac
+
 # Output HTTP 429 (or configured status) response
 status_line="429 Too Many Requests"
 case "$test_context" in
diff --git a/t/t5584-http-429-retry.sh b/t/t5584-http-429-retry.sh
index f934754811..e42c438a4e 100755
--- a/t/t5584-http-429-retry.sh
+++ b/t/t5584-http-429-retry.sh
@@ -501,4 +501,134 @@ test_expect_success 'Trace2 logs triggering HTTP status code on retryable respon
 	test_grep "\"key\":\"http/retry-status-code\",\"value\":\"502\"" trace-code-post.event
 '
 
+test_expect_success 'http.maxTotalRetryTime stops when planned delay exceeds budget' '
+	test_when_finished "rm -f trace-total-delay.event trace-total-hdr.event" &&
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 2 &&
+	test_config http.maxTotalRetryTime 1 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-total-delay.event" \
+		git ls-remote "$HTTPD_URL/http_429/total-delay/none/repo.git" 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err &&
+	test_grep ! -i "waiting.*retry" err &&
+	test_grep "\"key\":\"http/429-error\",\"value\":\"exceeds-max-total-retry-time\"" \
+		trace-total-delay.event &&
+	test_config http.retryAfter 0 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-total-hdr.event" \
+		git ls-remote "$HTTPD_URL/http_429/total-hdr/5/repo.git" 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err &&
+	test_grep ! -i "waiting.*retry" err &&
+	test_grep "\"key\":\"http/429-error\",\"value\":\"exceeds-max-total-retry-time\"" \
+		trace-total-hdr.event
+'
+
+test_expect_success 'http.maxRetryTime check takes precedence over http.maxTotalRetryTime' '
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 5 &&
+	test_config http.maxRetryTime 3 &&
+	test_config http.maxTotalRetryTime 1 &&
+	test_must_fail git ls-remote \
+		"$HTTPD_URL/http_429/total-precedence/none/repo.git" 2>err &&
+	test_grep "http.retryAfter exceeds http.maxRetryTime" err &&
+	test_grep ! "maxTotalRetryTime" err
+'
+
+test_expect_success 'http.maxTotalRetryTime skips retry after slow failed 504 attempt' '
+	test_when_finished "rm -f trace-total-slow.event slow-codes" &&
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 0 &&
+	test_config http.retryStatusCodes "429,504" &&
+	test_config http.maxTotalRetryTime 1 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-total-slow.event" \
+		git ls-remote "$HTTPD_URL/http_429/total-sleep-2-status-504/none/repo.git" 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err &&
+	test_grep "\"key\":\"http/429-error\",\"value\":\"exceeds-max-total-retry-time\"" \
+		trace-total-slow.event &&
+	grep "\"key\":\"http/retry-status-code\",\"value\":\"504\"" \
+		trace-total-slow.event >slow-codes &&
+	test_line_count = 1 slow-codes
+'
+
+test_expect_success 'http.maxTotalRetryTime enforces cumulative budget across retries' '
+	test_when_finished "rm -f trace-total-cum.event cum-sleeps" &&
+	test_config http.maxRetries 3 &&
+	test_config http.retryAfter 3 &&
+	test_config http.maxTotalRetryTime 8 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-total-cum.event" \
+		git ls-remote "$HTTPD_URL/http_429/total-cum-fail-2/none/repo.git" 2>err &&
+	grep "\"key\":\"http/retry-sleep-seconds\"" trace-total-cum.event >cum-sleeps &&
+	test_line_count = 1 cum-sleeps &&
+	test_grep "retry would exceed http.maxTotalRetryTime (8 seconds)" err &&
+	test_grep "\"key\":\"http/429-error\",\"value\":\"exceeds-max-total-retry-time\"" \
+		trace-total-cum.event
+'
+
+test_expect_success 'http.maxTotalRetryTime zero or negative disables total time limit' '
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 1 &&
+	test_config http.maxTotalRetryTime 0 &&
+	git ls-remote "$HTTPD_URL/http_429/total-zero/none/repo.git" >output 2>err &&
+	test_grep "refs/heads/" output &&
+	test_config http.maxTotalRetryTime -1 &&
+	git ls-remote "$HTTPD_URL/http_429/total-neg/none/repo.git" >output 2>err &&
+	test_grep "refs/heads/" output
+'
+
+test_expect_success 'GIT_HTTP_MAX_TOTAL_RETRY_TIME and urlmatch override config' '
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 2 &&
+	test_config http.maxTotalRetryTime 100 &&
+	test_must_fail env GIT_HTTP_MAX_TOTAL_RETRY_TIME=1 \
+		git ls-remote "$HTTPD_URL/http_429/total-env/none/repo.git" 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err &&
+	test_config "http.$HTTPD_URL.maxTotalRetryTime" 1 &&
+	test_must_fail git ls-remote \
+		"$HTTPD_URL/http_429/total-urlmatch/none/repo.git" 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err
+'
+
+test_expect_success 'http.maxTotalRetryTime excludes initial 401 credential lookup' '
+	test_when_finished "rm -f slow-askpass trace-reauth-total.event" &&
+	write_script slow-askpass <<-\EOF &&
+	case "$1" in
+	*Username*)
+		echo user@host
+		;;
+	*Password*)
+		sleep 2
+		echo pass@host
+		;;
+	esac
+	EOF
+	test_config http.maxRetries 2 &&
+	test_config http.retryAfter 0 &&
+	test_config http.maxTotalRetryTime 1 &&
+	env GIT_ASKPASS="$(pwd)/slow-askpass" \
+		GIT_TRACE2_EVENT="$(pwd)/trace-reauth-total.event" \
+		git ls-remote "$HTTPD_URL/auth/http_429/reauth-total/none/repo.git" \
+		>output 2>err &&
+	test_grep "refs/heads/" output &&
+	test_grep "\"key\":\"http/retry-status-code\",\"value\":\"429\"" \
+		trace-reauth-total.event
+'
+
+test_expect_success 'Protocol v2 POST /git-upload-pack honors http.maxTotalRetryTime' '
+	test_when_finished "rm -rf clone-total-post trace-total-post.event post-slow-codes" &&
+	test_config_global protocol.version 2 &&
+	test_config_global http.maxRetries 2 &&
+	test_config_global http.retryAfter 0 &&
+	test_config_global http.retryStatusCodes "429,504" &&
+	test_config_global http.maxTotalRetryTime 1 &&
+	test_must_fail env GIT_TRACE2_EVENT="$(pwd)/trace-total-post.event" \
+		git clone "$HTTPD_URL/http_429/total-post-only-sleep-2-status-504/none/repo.git" \
+			clone-total-post 2>err &&
+	test_grep "retry would exceed http.maxTotalRetryTime (1 second)" err &&
+	test_grep "RPC failed; HTTP 504" err &&
+	test_grep ! -i "waiting.*retry" err &&
+	test_grep "\"key\":\"http/429-error\",\"value\":\"exceeds-max-total-retry-time\"" \
+		trace-total-post.event &&
+	grep "\"key\":\"http/retry-status-code\",\"value\":\"504\"" \
+		trace-total-post.event >post-slow-codes &&
+	test_line_count = 1 post-slow-codes
+'
+
 test_done
-- 
gitgitgadget
