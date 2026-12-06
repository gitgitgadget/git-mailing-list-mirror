Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594419;
	b=KaW1VwS0luyQT5iGQEEvyZyVeYERdKIL+buFgELTjZOeeMZcIG2JFpvAi68ZZsBLJc2h
	 M1sNkO6R+sN735Kku6EonkBsw2+dPuYs/1hesZQ/RNf6vIzOSk098MPwWfFNSE1bBpFCR
	 CV+r/fJyxIaGhEYwqjuUgPG2ZbAChetcw71a5R9SDx0m3zUGKSD3xNK3xUQ41wMZzL3X5
	 MWnOkQLuJQkJ7rxrXHqJfTo4/e0JIEq0VFiFkOLt9UKc+3YbTHKsuqOaCP6ZaTdGrSKXq
	 245CWslVnFcC5pMUOMEQkdoORFh9pSm6ePg4McThTgVx+ebakgPopcM3jACc+RoXbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/00kgubjUCzxD9W+ffRkJy+EFR6Qwo2BqAIfcVcv+lE=;
	b=aOLQSJ23WkB1Yi/1Tno2Q1bVI8E56h+fjxOTAHXbG8uajxMdFGtHmX/MQ8IkZoCLgeNP
	 WrRxwOjf443A0NtjAFs7ZAPl+ASEjmajWv5RyS53m+8E1KaOmSVevvUWrsIAe9Eeg4YSq
	 GaFh2viWxj/J8j6y2yTHgExYBh23YLSeesunTNHvIfyQqnhKuJasxDl7dU59z6ht1+LR1
	 vLS06akxPpEnd/12sxiVd53CIZ4VI7DJ3c5kVhMqN4BudR+prXChFnRCgR2Z0CrTpK+VW
	 nDCHv8HzRh5pk4N/9fvLLZUqIbAKnUjYpZKgGK7Bl/KDuVh9tbtRUvrYq1PTHGPn9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLjj7PEk;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8245606A330
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 22:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8245606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLjj7PEk
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so15077531fa.3
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 14:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594417; x=1797199217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/00kgubjUCzxD9W+ffRkJy+EFR6Qwo2BqAIfcVcv+lE=;
        b=yLjj7PEkuVquU5kV6ZqJ1UNh3dQUI/VNG9BCPn4xLshiDpmur1H5uxWydqXnUs01jD
         avQlJLzccb+Pyeep2iWCAgTWRhV+m+Tvs+Jm0IkVS8+DJ6iUKIs4DTNiMbs2Ys/RH5mB
         WTsxZCl/MgmGWyQZj9sKvdfaC6dwB+1FaGaZKYhc+rnpi2VMmyF7oUNxDcvV205mnF7m
         xd5eOVhDZagR5U+EIu5dNVF9Hjpvv0QwTSGUExRW6YLwKRh+RvUpkAyU3S0TG0VOGh0a
         2apwwDI7VLqnF23NPQdzmk0XPg1Q5FnjRecUzK/SF/fDYAs4l5AbpKCJVSn3WcB5G5qk
         Z6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594417; x=1797199217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/00kgubjUCzxD9W+ffRkJy+EFR6Qwo2BqAIfcVcv+lE=;
        b=p+o4aATquJd67pAdwP4cHFCQplVOueWO944oxrFkOQfSIPSzCN+zJzqJOBHETWB4oy
         Iz1L+G7VjzKJtx/+OyWKgQI0FvWk9TwGV3+Hk78iYolcsUiljxvPurIaiQXbPH4xPVpL
         efZI0OKJixTJnhwucbsLHBMCtIhU3aKCpMaa7usiTUkgGa0fHt6zSsFEGsy+muMz6CFT
         hDZnFprcoz3/WH35vcPJ99HG8AfyTMC3VgxYN9WvrzTYQEP/N9kfeh+6sUxiEZnhR6fY
         Z708b8jxaWut/RvG3ESeUzFUjXT/zXF1E8x7Em7L/stMmD1pSttbZkbkubf53O08vAuD
         SoFg==
