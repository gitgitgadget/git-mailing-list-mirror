Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389097;
	b=Nx70UWVI76ZQVHs7dLX1Cw9/+cMTtoqLVp0I4149HTmEsAlaKMoKOjwfv4oLYVDWwBY3
	 TJWfo+sdAVf/YOfQIS3BYahp7StX+8uiE2evprAH0UmgMF7+RA4SQgfItjleUPaDfzuCM
	 Au09mHDwwhY0TwDN6vSmejmnj1i9CkuDmfP5VXlOmA4B+AHkCACCbWFbQlAcSAxCjxatv
	 Vsnzs4FnpPObdo5uzImMxs8O8GzFXGB3OhVEDkjalnNRuQEDHgNgavq38hwg1rEtEJM0T
	 zJtdB+3rLeJllV32NfvuafuJMpDoHtyby4xyoukXMwTKo7Kgb/yAeCCXzcOjAs5pKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Ig9ixeOay2afAx9mKPcsoLUjBWz/fI9E4RZQ0i5BMKQ=;
	b=lYOvif18N0y67+qJRfPILbm8Lyfor1ytVpg/Z/SBQ9+I0NSw80fac84OEAKCAVJNQ4lw
	 k3IFXdhdNBVbPIaIlrpW0gb++VYBQdlkz7skBcFdW3/lNWFE1l8MEUsx8GsGWlREJ2uKy
	 vlwu/tEgW504jUYsCBwykd4ZZIGCsOiwaFFL8mE+zybnNSrR27rmhDxswSrK74qd9gIRT
	 LThz6mrXLvolS6UJRkBtm6yZqu9n4R2JmUfwvk9fFJh5nSo+nxM2Rmv+sh/TLXCSu4/SK
	 SZv511y+OrhMkJAw/ML8dJA0/PLm2OdsyNtBpR3RI1fbipBHKI2kJTIF8E2tGC1DhRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3dgyg4f;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5662B606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5662B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3dgyg4f
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so604714a91.1
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389096; x=1796993896; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ig9ixeOay2afAx9mKPcsoLUjBWz/fI9E4RZQ0i5BMKQ=;
        b=z3dgyg4fiCouH7/huvuN6gn909rCM4Tf3mOGd2Wp88QFrznHkW9KhC98k5Bvl10pJT
         eK5tbLVUe6aLbppSjIa/xXB57Sgu80M3JpZA39SijJKzUiLPB3NXcxbgxRqBQRZLEydZ
         yhPxJb/UzGkLYC/yrptKPSheL1Yx4rod2EpMX59Gu9t2UVULvBjtu2qeLCJ3yPpjDylD
         e8oqnMFiO5+eM7UmR88hWL8v6rBQe3qtO1oNNhXgYelzO595dvYelvlMvYttCM0TGNah
         jDpX0S9QARqIOjA877yHZ8uVdcjIiMF+hIoLC/3y2T8FrOI9vP5Q8kfB9JlDyQ5YyRE9
         uSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389096; x=1796993896;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig9ixeOay2afAx9mKPcsoLUjBWz/fI9E4RZQ0i5BMKQ=;
        b=mARk34ZZvY8WOnZNojrMu+ohZgya0PP09NinOPbC+mmtEleNwlXWdG6M5wFPbnDc/w
         YGP9auemAD2nTUBV6CPwzgNjJ17gctFl1iT4mvamU2LRlW6yHKkinEEOjZz1J+UwiFBT
         SZtAigUw9yuPEylRHNCnyK4Mo1h0AnsyvwWbGerC7hb11Ze89XSqxsRHgMvA7vy9bk6f
         p54C+4raquOS0UB/IEWoPthMbsNKY6/ckXBw//zgSOm5CvE2xgfcA+OJFb5967UN/2d2
         TGcgMxJg27Jl922aoV75oMIqAE2HvNd6ySN/+aVbqmNOK1oFlN9xyHqox+AhIfzXVR4u
         WVtQ==
X-Gm-Message-State: AB4q+uE78eEdI4HS/YDWymwdlgtiAevX+2tQ+CRbXHggSpHL54AMTzw3
	9HxhzDIYwy2EJ8JUuCC+xb9hW646BLQDnNs4t6sNe5lNIH93r6ZmU7/+G+Kxb7/Q
X-Gm-Gg: AZFdTZe3Dhz2c7hEmwEHQgoCT4K228lwtx1szVAyr2VaM+Fyi1hhmKHMguckYzp9YM4
	viAOWmnq+1iG8MZlG/Jbnuw43vE5tW+dn+lMYxfkk3+FpMyjIIwN7H3MfRRDYBjgCPDnbuFrRwM
	aDKGiI0kgEyEAZVITKENBkHosrAdeRhMEkyD6eq8+14eGYPro/dS9CQ5iYDBFryJD57SJ+BxMVJ
	iJlphEn5bSmhlBRxVV9aDmIhI6xautMVlWpbd8G4Wnb7PGrQTR+1ncH43I7zFudms9GnN4/8AuD
	QPltSsi3q8Q7NoU8kt3OO4X966Up8bDw4IT9zUbygr7DtFAniEeMKbyGW5Kp2CrM2Mw1bURKdyl
	u0QzV/vttUhs6IMhyhX7OFZWkfOuuAsi0R0G+m/WotqJkb5ahxm4cKzgA4Fuk+iJ8DPD0k8w16m
	aiYmH+TRkpFs2QPCr6V3m7RQ3d/zUplpuDWucSd9Sp91o1GOV/d/HEB9fhNuHCfiuv0Y3EHmLel
	NkNjGRdlA4A7fOzqr4dtjxVV61yxPovrL01KQqDJs6UOUGw8xdpOr1aPKkmt7mOSxoP/0Vq/k0O
	tjqVkzoyU5Ne+pSR032kvQIIOg5vEM+k
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr1732309a91.59.1796389096411;
        Fri, 04 Dec 2026 04:58:16 -0800 (PST)
