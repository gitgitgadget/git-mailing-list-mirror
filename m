Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939513;
	b=A/9FA7avkOUIcz7YsjyUalHZEjb7IbFXqnZ0yHNri9R5XG2TRUcGC0Q84IplBhIKtEg1
	 GGQqWfijyclnodp7X+D/oNs9CQ4uqVOdBsbJCLO3gEQVi8IjdujJiN0MKfLknsQj0Dgs1
	 6bRL0hM3jdTiO9P+C5R69gxILdXzcAAO0xM1esltrSvrlP04L8Vr2zgeokFnrB8juwe4T
	 rfy3FQujfcEU0yJLpe2RR0CaS3GEYx9Pj6Qyq7A8YpaUMFGsoZ9H6H9FOQhnjaG/G+hQU
	 4wGdiipHOxpl4jftF7Ynd/WWcyNK+jsSiOqj3gzi6B8gXjTZKa+0euKZVzAY+VXGDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=4G0ctAxRE4lnWBddNxt96O90Wr5sdSr9eeu5yLlh77k=;
	b=uAYHgjd+GN3F8pLgrwN/svMiFF1MjP0VtOwopXKgMIJscwbw8USPZG6vi1UY2oKJa0+/
	 HJJ9MpOAh1is2gX0oSSUhE3qMDRcf5Wg2aDt/5AdeNhR+FH73Pdb1h6PuTms4LmUDNRh/
	 Lqno84tcKPAlG9+JC+NQFCLy0wvZv2y2sryR9sQwP4uokf4kw3plKzYBTm6FT4TFWc4q4
	 joiHTkjy4GG8G1tivHwoncX0TFeGJAajVZDfPfu8JdlbnypyTv715aFG1550Ua7qaDjoZ
	 laNtKhHKS3V158ELNcxAnulC3LdnbaPDhb8Es7XhaEtDuQhpMqMmUsdcyPf+zZUGIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9gLI2td;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1E6606A33F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 21:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1E6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9gLI2td
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f07a960666so1749765ad.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939513; x=1797544313; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4G0ctAxRE4lnWBddNxt96O90Wr5sdSr9eeu5yLlh77k=;
        b=V9gLI2tdC2x1puR/gjK2qjyKfM65Op8huNWVe6UKJ4ai61HE+mHe9sIi+gXIr3WUxu
         D4CmKXHxsxFwYRYMVOCJ4J3kAWDlusFiR9gNeXafvOo5SW4FzeMyf96gk27D80m8MwMz
         IT8ajL7qQ/WHnpp7LVHMtjnuN1eIRHXqWCanGRQGBlLB6VuK6HVSvJVEn2y7ZfmDphqM
         KYahYXK4aDqCGRnREHQU2QNGpS+Le+BncNSCATtsS8VuKVLBEHGHg3usAjlxCuQVLaTw
         Dcs9xtqkB3lumegbuNmg+dxF9t9SjEQXs+9sK9lHQw4KYqO86U+MmYYPX/c6nGyvuD2t
         3beA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939513; x=1797544313;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4G0ctAxRE4lnWBddNxt96O90Wr5sdSr9eeu5yLlh77k=;
        b=TsoiZcn3x86tzJhMF5wJFkvUlJZw99WUYTEDo+vSrmv+dXSeGN6jDBYr0AzZtTUsHN
         aVponykGSi9x9lgcKhvG4gTqDPZNdp6hDUAPbspw9Ho5LF55powZZ43h+ZSn4MgJMhad
         HWmTiPaqNc3Ae/ENzU28+Fr8mQ+rwTHiLy9YqoVp5HdgLif5sYL6u4CBWOCAygRJBzeQ
         KG3VvckijaFFF8kvH0mJYL/9gQ6IsEhrKTDkQfH5yLiEIQ4s4NTtc3fabhNLXL8MsIYR
         oIEqctajcG57YBXbpIQZ0FdesNxMn5pybiV63r0VU034pH6XbP5t+XWtNQa0m6Yu0s9Y
         sUWA==
X-Gm-Message-State: AB4q+uGy52vitOHaeLDmRkSl3h83sNJt+Xc3dW56y3JXsO0XRVexP9Bb
	53yhlY3hNoCs1QbNkjFE9lfU6swnDMnPlOMFTX4rVyweyhqbQaDtN9znHNoCyA==
