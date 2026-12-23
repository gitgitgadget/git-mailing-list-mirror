Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009606;
	b=4MHiYDvZ28pyZnLVNB/7vmY4Hu2wMK/vru8coA88JCzyglwlaSCYsDZkwekOwMpO91Es
	 M8azehUg0AJzysYrv3hF7a3VO70P2RUDVVc0BRY2QuvhufSXEJteMT8fNIhFhbvoJ66YS
	 zokE+tyxia6S8X/6YIZJa0szKtBTNkyyfNuP0vaMY61PcHZrhEG/GZO4kII63K9+wpzwk
	 1x/OPCRxBP5NmYGuBcfiuHKGCdqR3jvOEsrewOJ56uOXMOR6wvgtm7T55L2XnvGCLr31W
	 AqA4z+zfk9tFZtV5+TXqKLICvRJ4x7+E1I93O7ApBSVfTmSzbTjhWervPx/8kG4l7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TkogC8s36G/duNUsCeqXlf1NNAyyeHYpJguuNDXSspA=;
	b=f4eQvBfCHIcimZ9nS+isNfQav/Cbu3q3c4vMrY56RyFgPMRmstjGk2TjtGhFpWCb3LHI
	 q2XZMFDvzmvHpC2qAAJe0ou7BhN7THOnZBxrxP6rS8g6BLkiZKQ5toT3ugrGiJwYGADTz
	 EuX1OxzkLTv+A0rGjtuXelpfUX84sDtrLlTIsAMaPUKK4XTG8uT2Rhnv1aQohbqkH0wxF
	 ciT72XTgaHhvSNPznFLFrwABUvYDxDkT+rOmFZAKmKi4gD7vpFbyR0XsH5Xd9sIjXyf9i
	 J7XnpBgtnLtu8LPHYbAK1Gcn4pZx9DzkmapdcskdWX5pQiRcIomxodtDpzy2pK8y3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHqU+gzy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38FC606A68A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38FC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHqU+gzy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce28383aso947281f8f.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009604; x=1798614404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TkogC8s36G/duNUsCeqXlf1NNAyyeHYpJguuNDXSspA=;
        b=sHqU+gzymVdPW+ZusUG/KgBH2IE8wjweNunmU/by6YoN679NrB5JlKfFK9PEt3IZw9
         Cy4z41WLA+OhSRD7K4gNzUXB3vquF2PlK87qRVxuXB8gL4o1LPRCSOEPPN+v3pZjOd5i
         sbGYiGDsXF22gLcwVm79idPdo7qlvw1aJ0EwQkBghbD/aMftT3VbzF0urcfH3aKha6qM
         RDCT0d8cZ6ZxqU4BvjutETuDFhIsLr0WM8MyDVQYQVTqlAc1xOlLwVvSngwGWxt9vvLr
         PtTTpyg1ytTmODbFos56Khd/N/KxELCHkDvXuW+jNAFW9GOl+dGffG4kfMFxEKvy5GS/
         V4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009604; x=1798614404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkogC8s36G/duNUsCeqXlf1NNAyyeHYpJguuNDXSspA=;
        b=Sh6e4IDcXTLK+C2jkby693jvbHocEw4i5xLNmxsFnZ3Omk/CfoPWFpGcghGFmPGh/E
         vzgo8LiE12nPwOK2e9TtjWbKTtih1jdIySwy9oykbDhqPH3iPAlJTZq6pdDbGyPkkp5D
         rjPhhpbC4t43qUwsTCil1IXbAm3+Lb7lwTfQpo4rgBqlSJ4LzSpxkg0y5BCARC/ttlBq
         seBaMT77Daze+2UJwKdHIQtNN1Dj2iEmgPMucb1R2mtrE9py4XJkU5052FCTbd30wfkJ
         YtRyHoEKa3d2bT/QPKK2Ya21jtbVLDZpBlpd9wh2n13oeHw7X3ULve4KN1mTHJZtnPLv
         +Tdg==
X-Gm-Message-State: AB4q+uF0+j+c2w8RCTkjzMICF9HlIu8CNWRJ8hOPLuJYv3sa6FyvZD3t
	FWE6wri1OtOtYm5n/2KFSajJj0kq+NNqW9OH5bAwDBzgBcgnKp5iAOJB/kLXyA==
