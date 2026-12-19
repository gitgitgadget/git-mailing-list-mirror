Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682449;
	b=GtsuHF6fzec27MNeMKveJfPbRYdrqY1ejoAD0WheC4/mga20Q+Wy5ARG6hSj6TsBn/2G
	 Gp5zx49voPmrUgjBYEi7XDyjTiQ6j8odWUCetF/osUXyYLwXYRU5TxZqHe6Eti2KU4X3m
	 Rg4ybcwb0snfWPVIGc9d3+Go4h9LOaT2dIS0wT5NPyeqTAs7gXC3kP0kvmG0J3Y2NkT0z
	 aW1uI5kdOjcTqJPNJZDEDm/wpNZsGq1MKWmH9ECsSYfrzk5DyswwpG5OY48qE8Mjd074E
	 Ni4S6mNnS0DKe7Q6b9ubEn5DFa5PbKVUGX2hL6n5H5IAL3O+99749n26PjppWful3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1uFffTzqFdrJ87LxebBehCt5sLKPre3VVToylWTHcs8=;
	b=ggbIdFDZuhY28a5S681WbtyxzBmcRi5aEm6LzkDaUK+93CKPh/+5X2gzhost4r3lR3ZK
	 6hy/bx/oylkZzMqbzXyiZ1kMVbkoHDrZ9UhZm9QyqHrU9+tG2u0Tlgeakz+5Nz5LK6MDG
	 mgtwIh4LbUShvtAV90jHaqQOV5pzSu0rvkKdMCkb5Udjm3J243Fkgcj+mFSrXPdDt1gZ0
	 8WHyKGLnfcgVqfcGYVJtCnytHL1m23UyxGnmW2KInXT+kFU4zsfKujO2cS5bIiYt3v7mY
	 BHDuYnGh1VqHNvn/EwlYTC+/2/M2CpLnf/36fgUPsuEhCtS1+EO3YuE8S4+9q7+06RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWfhLHHJ;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00602606A680
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 12:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00602606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWfhLHHJ
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68025ff7ea2so2233812d50.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 04:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682448; x=1798287248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uFffTzqFdrJ87LxebBehCt5sLKPre3VVToylWTHcs8=;
        b=HWfhLHHJySjq2KpS5gb0CtAkCuLFJUnZNpKn4N3VF6Hm4FX9Lsbl6bxto61IEARhc5
         ufFJL94l2h6JO3p9FIx1asuY/4kaoAWfGpQm//RfV5YuWAWI2Ib6pKillMTl25RKBHLz
         Vc6mpRYo6UMHLUzm2wfiDRsHawnHLLez5rwX+AYPrfx+M7cDAlvNkF3paVHbdyuLaBe3
         6PXZpryEYnc/RT0R2p7J4JRhYYoTEehou2i+yrxucr9iPKWaXpVIxASqIyEFKSaOSc43
         U5hyyM2/oE17xwa4L+CFYOUAH8vmrrOrIDW1+4Me3qgYUROsqK39C/qzAi4sXJQlfAOB
         hESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682448; x=1798287248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uFffTzqFdrJ87LxebBehCt5sLKPre3VVToylWTHcs8=;
        b=PczftYiqh/fvvb08WTvgWP7fQuBq1tsIYazBvhxurHZ/OY5fmi4YuIY0kV+35BqCYP
         DeUlBayxv21tBl6BiX8NlX1gBFJCo2Sn9j6tga2EEk2j60vKTyEgWgTaDh5EQlL+86kZ
         6pL4VAKeBl9GXQG/Dr1XvGiG+aBz0giWz0OzMjY9ozdSY8hsjo5qrDT0N8Fku1mr0MgU
         uex20SKgcxry1akDJnKgrd69+VaNgiSY8gmgdA9cWZ/FA1FXZfBinYj/eBK5UuRKY2PK
         L+fnfAJcTKqWDe5UNp5ZP1Lo8uliZ4/VC1eul288D+TIvMOm4rX5FgOLuMzA18pi4qFe
         pvOQ==
X-Gm-Message-State: AB4q+uFh2vMSBDe0XPeo8scjFxPLkP/ZC76G/UAULcAmNOwkrkZ1Wn+s
	Bfw3X/y+ozdQZ7DYFUbH6PCqBfBbbaW3cn/pVd91mSFJ7iohvJ2JNcwkITpaobYZ
