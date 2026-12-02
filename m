Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244378;
	b=GKZyBjwXT6CQkNPCuuHJOJd5EX8FsDEykpcGfoA23/cKrlSFgGc7T/bl19DKDsb9/q5H
	 zL0BO2QCzj8IHK5jw927xPM7csjPxP2foPiHyDyLarl6jGFcDlFuC5zQehC8zXVdh1KHZ
	 EUUHZrGH8+JkXrRuFlu2+jN7A8j+UX638kNfYeuwGdaQLV8gjSSQkzSt081FvepI67XL/
	 4LCBZkuPrnzhxTjDJGYZ+p0VkyoGCeouVUgxcaCA/J+8f0aYcnPD8Sbr9f8tZm1NDi3Wt
	 8jNrHzYmTg1cOuF74CCx0zQ3Zf47c4C85TRuVUEFa0bwFl3tSuxxE2YxYDNOjRAUNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
	b=kQ1u6D2Zl1es7c3GQjR3V0UAHEu0oYW+XOMJnDUqvsvWXYp/zCzhkdxN90GY2Zf2LCZH
	 L8Tj4n0kAIypFO25qBBqA0VgVTNrIkhK/TO5NlM3JtQYPRz4g/hvu8kEPAaorDke5GEDP
	 ll3uX0zI6BVjJYfimqzwxLLpOhCIcpEQ5kLz3lsvd712O64qRF2/EEFwOGptpiOwob7VQ
	 qtltfBqr9faU+sPDdRCDgEJXhQSjf76LeY9P2ifO19hd/RElKumqkVrQEgV5lRvreRj3G
	 24uM+pBZJEb3VI4evlRIk+Jl4T5Oq8D9bLKKv+0WKY9gOjki4umlBnaM92PdQIwP0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPSA4D0u;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE555606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 20:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE555606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPSA4D0u
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so23404737eec.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 12:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244377; x=1796849177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
        b=XPSA4D0uJFAf2l0OBFaVwxtsvTy2vYW2e/WioN0odDk/KbYIs8jMmXYN8y204JIOcy
         +ZYrKEXUu/QhjZDZ12LZXwSJU93iH+0XeZiBw2JKxbvbSH1pAM9o8qetdFzn39AV+Z/r
         23w8v1EXESykkLhSrVoyntGDuzrqkzw0n/79y4lpKX5bHwcdnvBC525jXxabRThAQPSJ
         6rnqOQqWI261rmQBbrSDDaxia1YBMJZqzoEBOeOGjTHvrroXkMvd0PnibLSOdtyq6NKC
         cRs+upNegzekMRVhSL3yJBU2JjhM4+Qmgmt9g1eXDivQZ0c20oB4R+2ifeVeMuV/ClNm
         MRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244377; x=1796849177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
        b=d47gYH75r+Ysuw1A2ivBfLTr4NZcDi+59T5zgbOSECprQN4oERC+79/c0U6UmxEDiw
         scd1frtxdGtMUa4jngMI1r/f5HKsJFvxGJ/Xme+AhPrAOo+rPyT5lAYKHoOLCBiM5AIW
         Xm7KpnBn6yL20WYI20qCjqo3/dXmmdUpOl1dBl9+KPRJEnRWBZ0tujg16SIzcv61Iea9
         ByoIcZZCJ2i+e8fzw4QER4im8bG/6MMJ/iAZhRvLuZ0U9hLufFPH8GltAWBbmFMYIIyF
         xfobsmmmRbBddOu1Tck7XAKRnGvknNCjIEcZ1fZjc50EQKGT8FY0oE3MxpPcpEiDivd+
         ka0Q==
X-Gm-Message-State: APuU4Z94XsksBf0GMO/ShapAbhE3DB51hhgdmuYsTTPzbhAjasfab7ff
	UvBJ91KbyunHiIahqyYlZmwJiMl0nEOvnbH7LrJaYEXlRIWrGkvfXKeH4RsSEvvF
X-Gm-Gg: AZFdTZcgwWLRU36KqfeV9mUW8Y5LnGWKB7RcEhm+u5Q7NPYR69gHJTZKoJZ5qa0L2EM
	MtlR4xZfKgX27yIVxuVkF4Jpz9nZxGIENOuWQ4CxoBUUgA8KiwChKgqoHknnb7mSvLcAqdM1zMD
	tQsMoUDtYZfAu2MJAZa0bkqxgK0YK0epNucY0ypwQC/VWOjOlnvXxj3Z10VXimnk+MGxQQ0lgXD
	HvHVt31q4Iqa0H3QKu49bHAD/5cC73xXNJ4yNGJT2XauUIVxYy8PaONn0xkSDd8YNkKVSgYVOO2
	oi3L9F+QrZvGI9ROOAnUVDao+CzbmauT6VPGTe0ZiZ0N+CBi0tk6f9nKXGzuihkjrmmbIvfy60d
	zu6cYGmRkotDn/Wtgg4vh/buPZGJVLpLv+uC5tVA2RDogX/8fadCxmCo9R+/RIgEc9wYFeImavA
	7u7kf38ahCTE2e8w5f53N1ea9Ln7I9C0R0+RYcOT9yFKYNLnV1yx1F9rJ0nDhNw8taXK30vhgDg
	XhKgrzGwXQaQNXSx6Q7MrXPhwQJz8SYIXXmo0V4zto+i9WSlrxn0Tm9chj3uFq/n8ocIMlo39/Z
	SesHnQkR5eyxMJirQcwamWN/TVKFqitEz8bdkBNX6bSp9+N6CSlLgP4qgvJMMKbjwTQY5woewoJ
	d0NFwVGHKTI1AbKyRKs6uhXPirOxBDvZD+/PLwg==
