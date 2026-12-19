Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682447;
	b=uPus1b2pAMJKN0byE9+e9KatcYDSLzqLm2YsARtZUp4c30O8lTVTleK/bi8UfW6dsJ3p
	 SnDhTxSpDNoms9XSxNOmsdLY/reWult8ivXJzeD+tE5wzzCsAz3R5dIbJOAmMc6hqfqpJ
	 m4tJoGiZQ8f9j+Z09+STVjJK0vhoZiM+mbLD4LzzorkZgVewfvvSUnB+0eEgPm9ydAEit
	 jc5yR8xVUd87EXfN8xOKPbpBsvPZwR7AM5t5l7M/xqBPcpdpNIFgskoI49KooozVBzidR
	 N/4078YmUzlxi9lWmOXXQdkmE/Z5nsgRRVacTjjjvNXzcG+alDDlKoTjXWfFqqrKVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ssKmkdxzUfBM5Wk/loOkjaTJ5YgbvkyXxpE7tjjzoks=;
	b=JsBvg4Xh56Pkh4eRJ9eILPRA9k3T2Jf/hSl2gzeJs4jogXdBL6U4VkFnFpk4i7V9krSa
	 OH2aEAbfCGr8IhlsKUbglKlv5tUKGaFJgB0WW907jXDyDgK/3xxaA7NpLZ/KpcRvIVlTL
	 6zyLwsGZ/9O/AGxglRByOverGxrJ5ezYHLTubUp8KM80P2eqvOF5DgF+XoP/fd2fkDdrU
	 nSMBFJAyVDec+9Z0EoyhhPzBTiAgTUqxGorKoXvtm1ZhbnUvjvkdZR4q65cnW4H/fXjbh
	 ZO6U2RgMzN0zw+AUWZT6Xlb1l7yjg3ZnXNijH2UuoJYmvRDXDo/w04o6UKgQnS1PopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCr6iBkU;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639BD606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 12:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCr6iBkU
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so26353027b3.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 04:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682446; x=1798287246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ssKmkdxzUfBM5Wk/loOkjaTJ5YgbvkyXxpE7tjjzoks=;
        b=lCr6iBkUQp+Kv8iGYXlSZS/8maSshf0EZ/mG0o8V6ctaZV2hYYaFxkk2L3CEUv6AeN
         kape02a30tjoKrVJWubf8AQ9xV1A5dhUB4VuXos/xn7cbhx8ZpIFyJZk4zvRHk4E39cR
         qSZmKfIqeLBXAfJG8XQDazanuT+1h9Yc65JLUSjFKA3IAM6pVuiB0vqdxl5BewYlaAEU
         2YhuFs3kOngusiIvTUNlP2FwJQyPA+g445naecCNyoUUwUnOYa8GV6QpXpr02N1YLeEp
         DYB90IEScNxXmZicSffpeqpvNFK8oVuQnHN6K7UKo9lVt6for59vJpNaSpp087E1ny9t
         Opcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682446; x=1798287246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ssKmkdxzUfBM5Wk/loOkjaTJ5YgbvkyXxpE7tjjzoks=;
        b=PzYnEAt4hIwFJ126uqgFAd07S3HVuH+tKoxftYBlOYkg5lrYSdd84tWSpkTrFyyqZD
         YopsM8Bk41fGDZ3GcObVgkmcMxY5kzgxwJiJteu6WhAULTkmQu7tQ7qtJ/Ng7zJo/Q7h
         x8tAVUNSlaT/xV7yu4JsP9MScOvWN2oEL5CerXqB3tL1UaMsb8CylObzMG6ypFgFSGfu
         pjQ44Av4CEz8ozXxF6YGctoIuPhy0+9W7p3aG2ADKg06TryJK+9jvrw5q7FaCBU3sV3J
         84JVzAfyiPg4radZEjqOe/FQ7jOYarEZu25254azFuiYbptmagsQCJN1SIvKTIWWcd+Q
         Yr3w==
X-Gm-Message-State: AB4q+uFsvpP6w5ZgCwJus4zdsRHeGlNxc34OIMp6D74tSWzVXTYC2oVz
	51I81NOpR58MmRyTZqD64aZXfvD+alkAulQdJt6va0fhKs/aJjT2dulBJRM2FZHi
