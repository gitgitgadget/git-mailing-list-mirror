Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163320;
	b=TWfbBuYeIrJ6SzZyZeOJpmHeabrXtBUlDWqy2sbIlWP5Y3B0dHo+anXIcm5WKiQNsMiI
	 yEo4rq0E4cXtVOoHqGk0sPu1zYvARlBYRPC2mikxyOdhivRZv8xpao8hy02Y0GwvmMPaX
	 0QcCbjvVGg03LQNHdClXrgjlcv/vnWZbM6n7gf/DrFlmpdbHqEAU9QPz4i+RC78Pc39bU
	 CRNH6x8ZP+8r8quLsKgDaa9CI0t3vM7hEhmDZJURnQedfyFUqirShtDKFlas3Or9zCOCl
	 M/h5tNs56xzkxJsIB3k6FRvFFYOR/9dkZXqgIw90ck06gtyh58iSkOZmrc24xj4RTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NyNdCx7J8yn3flL+6ONIwD4NrLD48bM9veioSK21OUE=;
	b=2IgRXx2K25RhQo7lDyNXq51iXOVxyxAvDZoENyw/0i+J8gF3nuNWi74/cn0dFpLLj9BJ
	 6rb54MWDd/voYn4/AptBNHK0Tw01Xqq0wmQ/zysOr96xWS69pzu1MmUSaa5TqzbSlcBql
	 M80NSB6QvRWMuwv6yvaQFKp/EgJQS+owRLD1KW3wsKFe3w6WLBHOjplY7f2+z2xQIgVSx
	 yO0Pm7kYX/Pru0tRO0KdNd6h9bINzshUeaeZe2ZEeHvK6Izf8JDcAXONQTOwrS8kP5a0Y
	 8doRnMW7SHqgoDP1Wf+dPtyl+KQn76PP2eL2BglEVTrFfm5kVDWlC7abQDcNbsuWRrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQbbhgo1;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51560606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51560606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQbbhgo1
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so1972065d50.2
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797163319; x=1797768119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyNdCx7J8yn3flL+6ONIwD4NrLD48bM9veioSK21OUE=;
        b=ZQbbhgo1aGHbQ6mHRLT8ectFqwbAdHfz4ezX7glJTW0PnwrclavAtX0OFJD+Br6Vu/
         vCfRhjftiNJe9pGkDZWsLpAO7e9zy/g80lfC4Pqv6Du2VRugFRjLtFzbbgHFI8G9SNBs
         YZfB8QYzvKWBqM0W6w9YkHJ+5T9lnhBBc1MBrYXEViTUt9J2ghGYVJV09xeZ8JED9Bu2
         0N4A3gsfY7Vlrf9caaElEqt6CJOh6jvZZGBdVZEJ0Fcr+Vf77hr6CKLH+ml7OlWyoSxa
         tm/HeQeVA7fgyY2EcT2XHXTUPc/n96nZdScNFA/j22y8zQN8GZSiUG4iuTTKskgL1Rm5
         U+cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163319; x=1797768119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyNdCx7J8yn3flL+6ONIwD4NrLD48bM9veioSK21OUE=;
        b=OR3VWCx3nn5WqzB6ok6XQHJs4ddmsEI9Jo907Y/5760XEV+1sayXXOChhpJZ7rN4Le
         ul5hIZl+4VIXYugA0ffmOCFM2hcakF35gVqHhk5ZnFvKHcVoiqqBSFbVWDy8U5NMNptP
         do/PBxA79USEr9qofNgkfvkoc9mXNoANXO/VFddtpk61HdAwT4lmbdPk7f2gDhTSAjtG
         KZLz8Ka3vTohHtBK6DIlFCVTCJF8fqIY5BCE5caYbpSjqzN/3zwrw2E4FjblyqwdCB9d
         uJBue4P+O4lVoJOf97zUs8heuuvDXVcRVAWYq3s/vmX+yaii/QBybmwlfhkJYDPafZa8
         fDhw==
X-Gm-Message-State: AB4q+uFSD2pRKUFpoFn79mQKMaoJniG1JxJYwQTgVoGuCnHACodKFkSY
	07A+Qd5QIbO/dn/Z98lQ1LYR3dz7qOUMotBvBYAOQHRu6dpYuf3ptGY1kHEoHF0W
