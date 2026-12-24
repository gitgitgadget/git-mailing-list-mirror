Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134161;
	b=lyTocVEtFhBaYaL/frQW5ysfbi9JTsuSyhpXqMhj8s26sRObMnOtlr6v2fnf1NwF+UAS
	 Bkc8md9fig27IP4oF/2L94HUT4xswFJDChikbSh4xuvlkxgHwmocEIS3394lZwA66Gvrz
	 +BJByoEmI78yKHjxdhatqtn4Lu00VcyGl5ttOFGCX7WBTuO+c7fbqcZtOoVjSN5fOh6tU
	 flLK7Cw18SGnoT3dbWoJG6Y7eLgi19f09RBYOf92AVDc9s5sv4gP6mQWMZrqYpeQ2ta2u
	 SBaBXPfen2VcpuRdU2jXo44iWg06ki2bLdKdXkCqIzuiifHOouJ+un5fWdnbMot8hZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134161;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sPvaArhikaT+0goNMy227vOHAfkI9V1u7FRjFBOA0xo=;
	b=aNmg6qz+q+GboXeYG52VR4Vt3BFs96LG8/izhOBUcFSZe1s1Q81hm175ylVJl7Pt9feb
	 l+xCH2MzWiz94YUKTEYqfl266jA+lq0jMZfGp06x37fIVB50dRcNeSTD0fBS1LSgTHjMU
	 cvSMh4jgl79Olm1dwPHbKMQfQa5Fd8VSmiCANMhK5OLpKJomrqWKSkePN3ve3+p2ULkev
	 R8qG4DVfg9G1iPqQjx3HHXwHnQMaY5PHUhtKFOp+SUcw4I+/itXCv5+FxdOHUkM0hgVvJ
	 ng+2tnmnyY2gTYWmdYlzbkEOToMZexxF4eBAdQZeHoUhr3S2H53g5LquTFrNxHEtFuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aigeus.net;
	spf=pass smtp.mailfrom=aigeus.net;
	dkim=pass header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=a5I2kfhq;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F6F606A31F
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 17:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aigeus.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aigeus.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=a5I2kfhq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aigeus.net;
	s=protonmail2; t=1798134157; x=1798393357;
	bh=sPvaArhikaT+0goNMy227vOHAfkI9V1u7FRjFBOA0xo=;
	h=From:To:Subject:Date:Message-ID:From:To:Cc:Date:Subject:Reply-To:
	 Feedback-ID:Message-ID:BIMI-Selector;
	b=a5I2kfhqHEUBFXOSu6yTX9QqeAfnrTo9ggTHner+EJvfB9jzOCvDJjt5sFSreO6wQ
	 vnkorSEBbq8Zw/Go+AWGixYbVgXzzqQAiSPffGr9gVfGWWq2a/Lggd+oTI+Uf77n1f
	 xRzf/3NnE8DT9Z6qdt/VAC+pDcCDCVEOzY7U8ZVN5rXDzV9JrSyrUdVF8tfo3qZbuN
	 p6W9P6cFwxMUL0xfHfWDYyE6HWic/dDn7ywm1WP//ioAeW2jIiBh8XPQnfbpkilV8l
	 VwoYzgtxDNTqVIM3iOUid8P9Tysj0+K1+G51Kyd6Z0oQt1J//3T+fVs4UQ5M5Zl4gg
	 TTVcMmxVvVbNw==
X-Pm-Submission-Id: 4jwGR04St5z1DFT5
From: Aigeus <info@aigeus.net>
To: git@vger.kernel.org
Subject: [PATCH] apply: reject /dev/null without a mode line
Date: Thu, 24 Dec 2026 20:39:15 +0300
Message-ID: <20261224174200.3b2b025531ff@aigeus.net>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitdiff_verify_name() only recognizes "/dev/null" on a "---" or "+++"
line when patch->is_new or patch->is_delete has already been set by a
"new file mode" or "deleted file mode" line. Otherwise it passes the
line to find_name(), which strips one leading path component and turns
"/dev/null" into the name "dev/null".

So a git-style header without the mode line:

    diff --git a/f b/f
    --- a/f
    +++ /dev/null
    @@ -1 +0,0 @@
    -1

