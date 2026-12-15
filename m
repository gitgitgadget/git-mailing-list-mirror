Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322234;
	b=w/g7lJNGHS7PNDWE4ovwvbcazPGYVXt54IVHUfcFxzsBjFGQo+hFgZIZJObfurjZfXJp
	 VhaAgmvzyZxPt4IeWtb4NJR1Os/0A5Wauh9hngTLD6tTdU5cTLXlzujIZpTGhYKU7RjUI
	 BzPf/o25UfVYXr4j14hoVZZ7Q2/wXf7wnt8F0R/rMUz7I5qrnGCac0hLULaH05RRweTel
	 ltRWDOkZOOYQfK1Rc7cpaUOnjN2DJXAi8+bIMPk3ANCODmmwqBgZJnaRbQr0tcYU2J1es
	 KElA1a+2QEF4FW5j3yvP2/DFp/UQ345pgARj4TdYgP56/COTct/H2vJDpdgO+Xbs6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tju60BmyNLPcmrh3bdSJ2UMJXwxtgjnwMuEHzvSEFw4=;
	b=fTGzuTtKQPQnfqi0VQ3H/aIfi4pc3ACF+OXWxxf02pMIKafjc+vd1m8crFrACCsENk5h
	 r7sGlOG2VhwtERCWxo8onnB5BqX08iPYnA53wBco+59vBJloLYGJnQQvn+WKgx1ElGT8b
	 XOfVS82hsHE5HTW/SD5k+khjYfKRT1Cw5yci4a9Wn0Gy5iY6M8+lc6cMPQwBmD16eRzOV
	 9Gd469I59aV5EQy5sPV8HYYFD5bbV8kiGSsnRbWywRCEZBMdOgcFa55By9CTGKgcZqd7I
	 rEKAYktmHARN/CtBf5p2cV391ytkB0NZHsOltd2e/N8Vtcvz1KaAczHiJe4Iw39PHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igP2wvTj;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399B0606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igP2wvTj
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e9316550d7so239582b3a.2
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322233; x=1797927033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tju60BmyNLPcmrh3bdSJ2UMJXwxtgjnwMuEHzvSEFw4=;
        b=igP2wvTjz++ROy7WTskZ4TshaXwsdOsuK7gqsJXKoAiV0PUMoLgdrbXUgffbNX5ixP
         Wj47o63uY+H0NPEOd9nTykgIPJsruWFuUilL1plh/Rf9dyr8dUyCl9y9w54osb7bje3D
         69w0Chpffh615OBbvO367nKnIRypEg4z3Z8xJmGIXJwCK3BDk3nSKT0vEZGdjhoJkLkP
         QjIkTGKXsLPlawcuaP8CIau+qu1KfeG7ge/6mZXHQkxFgCSIey/YFfSyJR9Aag7GMxG4
         S7Pjr7ItBBrCfUb7MAWobIkY68UQcXBUEdrUBAJUaGJDtyeVvqRFGp0WYTLZAjf02zDY
         JUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322233; x=1797927033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tju60BmyNLPcmrh3bdSJ2UMJXwxtgjnwMuEHzvSEFw4=;
        b=aoeyWAQht6IqW+SLjYcsDSrsdkcnzYYg2M6Ha0ppPmg003SVy+oE0y62KCLnsAGQFK
         Gq9GNVPL8KGIkG62xOHaBmUWJfejSig3MklLqX+TdGgmsIcOeEj4xOMdyS+SVH+bpdGf
         KKsuPVABaSiiLa6iFRLvZJu+z4q/+o2IoM/H1xRPl5iCA/uTR5T2q/YJjJJrzxqIA2CR
         USnH65Uga+pafE86hWefMv9LkXjMqnAksTg29pS9DH0RIiSICjmCz77w7RJis8ekAu3Y
         HUBl+qaohekzTXt+02eT/RU17VmDkH+yNjqZUoMTmM+jLtf6eEJT4gMz8L9gjgy4P5gb
         gBGw==
X-Gm-Message-State: AB4q+uHetXnI4G8LW47JZRv0XcBFmjtDzLKlWHbT2I3mvTxN3s3lu6Fi
	YQ67BRT0ZFLqb33MLKE/Js844Fp0ASW5bhT72qIL+1S0hZacCb0vmd+VvgZWGA==
