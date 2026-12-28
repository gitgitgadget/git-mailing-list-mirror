Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430756;
	b=ZM/Ldxh4TyLacQwqzB5Nwc/rv2cwt5gPcmJtC+pdKfn8Y22WTPI6nJx+/PesXoTlp5zi
	 yVWMSTCfRbI1GPIWhQaw8TkoSrtoNZLoTyb9XDvOC4R+pY1KWAGpxbwlNm4b6J8SIatwA
	 8bl/mtvKLPR5zIuvIsgx4SGJ0E7Vp+tUeK31b1M5BTNwqwHzp/fdlZAMvUDWJBZebGadc
	 E0yQuNRgyPTUj9pallg0rLsN2SA92QaQiav8/uHGv2ZKQX0Ji424Zps0mqWox78iNvjxl
	 jK3fz0rDAY1ZPf5/A9k4JYYBQX8mRzOnIVUxTUF+o5Im+9jpnMNYQfqhxGNcQ9xG60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=eOfLoxLTVzX12K23hi+hsF2BZX07n3n5k5hXEHXuzg0=;
	b=dImNhP/OsazxO+Gdi7au86I3zjAVi6qBTQ0V/vyiAsUY0w/0giufcImOVM2baSOYihcs
	 XRKU5gBvdzWRidyN+SCKIxvHrBJ8yvS7mprBs735YOL7eOQPLlV5Lc/oA8izCt/W7QGwN
	 ixOa7uXR7FoGQldA6prD7Q3gz7A8Bb/lBcnT59rIeutAZ+1n25O760ldBertBpbmaIP/C
	 pibbtmEJmR7NveYEshyjRISEsDRAG96mGkEFNTRb1Iq7n9YT/mOfcTAAnAkznOTAW/xe+
	 WnNtMu1D+pVyRV9b6bJVF+jXIgyBumMDfZcUmlg/hlO/dX8AyqibdG0W57aLJjm+FIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTIxedTh;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E66606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTIxedTh
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so3389408b3a.3
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430755; x=1799035555; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eOfLoxLTVzX12K23hi+hsF2BZX07n3n5k5hXEHXuzg0=;
        b=sTIxedThdXin+YORrIc4lkjN98Y1OqW8OzRFFVsmP1cJvvAxtHETz8H6dsb3W/ytw7
         GmEIhBcc79JLP/0CQjIGKrLuMV7uYzxrcrnFz1DbjkkrpXM2eHw3Pa0hLof9PFk3SlHT
         l84gZluwVnTleB7+8krrVp8JwHEp7A2XVNENauOGTdpU972YvCuvwAXO58Nhbp7cJsw2
         s+3OmpFPtRkWsEURRPq0Zvka9EKO1fh5bj+zvqmfkE4xz+S3VIr4KDGlbyU26/X3BiYU
         MRGxB+D7B6NqWd7HRoBaVsiZpX8+KY4DjAAdZpMfSZTXLQWJkoldyGKRRqxexdnku0Fb
         ++hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430755; x=1799035555;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOfLoxLTVzX12K23hi+hsF2BZX07n3n5k5hXEHXuzg0=;
        b=tacwn/7xxze+eysLdWPS0EaCzQandC/E4EU8uSopaLQ5p+14hTGizscHDlsb2mbGYX
         fs2Trqh6teB7qqRnsntip/SP2quRBtCf3GX1I+P3I9NkRVNltw807/VD7sFHad0Vykzb
         YVphpWk95284wBayEDqEp5pD1g+lrJb5JUlGzDvvp9kFuA6CIHg5Nk/A26SrSbntnqYf
         /qLk7VbcsLhzwwhT9KOk1hG6dfJ+RAcRmwWYUN05DEM5qYyNU7KXGrAyCVsqEgBXU7Hh
         OSGtfANZDZwZwR1coQh727HoU7QeYJg8bcFUYwFcRodTyk0n+51hRo7mX+7+QBfFyaWH
         dd6A==