is applied by renaming f to a file literally named "dev/null", and
"git apply --check" reports no error. The same two-line header without
the "diff --git" line deletes f, and with the "deleted file mode" line
it deletes f as well. The creation form ("--- /dev/null" without "new
file mode") fails with "dev/null: No such file or directory". A
"--- /dev/null" before "deleted file mode", or a "+++ /dev/null" before
"new file mode", is silently accepted and the /dev/null is dropped.

Remember a /dev/null seen on a "---" or "+++" line while the matching
flag is not yet set. At the end of the header, report the existing
out-of-order error if the flag was set later, and otherwise reject the
header as an unexpected /dev/null.

Signed-off-by: Aigeus <info@aigeus.net>
---
 apply.c                    | 50 ++++++++++++++++++++++++++++++++
 t/t4133-apply-filenames.sh | 59 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 109 insertions(+)

diff --git a/apply.c b/apply.c
index 627f2fcebe..e8ccb9c876 100644
--- a/apply.c
+++ b/apply.c
@@ -46,6 +46,8 @@ struct gitdiff_data {
 	const char *patch_input_file;
 	int linenr;
 	int p_value;
+	int old_dev_null_linenr;
+	int new_dev_null_linenr;
 };
 
 static void git_apply_config(struct repository *repo)
@@ -946,6 +948,20 @@ static int gitdiff_verify_name(struct gitdiff_data *state,
 			       int side)
 {
 	if (!*name && !isnull) {
+		if (is_dev_null(line)) {
+			/*
+			 * The ---/+++ line names /dev/null but the header has
+			 * not (yet) said this is a creation or a deletion.
+			 * Remember where it appeared; a later "new file mode" or
+			 * "deleted file mode" line is reported as out of order,
+			 * and without one the /dev/null is unexpected.
+			 */
+			if (side == DIFF_OLD_NAME)
+				state->old_dev_null_linenr = state->linenr;
+			else
+				state->new_dev_null_linenr = state->linenr;
+			return 0;
+		}
 		*name = find_name(state->root, line, NULL, state->p_value, TERM_TAB);
 		return 0;
 	}
@@ -1388,6 +1404,8 @@ int parse_git_diff_header(struct strbuf *root,
 	parse_hdr_state.patch_input_file = patch_input_file;
 	parse_hdr_state.linenr = *linenr;
 	parse_hdr_state.p_value = p_value;
+	parse_hdr_state.old_dev_null_linenr = 0;
+	parse_hdr_state.new_dev_null_linenr = 0;
 
 	for (offset = len ; size > 0 ; offset += len, size -= len, line += len, (*linenr)++) {
 		static const struct opentry {
@@ -1436,6 +1454,38 @@ int parse_git_diff_header(struct strbuf *root,
 	}
 
 done:
+	if (parse_hdr_state.old_dev_null_linenr) {
+		if (patch->is_new > 0) {
+			if (patch_input_file)
+				error(_("git diff header has \"---\" before \"new file mode\" at %s:%d"),
+				      patch_input_file, patch->extension_linenr);
+			else
+				error(_("git diff header has \"---\" before \"new file mode\" (line %d)"),
+				      patch->extension_linenr);
+		} else if (patch_input_file)
+			error(_("git apply: bad git-diff - unexpected /dev/null at %s:%d"),
+			      patch_input_file, parse_hdr_state.old_dev_null_linenr);
+		else
+			error(_("git apply: bad git-diff - unexpected /dev/null on line %d"),
+			      parse_hdr_state.old_dev_null_linenr);
+		return -128;
+	}
+	if (parse_hdr_state.new_dev_null_linenr) {
+		if (patch->is_delete > 0) {
+			if (patch_input_file)
+				error(_("git diff header has \"+++\" before \"deleted file mode\" at %s:%d"),
+				      patch_input_file, patch->extension_linenr);
+			else
+				error(_("git diff header has \"+++\" before \"deleted file mode\" (line %d)"),
+				      patch->extension_linenr);
+		} else if (patch_input_file)
+			error(_("git apply: bad git-diff - unexpected /dev/null at %s:%d"),
+			      patch_input_file, parse_hdr_state.new_dev_null_linenr);
+		else
+			error(_("git apply: bad git-diff - unexpected /dev/null on line %d"),
+			      parse_hdr_state.new_dev_null_linenr);
+		return -128;
+	}
 	if (!patch->old_name && !patch->new_name) {
 		if (!patch->def_name) {
 			if (patch_input_file)
diff --git a/t/t4133-apply-filenames.sh b/t/t4133-apply-filenames.sh
index 43d67f2108..08b5ed84df 100755
--- a/t/t4133-apply-filenames.sh
+++ b/t/t4133-apply-filenames.sh
@@ -204,6 +204,65 @@ do
 	'
 done
 
+test_expect_success 'reject "+++ /dev/null" without "deleted file mode"' '
+	echo 1 >f &&
+	test_when_finished "rm -f f" &&
+	cat >dev_null_new.diff <<-\EOF &&
+	diff --git a/f b/f
+	--- a/f
+	+++ /dev/null
+	@@ -1 +0,0 @@
+	-1
+	EOF
+	test_must_fail git apply --check dev_null_new.diff 2>err &&
+	test_grep "unexpected /dev/null at dev_null_new.diff:3" err &&
+	echo 1 >expect &&
+	test_cmp expect f &&
+	test_path_is_missing dev/null
+'
+
+test_expect_success 'reject "--- /dev/null" without "new file mode"' '
+	cat >dev_null_old.diff <<-\EOF &&
+	diff --git a/f b/f
+	--- /dev/null
+	+++ b/f
+	@@ -0,0 +1 @@
+	+1
+	EOF
+	test_must_fail git apply --check dev_null_old.diff 2>err &&
+	test_grep "unexpected /dev/null at dev_null_old.diff:2" err &&
+	test_path_is_missing f
+'
+
+test_expect_success 'reject "--- /dev/null" before "deleted file mode"' '
+	echo 1 >f &&
+	test_when_finished "rm -f f" &&
+	cat >dev_null_before_delete.diff <<-\EOF &&
+	diff --git a/f b/f
+	--- /dev/null
+	deleted file mode 100644
+	@@ -1 +0,0 @@
+	-1
+	EOF
+	test_must_fail git apply --check dev_null_before_delete.diff 2>err &&
+	test_grep "unexpected /dev/null at dev_null_before_delete.diff:2" err &&
+	echo 1 >expect &&
+	test_cmp expect f
+'
+
+test_expect_success 'reject "+++ /dev/null" before "new file mode"' '
+	cat >new_dev_null_before_new.diff <<-\EOF &&
+	diff --git a/f b/f
+	+++ /dev/null
+	new file mode 100644
+	@@ -0,0 +1 @@
+	+1
+	EOF
+	test_must_fail git apply --check new_dev_null_before_new.diff 2>err &&
+	test_grep "unexpected /dev/null at new_dev_null_before_new.diff:2" err &&
+	test_path_is_missing f
+'
+
 test_expect_success 'reject "+++ /dev/null" before "deleted file mode"' '
 	cat >new_before_delete.diff <<-\EOF &&
 	diff --git a/f b/f
-- 
2.56.1