X-Received: by 2002:a05:693c:890a:b0:386:a93c:a637 with SMTP id 5a478bee46e88-386a93cad9bmr29357380eec.34.1796244377051;
        Wed, 02 Dec 2026 12:46:17 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm47188152eec.27.2026.12.02.12.46.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 12:46:16 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v6 1/3] remote: add relative_url_gently()
Date: Thu,  3 Dec 2026 02:16:06 +0530
Message-ID: <20261202204608.97770-2-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202204608.97770-1-aniketgupta3001@gmail.com>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261202204608.97770-1-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

relative_url() calls die() when there are more "../" components in the
URL than the base URL can absorb. A caller that would rather carry on
has no way to do so.

Add relative_url_gently(), which returns NULL and adds the reason to a
strbuf instead of dying. relative_url() is now a thin wrapper around
it that continues to die, so existing callers behave the same.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 remote.c | 34 ++++++++++++++++++++++++++++------
 remote.h |  8 ++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/remote.c b/remote.c
index 2b7d26b844..3bca10364e 100644
--- a/remote.c
+++ b/remote.c
@@ -3108,7 +3108,8 @@ void remote_state_clear(struct remote_state *remote_state)
 }
 
 /*
- * Returns 1 if it was the last chop before ':'.
+ * Returns 1 if it was the last chop before ':', or -1 if there is
+ * nothing left to chop.
  */
 static int chop_last_dir(char **remoteurl, int is_relative)
 {
@@ -3125,16 +3126,15 @@ static int chop_last_dir(char **remoteurl, int is_relative)
 	}
 
 	if (is_relative || !strcmp(".", *remoteurl))
-		die(_("cannot strip one component off url '%s'"),
-			*remoteurl);
+		return -1;
 
 	free(*remoteurl);
 	*remoteurl = xstrdup(".");
 	return 0;
 }
 
-char *relative_url(const char *remote_url, const char *url,
-		   const char *up_path)
+char *relative_url_gently(const char *remote_url, const char *url,
+			  const char *up_path, struct strbuf *err)
 {
 	int is_relative = 0;
 	int colonsep = 0;
@@ -3176,8 +3176,19 @@ char *relative_url(const char *remote_url, const char *url,
 	 */
 	while (*url) {
 		if (starts_with_dot_dot_slash_native(url)) {
+			int chopped;
+
 			url += 3;
-			colonsep |= chop_last_dir(&remoteurl, is_relative);
+			chopped = chop_last_dir(&remoteurl, is_relative);
+			if (chopped < 0) {
+				strbuf_addf(err,
+					    _("cannot strip one component off url '%s'"),
+					    remoteurl);
+				free(remoteurl);
+				strbuf_release(&sb);
+				return NULL;
+			}
+			colonsep |= chopped;
 		} else if (starts_with_dot_slash_native(url))
 			url += 2;
 		else
@@ -3205,6 +3216,17 @@ char *relative_url(const char *remote_url, const char *url,
 	return strbuf_detach(&sb, NULL);
 }
 
+char *relative_url(const char *remote_url, const char *url,
+		   const char *up_path)
+{
+	struct strbuf err = STRBUF_INIT;
+	char *out = relative_url_gently(remote_url, url, up_path, &err);
+
+	if (!out)
+		die("%s", err.buf);
+	return out;
+}
+
 int valid_remote_name(const char *name)
 {
 	int result;
diff --git a/remote.h b/remote.h
index cca02033b9..940474fa71 100644
--- a/remote.h
+++ b/remote.h
@@ -478,6 +478,14 @@ void apply_push_cas(struct push_cas_option *, struct remote *, struct ref *);
 char *relative_url(const char *remote_url, const char *url,
 		   const char *up_path);
 
+/*
+ * Like relative_url(), but if `url` cannot be resolved against
+ * `remote_url`, return NULL and add the reason to `err` instead of
+ * dying. `err` must not be NULL.
+ */
+char *relative_url_gently(const char *remote_url, const char *url,
+			  const char *up_path, struct strbuf *err);
+
 int valid_remote_name(const char *name);
 
 #endif
-- 
2.54.0 (Apple Git-157)