X-Gm-Gg: AZFdTZfBU7TQOHRyJN7bqsOwvNzbblTvy4xh8wRfmX4aL5rbPUdVpGSBknTlPGzkYzd
	+RH/diC1BxWEUxAs0lS0RaWKnX1jv6MIwEEN7Qe6wOMERnaBgUQd7Rngy0OMFoThL1qZOPw+qXb
	AtDvgXreQc3tyFsJz5yScEiG162FQ3qopI/8hfVQCPfX6xB/RQ94TAQrLKDwkRQAQMDbnIayk0A
	PxHngvVpwXoXgmpzJlT6V590ra3FdXumcHWc9YF+NkiJTFfdxI6DlDo9dn0QvTR/S1jCabpfWtI
	kaBL0Vjvt9RLiB2GVLbCGMDQtzRUvNnlH9JNGuKIU9iCM9dGFpH1+Og+2cYvnAbnCL/HEoUQJLY
	N+q4pNfPsXtNXFA4ahW+E9XmfZYYDhtR6XwDm8XKVBGSDAJOLTZXfZp2lmZv7njKV/XOK0mm7Up
	cdUW5f6Ctzc5dIyDCULbG9TeVuRJGYB9eCDAvoraGPGXrbmkuC3xHKGuPxJXBQCn4/QD/hiUrGi
	rM6QNqV/z/2pMNyeEVy/RY0LjWIGbegKJPhKaODK8XAyBEm/+0GmZVO7oATEWDF6zMNVulD9ZJR
	IaWShzLCOL4sA313tOKfA20KES3xHPS/Sd0LgooCLFcwR/yqOXYOrw3dAQAM891qBYxyryGIWD1
	sjS/lvy8UhgBVEA0EbQVUkOgNVV3YIQvqZ0+IPrI=
X-Received: by 2002:a05:690e:13cf:b0:67b:dc7f:beec with SMTP id 956f58d0204a3-680644e9e20mr1444521d50.75.1797163319036;
        Sun, 13 Dec 2026 04:01:59 -0800 (PST)
Received: from jim-pc.. (107-207-214-179.lightspeed.lsvlky.sbcglobal.net. [107.207.214.179])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6806965d9e8sm1471864d50.10.2026.12.13.04.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:01:58 -0800 (PST)
From: jim <jim.carreer@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
	=?UTF-8?q?Mantas=20Mikul=C4=97nas?= <grawity@gmail.com>,
	Thomas Bachem <mail@thomasbachem.com>,
	jim <jim.carreer@gmail.com>
Subject: [PATCH] sideband: sanitize split lines as a whole
Date: Sun, 13 Dec 2026 07:01:49 -0500
Message-ID: <20261213120151.202114-1-jim.carreer@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The sender of sideband messages cuts its output into packets without
regard for their content; receive-pack, for instance, relays hook
output in 128-byte reads. demultiplex_sideband() sanitizes each packet
on its own, so an ANSI color sequence that straddles a packet boundary
is not recognized: the ESC at the end of the first packet is shown as
"^[", and the rest of the sequence as plain text.

The start of a line that is not yet terminated is already held back in
"scratch" until the rest of the line arrives, but in sanitized form.
Keep it raw instead, and sanitize the whole line once it is terminated,
or before anything else shows "scratch" (a remote error, a flush or
EOF). A line that is complete within one packet is still sanitized in
place, without copying.

Since a line can now be longer than a packet, which the "int n" taken
by the helpers relied on it not to be, take its length as size_t
instead, as 59a255aef0 (sideband: do not read beyond the end of input,
2018-08-18) already suggested, and drop the comment that explained why
int was enough.

Keyword highlighting sees whole lines too: a keyword at the start of a
packet that continues a line is no longer highlighted, and a keyword
split across packets now is.

Assisted-by: Claude Opus 5.5
Signed-off-by: jim <jim.carreer@gmail.com>
---
 sideband.c                          | 84 +++++++++++++++++++----------
 t/t0070-fundamental.sh              | 66 +++++++++++++++++++++++
 t/t5409-colorize-remote-messages.sh | 12 +++++
 3 files changed, 133 insertions(+), 29 deletions(-)

diff --git a/sideband.c b/sideband.c
index ed6840bf89..c8a4b33c13 100644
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
@@ -253,14 +254,11 @@ static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
 /*
  * Optionally highlight one keyword in remote output if it appears at the start
  * of the line. This should be called for a single line only, which is
- * passed as the first N characters of the SRC array.
- *
- * It is fine to use "int n" here instead of "size_t n" as all calls to this
- * function pass an 'int' parameter. Additionally, the buffer involved in
- * storing these 'int' values takes input from a packet via the pkt-line
- * interface, which is capable of transferring only 64kB at a time.
+ * passed as the first N characters of the SRC array. A line may span
+ * several packets, so N is not bounded by the size of a packet.
  */
