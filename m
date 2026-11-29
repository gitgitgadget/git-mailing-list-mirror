Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989779;
	b=eII55E3KoTSggtBpMSx3dMo6iFGTMfzDLdyYAaRkeriMwbeScfsUV9yCDFWwfbiwRX9L
	 /ZsTTlW6EYb5eeS8at85/d7kfKDhQ1damxhqBM+AffzHQriVYxacJNhJKUL0NEtdjNyN5
	 UcY4fj7mVjTUDXa/rPWU8l/5K40WQf329md+B/7Uvmfe0J8P5t1T2HcZw7pKorq8BaGrE
	 SDdD35x6d7RRF2qJoB/tiWEtr9HYh0uYbfLl1or6tj+wVaumH9Gfl3ik05VYPxlzA9xC1
	 VtYC5F9MXWO/QIxo2QybWJDKTORzx1McmiFIrEziQ8o1UWnixkwGA5RbWCMN0q+23qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=k3+r/ZxiXmw3GG/03bOUJIavSU/aIYd+KI6apt29B6U=;
	b=OHCmdwuXBdVdA10sSqLgevUyz7IP/JriJtNDO6bWU82PU94cm/DBRnayCVtYB5Xpl85m
	 WKoRrr8C07yOPCXuDLVa3GD/pPCDheLHPdIhzCJzUg5eUAJPW2IOhcjAd5fw7BEhcjSHJ
	 td9o8XuFfdK0HEORiKeSnVFlW0dCakDfX/x2n2AMBPx5hXHHSoqKZRSf7kkDAqkh9CRBv
	 YDmgX3Q8veGikTr4Qi+xxeUioZlV9Uj/A7QGMuI9XNGx+8elgCNXbRGk1Fi0B8IZs0FXb
	 FkhQWVCAOtjAtOEbim0dODHHSqLiWQlstiw4ecngBwxG4ch5Q7fHC3ZG5tfgpWa8g5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVkHRZ9L;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C172606A32D
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 22:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C172606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVkHRZ9L
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso79052441cf.3
        for <git@vger.kernel.org>; Sun, 29 Nov 2026 14:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989777; x=1796594577; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k3+r/ZxiXmw3GG/03bOUJIavSU/aIYd+KI6apt29B6U=;
        b=KVkHRZ9LOASvUL5LXennOZewshH0yhi3HQmMcoLUdPDnqdBUO5GrHwxYFn9Lb+o/kl
         K/puT3bTelfca79A6KAOenpEgkxPejtIFIvg9fNpYr0zQBa3KdlxWGQ89O7MFm07Uzy/
         v7jk+tnz5nysEi4QVVP0xC+g57bUKQTmOctvPtYtEOrAZlTDn0T25aFJP3nLHmgG3nEr
         EtXtVAkMjcT0M534OQ0pK+woATe0pzbABFipEIPh4XblTI0oUzwbk4+oLMJqI+EwuC2X
         IDLiea0EOPDtHS9E3ibU2jMXBnIs/MGTeGUjjtFwl6RTjrBXRCejsACSCr06A5QAF83a
         TkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989777; x=1796594577;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k3+r/ZxiXmw3GG/03bOUJIavSU/aIYd+KI6apt29B6U=;
        b=Bnehm8z7f7PuRMyrU9GUE6NX9vm8dLArP34Z6thTFaTVNLFEsTRYGR2deXMl2RQwdP
         JmATdr6T/uL7wbH+Xn45nFmZAYac/Yp5/bnRyIH4KujV4S9OVP5ej+834UIk0ltyiFJu
         zXXcVcXmPj8bD84P0o+uHZwQbaG9tthJM3+AozoptSx1Ckrh0PQ8WMbvnT4JCwsl/Bgs
         bWybirIlOZKNTJ1vpa2mfEHWslaZSB6M21DBF9uAi7HskXf77Zg8iL8nUf0+f8dz8Qke
         DxsE4bMUop8ST/Ncm/hC/JyURM59M6ARcv33OBi5WC1+D79L5yW/Y5Vbd22DlnCBxK8Y
         TgJw==
