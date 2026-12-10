Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901183;
	b=vhYQ1iJ6U7ijGzVyNnvRc3yxn7KTDqCZusVxMkokXMNopFEr0A9fdo9bbMxuZ/TOTqrr
	 Wx6giAzMb0K5Efxp3JT+ATu6QLkrz0C6vSvJUbgaRP+9da7RB9o/tb1PDfTQFjknElE6B
	 xktxGZJ+MQjXdME8Nybjna5RLxkazwfE5tj9pzIMrjiK0nOMyeMw/JDlE0nCN2V6S6QLG
	 F/2NMeMrNB2ut9gSEZ5Vh2xudTLHWG+E0rasu4NcEy55RUC3Qr2xq3/8IyVdKIkZq01PF
	 xvA43DmbXy4ke18RFCmGWwcHkGrZE6BzPt8vLOy9eYPv+YnfrWsR8mXkLdgg77gKq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=CnXzw+WCwRkQolTgWg2grT2g55d4z2DbmAUL/IfhGhM=;
	b=RSID8nh6iL0QKevSoPFk9EyExIeKjXjY9UszGVYUDUsH8dflmGYkgdHO9keYf7q7aFAo
	 fsJryp02NQ1qIRwaASGqWyHFE4AjcWfmGwFLFbZYpLAkShi5vz3MCkzqnYTKDeZ6dDMib
	 ByXYrzaALBLNyqsv3Oql0fAVPLxncunEVM6RACEMQwVRpOhSvJGECPem/QR+AtZByatQI
	 UmJw1yRzN1dwO3ckxPGkOTG8h0yFMLXU7oP354C9xzwvndeqGgreMq4dZdWAtQpyukRLe
	 hu/U5rRJnyAP3O2UuBrvDNgkyul6PORB8R79L8ZglhykMua8Rk9Skq18D1pgt7Uq2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwl6pUbG;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38053606A335
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38053606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwl6pUbG
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d3563e50eso23814961cf.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901182; x=1797505982; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CnXzw+WCwRkQolTgWg2grT2g55d4z2DbmAUL/IfhGhM=;
        b=hwl6pUbG/K9iuMXxepEzSk8l8pelg6Nv9q+EyeVZFlw0l3EKiiDsyivS3/hVid+EQW
         FNIF+MwCyREbv/VaxIfms8/mVj5mZ7OHKH9WXZduidjUXljp+vmiflSOPMy1Ae6/qmc1
         aL4rwhHfEFiq56MFbCBplY9D3kHUjkCeOOevAXW16zwoaQscI86Ov+4vQ6AUr1Bj3j/a
         WmgvQWBw8yE9uydZbWB+uXMeQK9NjiV6Pq77DO4owRpUReWgTgX/AgE4RgsS4ha/gSlN
         fiQUTbdDXMfljwxVpW2mcl6EDZvYEuMik8i8yQPo3s4YJIYlJjXezXbvjRcUqItgjQat
         26ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901182; x=1797505982;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CnXzw+WCwRkQolTgWg2grT2g55d4z2DbmAUL/IfhGhM=;
        b=TwAnAR8vTb1Q501QkF6ulUHmJddH4Hp53GAEsVXB/y9Ufd2Gl7CjEvKh9d7clF+Im0
         4mYmob5gffTpAtUyJ+C4CGsww1RDEVIga9ne2XUZMqS/9cqpfPYOO/w/HwhhvxlG7Hpf
         OsvRrLTmudU44yOk+GfAKNrunbnJX8nwrX/RTEo9LR4xeqt8gvL8TS2XSWt4PldROluP
         hjvs8O47eu24p0CwDRPtg9qK61ZgTTktlQeVFvHkbuAtcAG8eeJvCxXZSIy3r2heEE7P
         7E6H/aBlTOmLwP/W9n+jG9r055WBQa7dm2yIkQVrG3WYwJ+giNZD/fxLiBXUt4o8IZnM
         0z0A==
X-Gm-Message-State: APuU4Z/gmKveoBjna7Zl2eSxeQ4kxIcRY1mc4Fxf2lrbWrvQX9lkkS0+
	F8qLcFQypzLnrRG8/9WYKUIU80OigZuOxIk2q6ZyZ6EdA1JfqGypIYHQLBgDgQ==
