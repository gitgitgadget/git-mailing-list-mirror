Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375920;
	b=A7TFwPj6rk+96DuQrnKiG9Qoqlx4VTk6yLDAWv27IMqLQ5CiLC/jiza4qsq0NPwTG8Go
	 xh/DZXU90In8jsIQM952XzNUB4VvoE6Up9CPsXnhmX3a/4aDy4UxeAB6EqnaV1kZcZrSL
	 mwObBJzddQMFHznj8UAN1WZn3hJuRNnGdVpmYSVCvF/s6VaGlQUQFamb6PNfI7tzeKRaB
	 A1FWiRE2TsxeTdR+4/2TR0qEzuC7XUZrlhrIzIa7EfG47/zZ9CjLwYOEgUj48pNyImuVz
	 I795u1vBMBO03i1dyjLpvq9n5Z7CGHFKFgfe1Y47YQbEUAe7rCBuXs8VtWHka6KR9NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IDBeZgkbr6stYpBa8WoWw90MQ5IxsTVIZlWQRuRds3U=;
	b=MkjV95tyhMVLfXnyPWc76RF5QgCGxN4amuUP1pX/WXfkNxfCQCdkEno4sFaAM+Nfnnm1
	 stozXNb7CFENPLwXG1OGn+fLWj+rRJjr425YwjmMfoaweN8v3loGUUZXmGn5ByqdeQNfE
	 /DBE0paF+Iih44tJlmkJrkHKSh2/3AFwVrN30Di8uuAF++avMCeQaBBhxuudFBeIaM+VF
	 QcrNF478vxl4mghg1h31+r+oFLIi8msmXivCBGWd2A29T0SYaGJTnq5ykoc1SCup/vEsS
	 rAoI8EYBNx0/GZuvzkKMFAZqurw6oXrfTYNpqOu9HZCPy5N07iIUCfPHHNZlD/i9jcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TpWwPua6;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7914606A32D
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7914606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TpWwPua6
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so29917255e9.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375918; x=1798980718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDBeZgkbr6stYpBa8WoWw90MQ5IxsTVIZlWQRuRds3U=;
        b=TpWwPua6/MgqIKz1sOftDMT8x0wWf6lqC/W0FvajvPbPrkcj9o4Dow9c43S7eSXA+D
         7TAvU7Swbo/xvTAyV2Hq4NZ2MIuA4RrzeiGhr3bF6jS0ayV+bzrqgiSSaHfNSsSPSec1
         tw5ofQ+E3KjZ+fUuZH4iYPCTcnuNynDpwCvRm7nZOZt9PdENtIGj4Yt2ZYS+rhBHt+WN
         5m0LCoz8XwoPrGk9f2skbAV+XheGtl5Q288Gy3P+p61oIxdWVJCiiGVJ+BW7zT9AqldS
         V+KvfUyGvTZSMwmwgPtWu8yrat9GyRnwxfxlcmLdo2YzsFayS6lBkkNUf7xFB/IfUyFQ
         P1rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375918; x=1798980718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IDBeZgkbr6stYpBa8WoWw90MQ5IxsTVIZlWQRuRds3U=;
        b=m8SnYr8bb8CkF+rr4OSs6BNUCaNvumX1JBXS+DqGQImDOO8a3n23j9YwDXgKcmpBnu
         d81pVInhrraY3UY8QJ8nV3Ov83CuKJvQpSPPPApVXX6JI0lLXQjmaf4kbDk1FN943sYq
         wlUjR2qj4Cg4NCuBRkInUJYPwQ4cgnWohA9gR78h2KvyiavmcZmHgY4oOcVFm/tCES+w
         /OGLuvuyMrWmvZ8Gjn6XP+vMPrCJNevTwVkbqfY4JS5e/atgypUpBG9uxEsNvZEsE52f
         xM86Sp0wsGiigug1+folfRn8kl6hmEvmXF1JxMk4iuK58o90i0WBxx0e4fWbQ6SMEoT5
         dBYw==
X-Gm-Message-State: AB4q+uHinpR54u42PfMlQZMyXWdO9HPDLGkk3m9EQlnUd6ermA2SBUAD
	nCC+X7rdsEXOq2Gft4Y1u5wAGeNqBdOcj0/8Wpe83a3wTbF15PswCr471+P1SA==
