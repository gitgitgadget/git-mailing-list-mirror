Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907204;
	b=AvKPLuuo2aNSOnk8F2nWkgQHCLtG+4rympOtm5zQzTg8QzuXrsHoDkPk1uEFbi92LGii
	 fWWOHEIpZhQVWVG47R2eTk+MCrVBCfaK6h/rYu86qwb9pHmJMajhoGIx1T9JOJ10pNzDy
	 AP9e3uwkaMxb5QuOxc3Yb/Uqr4VqtS5xCg/YGxXRWMpIuG37zEJrzmR6y9+RyCDAUxeIE
	 EgcQ7tSp09mPxUQ5vTflmt20SOTt+cpfwfVpeEfd00O12Re0Hm3flxcHs0MdH/PsVxu1D
	 P2B8SND4IPcqNgqHBcKR7+miYrQHLsSvAfOCKjVxhmzzWJ6gHYEL1U+/jhr9zcbqKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=JRe9wjRx+lSFqjm2bqXlm3wdPdVAJBOWgVFFhfgmi1Q=;
	b=vobQqu4T6/5+EwGxytv4dAZHTI+6jttc7UQJR/UM6dfiAOl0yFhft/zZG36ufCT01bwH
	 XBIyj9FNtUODk0+GZfsnD8wjm8z0yMP3WzIOtEH8hybWPaTpfBNXwg0a8U8Dk48wMmeb6
	 ZKX8/LfBuUroRl9Sctj1dRlRX7BZgKYtcg8ZeduCZFCnmxoa2s5BJWGM2ZvVoQMCsyPZe
	 shQyL6iAjYhCJTK0jFXj1/AlA9ZNm5biciibjPIhbdxSchswdYwbfxJahzVOpak6VnL7o
	 DDqx/twHEG/k+aAGP2jfo4u30gbCiHtbonfa8nNGM1rMu5/ta0ddsuRkzfOYFhlZf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9PwBEYP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC39606A31C
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 23:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC39606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9PwBEYP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38644aedba1so14973107eec.0
        for <git@vger.kernel.org>; Sat, 28 Nov 2026 15:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795907203; x=1796512003; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JRe9wjRx+lSFqjm2bqXlm3wdPdVAJBOWgVFFhfgmi1Q=;
        b=C9PwBEYPUGbYxIZ/pPq4FlemnEC/N2MVfi2HWwF5B6hSYt/IAo0IIyl9kEIVhdIGUe
         7D3w46rI4WryRACR9/Fidr4IPMHQrU0xyuH+nTwHP98D42MQp/zBZrftYGm4IcyZMAOn
         7UG9S0TeTy9oFa8eqSeMLUxeVR7j+EJKmF4zKg+JWkNwxBi50l5svoq1wIQ3y46WJwhX
         WMAvkIwDvlRXARuixYi06kr80SaSUjLk/iLCEW8kL/xK5JRtelOYY9Mfj1LDjgQxx3EZ
         xrudDa2ICSdDv35N03SnSfGmyoLEcLNxoIw07j8/WYtsBTENQs/UMDyaGbadQ0po4D3P
         SE1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795907203; x=1796512003;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JRe9wjRx+lSFqjm2bqXlm3wdPdVAJBOWgVFFhfgmi1Q=;
        b=pEKrDN2pnZB2PDC6bmQpVsXU2BHz2OYG96Ey/4Wh5HCLEoucU54oaGD8pbVCl7g15K
         P9oujm+xcMxqYTKoy3LyytkyvSUbnSz/D1EZ5ywPoEjX8ATCeYq1cT1F2x95l5YSvFZB
         hiwW9KKVqvkxsXG5u2/q4AZfZtVrZ3jLAAecnN4hTt2Wh8J6LEd0CjAKwaaN264Wjt0T
         Z4n8WfrXcF0WgZoT1FzCPTFWeZFpchRUVat3qcjI8JlU+hPNz0V5bqTJloOA0VAnPaB+
         LLvgMz7bY0YWnyIJU3z9Q2896tlqe0S36PsWuECd18+Wo2c+ftk2zPRz1hmihO/7nay3
         d2Cg==