X-Gm-Message-State: AB4q+uHHl2cHJhitUkGcUQOqqbqQul4UpBuIQ/a89jM0JldodymH1YLz
	8CmKOHLrOxXu1nVG/OCGZx/evOTkujsg1qpnkk3sVg0h9s0FTNJ2ZZTYN7U5YA==
X-Gm-Gg: AZFdTZejrx+LQtoNx6Nrz314dfG/gXUfdDXWjPWCg/LhFsNJ0DDdGgePlyFUYvKeeFq
	EGgirXpSVsGstwXGdtm0yMCtjzeyYlyBZ9xasd2+0M8FYtm3wPfIYQvWfAjc5EDlPrFoVsk7CY6
	7pIF7cWmr44LEmnO3eLFKBCrIWvlR7mBVG2ZH3U34ZUrH1ZcwazyDbDtgLEB6cqF4K2Z6IutGD3
	X0EpYZhx6dDU0K+v23077BEODFOrZ/Z6dZOS6k4QWZ+RrmKpSKw/Pk3MuyJ2Od8r/jJHhX8mxxd
	q0U1wu46NMeKFitqNKKYXHGVD3Lo3zNGV3r6YqwfLvDIhE9jHxqJ1lzUxQcYf6gVRXijMFj68ZB
	xvmATq8YxqT/AecZHaYd9qy36WgXhq3n+O/5J/D827hW590DwRRYwm0D/jLt6gcQDNokj1z5PWS
	WlHJKCGnv7YJzDi56ZphxXlcz6/xcihXm/j2sLiMOTN8fofUdrlQoL4hn8UrZfH0+U7iDpfNJRL
	aOXavuNrEy2FWZGNdju29ZjWo+rNxjjHxJtn7lFqQ43x7mViw5ogWUGYY0UnZhzj+W9EotoyEKs
	uT/icL/yBmBNA/z0lG/ldAFLbrCSyM43a5DOJ0nWMtE5C1Z6h1xDWTxYFGuVEJTPVG5KNGNVhiR
	/bHuui8VufCEF7GcPPxx2wnkZDeUFGleQUEQn41CHCQEUkA==
X-Received: by 2002:a2e:a9aa:0:b0:3af:ef91:e006 with SMTP id 38308e7fff4ca-3b00445db7bmr22755451fa.15.1796594416720;
        Sun, 06 Dec 2026 14:00:16 -0800 (PST)
Received: from localhost ([2001:2043:be0a:d700:bd32:e7e3:cfbd:5b51])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02126ff78sm8589291fa.4.2026.12.06.14.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:00:16 -0800 (PST)
Sender: Erik <erik88@gmail.com>
From: Erik Cervin-Edin <erik@cervined.in>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com,
	Erik Cervin-Edin <erik@cervined.in>
Subject: [PATCH v6 3/3] commit: allow -c/-C for all --fixup variants
Date: Sun,  6 Dec 2026 22:59:45 +0100
Message-ID: <63ea0582804e83fce2a2f61732e804f78b488f3e.1796594372.git.erik@cervined.in>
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

The fixup code path in prepare_to_commit() only knows how to take a
message body from -m or -F.  Now that the previous commit allows -m and
-F for all --fixup variants, -c/-C are the odd ones out.

Teach the fixup path to take the message body from the commit given to
-c/-C, using prepare_amend_commit() as --fixup=amend does when no
message source is given.

The main motivation is consistency: with -c/-C allowed, every message
option works with every --fixup variant, and there's no exception to
document or remember.  Using -c/-C under --fixup is admittedly niche,
but not useless; for example, rewording commit Y based on X's message
after an earlier rebase split X into X' and Y, when Y wasn't reworded at
the time:

    git commit --fixup=reword:Y -c X

