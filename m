Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892324;
	b=2SGqIxB+WgvrrzN5Sju1iTkAcpn9VGAyBz0PE1O6D1mjGS6Ey0tLrOZJsWL9xuWZFbAQ
	 h+3Urj/OT4r0xK/Fa/maRwGX1RUHtG3AnGbbF4Kep2zNfYBCW7XMBl6slKANiBMLZg9kx
	 pbXuVhgXWFprLNzTrIKXU4scXme+YixaG3zYRmB56OEmRFspBKWp48jqZ9JV6vjlW+Klz
	 DjTO48+/hs06CFzuR0iI4uWbHAoqDLfaWDDEr/Lwvvq1pLuAHEywhA0tPcc2khc2fZsY5
	 YbmwCQhd9wB/QirqS1XDgcpQ9+MtMH2c+GXt9BA7KBoYs2gCc/SuYpMCtefccLikFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h7Hd/3w0GhyEfezDeVG5Zh+eTnFBsizLC8VVdcB4rC8=;
	b=c4JxIMruMNxgok5uRW3ytpeAg+37Lf5owNuWXGGLUHjYv8KyoGbz1/lDB1gAk9suJFvg
	 JCMoVCt6fSVCkpgfhKFNbsdiVGzROhLnvwBor+zMNXHT98VMwKLus0d3/uULn5jY94Xdu
	 OrBCrSvxXr8VXSdGhYTF6LtEeae8ujtOuOP7XHjiFPhL9kTxUTXwkxpwEAsLpqpjUtzPt
	 YQmOVACvbx55uHMdh8ma8HoAeKe7kaJdQMgKP+ailGdqbxq8INqbdOYjOMtWgEvvvufdf
	 dNwnVpxsxW/hGjXZy91tw+8PhbrqLY/Cn/W5VXuN06BnoWMHmNwwoVpW3NNk39tMjBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/y03rUB";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AB7606A31F
	for <git@vger.kernel.org>; Sat,  2 Jan 2027 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/y03rUB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso85463555e9.0
        for <git@vger.kernel.org>; Sat, 02 Jan 2027 04:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892323; x=1799497123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7Hd/3w0GhyEfezDeVG5Zh+eTnFBsizLC8VVdcB4rC8=;
        b=U/y03rUByzUwjM9mYqaJL0j4ASdmse/1EkuGlDDjLoWRz03Ym2Skwg+aqRkOKnHUHG
         XalXkZoVEVY06duaMr9IVNBjgZTYi4uMEUCnILjq6xOwAMRwOSgPViG/OA7NhgAoQWc6
         rGOyN8mITCm/hQid7khdAezInJLzURHo0yZK2ZbRDpNjMqDP83WFhYtUCxMT958ApXpI
         LCnX6JgVinypKk3VYDx0Eu5w2jCZWHaCbGVOwdIR0gUNF3X/EVqpI4v2w7z/kodVCXUD
         6RAmYTtCi9U+nVVRVhujnpfwHsUilsrxcFDyxvaQmO9WQbjrECCogVtZGODMaha79HFU
         MGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892323; x=1799497123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7Hd/3w0GhyEfezDeVG5Zh+eTnFBsizLC8VVdcB4rC8=;
        b=H1SKrHpjoEfGqxuKOLgDNbVSMZmK9bMVnD7srQyK8QoN2C4FMoU3/XixNh+vfFPJr8
         sufV+gqseq59NS+2fRnb1au0YGounnzP0dCy61S147E0qkQwtcxqGcl4Nn2oEI4eWh+b
         8tgS9hTQfAqegELevyEW4ZP6Fmivs1V0N2G9jOR8FBzkgLvWBr+x4x7flNrWbWK162m6
         BxS9SBOrbcKkMWf/j8GfJaTBJWUjnNmyNVjlc5J6owP/LYNj9XVgs9uJmWols4MOsQBt
         uOG6+wdGCtrz5ZVNtIQ1r/2qB4Luc96pWuD+HsD1usnV34sxmHPs/3+VSy7nu4sza25x
         aFMw==
X-Gm-Message-State: AB4q+uF1zlnJ79ach03sHM/cI0UM0LZZ+/PkCyffTbcdFNlJ3ObY4abg
	I25XIX2XMR0TqruVsMupjgPwRT+kneiWeqG+ucuH8sCKYrnCud0xULFvMRn/D27xN2A=
