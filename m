Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876580;
	b=xECY6SBGs7APiVOqEKnHUVQ7fuTz/+/E1AyH4w3LmCA5Yv0IAWuu8ZQBPK4ZhtQRxL10
	 Xx+YRgMUtcCAEERYdvdQse5PWgMHusThlpGg9d693iaPFXdDfQZ+0KbTg4CHjTq/58A/H
	 RgWv6jMd3WLEd6HSOFaIs7qEGqO1QlNfOdOQ7bie6aK+RyN81Tx4XnhOLZqPx9kKZjUWG
	 I4UNWSn8Kk9lQ3jzmVz0CrF1HcVvnu6ER/DaFjjz6Pplr4zGOa1rhwz5hI3iUA6NYl3pR
	 pOmver75l1XYf82Wa4+xh/bJuqPI4Nc/eTyX1HrKa/z/EvDWw/SSa1vUcjsGwDxae9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=jgMksSo1Rnc7f3FrN+gh9dns6NoFOcD05EFEqZBrDas=;
	b=dRuYVckk5mX+tQxiICNmKQp/2vJKiMlEjFDwgd/ct3UibS8xfYLL0FNzRX1douv/Ka4L
	 vOcV47QAKCbMvhNwTSmU0NR+th0RLe2J7sZFebtfD4zFYInJTYmB0SyjsUnP7kaimqjjM
	 Q5itgxt8/vB0UOCnkAa91Mc00GLkm6Y5iIlWxIsbKtLvaszvO3Efcy+Whh31kIvMlKAyJ
	 MtcenpHyegeBgf4NP5KuyEHjUn7H8UNm/3h2IPnnYMGnqsdUHspkXm6AYsUpxM1rROJvY
	 y+jqk7jjOqDSxoirxuBi4UGT+NwoWfV9WX9pRwdoWVLIsBQcgtgit3mTtVoTX7EzqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd2GuOSw;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7BC606E13A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7BC606E13A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd2GuOSw
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-55650fe1f0dso2770021b6e.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876579; x=1798481379; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jgMksSo1Rnc7f3FrN+gh9dns6NoFOcD05EFEqZBrDas=;
        b=kd2GuOSwwCa8lNF9hkXXcgA8db0+zxUyeyNtw3iu8oWbXRixDiBAVCydJxHRrKOFeX
         wDFEgO1RTboTi2anJ/OoNW8zEtNjAGIf0OkifcZ+1gUE41DZvG1GyH7cuxF3RvVanJHS
         J8k32oJ6Y5WtmSg77tdj5yaJPHxYWR/qVVvhfElJFOH51Rc+sAz8pQo8pZUkUpwLGsIs
         oWI+Hm21XjqtrztHFr7AnBEsVTavn5NNwkALJSIjA9YnbQhaksEC9aWO9leEdQAl1Tu9
         XPXEaw9+Pl0hSiRvyNpL5naOnZlDd9u+8xseXpZj1aPlb8med6iiPRnu8MuUGmpJ7/aW
         dFHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876579; x=1798481379;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgMksSo1Rnc7f3FrN+gh9dns6NoFOcD05EFEqZBrDas=;
        b=UAg2X7ARzG5hVNXT4v8ZFZjURXEmu3hxFCbMYlW0OZAj1I84uDowh1a3JewFgo7EVO
         gBqnZF3gwYrkgDhTeJSSI8aTBW77+2A0MNsvK8tTyi1x1YWe+J0x0H5bNq2F3+fy76QR
         bLBeKnOWoa0Ikvi6ihvjnRVOGyGMYHC8/TQi775qvhIhQmvHtn17cL5gJnZt6b3gRJuV
         3tYHWqs9+GRg2TkHv+4CnfnVztXRB+38JxSfwjOPODoPI3esFZRI9B0a8R5ZqVYW/r5E
         oNf3UvdqSB5RPqeZqOC61RkdRLk0K7wpPayVmZJ9IreGC8ec02nbcjLA2CMPJWyDbDiQ
         Pjzw==