X-Gm-Gg: AZFdTZfNOnuVkoN1IMZvg4nmQrJ26iTyE3tp3MIz5zq7Ku0PqJYeAz1HVkpKyK+RcGi
	Mk2knanNymLdOZUveNQdD2vkBHVq0purUFlY028ydRctQ1KoVksMY02RGWoxI55tOYutn3NuM0Q
	/1m0UGSiyKR5GQ7we0PJdngl89vHtqBSlsQu4Ei80V5jJ1PhA3xKwN0QTk+H5HpueaJkgzmIFM2
	dsQygZU0721kGZ6BRiNxsszSPgKvD8K8Hgg5/DFyd0LYCCRU/0WsUCtHSxAbC5eKOOI0KJwbjqg
	BYezIS8QVZscgxTqWyElVgcgyRWJQE+1ZpLNh2m9RWShc0TfLQqntkvHIMeCW+xUqtV6Lqs0BxG
	mXAfLOnGQSRRJnFh32g+su9Dm3u9k1eErR/It6iXJ+AOsp3JCnBaRwev4LBXb4Gdn2MOk9ew2mC
	v3SwErP0DT//4BQ69xkuy1wY7HkEhsZteozl06jooBOI43ln0BQ/n0cGaH7yJOgPNk6yXlC0NTY
	2dMT3QTZ9W77ebc3tv8A2p4UJI41dAeU8Q/YqhLHY1mFGi97iSgtjeqlRghqUeFpdu3KL7e2Fub
	vXIRryVIZXDWwR1DYUSbSB1vhXHPWHTgHLDkc93oa7c2fvOE/o5VZrPCIZX8oBGdKHdMEPUMIHY
	IZXu43nRNI+VdK3Aw
X-Received: by 2002:a05:6000:2005:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4f00deefe33mr9064428f8f.45.1798009603922;
        Tue, 22 Dec 2026 23:06:43 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm13196988f8f.34.2026.12.22.23.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:06:43 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 0/2] ls-files: improve --error-unmatch diagnostics
Date: Wed, 23 Dec 2026 07:06:32 +0000
Message-ID: <20261223070634.3963803-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In Git's worktree, "git ls-files --others --error-unmatch Makefile"
suggests adding Makefile. Git already tracks it, which is exactly
why --others left it out. This series describes which files were
searched and lets users turn off the hint.

Thanks to Junio for reviewing v2. Both patches now use
advise_if_enabled(). The tests cover the instructions for disabling
the hint that Git prints when the advice key is unset.

Patch 2 also shortens the --deleted hint and adds a printf format
attribute to report_path_error_fmt(). I kept the comment about the
single %s because the compiler can't check that part of the contract.

This replaces cs/ls-files-error-unmatch-advice in seen. With v2
removed, v3 applies cleanly there.

Junio's review of v2 is at
https://lore.kernel.org/git/xmqq4ic4rh61.fsf@gitster.g/

Christian Sagstetter (2):
  ls-files: use the advice API for --error-unmatch
  ls-files: tailor --error-unmatch diagnostics to the listing

 Documentation/config/advice.adoc  |  3 +++
 advice.c                          |  1 +
 advice.h                          |  1 +
 builtin/ls-files.c                | 38 +++++++++++++++++++++++++++----
 dir.c                             | 10 ++++++--
 dir.h                             |  4 ++++
 t/t3005-ls-files-relative.sh      | 10 ++++----
 t/t3020-ls-files-error-unmatch.sh | 27 +++++++++++++++++++++-
 8 files changed, 83 insertions(+), 11 deletions(-)

