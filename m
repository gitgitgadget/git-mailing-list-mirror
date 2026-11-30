Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996889;
	b=IVYiUXzuAGWYiJNRtjl5nZn2p/WzHk8NbkHBud7shkiFqP/ySrO2vJX7lU/63sCmg8/v
	 rKii+q/6YD4zyQeZhLDwi2S5oKcb4vQqFpPJrCuL/yVVorYPVTjzKkPUUKJMqzdB/aw0O
	 bk37wUui6MCacxyrmTz90ioZdieHS7QJSAGTR6pH0qRc5jffmWtdFWgWxdOSMxLXMLcS5
	 o+7B5aYOVuCTM7vgJLDZmOySgSZk+N7F1rKX12+FZWybz3GvlOSRQvjrIerUeezwkuYy5
	 urVqp0mL3MRx9b1VQHKoCijcLsJVimaS77nyLK8A764u9h4nIAl4Gx3RW6evN16Mv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=bsm8zbiQKqGx52XoKQtRIKCA9Yskrh9JuGlHW4+aWV4=;
	b=23Nt/Bd6tuhUufaUuYqOf+sNp4zr48wxlFW+AZEfuZZe8USoQ48JUuijPvu4iELjtGds
	 lMNAg3jEYfwNf8SlVZxuBG/idGmjU9vdiRxfdlRS5tPgvkNC6ABaoqpI32Qbw8BNss+B+
	 siZlNHOOTkBMxGJ6zpR6r/tT1sdkOv9hSCzb50ThdDvCjFGL5cmazh51XqPe4mKXlMH5A
	 G+enpLT8Lbe/WvYmQy1/7two4pdijzP8AF03wOgeFqIVWIQekgkHc3bss/ytR8fKSaZJ4
	 5mT+BQQ5IhfivmU1GFFYK9N6FmCVzrednH7Jdz2T0oDVANWgeaaEMWqtoc0PxSMvJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVvTURo0;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CCE606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 00:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVvTURo0
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5363316fa0cso104233621cf.3
        for <git@vger.kernel.org>; Sun, 29 Nov 2026 16:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996888; x=1796601688; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bsm8zbiQKqGx52XoKQtRIKCA9Yskrh9JuGlHW4+aWV4=;
        b=GVvTURo0YHbzzA6oolN+M50VNmojXYfdjEOm+w1ZPAjTfZbIhhAJ9n42ZAPxBkw8kk
         Z0xwPDyeczXuTGKZfSlCmSwsHXVAwhlY4GNPsQ5e4HYz+9kSY6QesAftrm9tukpoAFyz
         7z9SWFp1a2u92ZVF6d1YFGjZWI9Lc2sUy52WQI6PqGlWVBqRxFds0XB1TKAQfLoQ2Y76
         e+/Wrjl/fb7+kkG/Img9c+l2JpBLqs26Im3+3Vn3hflaDYd7RSODqjZUSzZ0LMR8NVzi
         f9LECZnoj7/lARJCgL3axKO5txxf3vpN3WBQ3Ziy9H0kOYCw1IRjsOgpJ7zl0sbwAa/m
         yQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996888; x=1796601688;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bsm8zbiQKqGx52XoKQtRIKCA9Yskrh9JuGlHW4+aWV4=;
        b=c1xlu20Etnbawe09ynQwiUQd1sL9JIi/Yx4lLIEscRRA48NecRB5uYTJY6V0KciEnC
         4fAayAuNyKYnKL7ZJvNH9O/LyAQCA7VYcyYUCXekJAftJF14PRszmYQ9iqPRDNgWIQts
         3Rite35RtxZivegfxGEGJvzHpupDImOKvrJjjpEEJWKTexC1+uDQvAErE0ew9Cl+lnT0
         7DloSfiNLCYj+jUbXo7ojfzGwSBUQDQK3GW4TmEKL5CI1iHsEXB0FjG+GtptWkclD9Un
         TBh9LBTtyUNbqaMCxN5UB/IpFt14+Z4gwacwYEaCcF1jLXACI0WiTRbco2Z7rjiS1xVc
         NQWg==