X-Gm-Message-State: APuU4Z8eKydDd0NKZGgUQV3U3iJvO3t6bfFOwaQLETwgQz2vgJjnT/q0
	hdGhtBnEM7dPn2kpe87Vgj33I8NgmYqui4lbdnhhptVPiK4dNxPzIiY419apkmaZ
X-Gm-Gg: AZFdTZd2/Py+9UNybHcQmyc4WqGaxe7lhWzNpDQMdw1VXoJFeCpopg0xcUvhvAw1+Oo
	Sdjfl3xQQ/OBb7PGdjNGDBSlhTsXe76S3VohvUWS6XZer+HaNyURCWdTD6jztLazZnZTBL0tbZI
	WWeB8a5atId405n1hE3msuQe/6xxmubjNSpYuUlQcgOkDzZTqERi58z4cDcbevXC0mWOg21+UwY
	l7PsZhJhywSyDm+FWMqmHXKog2XSLh4JCmcBKTiMKl9HQK2+OP38e8wyZ769NDZStAkquLOyl84
	ziZdiZ+7eHCtjuDk/XzAKExuyFns1JU2ae7fwSVW/m1JHMTBKa81sA4CeowzS7jmVveH335uH+A
	Jv96gzJdTPibgIghDwYNqR9nPK2MsH9WtGDpSpObjGtSp8y59iT37og2jQgCoIk1RK1EpK2Jb8Q
	sGL9bqWn+IBL3z9aaJVNtlOk1ZXWTLFgniNur2dQmLS/PfEBKKXNdWVf+kJrKCwXS9PDJLSt/ZH
	cFEPF6V0Kxen+OBWaQdkTCDoxn+3oYkyq/Lbsv6ustrXMQSD1FNI1dtDMmoutAbSS7X//NhJU2b
	RGkG/v8NyFjbwYoIdnCWbnEZPE47/L0=
X-Received: by 2002:a05:622a:13c7:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55d76a5fa45mr685871261cf.68.1795989777410;
        Sun, 29 Nov 2026 14:02:57 -0800 (PST)
Received: from [127.0.0.1] ([20.49.62.214])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8b6sm268337671cf.28.2026.11.29.14.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:02:56 -0800 (PST)
Message-Id: <2677cb1cfa506bb1f2f83b0dce952f9a887f66af.1795989773.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 29 Nov 2026 22:02:53 +0000
Subject: [PATCH 2/2] submodule add: reject "." as submodule name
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
Cc: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

Specifying "." as the submodule name for 'git submodule add' causes
the command to fail with a confusing error:
    fatal: not a git repository: '.git/modules/.'

Additionally, when `extensions.submodulePathConfig` is set to true,
a `submodule...gitdir` entry is written to the configuration.

Reject "." as a submodule name early in 'git submodule add' to avoid
these problems.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 submodule-config.c         |  4 ++--
 t/t7400-submodule-basic.sh | 12 ++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/submodule-config.c b/submodule-config.c
index 37c3be377b..2f4cff0a78 100644
--- a/submodule-config.c
+++ b/submodule-config.c
@@ -214,8 +214,8 @@ static struct submodule *cache_lookup_name(struct submodule_cache *cache,
 
 int check_submodule_name(const char *name)
 {
-	/* Disallow empty names */
-	if (!*name)
+	/* Disallow empty names and "." */
+	if (!*name || !strcmp(name, "."))
 		return -1;
 
 	/*
diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
index 2b3aff4cb1..de474d94b8 100755
--- a/t/t7400-submodule-basic.sh
+++ b/t/t7400-submodule-basic.sh
@@ -1122,6 +1122,18 @@ test_expect_success 'submodule add with an existing name fails unless forced' '
 	)
 '
 
+test_expect_success 'submodule add with invalid name fails' '
+	test_when_finished "rm -rf invalid-submodule-name" &&
+	git init invalid-submodule-name &&
+	(
+		cd invalid-submodule-name &&
+		test_must_fail git submodule add --name "." "$submodurl" dot 2>err &&
+		test_grep "not a valid submodule name" err &&
+		(git config --get-regexp "submodule\." || true) >config &&
+		test_must_be_empty config
+	)
+'
+
 test_expect_success 'set up a second submodule' '
 	git submodule add ./init2 example2 &&
 	git commit -m "submodule example2 added"
-- 
gitgitgadget
