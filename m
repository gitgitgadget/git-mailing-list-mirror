Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009611;
	b=fjNQnCy+oj7BMBM5nSrm+ydzWC27oJNGLz99rtbS1JcDMYxeyTbfyjdvCA2w9/29OZqs
	 mR7GFI1Ui2zllbLI8+WhLofj1ta66CjEJrwE6MUzMpRQC/0vQWtBBfvtD+XUjbZdgKJii
	 j71c22zg1UUumZQsMZx4kp4oB/vINB1nLBsYoqYrRnzk4LeCreLCkf+3OXTDnqUgligkO
	 r94ojntcZaJ89OquaZP/fCpOanongPpS1S6GCMGaaqa2J+dnj/P3LLcsWuNL0JoD7OLjv
	 fL1c/KRUSxOB3Y39OHSMVkConNhKdHZm+ige2zBFZm/ygNjP0ZwtONbwxKQEw+O1zjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wk7QUQuN7V82UTsapu9xV0ZM/6nKu8IfQTJwLiQ0n84=;
	b=1TathW3+/mO37bUcy3RZFj00/QD2DXLJin3YQUNg2VKV0LFK8pqiPobGaDboRlMypebi
	 L09FVvHfU/vZ/qUQT8yIryQ4/jAkyPWp8O8avl+y2M/aYQWv4H8WVrlE8ByVQoqFGht0l
	 qt02cfA84/sqbrVD2Kzek1kgOvIOMY1hUjpxtAHjHr+w/K1WgWbmPtFFQJ2IVYnanyqdV
	 hfxLWlswM5Sxqcd9/dAxFG+TpF6QvtzWfSArA1mroLYFdKUDqXALxLpxWRNsiVZnuYuGa
	 ADy6bJVnNrokxbCKbXLcmB8tboISuAHLQO7FijyNbk3J2zN2ASISlmHuI/G43cFhLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y6IBKy/w";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D72606A691
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D72606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6IBKy/w
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so843787f8f.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009609; x=1798614409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wk7QUQuN7V82UTsapu9xV0ZM/6nKu8IfQTJwLiQ0n84=;
        b=Y6IBKy/wjsIppheDKcmjhCG9xyVUvkomIjcoVuWxVnHupdx+YAzTd0DOM+/4tor8Nl
         ftN/jB9FaOMN7kuBqucFSRf9qdbmZ1ssRy+lkN5mmvNdDkH9X1gpGqXWxirmAXf7Mthu
         DAlucM9ugplKs+4K3962qXfz4ydCT2vvERyT+K9ricRxLsNSVTpHSxDplB3E6W3TO47f
         kgKnt5tn5zA5g1O4LTPN1NGQ8tUYB4xOqJHFAhkGIAkHqp/sA0nKgMiK8r7mPqP/1dCg
         6FiJithwpo/dzhTNeEWxUGE6RJ98tGxfbYLi5EatW2HW9AqH4y1+mqPbc94gCbZMdnNa
         oIhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009609; x=1798614409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wk7QUQuN7V82UTsapu9xV0ZM/6nKu8IfQTJwLiQ0n84=;
        b=HjbUeaI2N+CIgR8owLRerRlBk3vne8s8nyCRqnx6v1GjqgIQWgZPMP1GTm/uA8BDLq
         9sW36h6KFMzx8nwLf6mtZusrKvkLtqJWRCgI2rrp0/t1nrkK+EpUwrtm2rylZvqvGVdQ
         J1UvdfEx/x+vqMuVH8OIypCq0Oo81C01kFpoHhL8+vgFQfP+Libr0x0HoVlczVEKVOW/
         hH5Iqd9Spq7oBF0I/BAwQ15sRXHRSkOL3snUhtnj9bW8oRImzjUts620VEBe5MWXRghJ
         sWfHPQ7xSZlEkCinI74z9AITLLQ5mrdrgtXklnoaP32l6XwLuM27ty8kDrBjdGB305Ka
         a3Rw==
X-Gm-Message-State: AB4q+uE+vM4lCuCt5nbCrpPJZRbyJ6tvl9MVzY866VkHI0cxLq0ce/y7
	dbldqUXLEIvHseNVZbfzXFsda5IgMD1F50vuZDNCTsLcKP5bPRCFuhivDGbU+Q==