X-Gm-Message-State: APuU4Z/F494p2zWa3cEg+z3B5vY4RKAWHLEfmrD7hA+pX9b2skBE5OS6
	LzjzR58b5FtYuN1AFbGbfDdqxZzdd517qyZT3VR6ZNHO41IZY8mdShXr07LcUdUM
X-Gm-Gg: AZFdTZeR6KUbUwHIV6lkdU8ejT5qciPQVmIw0iEwEpiG4L5DbB1nUWWTYhi+mNWVC2F
	Tzktj0vm5bQ4FUeLYsNrjwf4kyp+PkqEZZsYjZXOikXSgkM7/zPkEJEyypZ4aLQFrbNTh4eW0Tw
	L3PlOOEYTBrq18pYJdIfLKBsnd4Bqk948F/NCHJfTjGWmzvjVFAkuEuAUbUbSF3EqQ6ZzDG9SSn
	4PCNZ6B88yam4H49rA6S1ZzAZoH86Uuz/kJvp54Qur0fe2neO/V7LCDlJFkTJ4Ci44X5nAVlp2S
	Z8bxYGSTLhhHWSdOiQJ8j+dxvcCmnq/dsiNW+VLR0zksQSTQhroHwr42HbJfB0axkrJAT2P/ie+
	6HvOtq4xZr5kaTAFkFYTIzUaPXzh6K+u0dSL2dHOdKFvPcWvOXNnJXFSBjS6Otwfut/EPqo6k9s
	LS1CBhrlsOQVpXsJ9qo2++Mf8hMl3lVyH2s8r70mbFVxMXtrKFg9FNjDFPWY6TVmGknSwVHvbDx
	AYd9qcYjdmwp8tcEez2xvLtBWYmCxFGdksdiM4tNNgWt7H6RyOXqRJu3WM3izCQzH+A75uBYt4y
	Gel7qPpuEHtaA7ZM+bQ2WNFiSa4yOA8=
X-Received: by 2002:a05:622a:258a:b0:55c:7f3d:260f with SMTP id d75a77b69052e-55d76a882demr571911811cf.63.1795996888166;
        Sun, 29 Nov 2026 16:01:28 -0800 (PST)
Received: from [127.0.0.1] ([20.64.247.97])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbcddc13csm122566851cf.19.2026.11.29.16.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:01:27 -0800 (PST)
Message-Id: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 30 Nov 2026 00:01:21 +0000
Subject: [PATCH 0/4] rebase: support --whitespace=fix with --interactive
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Alessio Attilio <attilio.alessio@protonmail.com>

The apply backend implements --whitespace=fix through git apply, which
prevents users from combining it with interactive rebases and other
merge-backend features. Teach merge replay to compare whitespace-normalized
records, then fix only lines introduced by replay using the path's
whitespace rules. Keep other whitespace actions on the apply backend.

Tests cover interactive replay, attributes, existing whitespace, added
files, end-of-file handling, and unsupported actions.

Closes gitgitgadget/git#1472

Alessio Attilio (4):
  xdiff: support transformed records in merge matching
  merge-ort: fix whitespace in replayed changes
  rebase: route whitespace fixes through the selected backend
  rebase: test whitespace fixes with the merge backend

 Documentation/git-rebase.adoc          |   6 +-
 builtin/rebase.c                       |  55 +++++++-
 contrib/completion/git-completion.bash |   2 +-
 merge-ll.c                             | 182 ++++++++++++++++++++++++-
 merge-ll.h                             |   5 +
 merge-ort.c                            |  52 +++++++
 merge-ort.h                            |   1 +
 t/t3417-rebase-whitespace-fix.sh       | 163 ++++++++++++++++++++++
 t/t3422-rebase-incompatible-options.sh |  17 ++-
 xdiff/xdiff.h                          |   4 +
 xdiff/xmerge.c                         |  16 +--
 xdiff/xprepare.c                       |  57 ++++++--
 xdiff/xtypes.h                         |   2 +
 xdiff/xutils.c                         |  14 ++
 xdiff/xutils.h                         |   2 +
 15 files changed, 547 insertions(+), 31 deletions(-)


base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2511%2Fkairosci%2Fds%2Frebase-whitespace-fix-merge-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2511/kairosci/ds/rebase-whitespace-fix-merge-v1
Pull-Request: https://github.com/git/git/pull/2511
-- 
gitgitgadget
