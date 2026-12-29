Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575205;
	b=SfpPGBEHzJEn7Wu6PYiwNnxH1kJjcNyfODSCISx+EKzZcKgx5J4190ho2t4Sh8Xh9U52
	 4pz0G3fjz2pIqAF0mhxmbPKgfToQZTzzM9ih+V8zD4mgixrztkUfFfYqgDMNAbf55Cz42
	 /eSJiQUcEHe1DqNKdN1sXjQdiwRKpO/ceEmEmAXl3OqT09KEVhIVwdJr8o/0lsRE6j2eW
	 nRE6Imtz6ZLMBkDPx8vyfFYMi8q+iXA3jSoOPneyA4May/JLaWuORDusZ8bdHGfS7nDtr
	 Fz+FNNPjI7Gcq6c5A/utPDDcBWM6MrlsewJpi10zbGtq4tlyWwqB4LrivES/9kTHliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VgPARjiKBxzi66Wz8EK+GunJyAb3AeVX+/0wLZZFMlc=;
	b=fGcn9Kb0DNmPxtC+HcTFH2XN+eYBHBq9ZaCkXrAW0Y0kF5cOSbun+88Ff/dg0qgTXwk7
	 FVVgD8+AncY6W6zlPJWkXNUmxoxJebf8ZYsdpMtB4gz6Gbu5JerZ8D30nyTju3HGZpD8v
	 mr5QzXu75KxSxx6OFYUGkN9nBQOHhTm0D+CEgi77maYEoR/0je9iNrfuaVcf17nXebYOT
	 lHq3KvCUECrfbZr8LslWPtS/+veyDhXx06aAvs8FpF+dUqJ6wVrgOuzm2hRYFaoRTwfgA
	 j9YXNVg+augUPVER+5vc7kVBUlZOkwlyduxgh+OFqMLrfT+Y0S3mXQ8AXLGi5faje4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=cIXWQlRY;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BDA606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=cIXWQlRY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=pEZv5PxFnm6oD9Ek1ZVTGmt/5hpU6QIu2cgfdiq8hH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=cIXWQlRYE9sl4KOI6/eRyNPJYEsO1QPOm4CdsYw6ioq6mEr8d3QtoT5tcOmNItIS/
	 0vJi0BYsidI+DKco2RJ3VJtMu0Zck1Gio14a6LgkgMNCFQT3YV/BH6WgSzFeGOU0jF
	 LMSmvhVc2s50RwHN17yGo4lA2+3X8iagilEraHX3LiV7IxiCAucKOes3WPm6I4D85b
	 VSnTN7uEtj05Gd95xD0ls0siouQ23iabKW2Aeb0wpaILeeg5ByhJwoWTO+VjJwua05
	 YAWK0h6FZVQoTZsHkfwfDAEuDKsX29YlNCxmKWhy1/EO5W+T/PejyfqOrC9k2W7CMP
	 t983foyQeLa0GUtqq542NuceKpKZE2UTb7O19haLULeP1ypfpZCICMnnBrkjFFflh8
	 bgvyxqw1LXvqZyZLJm7ibr/+hVAeSHzC8WLmee7NUZ94LJcocWZ6KdMyTe+hNBjYfl
	 /ytEOZry3qz2CFw7mTyhAU2exl4UhgKTj3YQ9YRQU/RZzW7S20d
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 9EF1842AE8;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 2/8] hex: allow specifying hex type with hex2chr
Date: Tue, 29 Dec 2026 20:12:57 +0000
Message-ID: <20261229201303.1310038-3-sandals@crustytoothpaste.net>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261229201303.1310038-1-sandals@crustytoothpaste.net>
References: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
 <20261229201303.1310038-1-sandals@crustytoothpaste.net>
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

We have several places where we use hex2chr.  One of those is parsing
object IDs, but others decode quoted-printable or percent encoding.  All
of them accept both uppercase and lowercase hex.

In a future commit, we'll change some of these cases, so make hex2chr
accept the kind of encoding to use: lowercase only hex or any kind of
hex.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 hex-ll.h     | 6 +++---
 hex.c        | 2 +-
 mailinfo.c   | 2 +-
 ref-filter.c | 2 +-
 strbuf.c     | 2 +-
 url.c        | 2 +-
 urlmatch.c   | 2 +-
 7 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/hex-ll.h b/hex-ll.h