X-Gm-Gg: AZFdTZfaEXasciRYZHCWIoa7hCXxGtCdKk1iXgJFHLa/DQN5Mjp67tK2o8QeXUZP61r
	SlTz1fbLZ3CScmfQrzi4GD9vxJmAv+q2cknYde6tJyjl2evWURsk+mgDi8FJoGOTdbyv8qXJC10
	tFJt0V1hY/Awmlu7XqnTJiAIcqvzvb0Zgnu07WJWjW4x+YTCHY5WeGlgsiPvZK2QhLHSup1eQvv
	hkTHlnDaJzc7+DJUFq2nNEwpzyAxrqpn89t2NMgIgCs8Ni48exeEllVpUXb42TldUP5VFuvBPAt
	Hih8d624dzqDCknLUtt+iIdRVRscwenWx5DdVdYcgAsjDgih+jnEfyp4wcJ+HPbnIzzBWp1zDup
	xPbYloQjBiKBcGBLd5KyY42QjRU7ltXATNHDOdCVdiYTJ+msikGD1rh0zMZ2IzNoRUuDfdm2KZV
	3sbsu0zArq43r1WoH8a/LuQGpCvtbiv4ejPjt2pixH7bbZmS8G/599TbK7uSarhUQMigGLXWVpN
	hNRZ9S6j+XhuSrfxlCaGqc2BHL1G+waiscSWIfvEFrMtjFn2xA4DUcWn7jEIyVgcuGP6kBLBONB
	etXrv2CPzSo1zz1eKpvfJIQeCo3vKHQ0A6ScBL3AofLLpq0/sdQYxpnDxrf7dnqbJRJ4e/wXSCO
	1KGHvflIrWyZEAzyrkka/8ZPHYRGnaXNq5weBw4Hf34OJMk4DlP/E+fJacQ0veGEo8Afm24yiqH
	w5+qzdHTY=
X-Received: by 2002:a05:690c:79c:b0:8b1:2db3:b845 with SMTP id 00721157ae682-8b8e4d863famr4383297b3.14.1797682446274;
        Sat, 19 Dec 2026 04:14:06 -0800 (PST)
Received: from jim-pc.. (107-207-214-179.lightspeed.lsvlky.sbcglobal.net. [107.207.214.179])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31feaecsm7813307b3.45.2026.12.19.04.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:14:05 -0800 (PST)
From: Jim Carreer <jim.carreer@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	johannes.schindelin@gmx.de,
	grawity@gmail.com,
	mail@thomasbachem.com,
	Jim Carreer <jim.carreer@gmail.com>
Subject: [PATCH v2 0/2] sideband: sanitize split lines as a whole
Date: Sat, 19 Dec 2026 07:13:27 -0500
Message-ID: <20261219121330.366956-1-jim.carreer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213120151.202114-1-jim.carreer@gmail.com>
References: <20261213120151.202114-1-jim.carreer@gmail.com>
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

Restating the original problem: I push to a server whose hook prints
colored output, and kept seeing a stray "^[[0m" in it. The color
sequence was split between two packets, and we sanitize each packet
on its own. This series sanitizes whole lines instead.

Changes since v1:

 - moved int -> size_t to its own patch (1/2)
 - kept the "if (*b)" check, so an empty packet does not allocate
 - clearer comment on the band check
 - fixed my name and sign-off

Junio asked about unbounded memory use. It still seems like a remote 
that never sends a newline can already make us buffer without limit. 
With some more local testing though I think a bit more memory could be 
used when the line ends and we hold both the raw and the sanitized
copy, I'm not excatly sure if its worth putting a limit in?

Jim Carreer (2):
  sideband: use size_t for text lengths
  sideband: sanitize split lines as a whole

 sideband.c                          | 86 +++++++++++++++++++----------
 t/t0070-fundamental.sh              | 66 ++++++++++++++++++++++
 t/t5409-colorize-remote-messages.sh | 12 ++++
 3 files changed, 136 insertions(+), 28 deletions(-)