X-Gm-Gg: AZFdTZeYjSZhHi4s2PLNiY3zV/HR8UkW2N7C/fhNQf0S2wLonPi6g+oqWbBMzyLEaNs
	zHEOIegoA/GXdWqgFkSHYS4asIdxC3XUS8GOKsz9emNPXXn9oi9tk3DOl6xUikUbcP3jZhWfnVQ
	Frvi/CJhjOLwFRM5hci8btawkEsfUQFyDxWBK46eA2mg+lyRBujm4r1weWadUDQV2FZnDahOcH2
	lAifyouQGK5Z/ZN/l7/CXlzq8kfm02tSMxRvhc7aw1+gx6n8Yc25zZExunf0oV4JS2oni9kX8iX
	41wNWCFFsm8jSvqHHWDUGNJZ1kvwZgbxb2+VPzc0Og05ZIifWJYqTLz1GrHnEebFrIVPTmhFJi9
	CF4MTgf8PDd49nALiwphZkpMv8gLz01/qPxVfLLTJypg1P7C6XXc7VgViKRvBXzOU2GCTNvUz15
	NWWhjpNhdPDG4fsUbEGN9PCJVJa+GFbg4wwfuArg5hPtWJ7MSHMyYQUZmYvfJntI0Bjy/pcgb4D
	LVTROVT6MKw1kUgRpTVVsK+4LVSOuUVj7XWd1O4GRjxI1/4IKEZhKHDFQAIQtAzkTPiawPlIL/M
	vi7vaZXp0IJKvbKeXs2wKRugVAaK/v2O0y27SfPxe/XgtXYEoQHsaUzsMK+RDu6AqiKgCAiL
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr283296395e9.24.1798375918320;
        Sun, 27 Dec 2026 04:51:58 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm467123385e9.1.2026.12.27.04.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:51:57 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 4/4] tag, fmt-merge-msg, ref-filter: use size_t for message buffers
Date: Sun, 27 Dec 2026 13:51:44 +0100
Message-ID: <c37cad5263670ab46e6964d8860811823ea58324.1798375572.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798375572.git.gitter.spiros@gmail.com>
References: <cover.1793444420.git.gitter.spiros@gmail.com> <cover.1798375572.git.gitter.spiros@gmail.com>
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

The helpers that handle tag and message buffers in tag.c,
fmt-merge-msg.c and ref-filter.c take the length as an "unsigned
long", while their callers have a size_t. Where "long" is 32 bits but
size_t is 64, "git tag -v" then looks at only a prefix of a tag of
4GiB or more, and misses the signature at its end.

copy_subject() in ref-filter.c also uses an "int" as its loop index,
which overflows on a subject of more than 2GiB on every platform.

Use size_t for the lengths and for that index.

No test, as it would need a subject of more than 2GiB, or an object
of more than 4GiB, in memory.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 fmt-merge-msg.c | 2 +-
 ref-filter.c    | 6 +++---
 tag.c           | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/fmt-merge-msg.c b/fmt-merge-msg.c
index 14441f23ae..5a96c50383 100644
--- a/fmt-merge-msg.c
+++ b/fmt-merge-msg.c
@@ -505,7 +505,7 @@ static void fmt_merge_msg_title(struct strbuf *out,
 static void fmt_tag_signature(struct strbuf *tagbuf,
 			      struct strbuf *sig,
 			      const char *buf,
-			      unsigned long len)
+			      size_t len)
 {
 	const char *tag_body = strstr(buf, "\n\n");
 	if (tag_body) {
diff --git a/ref-filter.c b/ref-filter.c
index 2bf3938c12..087b2c8c4d 100644
--- a/ref-filter.c
+++ b/ref-filter.c
@@ -1634,10 +1634,10 @@ static const char *copy_email(const char *buf, struct used_atom *atom)
 	return xmemdupz(email, eoemail - email);
 }
 
-static char *copy_subject(const char *buf, unsigned long len)
+static char *copy_subject(const char *buf, size_t len)
 {
 	struct strbuf sb = STRBUF_INIT;
-	int i;
+	size_t i;
 
 	for (i = 0; i < len; i++) {
 		if (buf[i] == '\r' && i + 1 < len && buf[i + 1] == '\n')
@@ -1929,7 +1929,7 @@ static void find_subpos(const char *buf,
  * If 'lines' is greater than 0, append that many lines from the given
  * 'buf' of length 'size' to the given strbuf.
  */
-static void append_lines(struct strbuf *out, const char *buf, unsigned long size, int lines)
+static void append_lines(struct strbuf *out, const char *buf, size_t size, int lines)
 {
 	int i;
 	const char *sp, *eol;
diff --git a/tag.c b/tag.c
index 414681c64f..8709e8c46d 100644
--- a/tag.c
+++ b/tag.c
@@ -16,7 +16,7 @@
 
 const char *tag_type = "tag";
 
-static int run_gpg_verify(const char *buf, unsigned long size, unsigned flags)
+static int run_gpg_verify(const char *buf, size_t size, unsigned flags)
 {
 	struct signature_check sigc;
 	struct strbuf payload = STRBUF_INIT;
-- 
2.53.0

