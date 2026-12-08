Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723929;
	b=DEOWe2i/QKzifqyGZIUyKZZeMJWJIbJWjSdYO1/9wjefLgO7yYRUJ7eFxjzHWbeqalzQ
	 nFREqGqX/aX1IMk5x6lRQIrM//ZOenqrwBUn61uTZoMfTVlbEdrrFLWzTt9szlSGDXv7l
	 Yss1IeR4/seXLk7ouwCrIcaaPqdRu4aejy3SGqaN7Zim4uVLjGQUzGl1XTjI7t0TSCf27
	 Bh+P0c5aCjOOpTa+CuDGrtHbRYhTEPxphX2YjkNHmWtvSN8vOItMwsxwnASUfawMHzQs7
	 nGkujLjc9Y2yE6OtvfJSckIzy7DLrugFK9m98GdsL08NR3bdhfQnXzjYWZga6QK+8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J4ya+GWgczhsdRTja4/7rR5F+HiRxrSacRrYC5mkpqo=;
	b=YNXrgG20lLeCezTOwL+BMp8XrkGoTwLmqN/F7O1w3pv8PokHx+PWYgssYqCEjUozdOc8
	 86dk/AKx7r2D47pO7oenCJamDuzsca1UzN7nj4/ofgSjRTx1rcEt1eTIul4UVvLDFnF4C
	 K+NfBqT4Ujn2mHSkMZsjtqXZToiXngL5WiX5oLT8m+jWXUgsz6rhklhhNSD5K0zqOWVsX
	 y/FiVmvCqWVQ9tyXG2+fYoCtLoDTH6kGadSrtgqG3sdVZOGKZhZsJ8M8eTai3FStYvqGB
	 emYX9ES9yw63nVHPdrQwO2R/pZ3uxZ2yVqeHgTC5MgdbHCMdvX2SGrBDUVSu2pyFooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvmLeC3T;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D86606A687
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D86606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvmLeC3T
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4409299f8f.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723926; x=1797328726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4ya+GWgczhsdRTja4/7rR5F+HiRxrSacRrYC5mkpqo=;
        b=JvmLeC3TEpx1hFTbUKBvxbkadFZbP7ruEZ8t2sRXZ0Zvz3YMZFq6Jje+ShL98ssJre
         nKXV6p+HnOS0K/s3urs3xeEdBTalFOLTnGSwjPK83th2QcR7CaGBxXyp0Vo2aZk7EjCT
         iySU73Eg8XUEWvtTsgdSFR5V2C87xJB5oGif2ZGrMl9WISXnDEbuAOf/xuSz5Lphcl3B
         kPKuIV/cubV5BF50nqZN5WPlDFtJsNvhPYe0cMzx60d0KWLePQ72hwxJHYDt9v1WNCZ3
         qggO4qeniLz/1eC22/bjfD2Y89+qsT3L76tGQnMHL9ctc5aXJRbQzUtIGRis7fFHkK4n
         0Ifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723926; x=1797328726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4ya+GWgczhsdRTja4/7rR5F+HiRxrSacRrYC5mkpqo=;
        b=O83Em74OrHrzwOwxr+DdY323xd+ZLQhvpsnpFYA7rgI6o4CirKR0CUqp02xgWsE1Q1
         0cslU9WukF6nytAFrCWS/pUj6nZ6ODl/olaoEusMaO4Z+UGuFpiKGpYa6BmmX2eua/h+
         fGijTnupwwQJhJRMW6E2/1uzUM87uojoN9gnOvjtFptm/ap5nFxnslJEGFYOGp2st9sR
         ICDrOJb5rOpsVMgQuDXqxCyOVYOQOgAG0NW+0p9nETbXSkLGFmGsBmnneGw7TRZC+onm
         1UtSb0GJcJDZ6AVm0Vf8soyxErmDQ5NMw4Q/c9J0dOv2xXBsdJlaThTi3y2c+spFla+z
         HO2A==
X-Gm-Message-State: AB4q+uGQwRQEmBs1ekaod9T5ak7Rdya1EVMuno7teMecTk8YhMWT3U9s
	nac4PPxjnHCJxb7WV+q9CmfIXe9OA5O9of2WAVUu+ayTRuZMQ6n7kOywk8L4ow==
