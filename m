Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509376;
	b=o94WHFfQlUTr8/FgE8Z8B2q0FvFc6BmwNe2FX5fwEMzYz9AJXh6Yqh43tBERrLknkJDa
	 dCNsFxDHxXT02N5FizXiF6TkpzwK/h62OAFudl1BwxGkK7m3jbd/RpRcUkThDf+yQN5f1
	 +ZRhUxc6NQpFDn32M+eI8DNr1dBHyucAoRDzTOtAk6s4RViJNZF1sjmCT89+9wEa5d87t
	 yynUPmnEXA20/y1JV6hNL6CKbTdFyErvpoUDn5gcTfmMQhY/XaXEzYwMRz/bR/H9a+xSR
	 bLQsQWZ/md3xGR9GGbJK1wOjaaGdHsB5CPHvnG1uVNRQgHyJLDsDdjcJuCScoKUh+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=QgFWEl3a8S31pjARBjPd31VSoC20BFyf1bshx3z6j+I=;
	b=U6VKfi99LTnYySw0DB5u9cdyPyM2cTtfds1E5BHuyQEe6m4AfXyBO8zMhyo0dvqj1dET
	 2oblqkM0KBAoJzQE2aKahyXSw+h9//3jBsUyNHyCPmHbyL6HpxjQsH8sQDs3tF6yi9+eM
	 TbdTMAWEU44OOxurd1XPmzuCI2nkQR68PccZEuMPC4qA8sp+Mplpdf2wACj84U5nDL5GG
	 z/26WZCC0MIXK5UTg0Gk4I7+QuqP8UdeKxxS5Lyhs4KHEsNSn/N2rW5CiW/1CHlJYiheD
	 ffBRLh6VZAlV4q1SC9u1mMKX2tbpwEZXcJmF1/Gg/3pi9XESVXDlyCkuAVT3tERWXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1+ipouE;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455FC606A6BB
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 01:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455FC606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1+ipouE
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4030360b3a.2
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509376; x=1799114176; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QgFWEl3a8S31pjARBjPd31VSoC20BFyf1bshx3z6j+I=;
        b=j1+ipouEth1oQ4kYc9qHYtZvEHJj2WxRo07kU0xFkDll3bL9yyu5Oa4LmJINceOKFR
         xaQpLrbsQTH/4x0R61wzGw30VonpgcBJe7NVzdDCkG8JBMT3tayCfoGTGCCjQLv1MXjQ
         HHrngcPitZ6ZhZBVtEbb3txjQMeaF1vuDFsNL1LcXtRNvsAZG9FPCMllC8rR57cpU9ng
         A7xCayNMTJznkF7f6im9/xBGDuV9pKmZt5hw/74arShEMLAEfWbd3ugINKd7GNaLXEW+
         D2jvQDPATG9sXLbFclueoYSxQK0BpHi4RMOpvlz7IMHQDkyVuqd2Rv5sfmZu1J1oo4+/
         SsBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509376; x=1799114176;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QgFWEl3a8S31pjARBjPd31VSoC20BFyf1bshx3z6j+I=;
        b=y66P0/XSrDzO1QKnKIr+Is2F46NMGcYRe+cy/2SicMvO8JVbR6FTfK6Yd8lXu/YMeI
         gVPV2FrEyi7zNKtdz9leCV+XB3gLeDHDdlg55NWt4hFllknWgPs95DCLh3KXaG1BqJMQ
         EIRFjSfpg3sjJNbenKO42PDCivHHHg8UJJioH7FF/+bl9qV4ngNLbr2XMcYg0PgOxG2k
         m+OA+OxikZM+vgc+uDKhc1AUr8MRe8s6bvA93yQLjAkh9fPq+8CO/2wXdCGSfepiWobD
         kXt5SqWg96y4uCRNqfUdZ7Pc37zpAZTYnDZ0+ryeKCqgqD9VDHE7rB89ZBNt8rs/EGwc
         1rCg==
X-Gm-Message-State: AB4q+uHrbMGNLJoUFakyJYoh4SrC7YixzGRciulvsKsusxkSvrsbwDqQ
	xI1jpQwm5M4Pw1FWeiPZgXX331kpG0M9xSsZDl97mHpFf2YKXsldJT4ggm6LeQ==
