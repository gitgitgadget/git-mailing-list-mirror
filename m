Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243935;
	b=Klw/ipJJqQjRcP3dBDtehl4vaJc+4bM2+w5ZXUXGbFO0pmCjxeF0x71Yx3Fr3T0xT+aS
	 M4X2omqSm+ewCi9JO9SJZnGGWm+LKkOZ91AmdzWZWX5wwAcljUXZvHhS+X8FxwQWzM5Gk
	 vP1JnyxIbym1XX1j2+rIxnbV2y7SYbk4jBmT8/sO+BL7M1QIgVtO4t2abZwNB+AeOvbe4
	 1QfEZ0EI6C6/jtE142JB1TWyF8pE9BQyQiEWHZi4tUzy7vyLVU/2kXTnpxkuRKsm8k5k5
	 B1riVgefMx60DjpqnJFWDIPf1QVO3alFRZPZaRsIIOCmdQeSmHgSKE4uCJfIyW90gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=P4e9882igDSCx827RD9MbzmNRqZq1KL1In8XiysrN2k=;
	b=3zeUZui+ttaYcwDsNozOk9nvBZRlXraqczCJ9BcSPESfavcDASpU6bJYwl5tTylrgsoO
	 pEuJCYqNq3mC6DQHknFXnZaMU4Pm1kPAC5RPUitKUJREd0/2iSIK/TZ242pqM0wvw6/3N
	 alvxuKf607/uC2/6Tzo9LbY+WXO1fc3Hok00icVFNHqShXDyLWL6tVZtYg/WqFhrOYJlY
	 twfbMz6z1iySmSW2Dlr5q9ofUrAY+3ERoMB3ExrZBspISGeYIgmq53QxpzU8/fKPNdBAN
	 LlMAIR0o8QOoqKu8HIrxnqJsoYLaL7OLf2QG8tjPPvyxdgIuzp497cZnQv4QsbocWvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7EvgJtk;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1AC606A330
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1AC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7EvgJtk
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f47b6d9f93so21760135ad.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243935; x=1797848735; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P4e9882igDSCx827RD9MbzmNRqZq1KL1In8XiysrN2k=;
        b=v7EvgJtkraDdsYvv0odohMbOhv/kq7UwFSuKHWCPAnpXxjpcMCcg5zUk6r/ezMfba9
         cm//qdigYU+U88PTfQwEPJdXRECvVvM+00pNy4MCm+cGELx2Zallse874igHMwH2f4T8
         L35UcPyDCl57FcQbLA6dxY99eOU4VALWcmYwkfJuwWvi08tspDkCm5JvrMaxgmPEYpRP
         8L+xv05I/sg0dBk3mn9Hu+GISq+o5GExp3EnQoJo/lJxgvh1mYhrJvbf95AM1jkNyUIX
         THVIdpc/tEPBzN2/GwCK9nPH9iIWOjnzT2eg+NlzcTC78Fm/ibOHMMmpdJtCR9ZqjFip
         6v+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243935; x=1797848735;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4e9882igDSCx827RD9MbzmNRqZq1KL1In8XiysrN2k=;
        b=yIaifNblZ/09MV/EUjOtwVPqdR12on+VMO+6sj3dgNrPKNRcSL4i7gQeVKMTxSeZEu
         zWxdUqTUHxZRJ0cQSziLDKDjs/+iAyMEgu9JuYE6wBOf1GmL0H5dbZSe/soqqFG6999s
         J9oGsDKl8WAMzQSO3epfw3WvOAdTBOcwPEdeSZGuZvrYjDscuI0jgouuKCs9fiSS2hZX
         G4fuKETTXrMP2nE1j4Pa/Foy8Dy2i52Oj6gaeY8m4DGSdE+kTp1EaKEs227W4LexRq4G
         dukTemvSKU0pxmtW5cdHRGBlzM4HOW4lqgifeGfeob3yrdWYkKYDfEqzrMb+JvrIdh60
         ZXiA==
X-Gm-Message-State: AB4q+uGkgllqjB1znbQFjhhZ9Um5zW9WQZLQEURCCGcqrz5+R2Bq4Cc5
	lxoFyC+Nmi0SQ81HVKKHSSmo5HiJckAR+DUsedYuyUJxQHlqsPfrSeYRooQwIOZ9
