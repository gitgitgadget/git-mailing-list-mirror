Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719161;
	b=BKCs7tvuXQJbjkDda0RccNKa7nAtCWAizDBX7FZG3IS7aBwn81UOBXXBagzxgo1Ac9uY
	 2CbZPqBVfM3fXrLxzuF/UzlntlcL19nkN581Z6bhSGMqPSlsdW+pyFYoH6yc8xUnqRHBJ
	 3BUpASXwKnd9NnhKQwweA+0sN6B79SqVCY2gMN9Xk624+V8fhLLtvF6EnifhSsb6BAU4b
	 RK7p6C4p4JNqL5Hx/X8PC2ppnST9T4/HscQUxJ2mw+JZblZVLRWvWRJ4Gtzr61gKWDkcn
	 J3oVe0gLIuF/LHisA7sYe528W4CNJOxd/Tnc1OXP5lTz9LJlCWQZyrJosOvMAcnV3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0q57YngvW+tjRRi6PFzIWLuNTPljBSBJIi374frPaOQ=;
	b=znSAxhiDyJG23YVD7Jxn89CZ5g5fslC/fw0XrBhHrSp2eUku/3pF+jHiY/WPakkG6xVd
	 hXiGyJcuz8tYHM3U7+p36mzVH61Ymifl88VWhAjvYzUtWFb7fkd9+71GgxmittbgusGX4
	 ptBE3Ov+dbnFu9Z1dPyvedpOpQVL25k9He8QSbOJkR9YXxn/P7fJ558mmNeUWDYkwnbcD
	 Ra6XzcaZV080E2Weg3WK0V532Zo/dlJXrdFrTVBUEUbBxCp8qfBem+phVQlCn/AAjHy3l
	 suontuKd49i8PxzcmGX0bmtkGX1cZ+9wtqUHHaGzjINWsI9HLbOVmFARw+pJSeYTmWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mc8lla/Y";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCA0606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 12:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mc8lla/Y
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so55660635e9.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 04:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719159; x=1799323959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0q57YngvW+tjRRi6PFzIWLuNTPljBSBJIi374frPaOQ=;
        b=Mc8lla/YQYDO5HpuqPYDr6DbcTs8XE0yGQGP6E1dG12/kDBUUhjImcf3f8m9rsRl2s
         Bt1A4Klk2Jr0Bc2sE5Mg8h9m+kq+tGAB70YSTFLaAdkrc3JjAt7KRa5phsFvCu1GFHMX
         OBeKU8fnWFuzKbcCJcZZhF9a8STOtPSOt/6spYdAeBsBYzpaY10C4RkC9cKB3GwLRNbu
         VA4plVek9Rs6yeucbqvLUXXDJo+WM7gBiOVGG8SCrWHk/JLmyWQpoA+gpgaK7LAZhz+H
         TkxU5gap1YMxDKQX4nB5sSBs6Bn2dDYCrc9rhdkEk6XlMpgyw0fSd7+h+uejNYFjHy0m
         np1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719159; x=1799323959;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q57YngvW+tjRRi6PFzIWLuNTPljBSBJIi374frPaOQ=;
        b=L5Ni4iWWZLQAcIvA9ZCOOwMFbzyzCFKV4dCjRCvqJVMlK0rUG3FBjr5rNFShb+IYbn
         /Qzf/wk1eusVcB9blExf3YWdy8l12Qgw6Z9SlH7sPiJSSLtLpwFIlJ0rB3d/NOnaRXe9
         qIoeidE3zQZt0RyaOHS/lOBdk5lOuZnoHyO0MngmstJDeRlM4FZt488mMWplfH5iBFiG
         DFIEgLIVhQNqATd49A/dd2ntrotLzbkPLD51ODWKJ67iljM+rXybbqEhitX0OadXxnvN
         ibNKRxuVs0BUlemPBTW21CqOSa+CUg2CyaFh+7iKOStpbhHAkKS/afIEsoXSwG6IGKTA
         qkUA==
X-Gm-Message-State: AB4q+uHEFFlAEHJG+rBIuBFTaXBIFNAo9FWidMblC6lgwKesmRPBVW5c
	5s15XqklsdLamnovDYpGSQeKdnYhs4YCjWbC/2RT1Sjj62ywRN2INxrc25Gsy/ZZ
X-Gm-Gg: AZFdTZfgggm1rSo3s22PXWAuw+8dZ/x9rWM6Ne8xSxu0xjMepK71PCzkH+tPzRTxILG
	40EDJOYxDRWIM13ZO90uLfSJCJj+iL1HvHN29/g8/s93/WygwtDFPe/ah2Ffyt0EL7qK7fuHWhx
	CgBCv19d/3mna5cPg+HvKAU9xRsRlHCMVFUHXuKCPFqTYd6SFMqN9M92+g8ipESl7eSaGS2iGoV
	OU+1bPiSMYyN1GyGW4hTFks9SVThKIfR0zBmVUv0HY4eoMaJPz+KSx+Na8g5ZEiv/2yw/j4fh1v
	dW/t6ZikqyY1PHfU91k74kqqmsijJ2oXvlLDAMkzhkIE4xtICpvRWu584yKqGxLGU/Q0PrAuPKf
	tq1ZL2zsDyZkBTvz/cFf/5xlXVrXyjWqDufqpO/EzjEdY0GKUE51nOa2hbYDfk873HPSV5w3nAC
	07KEEZjzazplZQ4XdvAeGUabMQ9DxEGom+/gZBJZia28kdbYxjiIVbeM4dNNhZKHZ6tx3g9prj/
	NYRSWowBpc4y22ZixL0n4IJOdtPOSnDSVqB+JolfLf1D1jr7PbbglidT6CWExgbHtT0HgIe2etu
	6Q8yvl7aRKE09twTR6AVm4YNMIIOqr1CsOuxy3CYqz3D7AC8UJ+n0XWfYwXxAduDd/G9r6tpn70
	E3Opz5p3YGe9lrvqeMdRhc00G0SLVmLoVclj6Vvd6tg/bLQPOBHPIPGM=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr381349885e9.2.1798719159146;
        Thu, 31 Dec 2026 04:12:39 -0800 (PST)
