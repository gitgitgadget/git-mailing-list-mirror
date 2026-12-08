Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723934;
	b=O6x7lYWTW7xjOBbPH7tCa+MF0IGiCsG/4Ra7nNTty9/7sSwD3yBBX1CQesLOyn2zCaRz
	 ZgsUntlppDCDQtJFB7qNRLkYsvLfCxKqod6ZXIPmEaWM2v44fdlSKsiL2x8p9ha12q4cA
	 xVRIjgdsFXaUfTjtPjS7WkCUHaFB/pB+jdORjbKfXkPs5kzM0e6DdXnvbZyx9xXdnbp7W
	 XPN4vQf7RdMWC2n5YGDx5FBIxlIh4JlFMCYiLhoS49eDK9a84u608MtoC8hN3gtbg4U9j
	 1tF1wV055IkOwWBerX5q0S/mBDuUNJ8BVduHWZmpsxvFUddBpuaA+QycheNm1avn6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KitNBVZxP6ErhWKT/1xf/HW97xE4+MFy0XcbB9SqKBE=;
	b=R23fT9UYq+joUj0+JhdEgRRNQ9l+/GV//ov0V576D7tbjT1FB3N3OgbDSwQXJKIjHsiP
	 vmbQlMvQRjJEaLPe9hTpMbJop5Tvp1gOD+fK0skQ+VkXOm9lagduhfswk78/mJARrLsY2
	 JqbZIi0AbVhI8+pgzq7nPj7SWHAB90CVllKHkhKa5vvhPp4DqQdEdtAYYmaCGH1SgLTG6
	 S6JaaVgcz5Y4Pqyv1Ufb2DyybSOOfKlWmRVSBrQcp3i5DkvyyJdVoChorkMOf36R/uhz6
	 rNLXsBUe/Tx5CIYetLhqyki1V86fis0OOGIv2+VqHILcl8LwC0eq+eNRWnu+/aR/VgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8JJy4hv;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24812606A32F
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24812606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8JJy4hv
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2848785e9.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723932; x=1797328732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KitNBVZxP6ErhWKT/1xf/HW97xE4+MFy0XcbB9SqKBE=;
        b=P8JJy4hvX9Hjf/IqHrTbF82wJpRaaikVIWEDmWyv5CtLaM94ZqpXOTIv66dBqfIbnf
         5JTM4WdM50F+uxHFpe4+xiShwDiaE607T1rC7v6E4JY9XRojZ54iUYHBsMDEZxZOFE1P
         cbfBNk/gGnX+rPWPzXxT45kI4QRSiGlqtpNTjWVNiBDmCGGpOBAWGJzEz01yIeEtnVem
         FrJSjDs9mSyHC+NyT3XgBxuStJ8k774VJSPVjisjCZNSpDi2Ntog7JBrribjTE0WUNPS
         P2znFYc2JSrA3x94bNPifFfW9/FVjj5X1U8H6N1NfXvo2ZwVWKU+oOJ412yEV88NUhvS
         hkYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723932; x=1797328732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KitNBVZxP6ErhWKT/1xf/HW97xE4+MFy0XcbB9SqKBE=;
        b=zdAndTQf0Bk+HGQ+H0UrHxEF+1a3uXjNw0cu9PakidUWuE5fF6yshA15JSo3lFfvnQ
         GsfX8nbkaUmRpB7awf6w8ftcJICIzmXPnTRjnC47nV+A5ebJyYmn/vR/axyeEnCHL/3l
         zOGeIlMlXuT+7zHFbNi7k9VwtEHW8O85TQSEavtExYhO31o+N7AboeoccGdrEaCHCj+v
         1d+A4de+4/lZLtNUWDvg1P4ETWOvQ+7w9i10zSMJElMcvWhj9QR4BoQ75Dc+UREfnESY
         30O7o5KpxW1U6u11pbS0aHOeVpTcY+VSMtmpZD8wzmUPjUFxqEUYhWzuudU/5kgCFBnC
         dh1A==
X-Gm-Message-State: APuU4Z9QW3cFdgGHLw1MYingyVLxvg9qKGj1e8FLOzC8XAT7c4dz+6Ps
	iejb0jlaj3uPY2lmOz0GKC5dEpURK9wMyoDq9LVpRfqqLlwC3zFwDuH022qfZg==
