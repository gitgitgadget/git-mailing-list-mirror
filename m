Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983573;
	b=yUUgylKDvmH+FA47ZZfGC5TlRckrVIquReSPMEXtuaCQuemgR3nGRNRqlURnpOUR0QA0
	 E/EEgwaUhecQUNn/gLlsvHVL285LX8LuQkar+u7nfWrEM8euRLKHNGuSOuP2olF5+Apk3
	 kyrZjLKjdV/vWtCs9enK3d7FJU9VgT4lq9NCRLrvYYG/ZNkccoX9iHwlf5hIS9hA9pdFW
	 lv8J+Im5q2X70Aro5728Cf994oxYR1nAb3Jx0HAeH69CkjuiOilpN6Hb1pndjhDtYShKE
	 a9swRzDEZ2XOZJkuQKDcdDkaen8pZ57va/f3SuZ16SXl+NqQC8+QaCb9xFENuZSYOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983573;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5uqbkspge9ajAun7CoPEugqo0s/zwTNHlwlr9rstxhs=;
	b=WjOXn8Yfp1bxcK00bDb0T8IAPKIDVQJBNm4rBNXmjl0rNJt3JduqS70G8xTBIaV2XLtx
	 Axjb1GSCpQBC+IEzymwu7W8RM13EyOHU4hlBCstWHfIoO8J9MSijjh8N6QyjR5IsLdyt3
	 jkKBwZjFhmg76PrnjMY80PN0Cw9Gt1O5BXu2dsitkbUY5Dr/G6DYJXPrs32Tjd59mewhL
	 hw80NXEv4bRAi1DRSYfr0ipTlknx6MpaxaHb0u7u4l21cQTOFLhhiD9Y2N9IPYE6ZGQFl
	 vcS+O+6s7+lOhwGhcWFPlTStdmxSpO/Ed2bHg1r8d8gKEWlEy4GhrhREvu/T82g60dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=cAuoCYpF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J6abfk4M;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB4B606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=cAuoCYpF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J6abfk4M
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 363EE7A030A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:52:52 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 18:52:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797983571; x=1798069971; bh=5uqbkspge9
	ajAun7CoPEugqo0s/zwTNHlwlr9rstxhs=; b=cAuoCYpFJ9AztsGF+L9cWuoirZ
	Vl8f1sZAb7W9kR8IeHoCx2kdQdzmFgk9QLNMELcuK8jnxsIVkWf1fV2TrkgFogXs
	+nmZG8CX7X06JA/10cCy42IpT5sdsTIIqsc60xNzcPpK3GaTkpdkea63GkS+Iw48
	crC72785Bpp2qR6FAsxgpCqbuYt+5B6Ic2nSikNdLIlzi+C37Xy3kTOSaLWu4PBr
	gku3QU3VaggtNcSXHcKZI3Lao7LAoAzoMacCkVABp+0Dd+ANIA6mx36LfZ3UziZl
	xZzJQJqR5m8PgkEoxf2PLwVo+Nv6+RuACg4rElODxWA+lHLXMrDFRZdV3hbg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797983571; x=1798069971; bh=5uqbkspge9ajAun7CoPEugqo0s/zwTNHlwl
	r9rstxhs=; b=J6abfk4MHZCVPHdQSjM/j+zahwUVi9HrKXqnljrLxtkRZsJ6Lm+
	bp4IsAs3ywTLhBEzKqRWla6+c2SOZ/pOtXTAi9q783kbizN9B1GUptxP1SndoEEz
	A+dzkL+CxbSXT1V+mxM9AubEQyo6gR1z4/bklcX5mn+XzUb9TuSvAJu3RvStooY6
	uCkbzG+tdiOIqPSz5QekYHZuYJA+aqeyKM4t23IEshkrrqEybnDv0vMCGHoy3JOp
	mDTYHjsuaWKza1eE0xchYE4jdjQ+z612ZBqtPD8QULqk2HsjEX1ysB/l8Nb/HNfY
	bw/s+cLfbWLWJQCvviuwwefDe5UT5rmVqSw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797983571; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:pfplvBCwsHPCcQvMkIKJmd8kjsoC6tAwZrqQXn3eaCtOKUy
	MdzLVx0zEaNa7a2qSCawUHKFTf4znKzKhLElpCP4MMJMCudHMY5t3T8XhIHUI4Dl
	c4InRTd9QjCSVQsjFcBMqiyzRTEYRKg4mGbk49XTgOvHUVvGw44mNFbY8QRV4ota
	f9hw1gvPZszLFa/YBCrGmWElznd6BxMztiGIsEcFtT9AdzYKpMx1zwmrsz+AZ1g2
	NhFezu3qOrE/qvDmrS98wqjsHbzELgHqOssrmV4NvTQm67IK2Qg/1Qb82rKJbG8/
	lV/Z+nRpytK4R0HhYmhhpZhIKgPWMZRi5RhCLKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:qoBKhraF5mKlI515nSdWIT3znDpOUsmce+3ViqWG7V4=:a6QzvXIVIbKQJh+sK+tNUPz8e1/6lB4+2bEjpAZGD0k=;
