Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407684;
	b=y1bE6KwfFVaSMczG8fo+/dLVdaI8+XpoDygutQXWwbwyIG1N0OptPIiJ1bVB4eExgQfn
	 N9Eou7IZc4IkoH3BsLarJpye28G5A15+LZzPHHyeSxTP26rhAa7HFwT7859MBL55IV3h0
	 oVojtwR/qw8yAMmLAdvUPamzOkoo5uQavdaXfmZO7BGdzQg9h4nqWjyPOSlWwXD+K/BPo
	 Yv+s4NrtZkbJ81eIq29HS6dQdv9t7ssSRQ+ttPRhIEPhrie14o45Q88TsvmBXiTwx8hd6
	 itGcor6pJVzAz1nSchBL2O67EZJbuNnZTd0m8knt6hsByxnidqKIHeA54QeV+50cOkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RL8qKtEwZ5KIN/3pc52Wvdyi7DdO4aRKMMzEd93NJTM=;
	b=MNB4XD2C3OT+ZQ2TuGxfcVuNzZo/Lc1gEM/P0uLJdxt82CIJBGQjWfy2O67Dx1qATL6J
	 a/11TbYzeEdNlsGt2tt1Jz/uPhSjyMzmzr8JOHGeb5ZIDwZJvRI3Y2iZVBAR563fcbrw1
	 pw8a8OSbdAFIQQT5g8DJGFOlfGG2MmxzN2SCiRhdakHnhXtXqmN3KnYr/9ppyclErO+Rv
	 ZTx5tbhef+Ekw+DMb+X9osKnCBJnP4KveVJFVPgaXPPQXdTA9p+xgU1e+8+eu/ZWB9gY7
	 TN6/8wLixMzpkgHrB7xO6TXatFjMh7R7DeTnxa00+T34cW+zYtFD9eQSs8jZq3stbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztrPugLg;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFD4606A31F
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 21:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztrPugLg
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f151f8c807so2177570f8f.3
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 13:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798407682; x=1799012482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL8qKtEwZ5KIN/3pc52Wvdyi7DdO4aRKMMzEd93NJTM=;
        b=ztrPugLgMUT28Mf7mzVbCgzlTHOXhyIRV5tvsvmn4xqyVABaovBKdxUYaSOrQEvvcL
         NjR9Ex09c4XFpJytbxZjIZfFfRG2Iftb2nCpS/GmEUpcThWB8/1ihsxtKvQCALdJfFUe
         k/2cggXnYDUFcchRv228qR7xeiGJTbSMD6dqerHsGJjTh2RuMUQSAW4Ci/fYxLorQLhf
         A1cJBLm2e1ditxaao2AooaiSG7Y4BBC/pIdYXKvK2C9DR+Gft9Ke9cmhHLXYV7Wwxw9I
         jlJuu5kiYX2dzyttQ6nAozjzLg+dHmez87aUIPdjS2KN8LPWFuf1QPXocEOf7H+kUAzj
         4TKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407682; x=1799012482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL8qKtEwZ5KIN/3pc52Wvdyi7DdO4aRKMMzEd93NJTM=;
        b=2c+EA49InI/rWHlY5ye6zo/38GFo0150RMny5f/BVclfxooFYNRwCjGHIMMbRM7qcw
         dBLxa2V6RuetQz4nFLszHJTmfEBs0WjuQEyr9uQPAV6CGaQRRuepNnCU2gEIQzlClXmj
         +YEB+td5sX9FHy2w0dZsWCpio7gJuiQFI83XqtJrajm65NTJ37uHAix4vS9tRA6ghMhz
         obF4VBA/Z+VevNF+thmHJ4Mi9VzqP1Jw6yauoEbLARqEYb7zFdB7L4a4XmV1B3b5qs6W
         4+mGpA7d2JD2Jn5g1AMPx9IirI8mZg/wXtiQSfOA6JN6lcoJ2iEQP6k2smIwoEvldSs/
         9Lsw==
X-Gm-Message-State: AB4q+uHbwFLVtA4jwrAv8PKEXI8HszKAfd2h4dCWAta9nip4lEppEgUe
	ysYlzFzMxWKZTWLK/UhEdO/I7OBqnTQnZsNO2OAG1gjuX/SxxYh0Eeb97E0INg==