X-Gm-Gg: AZFdTZfW/OlfNNU6PZ8KAtbbwzRXkaSoMHw28GuqBOdf/IQR80NT00kTiErRb/kmL/J
	1AKDseLBMAe6SbUx6Bv25FXn9fQkPJOKXnc8dBraY/rt0jcS5TKeMB0hJfMuXteZZnwFBGcaZVG
	Kq4EhriS7e2wx7U8D09+s9/qXxEbvlXKg6ZALddq/gRINr1eoQNccSwmUvWGxz3EZ4MpLRxYIKF
	aWWDSPi0rWjHLkAVQ3EcjUG0S7FcHn37hDoEvGoXsZ7VuLxi/m9Zyf2dwKNjlKfgT9N/mCzrbOE
	HwZ/onJAQp1NDTlPDhwAmYuf6PmYik27FBNdtj5xJ6PZDsf4JVGZKXYNF3kaJ+uWpY2P2u32bvU
	rVned+NIKMe9UNXvGpt9Ugm/d3qjJ5MenWZD+oECavO6tDEfpdq4/DLlVZRkhfdh11HdfYrwLA0
	1ZIjZeH4sOxgZVprxOUK5RKqaQj9PYQsEUdKlXV0GrhCq6A54FZbmpTIuDQ2eM94xcXzDITENAC
	LQ5gNQzuVjIUDDzoe4dS60cvlIgHkJxT62usUa/UoayPqdFtwwUhLFZFADUdQG445oG3fMW/xS2
	L+uBBJ5F4gQvnWPKnM0P3TRSsn08f5dC
X-Received: by 2002:a17:902:ef45:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f47b58acf7mr6464805ad.5.1796939512581;
        Thu, 10 Dec 2026 13:51:52 -0800 (PST)
Received: from [127.0.0.1] ([68.220.58.224])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b04cdsm1729195ad.68.2026.12.10.13.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:51:51 -0800 (PST)
Message-Id: <pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
In-Reply-To: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 21:51:49 +0000
Subject: [PATCH v2 0/2] submodule: fix handling of unusual submodule names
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
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

This series fixes issues with unusual submodule names.

The first patch fixes 'git submodule deinit' failing to remove the
configuration section for submodules whose names contain regexp
metacharacters.

The second patch rejects "." as a submodule name in 'git submodule add'.
This avoids a confusing error and prevents an invalid submodule...gitdir
entry from being written to the configuration when
extensions.submodulePathConfig is enabled.

 * [1/2] submodule deinit: handle regexp metacharacters in names
 * [2/2] submodule add: reject "." as submodule name


Changes in v2
=============

 * [1/2] anchor the regexp
 * [1/2] check for a NULL subsection after parse_config_key()
 * [1/2] check the exit code of 'git config' in the test
 * [2/2] check the exit code of 'git config' in the test

Yoichi NAKAYAMA (2):
  submodule deinit: handle regexp metacharacters in names
  submodule add: reject "." as submodule name

 builtin/submodule--helper.c | 27 ++++++++++++++++++++++++---
 submodule-config.c          |  4 ++--
 t/t7400-submodule-basic.sh  | 28 ++++++++++++++++++++++++++++
 3 files changed, 54 insertions(+), 5 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2340%2Fyoichi%2Fhandle-unusual-submodule-name-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2340/yoichi/handle-unusual-submodule-name-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2340

Range-diff vs v1:

 1:  005c3d4428 ! 1:  b684bb3518 submodule deinit: handle regexp metacharacters in names
     @@ builtin/submodule--helper.c: static void deinit_submodule(const char *path, cons
      -	strvec_pushl(&cp_config.args, "config", "--get-regexp", NULL);
      -	strvec_pushf(&cp_config.args, "submodule.%s\\.", sub->name);
      +	strvec_pushl(&cp_config.args, "config", "get", "--all", "--show-names",
     -+		     "--name-only", "-z", "--regexp", "submodule\\.", NULL);
     ++		     "--name-only", "-z", "--regexp", "^submodule\\.", NULL);
       
       	/* remove the .git/config entries (unless the user already did it) */
      -	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
     @@ builtin/submodule--helper.c: static void deinit_submodule(const char *path, cons
      +
      +		if (!parse_config_key((*ptr)->buf, "submodule",
      +				      &subsection, &subsection_len, &key) &&
     ++		    subsection &&
      +		    subsection_len == strlen(sub->name) &&
      +		    !strncmp(subsection, sub->name, subsection_len)) {
      +			found = true;
     @@ t/t7400-submodule-basic.sh: test_expect_success 'submodule deinit absorbs .git d
      +		git submodule add --name "$" "$submodurl" dollar &&
      +		git commit -m "add submodules" &&
      +		git submodule deinit --all &&
     -+		(git config --get-regexp "submodule\." || true) >config &&
     ++		test_expect_code 1 git config --get-regexp "^submodule\." >config &&
      +		test_must_be_empty config
      +	)
      +'
 2:  2677cb1cfa ! 2:  57be79b113 submodule add: reject "." as submodule name
     @@ t/t7400-submodule-basic.sh: test_expect_success 'submodule add with an existing
      +		cd invalid-submodule-name &&
      +		test_must_fail git submodule add --name "." "$submodurl" dot 2>err &&
      +		test_grep "not a valid submodule name" err &&
     -+		(git config --get-regexp "submodule\." || true) >config &&
     ++		test_expect_code 1 git config --get-regexp "^submodule\." >config &&
      +		test_must_be_empty config
      +	)
      +'

-- 
gitgitgadget