Received: from [127.0.0.1] ([4.149.246.120])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm3955601a91.3.2026.12.04.04.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:58:15 -0800 (PST)
Message-Id: <bceb173f58b82ea63b1849e0a4dd2c17442780bc.1796389090.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 12:58:10 +0000
Subject: [PATCH v6 4/4] status: test submodule URL warnings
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Exercise the warning and sync advice across output formats, relative URLs,
pathspecs, ignored submodules, populated remotes, and commit status.
Document when the warning appears and how to clear the mismatch.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/git-status.adoc |  12 ++++
 t/t7508-status.sh             | 121 ++++++++++++++++++++++++++++++++++
 2 files changed, 133 insertions(+)

diff --git a/Documentation/git-status.adoc b/Documentation/git-status.adoc
index 9acca52bfb..6e997fbef0 100644
--- a/Documentation/git-status.adoc
+++ b/Documentation/git-status.adoc
@@ -22,6 +22,18 @@ are what you _would_ commit by running `git commit`; the second and
 third are what you _could_ commit by running `git add` before running
 `git commit`.
 
+When a submodule's URL in `.gitmodules` differs from the URL cached in
+`.git/config`, `git status` warns that `git submodule sync` can update the
+cached URL. For a populated submodule, the warning is suppressed when its
+default remote URL differs from both URLs, since syncing would overwrite a
+customized remote. Relative URLs are resolved as `git submodule sync`
+resolves them.
+
+The warning is written to standard error in long, short, and porcelain
+formats, and is limited to submodules matched by the pathspec. It is
+suppressed when `--ignore-submodules` or `--ignore-submodules=all` is
+specified.
+
 OPTIONS
 -------
 
diff --git a/t/t7508-status.sh b/t/t7508-status.sh
index e10c961268..ff03c6a96e 100755
--- a/t/t7508-status.sh
+++ b/t/t7508-status.sh
@@ -921,6 +921,127 @@ test_expect_success 'setup status submodule summary' '
 	git add sm
 '
 
+test_expect_success 'status reports submodule URL mismatch' '
+	test_when_finished "rm -rf url-test" &&
+	test_create_repo url-test/source &&
+	test_commit -C url-test/source initial &&
+	test_create_repo url-test/super &&
+	git -C url-test/super -c protocol.file.allow=always \
+		submodule add "$PWD/url-test/source" module &&
+	git -C url-test/super commit -m "add submodule" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		"$PWD/url-test/updated-source" &&
+	git -C url-test/super status --porcelain >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	cat >url-test/editor <<\EOF &&
+#!/bin/sh
+echo "status test commit" >"$1"
+EOF
+	chmod +x url-test/editor &&
+	echo staged >url-test/super/staged &&
+	git -C url-test/super add staged &&
+	test_set_editor "$PWD/url-test/editor" &&
+	git -C url-test/super commit >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status --short >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --porcelain=v2 >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=none >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=dirty >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=all >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status --ignore-submodules >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status -- .gitmodules >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status -- module >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	test_grep "git submodule sync" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super remote add origin ../source-parent &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../relative-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../another-relative-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super/module config remote.origin.url \
+		"$PWD/url-test/fork" &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../fork-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		"$PWD/url-test/upstream-source" &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super/module config remote.upstream.url \
+		"$PWD/url-test/upstream-source" &&
+	git -C url-test/super/module config remote.origin.url \
+		"$PWD/url-test/fork" &&
+	git -C url-test/super config submodule.module.url \
+		"$PWD/url-test/stale-source" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super/module config --add remote.origin.url \
+		"$PWD/url-test/another-fork" &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../another-fork-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super/module config --unset-all remote.origin.url &&
+	git -C url-test/super config --add submodule.module.url \
+		"$PWD/url-test/another-configured-source" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err
+'
+
+test_expect_success 'status compares relative submodule URLs only once' '
+	test_when_finished "rm -rf url-test" &&
+	test_create_repo url-test/relative-source &&
+	test_commit -C url-test/relative-source initial &&
+	test_create_repo url-test/relative-super &&
+	git -C url-test/relative-super -c protocol.file.allow=always \
+		submodule add "$PWD/url-test/relative-source" module &&
+	git -C url-test/relative-super commit -m "add submodule" &&
+	git -C url-test/relative-super remote add origin ../a/b &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod1 &&
+	git -C url-test/relative-super submodule sync &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod2 &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/relative-super remote set-url origin a/b &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod1 &&
+	git -C url-test/relative-super submodule sync &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod2 &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err
+'
+
 test_expect_success 'status submodule summary is disabled by default' '
 	cat >expect <<EOF &&
 On branch main
-- 
gitgitgadget
