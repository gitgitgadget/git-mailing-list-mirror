Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798427448;
	b=L8KsWwoDM1fSTjnBX4vJPv/vZKPUXcJCkibWMhWa/qUgxxuVo4qUGP91x7yQXQKAjvEx
	 oD1bGMmpxzAFlZhGfxc80o5zU3lLN0eVLpYIzDJ9tTaigvoPlAuuNCjqJX8gAj0mHo0tr
	 IkyL+qZiukgR7RD8ZC2XGIgSiFYrCnSVxfm42j1tgqZgmb+6TOIddVGnfuVl3gYjdP9V+
	 HSe0TXXIjcLVaiDnsiqmprA0yWCjR8OG/1Mq3yv+iHlwzvB7HsJC1DMaIXikrTucMNOHw
	 P04u4ON0bFNksb8mgRJreCix1jhDRfL0giVDAnZppaLpn09e+qenbQp9lb4SSQXrc0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=zw+TvvGrivQ6BixjZA8Xleitq91x666f8xMyuCeLvvg=;
	b=AbZrzGYrO8MC7KcNXeeWWhCubhYGGhgX+UySYpd57q9KRzaKtNtrVDCzCdDeN7pSZ7Kd
	 xDbkqZ0l94as8VLcsVse6w2yH7GORt1SopbA53lZlcJPOA8f233V0Od5/BWODPS0/iigc
	 fvK5k0IlcCvXQBkWVmpOskacsPO/QUS9YeNtn2bG9GYHMBE0AplX8rz2sONnpLHcQCQzU
	 J5/8NxgLR9v6JW99INsmbTnaatHWQBFvFPVCViaLQINUcZJqzfmmUB6GncHyVHH8x2cY3
	 hwIY3ZkoIMfe61mh9ulzGlhaXR0E2Ev8MsLjUuu9L+38gP22PlJOAeeqBnpts73GJWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjzGNF3f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EBA606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 03:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjzGNF3f
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6820c83584cso4046971d50.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 19:10:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798427447; cv=none;
        d=google.com; s=arc-20260327;
        b=ML6OFrjnaDFpzxQhvH5C3dr7EPGtv8kZlxGcMhOzkzFX5FGRjx9bZQvzfIKwGlRx9v
         WpN99rnYf/SfxqqAEyZ/oGuSyKoczHCp04jgDT20EFeVBLonhvGHU3BlLKZEXPw3hps2
         8a3HfYExfeF8n4qokX9hSBOWHNUz4gNWC9ReiikbuI/QLTRj3KRM2akh9NHU1M6nu92b
         oBZIpM5pJYAHWXqs4joIthavG/sMnnCx5vsMnMlbaA+jgkyTJ6lXlZ1Lt63jmvE8L2T0
         dLyhCpJZ2enmlprgCHILhw4N+jdtErsYTzqikBc7rhKAqmb+QssDGNSsymDaL4MdakrX
         BZTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zw+TvvGrivQ6BixjZA8Xleitq91x666f8xMyuCeLvvg=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=K+HFDHn8k5F4IYdw3KuXJ228NsMUefUwM4PBTi+WFlDkw7t7ljcUaNvS9AX/yHVfeb
         ppK7IeIg3eL12f2gNpJQgBAJJvPcttymt3Zxu7WFZnu1ogf2gx1JcAsXmE5fyKR3AwAY
         NRrwZAxI2Ie5XWRfqP8l8fayo28LvFDpCdfhnNsNKK0d/6sPC3ONL6yleHayDFR0fMWH
         REk5NNfixaDGZWAlSDkZiE0T5T2o+jsixatFYGSZlFuMdjSxoOVvBQPXrT/1mrhkz1C0
         Kb2AjqVvuH0UTKzhQvC85CpSKMQ1S58O6b75H16UHQZ3Hmf2vSkfxU2bh6ZGhv0Je7g/
         ODaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427447; x=1799032247; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zw+TvvGrivQ6BixjZA8Xleitq91x666f8xMyuCeLvvg=;
        b=CjzGNF3fragJNoN2BL/LEgVL/rI6VDZtFJaQO9DEZoSCD4cmuE8n/E7oSC9xdxcenL
         DTS46VUi0NJeQVA8A8EJmILnXz8mV4fpnNCy/ToQ/qrDEBRrQBFiwZ27KnJSYXiPsKtp
         5gTj3CKc6PRTCs+t7/k9U9nLsVs2HDbY2v1W5rAmoqlQRxxw4LlUTOXouVzUlOFlOeGa
         CYTcDItvMxwfTeEcXzJixdNC+8Ra9GHn7jmhB9YboXA1OJO1ZPw/boyUSSlD5HAsGlJo
         RxcS+X58O4NevIMxA4xS/mEdOVr3ri3eYmjV7tio5rrRgsPvaXjBfZGhm2quogs85iqt
         3u0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427447; x=1799032247;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zw+TvvGrivQ6BixjZA8Xleitq91x666f8xMyuCeLvvg=;
        b=Ai2AIY4m+Jj/zyysHULQhA0rBpMI4pzgRlkHwMStcajErA6nc96AfLBhA21ri32YN4
         vGZOnq+NlVgjNRVoE4GIq+XDX663Yf3Qasq6EpwuG4n1NengmZfOT4lNmp+haw8YMeYc
         qY4cPdSqfS05zZhy2oRCR2CYKtLnT75fKLbBOXYSh+Os4lMSUvRCzJDjP1VKHkktkyae
         wDVMPDIxbHlk0ZGs4VFgk3AVuw555/z+FcB4JhPPAwSCWy6eY/r5IYrJx+GvYZZj5QXV
         CV+sZ1Jlx6bdTUao/24F29lFHAQo0VIRH9SKx6XsZLW6SNj5Eu5tI5kIjkd+qodlmFT+
         nCoQ==