X-ME-Sender: <xms:Uw0ra494YzMBbj5vCBIQA_cMM7kS1y_KZgvsONJlwVBWLhoRWnRNfg>
    <xme:Uw0ra4LGUBdDD0IKy1VOsKPNgAxiUq8a9dj-YJYZr6ciHsMbDKm674WI_z5y6knbn
    h2SkI5O7f4nSHeeVGl5zPdMVfK-iVgP0q7MCONegXoSTep6PqktaA>
X-ME-Received: <xmr:Uw0ra7ZZE3C_y_G9PmjbdLnpbB6p54jLAnZdVNrpnNgC7RxP7o8rezFVGIh__nY5A8wfv--KRbE25rjYKH8LoRMv4C6WDpx3CA>
X-ME-Proxy-Cause: dmFkZTEDpmeJ4aq8OV+r39x76r26VLNazcnNlXkWxVMMXtSAP8/s4x3yOirttxXHIi1shU
    6+CjlEPkjKchL3+zER8V+MjtSFUHWRrwk/khhJIV08fGP1BzR//AlEzOKunk6f73TDImTX
    SXrDo1vcSo6MjJpEySNKEIdF39ullaoN+mnGTWzlxNcuHNXX/NM95XSEZvQmiFNMcAhTGo
    3M5U6VboDd1cmGKdGuoxKLsEATgnW00dpgCWQoLQ36jXtIedxIA14Rs5/TCKPcYBnqHDBw
    WNo0A44E3tH362YWOY/Vl86RVEPuRg18ZXJ8/wsBNV8soFRgmFSgwoUwcQfMabn2/eOrA+
    VtMwW21XrHY+u7exkJayMRjIiTl0g4gkhJtAbz/TzkeWdDfGJj8n6ixLKPl/424Idt2Oj+
    phCFym5ICGPnpu7tms9Meq29tnBpkfVK5LEZWKo5HJMs/mssh/O+kCmmfihWTZbEx3aUUb
    CP6UXWBqcoACoEUsz81B82XD/Y5pNOeogv2+o1ZjuYDqfpwqp/HGFFNWncJ4jp5iBr6IN5
    IXG2byj7W4LjgVRltM3AJdeRVJ8+S8oUuppRlaU4V2Hc8mNdFv//z8sbLlds3vuVbE/Alw
    clbOlxHSATS95PpdrWayWOlgP+CkFIPVte/ss/8V5sK5BbLiD1/QycYFB6XQ
X-ME-Proxy: <xmx:Uw0rayI6aYtCHX82SfriRaHeteuDjVWUgqGqpWorOOj0CymCsOhRqg>
    <xmx:Uw0raxDIwWOYkvLXNsRyeB0dlvZ2_N-jd11jjHJxSm5jJ-mMpOuAnw>
    <xmx:Uw0ra_oPkuxqtuMHNeY_2t7V27CCzqGQS6wACc-2ckQAsbJXSWKNAw>
    <xmx:Uw0ra0hz1uhynpdZ3lNRiNqSszSCnwAaG2alhzOCRzbYDBVvWlyEaQ>
    <xmx:Uw0ra0LnBFAG_JtKAhNaKX_SQvN8zuEIVo8PNjOpmlxAlVkMDrNrBJcq>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 18:52:51 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 2/2] ls-files: tailor --error-unmatch
 diagnostics to the listing
