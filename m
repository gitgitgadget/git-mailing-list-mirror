Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682448;
	b=ZrbLEAw47BaJ/+EYAUS4JPiLCQqHD+v2KavOJRI63b8Gr8URVdPD/PNYqxcgIBbhYmHA
	 9UbjCLbJuURa7rovwvO3Cl8EP6pfLCRuzLrhp29rIGpaydPUiK7UwzvAO6Gl4GmCrFYAb
	 1AVMtiQ13AxGOEK2aEDebza2tyB88og5QdayPA0SseGZ64IlFFTtGxZF21WyIODuBahua
	 eG1qDp1hZa+mRtZVIRPRgwoACR0XnzFXKV2yqeA33fG24bR+pcaSKcBYsSQ+Ad88i15hu
	 2EDCagWxSHGBhyYzh14sUUmfCz6x+Q/pYHvjygztgD8VaJ3kkwB5vp6DiMQ+XKeVHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OAELaxFpiFY3wbxgZ4Wx96g8KUUWJt7msA3x5gLXS3Q=;
	b=IjvsrX+x2KrFkMjDKVEKcJY+ubD3CT+kPJY9t+w9SBNLVe1UINWVcJecdlY4aIDgWWEo
	 y/TICLxqkmU50qfXlMPEMFdVnWSUEauYQaYYd6qpZRemph4CmBWpHacF+wVqGZ9Xs9Sqn
	 Qzbw5f5hT7q5LyplMTn5acpp1PJQ5L/kQKW+r3TjIjWuXsayHHA6GOdujLvXs0ClLpNkq
	 TGWlqxHIjjbSfshrUyqUiPBOOhzSpolw2vsSMxahu8Zo8hoXfS9yGnnO7YOXw2ZbC1RSK
	 qzT0V9rKPMeClLnv+mEw0QxnsByYyXqL9V31cbBFmukhYuxJfDk6G65jRFPjIFHjTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRIVs8h+;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B9D606A333
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 12:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B9D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRIVs8h+
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d0db49c8so26365697b3.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 04:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682447; x=1798287247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAELaxFpiFY3wbxgZ4Wx96g8KUUWJt7msA3x5gLXS3Q=;
        b=IRIVs8h+Tsd0Hf0aDFzetuzEx4kBPXS78xdd+4PY38eKSV1f4vFY5KRlnuasvsqk0T
         Ik08t95MP03/utqTSn78yy0z/GNjT5ZpllYqCwtFNwyKODXspym70gEVi3euonnFYSwT
         Eux/hzqxgdIGoEDtC3oNRraeqlFIK3OGRWs7p9m71WdTxaup4L2UVbGIr4ACcPyDfK66
         odDAgc7DId79sfZpNCj6PWB745+pA3DsAZm9jkXWDPntOmxwbdsS3M3N6/Q+jtiCUOEv
         xT+3wqQAfPdIRAGBwrXNBLID9o0X4Eleom/4BoL2hd5rp/el3vnemIMD9TfURk7OeMqJ
         5Zjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682447; x=1798287247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAELaxFpiFY3wbxgZ4Wx96g8KUUWJt7msA3x5gLXS3Q=;
        b=hZBwgbdFwX8uSQ7lCAA1RNyygV/ksC6TYSUsDQH1bYCByIJgkp72sAr1QNXU359i3a
         mrrRw1mBue8/vnX3OPy5mFPHaVfS53UQF1lAj7swAcn02yRocrdvj4mnT7ginL5/EfhB
         jbbioRB8hbOMk36z4qke9FxjE/B2AWWNK9tcFSOldxkW5/PmteOJRleDVGUdQczRZOuw
         /TEyJjY0EejaaKG9Xxq41PFdFghedLtMcq0286Mi3t1HCVCMICypAoB3gjPvYOwilEbm
         Su5A1LM7uEaqleVxytqtOXwHU8/M8Lu0flGDo41w8Mz9gSIpGxmr5ipDeUiCY5cDteZS
         rQ/A==
X-Gm-Message-State: AB4q+uEQ9ZvwMED9xWNmXjZTMJx7IvVFpFkfJ/PGlMK/OemDSA6Df+kt
	eg7n6Pyk9UDQpHvkyqLHnigXT/PqCKfqFSnaE+wWDKmM2yyCS4kOEFy/ch72MrE9