X-Gm-Gg: AZFdTZdLENDRdAo9P49M/XHcIYecVEO1SP46ylSFlbHg2dAkrsSZO2ytN8cEUFbLB8Z
	T3PE/tX1rlpw0oYKTW9hzEvWNnAvRWgscNsMc5bucEYteDXLgkGxtmd4wTORwbqNYS4ORz3Koar
	xEpIazu3l2WozyXEBEdctY5PpVxZUG5sA7dvaZ2JTnIdkanZP0DwYk/085EJ+2NIDv+ziIiPLU7
	wY+U1w3oa6DlAijK23EuRUzSRRL87/zMjyT+03YnFK5lGdGaRkwYh2dZ0G58pd39IYaKgGF3Igo
	Sqy6NjNccu33fb8RZSEistuQGDviJ2Q5akIq1MgJaoNCPThWp3FKp5+R/Hmk/80FbyNMkn3CFg5
	9NiBLRMmRlvMd/qhsGdcnoNv0SP3SZ1Q4Xb9WwnNKlFPU89rcxUVFpeU4tC+4yvv2s12R1K3NoD
	a2kgLzEsWcO3fz/81Df5kEGgPGsuTIN7hP1aKRlZfqImBKIbH2W52PZURLgHbhnBaJcqdxZ81lw
	LDMAkicW82TfxO87a6PxeC3dPcWb1hJ79i2DUtU4OncTTJyXt6nw+/cXWWYd7m89WLcaOT89sS6
	76H/D/Bv19LGJ7hIrfFfV8A3fGSeZsGh+/3Ql635G6X//JKFPls9Mc1a1BlssmHqmt+u0hkWrlR
	G1BsgA50f+1YqJgqomLvairhI4NGQT0txUiFwXgaKyTA=
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id 5b1f17b1804b1-4bdcf85ebc3mr545439295e9.4.1798892322376;
        Sat, 02 Jan 2027 04:18:42 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm64286391f8f.45.2027.01.02.04.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:18:41 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v4] pretty: fix lost and leaked colors at line breaks
Date: Sat,  2 Jan 2027 12:17:42 +0000
Message-ID: <b88794dbf4088db9c62d5d3ebe7176866be5f612.1798891257.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <e9f88b533dfbd10528c9151e2e87207419d0253d.1794905511.git.andy.koppe@gmail.com>
References: <e9f88b533dfbd10528c9151e2e87207419d0253d.1794905511.git.andy.koppe@gmail.com>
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

Colors in custom log formats remain in effect until reset, including
across line breaks. Lines therefore don't necessarily set their own
colors, nor reset them at their end, which leads to two problems.

Firstly, lines that continue colors from preceding lines lose them when
--graph edges or color-aware pagers such as less reset colors at line
breaks. For example, "%C(bold)%w(72)%s" then only makes the first line
of a wrapped subject bold, and "%C(cyan)%b" only colors the first line
of the message body.

Secondly, colors that are still active at the end of a line can leak
into what follows. For example, with --graph, "%C(red)%s" also colors a
'*' commit marker at the start of the next line, because unlike the '|',
'/' and '\' edges, it isn't colored. Attributes such as bold also leak
into the first edge, as the graph only resets colors after each edge.

The default log formats as well as git grep and diff avoid both problems
by ensuring that the coloring of each line is self-contained: they do
not rely on colors carrying across line breaks and always reset colors
at the end of each line. Custom formats can do the same at %n line
breaks, but not within placeholders that expand to multiple lines.

Fix both problems by automating this for custom formats. When color
output is enabled, scan their output for color escape sequences,
collecting those since the last reset. If any are active at a newline,
insert a reset before it, and replay them at the start of the next
non-empty line, unless that begins with a reset. Also append a reset at
the end if any colors are still active there.

Doing this in repo_format_commit_message() covers all color sequences
and line breaks, whether they come from placeholders, auto colors,
manual %x1b sequences, or message content.

Resets are only recognized as the first code of a sequence, which is
where git puts them. A reset later in a sequence would cancel the codes
before it, so it is unlikely to be used deliberately, and missing one
merely adds to the replayed sequences.

However, a malicious commit message could make the output size quadratic
by adding colors on each line without ever resetting them. Therefore, if
the collected colors exceed a limit well above what sensible formats
need, leave the rest of the output as is, apart from the final reset.

To keep overhead to a minimum, avoid buffer inserts and use memchr() and
strcspn() to skip to escapes and newlines. If there are no escapes, the
only cost is an unsuccessful memchr() call. The buffer is only copied if
colors are active at a line break.

Formats that have come to rely on --graph or a pager resetting colors at
line breaks will need explicit resets, which they already require when
neither is used.

Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
I've let this rest for a few weeks and come back to it with fresh eyes.

Changes since v3:

- Limit the length of the color sequences that are replayed, so that
  malicious commit messages can't cause quadratic output size.
