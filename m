Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430765;
	b=k9Gw1axkvNJiZqTrY4qLDkPxVVm9pOGkAk160IprwpxtUxYxQMs8YYuxLr1eXWGAB5rp
	 TBghXTBaLb1LKhhj0jup8+yH5grtrBAKcoP5GCN/bFnejyxzU4jJBMGVWo1N65Az8dDXK
	 yxyBbytpuFfYRcoiInAiqDCkaUqu5s21pLZKcM+JSzw88/rCQEb6P01BpJFcRjqECqibk
	 iIaDaJNnOiyVRNdTb9nlM3rIYjEyCuSy1jOkZjx2HWyceGNX8e3HVoj1aAI7/9tuv1YLS
	 Ts2CuC//rJ/M16RV8lkitmi7Flrvy9WlEpJ1YLxdhFQhNzevNokGxt0UPiEFATuSkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=iznxqKTz10z6O/VVm1P+BehHH/L0FsjPDO3Chxh86XA=;
	b=jBh6pQkUui4edjK+EMiiBBv+JrAGp0FzOX/GNHmQnDzNzRiKLoTcrJgNkJTlV987qVKx
	 GA31M8J3K4z7T0V+v3TNl1Tn/Qn48JurlBV9FAEpmRFtx+O4u4O0JykyjDhZ2qBS+oVm3
	 0dXN/vcn7C9OJqxnaX9YzgpSgaMWghNhy+OhJFfCzWSu0L+SzLuy8tGQOsiE/9PizJs1Z
	 Q037tq/SpdXcVC8Oi0xUI/j3q33MpvMAk7FLHxxSOOD4wZD8GQ0hCNNWr0WiRvvqwE8g1
	 Eyu6/pIEcZ5jcq5oZlGQT+kgYEEl6bUyjZ7JpzIAWlyUEK4CQSVLoAP/TYrLunfjd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlwXlEH3;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF2C606A683
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 04:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF2C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlwXlEH3
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so496386a91.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 20:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798430765; x=1799035565; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iznxqKTz10z6O/VVm1P+BehHH/L0FsjPDO3Chxh86XA=;
        b=mlwXlEH3luFMglzQScKPB30EFynG6vWbCq/xuIdsos5YhCoOT+si3nSZBOLVAwKQY4
         rgwb/0ADW4qRR3XHGGDfVtOazsVzq3Fghb6exbWoeDBn1VWV4/oD4noIBIS9ga5r2eWL
         E43zxhoCHubHlXyE+hJ6tngs//wjbyccqeTHfv8HybqFEXGEZPDYOMTtpwBI+Ds5JVsH
         YOw+jtqtAF/h6pMaMpl1/xPqXSR0khj2xvHQgC+7ZwGgZFoNnZsn9TRL8VZ5ebMaoMfc
         sSG7vYyJdk8mFlRSo6l+b8DWa0zE4cosBTpPKYrxHA/AlfsIOZCY/WTWLkbemfHV0lcK
         v34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798430765; x=1799035565;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iznxqKTz10z6O/VVm1P+BehHH/L0FsjPDO3Chxh86XA=;
        b=HxDrv88NzmiCyhJoHTfJE3Gx1OsC63SFq8OsIM+FUiQiNIwP41AyiJsSB/05An5zqB
         qX5SJ1e6zK2jS/pemv9wQSoHcCfzRh65j103J4E10D4P1GkdoxWBxK6mH52G/pjunXxd
         N0Bjj3O0qTWOHUBrb5B3lDCFLdkVbKwV83n02iy7sPJDQMSHsavXprycsSBac5/l+V+1
         PWGqPtdEoV/UhguBg0IRT0bsG5hYQJs7Jf0ne+i2E2+EqYG1ROm8ySakKRbS7P9D/mRv
         ORT6FreufXGQRZltyU8UZ32OjrwSNV5mwa4a8ngVtzqAo5aYxyuyoseotCkrxLcVNpsY
         K2Vg==
X-Gm-Message-State: AB4q+uEC0MyYlsDYAQNsyYjkyjbkVF4c9yOt/LaVpGTslWznGOtqYQ92
	2yN0Ghy2tPM0Bp8tFODMptKPCyrbIkuMl9RTo6hpaYfpr8vlJjOKqqpADUSM8LgO
