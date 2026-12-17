Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489306;
	b=MhrXwDkcEeAzH5JKCD0UJV1kYgUtXF2bSqN+kLzJ8H69aoXh/LkTkMtkezVTRMSXfUdV
	 iZfIqs57/cAYJXfokjFAN2ZoCipcNmYCyWB2VHSGJF8X4nYljQGz1ON/4GefTsukg6T1t
	 JTebd+A24trvI7k2bN3Zc2D5QXuj5yB/b6z/KclwWbhbou1jrQuAD9zZMkZSdlP803xlv
	 sFAJ3ZJalb3YhjZzZCprBP0ZIt/lrjQZRD+QC6VFI82enq0kC58i10FgFIC/BhfePCK0q
	 8bJfh+kBrBTO0OKoVHZRyelyP6Tnoo/OFS2b2z42rtfKK247GT9sUjsTK2pZiQfh+4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Dd6/w4hxFUUMpWPyRvXhzs7r0AErWR9lWcKJCpT7aSc=;
	b=K4zdrDm5IWt2riPbYGM38iSL9+/BzLb8kHflt6xR6r4vU9g8ktTrCErSVXfZ24+eVPvO
	 6gZ+pCAg7lsMT0IKV24hxJ+tZt3fT7+FzOPkzweuKTE2x8E3oOTrKvJyi9R8/QBLXLeY+
	 12byLxJ3LuGJzb37v6OGWGekX6ik4oGJEPxieD6wK+na3hES2mYDTYNAMYUte97l0Zpt1
	 7HOz+DU/tPLpS6gQuA7vAJ4v6Zn5dbzG17w03s/988qefSKDvewXhPzSsXjJ8oHKSNgOf
	 gD9P45N+VyjDP262XkvnPwvCft2lcVrE1HqjJImKkkQeLZG/xFMsGv3a/RLQKIAQdwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlKDSS2j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530ED606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlKDSS2j
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4a77761ff8aso233436fac.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:35:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489305; cv=none;
        d=google.com; s=arc-20260327;
        b=Mvpip1P3xyQF6OnWxGD9LIu7AHJAPTVSn9vJ8P3B0AX7+DIg0W9Qz18FyiuS6eJWpt
         tCfZ0cT62mjDY4MJF906cWX9DLTv1YPXWNN3iY7AgfnP3k9vHtDu2JPcz1qQFZr3IOLo
         8FKlyumVMd6bjai5RNBWjYtKSyeaS5JtsOdYCMjiyFYLjSD7hy/kePaQlidDrJMgC/LE
         tvEVHGYNdUwklFwTdRB1zDbLHq82iJgLGGirO/ABlkh3zh7CNdD2ImGS9KiLlBun9PQn
         cqJe298H5FvCsbsB5pL0JQAamOCEK5DSxNjCK4p5Ykr9hMb09Y7jb4X/gN0iDYgEmbFC
         dz/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Dd6/w4hxFUUMpWPyRvXhzs7r0AErWR9lWcKJCpT7aSc=;
        fh=mKKDE1BltftIrVGBfZkLs5NTy7eSiPHLeuQL/NjyPzM=;
        b=EGFHKxpvj0scOTCxvt949KZZQOR6ETAms1qsujySbMTKkugs4NeU/erBWrK2UHG4sF
         s6lgAnacL9ilXGJE3H3iH+Rc1S0YoZ+kuRa2jPctLl4G/BE4IUYZ7CeWiLMGzoUBAY7o
         htnEBi0jIWIQlNa6oEE7Z5hL5YSbRszAibqOsBi8lnGKr0w6QwYTtRBBOmrBGO7S1hm1
         0iqNg7vRUku+dnW33oO82AeLIXSeI6t+8HAeFPUNz40dgX8uo7oAoRlHbFgdPPLSwK/D
         43RHObbdE73AEpmkL3GpCCenNf1bxeWSNZPKLpqXwQBTFFN5G7BSUIDUz6DZtXo6KY+h
         yySg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489305; x=1798094105; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dd6/w4hxFUUMpWPyRvXhzs7r0AErWR9lWcKJCpT7aSc=;
        b=qlKDSS2jgJtlEQzuc6CZDrl5OPL66lFQEVohc1jW0UdOBFrCyyWnZwvqWN1WNez+gV
         Kmw6jsQvH3HGUGUKhK22wK1PWevbdKEdr25TY+odEBGDfACDnAMnoJA13ov86JBXZPcg
         JVltl2DaOb9C/SAA7iu5pAMQGz1mzbXSE4DmGWHi0Qngg+SfWVfKJVFkGPRu9akHFTRS
         AFDU39yAi1k1O9vDsR5PA8OjFG23/TuUKCGSS3QW2rwZXarkwEhQo4tUIXifax4Ukwqw
         +1berDXWyOgoO4EnovmOm9TXcNieakUcHEElSdBcB7erSqNe6i4yMwipLK/JGHpJQPwQ
         Lwpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489305; x=1798094105;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dd6/w4hxFUUMpWPyRvXhzs7r0AErWR9lWcKJCpT7aSc=;
        b=HH/xqQKscKoMpk4AozWGTxvsYm19E2poaYrfMKdLj7EZTzs78NG9MFZfc/H5t+MrCW
         TBvzHZtKHrh/FjHvKqXD+2aWPWq6P8h1lKRPoAFy/j40yuBAPNkrPi6A4bo5E50Pp/h3
         jPNCRDBIOT2P7qW+hj4hX3vq2KAtb7vcUdFgTU0Pqu5f63M2usFKKYL+DyAxUdifXH2d
         JL2iWWKbt+f1QbHnSQH4HoG0/RPc/z5eIry+QbVq5fywFhl4miUTpTyCKLRYLh6cO1Sz
         do3a7kDkhUTvLYHxAmYdHJT2kAUbHD4RrjmMO4Ble65uEXCmrg3J8tZs15hLLt39DnxP
         tR6w==