- Add a test for that.
- Document that colors carry across line breaks and are reset at the end
  of each commit's output.
- Correct the commit message to say that attributes such as bold only
  leak into the first graph edge on the next line.
- Rebase onto master.

The version queued in ak/pretty-color-line-breaks is still v1, and the
topic hasn't made it into "What's cooking" yet. Sorry if I caused that
by sending new versions too quickly.

An earlier version of dg/utf8-strnwidth-bounds would have required a
change here, but the one that's now in master doesn't. I've stuck with
display_mode_esc_sequence_len() rather than switching to the new
_counted() variant, because the strbuf is NUL-terminated, so it can't
read past the end. The existing call in pretty.c does the same.

 Documentation/pretty-formats.adoc |   4 +-
 pretty.c                          | 110 ++++++++++++++++++++++++++++++
 t/t4205-log-pretty-formats.sh     |  94 +++++++++++++++++++++++++
 3 files changed, 207 insertions(+), 1 deletion(-)

diff --git a/Documentation/pretty-formats.adoc b/Documentation/pretty-formats.adoc
index 2ae0eb11a9..c544f93ebd 100644
--- a/Documentation/pretty-formats.adoc
+++ b/Documentation/pretty-formats.adoc
@@ -167,7 +167,9 @@ The placeholders are:
 	    including this format and anything else git might color).
 	    `auto` alone (i.e. ++%C(auto)++) will turn on auto coloring
 	    on the next placeholders until the color is switched
-	    again.
+	    again. When color is enabled, colors remain in effect across
+	    line breaks until reset, and are reset automatically at the
+	    end of each commit's output.
 ++%m++:: left (`<`), right (`>`) or boundary (`-`) mark
 ++%w(++`[<w>[,<i1>[,<i2>]]]`++)++:: switch line wrapping, like the `-w` option of
 			    linkgit:git-shortlog[1].
diff --git a/pretty.c b/pretty.c
index d8a9f370f6..c89ea15085 100644
--- a/pretty.c
+++ b/pretty.c
@@ -1997,6 +1997,112 @@ void userformat_find_requirements(const char *fmt, struct userformat_want *w)
 	}
 }
 