X-Gm-Gg: AZFdTZcPvHo7sDDxvr4WMo/ihmkAcCUzcgR8So5aVjuUNgAhJxcmar19ohM7WcbpCQh
	P4oncQ/RntDdNpAaKQuOtH+sI03ObG86vyuwimg6GMGok1NpAbON91reSiLY+iTKXWemiW9Sj1+
	fAI3L/SiV7Q6LU7W3g0hXYzhLX8/0gFUzwLLpIPBLxjBtVNpwhernjmY7KrDrsdGf4Y+rUsYsSL
	LNCkxwUEpK+u/R/X8j/sg7nntYiHQopel2p5N+RMa4DpnnQ1bp6La1SQ5Qsn+Mrs6Dt0vWdEvzH
	5l3y82oLDfqH2ao1h8svdW0x5WeMzZQ0XVfdTq2E5hy89i6A+30YGkkoQTsUMrpPVzSJGXPOU5h
	MdcNl24YPUbpGb5Mo3HOlEz1IQzakWdP/qk0c0FryQfEWBRS32/OMDKIIjPVQkjuVD+1XO0AtkT
	tnsaJcUZtcAlEm2aL7JlDh6YAJx7LQnYYdVEav4WnjGjU2NuhtzVnlpSz7BG2z9z5ZDMd1/vYDx
	/m4a+4e6Avqs2UomY9TlV/7+zhsux4yje+6fL9ip/np+e3EcOBFSlO0RvOdyO+e/PWPR/C9zlFZ
	eWHqQT2T3ZQPGetyjM/t37KSPZ82CEr2LNNIBb0GEGMa5Uvo1YMmS+4rIOwr+8qy582wP0Jy+Gr
	OHLrAmT16oUPRBz0uEQ==
X-Received: by 2002:a05:6a00:a244:b0:890:a995:1f56 with SMTP id d2e1a72fcca58-8f274dd3322mr17760872b3a.17.1798509375536;
        Mon, 28 Dec 2026 17:56:15 -0800 (PST)