X-Gm-Message-State: APuU4Z83QFaHr4vG6ZlifTPxSg3J9FEOpLqKcwLHGNBpOShoISHl6XV2
	UN6lUnXQuuwoNO/hG08U6bhbZB6C8h49Ki7UxHq9IbaJbypFjcQa3XU2QAy94ON5
X-Gm-Gg: AZFdTZcaaFpdZLBpmDG22FWfUgsKTV1f9sUm9neOKrIiF4oUiUUElahAle2S3tmy1No
	1b97k5gCu+Ogl7qsDlOdUfGzh6IUo6pDBO7eY20kPmojKQXKoSG91BRZ0blYm2LkW3hB4sQtXlM
	mhorL81SRxTbF2fh9+1ILsS9e31POnmD26Oaqku26P6/P88n80hm3ONRgXBLAaRNQV/lMV3B0NO
	cQIfI0ctnAX1H2QSV/2MKIsO3PA9ctv8NKXatQuYHm6KlAfwgEpj9w9HD8UEJpcV3R0PN3cWf4F
	5Sj7RJcB71UFqbXUjQwR56q+HX8J7vvj2517k+BdFecxHKSXBODBkx/Uxgc6q2FPLnaYsr/DnZx
	Y+ael0/Rsos/2gAwLtvUW5kVU+sRP564nrm30K+rMIvykrq3EMDv7z5uxtbxelb1hQB9RYgU0UD
	KPIOExvrRkEXSrDZ/Nt26RU9g0Od0DJqB555NFg1+RZwWYMnCNRreX/LLG1VVLXXB5TMUHYcNJY
	eRqqlNBRd/AbkLtmBsi5QwAXrQ8x2L3NC56pzHeiaFze7569cJv1Qh7RySFECTk8e7JAqviGOl5
	VeHKiqEOk/6ekZsaU8f1FeRgaN0Edc4=
X-Received: by 2002:a05:701b:4586:10b0:1a3:9936:d11e with SMTP id a92af1059eb24-1b558384bf2mr26526219c88.41.1795907203279;
        Sat, 28 Nov 2026 15:06:43 -0800 (PST)
Received: from [127.0.0.1] ([20.168.100.97])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm109975319c88.9.2026.11.28.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:06:42 -0800 (PST)
Message-Id: <pull.2339.git.1795907202117.gitgitgadget@gmail.com>
From: "Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 23:06:42 +0000
Subject: [PATCH] worktree add: skip HEAD reads for destination checks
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
    Patrick Steinhardt <ps@pks.im>,
    Maik Riechert <letmaik@outlook.com>,
    Maik Riechert <letmaik@outlook.com>

From: Maik Riechert <letmaik@outlook.com>

add_worktree() calls get_worktrees() to check whether the destination
matches a registered worktree. This also resolves HEAD for the
enumerated worktrees, although check_candidate_path() only needs their
paths, IDs and lock state.

Use get_worktrees_without_reading_head() for the destination check to
avoid these unnecessary lookups.

Detached git worktree add --no-checkout with 200 existing linked
worktrees. Median of seven runs per version, with warm caches:

              before     after
files         11.13 ms    6.77 ms
reftable      18.86 ms    7.60 ms

Signed-off-by: Maik Riechert <letmaik@outlook.com>
---
    worktree add: skip HEAD reads for destination checks

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2339%2Fletmaik%2Fworktree-add-path-checks-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2339/letmaik/worktree-add-path-checks-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2339

 builtin/worktree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/builtin/worktree.c b/builtin/worktree.c
index 77ecd0f71f..82a93b0adf 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -473,7 +473,7 @@ static int add_worktree(const char *path, const char *refname,
 	struct ref_store *wt_refs;
 	struct repo_config_values *cfg = repo_config_values(the_repository);
 
-	worktrees = get_worktrees(the_repository);
+	worktrees = get_worktrees_without_reading_head(the_repository);
 	check_candidate_path(path, opts->force, worktrees, "add");
 	free_worktrees(worktrees);
 	worktrees = NULL;

base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
-- 
gitgitgadget