Like --fixup=amend, this copies only the body when the source itself is
an "amend!" commit.  Under --fixup the subject is always generated, and
the body of an "amend!" commit is the message intended for its target,
so copying its "amend!" line would leave it in the final message after
autosquash.  This also means that "git commit --fixup=amend:X -C X"
produces the same message as "GIT_EDITOR=: git commit --fixup=amend:X".

Plain --fixup turns the editor off.  Keep it on when using -c, so that
-c isn't silently treated like -C.

The incompatibility check grouping -C, -c, and --fixup can go away
entirely, as -C and -c are already rejected together by the check that
groups them with -m and -F.

Helped-by: Phillip Wood <phillip.wood123@gmail.com>
Signed-off-by: Erik Cervin-Edin <erik@cervined.in>
---
 Documentation/git-commit.adoc             |  9 ++--
 builtin/commit.c                          | 26 +++++++---
 t/t7500-commit-template-squash-signoff.sh | 62 +++++++++++++++++++++--
 3 files changed, 82 insertions(+), 15 deletions(-)

diff --git a/Documentation/git-commit.adoc b/Documentation/git-commit.adoc
index 61efd29e66..98c50a3be5 100644
--- a/Documentation/git-commit.adoc
+++ b/Documentation/git-commit.adoc
@@ -102,8 +102,8 @@ include::diff-context-options.adoc[]
 +
 The commit created by plain `--fixup=<commit>` has a title
 composed of "fixup!" followed by the title of _<commit>_,
-and is recognized specially by `git rebase --autosquash`. The `-m`
-or `-F` option may be used to supplement the log message
+and is recognized specially by `git rebase --autosquash`. The `-m`,
+`-F`, `-C`, or `-c` option may be used to supplement the log message
 of the created commit, but the additional commentary will be thrown
 away once the "fixup!" commit is squashed into _<commit>_ by
 `git rebase --autosquash`.
@@ -112,8 +112,9 @@ The commit created by `--fixup=amend:<commit>` is similar but its
 title is instead prefixed with "amend!". The log message of
 _<commit>_ is copied into the log message of the "amend!" commit and
 opened in an editor so it can be refined. The replacement message may