In-Reply-To: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com>
	(Christian Sagstetter's message of "Wed, 16 Dec 2026 22:37:25 -0800")
References: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com>
Date: Wed, 23 Dec 2026 08:52:50 +0900
Message-ID: <xmqqv74krhyl.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Christian Sagstetter <christian.sagstetter@gmail.com> writes:

> Resent with an inline diff to avoid line wrapping. No code changes.

--- >8 ---
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 22:37:25 -0800
Subject: [PATCH] ls-files: tailor --error-unmatch diagnostics to the listing

Run "git ls-files --others --error-unmatch Makefile" in Git's own
worktree. It says that Makefile did not match any file known to Git
and suggests adding it. Being tracked is precisely what keeps
Makefile out of that listing.

Let ls-files supply the error format to report_path_error()'s
existing loop so we still handle repeated pathspecs in one place.
Describe the files we searched, and give one hint for the listing.
For example, suggest --cached to someone looking for a tracked file
with --others. With --modified, a clean tracked file also fails to
match, so suggest checking the spelling and unstaged changes.

When no single category describes the listing, refer to the selected
files and suggest checking the options. This avoids guessing why a
particular path failed to match or scanning the worktree again.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
Signed-off-by: Junio C Hamano <gitster@pobox.com>
---
 builtin/ls-files.c                | 39 +++++++++++++++++++++++++++----
 dir.c                             | 10 ++++++--
 dir.h                             |  3 +++
 t/t3005-ls-files-relative.sh      |  6 ++---
 t/t3020-ls-files-error-unmatch.sh | 17 +++++++++++++-
 5 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index 1732a8a2a3..b9e447380a 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -588,6 +588,38 @@ static int option_parse_exclude_standard(const struct option *opt,
 	return 0;
 }
 
+static int report_unmatched_paths(const struct dir_struct *dir)
+{
+	int show_index = show_cached || show_stage;
+	const char *fmt, *hint;
+
+	/* A combined listing need not describe just one class of files. */
+	if (show_unmerged || show_killed || show_resolve_undo ||
+	    (dir->flags & DIR_SHOW_IGNORED) ||
+	    (show_others && (show_index || show_modified || show_deleted))) {
+		fmt = _("pathspec '%s' did not match any selected files");
+		hint = _("Check the path spelling and the file selection options.");
+	} else if (show_others) {
+		fmt = _("pathspec '%s' did not match any untracked files");
+		hint = _("Use --cached instead of --others to list tracked files.");
+	} else if (show_index) {
+		fmt = _("pathspec '%s' did not match any tracked files");
+		hint = _("Did you forget to 'git add'?");
+	} else if (show_modified) {
+		fmt = _("pathspec '%s' did not match any modified files");
+		hint = _("Check the path spelling and look for unstaged changes.");
+	} else {
+		fmt = _("pathspec '%s' did not match any deleted files");
+		hint = _("Check the path spelling and whether the deletion is already staged.");
+	}
+
+	if (!report_path_error_fmt(ps_matched, &pathspec, fmt))
+		return 0;
+	if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
+		advise("%s", hint);
+	return 1;
+}
+
 int cmd_ls_files(int argc,
 		 const char **argv,
 		 const char *cmd_prefix,
@@ -780,11 +812,8 @@ int cmd_ls_files(int argc,
 	if (show_resolve_undo)
 		show_ru_info(repo, repo->index);
 
-	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
-			advise(_("Did you forget to 'git add'?"));
-		ret = 1;
-	}
+	if (ps_matched)
+		ret = report_unmatched_paths(&dir);
 
 	string_list_clear(&exclude_list, 0);
 	dir_clear(&dir);
diff --git a/dir.c b/dir.c
index d896e7be4b..14090e6cd1 100644
--- a/dir.c
+++ b/dir.c
@@ -641,6 +641,13 @@ int submodule_path_match(struct index_state *istate,
 
 int report_path_error(const char *ps_matched,
 		      const struct pathspec *pathspec)
+{
+	return report_path_error_fmt(ps_matched, pathspec,
+				     _("pathspec '%s' did not match any file(s) known to git"));
+}
+
+int report_path_error_fmt(const char *ps_matched,
+			  const struct pathspec *pathspec, const char *fmt)
 {
 	/*
 	 * Make sure all pathspec matched; otherwise it is an error.
@@ -672,8 +679,7 @@ int report_path_error(const char *ps_matched,
 		if (found_dup)
 			continue;
 
-		error(_("pathspec '%s' did not match any file(s) known to git"),
-		      pathspec->items[num].original);
+		error(fmt, pathspec->items[num].original);
 		errors++;
 	}
 	return errors;
diff --git a/dir.h b/dir.h
index 83e0f648a8..1aeb7ccd2b 100644
--- a/dir.h
+++ b/dir.h
@@ -393,6 +393,9 @@ int simple_length(const char *match);
 int no_wildcard(const char *string);
 char *common_prefix(const struct pathspec *pathspec);
 int report_path_error(const char *ps_matched, const struct pathspec *pathspec);
+/* fmt takes a single %s for the original pathspec element. */
+int report_path_error_fmt(const char *ps_matched, const struct pathspec *pathspec,
+			  const char *fmt);
 int within_depth(const char *name, int namelen, int depth, int max_depth);
 
 int fill_directory(struct dir_struct *dir,
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index 77b91c330b..b53bb9c599 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -38,7 +38,7 @@ test_expect_success 'ls-files with mixed levels' '
 test_expect_success 'ls-files -c' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any tracked files\n" ../y* >expect.err &&
 		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
 		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out 2>actual.err &&
@@ -50,8 +50,8 @@ test_expect_success 'ls-files -c' '
 test_expect_success 'ls-files -o' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&
-		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any untracked files\n" ../x* >expect.err &&
+		echo "hint: Use --cached instead of --others to list tracked files." >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out 2>actual.err &&
 		test_cmp expect.out actual.out &&
diff --git a/t/t3020-ls-files-error-unmatch.sh b/t/t3020-ls-files-error-unmatch.sh
index 2649f50472..7b084629a0 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -27,7 +27,7 @@ test_expect_success 'git ls-files --error-unmatch should succeed with matched pa
 '
 
 test_expect_success 'disabling advice leaves the pathspec error intact' '
-	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s) known to git" >expect &&
+	echo "error: pathspec ${SQ}missing${SQ} did not match any tracked files" >expect &&
 	test_expect_code 1 git --no-advice ls-files --error-unmatch missing 2>err &&
 	test_cmp expect err &&
 	test_expect_code 1 git -c advice.lsFilesErrorUnmatch=false \
@@ -35,4 +35,19 @@ test_expect_success 'disabling advice leaves the pathspec error intact' '
 	test_cmp expect err
 '
 
+test_expect_success '--modified and --deleted exclude a clean tracked file' '
+	test_expect_code 1 git ls-files --modified --error-unmatch foo 2>err &&
+	test_grep "did not match any modified files" err &&
+	test_grep "^hint: .*unstaged changes" err &&
+	test_expect_code 1 git ls-files --deleted --error-unmatch foo 2>err &&
+	test_grep "did not match any deleted files" err &&
+	test_grep "^hint: .*deletion" err
+'
+
+test_expect_success 'a mixed listing does not assume a single type of file' '
+	test_expect_code 1 git ls-files --cached --others --error-unmatch missing 2>err &&
+	test_grep "did not match any selected files" err &&
+	test_grep "^hint: .*selection options" err
+'
+
 test_done
-- 
2.98.0-192-g36e7990ca5