X-Gm-Gg: AZFdTZdflyuZo5SZl+3HI4p8A8YUAwroAyPINQZ+BsygwwC89g9fg31ro48Z84cCaDz
	lDPbYj7AG9gDawbPU4qOvbifDF2timnUzf03U6W+SKTC8lgWwxpENj2NSBAkBOkbH5ofElYrSAy
	KpluXU7mCeLGo5RsNtJAJN8gTA00f+efIqP5a8ddErNTviFvin9vpLxZu/VpsdU29rbR5iFyRSW
	Onqceftm87M3ZIAwFuAYCOI0Z+Qzl489gZ/xvtK8F3dob7npiF9wgiIkmlhFjCp65c0fiodnayY
	uH1vhl9zfwzCa8ytFjBGJIzyrOzJDjcCcPDEJr1SxwYFFNtW+KraWWG36X+rSFoSN3n9uvEyHCb
	DVhZQpLjvEr+J4IiZHJ95TjGYzzHR+p7/rqu/okod4wroLmBMu9JlLuGTIY2h5YjUuNJSgbYDo1
	9WruTljb+yCcYFGSyVw8eT4KMB8LtlF+u03qhMSH7CBLuaQdte+bVQwpF08f33M8u402Ob9j1Y+
	xBw9Qj2FM1xEaIbUhocxiVDD5xeXldLjsOGxxRddOHOqFiASgvb3smXAhJaZwZnzDO5aDJWldDl
	91IoROkgzIK7qUlws/nYNtfkfzq2k6XO1Irih9wHmg77EAKHgdJlvKvy
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr267377015e9.25.1798407681739;
        Sun, 27 Dec 2026 13:41:21 -0800 (PST)
Received: from u.ad.analog.com ([213.122.29.133])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm661386955e9.5.2026.12.27.13.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:41:21 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>
Subject: [PATCH v2] pretty: add %(body:trailers=<bool>)
Date: Sun, 27 Dec 2026 21:41:00 +0000
Message-ID: <3eb6dcb78653dfc02509b47c5eef20d892fa1bd2.1798406988.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <4e6e2c256ef7d13dfc31cf0235f6163cc1509fca.1795153464.git.andy.koppe@gmail.com>
References: <4e6e2c256ef7d13dfc31cf0235f6163cc1509fca.1795153464.git.andy.koppe@gmail.com>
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

While pretty formatting has the "%(trailers)" placeholder for extracting
the trailer block, it does not have a complementary placeholder for
extracting the message body without trailers. That can be useful for:

- Hiding trailers in a compact log format.
- Reflowing the body with "%w" without affecting the trailers.
- Coloring the trailers separately from the rest of the body.
- Getting the body without trailers in scripts and UIs without having
  to post-process "%b".

Add a "%(body)" placeholder that is equivalent to "%b", with a boolean
"trailers" option. With "trailers=no", the trailer block as found by
"%(trailers)" is omitted.

The blank line separating the trailer block from the text before it is
dropped too. Content after the trailer block that "%(trailers)" ignores,
such as comment lines or an old-style "Conflicts:" section, is kept.
When there are no trailers, "%(body:trailers=no)" is the same as "%b".

The placeholder name matches the "%(contents:body)" field of
git-for-each-ref, which also excludes the subject, and the option syntax
follows the options of "%(trailers)" and "%(describe)".

As an example, "%w(72)%(body:trailers=no)%w()%C(dim)%+(trailers)%Creset"
reflows the message body but not the trailers, which are dimmed.

Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
Thanks Junio for the review, and apologies for the delay in getting back
to this.

Changes in v2:

- Tests create their commits with "git commit-tree" instead of
  "git commit", so they no longer change HEAD and don't need a
  "git reset --hard" cleanup.
- Added tests for repeated options (last one wins) and for an invalid
  boolean value.
- Moved the tests for malformed options after the functional ones.

 Documentation/pretty-formats.adoc |  3 ++
 pretty.c                          | 58 ++++++++++++++++++++++++++++
 t/t4205-log-pretty-formats.sh     | 63 +++++++++++++++++++++++++++++++
 3 files changed, 124 insertions(+)

diff --git a/Documentation/pretty-formats.adoc b/Documentation/pretty-formats.adoc
index 2ae0eb11a9..39d66d9f73 100644
--- a/Documentation/pretty-formats.adoc
+++ b/Documentation/pretty-formats.adoc
@@ -301,6 +301,9 @@ tags are added or removed at the same time.
 +%f+:: sanitized subject line, suitable for a filename
 +%b+:: body
 +%B+:: raw body (unwrapped subject and body)
+++%(body++`[:trailers[=<bool>]]`++)++:: body, like `%b`. With
+	`trailers=no`, the trailer block (see `%(trailers)` below) and the
+	blank line before it are omitted.
 ifndef::git-rev-list[]
 +%N+:: commit notes
 endif::git-rev-list[]