-also be supplied directly using `-m` or `-F`, bypassing the
-need to open an editor. When `git rebase
+also be supplied directly using `-m`, `-F`, or `-C`, bypassing the
+need to open an editor, or using `-c` to open the editor pre-populated
+with the referenced commit's message. When `git rebase
 --autosquash` squashes the "amend!" commit into _<commit>_, the log
 message of _<commit>_ is replaced by the refined log message from the
 "amend!" commit. It is an error for the "amend!" commit's log message
diff --git a/builtin/commit.c b/builtin/commit.c
index e0fac284bc..8230e71abd 100644
--- a/builtin/commit.c
+++ b/builtin/commit.c
@@ -827,7 +827,7 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 			die_errno(_("could not read log file '%s'"),
 				  logfile);
 		hook_arg1 = "message";
-	} else if (use_message) {
+	} else if (use_message && !fixup_message) {
 		const char *buffer;
 		buffer = strstr(use_message_buffer, "\n\n");
 		if (buffer)
@@ -835,12 +835,20 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 		hook_arg1 = "commit";
 		hook_arg2 = use_message;
 	} else if (fixup_message) {
+		const char *refname = NULL;
+
 		hook_arg1 = "message";
-		if (!strcmp(fixup_prefix, "amend")) {
+		if (use_message)
+			refname = use_message;
+		else if (!strcmp(fixup_prefix, "amend"))
+			refname = fixup_commit;
+
+		if (refname) {
 			struct pretty_print_context ctx = {0};
-			struct commit *c = lookup_commit_reference_by_name(fixup_commit);
+			struct commit *c = lookup_commit_reference_by_name(refname);
+
 			if (!c)
-				die(_("could not lookup commit '%s'"), fixup_commit);
+				die(_("could not lookup commit '%s'"), refname);
 			ctx.output_encoding = get_commit_output_encoding();
 			prepare_amend_commit(c, &sb, &ctx);
 		}
@@ -1329,9 +1337,6 @@ static int parse_and_validate_options(int argc, const char *argv[],
 	}
 	if (fixup_message && squash_message)
 		die(_("options '%s' and '%s' cannot be used together"), "--squash", "--fixup");
-	die_for_incompatible_opt3(!!use_message, "-C",
-				  !!edit_message, "-c",
-				  !!fixup_message, "--fixup");
 	die_for_incompatible_opt4(have_option_m, "-m",
 				  !!edit_message, "-c",
 				  !!use_message, "-C",
@@ -1396,7 +1401,12 @@ static int parse_and_validate_options(int argc, const char *argv[],
 		} else {
 			fixup_commit = fixup_message;
 			fixup_prefix = "fixup";
-			use_editor = 0;
+			/*
+			 * The fixup! message needs no edit, except with -c,
+			 * which explicitly asks to edit it.
+			 */
+			if (!edit_message)
+				use_editor = 0;
 		}
 	}
 
diff --git a/t/t7500-commit-template-squash-signoff.sh b/t/t7500-commit-template-squash-signoff.sh
index a5c6295a77..510dd11e1e 100755
--- a/t/t7500-commit-template-squash-signoff.sh
+++ b/t/t7500-commit-template-squash-signoff.sh
@@ -492,6 +492,64 @@ test_expect_success 'commit --fixup works with -F' '
 	EOF
 '
 
+test_expect_success 'commit --fixup works with -c' '
+	commit_for_rebase_autosquash_setup &&
+	GIT_EDITOR="echo edited >>" git commit --fixup HEAD~ -c HEAD &&
+	test_commit_message HEAD <<-EOF
+	fixup! $(git log -1 --format=%s HEAD~2)
+
+	$(get_commit_msg HEAD~)
+
+	edited
+	EOF
+'
+
+test_expect_success 'commit --fixup=amend: works with -c' '
+	commit_for_rebase_autosquash_setup &&
+	GIT_EDITOR="echo edited >>" git commit --fixup=amend:HEAD -c HEAD~ &&
+	test_commit_message HEAD <<-EOF
+	amend! intermediate commit
+
+	target message subject line
+
+	target message body line 1
+	target message body line 2
+
+	edited
+	EOF
+'
+
+test_expect_success 'commit --fixup=amend:HEAD with -C HEAD and without have the same message' '
+	commit_for_rebase_autosquash_setup &&
+	start=$(git rev-parse HEAD) &&
+
+	git commit --fixup=amend:HEAD -C HEAD &&
+	git commit --fixup=amend:HEAD -C HEAD &&
+	git log -1 --pretty=%B >with-c &&
+
+	git reset --hard "$start" &&
+	git commit --fixup=amend:HEAD &&
+	git commit --fixup=amend:HEAD &&
+	git log -1 --pretty=%B >without-c &&
+
+	test_cmp with-c without-c
+'
+
+test_expect_success 'commit --fixup=amend: with -C copies full subject + body of squash commit' '
+	commit_for_rebase_autosquash_setup &&
+	git commit --squash HEAD~ -m "inner body" &&
+	echo "extra" >>foo &&
+	git add foo &&
+	git commit --fixup=amend:HEAD -C HEAD &&
+	test_commit_message HEAD <<-EOF
+	amend! squash! $(git log -1 --format=%s HEAD~3)
+
+	squash! $(git log -1 --format=%s HEAD~3)
+
+	inner body
+	EOF
+'
+
 test_expect_success 'commit --fixup=reword: works with -F' '
 	commit_for_rebase_autosquash_setup &&
 	echo "message from file" >msgfile &&
@@ -552,9 +610,7 @@ test_expect_success 'commit --squash works with editor' '
 test_expect_success 'invalid message options when using --fixup' '
 	echo changes >>foo &&
 	git add foo &&
-	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
-	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
-	test_must_fail git commit --fixup HEAD~1 -c HEAD~2
+	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2
 '
 
 cat >expected-template <<EOF
-- 
2.56.1.978.gcc9bcf3eaa