X-Gm-Message-State: AB4q+uH6PCPqcba8uw7XegE7biCo/TKgVn9QnpZQHGrDhBWy08lICABO
	4Yy3r5UqkQ610jxh0CqzmFgbZY/9gMZSw8ExRFi3qRiSUzxZPyS4eo6YLaj4NRdO
X-Gm-Gg: AZFdTZez74qMVhJH4BD3/vluHqJhzX/SUjXVvra/3EI96QIb519IWGVr7w85hwBoOkH
	X3LUCJ3QmOnTdATCrMO1gb2xV2zdaqvv2sKPaH1/AYyZ6POcsJKj0tO2ccPdxvZCQw1n3Jj/cQd
	g/k2xkbtXjsIASQvXRiQNpwc2QHnONzSqYI3cY2+AoK8ZWT3G7+dJUWSI6GuMtSqVq3NdLx67PV
	kq5NB1sBSKO9GSwYBeRFMsB9VqzxUUR30tFwwUNFIPX0tfIm3bi61tiN+5nkuduV6AV1z3yzcT+
	roNId8tTOMbIPWJS9b4Fx8iizwuwX4rZWhxKvKzEl8D7LOMIJ0TOndOiMRa5fjxlZi7sc4v2YOq
	6nHc71Eft/IANmIAPpRxJJohI6eypHlQNTgORWvcfB+XVfSZEgXr8w+vdEbFLqBPGBIPKivQfzM
	QYj3NES1RUnPhddm+D59W9s0TQH5MfQE0tG2erfFaOvh0NAbuHQNT28LOVXgDCOXRtHg0Kb/hNT
	l5Y19/glUWiSQmw0F8DfDhgoHSWyELVJbti9xgbFdqH08Ao38tFUec+eEaXgIQeNa+HFA2kAAYL
	MdsnPvwtD1Q8UXXgewQZziIe/R2xzu+dIjLHUrvUB/hmsXG3mdLf
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr15629112a91.21.1798430754715;
        Sun, 27 Dec 2026 20:05:54 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm40539801a91.8.2026.12.27.20.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:05:53 -0800 (PST)
Message-Id: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:46 +0000
Subject: [PATCH v5 0/7] worktree repair: avoid corrupting unrelated .git file
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Eric Sunshine <sunshine@sunshineco.com>,
    Caleb White <cdwhite3@pm.me>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

git worktree repair does not sufficiently validate the cross-references
between a linked worktree and its administrative data before repairing them.
This can cause the repair to modify the wrong .git file or gitdir in certain
situations.

This patch series addresses these issues by validating the worktree ID and
the inferred gitdir path before modifying the cross-references.

The behavior differs depending on whether worktree paths are specified. When
no paths are specified, an existing .git file is left untouched if its
recorded worktree ID does not match the worktree being examined. This avoids
accidentally modifying an unrelated worktree at the same path. When paths
are specified, the explicitly given path can be used to identify the
worktree to repair, even if the worktree ID does not match.


Changes in v5
=============

 * Allow git worktree repair <path> to repair links even when the worktree
   ID recorded in the .git file does not match, separating this behavior
   from the no-path case.
 * Add a fix for duplicate gitdir files left behind by git worktree repair.
 * Prevent . and .. from being used to infer a worktree's gitdir.

Yoichi NAKAYAMA (7):
  worktree repair: avoid leaving duplicate gitdir entries
  worktree repair: align .git file handling with repair_gitfile()
  worktree repair: centralize inferred backlink selection
  worktree repair: use read_gitfile_raw() in infer_backlink()
  worktree repair: reduce .git file reads
  worktree repair: avoid corrupting unrelated .git file
  worktree repair: reject ".." as a worktree ID

 Documentation/git-worktree.adoc |  12 ++
 t/t2406-worktree-repair.sh      | 145 ++++++++++++++--
 worktree.c                      | 297 ++++++++++++++++++++++++--------
 3 files changed, 368 insertions(+), 86 deletions(-)


