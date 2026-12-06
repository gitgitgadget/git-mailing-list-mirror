Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594418;
	b=AjOnY4/NwU0W018dF4bsKMVg+S/6kUPdyI6IdEjP4aq668QcVaYP3k5RjDcXezNQ0MAV
	 +Idq85/eB04thNPLQDRktVPwZUqJru9FEZ+ZXJ37nNs3PJUAZsP4Xl7gzycsvZ4FweDQS
	 siLVveEbtPBC5yi4QWgIK5ZjK/Pqhc16LYIQ3fm8wM/H5l+U+HCL8seKf/eMX2dy8qX25
	 cIDV8DcZ8bZB3m+Cm3VLx4aSgP8zNPKipQRxRjIgcg6qrC3BefwQ5FNGDUFSx+TJILF2h
	 XB3Y7Y/Y/B6H9gbelVoYhUmqHzFxi2xl0vCktL3YJZv3eAS+gZkTXaKhGYg5n8abfBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TaJiJMKOxihPn+kL5RFC3yd1TFG/rLa7vsWWy1LAbCA=;
	b=XOIbhHDviGK4lJIR9/6VoE7dgHkUFAmbwEfZud6WteGpFRW8Lv1SBXQ6dmpaA2XHEjb1
	 oX/pTXJ+/tRuMZgQaBhGCiWvUIKW/XHQlsADUrCCkrjMGHXIEwOQKx/etzmbnx5AJuS6i
	 2+p1ttsaJ9XhUKUSa2ZHqP/itpHeoY9KCVZwWyOuCMDjRVZ6fPze6CaPZjgS5gKV42m6V
	 h+4w3iJtzJKYE0u6nbv670RWx0VawTauXqQVXx5RwUElxudbWSO2YeRRdvEznJ2YjRrTK
	 hOd93RvI4908oz0vXMX70dEy5h6lzLxTyPgkbx/NjuYqCDr/3FVv4tS14HMOwY80Haw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liePEjj7;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B0606A333
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 22:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liePEjj7
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so7092681fa.2
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 14:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594416; x=1797199216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaJiJMKOxihPn+kL5RFC3yd1TFG/rLa7vsWWy1LAbCA=;
        b=liePEjj7CQiGilp2ncc0OLKifkI8iTJc3X0TIxLY+8mgoGhhR1xmWCHN4it2N9XnUI
         t9Lkt3XC8BoL/iPEWYtvevYR/nh3IR7vb6/cAI2PzQH3G/7Zo7CX1WQwBAlRjkDIgpU7
         dw73p9f7gMKgKxhBZMiOKmP9ZOcZ4otLOVPBT8WCJQjofjsMo4fI/qUAy4M8o9s0YhXT
         XTj+ytzC0yAeFmwwwl2jgHEUX4yp38ltAz+LqPPVTQ6W05LbEygnbuQcu1ttHyJzfU4s
         HxKKlVYr95lGlq3/CX6reSn7R4EmLx7EMoIPLycW9IOQp0JT8wiSB38Ii8jOjee0TCLm
         N7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594416; x=1797199216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaJiJMKOxihPn+kL5RFC3yd1TFG/rLa7vsWWy1LAbCA=;
        b=hfP6323cCr1K0H1yhst0yQ3j2lSPLt8IQVvbQ1lBSxFD/usIZcm/SMGZIOkLZNHGMN
         wC4p1j3hZlUhQRAlpJ3ZEdJfWGg7CC9h/ZrepjAEzVEs63PIieTsa6q/Bv4lrfn/iHrD
         G7BSjuv2qRhu1wgDswhqFV0VbYX1DgcX1wllT9EOCRWcC0hTHmWZpPbrnWEaDRU+m7LH
         J/HLIfzvqniQ1JRyVPy2xGfgGGwJsRdZ9Tm76E9t912Me6MrABMVQQN+BUcuiMxWU2CM
         Bg8nufct/62KF4UAThTpYO03+7DVbxBbpy+VuReudG1gJAzAxu9U5gcXz//cwNnx2nK9
         wbOw==