Range-diff against v1:
-:  ---------- > 1:  99a6d9f050 sideband: use size_t for text lengths
1:  3a442b58bf ! 2:  5eda617c60 sideband: sanitize split lines as a whole
    @@
      ## Metadata ##
    -Author: jim <jim.carreer@gmail.com>
    +Author: Jim Carreer <jim.carreer@gmail.com>
     
      ## Commit message ##
         sideband: sanitize split lines as a whole
     
    -    The sender of sideband messages cuts its output into packets without
    -    regard for their content; receive-pack, for instance, relays hook
    -    output in 128-byte reads. demultiplex_sideband() sanitizes each packet
    -    on its own, so an ANSI color sequence that straddles a packet boundary
    -    is not recognized: the ESC at the end of the first packet is shown as
    -    "^[", and the rest of the sequence as plain text.
    +    Sideband messages are sanitized one packet at a time. When a color
    +    sequence is split between two packets, neither half is recognized, and
    +    the user sees "^[" followed by the rest of the sequence. Hook output is
    +    prone to this, because receive-pack relays it in 128-byte reads.
     
    -    The start of a line that is not yet terminated is already held back in
    -    "scratch" until the rest of the line arrives, but in sanitized form.
    -    Keep it raw instead, and sanitize the whole line once it is terminated,
    -    or before anything else shows "scratch" (a remote error, a flush or
    -    EOF). A line that is complete within one packet is still sanitized in
    -    place, without copying.
    +    We already hold back an unfinished line in "scratch", but sanitize it
    +    first. Hold back the raw text instead, and sanitize the line once it is
    +    complete, or has to be shown anyway (remote error, flush or EOF). Lines
    +    that arrive in one packet are still sanitized without making an extra
    +    copy.
     
    -    Since a line can now be longer than a packet, which the "int n" taken
    -    by the helpers relied on it not to be, take its length as size_t
    -    instead, as 59a255aef0 (sideband: do not read beyond the end of input,
    -    2018-08-18) already suggested, and drop the comment that explained why
    -    int was enough.
    -
    -    Keyword highlighting sees whole lines too: a keyword at the start of a
    -    packet that continues a line is no longer highlighted, and a keyword
    -    split across packets now is.
    +    This also means that keywords like "error" are highlighted only at the
    +    real start of a line, even when they are split between packets.
     
         Assisted-by: Claude Opus 5.5
    -    Signed-off-by: jim <jim.carreer@gmail.com>
    +    Signed-off-by: Jim Carreer <jim.carreer@gmail.com>
     
      ## sideband.c ##
    -@@ sideband.c: void list_config_color_sideband_slots(struct string_list *list, const char *pref
    - 		list_config_item(list, prefix, keywords[i].keyword);
    - }
    - 
    --static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
    -+static size_t handle_ansi_sequence(struct strbuf *dest, const char *src,
    -+				   size_t n)
    - {
    --	int i;
    -+	size_t i;
    - 
    - 	/*
    - 	 * Valid ANSI color sequences are of the form
    -@@ sideband.c: static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
    - 	return 0;
    - }
    - 
    --static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
    -+static void strbuf_add_sanitized(struct strbuf *dest, const char *src, size_t n)
    - {
    --	int i;
    -+	size_t i;
    - 
    - 	if ((allow_control_characters & ALLOW_ALL_CONTROL_CHARACTERS)) {
    - 		strbuf_add(dest, src, n);
    -@@ sideband.c: static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
    - /*
    -  * Optionally highlight one keyword in remote output if it appears at the start
    -  * of the line. This should be called for a single line only, which is
    -- * passed as the first N characters of the SRC array.
    -- *
    -- * It is fine to use "int n" here instead of "size_t n" as all calls to this
    -- * function pass an 'int' parameter. Additionally, the buffer involved in
    -- * storing these 'int' values takes input from a packet via the pkt-line
    -- * interface, which is capable of transferring only 64kB at a time.
    -+ * passed as the first N characters of the SRC array. A line may span
    -+ * several packets, so N is not bounded by the size of a packet.
    -  */
    --static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
    -+static void maybe_colorize_sideband(struct strbuf *dest, const char *src,
    -+				    size_t n)
    - {
    - 	int i;
    - 
    -@@ sideband.c: static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
    - 
    - 	for (i = 0; i < ARRAY_SIZE(keywords); i++) {
    - 		struct keyword_entry *p = keywords + i;
    --		int len = strlen(p->keyword);
    -+		size_t len = strlen(p->keyword);
    - 
    - 		if (n < len)
    - 			continue;
    -@@ sideband.c: static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
    +@@ sideband.c: static void maybe_colorize_sideband(struct strbuf *dest, const char *src,
      #define ANSI_PREFIX "\033[K"
      #define DUMB_SUFFIX "        "
      
    @@ sideband.c: int demultiplex_sideband(const char *me, int status,
      	band = buf[0] & 0xff;
      	buf[len] = '\0';
      	len--;
    -+	/* Any band but data and progress shows "scratch" below. */
    ++	/*
    ++	 * Data (band 1) is never colorized and progress (band 2) manages
    ++	 * "scratch" itself; for any other band, act as if the line had not
    ++	 * been held back.
    ++	 */
     +	if (band != 1 && band != 2)
     +		finish_partial_line(scratch, prefix);
      	switch (band) {
    @@ sideband.c: int demultiplex_sideband(const char *me, int status,
     +		 * keywords are only highlighted at the real start of a line.
      		 */
      		while ((brk = strpbrk(b, "\n\r"))) {
    --			int linelen = brk - b;
     +			struct strbuf joined = STRBUF_INIT;
     +			const char *line = b;
    -+			size_t linelen = brk - b;
    + 			size_t linelen = brk - b;
      
      			/*
     -			 * For message across packet boundary, there would have
    @@ sideband.c: int demultiplex_sideband(const char *me, int status,
     -				strbuf_addstr(scratch, prefix);
     -			maybe_colorize_sideband(scratch, b, strlen(b));
     -		}
    -+		strbuf_addstr(scratch, b);
    ++		if (*b)
    ++			strbuf_addstr(scratch, b);
      		return 0;
      	case 1:
      		*sideband_type = SIDEBAND_PRIMARY;
