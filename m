Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184407;
	b=5mWrVTokMtW/P88WDt8jnC4J0Ckecuc9A/Nz2yBzb7WsfevhXi/C3RMMMIdWEssfOtQ/
	 vWseE1YA/s31gEaoDgBLYZuDE6GZbIPW89ACQ/uD+g+nN72NdI+QptXYkSHm96oRVJAeJ
	 dpKFFCFoYm735853o8yWqnReoVWEdnyROlFPO5fB9MbBh10ccko799YuioKEkMK1WQnXy
	 CX61GAgcykKo4oRKbMx0pAvuAGusiyxAL6vpKosVEbZDtIhghiJH2Q7OEMvnbC+gZHHiu
	 3kXenSyQGIEkO3z92pMnHAHeNoew8FnwqBSp2eWqH25NU+1IRy0Ql8D9Jj/vRHbpx4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184407;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XP/IXSna9c6VCJKrZXBctSayloH1o+ITgyIwEee3qsQ=;
	b=vUxU0WnHFDG8B8Gr0zZ52lfaEZ1lgl8fP6THx9YtNW0PNyDoE+E1zOV+XrN3tKuWzNo1
	 4tfFzJ9wlXQE2A8PFUNcK67aGUviBbAmTguUQt3EnDgn4/+AxVB1J9qWHURsI24eWjhLI
	 pCLGhb9H80IK6kpio+7ft0o7N1MltWBwjYn/Rz5tCx+6XtF0ZMCqH02la0JMhvSqGQdSH
	 29x9F5CM6u6Lo/S+mOPtX3CLH3zY3RW7ueHC1NyTB0WZCaFnvoVbihY7+Zgjc0LjVeQvO
	 D+hJv+xec6UW8hU3dkfqVos9+unXNO7PS2kmuOPzYo2FezpgJisF4sjJLXdDWpo3Luw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aigeus.net;
	spf=pass smtp.mailfrom=aigeus.net;
	dkim=pass header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=B9OrsWKO;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BA5606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aigeus.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aigeus.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=B9OrsWKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aigeus.net;
	s=protonmail2; t=1798184402; x=1798443602;
	bh=XP/IXSna9c6VCJKrZXBctSayloH1o+ITgyIwEee3qsQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=B9OrsWKOI8pQdJgpSoxOe62QK3PGsD3Io9CXFmgBW54wBfSS+k6R9hkL4ohYrv4ga
	 OGfNN5rzunkiWx30X0my4/+ZOUUxgzs5L1uY4CRgRsD+VL0PfLrC/PXPEWzeLm+zXJ
	 0/bI6wBDZraDpQSBWHhtGCxcFrDP5Huhzo47Ih7hoxRvM3pzeqwg2lH4++0nTkCTcf
	 ma27jdWhXX2gZf0kToamjOf4vovd5wgzTfq6p6dl/aDDNyY+HRjLZ5RmKyeG6rI7ZI
	 t+Fct8Ebtf7mIcIWPkp1era9AanOHlzH+AAkGlMRj/ofSxJ+6SAtQx8LTBGR95QCam
	 N0ZkC7yEe65jg==
X-Pm-Submission-Id: 4jwd1F2nZsz1DDX6
From: "Aigeus" <info@aigeus.net>
To: "Junio C Hamano" <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: [PATCH v2] apply: reject /dev/null without a mode line
Date: Fri, 25 Dec 2026 10:36:13 +0300
Message-ID: <20261225073613.3b2b025531ff@aigeus.net>
In-Reply-To: <xmqqzetu2chj.fsf@gitster.g>
References: <20261224174200.3b2b025531ff@aigeus.net>
 <xmqqzetu2chj.fsf@gitster.g>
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

Changes since v1:
- Factor the two /dev/null checks at the end of parse_git_diff_header()
  into a single check_dev_null() helper and put braces around all
  branches (review by Junio C Hamano).
- The line counter starts at one, so zero is a safe "not seen" value.

On the name: "Aigeus" is a pseudonym I have used for a long time, and
many people know me by that name.  It identifies me and is not meant
to mislead.

 apply.c                    | 54 ++++++++++++++++++++++++++++++++++
 t/t4133-apply-filenames.sh | 59 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 113 insertions(+)

diff --git a/apply.c b/apply.c
index 627f2fcebe..b0a1202839 100644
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
@@ -1352,6 +1368,34 @@ static int check_header_line(int linenr, struct patch *patch)
 	return 0;
 }
 
+static int check_dev_null(const struct gitdiff_data *state,
+			  int dev_null_linenr,
+			  int is_mode_set,
+			  const char *line_name,
+			  const char *mode_name,
+			  int extension_linenr)
+{
+	if (!dev_null_linenr)
+		return 0;
+
+	if (is_mode_set > 0) {
+		if (state->patch_input_file)
+			error(_("git diff header has \"%s\" before \"%s\" at %s:%d"),
+			      line_name, mode_name, state->patch_input_file,
+			      extension_linenr);
+		else
+			error(_("git diff header has \"%s\" before \"%s\" (line %d)"),
+			      line_name, mode_name, extension_linenr);
+	} else if (state->patch_input_file) {
+		error(_("git apply: bad git-diff - unexpected /dev/null at %s:%d"),
+		      state->patch_input_file, dev_null_linenr);
+	} else {
+		error(_("git apply: bad git-diff - unexpected /dev/null on line %d"),
+		      dev_null_linenr);
+	}
+	return -128;
+}
+
 int parse_git_diff_header(struct strbuf *root,
 			  const char *patch_input_file,
 			  int *linenr,
@@ -1388,6 +1432,8 @@ int parse_git_diff_header(struct strbuf *root,
 	parse_hdr_state.patch_input_file = patch_input_file;
 	parse_hdr_state.linenr = *linenr;
 	parse_hdr_state.p_value = p_value;
+	parse_hdr_state.old_dev_null_linenr = 0;
+	parse_hdr_state.new_dev_null_linenr = 0;
 
 	for (offset = len ; size > 0 ; offset += len, size -= len, line += len, (*linenr)++) {
 		static const struct opentry {
@@ -1436,6 +1482,14 @@ int parse_git_diff_header(struct strbuf *root,
 	}
 
 done:
+	if (check_dev_null(&parse_hdr_state, parse_hdr_state.old_dev_null_linenr,
+			   patch->is_new, "---", "new file mode",
+			   patch->extension_linenr) < 0)
+		return -128;
+	if (check_dev_null(&parse_hdr_state, parse_hdr_state.new_dev_null_linenr,
+			   patch->is_delete, "+++", "deleted file mode",
+			   patch->extension_linenr) < 0)
+		return -128;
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