base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2225%2Fyoichi%2Fworktree-repair-keep-unrelated-gitfile-v5
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2225/yoichi/worktree-repair-keep-unrelated-gitfile-v5
Pull-Request: https://github.com/gitgitgadget/git/pull/2225

Range-diff vs v4:

 -:  ---------- > 1:  74ed5cd2b2 worktree repair: avoid leaving duplicate gitdir entries
 1:  c234a53ab0 ! 2:  d5f40396d0 worktree repair: align .git file handling with repair_gitfile()
     @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
       	}
       
      @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
     - 					     gitdir.buf, use_relative_paths);
     + 					 fn, cb_data);
       	}
       done:
      -	free(dotgit_contents);
 2:  5c2bcc2cfb = 3:  f538719897 worktree repair: centralize inferred backlink selection
 3:  273103386c = 4:  8bf9fddd3b worktree repair: use read_gitfile_raw() in infer_backlink()
 4:  08dd4a70de = 5:  acab475f4a worktree repair: reduce .git file reads
 5:  39b747bd81 ! 6:  858d4d789b worktree repair: avoid breaking unrelated .git file and gitdir
     @@ Metadata
      Author: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
      
       ## Commit message ##
     -    worktree repair: avoid breaking unrelated .git file and gitdir
     +    worktree repair: avoid corrupting unrelated .git file
      
     -    Currently, `repair_gitfile()` does not verify whether the worktree ID
     -    recorded in the .git file matches the worktree being repaired, which
     -    can result in an unrelated .git file being corrupted. For instance,
     -    if two worktree directories are swapped without using 'git worktree
     -    move', running 'git worktree repair' in the main worktree accidentally
     -    swaps the links between their .git files and gitdirs.
     +    `repair_gitfile()` does not verify whether the worktree ID recorded in
     +    the .git file matches the worktree being repaired, which can result in
     +    an unrelated .git file being corrupted. For instance, if a worktree
     +    directory named 'X' is removed without using 'git worktree remove X',
     +    then an independent repository is created at the same path using 'git
     +    init --separate-git-dir=gitdir X', running 'git worktree repair'
     +    (without specifying a worktree path) can incorrectly update the .git
     +    file of that repository.
      
     -    `repair_worktree_at_path()` proceeds even if it fails to infer the
     -    gitdir path. This can result in the corruption of an unrelated
     -    gitdir. For instance, if we copied a linked worktree to a new location
     -    X, running 'git worktree repair X' in a working tree which does not
     -    belong to the original repository can accidentally overwrite the
     -    gitdir in the original repository (the scope of impact should be
     -    limited to the repository where the command was executed).
     +    Resolve this by validating the worktree ID and skipping the repair
     +    when the ID does not match.
      
     -    Resolve these issues by validating the worktree ID and stopping the
     -    repair when the ID does not match or the gitdir path cannot be
     -    inferred.
     +    On the other hand, when the user explicitly specifies a worktree path,
     +    such as with 'git worktree repair X', we can assume that the intent is
     +    to repair that worktree. In this case, `repair_worktree_at_path()` can
     +    infer the link from the worktree path if the ID does not match or the
     +    .git file does not exist.
      
          Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
      
     + ## Documentation/git-worktree.adoc ##
     +@@ Documentation/git-worktree.adoc: If both the main worktree and linked worktrees have been moved or copied manuall
     + then running `repair` in the main worktree and specifying the new _<path>_
     + of each linked worktree will reestablish all connections in both
     + directions.
     +++
     ++The behavior of `repair` differs depending on whether worktree paths are
     ++specified.
     +++
     ++When no paths are specified, `repair` repairs administrative files for worktrees
     ++known to the repository. If an existing, valid `.git` file identifies a
     ++different worktree, it is left untouched to avoid accidentally modifying an
     ++unrelated worktree at the same path.
     +++
     ++When paths are specified, `repair` attempts to repair the links for those paths.
     ++In this case, it can use the specified path to identify the worktree to repair,
     ++even if an existing `.git` file does not identify the expected worktree.
     + 
     + `unlock`::
     + 
     +
       ## t/t2406-worktree-repair.sh ##
     -@@ t/t2406-worktree-repair.sh: test_expect_success 'repair missing .git file' '
     +@@ t/t2406-worktree-repair.sh: test_expect_success "don't clobber .git repo" '
     + 	test_create_repo repo &&
     + 	test_must_fail git worktree repair >out 2>err &&
     + 	test_must_be_empty out &&
     +-	test_grep ".git is not a file" err
     ++	test_grep "\.git is not a file" err
     + '
     + 
     + test_corrupt_gitfile () {
     +@@ t/t2406-worktree-repair.sh: test_corrupt_gitfile () {
     + 	git worktree add --detach corrupt &&
     + 	git -C corrupt rev-parse --absolute-git-dir >expect &&
     + 	eval "$butcher" &&
     +-	git -C "$repairdir" worktree repair 2>err &&
     ++	git -C "$repairdir" worktree repair "$(pwd -P)/corrupt" 2>err &&
     + 	test_grep "$problem" err &&
     + 	git -C corrupt rev-parse --absolute-git-dir >actual &&
     + 	test_cmp expect actual
     + }
     + 
     + test_expect_success 'repair missing .git file' '
     +-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken"
     ++	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken"
     ++'
     ++
     ++test_expect_success 'repair missing .git file without specifying path' '
     ++	test_when_finished "rm -rf corrupt && git worktree prune" &&
     ++	git worktree add --detach corrupt &&
     ++	git -C corrupt rev-parse --absolute-git-dir >expect &&
     ++	rm -f corrupt/.git &&
     ++	git worktree repair 2>err &&
     ++	test_grep "\.git file broken" err &&
     ++	git -C corrupt rev-parse --absolute-git-dir >actual &&
     ++	test_cmp expect actual
       '
       
       test_expect_success 'repair bogus .git file' '
     --	test_corrupt_gitfile "echo \"gitdir: /nowhere\" >corrupt/.git" \
     -+	test_corrupt_gitfile "echo \"contents not started with gitdir:\" >corrupt/.git" \
     - 		".git file broken"
     ++	test_corrupt_gitfile "echo \"bogus\" >corrupt/.git" \
     ++		"\.git file broken"
     ++'
     ++
     ++test_expect_success 'repair bogus .git file without specifying path' '
     ++	test_when_finished "rm -rf corrupt && git worktree prune" &&
     ++	git worktree add --detach corrupt &&
     ++	git -C corrupt rev-parse --absolute-git-dir >expect &&
     ++	echo "bogus" >corrupt/.git &&
     ++	git worktree repair 2>err &&
     ++	test_grep "\.git file broken" err &&
     ++	git -C corrupt rev-parse --absolute-git-dir >actual &&
     ++	test_cmp expect actual
     ++'
     ++
     ++test_expect_success 'repair out of reference .git file' '
     + 	test_corrupt_gitfile "echo \"gitdir: /nowhere\" >corrupt/.git" \
     +-		".git file broken"
     ++		"\.git file incorrect"
       '
       
     --test_expect_success 'repair incorrect .git file' '
     --	test_when_finished "rm -rf other && git worktree prune" &&
     --	test_create_repo other &&
     --	other=$(git -C other rev-parse --absolute-git-dir) &&
     --	test_corrupt_gitfile "echo \"gitdir: $other\" >corrupt/.git" \
     -+test_expect_success 'repair unlinked .git file' '
     -+	test_corrupt_gitfile "echo \"gitdir: /nowhere/worktrees/corrupt\" >corrupt/.git" \
     - 		".git file incorrect"
     + test_expect_success 'repair incorrect .git file' '
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repair incorrect .git file' '
     + 	test_create_repo other &&
     + 	other=$(git -C other rev-parse --absolute-git-dir) &&
     + 	test_corrupt_gitfile "echo \"gitdir: $other\" >corrupt/.git" \
     +-		".git file incorrect"
     ++		"\.git file incorrect"
       '
       
     -@@ t/t2406-worktree-repair.sh: test_expect_success 'repair .git file from bare.git' '
     - 	test_cmp expect actual
     + test_expect_success 'repair .git file from main/.git' '
     +-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken" .git
     ++	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken" .git
     + '
     + 
     + test_expect_success 'repair .git file from linked worktree' '
     + 	test_when_finished "rm -rf other && git worktree prune" &&
     + 	git worktree add --detach other &&
     +-	test_corrupt_gitfile "rm -f corrupt/.git" ".git file broken" other
     ++	test_corrupt_gitfile "rm -f corrupt/.git" "\.git file broken" other
       '
       
     -+test_expect_success 'skip unrelated .git file' '
     -+	test_when_finished "rm -rf corrupt other && git worktree prune" &&
     + test_expect_success 'repair .git file from bare.git' '
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repair does not leave duplicate gitdir entry' '
     + 	test_path_is_dir .git/worktrees/wt2
     + '
     + 
     ++test_expect_success 'skip updating unrelated .git file if user intent is not clear' '
     ++	test_when_finished "rm -rf corrupt gitdir && git worktree prune" &&
      +	git worktree add --detach corrupt &&
      +	rm -rf corrupt &&
     -+	git worktree add --detach other &&
     -+	mv other corrupt &&
     ++	git init --separate-git-dir=gitdir corrupt &&
      +	cat corrupt/.git >expect &&
      +	test_must_fail git worktree repair 2>err &&
      +	test_cmp expect corrupt/.git &&
     -+	test_grep "unrelated .git file" err
     ++	test_grep "unrelated \.git file" err
      +'
      +
     -+test_expect_success 'repair moved worktree whose .git file has extra separators' '
     -+	test_when_finished "rm -rf side sidemoved && git worktree prune" &&
     -+	git worktree add --detach side &&
     -+	mv side sidemoved &&
     -+	cat sidemoved/.git >expect &&
     -+	sed s,/,//,g sidemoved/.git | sed s,$,//, >sidemoved/.newgit &&
     -+	mv sidemoved/.newgit sidemoved/.git &&
     -+	git worktree repair sidemoved 2>err &&
     -+	test_cmp expect sidemoved/.git &&
     -+	test_grep "gitdir incorrect" err
     -+'
     ++test_expect_success 'skip updating unrelated .git file and keep subsequent repair possible' '
     ++	test_when_finished "rm -rf wt1 wt2 && git worktree prune && git branch -D wt1 wt2" &&
     ++	git worktree add wt1 &&
     ++	touch wt1/1 &&
     ++	git -C wt1 add 1 &&
     ++	git -C wt1 commit -m commit-wt1 &&
     ++	git worktree add wt2 &&
     ++	touch wt2/2 &&
     ++	git -C wt2 add 2 &&
     ++	git -C wt2 commit -m commit-wt2 &&
     ++
     ++	rm -rf wt2 &&
     ++	echo "gitdir: $(pwd -P)/.git/worktrees/wt1" >expect &&
     ++	test_cmp expect wt1/.git &&
     ++	mv wt1 wt2 &&
     ++	test_must_fail git worktree repair &&
     ++	test_cmp expect wt2/.git &&
     ++	git worktree repair wt2 &&
     ++	test_cmp expect wt2/.git &&
     ++	echo "$(pwd -P)/wt2/.git" >expect &&
     ++	test_cmp .git/worktrees/wt1/gitdir expect &&
      +
     -+test_expect_success WINDOWS 'repair moved worktree whose .git file uses backslash' '
     -+	test_when_finished "rm -rf side sidemoved && git worktree prune" &&
     -+	git worktree add --detach side &&
     -+	mv side sidemoved &&
     -+	cat sidemoved/.git >expect &&
     -+	sed s,\/,\\\\,g sidemoved/.git >sidemoved/.newgit &&
     -+	mv sidemoved/.newgit sidemoved/.git &&
     -+	git worktree repair sidemoved 2>err &&
     -+	test_cmp expect sidemoved/.git &&
     -+	test_grep "gitdir incorrect" err
     ++	rm -rf wt2 &&
     ++	git worktree prune &&
     ++	git worktree add wt1 &&
     ++	git worktree add wt2 &&
     ++
     ++	rm -rf wt1 &&
     ++	echo "gitdir: $(pwd -P)/.git/worktrees/wt2" >expect &&
     ++	test_cmp expect wt2/.git &&
     ++	mv wt2 wt1 &&
     ++	test_must_fail git worktree repair &&
     ++	test_cmp expect wt1/.git &&
     ++	git worktree repair wt1 &&
     ++	test_cmp expect wt1/.git &&
     ++	echo "$(pwd -P)/wt1/.git" >expect &&
     ++	test_cmp .git/worktrees/wt2/gitdir expect
      +'
      +
       test_expect_success 'invalid worktree path' '
       	test_must_fail git worktree repair /notvalid >out 2>err &&
       	test_must_be_empty out &&
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repo not found; .git not file' '
     + 	test_create_repo not-a-worktree &&
     + 	test_must_fail git worktree repair not-a-worktree >out 2>err &&
     + 	test_must_be_empty out &&
     +-	test_grep ".git is not a file" err
     ++	test_grep "\.git is not a file" err
     + '
     + 
     + test_expect_success 'repo not found; .git not referencing repo' '
      @@ t/t2406-worktree-repair.sh: test_expect_success 'repo not found; .git not referencing repo' '
     - 	test_grep ".git file does not reference a repository" err
     + 	sed s,\.git/worktrees/side$,not-a-repo, side/.git >side/.newgit &&
     + 	mv side/.newgit side/.git &&
     + 	mkdir not-a-repo &&
     ++	rm -rf .git/worktrees/side &&
     + 	test_must_fail git worktree repair side 2>err &&
     +-	test_grep ".git file does not reference a repository" err
     ++	test_grep "\.git file does not reference a repository" err
       '
       
     -+test_expect_success 'repo not found; .git not for worktree' '
     -+	test_when_finished "rm -rf side other-repo && git worktree prune" &&
     -+	test_create_repo other-repo &&
     -+	git worktree add --detach side &&
     -+	cat .git/worktrees/side/gitdir >expect &&
     -+	cp -R side other-repo/side &&
     -+	test_must_fail git -C other-repo worktree repair side >out 2>err &&
     -+	test_cmp expect .git/worktrees/side/gitdir &&
     -+	test_must_be_empty out &&
     -+	test_grep ".git file is not for a linked worktree" err
     -+'
     -+
       test_expect_success 'repo not found; .git file broken' '
     - 	test_when_finished "rm -rf orig moved && git worktree prune" &&
     - 	git worktree add --detach orig &&
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repo not found; .git file broken' '
     + 	mv orig moved &&
     + 	test_must_fail git worktree repair moved >out 2>err &&
     + 	test_must_be_empty out &&
     +-	test_grep ".git file broken" err
     ++	test_grep "unable to locate repository; \.git file broken" err
     + '
     + 
     + test_expect_success 'repair broken gitdir' '
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repair absolute to relative from main worktree' '
     + 	echo "gitdir: ../main/.git/worktrees/side" >expect-gitfile &&
     + 	git -C main config worktree.useRelativePaths true &&
     + 	git -C main worktree repair 2>main/err &&
     +-	test_grep ".git file absolute/relative path mismatch" main/err &&
     ++	test_grep "\.git file absolute/relative path mismatch" main/err &&
     + 	test_cmp expect-gitdir main/.git/worktrees/side/gitdir &&
     + 	test_cmp expect-gitfile side/.git
     + '
     +@@ t/t2406-worktree-repair.sh: test_expect_success 'repair relative to absolute from main worktree' '
     + 	echo "gitdir: $(pwd)/main/.git/worktrees/side" >expect-gitfile &&
     + 	git -C main config worktree.useRelativePaths false &&
     + 	git -C main worktree repair 2>main/err &&
     +-	test_grep ".git file absolute/relative path mismatch" main/err &&
     ++	test_grep "\.git file absolute/relative path mismatch" main/err &&
     + 	test_cmp expect-gitdir main/.git/worktrees/side/gitdir &&
     + 	test_cmp expect-gitfile side/.git
     + '
      
       ## worktree.c ##
      @@ worktree.c: int other_head_refs(struct repository *repo,
     @@ worktree.c: int other_head_refs(struct repository *repo,
       }
       
       /*
     +- * Repair worktree's /path/to/worktree/.git file if missing, corrupt, or not
     +- * pointing at <repo>/worktrees/<id>.
     ++ * Repair worktree's /path/to/worktree/.git file if missing or corrupt.
     ++ * If the .git file is valid but does not identify this worktree, leave
     ++ * it untouched to avoid accidentally modifying an unrelated worktree
     ++ * that happens to occupy this path.
     +  */
     + static void repair_gitfile(struct worktree *wt,
     + 			   worktree_repair_fn fn, void *cb_data,
      @@ worktree.c: static void repair_gitfile(struct worktree *wt,
       	struct strbuf repo = STRBUF_INIT;
       	struct strbuf backlink = STRBUF_INIT;
     @@ worktree.c: static int is_main_worktree_path(struct repository *repo, const char
        *
        * Returns -1 on failure and strbuf.len on success.
        */
     -@@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
     - 			      const char *dotgit_contents,
     - 			      struct strbuf *inferred)
     +-static ssize_t infer_backlink(struct repository *repo,
     +-			      const char *dotgit_contents,
     +-			      struct strbuf *inferred)
     ++static ssize_t infer_backlink_by_id(struct repository *repo,
     ++				    const char *dotgit_contents,
     ++				    struct strbuf *inferred)
       {
      -	const char *id;
      +	struct strbuf worktree_id = STRBUF_INIT;
     @@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
       	return -1;
       }
       
     +@@ worktree.c: static void remove_duplicate_gitdirs(struct repository *repo,
     + }
     + 
     + /*
     +- * Repair <repo>/worktrees/<id>/gitdir if missing, corrupt, or not pointing at
     +- * the worktree's path.
     ++ * Try to infer the backlink by worktree path
     ++ *
     ++ * Returns -1 on failure and strbuf.len on success.
     ++ */
     ++static ssize_t infer_backlink_by_path(struct repository *repo,
     ++				      const char *path,
     ++				      struct strbuf *inferred)
     ++{
     ++	struct worktree **worktrees, *wt;
     ++	char *gitdir;
     ++
     ++	worktrees = get_worktrees(repo);
     ++	wt = find_worktree_by_path(worktrees, path);
     ++	if (!wt) {
     ++		free_worktrees(worktrees);
     ++		return -1;
     ++	}
     ++
     ++	gitdir = get_worktree_git_dir(wt);
     ++	strbuf_addstr(inferred, gitdir);
     ++	free(gitdir);
     ++	free_worktrees(worktrees);
     ++	return inferred->len;
     ++}
     ++
     ++static ssize_t infer_backlink(struct repository *repo,
     ++			      const char *dotgit_contents,
     ++			      const char *path,
     ++			      struct strbuf *inferred)
     ++{
     ++	ssize_t ret;
     ++
     ++	ret = infer_backlink_by_id(repo, dotgit_contents, inferred);
     ++	if (ret != -1)
     ++		return ret;
     ++
     ++	return infer_backlink_by_path(repo, path, inferred);
     ++}
     ++
     ++/*
     ++ * Repair worktree's .git file and <repo>/worktrees/<id>/gitdir
     ++ * if either does not correctly identify the other.
     +  */
     + void repair_worktree_at_path(struct repository *repo,
     + 			     const char *path,
      @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
     - 		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
     - 	}
     + 	struct strbuf contents = STRBUF_INIT;
     + 	const char *dotgit_contents = NULL;
     + 	const char *repair = NULL;
     ++	const char *repair_path;
     + 	int err;
       
     --	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
     -+	if (!inferred_backlink.len) {
     - 		fn(1, dotgit.buf,
     -+		   is_git_directory(backlink.buf) ?
     -+		   _("unable to locate repository; .git file is not for a linked worktree") :
     - 		   _("unable to locate repository; .git file does not reference a repository"),
     + 	if (!fn)
     +@@ worktree.c: void repair_worktree_at_path(struct repository *repo,
       		   cb_data);
       		goto done;
     + 	} else if (err) {
     ++		if (infer_backlink_by_path(repo, path, &backlink) > 0) {
     ++			strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
     ++			repair = _(".git file broken");
     ++			repair_path = dotgit.buf;
     ++			goto inferred;
     ++		}
     + 		fn(1, dotgit.buf,
     + 		   _("unable to locate repository; .git file broken"),
     + 		   cb_data);
     +@@ worktree.c: void repair_worktree_at_path(struct repository *repo,
     + 	}
     + 
     + 	dotgit_contents = contents.buf;
     +-	infer_backlink(repo, dotgit_contents, &inferred_backlink);
     ++	infer_backlink(repo, dotgit_contents, path, &inferred_backlink);
     + 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
     + 
     + 	if (is_absolute_path(dotgit_contents)) {
     +@@ worktree.c: void repair_worktree_at_path(struct repository *repo,
       	}
       
       	/*
     @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
      +	 * prefer inferred_backlink over backlink.
       	 */
      -	if (inferred_backlink.len && fspathcmp(backlink.buf, inferred_backlink.buf))
     -+	if (fspathcmp(backlink.buf, inferred_backlink.buf))
     ++	if (inferred_backlink.len &&
     ++	    fspathcmp(backlink.buf, inferred_backlink.buf)) {
     ++		repair = _(".git file incorrect");
     ++		repair_path = dotgit.buf;
       		strbuf_swap(&backlink, &inferred_backlink);
     ++	}
       
     ++inferred:
       	strbuf_addf(&gitdir, "%s/gitdir", backlink.buf);
     +-	if (strbuf_read_file(&olddotgit, gitdir.buf, 0) < 0)
     ++	if (strbuf_read_file(&olddotgit, gitdir.buf, 0) < 0) {
     + 		repair = _("gitdir unreadable");
     +-	else if (use_relative_paths == is_absolute_path(olddotgit.buf))
     ++		repair_path = gitdir.buf;
     ++	} else if (use_relative_paths == is_absolute_path(olddotgit.buf)) {
     + 		repair = _("gitdir absolute/relative path mismatch");
     +-	else {
     ++		repair_path = gitdir.buf;
     ++	} else {
     + 		strbuf_rtrim(&olddotgit);
     + 		if (!is_absolute_path(olddotgit.buf)) {
     + 			strbuf_insertf(&olddotgit, 0, "%s/", backlink.buf);
     + 			strbuf_realpath_forgiving(&olddotgit, olddotgit.buf, 0);
     + 		}
     +-		if (fspathcmp(olddotgit.buf, dotgit.buf))
     ++		if (fspathcmp(olddotgit.buf, dotgit.buf)) {
     + 			repair = _("gitdir incorrect");
     ++			repair_path = gitdir.buf;
     ++		}
     + 	}
     + 
     + 	if (repair) {
     +-		fn(0, gitdir.buf, repair, cb_data);
     ++		fn(0, repair_path, repair, cb_data);
     + 		write_worktree_linking_files(repo, dotgit.buf,
     + 					     gitdir.buf, use_relative_paths);
     + 		remove_duplicate_gitdirs(repo, path, backlink.buf,
 -:  ---------- > 7:  130ec74ba4 worktree repair: reject ".." as a worktree ID

-- 
gitgitgadget