Received: from [172.26.70.161] ([220.203.38.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm21189974b3a.18.2026.12.28.17.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:56:15 -0800 (PST)
From: Zhenao Chen <huocaijiasuo@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2] bugreport, diagnose: fix crash with --no-suffix
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Tue, 29 Dec 2026 09:54:21 +0800
Message-ID: <179850926128.12708.2872728525324052817@gmail.com>

'git bugreport --diagnose --no-suffix' segfaults, and so does
'git diagnose --no-suffix'.

--no-suffix makes parse-options set option_suffix to NULL. The
bugreport report path already checks for that since b3b57c69da
(bugreport.c: fix a crash in 'git bugreport' with '--no-suffix'
option, 2024-03-14), but the diagnostics zip path in bugreport
and the archive path in diagnose still pass option_suffix
straight to strbuf_addftime(), which dereferences it.

Guard the suffix in both places, the same way the report path
does, so the archive is named git-diagnostics.zip when no
suffix is requested. Also document --no-suffix for git
diagnose, whose usage and documentation did not mention it.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v2:
- Resend via a proper plain-text route; v1 was mangled in transit
  (tabs flattened, long lines wrapped, part of the diff lost).
- Commit message: single quotes instead of backticks, and drop the
  sentence about the regression tests, as Junio suggested.
- Code unchanged.

 Documentation/git-diagnose.adoc | 6 +++++-
 builtin/bugreport.c             | 8 ++++++--
 builtin/diagnose.c              | 11 ++++++++---
 t/t0091-bugreport.sh            | 7 +++++++
 t/t0092-diagnose.sh             | 6 ++++++
 5 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/Documentation/git-diagnose.adoc b/Documentation/git-diagnose.adoc
index 0711959e6f..d770d37709 100644
--- a/Documentation/git-diagnose.adoc
+++ b/Documentation/git-diagnose.adoc
@@ -8,7 +8,8 @@ git-diagnose - Generate a zip archive of diagnostic information
 SYNOPSIS
 --------
 [verse]
-'git diagnose' [(-o | --output-directory) <path>] [(-s | --suffix) <format>]
+'git diagnose' [(-o | --output-directory) <path>]
+	       [(-s | --suffix) <format> | --no-suffix]
 	       [--mode=<mode>]
 
 DESCRIPTION
@@ -44,10 +45,13 @@ OPTIONS
 
 -s <format>::
 --suffix <format>::
+--no-suffix::
 	Specify an alternate suffix for the diagnostics archive name, to create
 	a file named 'git-diagnostics-<formatted-suffix>'. This should take the
 	form of a strftime(3) format string; the current local time will be
 	used.
+	`--no-suffix` disables the suffix and the archive is just named
+	`git-diagnostics.zip` without any disambiguation measure.
 
 --mode=(stats|all)::
 	Specify the type of diagnostics that should be collected. The default behavior
diff --git a/builtin/bugreport.c b/builtin/bugreport.c
index f78c3f2aed..ceaffa61f0 100644
--- a/builtin/bugreport.c
+++ b/builtin/bugreport.c
@@ -154,8 +154,12 @@ int cmd_bugreport(int argc,
 	if (diagnose != DIAGNOSE_NONE) {
 		struct strbuf zip_path = STRBUF_INIT;
 		strbuf_add(&zip_path, report_path.buf, output_path_len);
-		strbuf_addstr(&zip_path, "git-diagnostics-");
-		strbuf_addftime(&zip_path, option_suffix, localtime_r(&now, &tm), 0, 0);
+		strbuf_addstr(&zip_path, "git-diagnostics");
+		if (option_suffix) {
+			strbuf_addch(&zip_path, '-');
+			strbuf_addftime(&zip_path, option_suffix,
+					localtime_r(&now, &tm), 0, 0);
+		}
 		strbuf_addstr(&zip_path, ".zip");
 
 		if (create_diagnostics_archive(the_repository, &zip_path, diagnose))
diff --git a/builtin/diagnose.c b/builtin/diagnose.c
index ec86d66389..1490be7389 100644
--- a/builtin/diagnose.c
+++ b/builtin/diagnose.c
@@ -8,7 +8,8 @@
 #include "diagnose.h"
 
 static const char * const diagnose_usage[] = {
-	N_("git diagnose [(-o | --output-directory) <path>] [(-s | --suffix) <format>]\n"
+	N_("git diagnose [(-o | --output-directory) <path>]\n"
+	   "             [(-s | --suffix) <format> | --no-suffix]\n"
 	   "             [--mode=<mode>]"),
 	NULL
 };
@@ -46,8 +47,12 @@ int cmd_diagnose(int argc,
 	strbuf_addstr(&zip_path, prefixed_filename);
 	strbuf_complete(&zip_path, '/');
 
-	strbuf_addstr(&zip_path, "git-diagnostics-");
-	strbuf_addftime(&zip_path, option_suffix, localtime_r(&now, &tm), 0, 0);
+	strbuf_addstr(&zip_path, "git-diagnostics");
+	if (option_suffix) {
+		strbuf_addch(&zip_path, '-');
+		strbuf_addftime(&zip_path, option_suffix,
+				localtime_r(&now, &tm), 0, 0);
+	}
 	strbuf_addstr(&zip_path, ".zip");
 
 	switch (safe_create_leading_directories(the_repository, zip_path.buf)) {
diff --git a/t/t0091-bugreport.sh b/t/t0091-bugreport.sh
index 81ed41742c..14e53ae201 100755
--- a/t/t0091-bugreport.sh
+++ b/t/t0091-bugreport.sh
@@ -129,6 +129,13 @@ test_expect_success UNZIP '--diagnose creates diagnostics zip archive' '
 	! "$GIT_UNZIP" -l "$zip_path" | grep ".git/"
 '
 
+test_expect_success '--diagnose --no-suffix creates diagnostics zip archive' '
+	test_when_finished rm -rf report &&
+	git bugreport --diagnose --no-suffix -o report >out &&
+	test_path_is_file report/git-bugreport.txt &&
+	test_path_is_file report/git-diagnostics.zip
+'
+
 test_expect_success UNZIP '--diagnose=stats excludes .git dir contents' '
 	test_when_finished rm -rf report &&
 
diff --git a/t/t0092-diagnose.sh b/t/t0092-diagnose.sh
index 0bc2b1ed5c..fc4451e297 100755
--- a/t/t0092-diagnose.sh
+++ b/t/t0092-diagnose.sh
@@ -68,4 +68,10 @@ test_expect_success UNZIP '--mode=all includes .git dir contents' '
 	test_file_not_empty out
 '
 
+test_expect_success '--no-suffix creates diagnostics zip archive' '
+	test_when_finished rm -rf report &&
+	git diagnose --no-suffix -o report >out &&
+	test_path_is_file report/git-diagnostics.zip
+'
+
 test_done