X-Gm-Gg: AZFdTZejRHfPnMmj8kh090TslkHt5ub/ApSkruazZ13EpDXssD4/EYamfgSPtB/4r7G
	4qArqusKTxs9I0Wnh6beL/bU8tMvTAFMAkPCIgbCcPoGFCbh+7NDjfDQ7jVB05lwSXhGihWXDke
	sy/d7lujWbM7BvmHDBHnC9ZWmZ4tEaKfV3loZzdkR2ThAAlC8t5Z1SoIlCX7DoBs1Sv4VgncE+u
	M7W7Z6IfsU+v9KqwLv/I3ahRpadAZb5vxtrvoJO3oI7I13bpyyCzOoi+xFf+2KirGmb7XIhvENN
	oDzB4jnvbmgnM9VFH7+9n9LGRIJsxO1garJAXpxrAckPIKB/e5Ty8UPK3mv07tI/Yh63mQ8e1aO
	9ebZTnqUBQIlL8/OJ7oX7BFc//Q8gQMEAq+ViA8GdQA5EMbbRoDnJjSYjZeCO6JLPEgzMuuxEcx
	60b2P8c8MFjPRg75qlZek//sVV37UHoTsCZyOyNAUfluwUAL/5jMzE2Yb63FFimNeMrrj0uSNUA
	2iCMedHakG8pEB+5QADd9l7gs58M98RRgCK9+jZaH4/qLMDhFbFHq0XwrFTfJ9o4gPVTDcc3ITs
	Otzsz0z5tUjwbyHdxPBNV7o26WOz1LdASaxW0rHWL6QF7ISq+w==
X-Received: by 2002:a05:600c:670e:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bbeb877134mr237315115e9.9.1796723932402;
        Tue, 08 Dec 2026 01:58:52 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm30927630f8f.35.2026.12.08.01.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:51 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Christian Couder <christian.couder@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Toon Claes <toon@iotcl.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 4/4] convert: use size_t for text statistics and ident counts
Date: Tue,  8 Dec 2026 10:58:28 +0100
Message-ID: <6db46b3f11bcb446816ac9e9aa18a24ba503ea13.1796723455.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796723455.git.gitter.spiros@gmail.com>
References: <cover.1793439137.git.gitter.spiros@gmail.com> <cover.1796723455.git.gitter.spiros@gmail.com>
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

gather_stats() counts characters in "unsigned" fields of struct
text_stat, and count_ident() counts "$Id$" markers in an "int". These
are 32 bits wide on the common 64-bit platforms, Linux and macOS
included, while the buffers they scan are measured in a 64-bit size_t,
so a large enough input overflows them. A file with exactly 2^32 lone
LFs, for example, wraps lonelf back to zero, and
will_convert_lf_to_crlf() then decides there is nothing to convert.

Use size_t for the counters, which cannot overflow when they count the
bytes of a buffer held in memory. In ident_to_worktree(), compute the
size hint passed to strbuf_grow() with st_add() and st_mult(), so that
it dies instead of wrapping around.

Triggering this requires more than 4GiB of input, so no test is added.

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 convert.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/convert.c b/convert.c
index ca5594cab0..34fb4ce685 100644
--- a/convert.c
+++ b/convert.c
@@ -36,10 +36,10 @@
 
 struct text_stat {
 	/* NUL, CR, LF and CRLF counts */
-	unsigned nul, lonecr, lonelf, crlf;
+	size_t nul, lonecr, lonelf, crlf;
 
 	/* These are just approximations! */
-	unsigned printable, nonprintable;
+	size_t printable, nonprintable;
 };
 
 static void gather_stats(const char *buf, size_t size, struct text_stat *stats)
@@ -1077,12 +1077,12 @@ static int read_convert_config(const char *var, const char *value,
 	return 0;
 }
 
-static int count_ident(const char *cp, size_t size)
+static size_t count_ident(const char *cp, size_t size)
 {
 	/*
 	 * "$Id: 0000000000000000000000000000000000000000 $" <=> "$Id$"
 	 */
-	int cnt = 0;
+	size_t cnt = 0;
 	char ch;
 
 	while (size) {
@@ -1170,7 +1170,7 @@ static int ident_to_worktree(const char *src, size_t len,
 	struct object_id oid;
 	char *to_free = NULL;
 	const char *dollar, *spc;
-	int cnt;
+	size_t cnt;
 
 	if (!ident)
 		return 0;
@@ -1184,7 +1184,7 @@ static int ident_to_worktree(const char *src, size_t len,
 		to_free = strbuf_detach(buf, NULL);
 	hash_object_file(the_hash_algo, src, len, OBJ_BLOB, &oid);
 
-	strbuf_grow(buf, len + cnt * (the_hash_algo->hexsz + 3));
+	strbuf_grow(buf, st_add(len, st_mult(cnt, the_hash_algo->hexsz + 3)));
 	for (;;) {
 		/* step 1: run to the next '$' */
 		dollar = memchr(src, '$', len);
-- 
2.53.0