X-Gm-Gg: AZFdTZfvjVYK1hXy3ctkpW/Jb9DiwsIP1rGgZQw3zL4api40bDZ/Esc2rWP/3k3A/7a
	d8GqqyggqCFm0Cd05lVZJn7GZHiM3qzlsk04cAvqiyG1C3MQqps696//PAnctGWs8GHe0Aui1kI
	yFHBRHMCVd1SjT+TyMWuBfKuO8DbvPXYrAtfV9QwVOSW1lAa7dQBZM6y8DQbSJr1rHTmouPKG0D
	71oL3m4W2s84mKNvkzeNmLtkk1J7yUq6LNJELQiUd25g7morie8t9us/TMKHbeN8RD8XaoHEVBO
	mwSFUIVmAZLbymhI/dS5exa+Tg1yZl5VbnuisKYiN3Jqfx25pE9Sbr5xkbE0SV44MWoifT4EDkW
	PLn3xQu1e2w7qx8enhlgy95NL8uS159N9iKk5KlRaQc8QqNm2iENupXpl0VE8HC9EitqbX8r3Yp
	m55deYVyOJzN2I+FxMUnIBW1EVWYgMqFEKK1+LZzx1k1QepDz+XXqsUIHfSIjIDYLO8IViEY7E9
	zRfSfN1m1f64tvxJ7IVGj6/nd4hFZg802zI+IaFock5oe9WXkd5AgpMxOTszVaIy108BLiaIUmp
	nOs6/+ytngDl/r40sqT8+snqTJC/Q5bqKWM/p/sN9EJITjVndrJfAp6RXynBI5oiuxYGZ72H2De
	zgOfGFvKfS0PoFBGirMpqkICyf5w1pEY3YOpId9X0Eaq5kYMP0NnLR3hPdsMF
X-Received: by 2002:a05:690e:4846:b0:680:c47b:dc2a with SMTP id 956f58d0204a3-681d9f37e4bmr232730d50.123.1797682447923;
        Sat, 19 Dec 2026 04:14:07 -0800 (PST)
Received: from jim-pc.. (107-207-214-179.lightspeed.lsvlky.sbcglobal.net. [107.207.214.179])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31feaecsm7813307b3.45.2026.12.19.04.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:14:07 -0800 (PST)
From: Jim Carreer <jim.carreer@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	johannes.schindelin@gmx.de,
	grawity@gmail.com,
	mail@thomasbachem.com,
	Jim Carreer <jim.carreer@gmail.com>
Subject: [PATCH v2 2/2] sideband: sanitize split lines as a whole
Date: Sat, 19 Dec 2026 07:13:29 -0500
Message-ID: <20261219121330.366956-3-jim.carreer@gmail.com>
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

Sideband messages are sanitized one packet at a time. When a color
sequence is split between two packets, neither half is recognized, and
the user sees "^[" followed by the rest of the sequence. Hook output is
prone to this, because receive-pack relays it in 128-byte reads.

We already hold back an unfinished line in "scratch", but sanitize it
first. Hold back the raw text instead, and sanitize the line once it is
complete, or has to be shown anyway (errors etc ...). Single packet 
lines are still handled without making an extra copy. 

This also means that keywords like "error" are highlighted only at the
real start of a line, even when they are split between packets.

Assisted-by: Claude Opus 5.5
Signed-off-by: Jim Carreer <jim.carreer@gmail.com>
---
 sideband.c                          | 65 +++++++++++++++++++++-------
 t/t0070-fundamental.sh              | 66 +++++++++++++++++++++++++++++
 t/t5409-colorize-remote-messages.sh | 12 ++++++
 3 files changed, 127 insertions(+), 16 deletions(-)

diff --git a/sideband.c b/sideband.c
index ec4cee4b8e..e39eb4de25 100644
--- a/sideband.c
+++ b/sideband.c
@@ -304,6 +304,24 @@ static void maybe_colorize_sideband(struct strbuf *dest, const char *src,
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
@@ -325,6 +343,7 @@ int demultiplex_sideband(const char *me, int status,
 	}
 
 	if (status == PACKET_READ_EOF) {
+		finish_partial_line(scratch, prefix);
 		strbuf_addf(scratch,
 			    "%s%s: unexpected disconnect while reading sideband packet",
 			    scratch->len ? "\n" : "", me);
@@ -336,6 +355,7 @@ int demultiplex_sideband(const char *me, int status,
 		BUG("negative length on non-eof packet read");
 
 	if (len == 0) {
+		finish_partial_line(scratch, prefix);
 		if (status == PACKET_READ_NORMAL) {
 			strbuf_addf(scratch,
 				    "%s%s: protocol error: missing sideband designator",
@@ -351,6 +371,13 @@ int demultiplex_sideband(const char *me, int status,
 	band = buf[0] & 0xff;
 	buf[len] = '\0';
 	len--;
+	/*
+	 * Data (band 1) is never colorized and progress (band 2) manages
+	 * "scratch" itself; for any other band, act as if the line had not
+	 * been held back.
+	 */
+	if (band != 1 && band != 2)
+		finish_partial_line(scratch, prefix);
 	switch (band) {
 	case 3:
 		if (die_on_error)
@@ -370,23 +397,31 @@ int demultiplex_sideband(const char *me, int status,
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
+			struct strbuf joined = STRBUF_INIT;
+			const char *line = b;
 			size_t linelen = brk - b;
 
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
@@ -400,22 +435,20 @@ int demultiplex_sideband(const char *me, int status,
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
+		if (*b)
+			strbuf_addstr(scratch, b);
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