X-Gm-Message-State: AB4q+uFSYHSX3bQDPZ5iNejRAtY+9kfKm/S21qqSOkoazlnyUwAKJDKU
	D0CFJAjaaPQ0U/okbGvH60p5dmhAppY49ump/45cmZVNjJUOSoyv5mbc2TLVUpehH6LfT8+wo98
	2apOVw+Pn4ClwCynqHA7MECn8IEAVB2D1x5EnUJY+rQ==
X-Gm-Gg: AZFdTZeQwga/Zu1Pf2AMQGACXaD5bfsQIX3ExeYCmDVm5x6PCL86QbeTsr8jPKXgeXQ
	AqusAJCLZjt9e1KEoTBKoPy/Ha6JopoS5zD4K4REvQDzvksF1RKnIgdwz2DCPi74NfahqjdbZ4e
	WnnkbIJl5f3cHVZP97HKYezdOya1JTe3UCaG6IK9DUyPoIhKZOFfUF1QyiFKXyAPaddvmtktH1q
	wyUFoq44EF2P3NRbE+bQE0gXW3SlzVPTkbEv1t4kuoQ9dGAv65GSS4HHxXpE3/IJygzLzCZ/8Ko
	o+evA4ug/vDqGLmb7DbHeQ/gIy/NAfQdZO5WEYA4TsRu3fVB6sKccWCvWftwwPCyHmfx7eMOEF6
	DVYEssGgnk/Uh43UoGVvRlIcSdeeSvIMNFhGbdmk1me7HFFXzSN3vhpI7H+kNb11y38hckiDYXC
	k2e7dp
X-Received: by 2002:a05:690e:1349:b0:67d:c7c7:f906 with SMTP id
 956f58d0204a3-6820ebc1d49mr4912000d50.158.1798427447083; Sun, 27 Dec 2026
 19:10:47 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zhenao Chen <huocaijiasuo@gmail.com>
Date: Mon, 28 Dec 2026 11:10:36 +0800
X-Gm-Features: Aa3M54r8dBR7SaYfpTMo9AG5G0oAhXSfQ_R3osXX7MdB9dXogRMUVXjyLtr0UzI
Message-ID: <CABY3jGZUntFO=8bPZKifgy=n3Bd-HQPCKqLR5ktLiguoRcbuSw@mail.gmail.com>
Subject: [PATCH] bugreport, diagnose: fix crash with --no-suffix
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

`git bugreport --diagnose --no-suffix` segfaults, and so does
`git diagnose --no-suffix`.

--no-suffix makes parse-options set option_suffix to NULL. The
bugreport report path already checks for that since b3b57c69da
(bugreport.c: fix a crash in `git bugreport` with `--no-suffix`
option, 2024-03-14), but the diagnostics zip path in bugreport
and the archive path in diagnose still pass option_suffix
straight to strbuf_addftime(), which dereferences it.