-static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
+static void maybe_colorize_sideband(struct strbuf *dest, const char *src,
+				    size_t n)
 {
 	int i;
 
@@ -277,7 +275,7 @@ static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
 
 	for (i = 0; i < ARRAY_SIZE(keywords); i++) {
 		struct keyword_entry *p = keywords + i;
-		int len = strlen(p->keyword);
+		size_t len = strlen(p->keyword);
 
 		if (n < len)
 			continue;
@@ -307,6 +305,24 @@ static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
 #define ANSI_PREFIX "\033[K"
 #define DUMB_SUFFIX "        "
 
+/*
+ * Between calls of demultiplex_sideband(), "scratch" holds the raw text of
+ * a line that is not yet terminated, as received: an escape sequence may be
+ * split across packets, so it is only judged once the whole line is seen.
+ * Sanitize it (and prepend the prefix) before it is shown in any other way.
+ */
+static void finish_partial_line(struct strbuf *scratch, const char *prefix)
+{
+	struct strbuf raw = STRBUF_INIT;
+
+	if (!scratch->len)
+		return;
+	strbuf_swap(&raw, scratch);
+	strbuf_addstr(scratch, prefix);
+	maybe_colorize_sideband(scratch, raw.buf, raw.len);
+	strbuf_release(&raw);
+}
+
 int demultiplex_sideband(const char *me, int status,
 			 char *buf, int len,
 			 int die_on_error,
@@ -328,6 +344,7 @@ int demultiplex_sideband(const char *me, int status,
 	}
 
 	if (status == PACKET_READ_EOF) {
+		finish_partial_line(scratch, prefix);
 		strbuf_addf(scratch,
 			    "%s%s: unexpected disconnect while reading sideband packet",
 			    scratch->len ? "\n" : "", me);
@@ -339,6 +356,7 @@ int demultiplex_sideband(const char *me, int status,
 		BUG("negative length on non-eof packet read");
 
 	if (len == 0) {
+		finish_partial_line(scratch, prefix);
 		if (status == PACKET_READ_NORMAL) {
 			strbuf_addf(scratch,
 				    "%s%s: protocol error: missing sideband designator",
@@ -354,6 +372,9 @@ int demultiplex_sideband(const char *me, int status,
 	band = buf[0] & 0xff;
 	buf[len] = '\0';
 	len--;
+	/* Any band but data and progress shows "scratch" below. */
+	if (band != 1 && band != 2)
+		finish_partial_line(scratch, prefix);
 	switch (band) {
 	case 3:
 		if (die_on_error)
@@ -373,23 +394,31 @@ int demultiplex_sideband(const char *me, int status,
 		 * The output is accumulated in a buffer and
 		 * each line is printed to stderr using
 		 * write(2) to ensure inter-process atomicity.
+		 *
+		 * A line may span several packets. Its start is kept,
+		 * unprocessed, in "scratch" until its end arrives, so that
+		 * a control sequence split across a packet boundary is
+		 * judged whole instead of being masked as a stray ESC, and
+		 * keywords are only highlighted at the real start of a line.
 		 */
 		while ((brk = strpbrk(b, "\n\r"))) {
-			int linelen = brk - b;
+			struct strbuf joined = STRBUF_INIT;
+			const char *line = b;
+			size_t linelen = brk - b;
 
 			/*
-			 * For message across packet boundary, there would have
-			 * a nonempty "scratch" buffer from last call of this
-			 * function, and there may have a leading CR/LF in "buf".
-			 * For this case we should add a clear-to-eol suffix to
-			 * clean leftover letters we previously have written on
-			 * the same line.
+			 * Only the first line in this packet can have started
+			 * in an earlier one: join it to the start kept in
+			 * "scratch". Any other line is used in place.
 			 */
-			if (scratch->len && !linelen)
-				strbuf_addstr(scratch, suffix);
+			if (scratch->len) {
+				strbuf_add(scratch, b, linelen);
+				strbuf_swap(&joined, scratch);
+				line = joined.buf;
+				linelen = joined.len;
+			}
 
-			if (!scratch->len)
-				strbuf_addstr(scratch, prefix);
+			strbuf_addstr(scratch, prefix);
 
 			/*
 			 * A use case that we should not add clear-to-eol suffix
@@ -403,22 +432,19 @@ int demultiplex_sideband(const char *me, int status,
 			 * suffix to this single line break.
 			 */
 			if (linelen > 0) {
-				maybe_colorize_sideband(scratch, b, linelen);
+				maybe_colorize_sideband(scratch, line, linelen);
 				strbuf_addstr(scratch, suffix);
 			}
 
 			strbuf_addch(scratch, *brk);
 			write_in_full(2, scratch->buf, scratch->len);
 			strbuf_reset(scratch);
+			strbuf_release(&joined);
 
 			b = brk + 1;
 		}
 
-		if (*b) {
-			if (!scratch->len)
-				strbuf_addstr(scratch, prefix);
-			maybe_colorize_sideband(scratch, b, strlen(b));
-		}
+		strbuf_addstr(scratch, b);
 		return 0;
 	case 1:
 		*sideband_type = SIDEBAND_PRIMARY;
diff --git a/t/t0070-fundamental.sh b/t/t0070-fundamental.sh
index 8f573c2a0e..027ca7ce4f 100755
--- a/t/t0070-fundamental.sh
+++ b/t/t0070-fundamental.sh
@@ -36,6 +36,72 @@ test_expect_success 'incomplete sideband messages are reassembled' '
 	test_grep "Hello, world" err
 '
 
+test_expect_success 'color sequence split across sideband packets is kept' '
+	test-tool pkt-line pack "$(printf "\002A \033")" \
+		"$(printf "\002[31mB\033[m")$LF" 0000 >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A \033[31mB\033[m        \n" >expect &&
+	test_cmp expect err
+'
+
+test_expect_success 'joined, whole and partial sideband lines in one packet' '
+	test-tool pkt-line pack "$(printf "\002A \033")" \
+		"$(printf "\002[31mB\033[m\nC \033[32mD\033[m\n\nE \033")" \
+		"$(printf "\002[33mF\033[m\r")" 0000 >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A \033[31mB\033[m        \n" >expect &&
+	printf "remote: C \033[32mD\033[m        \n" >>expect &&
+	printf "remote: \n" >>expect &&
+	printf "remote: E \033[33mF\033[m        \r" >>expect &&
+	test_cmp expect err
+'
+
+test_expect_success 'other sequence split across sideband packets is masked' '
+	test-tool pkt-line pack "$(printf "\002A \033")" \
+		"$(printf "\002]0;x\007")$LF" 0000 >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A ^[]0;x^G        \n" >expect &&
+	test_cmp expect err
+'
+
+test_expect_success 'partial sideband line is sanitized before anything else is shown' '
+	test-tool pkt-line pack "$(printf "\002A \033")" \
+		"$(printf "\003boom")" >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A ^[\nremote: boom\n" >expect &&
+	test_cmp expect err &&
+
+	test-tool pkt-line pack "$(printf "\002A \033")" 0000 >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A ^[\n" >expect &&
+	test_cmp expect err &&
+
+	test-tool pkt-line pack "$(printf "\002A \033")" >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: A ^[\nsideband: unexpected disconnect while reading sideband packet\n" >expect &&
+	test_cmp expect err
+'
+
+test_expect_success 'packet reader keeps a color sequence split around payload' '
+	test-tool pkt-line pack "$(printf "\002A \033")" "$(printf "\001data")" \
+		"$(printf "\002[31mB\033[m")$LF" 0000 >input &&
+	test-tool pkt-line unpack-sideband --reader-use-sideband <input >out 2>err &&
+	printf "data" >expect-out &&
+	printf "remote: A \033[31mB\033[m        \n" >expect-err &&
+	test_cmp expect-out out &&
+	test_cmp expect-err err
+'
+
+test_expect_success 'keyword is highlighted only at the start of a line' '
+	test_config_global color.remote always &&
+	test-tool pkt-line pack "$(printf "\002ab")" "$(printf "\002error: x")$LF" \
+		"$(printf "\002err")" "$(printf "\002or: y")$LF" 0000 >input &&
+	test-tool pkt-line receive-sideband <input 2>err &&
+	printf "remote: aberror: x        \n" >expect &&
+	printf "remote: \033[1;31merror\033[m: y        \n" >>expect &&
+	test_cmp expect err
+'
+
 test_expect_success 'eof on sideband message is reported' '
 	printf 1234 >input &&
 	test-tool pkt-line receive-sideband <input 2>err &&
diff --git a/t/t5409-colorize-remote-messages.sh b/t/t5409-colorize-remote-messages.sh
index 6117579eb1..e6e3d66424 100755
--- a/t/t5409-colorize-remote-messages.sh
+++ b/t/t5409-colorize-remote-messages.sh
@@ -215,4 +215,16 @@ test_expect_success 'unrecognized keywords in allowControlCharacters are skipped
 	test_grep ! "\\^\\[\\[K" decoded
 '
 
+test_expect_success 'color sequence split by hook output relay' '
+	# receive-pack relays hook output in 128-byte reads: put an
+	# ESC at offset 126, so the sequence spans two packets.
+	test_hook --clobber pre-receive <<-\EOF &&
+	printf "%0126d\\033[31mred\\033[m\\n" 0
+	EOF
+	git --git-dir child/.git push -f origin HEAD:refs/heads/split 2>stderr &&
+	test_decode_color <stderr >decoded &&
+	test_grep "<RED>red<RESET>" decoded &&
+	test_grep ! "\\^\\[" stderr
+'
+
 test_done
-- 
2.43.0

