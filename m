Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030977;
	b=e5p21eMKJ3WZDSXSUggdcS3ES/PajjjbzpUBGJcJYsVQ79CUAY1Qhp6nu12ztZAfU7ij
	 z/NcrOmUHEYjp+iIEmf3eKxUs0k8MFSlPmb2Pqt0TBI3aEyLHLwt5GMcShzS4m4OZoHjq
	 nj2fMJ5UQ2BtXYaYyWTDeXzsLt5cMVuHsByd/VtFiOJVFHi0iwEc++KeJuAmBRKwrZfhc
	 Om3Qmc0MxF3up3bnYMRG56SGFGbkY9Iy76dU4OHdfnYxRACrTzBQdx+MTOsGWNikAfrqD
	 hvd+SOZ3aGh2COWayhtXoT4WslCKSpcKOazUO9B+Pckv20DIohTU32Jk6kc/WrTya4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=IqOl0M5tX714OtaYb0NY0tWIW/SefRlG/CtPrQfyhpE=;
	b=SdbnYppNVSdh55IKpx4cGYfyCzJ3okPUPjJgg/vOgAfk1JFcLrurojp/AfnT+R5EBf/G
	 0CfyUwR+UJSDBG2wHPpLUQgSG8GNUsxkv+r8o1PNRnsx9J7z15AB79oZf26baDviOFWH6
	 gc0Tt8n78YW6lmg89WajEtiahZ2S/37K28a2WEWhhgJcq2QSOYLua5ReJUXB6XPuyHeBN
	 jyQXMV52Ip0g/PZ0XjxUhA64CNNe6HhCXpA0Zz+g+Z/JQdZRKyKDDuNo0TqSaaq+f2QuY
	 1m7Rk9jCaIQAZ7z2y2/pwRyAzCBAFvWcx4vhefEZs8in+r1/sGl4bHZq0c06OTgePmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dinwoodie.org;
	spf=pass smtp.mailfrom=dinwoodie.org;
	dkim=pass header.d=dinwoodie.org header.i=@dinwoodie.org header.a=rsa-sha256 header.s=google header.b=FyApgnNv;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4225A606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4225A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dinwoodie.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dinwoodie.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dinwoodie.org header.i=@dinwoodie.org header.a=rsa-sha256 header.s=google header.b=FyApgnNv
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1211206f8f.0
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 05:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dinwoodie.org; s=google; t=1798030974; x=1798635774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IqOl0M5tX714OtaYb0NY0tWIW/SefRlG/CtPrQfyhpE=;
        b=FyApgnNvuKikjbAIIrjfuso8IURjIGI3fDBcDnINAQ3kfeb8IocgitNjY54P3i8A3n
         pUU8QhRjGvg0j5fyUnJvzm8B0R7I94/FdBf6urKAoF4Oz5om+JJXFWWS1TylcpoaVre7
         14WKtv3qtV/wLzc4kxIPjy7+HIbGo7XtNrhjqVLuoiI/AOYXthFS1LwNvZv+sMfzWB95
         oZCgoypcziLn+hkTl0YgZnsH4DiD7WcuxcMJogce4Gd/OWv7E2VID+G5dZkN184EOkPw
         l9piAUmrDVasnYvVc41/w+Oy9oc52FAyou2MJZJDAkZgYBtfIwpuW2If4q6s7SfJMiYy
         7nuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030974; x=1798635774;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqOl0M5tX714OtaYb0NY0tWIW/SefRlG/CtPrQfyhpE=;
        b=AISc8Gy5QX+XvMmcXIg3JnJJMYP6gLzc8z6EwcDQU9XeGC+5lmCrSaeMLkglbo0y3G
         WVBoOBdblb+miwxrZBBe6A18aS8Wl/wf9xhbFFzvlLOXHWqIm1DHR0u4rlqru3WB7Ah7
         0yd8BsyR/kOYsBjMCO5Zpf8ypYyExZ90ZAYZNumk0KIXizxk7D4w5s97IHEzyV4AyDLY
         duDArWXCZE+5wgBSaflf8TJhXm7In6TzI44I5Lo3A9Qanrenef60wUSJ84Dxr7e21Dcg
         /cKCUwvzcKxpO0dWrDNy13Xg/enGQedE+jar3QRrmLxNrTIeIb6I30upAtCUEtb5ggDM
         +lBg==
X-Gm-Message-State: AB4q+uHwCJRfwnFxA8TrbXhv0gRkH3slwRtcW2jkPq1zobvn6QeXhpRg
	orYJ/OLTP+Ght4Pi0P80g422ga9VeFpT1xPkwbARUd/C/yLD2WqdE4T+ejwFX5wgTNS5ZStv0iT
	1YB0=
