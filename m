Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355028;
	b=ZwG54UdguUl6Cy3IZDuuNfbHiBVWqA2zvK00U8IRy3geuekC+yF46XJn8hixIbLQifQr
	 se/s9hFU6z6jgaAFgk4lfEwYqlyOwYZmLpWUREY0E/YXoYZOc4kBeoWR9L+n60DD3fBrx
	 qmaFVSirBZvXjC03CTJ1peaqlFcPhFbrvvzlufCuro/VUtPr318Jqv8RRj6cbTqWUaZDW
	 N/pbCHG3NRe8+g3+LQaVzQmNuWUuTnwndgkGORqauM3mXKYoFQiHUN6MrvjiobhrOFV1m
	 Gvwo6B5WYAmfdcpgestrDqXp2ExyTxkobjAaDCjDTGbmlHqJeamvQpjf8mJR8Daey+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=LASicKmRaxVcoD0o03T/19D5cB0MRzRLpDevIU8FZdE=;
	b=aRZhiZDgN8f9PxleCHBROKX3EyzYDJ0IpFWD+1zB+Qa2g+oteoLqw8Oe28rhzYJLenOG
	 nkBNJPIMVsjELE1zaLEsS/k64FfuK7LPIlhekjCAV9f6UyJuwdSRk+r9g23ZBcz97Cv6/
	 Zjko548d5IrAfGiyQsiRbaT1HfKIpn4l+A2gbw1qvW8pHf3Tobw/lqwkB/hpq4WwWIWHt
	 G6F8h0K6G20AWZ1nYoxUu41wG/Lye/AnyVbcCXhQ/0+etvN9LGqE0cSg6fw8Wb9xRDwou
	 roh6ir4IIqz2jmMGB3/OE1qY4wnNdfrZ/uKMbvdNN/LX5m4pT4V0KSMUuopyJYkT8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQTjFQZ7;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C245606A32D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C245606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQTjFQZ7
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4b190cdc9feso636928b6e.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355027; x=1797959827; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LASicKmRaxVcoD0o03T/19D5cB0MRzRLpDevIU8FZdE=;
        b=xQTjFQZ7s2snYC4HJafIQC7359Yz7IqdcQssZuEZIrQCJNHaDuaP0qFtgiUhRSapVf
         UEhrp5ye9RqHhT37FK3Ce/zl5seyrbzo8Vi1hLH+dRD+P1PLvHp67h5o6ElPaU0v6A8V
         L9+Tlhc5Js4/ygaVqN5F8D5+Z4k43GEbnG5okua5PzZUzs3rkwnHzO14JRGGvQEOMzM7
         FRZxOxInqAZMx9RIFMKCaShr7F+8ggmBmGsyMBW4OdpntpYIXlcyVa1gfoh5krzCAGAr
         ACGuBj8062QdJt6k0jE/f4nqNcAJnI4aZKvASQKNpBYTRWUdw6vddGyZlKvpYMsBd792
         Vyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355027; x=1797959827;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LASicKmRaxVcoD0o03T/19D5cB0MRzRLpDevIU8FZdE=;
        b=ikIthAwMnbNvurViv4kRU0K5WFr6fedDvgodY44oE5hEA0TmyRc4yT8Cgu2Ak0lEMa
         rc/o32LSi3HN8Wyt/pwXra+rHTG6XyRJ3TEMCHwJIjwxKNG+zZsufsIutwJ9ZqnXaQiW
         25tFaXyhTtWk3S4vPZh/TfwmgnAFYxXHTR7HF2Q/jqE0zo7k5OsptehLgWzX+n66cqIe
         /FtMNuh8u2WUdWQjHRGSzMBQ5LyOXU1ql2evg1yErBIRIZgNImNXhO4oCvnNWeiQemR8
         IKvdG1CMwuzfszs4i6G2ZAqirqZr2vVEWsIjz+aTXiHKiAkJJWEd1PYJnq8ihotolKNT
         owvA==
X-Gm-Message-State: APuU4Z8wuwS9lHDxubAwauQYiaF74UZqAehO0o3XMEUnBbFTaiJ963GG
	cW4kYJDo1BqjnGnjYrNNSIt9o2Ekt9J427O/Pvc8RbMgbaL4tSqE8//IznIYMhQS
X-Gm-Gg: AZFdTZfQqUoY68Bqij39fV/g1DyQ14L+vqkXFJ2W3mtx+Iz0XhquXa0jRv45mhar7Uj
	+Yx+p4+3cQ5ccaOAhEgdMbieQHsAjZLIGy2SUlqoNTx9vdtt2sPYM+Q2qDp4jQnlJM/ompFWDkv
	OcPzq+t02cNRIkphnrl/NuuFdTwCWwpuUqnrjWmeSYbno2MAi65MpqBWmu7U/1mqVhFOErYAMeg
	QT17vMIZsr7QcOD0Tg6mSIvqMcp6eEpG3hsnJGb2S7MbS4rRNJ3dFVLXijkI1d9soqjK4VAFKGj
	YT6+MC/H3qRdXws77rtk0xRs82IDskXQTJ/3OAcgwGIdY4fdAze1M+ZTU0hOE/6zpraSjwdxsum
	0CQnf0mlgTmfeOotlrL5Md7fHSBQH0Nhtck9uIPZ38q16CTAE8evSgKVI3N9xYVvOINaNNxW5fc
	3h3ZulPdC7p+Le3/qi04AJZBni3zyF06zVUf+gvXFscuiaX2Xngz0R1A/R7hWF17nIy2x+ylGqH
	6No8dy3cuJyM7WtWD7glYXjdAmEtkNPsBtMbbfkZHpwMpAigNwjsF9+wvdSK/IT6mfYIjv5NSky
	RQkYrDTGdEi5sQH/suoNqYfuQHZFEIL6QOtHschpd9dPC7Vpsho=
X-Received: by 2002:a05:6808:c210:b0:53b:87e5:8c9b with SMTP id 5614622812f47-581f1fc9c7fmr209869b6e.61.1797355027104;
        Tue, 15 Dec 2026 09:17:07 -0800 (PST)
Received: from [127.0.0.1] ([20.83.39.98])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a1193csm1747595b6e.2.2026.12.15.09.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:17:05 -0800 (PST)
Message-Id: <3b556f059b7b137b4663c0a31101afaeee605e00.1797355022.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 17:16:59 +0000
Subject: [PATCH v2 1/4] t7610: use update-index instead of rm --cached for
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
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

The submodule conflict tests in t7610-mergetool.sh use 'git rm --cached
submod' only to drop the gitlink of the 'submod' submodule from the
index, while keeping the 'submodule.submod' entry in .gitmodules
intact: the tests rely on that entry afterwards, when they run
'git submodule update -N' after resolving the conflicts.

An upcoming change will make 'git rm --cached <submodule>' remove the
submodule's section from the .gitmodules blob staged in the index while
leaving the working tree file untouched.  In these tests that would
stage a .gitmodules that differs from the working tree copy, and the
subsequent 'git checkout' steps would then fail with "Your local
changes to the following files would be overwritten by checkout:
.gitmodules" instead of exercising the submodule conflict resolution
that the tests are about.

Switch these calls to 'git update-index --force-remove submod', which
drops the gitlink from the index without touching .gitmodules at all.
This expresses the intent of the tests directly and keeps them
independent of what 'git rm --cached' does to .gitmodules.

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