X-Gm-Gg: AZFdTZc15TIz0YlUZXPl0cZcLGlPEuskKEnhIiKwmItOrMWVjzwhPesokxqd7egoFaU
	WKTigqzM74s2xbE09na5Se40/cZvbSTA2DUKOwSuc70hkZoXoLuf8FUG1ZTzAKfUYV1R56t8kuS
	AfT0+ge3uzBlV3oW/UNWMYb+pJc6p+yB+V73evzociA+pMsn6fESD6eFTyoo7aKWuttZOXMdOsc
	ZVdRW7FY7uerVuwNtAOe/pM91GdtcjbUoqgTkKJ86EgBmp7V1pviTiuW+yIpoiG4MBJhPGllnmN
	LRb40dKKlF9D51+QEwTHS3MUwueByWIuXN+6ce1EsC6gp8pjjxAh5d7l4lqG63//DHsHbyApDAP
	bIwo6vQmBM+O0WGA2xSvJYoqdI6Q0gbx7IhMYBrGI2d6nRnhPhTe2Lmiuh8rou6OU0npl6vE5Z8
	puoCYSW8Slugyy5Rt9MCMDFEl31RAX5vmJTQyHvrBl3f5rMhyySRuI0BK9hZYQP6//PlOazGSfq
	q+eES5z7RBIAXD08ZzkvfUkNdanypEBxyCZZi+8+kFp+zMDZbNdFIB35ltX0TCUZmtSASwxDJrZ
	6nC9qM6hXq/dowehjz3EgsO8MYHO2W0k
X-Received: by 2002:a17:90a:c884:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b8e9ff3ec2mr3838107a91.30.1797243934688;
        Mon, 14 Dec 2026 02:25:34 -0800 (PST)
Received: from [127.0.0.1] ([52.190.141.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm17063379a91.17.2026.12.14.02.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:34 -0800 (PST)
Message-Id: <2a3f839fd1db44637092c2979a4621308a5948d7.1797243932.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:25:29 +0000
Subject: [PATCH 1/4] t7610: use update-index instead of rm --cached for
 submodules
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

The submodule conflict tests in t7610-mergetool.sh use
'git rm --cached submod' solely to drop the gitlink from the index
while keeping the submodule entry in .gitmodules intact for later
'git submodule update' calls.

Switch these setups to 'git update-index --force-remove submod' so they
express that intent directly and do not depend on 'git rm --cached'
leaving .gitmodules untouched.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 t/t7610-mergetool.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/t/t7610-mergetool.sh b/t/t7610-mergetool.sh
index 0128b14452..0d01ddb26a 100755
--- a/t/t7610-mergetool.sh
+++ b/t/t7610-mergetool.sh
@@ -434,7 +434,7 @@ test_expect_success 'deleted vs modified submodule' '
 	git checkout -b test$test_count branch1 &&
 	git submodule update -N &&
 	mv submod submod-movedaside &&
-	git rm --cached submod &&
+	git update-index --force-remove submod &&
 	git commit -m "Submodule deleted from branch" &&
 	git checkout -b test$test_count.a test$test_count &&
 	test_must_fail git merge main &&
@@ -507,7 +507,7 @@ test_expect_success 'file vs modified submodule' '
 	git checkout -b test$test_count branch1 &&
 	git submodule update -N &&
 	mv submod submod-movedaside &&
-	git rm --cached submod &&
+	git update-index --force-remove submod &&
 	echo not a submodule >submod &&
 	git add submod &&
 	git commit -m "Submodule path becomes file" &&
@@ -555,7 +555,7 @@ test_expect_success 'file vs modified submodule' '
 	yes "" | git mergetool both &&
 	yes "d" | git mergetool file11 file12 &&
 	mv submod submod.orig &&
-	git rm --cached submod &&
+	git update-index --force-remove submod &&
 	yes "c" | git mergetool submod~test19 &&
 	git mv submod~test19 submod &&
 	test -d submod.orig &&
@@ -656,7 +656,7 @@ test_expect_success 'directory vs modified submodule' '
 	test_when_finished "git reset --hard" &&
 	git checkout -b test$test_count branch1 &&
 	mv submod submod-movedaside &&
-	git rm --cached submod &&
+	git update-index --force-remove submod &&
 	mkdir submod &&
 	echo not a submodule >submod/file16 &&
 	git add submod/file16 &&
-- 
gitgitgadget