Received: from HP ([102.0.122.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm59435581f8f.8.2026.12.31.04.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:12:38 -0800 (PST)
From: Tanga Joris <tangajoris@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	l.s.r@web.de,
	kaartic.sivaraam@gmail.com,
	christian.couder@gmail.com,
	Tanga Joris <tangajoris@gmail.com>
Subject: [PATCH] git.c: set up gently for the completion helpers
Date: Thu, 31 Dec 2026 15:09:56 +0300
Message-ID: <20261231120956.1145243-1-tangajoris@gmail.com>
X-Mailer: git-send-email 2.56.0.388.g09a996e1ff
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

run_builtin() turns RUN_SETUP into RUN_SETUP_GENTLY when "-h" or
"--help-all" is the only argument, so that "git <cmd> -h" works
outside a repository. 129b3632f3 (builtin: also setup gently for
--help-all, 2025-08-03) added "--help-all" to that check. The
completion helpers are not in it. So outside a repository, most
commands die with "not a git repository" when bash completion asks
them for their options.

Treat --git-completion-helper and --git-completion-helper-all the
same way, for builtins that use parse-options. Builtins marked
NO_PARSEOPT do not answer these options, so leave them out.

This needed two earlier fixes. ee68c316a7 (parse-options: answer
--git-completion-helper before command runs, 2026-11-06) made the
commands that call show_usage_with_options_if_asked() answer the
helpers before they use the repository. 5840a7f665 (annotate: pass
the arguments to blame unchanged, 2026-11-05) fixed "git annotate",
which crashed when asked outside a repository.

Add a test to t1517 that runs both helpers outside a repository for
every builtin that uses parse-options. Add another one for the builtins
marked NO_PARSEOPT, which must still fail cleanly there. Without the
NO_PARSEOPT check, some of them, like "git diff-tree" and "git
fetch-pack", crash.

Signed-off-by: Tanga Joris <tangajoris@gmail.com>
---
 git.c                   |  6 +++++-
 t/t1517-outside-repo.sh | 24 ++++++++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/git.c b/git.c
index 2d27ad4175..a7e07f6733 100644
--- a/git.c
+++ b/git.c
@@ -475,7 +475,11 @@ static int run_builtin(struct cmd_struct *p, int argc, const char **argv, struct
 	const char *prefix;
 	int run_setup = (p->option & (RUN_SETUP | RUN_SETUP_GENTLY));
 
-	help = argc == 2 && (!strcmp(argv[1], "-h") || !strcmp(argv[1], "--help-all"));
+	help = argc == 2 && (!strcmp(argv[1], "-h") ||
+			     !strcmp(argv[1], "--help-all") ||
+			     (!(p->option & NO_PARSEOPT) &&
+			      (!strcmp(argv[1], "--git-completion-helper") ||
+			       !strcmp(argv[1], "--git-completion-helper-all"))));
 	if (help && (run_setup & RUN_SETUP))
 		/* demote to GENTLY to allow 'git cmd -h' outside repo */
 		run_setup = RUN_SETUP_GENTLY;
diff --git a/t/t1517-outside-repo.sh b/t/t1517-outside-repo.sh
index d1e915786e..13d4e0a391 100755
--- a/t/t1517-outside-repo.sh
+++ b/t/t1517-outside-repo.sh
@@ -167,6 +167,30 @@ do
 	'
 done
 
+test_expect_success 'completion helpers work outside a repository' '
+	for cmd in $(git --list-cmds=parseopt)
+	do
+		nongit git $cmd --git-completion-helper >out &&
+		nongit git $cmd --git-completion-helper-all >out ||
+		{ echo "failed: git $cmd"; return 1; }
+	done
+'
+
+test_expect_success 'completion helpers do not crash NO_PARSEOPT builtins outside a repository' '
+	git --list-cmds=builtins >builtins.raw &&
+	sort builtins.raw >builtins &&
+	git --list-cmds=parseopt >parseopt.raw &&
+	tr " " "\n" <parseopt.raw | sort >parseopt &&
+	comm -23 builtins parseopt >noparseopt &&
+	test_file_not_empty noparseopt &&
+	for cmd in $(cat noparseopt)
+	do
+		nongit test_might_fail git $cmd --git-completion-helper >out &&
+		nongit test_might_fail git $cmd --git-completion-helper-all >out ||
+		{ echo "failed: git $cmd"; return 1; }
+	done
+'
+
 test_expect_success 'fmt-merge-msg does not crash with -h' '
 	git fmt-merge-msg -h >usage &&
 	test_grep "[Uu]sage: git fmt-merge-msg " usage &&

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