X-Gm-Message-State: AB4q+uFmHUvU+9pKZ7o1z8UyWidQuhhruBkOJgV0BU5R+2RyVMmhrdPw
	EbB1RPPipflkjEt29dRbPOUKESihB96PJmwLCvNLpSSZE+6+Pm9H7kpKqIVBMw==
X-Gm-Gg: AZFdTZfbfHcJoz6dd+3PHvQZMLrVCTnQSAVlvOkD4xN/JTDIrnMN2WYuwjJLGBi7iLL
	yivx/SVHHa9J4voOu2x4LbuDgkmnGSslYAh1xb6OtZ9BFDekCwFIV47K5K72kB51M1E+YMSToMp
	zlXanX3NHf23scKapeCpN55PJEsR8ylszG45H8rhcmMso8c5XE+p0X1bcQsTNh/7TVZa4BS7caT
	HMAfbC9oya+fawEHXpfpgbeW5JvSxR32DZXppELzK6b425IAhTPTWkcNpET7ffq0shwOvk3PlPa
	lHqoCyySGNlqk4DrenyMbJj45qNUgKkd5GFklGrlB89q7KTtpz1O7vBHk9Gf0aQJWnF/0Xqs6/O
	+bHZiO19B3i7LjbLDDfbYN1EK7HFrgRguoPHBxkPLsypymgOuFkg0mLwf4va4+SZE3N/4g66tA+
	5MPZ6MWMLFz6iibszNA88XB84S5lZZ3UXkSsmvsoLNl7W1GUlyLqkJTNzuiX2EYNam0yL+0vTWj
	o9eCFhaGfp1FE0+bymPvscAMexkxDNU8WALOOgZWZhMtvDPVjer3yFRNPZG+G2u+DqzNQg/KTSP
	dS4ZOBKMQuB34v1g0frgKPRyO6+XQ6cqHdPktdHRIaEr8ERP18eVGPoG
X-Received: by 2002:a05:6808:1b0f:b0:588:2622:1183 with SMTP id 5614622812f47-58826221680mr2582976b6e.55.1797876578599;
        Mon, 21 Dec 2026 10:09:38 -0800 (PST)
Received: from [127.0.0.1] ([130.131.117.216])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm5289346b6e.0.2026.12.21.10.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:09:38 -0800 (PST)
Message-Id: <2070c150afa9adfbf4c83a4cd7f2dd68a16a038b.1797876574.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 18:09:34 +0000
Subject: [PATCH 2/2] http: add http.maxTotalRetryTime config option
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
 Documentation/config/http.adoc |  28 +++++--
 http.c                         |  42 ++++++++++-
 http.h                         |   9 ++-
 remote-curl.c                  |  20 ++++-
 t/lib-httpd/apache.conf        |   2 +-
 t/lib-httpd/http-429.sh        |   4 +
 t/t5584-http-429-retry.sh      | 130 +++++++++++++++++++++++++++++++++
 7 files changed, 216 insertions(+), 19 deletions(-)

diff --git a/Documentation/config/http.adoc b/Documentation/config/http.adoc
index 9c8828afed..00d1421abb 100644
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
@@ -380,8 +380,20 @@ http.maxRetryTime::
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
+	measured from the start of the initial attempt, before giving up on a
+	retryable HTTP status code. Before each retry, Git checks the elapsed
+	time since the first attempt began plus the planned delay; if that sum
+	exceeds this limit, Git fails immediately without retrying. This does
+	not abort an attempt that is already in flight. Set to 0 or a negative
+	value (the default is 0) to disable this limit.
+	Can be overridden by the `GIT_HTTP_MAX_TOTAL_RETRY_TIME` environment
+	variable. See also `http.retryAfter`, `http.maxRetries`,
+	`http.maxRetryTime`, and `http.retryStatusCodes`.
 
 http.retryStatusCodes::
 	Comma- or whitespace-separated list of HTTP status codes (in the
@@ -393,8 +405,8 @@ http.retryStatusCodes::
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