+/*
+ * Make the coloring of each line in 'sb' from offset 'start' onwards
+ * self-contained, so that it survives --graph and color-aware pagers such as
+ * 'less -R' resetting colors at line breaks, and doesn't leak into what
+ * follows, for example the graph.
+ *
+ * Color escape sequences since the last reset are collected, and if any are
+ * active at a newline, a reset is inserted before it. They are replayed at the
+ * start of the next non-empty line, unless that begins with a reset. A reset is
+ * also appended at the end if colors are still active there.
+ *
+ * Resets, which have a zero or empty code, are only recognized at the start of
+ * a sequence. They make little sense elsewhere, and missing one merely adds to
+ * the replayed sequences.
+ *
+ * If the color sequences since the last reset become excessive, the rest is
+ * left as is, to avoid quadratic output size.
+ */
+static void make_line_colors_self_contained(struct strbuf *sb, size_t start)
+{
+	struct strbuf colors = STRBUF_INIT; /* colors since last reset */
+	struct strbuf tmp = STRBUF_INIT;
+
+	const char *copied = sb->buf;
+	const char *sb_end = sb->buf + sb->len;
+	const char *p = sb->buf + start;
+
+	while (p < sb_end) {
+		size_t esc_len;
+		bool replay = false, reset, reset_only;
+		char *reset_end;
+
+		if (!colors.len) {
+			/* look for colors to collect */
+			p = memchr(p, '\033', sb_end - p);
+			if (!p)
+				break;
+		} else {
+			/* look for more colors, the line end, or a NUL */
+			p += strcspn(p, "\033\n");
+
+			if (*p == '\n') {
+				if (!tmp.len) {
+					/* make room for resets and replays */
+					strbuf_grow(&tmp, sb->len * 3 / 2);
+				}
+
+				/* reset active colors at line end */
+				strbuf_add(&tmp, copied, p - copied);
+				copied = p;
+				strbuf_addstr(&tmp, GIT_COLOR_RESET);
+
+				while (*++p == '\n')
+					; /* skip empty lines */
+
+				if (p == sb_end) {
+					/* no line left to replay colors on */
+					strbuf_reset(&colors);
+					break;
+				}
+
+				replay = true;
+			}
+		}
+
+		esc_len = display_mode_esc_sequence_len(p);
+		reset = esc_len && !strtoul(p + 2, &reset_end, 10);
+		reset_only = reset && *reset_end == 'm';
+
+		if (reset) {
+			strbuf_reset(&colors);
+		} else if (replay) {
+			strbuf_add(&tmp, copied, p - copied);
+			copied = p;
+			strbuf_addbuf(&tmp, &colors);
+		}
+
+		if (esc_len) {
+			/* collect the sequence if it's more than a reset */
+			if (!reset_only) {
+				strbuf_add(&colors, p, esc_len);
+
+				/* give up on excessive color sequences */
+				if (colors.len > 4 * COLOR_MAXLEN)
+					break;
+			}
+			p += esc_len;
+		} else {
+			/* skip anything else, including NULs */
+			p++;
+		}
+	}
+
+	if (tmp.len) {
+		strbuf_add(&tmp, copied, sb_end - copied);
+		strbuf_swap(sb, &tmp);
+	}
+
+	/* reset active colors at buffer end */
+	if (colors.len)
+		strbuf_addstr(sb, GIT_COLOR_RESET);
+
+	strbuf_release(&tmp);
+	strbuf_release(&colors);
+}
+
 void repo_format_commit_message(struct repository *r,
 				const struct commit *commit,
 				const char *format, struct strbuf *sb,
@@ -2010,6 +2116,7 @@ void repo_format_commit_message(struct repository *r,
 	};
 	const char *output_enc = pretty_ctx->output_encoding;
 	const char *utf8 = "UTF-8";
+	size_t orig_len = sb->len;
 
 	while (strbuf_expand_step(sb, &format)) {
 		size_t len;
@@ -2023,6 +2130,9 @@ void repo_format_commit_message(struct repository *r,
 	}
 	rewrap_message_tail(sb, &context, 0, 0, 0);
 
+	if (want_color(pretty_ctx->color))
+		make_line_colors_self_contained(sb, orig_len);
+
 	/*
 	 * Convert output to an actual output encoding; note that
 	 * format_commit_item() will always use UTF-8, so we don't
diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 894d88c39b..e0954ae312 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -538,6 +538,100 @@ test_expect_success 'strbuf_utf8_replace() not producing NUL' '
 	test_grep ! Q actual
 '
 
+test_expect_success 'colors carry across lines' '
+	git log -1 --color=always \
+		--format="%C(bold)%C(red)a%n%C(green)b" >raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	<BOLD><RED>a<RESET>
+	<BOLD><RED><GREEN>b<RESET>
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'colors carry across wrapped lines' '
+	commit=$(echo "one two three" | git commit-tree HEAD^{tree}) &&
+	git log -1 --color=always --format="%C(bold)%w(7)%s" $commit >raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	<BOLD>one two<RESET>
+	<BOLD>three<RESET>
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'colors are reset at the end of each commit' '
+	git log -2 --color=always --format="%C(red)a" >raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	<RED>a<RESET>
+	<RED>a<RESET>
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'colors are not replayed on empty lines or before resets' '
+	git log -1 --color=always \
+		--format="%C(red)a%n%n%C(reset)b%C(green)%nc%n" >raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	<RED>a<RESET>
+
+	<RESET>b<GREEN><RESET>
+	<GREEN>c<RESET>
+
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'resets followed by colors carry across lines' '
+	git log -1 --color=always \
+		--format="%C(red)%C(blue reset)a%nb%x1b[0;31m%nc%x1b[0m%nd" \
+		>raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	<RED><;BLUE>a<RESET>
+	<;BLUE>b<RESET;RED><RESET>
+	<RESET;RED>c<RESET>
+	d
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'colors carry across lines with NULs' '
+	git log -1 --color=always --format="%C(red)a%x00%x00b%nc%x00" >raw &&
+	nul_to_q <raw | test_decode_color >actual &&
+	cat >expect <<-\EOF &&
+	<RED>aQQb<RESET>
+	<RED>cQ<RESET>
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'colors carry across lines with --graph' '
+	git log -1 --graph --color=always --format="%C(red)a%nb" >raw &&
+	test_decode_color <raw >actual &&
+	cat >expect <<-\EOF &&
+	* <RED>a<RESET>
+	<RED>|<RESET> <RED>b<RESET>
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'excessive color sequences are not replayed' '
+	reds=$(printf "%%C(red)%.0s" $(test_seq 100)) &&
+	git log -1 --color=always \
+		--format="%C(green)a%nb%n${reds}c%nd" >raw &&
+	test_decode_color <raw | sed "s/\(<RED>\)\{100\}c/<REDS>c/" >actual &&
+	cat >expect <<-\EOF &&
+	<GREEN>a<RESET>
+	<GREEN>b<RESET>
+	<GREEN><REDS>c
+	d<RESET>
+	EOF
+	test_cmp expect actual
+'
+
 # --date=[XXX] and corresponding %a[X] %c[X] format equivalency
 test_expect_success '--date=iso-strict %ad%cd is the same as %aI%cI' '
 	git log --format=%ad%n%cd --date=iso-strict >expected &&

Range-diff against v3:
1:  465fb3fa82 ! 1:  b88794dbf4 pretty: fix lost and leaked colors at line breaks
    @@ Commit message
         Secondly, colors that are still active at the end of a line can leak
         into what follows. For example, with --graph, "%C(red)%s" also colors a
         '*' commit marker at the start of the next line, because unlike the '|',
    -    '/' and '\' edges, it isn't colored. Attributes such as bold still leak
    -    into the edges, though, as the graph only resets colors after each one.
    +    '/' and '\' edges, it isn't colored. Attributes such as bold also leak
    +    into the first edge, as the graph only resets colors after each edge.
     
         The default log formats as well as git grep and diff avoid both problems
         by ensuring that the coloring of each line is self-contained: they do
    @@ Commit message
         before it, so it is unlikely to be used deliberately, and missing one
         merely adds to the replayed sequences.
     
    +    However, a malicious commit message could make the output size quadratic
    +    by adding colors on each line without ever resetting them. Therefore, if
    +    the collected colors exceed a limit well above what sensible formats
    +    need, leave the rest of the output as is, apart from the final reset.
    +
         To keep overhead to a minimum, avoid buffer inserts and use memchr() and
         strcspn() to skip to escapes and newlines. If there are no escapes, the
         only cost is an unsuccessful memchr() call. The buffer is only copied if
    @@ Commit message
     
         Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
     
    + ## Documentation/pretty-formats.adoc ##
    +@@ Documentation/pretty-formats.adoc: The placeholders are:
    + 	    including this format and anything else git might color).
    + 	    `auto` alone (i.e. ++%C(auto)++) will turn on auto coloring
    + 	    on the next placeholders until the color is switched
    +-	    again.
    ++	    again. When color is enabled, colors remain in effect across
    ++	    line breaks until reset, and are reset automatically at the
    ++	    end of each commit's output.
    + ++%m++:: left (`<`), right (`>`) or boundary (`-`) mark
    + ++%w(++`[<w>[,<i1>[,<i2>]]]`++)++:: switch line wrapping, like the `-w` option of
    + 			    linkgit:git-shortlog[1].
    +
      ## pretty.c ##
     @@ pretty.c: void userformat_find_requirements(const char *fmt, struct userformat_want *w)
      	}
    @@ pretty.c: void userformat_find_requirements(const char *fmt, struct userformat_w
     + * Resets, which have a zero or empty code, are only recognized at the start of
     + * a sequence. They make little sense elsewhere, and missing one merely adds to
     + * the replayed sequences.
    ++ *
    ++ * If the color sequences since the last reset become excessive, the rest is
    ++ * left as is, to avoid quadratic output size.
     + */
     +static void make_line_colors_self_contained(struct strbuf *sb, size_t start)
     +{
    @@ pretty.c: void userformat_find_requirements(const char *fmt, struct userformat_w
     +
     +		if (esc_len) {
     +			/* collect the sequence if it's more than a reset */
    -+			if (!reset_only)
    ++			if (!reset_only) {
     +				strbuf_add(&colors, p, esc_len);
    ++
    ++				/* give up on excessive color sequences */
    ++				if (colors.len > 4 * COLOR_MAXLEN)
    ++					break;
    ++			}
     +			p += esc_len;
     +		} else {
     +			/* skip anything else, including NULs */
    @@ t/t4205-log-pretty-formats.sh: test_expect_success 'strbuf_utf8_replace() not pr
     +	EOF
     +	test_cmp expect actual
     +'
    ++
    ++test_expect_success 'excessive color sequences are not replayed' '
    ++	reds=$(printf "%%C(red)%.0s" $(test_seq 100)) &&
    ++	git log -1 --color=always \
    ++		--format="%C(green)a%nb%n${reds}c%nd" >raw &&
    ++	test_decode_color <raw | sed "s/\(<RED>\)\{100\}c/<REDS>c/" >actual &&
    ++	cat >expect <<-\EOF &&
    ++	<GREEN>a<RESET>
    ++	<GREEN>b<RESET>
    ++	<GREEN><REDS>c
    ++	d<RESET>
    ++	EOF
    ++	test_cmp expect actual
    ++'
     +
      # --date=[XXX] and corresponding %a[X] %c[X] format equivalency
      test_expect_success '--date=iso-strict %ad%cd is the same as %aI%cI' '
-- 
2.98.GIT