X-Gm-Message-State: AB4q+uHLpWOrbltMwJkBaHDX8rL8YeKCC1CNXJB68o3nH0g6YOG7tpu1
	om1gSIUoiXA08CTAkWnzqhdWgxYuKfJ06+tXcAEUuTq71ZC+aeELGsqoP2MiWw==
X-Gm-Gg: AZFdTZc4imm/mgNtjxXcnGveCMuQQMKYJwKQjGb8mrS8ZpK9i0/iZRHzcsgNb4vkJ2K
	GFTa0Dd1T1PvbBV0aj9yQ75f5TUYglPrLMzHFQtIXJja/0DXH89DNOrDfJCQgMAzGPo+FdAs886
	/agi4v92qYKvtqGkTCPW+oEcEHOQI1RrQQkDE+sjjYl1XE/S4Tf7jTRs+cNL9lnSBtODbnW7sBJ
	ImPaBQodEEvP/AFdslztYdQw/U4ukHy64didVSaUPbJ1UburJpbbq/VKG3WbLqZYhDVaCfUwPJD
	dQJBYpiBvqHgMMOXc7moSlQKudkYgYZdCHFEW3og1Fpz/xj1RSY3oAtithZMMrv69IXkFpjqTDG
	kKmcmSrDg0557jqx0nZly0Jn/myZKdvybiu24OPPtIAItfR010Qob6I6p9MQ6wmQ8VDKnrSUmW9
	Rtpez2HAgbe+vxUQmLsf6xaahMXgKPfwlFv9KSk5NmFv/T84WeErc4WxzwMk8zmVBTxL33tgm2D
	5x7GtAKTfCA9y5nccRJgzxJ1yfZS+JjtFONS/Qt809SrdC8XEv6a0CYwuYRAjjHtgax3U+ELOjP
	vrKwJscR7Jfp6dMzFnBP4zl/bSbyuy8pBV8WoL8txF8kVJ3k4Ad05jnkaZhltMZSFBYJCc5X8Um
	GvhMhVXbknok51+oIC7S1nxaUxvl73fxFl5rtZanbiWPK1mM=
X-Received: by 2002:a05:6512:3b94:b0:5c1:5c55:2d2d with SMTP id 2adb3069b0e04-5c3861aedf9mr2137234e87.26.1796594415670;
        Sun, 06 Dec 2026 14:00:15 -0800 (PST)
Received: from localhost ([2001:2043:be0a:d700:bd32:e7e3:cfbd:5b51])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm32450691fa.12.2026.12.06.14.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:00:15 -0800 (PST)
Sender: Erik <erik88@gmail.com>
From: Erik Cervin-Edin <erik@cervined.in>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com,
	Erik Cervin-Edin <erik@cervined.in>
Subject: [PATCH v6 2/3] commit: allow -m/-F for all --fixup variants
Date: Sun,  6 Dec 2026 22:59:44 +0100
Message-ID: <70100e5c428a18b82eed728c6c1f193c54f2c8a6.1796594372.git.erik@cervined.in>
X-Mailer: git-send-email 2.56.1.978.gcc9bcf3eaa
In-Reply-To: <cover.1796594372.git.erik@cervined.in>
References: <cover.1796594372.git.erik@cervined.in>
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

The ability to provide a commit message for git commit --fixup and its
variants is limited:

  * Plain --fixup accepts -m but not -F

  * The amend/reword variants accept a message only through an editor
    (or a GIT_EDITOR script standing in for one)

This makes the amend/reword variants poorly suited for non-interactive
workflows -- notably when using AI coding agents.

When --fixup learned to take -m [1], it was noted that other options
(-c/-C/-F) could also be supported, but were left out for lack of a
clear use case.  Later, when the amend suboption was introduced in [2],
-m was initially supported for amend fixups too, but was dropped for the
same reason [3].

The rejections of these options hark back to when --fixup was introduced
in [4], but as [1] noted, nothing inherently prevents supporting them.

The current patchwork of which options work with which --fixup variants
has no strong logic to it, and allowing all of them simplifies the
interface.

Allow -m and -F to supply the message body for all --fixup variants,
mirroring the flow of a regular commit.  With --fixup=amend/reword the
given message replaces the one that would otherwise be copied from the
target commit.  Options -c and -C are handled in the next commit.