X-Gm-Gg: AZFdTZcCfJxvNeG26ksI0/ymrP9gB/o9nqGeTCCWxqmaxEEHq5StFXYibdLD2Sf9NlT
	6NDz+GFMlHyvYWzpCmu/8DNTJZhkPlzcEQze7DpBMJ2az4mIBFOH8qbfW5yKeT3nKLW5j1bnE5/
	wwh8ePQnl+wTrieDYw5Yi3hZfmwBLQWTyS6b+R45RfU3ysUe7iJA8NIhvtPjskTJqBLa8UqhohV
	qj/SH+5Fzt2BMk55YV1XxttgK5UIFkFXC9Am5tNjuy4fBEYCXtTxyJUM10gWrXm1z+szJoJkhOL
	NvWHi3LpcI8aYHQrRnHLKPWlSMC5vNJD2gi6tZbmU5AJJHX2BsNK0TvDMv74cEFLIEAMxFU/XEp
	gZ5X3lw9mcJMMpkkY6mlQDS6c7P+/7F9dDum8ET2yNLlJMyT5l9mgUPL5g4juzjM1i8EuqbT3Gc
	cFse0Je8MOC18G+Qqf9BQZZFlz4x2HCerm0pveuQp2qdZB1n6XyKzwyCWoOjnrVQNP4UajCPt0c
	c2Qwo9cutDvTH2zzVyVu5sYplcdY0jdh4UXRVYGvWlhnAleLwKMOx15Mr5v0oRWZFmMAA8f8i/E
	YLZGoSEhWtCam9FwucBNPmGwisO2Jzn87V0fhdTdyjzxVSpySB76
X-Received: by 2002:a17:90b:17d0:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3bbbb45135bmr15319604a91.22.1798430764532;
        Sun, 27 Dec 2026 20:06:04 -0800 (PST)
Received: from [127.0.0.1] ([4.155.111.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm2727034a91.2.2026.12.27.20.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:06:03 -0800 (PST)
Message-Id: <130ec74ba4aa70b42fccb26b925733991e6fd3fd.1798430753.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v5.git.1798430753.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 04:05:53 +0000
Subject: [PATCH v5 7/7] worktree repair: reject ".." as a worktree ID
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
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

The worktree ID extracted from a .git file is used to construct the
path to the linked worktree's gitdir. If it is "..", the resulting
path resolves to the main worktree's Git directory, which can cause
repair to create an unintended gitdir file there.

The same issue with "." is already addressed by the preceding commit,
but both cases are covered by the test added here.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 t/t2406-worktree-repair.sh | 25 +++++++++++++++++++++++++
 worktree.c                 |  5 +++++
 2 files changed, 30 insertions(+)

diff --git a/t/t2406-worktree-repair.sh b/t/t2406-worktree-repair.sh
index 7f65bca636..5425442ff1 100755
--- a/t/t2406-worktree-repair.sh
+++ b/t/t2406-worktree-repair.sh
@@ -184,6 +184,31 @@ test_expect_success 'skip updating unrelated .git file and keep subsequent repai
 	test_cmp .git/worktrees/wt2/gitdir expect
 '
 
+test_expect_success 'do not infer gitdir by . and .. in .git file' '
+	test_when_finished "rm -rf wt && git worktree prune" &&
+	git worktree add --detach wt &&
+
+	rm -f .git/worktrees/gitdir &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/." >wt/.git &&
+	cat .git/worktrees/wt/gitdir >expect &&
+	git worktree repair wt 2>err &&
+	test_path_is_missing .git/worktrees/gitdir &&
+	test_cmp expect .git/worktrees/wt/gitdir &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/wt" >expect &&
+	test_cmp expect wt/.git &&
+	test_grep "\.git file incorrect" err &&
+
+	rm -f .git/gitdir &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/.." >wt/.git &&
+	cat .git/worktrees/wt/gitdir >expect &&
+	git worktree repair wt 2>err &&
+	test_path_is_missing .git/gitdir &&
+	test_cmp expect .git/worktrees/wt/gitdir &&
+	echo "gitdir: $(pwd -P)/.git/worktrees/wt" >expect &&
+	test_cmp expect wt/.git &&
+	test_grep "\.git file incorrect" err
+'
+
 test_expect_success 'invalid worktree path' '
 	test_must_fail git worktree repair /notvalid >out 2>err &&
 	test_must_be_empty out &&
diff --git a/worktree.c b/worktree.c
index cf4a25882d..ab7c38ffab 100644
--- a/worktree.c
+++ b/worktree.c
@@ -675,6 +675,11 @@ static int get_worktree_id(struct strbuf *worktree_id,
 		return 1;
 
 	strbuf_add(worktree_id, id, id_end - id);
+	if (is_dot_or_dotdot(worktree_id->buf)) {
+		strbuf_reset(worktree_id);
+		return 1;
+	}
+
 	return 0;
 }
 
-- 
gitgitgadget