X-Gm-Gg: AZFdTZfQ+4U8QUdszKiEhsaNpwlaKmUGeSRohdMNr5ItpFImG+3YtM3fnS2nPFVtZUX
	8p3ibvTR/WwNrehO635tJ1SGlmhVcSdjuut6T5cmJub0C6+rnPZD75yaQCnXdCqWmeaa5EA4F/a
	kNnG71gLO/DZfS9/IobLzkngnKE4tSl+2GhwbXyKj2WPOMkCEGWSbKQQgichnWoxZ7g8W1uc67Q
	deR3Qmh/kQIgxqekQFYds7Sm6vsrI14dkLWGR9vYUCcEM0qtZF4ZkcmENhsUwsaQHII578eZqJ9
	tkn8/E99oeXllph1VFS2iCKkzw+sfqWwYafV3T2ht45I9CeCEq1LhCsb4nYcVJ3O6g3zWCz5Xy5
	aURhvE60RgOboKfrNRbDz5TQO5YRvc+GAlVOKsyhe0UE97Xje4SpJpXMienoA3fX8MuITendsyp
	AbkV7+bBi8cOPDN0pEA6eNHEEASRcrc8XvgD2Pm0rgqHcVoY5H+8o8o0ZL35HHrt9mPS9Hb3c6/
	moCM+oGa5/mQl2VwcV+Ta2JGU6O/8q6HCCX/XHdjISJ7aujUD0eo2vxq2hMLXOgyOcM9sSzxclW
	oMy7r9QharyKb5NrN8qFVql74n9+JcYoy178PoMnLF7AoJHhFqjcalOXRKfAHXy4A79/3sFLWjj
	uXV1bk/fM3W5DbtyBcgCy0RAIM8JVZ6+tZJLK5W/LIKuf9DtqizW/doaL2TMT
X-Received: by 2002:a05:690c:a20f:20b0:8b7:bca8:b51c with SMTP id 00721157ae682-8b8e3401491mr2642447b3.60.1797682446990;
        Sat, 19 Dec 2026 04:14:06 -0800 (PST)
Received: from jim-pc.. (107-207-214-179.lightspeed.lsvlky.sbcglobal.net. [107.207.214.179])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31feaecsm7813307b3.45.2026.12.19.04.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:14:06 -0800 (PST)
From: Jim Carreer <jim.carreer@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	johannes.schindelin@gmx.de,
	grawity@gmail.com,
	mail@thomasbachem.com,
	Jim Carreer <jim.carreer@gmail.com>
Subject: [PATCH v2 1/2] sideband: use size_t for text lengths
Date: Sat, 19 Dec 2026 07:13:28 -0500
Message-ID: <20261219121330.366956-2-jim.carreer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219121330.366956-1-jim.carreer@gmail.com>
References: <20261213120151.202114-1-jim.carreer@gmail.com>
 <20261219121330.366956-1-jim.carreer@gmail.com>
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

The helpers that sanitize sideband text take its length as an int. That
is fine today, because they never see more than one packet, as the
comment added in 03bcc93769 (sideband.c: remove redundant 'NEEDSWORK'
tag, 2023-12-28) says.

The next patch passes them whole lines, which can span any number of
packets. Use size_t instead.

Assisted-by: Claude Opus 5.5
Signed-off-by: Jim Carreer <jim.carreer@gmail.com>
---

Notes:
    Without this patch, 2/2 would break lines over 2GiB, which work today:
    the length wraps and we die with "Out of memory, realloc failed".

 sideband.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/sideband.c b/sideband.c
index ed6840bf89..ec4cee4b8e 100644
--- a/sideband.c
+++ b/sideband.c
@@ -159,9 +159,10 @@ void list_config_color_sideband_slots(struct string_list *list, const char *pref
 		list_config_item(list, prefix, keywords[i].keyword);
 }
 
-static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
+static size_t handle_ansi_sequence(struct strbuf *dest, const char *src,
+				   size_t n)
 {
-	int i;
+	size_t i;
 
 	/*
 	 * Valid ANSI color sequences are of the form
@@ -226,9 +227,9 @@ static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
 	return 0;
 }
 
-static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
+static void strbuf_add_sanitized(struct strbuf *dest, const char *src, size_t n)
 {
-	int i;
+	size_t i;
 
 	if ((allow_control_characters & ALLOW_ALL_CONTROL_CHARACTERS)) {
 		strbuf_add(dest, src, n);
@@ -254,13 +255,9 @@ static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
  * Optionally highlight one keyword in remote output if it appears at the start
  * of the line. This should be called for a single line only, which is
  * passed as the first N characters of the SRC array.
- *
- * It is fine to use "int n" here instead of "size_t n" as all calls to this
- * function pass an 'int' parameter. Additionally, the buffer involved in
- * storing these 'int' values takes input from a packet via the pkt-line
- * interface, which is capable of transferring only 64kB at a time.
  */
-static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
+static void maybe_colorize_sideband(struct strbuf *dest, const char *src,
+				    size_t n)
 {
 	int i;
 
@@ -277,7 +274,7 @@ static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
 
 	for (i = 0; i < ARRAY_SIZE(keywords); i++) {
 		struct keyword_entry *p = keywords + i;
-		int len = strlen(p->keyword);
+		size_t len = strlen(p->keyword);
 
 		if (n < len)
 			continue;
@@ -375,7 +372,7 @@ int demultiplex_sideband(const char *me, int status,
 		 * write(2) to ensure inter-process atomicity.
 		 */
 		while ((brk = strpbrk(b, "\n\r"))) {
-			int linelen = brk - b;
+			size_t linelen = brk - b;
 
 			/*
 			 * For message across packet boundary, there would have