X-Gm-Gg: AZFdTZcn/Ei35TnWR5h64zhmbAGqto9R7AXG3pTCRkRJVLCVYDLBDNQHmD60ZM4tQso
	rCBWTqr6HFkLbW1+SxD4Z+F8F21s/a+cj61DanDw0QRAwYBoeY0/j57pFfgVoKtTzcoxTL6JYr3
	X3Ox2EE9r00YDP1JUFyc8QiwuAm+gcOMY2f+7KzJMQgHnb/r32sblMMnVsRBXNoZ9aVHQEfbrvX
	1GeSDj5XoGTdV05qmG3olTtX7m3O10vgH1TVSz1xA1XE/ZOrfVqUbiXUAkc+7ygr9bW1bYZdFmD
	GVe7txym7wPoX+tEELmnjy8pW8ev4YC0afag7XYX9YafLShEJYlSkQgY/pHEdO3oxquFeEbXWL6
	BNnCpq4/+vbPZiWQYLZP7alZP54kBFe/C+flG5ECkT7tUGHjL9dCEgXeMx2w3yiznFA5ArooowT
	I/qWWvdGuuLXh8WcnpSk4HhMcK2WWnSvjs2iuoYqRUSDaqWdkopc/knA29jVRHCwrAV/dLWhYF5
	LSyDihnsBBcn9Vbdaoh1H98ju+vItd5wXHBB6hCUx8TEW8DBUe1oLkIV37F+FTBNL+EIG+fwh5v
	CnRH/lYgNLBi2qdOKQvCusyMx9qTI67LdHZ70ahJ6YhOlZhL8gQgSWVSWeblOrc7yFII4OoscnL
	25AVYxl0VJF6r0LC8
X-Received: by 2002:a05:6000:1a8c:b0:4ee:ea59:1d49 with SMTP id ffacd0b85a97d-4effbcc8debmr8106119f8f.32.1798009609280;
        Tue, 22 Dec 2026 23:06:49 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm13196988f8f.34.2026.12.22.23.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:06:48 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 2/2] ls-files: tailor --error-unmatch diagnostics to the listing
Date: Wed, 23 Dec 2026 07:06:34 +0000
Message-ID: <20261223070634.3963803-3-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223070634.3963803-1-christian.sagstetter@gmail.com>
References: <20261223070634.3963803-1-christian.sagstetter@gmail.com>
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
 builtin/ls-files.c                | 38 +++++++++++++++++++++++++++----
 dir.c                             | 10 ++++++--
 dir.h                             |  4 ++++
 t/t3005-ls-files-relative.sh      |  6 ++---
 t/t3020-ls-files-error-unmatch.sh | 17 +++++++++++++-
 5 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index 3cd4b07826..33e401d6fd 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -589,4 +589,35 @@ static int option_parse_exclude_standard(const struct option *opt,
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
+		hint = _("Check the path spelling. Is the deletion staged?");
+	}
+
+	if (!report_path_error_fmt(ps_matched, &pathspec, fmt))
+		return 0;
+	advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH, "%s", hint);
+	return 1;
+}
+
 int cmd_ls_files(int argc,
 		 const char **argv,
@@ -781,9 +812,6 @@ int cmd_ls_files(int argc,
 		show_ru_info(repo, repo->index);
 
-	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH,
-				  _("Did you forget to 'git add'?"));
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
index 83e0f648a8..3182886392 100644
--- a/dir.h
+++ b/dir.h
@@ -394,4 +394,8 @@ int no_wildcard(const char *string);
 char *common_prefix(const struct pathspec *pathspec);
 int report_path_error(const char *ps_matched, const struct pathspec *pathspec);
+/* fmt takes a single %s for the original pathspec element. */
+__attribute__((format (printf, 3, 0)))
+int report_path_error_fmt(const char *ps_matched, const struct pathspec *pathspec,
+			  const char *fmt);
 int within_depth(const char *name, int namelen, int depth, int max_depth);
 
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index 0319e9ad41..b048b93abf 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -40,5 +40,5 @@ test_expect_success 'ls-files -c' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any tracked files\n" ../y* >expect.err &&
 		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
@@ -53,6 +53,6 @@ test_expect_success 'ls-files -o' '
 	(
 		cd top/sub &&
-		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&
-		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		printf "error: pathspec $SQ%s$SQ did not match any untracked files\n" ../x* >expect.err &&
+		echo "hint: Use --cached instead of --others to list tracked files." >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out 2>actual.err &&
diff --git a/t/t3020-ls-files-error-unmatch.sh b/t/t3020-ls-files-error-unmatch.sh
index bf8746833e..78641e1397 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -29,5 +29,5 @@ test_expect_success 'git ls-files --error-unmatch should succeed with matched pa
 
 test_expect_success 'disabling advice leaves the pathspec error intact' '
-	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s) known to git" >expect &&
+	echo "error: pathspec ${SQ}missing${SQ} did not match any tracked files" >expect &&
 	test_expect_code 1 git --no-advice ls-files --error-unmatch missing 2>err &&
 	test_cmp expect err &&
@@ -37,3 +37,18 @@ test_expect_success 'disabling advice leaves the pathspec error intact' '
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
2.53.0