Range-diff against v2:
1:  7b7db231e5 ! 1:  52b57e43cd ls-files: use the advice API for --error-unmatch
    @@ Commit message
         When a pathspec fails to match, "git ls-files --error-unmatch" prints
         a hint directly to stderr, even with "git --no-advice".
     
    -    Use advice_enabled() and advise() to give the hint the usual prefix
    -    and let callers turn it off with advice.lsFilesErrorUnmatch or the
    -    global advice controls. Keep the error and exit status unchanged.
    +    Use advise_if_enabled() so callers can turn the hint off with
    +    advice.lsFilesErrorUnmatch or the global advice controls. Keep the
    +    error and exit status unchanged.
    +
    +    Set the advice key to true in t3005 to check the hint without the
    +    instructions for disabling it. Check for those instructions with
    +    the default settings in t3020.
     
         Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
     
    @@ builtin/ls-files.c: int cmd_ls_files(int argc,
      
      	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
     -		fprintf(stderr, "Did you forget to 'git add'?\n");
    -+		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
    -+			advise(_("Did you forget to 'git add'?"));
    ++		advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH,
    ++				  _("Did you forget to 'git add'?"));
      		ret = 1;
      	}
      
     
      ## t/t3005-ls-files-relative.sh ##
    -@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -c' '
    +@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files with mixed levels' '
    + '
    + 
    + test_expect_success 'ls-files -c' '
    ++	test_config advice.lsFilesErrorUnmatch true &&
      	(
      		cd top/sub &&
      		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
    @@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -c' '
      		ls ../x* >expect.out &&
      		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out 2>actual.err &&
      		test_cmp expect.out actual.out &&
    -@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -o' '
    +@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -c' '
    + '
    + 
    + test_expect_success 'ls-files -o' '
    ++	test_config advice.lsFilesErrorUnmatch true &&
      	(
      		cd top/sub &&
      		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&
    @@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -o' '
      		test_cmp expect.out actual.out &&
     
      ## t/t3020-ls-files-error-unmatch.sh ##
    -@@ t/t3020-ls-files-error-unmatch.sh: test_expect_success 'git ls-files --error-unmatch should succeed with matched pa
    +@@ t/t3020-ls-files-error-unmatch.sh: test_expect_success 'setup' '
    + '
    + 
    + test_expect_success 'git ls-files --error-unmatch should fail with unmatched path.' '
    +-	test_must_fail git ls-files --error-unmatch foo bar-does-not-match
    ++	test_expect_code 1 git ls-files --error-unmatch foo bar-does-not-match 2>err &&
    ++	test_grep -F "advice.lsFilesErrorUnmatch false" err
    + '
    + 
    + test_expect_success 'git ls-files --error-unmatch should succeed with matched paths.' '
      	git ls-files --error-unmatch foo bar
      '
      
2:  4b0e0b2f0e ! 2:  59e09f6ad3 ls-files: tailor --error-unmatch diagnostics to the listing
    @@ builtin/ls-files.c: static int option_parse_exclude_standard(const struct option
     +		hint = _("Check the path spelling and look for unstaged changes.");
     +	} else {
     +		fmt = _("pathspec '%s' did not match any deleted files");
    -+		hint = _("Check the path spelling and whether the deletion is already staged.");
    ++		hint = _("Check the path spelling. Is the deletion staged?");
     +	}
     +
     +	if (!report_path_error_fmt(ps_matched, &pathspec, fmt))
     +		return 0;
    -+	if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
    -+		advise("%s", hint);
    ++	advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH, "%s", hint);
     +	return 1;
     +}
     +
    @@ builtin/ls-files.c: int cmd_ls_files(int argc,
      		show_ru_info(repo, repo->index);
      
     -	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
    --		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
    --			advise(_("Did you forget to 'git add'?"));
    +-		advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH,
    +-				  _("Did you forget to 'git add'?"));
     -		ret = 1;
     -	}
     +	if (ps_matched)
    @@ dir.h: int simple_length(const char *match);
      char *common_prefix(const struct pathspec *pathspec);
      int report_path_error(const char *ps_matched, const struct pathspec *pathspec);
     +/* fmt takes a single %s for the original pathspec element. */
    ++__attribute__((format (printf, 3, 0)))
     +int report_path_error_fmt(const char *ps_matched, const struct pathspec *pathspec,
     +			  const char *fmt);
      int within_depth(const char *name, int namelen, int depth, int max_depth);
    @@ dir.h: int simple_length(const char *match);
      int fill_directory(struct dir_struct *dir,
     
      ## t/t3005-ls-files-relative.sh ##
    -@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files with mixed levels' '
    - test_expect_success 'ls-files -c' '
    +@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -c' '
    + 	test_config advice.lsFilesErrorUnmatch true &&
      	(
      		cd top/sub &&
     -		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
    @@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files with mixed levels' '
      		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
      		ls ../x* >expect.out &&
      		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out 2>actual.err &&
    -@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -c' '
    - test_expect_success 'ls-files -o' '
    +@@ t/t3005-ls-files-relative.sh: test_expect_success 'ls-files -o' '
    + 	test_config advice.lsFilesErrorUnmatch true &&
      	(
      		cd top/sub &&
     -		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.53.0