Guard the suffix in both places, the same way the report path
does, so the archive is named git-diagnostics.zip when no
suffix is requested. Also document --no-suffix for git
diagnose, whose usage and documentation did not mention it.

Add regression tests to t0091 and t0092.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
 Documentation/git-diagnose.adoc | 6 +++++-
 builtin/bugreport.c             | 8 ++++++--
 builtin/diagnose.c              | 11 ++++++++---
 t/t0091-bugreport.sh            | 7 +++++++
 t/t0092-diagnose.sh             | 6 ++++++
 5 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/Documentation/git-diagnose.adoc b/Documentation/git-diagnose.adoc
index 0711959e6f..d770d37709 100644
--- a/Documentation/git-diagnose.adoc
+++ b/Documentation/git-diagnose.adoc
@@ -8,7 +8,8 @@ git-diagnose - Generate a zip archive of diagnostic information
 SYNOPSIS
 --------
 [verse]
-'git diagnose' [(-o | --output-directory) <path>] [(-s | --suffix) <format>]
+'git diagnose' [(-o | --output-directory) <path>]
+       [(-s | --suffix) <format> | --no-suffix]
        [--mode=<mode>]

 DESCRIPTION
@@ -44,10 +45,13 @@ OPTIONS
@@ -154,8 +154,12 @@ int cmd_bugreport(int argc,
  if (diagnose != DIAGNOSE_NONE) {
  struct strbuf zip_path = STRBUF_INIT;
  strbuf_add(&zip_path, report_path.buf, output_path_len);
- strbuf_addstr(&zip_path, "git-diagnostics-");
- strbuf_addftime(&zip_path, option_suffix, localtime_r(&now, &tm), 0, 0);
+ strbuf_addstr(&zip_path, "git-diagnostics");
+ if (option_suffix) {
+ strbuf_addch(&zip_path, '-');
+ strbuf_addftime(&zip_path, option_suffix,
+ localtime_r(&now, &tm), 0, 0);
+ }
  strbuf_addstr(&zip_path, ".zip");

  if (create_diagnostics_archive(the_repository, &zip_path, diagnose))
diff --git a/builtin/diagnose.c b/builtin/diagnose.c
index ec86d66389..1490be7389 100644
--- a/builtin/diagnose.c
+++ b/builtin/diagnose.c
@@ -8,7 +8,8 @@
 static const char * const diagnose_usage[] = {
- N_("git diagnose [(-o | --output-directory) <path>] [(-s | --suffix)
<format>]\n"
+ N_("git diagnose [(-o | --output-directory) <path>]\n"
+   "             [(-s | --suffix) <format> | --no-suffix]\n"
    "             [--mode=<mode>]"),
  NULL
 };
@@ -46,8 +46,12 @@ int cmd_diagnose(int argc,
  strbuf_addstr(&zip_path, prefixed_filename);
  strbuf_complete(&zip_path, '/');

- strbuf_addstr(&zip_path, "git-diagnostics-");
- strbuf_addftime(&zip_path, option_suffix, localtime_r(&now, &tm), 0, 0);
+ strbuf_addstr(&zip_path, "git-diagnostics");
+ if (option_suffix) {
+ strbuf_addch(&zip_path, '-');
+ strbuf_addftime(&zip_path, option_suffix,
+ localtime_r(&now, &tm), 0, 0);
+ }
  strbuf_addstr(&zip_path, ".zip");

@@ -68,4 +68,10 @@ test_expect_success UNZIP '--mode=all includes .git
dir contents' '
  test_file_not_empty out
 '

+test_expect_success '--no-suffix creates diagnostics zip archive' '
+ test_when_finished rm -rf report &&
+ git bugreport --diagnose --no-suffix -o report >out &&
+ test_path_is_file report/git-bugreport.txt &&
+ test_path_is_file report/git-diagnostics.zip
+'
+
 test_expect_success UNZIP '--diagnose=stats excludes .git dir contents' '
  test_when_finished rm -rf report &&
diff --git a/t/t0092-diagnose.sh b/t/t0092-diagnose.sh
index 0bc2b1ed5c..fc4451e297 100755
--- a/t/t0092-diagnose.sh
+++ b/t/t0092-diagnose'