diff --git a/pretty.c b/pretty.c
index d8a9f370f6..c67c9160c7 100644
--- a/pretty.c
+++ b/pretty.c
@@ -997,6 +997,36 @@ const char *format_subject(struct strbuf *sb, const char *msg,
 	return msg;
 }
 
+static void format_body_without_trailers(struct strbuf *sb, const char *msg,
+					 const char *body)
+{
+	struct process_trailer_options opts = PROCESS_TRAILER_OPTIONS_INIT;
+	struct trailer_block *trailer_block;
+	const char *trailer_start, *trailer_end;
+	LIST_HEAD(trailers);
+
+	opts.no_divider = 1;
+	trailer_block = parse_trailers(&opts, msg, &trailers);
+	trailer_start = msg + trailer_block_start(trailer_block);
+	trailer_end = msg + trailer_block_end(trailer_block);
+	trailer_block_release(trailer_block);
+	free_trailers(&trailers);
+
+	if (trailer_start == trailer_end) {
+		strbuf_addstr(sb, body);
+		return;
+	}
+
+	if (trailer_start > body) {
+		/* Include the preceding blank line in the chunk to cut. */
+		while (--trailer_start > body && trailer_start[-1] != '\n')
+			; /* back to the start of the line */
+	}
+
+	strbuf_add(sb, body, trailer_start - body);
+	strbuf_addstr(sb, trailer_end);
+}
+
 static void parse_commit_message(struct format_commit_context *c)
 {
 	const char *msg = c->message + c->message_off;
@@ -1251,6 +1281,14 @@ static int match_placeholder_bool_arg(const char *to_parse, const char *candidat
 	return 1;
 }
 
+static int parse_body_options(const char **p, int *trailers)
+{
+	while (**p != ')')
+		if (!match_placeholder_bool_arg(*p, "trailers", p, trailers))
+			return -1;
+	return 0;
+}
+
 static int format_trailer_match_cb(const struct strbuf *key, void *ud)
 {
 	const struct string_list *list = ud;
@@ -1771,6 +1809,26 @@ static size_t format_commit_one(struct strbuf *sb, /* in UTF-8 */
 		return 1;
 	}
 
+	if (skip_prefix(placeholder, "(body", &arg)) {
+		int trailers = 1;
+
+		if (*arg == ':') {
+			arg++;
+			if (parse_body_options(&arg, &trailers))
+				return 0;
+		}
+		if (*arg != ')')
+			return 0;
+
+		if (trailers)
+			strbuf_addstr(sb, msg + c->body_off);
+		else
+			format_body_without_trailers(sb, msg + c->subject_off,
+						     msg + c->body_off);
+
+		return arg - placeholder + 1;
+	}
+
 	if (skip_prefix(placeholder, "(trailers", &arg)) {
 		struct process_trailer_options opts = PROCESS_TRAILER_OPTIONS_INIT;
 		struct string_list filter_list = STRING_LIST_INIT_NODUP;
diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 894d88c39b..daa5b675eb 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -662,6 +662,69 @@ test_expect_success 'set up trailer tests' '
 	EOF
 '
 
+test_expect_success '%(body) is equivalent to %b' '
+	git log --no-walk --pretty="%(body)" >actual &&
+	git log --no-walk --pretty="%b" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body:trailers) is equivalent to %b' '
+	git log --no-walk --pretty="%(body:trailers)" >actual &&
+	git log --no-walk --pretty="%b" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body:trailers=no) omits trailers' '
+	git log --no-walk --pretty="%(body:trailers=no)" >actual &&
+	cat >expect <<-\EOF &&
+	This commit is a test commit with trailers at the end. We parse this
+	message and display the trailers using %(trailers).
+
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success '%(body:trailers=no) ignores Conflicts: section' '
+	commit=$(printf "subject\n\nConflicts:\n\tfile.c\n" |
+		git commit-tree HEAD^{tree}) &&
+	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
+	git log --no-walk --pretty="%b" $commit >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body:trailers=no) keeps text after trailers' '
+	commit=$(printf "subject\n\nbody\n\nA: b\n\nConflicts:\n\tfile.c\n" |
+		git commit-tree HEAD^{tree}) &&
+	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
+	printf "body\n\nConflicts:\n\tfile.c\n\n" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body:trailers=no) is empty with only trailers' '
+	commit=$(printf "subject\n\nA: b\n" | git commit-tree HEAD^{tree}) &&
+	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
+	echo >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body) uses the last trailers option' '
+	git log --no-walk --pretty="%(body:trailers=no,trailers=yes)" >actual &&
+	git log --no-walk --pretty="%b" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body) with invalid boolean is left as is' '
+	git log --no-walk --pretty="tformat:%(body:trailers=bogus)" >actual &&
+	echo "%(body:trailers=bogus)" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success '%(body) with unknown option is left as is' '
+	git log --no-walk --pretty="tformat:%(body:bogus)" >actual &&
+	echo "%(body:bogus)" >expect &&
+	test_cmp expect actual
+'
+
 test_expect_success 'pretty format %(trailers) shows trailers' '
 	git log --no-walk --pretty="%(trailers)" >actual &&
 	{

Range-diff against v1:
1:  119b91876e ! 1:  3eb6dcb786 pretty: add %(body:trailers=<bool>)
    @@ t/t4205-log-pretty-formats.sh: test_expect_success 'set up trailer tests' '
     +	test_cmp expect actual
     +'
     +
    -+test_expect_success '%(body) with unknown option is left as is' '
    -+	git log --no-walk --pretty="tformat:%(body:bogus)" >actual &&
    -+	echo "%(body:bogus)" >expect &&
    -+	test_cmp expect actual
    -+'
    -+
     +test_expect_success '%(body:trailers=no) omits trailers' '
     +	git log --no-walk --pretty="%(body:trailers=no)" >actual &&
     +	cat >expect <<-\EOF &&
    @@ t/t4205-log-pretty-formats.sh: test_expect_success 'set up trailer tests' '
     +'
     +
     +test_expect_success '%(body:trailers=no) ignores Conflicts: section' '
    -+	test_when_finished "git reset --hard HEAD^" &&
    -+	printf "subject\n\nConflicts:\n\tfile.c\n" |
    -+	git commit --allow-empty --cleanup=verbatim -F - &&
    -+	git log --no-walk --pretty="%(body:trailers=no)" >actual &&
    -+	git log --no-walk --pretty="%b" >expect &&
    ++	commit=$(printf "subject\n\nConflicts:\n\tfile.c\n" |
    ++		git commit-tree HEAD^{tree}) &&
    ++	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
    ++	git log --no-walk --pretty="%b" $commit >expect &&
     +	test_cmp expect actual
     +'
     +
     +test_expect_success '%(body:trailers=no) keeps text after trailers' '
    -+	test_when_finished "git reset --hard HEAD^" &&
    -+	printf "subject\n\nbody\n\nA: b\n\nConflicts:\n\tfile.c\n" |
    -+	git commit --allow-empty --cleanup=verbatim -F - &&
    -+	git log --no-walk --pretty="%(body:trailers=no)" >actual &&
    ++	commit=$(printf "subject\n\nbody\n\nA: b\n\nConflicts:\n\tfile.c\n" |
    ++		git commit-tree HEAD^{tree}) &&
    ++	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
     +	printf "body\n\nConflicts:\n\tfile.c\n\n" >expect &&
     +	test_cmp expect actual
     +'
     +
     +test_expect_success '%(body:trailers=no) is empty with only trailers' '
    -+	test_when_finished "git reset --hard HEAD^" &&
    -+	printf "subject\n\nA: b\n" |
    -+	git commit --allow-empty --cleanup=verbatim -F - &&
    -+	git log --no-walk --pretty="%(body:trailers=no)" >actual &&
    ++	commit=$(printf "subject\n\nA: b\n" | git commit-tree HEAD^{tree}) &&
    ++	git log --no-walk --pretty="%(body:trailers=no)" $commit >actual &&
     +	echo >expect &&
     +	test_cmp expect actual
     +'
    ++
    ++test_expect_success '%(body) uses the last trailers option' '
    ++	git log --no-walk --pretty="%(body:trailers=no,trailers=yes)" >actual &&
    ++	git log --no-walk --pretty="%b" >expect &&
    ++	test_cmp expect actual
    ++'
    ++
    ++test_expect_success '%(body) with invalid boolean is left as is' '
    ++	git log --no-walk --pretty="tformat:%(body:trailers=bogus)" >actual &&
    ++	echo "%(body:trailers=bogus)" >expect &&
    ++	test_cmp expect actual
    ++'
    ++
    ++test_expect_success '%(body) with unknown option is left as is' '
    ++	git log --no-walk --pretty="tformat:%(body:bogus)" >actual &&
    ++	echo "%(body:bogus)" >expect &&
    ++	test_cmp expect actual
    ++'
     +
      test_expect_success 'pretty format %(trailers) shows trailers' '
      	git log --no-walk --pretty="%(trailers)" >actual &&

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.98.0