X-Gm-Gg: AZFdTZdSzSdJmRjsT0CSiUiIMYw1liK2LXfJThicsO3E4HF+S02R9qHTeNceFhRIwjL
	T9tGUe7u5KzkhZfCGRVHK1h0ywoJjBBDUCDjgFIZAFmjbNeY1OqstY+nS9BhtGWPEdNLP66qX5s
	7p7oXoctTc3Kl/7MG4xizpSuH/4w0pITEAYiSMIx+uwzjYctaNqwNdOYYmwSsgVGjvpQGT5b2Gs
	kcVXE0AyxTDGgapQihCruz/1XayFuX4muSKqPiaF1cv2QNAfD/yl57bXZ4uTv02E4jZJsb4aHN3
	z6IvL/4CTL9HGqoIp7I5aLHnDkGwalosMuo7DYzlKSCZcTwJaTqOvp6F7K6OpaPPWOlN9MuvkQi
	/u1orP/+JOd9YFFhzrWqC1yFTANAE3AkwInPFIpQyETw9l3vTqgEoF0KLNldIlZWJD9sSkwuwiF
	ixf3IPf8wxaYvInh0xUvPGaUKwvLxk8Jb2WSdlDakVXk6ppychwkksN/iBPkjOYRxZcfev01D1s
	EsegnarCUB1+vpPFH+QSYoSzwLEc7TkOO951D3pgYH3dx3Hf2FabkIKZQDHg+tQR3gv4ou3SGxt
	d1oE4c1qsZZ3gep745W5lJaQ9R0E5t/7S36MkVR1WG0t5gYzZQ==
X-Received: by 2002:a5d:4389:0:b0:4a6:b87:d7a1 with SMTP id ffacd0b85a97d-4d1ec9188edmr20909734f8f.49.1796723926419;
        Tue, 08 Dec 2026 01:58:46 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm30927630f8f.35.2026.12.08.01.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:45 -0800 (PST)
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
Subject: [PATCH v4 2/4] diff: use size_t for the allocation size of word-diff buffers
Date: Tue,  8 Dec 2026 10:58:26 +0100
Message-ID: <7314b20a228aba2f9d4a7d246ff674d2e0732301.1796723455.git.gitter.spiros@gmail.com>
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

Since 3c7a31204f (xdiff: use size_t for buffer sizes, 2026-09-30) the
size of an mmfile_t is a size_t, but the word-diff code still grows
these buffers with ALLOC_GROW() using an "unsigned long" (in struct
diff_words_buffer) or a "long" (in diff_words_fill()) for the
allocated size.

Where "long" is 32 bits wide while size_t is wider, this is a real
problem in diff_words_fill(). It writes every word followed by a
newline, so its output can be about twice as large as its input, which
MAX_XDIFF_SIZE limits to just under 1GiB. alloc_nr() computes
(alloc + 16) * 3 / 2 in the type of "alloc", so a signed 32-bit "long"
overflows once the buffer grows past about 680MiB. That is undefined
behavior, and in practice a negative size that REALLOC_ARRAY() turns
into a huge allocation request and a die().

In diff_words_append() nothing overflows, but "alloc" there tracks the
allocation behind "text", so it should have the same type as
text.size.

Use size_t for both.

Helped-by: Christian Couder <christian.couder@gmail.com>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 diff.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/diff.c b/diff.c
index 6f92c97c17..7712af67a2 100644
--- a/diff.c
+++ b/diff.c
@@ -1959,7 +1959,7 @@ static void emit_rewrite_diff(const char *name_a,
 
 struct diff_words_buffer {
 	mmfile_t text;
-	unsigned long alloc;
+	size_t alloc;
 	struct diff_words_orig {
 		const char *begin, *end;
 	} *orig;
@@ -2192,7 +2192,7 @@ static void diff_words_fill(struct diff_words_buffer *buffer, mmfile_t *out,
 		regex_t *word_regex)
 {
 	int i, j;
-	long alloc = 0;
+	size_t alloc = 0;
 
 	out->size = 0;
 	out->ptr = NULL;
-- 
2.53.0