X-Gm-Message-State: AB4q+uFlfZNbb/2Z/jVEpUI0L6U21wMeGWZyREanLP3UWsa8USiOpHHE
	6odCMV7MpDaKKkcV8P1nro4oZWlFlehGaa2dxmMp3iUujbNOJRyhXhwH23IgIzIcG6Q0aFmor7E
	uvR9VVP8clKuaSI0mbpFkWm3UREMK4ejXUgP4
X-Gm-Gg: AZFdTZfCOAadGSczF0yL7IM+9ZmM1XOnsMiSf3Tf4iE0eV/epub9NAWCFYK+Auy/pXD
	fq5YFNHEE5RQvE7U6ftDSXjMj8mvLb+6EUE7elPo6ORWrAr4SLU47ru6hphNcn6pTGZ1PHKu6E5
	i99KFQqnI2R1lZGWzyTMFFW+U3yw+UCNhqAzIEZtNgBoFWP3MiSAFczxchBHEcbUb+cvylX7siq
	YtctWcgs02OdeSgt3tA6Wc3ECBf0dqydd5luKwPL40h7OIap/IiaGwXC8jmG7abmJKpmlRNh/Oq
	R+PuphF9ejKafGmCNA3Ys8IsD3cA8xCgy+y18c/7U2iN9Q74AJvf3CN+M8NaduNwtBSImP+WdR8
	XAth0+43ha+kIDCw1jN6qt0toqdVvy8zIlfSqPVy+4rXr974kbdmtlFqIUfOnGSHoihOemkNu5Q
	LR8hEhyjKCZLAI5A==
X-Received: by 2002:a05:6870:d404:b0:4b9:307f:e4f6 with SMTP id
 586e51a60fabf-50c819d8fc4mr515982fac.0.1797489305252; Wed, 16 Dec 2026
 22:35:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:35:03 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 22:35:03 -0800