1. 30884c9afc (commit: add support for --fixup <commit> -m"<extra
   message>", 2017-12-22)

2. 494d314a05 (commit: add amend suboption to --fixup to create amend!
   commit, 2021-03-15)

3. https://lore.kernel.org/git/xmqqft1o80pe.fsf@gitster.g/

4. d71b8ba7c9 (commit: --fixup option for use with rebase --autosquash,
   2010-11-02)

Helped-by: Junio C Hamano <gitster@pobox.com>
Helped-by: Phillip Wood <phillip.wood123@gmail.com>
Signed-off-by: Erik Cervin-Edin <erik@cervined.in>
---
 Documentation/git-commit.adoc             | 19 ++++----
 builtin/commit.c                          |  5 +-
 t/t7500-commit-template-squash-signoff.sh | 57 +++++++++++++++++------
 3 files changed, 53 insertions(+), 28 deletions(-)

diff --git a/Documentation/git-commit.adoc b/Documentation/git-commit.adoc
index 8329c1034b..61efd29e66 100644
--- a/Documentation/git-commit.adoc
+++ b/Documentation/git-commit.adoc
@@ -103,20 +103,21 @@ include::diff-context-options.adoc[]
 The commit created by plain `--fixup=<commit>` has a title
 composed of "fixup!" followed by the title of _<commit>_,
 and is recognized specially by `git rebase --autosquash`. The `-m`
-option may be used to supplement the log message of the created
-commit, but the additional commentary will be thrown away once the
-"fixup!" commit is squashed into _<commit>_ by
+or `-F` option may be used to supplement the log message
+of the created commit, but the additional commentary will be thrown
+away once the "fixup!" commit is squashed into _<commit>_ by
 `git rebase --autosquash`.
 +
 The commit created by `--fixup=amend:<commit>` is similar but its
 title is instead prefixed with "amend!". The log message of
 _<commit>_ is copied into the log message of the "amend!" commit and
-opened in an editor so it can be refined. When `git rebase
---autosquash` squashes the "amend!" commit into _<commit>_, the
-log message of _<commit>_ is replaced by the refined log message
-from the "amend!" commit. It is an error for the "amend!" commit's
-log message to be empty unless `--allow-empty-message` is
-specified.
+opened in an editor so it can be refined. The replacement message may
+also be supplied directly using `-m` or `-F`, bypassing the
+need to open an editor. When `git rebase
+--autosquash` squashes the "amend!" commit into _<commit>_, the log
+message of _<commit>_ is replaced by the refined log message from the
+"amend!" commit. It is an error for the "amend!" commit's log message
+to be empty unless `--allow-empty-message` is specified.
 +
 `--fixup=reword:<commit>` is shorthand for `--fixup=amend:<commit>
  --only`. It creates an "amend!" commit with only a log message
diff --git a/builtin/commit.c b/builtin/commit.c
index 698823d4fa..e0fac284bc 100644
--- a/builtin/commit.c
+++ b/builtin/commit.c
@@ -793,8 +793,6 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 		repo_format_commit_message(the_repository, c, fmt, &sb,
 					   &ctx);
 		free(fmt);
-		if (have_option_m && !strcmp(fixup_prefix, "amend"))
-			die(_("options '%s' and '%s:%s' cannot be used together"), "-m", "--fixup", fixup_message);
 	} else if (squash_message) {
 		/*
 		 * Insert the proper subject line before other commit
@@ -1331,9 +1329,8 @@ static int parse_and_validate_options(int argc, const char *argv[],
 	}
 	if (fixup_message && squash_message)
 		die(_("options '%s' and '%s' cannot be used together"), "--squash", "--fixup");
-	die_for_incompatible_opt4(!!use_message, "-C",
+	die_for_incompatible_opt3(!!use_message, "-C",
 				  !!edit_message, "-c",
-				  !!logfile, "-F",
 				  !!fixup_message, "--fixup");
 	die_for_incompatible_opt4(have_option_m, "-m",
 				  !!edit_message, "-c",
diff --git a/t/t7500-commit-template-squash-signoff.sh b/t/t7500-commit-template-squash-signoff.sh
index 5e782ad8d7..a5c6295a77 100755
--- a/t/t7500-commit-template-squash-signoff.sh
+++ b/t/t7500-commit-template-squash-signoff.sh
@@ -384,18 +384,24 @@ test_expect_success '--fixup=reword: ignores staged changes' '
 	test_cmp foo actual
 '
 
-test_expect_success '--fixup=reword: error out with -m option' '
+test_expect_success 'commit --fixup=reword: works with -m' '
 	commit_for_rebase_autosquash_setup &&
-	echo "fatal: options '\''-m'\'' and '\''--fixup:reword'\'' cannot be used together" >expect &&
-	test_must_fail git commit --fixup=reword:HEAD~ -m "reword commit message" 2>actual &&
-	test_cmp expect actual
+	git commit --fixup=reword:HEAD~ -m "reword commit message" &&
+	test_commit_message HEAD <<-EOF
+	amend! $(git log -1 --format=%s HEAD~2)
+
+	reword commit message
+	EOF
 '
 
-test_expect_success '--fixup=amend: error out with -m option' '
+test_expect_success 'commit --fixup=amend: works with -m' '
 	commit_for_rebase_autosquash_setup &&
-	echo "fatal: options '\''-m'\'' and '\''--fixup:amend'\'' cannot be used together" >expect &&
-	test_must_fail git commit --fixup=amend:HEAD~ -m "amend commit message" 2>actual &&
-	test_cmp expect actual
+	git commit --fixup=amend:HEAD~ -m "amend commit message" &&
+	test_commit_message HEAD <<-EOF
+	amend! $(git log -1 --format=%s HEAD~2)
+
+	amend commit message
+	EOF
 '
 
 test_expect_success 'consecutive amend! commits remove amend! line from commit msg body' '
@@ -432,6 +438,13 @@ test_expect_success 'deny to create amend! commit if its commit msg body is empt
 	test_cmp expected actual
 '
 
+test_expect_success 'deny to create amend! commit if -m is empty' '
+	commit_for_rebase_autosquash_setup &&
+	echo "Aborting commit due to empty commit message body." >expect &&
+	test_must_fail git commit --fixup=amend:HEAD~ -m "" 2>actual &&
+	test_cmp expect actual
+'
+
 test_expect_success 'amend! commit allows empty commit msg body with --allow-empty-message' '
 	commit_for_rebase_autosquash_setup &&
 	cat >expected <<-EOF &&
@@ -468,10 +481,26 @@ test_expect_success '--fixup=reword: give error with pathsec' '
 	test_cmp expect actual
 '
 
-test_expect_success '--fixup=reword: -F give error message' '
-	echo "fatal: options '\''-F'\'' and '\''--fixup'\'' cannot be used together" >expect &&
-	test_must_fail git commit --fixup=reword:HEAD~ -F msg  2>actual &&
-	test_cmp expect actual
+test_expect_success 'commit --fixup works with -F' '
+	commit_for_rebase_autosquash_setup &&
+	echo "message" >msgfile &&
+	git commit --fixup HEAD~ -F msgfile &&
+	test_commit_message HEAD <<-EOF
+	fixup! $(git log -1 --format=%s HEAD~2)
+
+	message
+	EOF
+'
+
+test_expect_success 'commit --fixup=reword: works with -F' '
+	commit_for_rebase_autosquash_setup &&
+	echo "message from file" >msgfile &&
+	git commit --fixup=reword:HEAD~ -F msgfile &&
+	test_commit_message HEAD <<-EOF
+	amend! $(git log -1 --format=%s HEAD~2)
+
+	$(cat msgfile)
+	EOF
 '
 
 test_expect_success 'commit --squash works with -F' '
@@ -522,12 +551,10 @@ test_expect_success 'commit --squash works with editor' '
 
 test_expect_success 'invalid message options when using --fixup' '
 	echo changes >>foo &&
-	echo "message" >log &&
 	git add foo &&
 	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
 	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
-	test_must_fail git commit --fixup HEAD~1 -c HEAD~2 &&
-	test_must_fail git commit --fixup HEAD~1 -F log
+	test_must_fail git commit --fixup HEAD~1 -c HEAD~2
 '
 
 cat >expected-template <<EOF
-- 
2.56.1.978.gcc9bcf3eaa