X-Gm-Gg: AZFdTZeu9FttAP815a5IdbH1zPYA7FJhcdUgDXEuRM8FuW9fhOSDC6rBMnelp8TOCwV
	aAAzZip4oCy5u7YwK3Av02jEG7zKOQTaWhMi/aNHQpr2yx8DNSC9D1fMuKQEiU77HUXV02i8hmG
	1uGR9VZlxT3c+sDyyEyD4MjFCv9Zd5SsB7faP0DqHpNCGsEs4sL59jjE4E1Z6MqDQI/eBiGQrPU
	PcAqcdaY6QLpd3CRTDGIR1x7REPlXnrNsJ7svfnLsKPBPovjCBxKg6rzRXCdDsx58IXOGyAEwf8
	5luQD87Bk0lYnOPVbDFQzJI8worbRt1bNn60VmuDtga8aDTouLII1x93pLQ0WQU5Zn55Y+YXkBm
	P4YV7Hjgt1YupoTuqXMnlZX6lrC5/qj6HHurTt78pOl6pQFtHYMXlgE+nxwbgkh+7ztQ79uwTnm
	zlcbThN5rejaK/MrbQy2vdQ/oIE8JNkdQ13vG6m0H0lSZdVzJtfKEcok7Et/xJrctsgaERZuFNp
	UarpCbgKH5s0dm3cZX7NTbIgwGYeLSyyuQjstddyukB9Uqcmm3tESPzATRvjj8aKRHlvmi9zgym
	xO6CfQ+Oqobj4kjVeCvJ2qT3bx9IjMiDJZg=
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr85680891cf.2.1796901182065;
        Thu, 10 Dec 2026 03:13:02 -0800 (PST)
Received: from [127.0.0.1] ([172.203.100.132])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c46d438sm44589331cf.19.2026.12.10.03.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:13:01 -0800 (PST)
Message-Id: <df8e39b3e8f2c10f6f799cef19844157fbba2a9b.1796901180.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
From: "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 11:12:58 +0000
Subject: [PATCH/RFC 1/3] urlmatch: expose host glob matching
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Matthew John Cheetham <mjcheetham@outlook.com>,
    Matthew John Cheetham <mjcheetham@outlook.com>

From: Matthew John Cheetham <mjcheetham@outlook.com>

The '*' glob matching of host names used by the http.<url>.* family of
configuration is buried inside match_urls(), and requires both sides to
be wrapped up in a fully normalized url_info.

An upcoming safe.host setting wants to match host names using the same
rules, so that '*.example.com' means the same thing there as it does in
http.<url>.*, but its entries are not URLs and so cannot be fed through
url_normalize().

Split the label-wise comparison out into urlmatch_host(), which takes a
bare host and pattern, and keep match_host() as a thin wrapper over it.

Signed-off-by: Matthew John Cheetham <mjcheetham@outlook.com>
---
 urlmatch.c | 18 +++++++++++-------
 urlmatch.h | 12 ++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/urlmatch.c b/urlmatch.c
index 20bc2d009c..02d13b75ec 100644
--- a/urlmatch.c
+++ b/urlmatch.c
@@ -77,14 +77,9 @@ static const char *end_of_token(const char *s, int c, size_t n)
 	return next;
 }
 
-static int match_host(const struct url_info *url_info,
-		      const struct url_info *pattern_info)
+int urlmatch_host(const char *url, size_t url_len,
+		  const char *pat, size_t pat_len)
 {
-	const char *url = url_info->url + url_info->host_off;
-	const char *pat = pattern_info->url + pattern_info->host_off;
-	int url_len = url_info->host_len;
-	int pat_len = pattern_info->host_len;
-
 	while (url_len && pat_len) {
 		const char *url_next = end_of_token(url, '.', url_len);
 		const char *pat_next = end_of_token(pat, '.', pat_len);
@@ -112,6 +107,15 @@ static int match_host(const struct url_info *url_info,
 	return (!url_len && !pat_len);
 }
 
+static int match_host(const struct url_info *url_info,
+		      const struct url_info *pattern_info)
+{
+	return urlmatch_host(url_info->url + url_info->host_off,
+			     url_info->host_len,
+			     pattern_info->url + pattern_info->host_off,
+			     pattern_info->host_len);
+}
+
 static char *url_normalize_1(const char *url, struct url_info *out_info, bool allow_globs)
 {
 	/*
diff --git a/urlmatch.h b/urlmatch.h
index db1a335e72..d6c663a245 100644
--- a/urlmatch.h
+++ b/urlmatch.h
@@ -49,6 +49,18 @@ char *url_parse(const char *, struct url_info *);
  */
 char *url_normalize_pattern(const char *url, struct url_info *out_info);
 
+/*
+ * Match the host name "url" (of length "url_len") against the host
+ * pattern "pat" (of length "pat_len"), neither of which need be NUL
+ * terminated. A dot-separated component of "pat" consisting solely of
+ * '*' matches exactly one component of "url"; all other components
+ * must match exactly (callers are expected to have normalized case).
+ *
+ * Returns 1 on a match and 0 otherwise.
+ */
+int urlmatch_host(const char *url, size_t url_len,
+		  const char *pat, size_t pat_len);
+
 struct urlmatch_item {
 	size_t hostmatch_len;
 	size_t pathmatch_len;
-- 
gitgitgadget