X-Gm-Features: Aa3M54qt-37wtkXARfwwsMxCCVGqoBKSnj6wnEk5G5l0lgdq5AjW97pJ1J7jQjE
Message-ID: <CAFsHQ-aJx6B5+HSz9vkXCCsi2n1MPAyKQFEXqokAPBGtTFTuOA@mail.gmail.com>
Subject: [PATCH v2 2/2] ls-files: tailor --error-unmatch diagnostics to the listing
To: git@vger.kernel.org
Cc: gitster@pobox.com
Content-Type: text/plain; charset="UTF-8"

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
---
In v2, keep the pathspec matching and duplicate handling shared with
other commands. Choose the diagnostic in ls-files, without another
index or worktree scan.

1/2: https://lore.kernel.org/git/CAFsHQ-ZWb3M4VPCkaXEZY3ub1_zNnTQkAXwnwSz_MkO7X=U6JA@mail.gmail.com/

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
@@ -589,4 +589,36 @@ static int option_parse_exclude_standard(const
struct option *opt,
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
+		hint = _("Check the path spelling and whether the deletion is
already staged.");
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
@@ -781,9 +813,6 @@ int cmd_ls_files(int argc,
 		show_ru_info(repo, repo->index);

-	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
-			advise(_("Did you forget to 'git add'?"));
-		ret = 1;
-	}
+	if (ps_matched)
+		ret = report_unmatched_paths(&dir);

 	string_list_clear(&exclude_list, 0);
diff --git a/dir.c b/dir.c
index d896e7be4b..14090e6cd1 100644
--- a/dir.c
+++ b/dir.c
@@ -642,4 +642,11 @@ int submodule_path_match(struct index_state *istate,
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
@@ -673,6 +680,5 @@ int report_path_error(const char *ps_matched,
 			continue;

-		error(_("pathspec '%s' did not match any file(s) known to git"),
-		      pathspec->items[num].original);
+		error(fmt, pathspec->items[num].original);
 		errors++;
 	}
diff --git a/dir.h b/dir.h
index 83e0f648a8..1aeb7ccd2b 100644
--- a/dir.h
+++ b/dir.h
@@ -394,4 +394,7 @@ int no_wildcard(const char *string);
 char *common_prefix(const struct pathspec *pathspec);
 int report_path_error(const char *ps_matched, const struct pathspec *pathspec);
+/* fmt takes a single %s for the original pathspec element. */
+int report_path_error_fmt(const char *ps_matched, const struct
pathspec *pathspec,
+			  const char *fmt);
 int within_depth(const char *name, int namelen, int depth, int max_depth);

diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index 77b91c330b..b53bb9c599 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -39,5 +39,5 @@ test_expect_success 'ls-files -c' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to
git\n" ../y* >expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any tracked files\n"
../y* >expect.err &&
 		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
@@ -51,6 +51,6 @@ test_expect_success 'ls-files -o' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to
git\n" ../x* >expect.err &&
-		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any untracked
files\n" ../x* >expect.err &&
+		echo "hint: Use --cached instead of --others to list tracked
files." >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out
2>actual.err &&
diff --git a/t/t3020-ls-files-error-unmatch.sh
b/t/t3020-ls-files-error-unmatch.sh
index 2649f50472..7b084629a0 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -28,5 +28,5 @@ test_expect_success 'git ls-files --error-unmatch
should succeed with matched pa

 test_expect_success 'disabling advice leaves the pathspec error intact' '
-	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s)
known to git" >expect &&
+	echo "error: pathspec ${SQ}missing${SQ} did not match any tracked
files" >expect &&
 	test_expect_code 1 git --no-advice ls-files --error-unmatch missing 2>err &&
 	test_cmp expect err &&
@@ -36,3 +36,18 @@ test_expect_success 'disabling advice leaves the
pathspec error intact' '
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
+	test_expect_code 1 git ls-files --cached --others --error-unmatch
missing 2>err &&
+	test_grep "did not match any selected files" err &&
+	test_grep "^hint: .*selection options" err
+'
+
 test_done
-- 
2.53.0