index da1b5239b2..26847c7b2f 100644
--- a/hex-ll.h
+++ b/hex-ll.h
@@ -17,10 +17,10 @@ static inline unsigned int hexval(unsigned char c, enum hexkind kind)
  * Convert two consecutive hexadecimal digits into a char.  Return a
  * negative value on error.  Don't run over the end of short strings.
  */
-static inline int hex2chr(const char *s)
+static inline int hex2chr(const char *s, enum hexkind kind)
 {
-	unsigned int val = hexval(s[0], HEX_KIND_MIXED);
-	return (val & ~0xf) ? val : (val << 4) | hexval(s[1], HEX_KIND_MIXED);
+	unsigned int val = hexval(s[0], kind);
+	return (val & ~0xf) ? val : (val << 4) | hexval(s[1], kind);
 }
 
 /*
diff --git a/hex.c b/hex.c
index 4b7793bb8a..7f4788d5bf 100644
--- a/hex.c
+++ b/hex.c
@@ -9,7 +9,7 @@ int get_hash_hex_algop(const char *hex, unsigned char *hash,
 		       const struct git_hash_algo *algop)
 {
 	for (size_t i = 0; i < algop->rawsz; i++) {
-		int val = hex2chr(hex);
+		int val = hex2chr(hex, HEX_KIND_MIXED);
 		if (val < 0)
 			return -1;
 		*hash++ = val;
diff --git a/mailinfo.c b/mailinfo.c
index 2879761017..df340d0bae 100644
--- a/mailinfo.c
+++ b/mailinfo.c
@@ -396,7 +396,7 @@ static int decode_q_segment(struct strbuf *out, const struct strbuf *q_seg,
 			int ch, d = *in;
 			if (d == '\n' || !d)
 				break; /* drop trailing newline */
-			ch = hex2chr(in);
+			ch = hex2chr(in, HEX_KIND_MIXED);
 			if (ch >= 0) {
 				strbuf_addch(out, ch);
 				in += 2;
diff --git a/ref-filter.c b/ref-filter.c
index 2bf3938c12..1b496071b7 100644
--- a/ref-filter.c
+++ b/ref-filter.c
@@ -3569,7 +3569,7 @@ static void append_literal(const char *cp, const char *ep, struct ref_formatting
 			if (cp[1] == '%')
 				cp++;
 			else {
-				int ch = hex2chr(cp + 1);
+				int ch = hex2chr(cp + 1, HEX_KIND_MIXED);
 				if (0 <= ch) {
 					strbuf_addch(s, ch);
 					cp += 3;
diff --git a/strbuf.c b/strbuf.c
index cc29822e7a..14d42c27f0 100644
--- a/strbuf.c
+++ b/strbuf.c
@@ -457,7 +457,7 @@ size_t strbuf_expand_literal(struct strbuf *sb, const char *placeholder)
 		return 1;
 	case 'x':
 		/* %x00 == NUL, %x0a == LF, etc. */
-		ch = hex2chr(placeholder + 1);
+		ch = hex2chr(placeholder + 1, HEX_KIND_MIXED);
 		if (ch < 0)
 			return 0;
 		strbuf_addch(sb, ch);
diff --git a/url.c b/url.c
index a59818278f..b4d72f784a 100644
--- a/url.c
+++ b/url.c
@@ -62,7 +62,7 @@ static char *url_decode_internal(const char **query, int len,
 		}
 
 		if (c == '%' && (len < 0 || len >= 3)) {
-			int val = hex2chr(q + 1);
+			int val = hex2chr(q + 1, HEX_KIND_MIXED);
 			if (0 < val) {
 				strbuf_addch(out, val);
 				q += 3;
diff --git a/urlmatch.c b/urlmatch.c
index 20bc2d009c..989f1d794b 100644
--- a/urlmatch.c
+++ b/urlmatch.c
@@ -50,7 +50,7 @@ static int append_normalized_escapes(struct strbuf *buf,
 		if (ch == '%') {
 			if (from_len < 2)
 				return 0;
-			ch = hex2chr(from);
+			ch = hex2chr(from, HEX_KIND_MIXED);
 			if (ch < 0)
 				return 0;
 			from += 2;