X-Gm-Gg: AZFdTZeSjJEsSFk/rg9X+zd5bdFqfF5LzGnavxlHglfl6W6CJ6XVR1ZzYcJ35jV2k7o
	F/UyHYLD7U4GLFPpKacIxkA4x26r+fyq5gghpLtBLE3NA+PeigrcuOMpvisl/5lBrwQ7S2wrNMm
	SwpSYJMSwXNyBtP1sO4tMgp+m2vzEzbqzH3b0SxIe5aw7d2zQUSHIK0/0ogmwAeafxIsKU33dvI
	tnxhBmqQLwcOl7l5b8ZK7Owi8f4GyiYDWq/AQhboipwjz783gmHDcVmhK9YYKQoCwAD2anH3kgM
	dHghw1Fo4vrZH8je/7zPFVK7hvlwPDgMi4dtCrOJv6EdVRJEfVCtdQRs0GB1D1vbjjFjEBjpmY7
	MAs7PfI+1AvuqsFdwFbvUJQbkE3a5rLm3QIacEv/GvECTr4y2De+t7L8Gh7cKTkxkAzy4SfmmpZ
	6Ova4sgh9114kqMsXfESN0pSPh7xt5R2c458riQVkGRNHZzCNs2Oxv+SjAHtPFvhkENBb1NvezY
	W+FPv3wM0FqaXWMJwcH7lMAZBs6A6tzdG5qkkOeD7ErinihCAuT3Pbwdh8yc5Rh8brh4WfWji5a
	9n0M0Ml9NVRaPVlFdGNfM9bE5mv2raT+sxjDd0VSprjSSInFug==
X-Received: by 2002:a17:90a:e70c:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b8e9fee18bmr7642428a91.29.1797322233340;
        Tue, 15 Dec 2026 00:10:33 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm11850075ad.47.2026.12.15.00.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:10:33 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v4 3/4] fetch: reject a negative --jobs
Date: Tue, 15 Dec 2026 13:40:00 +0530
Message-ID: <20261215081001.838503-4-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215081001.838503-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261215081001.838503-1-agab0323@gmail.com>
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

"git fetch" uses -1 as the unset sentinel for --jobs and treats any
negative value as unset, so --jobs=-5 is silently ignored in favor of
submodule.fetchJobs or fetch.parallel, even though both of them
reject a negative value. "git pull" passes --jobs on to "git fetch"
and behaves the same way.

Parse --jobs with OPT__JOBS() to reject negative values (and unit
suffixes) up front and make --no-jobs mean one job instead of
--jobs=0 (one job per CPU). Document --no-jobs in the part of the
manual that git-fetch(1) and git-pull(1) share.

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 Documentation/fetch-options.adoc | 2 ++
 builtin/fetch.c                  | 4 ++--
 t/t5514-fetch-multiple.sh        | 8 ++++++++
 t/t5526-fetch-submodules.sh      | 9 +++++++++
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index 47dea1de8e..eb93ee6912 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -278,9 +278,11 @@ endif::git-pull[]
 
 `-j <n>`::
 `--jobs=<n>`::
+`--no-jobs`::
 	Parallelize all forms of fetching up to _<n>_ jobs at a time.
 +
 A value of 0 will use some reasonable default.
+`--no-jobs` is the same as `--jobs=1`.
 +
 If the `--multiple` option was specified, the different remotes will be fetched
 in parallel. If multiple submodules are fetched, they will be fetched in
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..409a4dc2d0 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2620,8 +2620,8 @@ int cmd_fetch(int argc,
 			    N_("fetch all tags and associated objects"), TAGS_SET),
 		OPT_SET_INT('n', NULL, &tags,
 			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules fetched in parallel")),
+		OPT__JOBS('j', &max_jobs,
+			  N_("number of submodules fetched in parallel")),
 		OPT_BOOL(0, "prefetch", &prefetch,
 			 N_("modify the refspec to place all refs within refs/prefetch/")),
 		OPT_BOOL('p', "prune", &prune,
diff --git a/t/t5514-fetch-multiple.sh b/t/t5514-fetch-multiple.sh
index 5d79472c39..85c2da185c 100755
--- a/t/t5514-fetch-multiple.sh
+++ b/t/t5514-fetch-multiple.sh
@@ -227,6 +227,14 @@ test_expect_success 'git fetch --multiple --jobs=0 picks a default' '
 	 git fetch --multiple --jobs=0)
 '
 
+test_expect_success 'git fetch rejects a negative --jobs' '
+	for jobs in -1 -2
+	do
+		test_must_fail git -C test fetch --multiple --jobs=$jobs 2>err &&
+		test_grep "${SQ}--jobs${SQ} cannot be negative" err || return 1
+	done
+'
+
 create_fetch_all_expect () {
 	cat >expect <<-\EOF
 	  one/HEAD -> one/main
diff --git a/t/t5526-fetch-submodules.sh b/t/t5526-fetch-submodules.sh
index 37d7373b36..c14327d0cf 100755
--- a/t/t5526-fetch-submodules.sh
+++ b/t/t5526-fetch-submodules.sh
@@ -743,6 +743,15 @@ test_expect_success 'fetching submodules respects parallel settings' '
 	)
 '
 
+test_expect_success 'fetching submodules with --no-jobs uses one job' '
+	test_when_finished "rm -f downstream/trace.out" &&
+	(
+		cd downstream &&
+		GIT_TRACE=$(pwd)/trace.out git -c submodule.fetchJobs=4 fetch --no-jobs &&
+		test_grep "up to 1 tasks" trace.out
+	)
+'
+
 test_expect_success 'fetching submodule into a broken repository' '
 	# Prepare src and src/sub nested in it
 	git init src &&
-- 
2.56.0