X-Gm-Gg: AZFdTZeHPkggTFMBXqZ/ilDuldAkrapXQ99q+h71jamQMUb3eSfjXEJUlfVXYOH/sj3
	TxaLKcK7Wm+A6Lb39OBptTFgTRB6EMw3qQa6KMY84tNHgigNJzFnzTqjM+QtB7ZJSpjw2E4Q3BK
	l1BOS4vWWwieqONyjK1AiqEI+DAA4jlnvPBJXcadodHgP8MnC4hQtSSrcPc3+XdO8i0pWx2kBAb
	5sssiLlkLwajrFMMaw78bhaA2U0i2cp+fYN0OdKRlihjl7zjakm3YDGRb8Bj50/RYhKK1mVFOrS
	ahl0YRPDgswbnWoW2zMIFMODC3WoIHK5o8lfUlXAGiJrqyMnTd3fhmgfYY6Rd+Jk/Vp6e3MXdoY
	sJTuncS/gUhrVtN9OwaBoiTvG+9nivTxKqOEn2vf5oIfCFPKKigv86o37br8r29BemsX3BhQE8f
	RK9VqRSeSOL6lS6D7cFGq0tU2Akl9Yd2J6hFRp/K1cw1n8wqXqo4bMHusf4H033uaqhJc6PcacL
	8XwUgY3VbovXMs4aSj2ViWAVTLXFO90mCC8ZlXoZoE2Hji1G5usg6IbcPCN9gizVTKHFVcFhgGn
	LhjT32Qd2sMKm9SlMFCYSMhcyORgQ26thmbzIfcAOqBLJW69/6P1QWSBBV5HcmPUtCSqhZfGB+q
	/qJa4sfZtzOyGIPSxZsq+6pxX9qHzSz54FH5wBonxsdaUslebxTM/u4ZKiPNHv57J0iiMmJzYc7
	EF0Xy0BDy5O8Y3iGx0tkumXwEPvnEK5yMPawE6mH2U19rhd+EwWZZJOFRHzLoMHbct/kAvqFX+F
	9RlV574fuPipYbciSK24oGd0ZZ7CkfgENp2LtdhM16up4zrTPu+BBQFh3IXAPAwdt3PFQ==
X-Received: by 2002:adf:f00f:0:b0:4ef:debc:4030 with SMTP id ffacd0b85a97d-4effb7a5b2bmr7921399f8f.7.1798030974326;
        Wed, 23 Dec 2026 05:02:54 -0800 (PST)
Received: from jarvis.dinwoodie.org ([145.241.217.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm23464830f8f.27.2026.12.23.05.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:02:53 -0800 (PST)
Date: Wed, 23 Dec 2026 13:02:53 +0000
From: Adam Dinwoodie <adam@dinwoodie.org>
To: git@vger.kernel.org
Cc: Filip Hejsek <filip.hejsek@gmail.com>
Subject: t7450 parallel clone intermittent failures
Message-ID: <ayu8CNGgOjhqgMyz@jarvis.dinwoodie.org>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi folks,

I'm seeing intermittent failures in the t7450 test "submodule git dir
nesting detection must work with parallel cloning", added in 9cf8547320
(clone: prevent clashing git dirs when cloning submodule in parallel,
2024-01-28).

I've verified the problem on v2.98.0 as well as v2.39.4 and v2.46.0,
being the oldest maintenance and feature releases that contain the
change.

I haven't kept good notes on the failure frequency, but when running
with `--stress-jobs=8`, I think I've been seeing failures averaging
around round 20.  That implies a failure rate of approximately 1 in 160
tests, or roughly 0.6%.  Given this is clearly a window condition of
some ilk, though, I imagine that's very environment dependent!

I've copied the relevant parts of the output with a run of
`./t7450-bad-git-dotfiles.sh --stress-jobs=8` on a 4-core aarch64 Linux
VM v2.98.0 below:

```
expecting success of 7450.48 'submodule git dir nesting detection must work with parallel cloning':
        test_must_fail git clone --recurse-submodules --jobs=2 nested clone_parallel 2>err &&
        cat err &&
        test_grep -E "(already exists|is inside git dir|does not point to a valid repository)" err &&
        {
                test_path_is_missing .git/modules/hippo/HEAD ||
                test_path_is_missing .git/modules/hippo/hooks/HEAD
        }

++ test_must_fail git clone --recurse-submodules --jobs=2 nested clone_parallel
++ case "$1" in
++ _test_ok=
++ test_must_fail_acceptable git clone --recurse-submodules --jobs=2 nested clone_parallel
++ test git = env
++ test git = nongit
++ case "$1" in
++ return 0
++ exit_code=0
++ git clone --recurse-submodules --jobs=2 nested clone_parallel
Submodule path 'thing1': checked out '111f05809ae4bf877fb5852d7d418815278831e3'
Submodule path 'thing2': checked out '111f05809ae4bf877fb5852d7d418815278831e3'
++ test 0 -eq 0
++ list_contains '' success
++ case ",$1," in
++ return 1
++ echo 'test_must_fail: command succeeded: git clone --recurse-submodules --jobs=2 nested clone_parallel'
test_must_fail: command succeeded: git clone --recurse-submodules --jobs=2 nested clone_parallel
++ return 1
error: last command exited with $?=1
not ok 48 - submodule git dir nesting detection must work with parallel cloning
#
#               test_must_fail git clone --recurse-submodules --jobs=2 nested clone_parallel 2>err &&
#               cat err &&
#               test_grep -E "(already exists|is inside git dir|does not point to a valid repository)" err &&
#               {
#                       test_path_is_missing .git/modules/hippo/HEAD ||
#                       test_path_is_missing .git/modules/hippo/hooks/HEAD
#               }
#
1..48
```

Cheers,

Adam
