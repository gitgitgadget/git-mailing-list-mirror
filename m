Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165926;
	b=kQ8uKXfVfNbUMuY2TrflDWEG8Cb9wuOwvkZW9jIioxZ3FH4EwYR0FEGBz0LXolY6ZjiQ
	 x25IctU+qqf96lG3TZqYPOb/5jOSl0bYIbdJh0c6O+S+PldB26GfterwD6E36q7QXddID
	 bwCBskKjnFr30k3P5j7Opab23nTtUAtdAGoA0NchMmTBvcoFbdREI1ZSloAXxYGR1DJ65
	 VAVk9UZoYoBRUN1E56O3itElwwtQwmOrckiaMbcA1A4tcSMtb7ZW2wBejAfp8yUeJ+pDc
	 mp9jcaZZh8RhVbyB05VDlPjCfkbJ1DLeXQ0608bSulr190tM26+wHcPKdEKJtkU1p6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=493OZQB4TKUwh5B8Fb+dVZ0ryGqlVXv1IikmPjgDbwg=;
	b=vwBBPJ+eUXlinM/4OmoHKEFB6DZRn3T9Vl7FIuiXYoPpvwE/RUuLNmrjOKkrm2OeydWE
	 Jpn4gbsyghqv4Ir2FXIvw41mgPdPNRR5Ax65t5aHekfZsANspbWW66NQqS3wqwl++P8r/
	 RGYvXSNe1Y1OQL8yuUbePVUxLw6Wl9HzZm68zD+N5QfE67KsamQyJkHR0qtlLyUbaHOZQ
	 VpSzQ7lVefmHtEwRiLk5CIoV+OfSF69mFjbOPZxvrg1581jdvuddXpbIuDexMYXrf59Oi
	 c6zg9j/9xw0rLOr+lOt/m3BKMxYKty37W2YPwUJWQDz8Uiy//1rsc2Yt71byzxviEyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rMM26RE;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F85606A680
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F85606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rMM26RE
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-843cf077f10so3307991a34.1
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165925; x=1797770725; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=493OZQB4TKUwh5B8Fb+dVZ0ryGqlVXv1IikmPjgDbwg=;
        b=0rMM26RENHA5DDtA7hfMhZhteIuR/ti71W7rqhVKvWv80julD0QbAjelWgVTryLDaQ
         FvWpO/WJOHmDp1Ms+0BCrEvSttNYSzCNur28eE3ohDvrPn4wdVonNojDT6SWK3eVeoWn
         9dt9hKwYhZvAEK8yqE6NdZyf3S1WnqtucZ7erLLDNW+U5kaH9EYwibXMMl2tXo1K2AHG
         nnBNY3TM+uJalWZirrXL6Cov8ehuqwTVp3vSZrz01vLV+Zaow/9YEjNGU1U3l1kyTZIS
         S83rDJGLzLrD4PxWxzS02ciTaAXkv/MJI4OzQyc0lTbZM5zxwt0tpnK+RW9qZScJc5t6
         +zVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165925; x=1797770725;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=493OZQB4TKUwh5B8Fb+dVZ0ryGqlVXv1IikmPjgDbwg=;
        b=fQq3dP7n3eeLf2tEtfLwaQlEYw5XhNl2F0GPOqUfugXsOm3JKJ73VsvVRdaExVMEhU
         l0w+QG3ocZmzgZMKgDiXmIPJceRgWNfrcgitDRYHMz0NDenl4j7xKDebFNXrbHgR/sbO
         J3WX81uL/AyRuUcjAD+PU7zCdgtxE2vDat9I3JxgJJh0NGPv9tI9UO+f6WnOzuIh7J0n
         /488K5ihbY8iyzS9U0Rwtk7BxRexd+q8b4cqlMUV/boutr234PV8w+goLFW8+iX1cBcp
         9GjNGSBVfqpsWigZi7qnXUFgDpfHmQ//tgxa+eOnN6L1IoHVsVb+A1XSDJ1Cdrfyp8Jk
         RhTg==
X-Gm-Message-State: APuU4Z+FdQGFxlXmIOtQwzwqXJCRsEWXl5pPcNUrEvijT3tNthnvRaB7
	m207hQM3r1BKnfIH+iPYzUmsdTtknlfhtcicBYLRzU99rXNXUDQ4Db8rapFlta2x
X-Gm-Gg: AZFdTZcZDmxxyKHpX2HQ90Ad0pRSa4Ao/JBXwIoPSOGBIpwtDMOOgn2qLyuLMlthOUT
	tslnnEpdpbD1uJWGTHtpxLTuUMcDvglyxHPqqwis5p4vduoMsIs+jEcCYasLyMrUEh5lQWgDvTK
	x11uXKsV5Aah4twNm/kBy2RAU/4XyFfxnsTJhyISL4AzhjLIeP8E1Z3o5e7c2lRzczAvYb7P75q
	xLsee/2BjXq2JULY0GT5CWxD+mNFfRWQoWfi9HazMR+DEU3xQz7VIxfZwLgxNot15iH0ziuvZN/
	P6qEHhl9ucLDcm2oPUgQz2jt0gs8GfmiXqteQnLSQmGNIDYvLA7OYzazGzLUQBBBWCmQuzzyc7O
	8PVsE5nzLDHFiWG+UaUl4nLnQIj5RYyTUDjP6vt+9K/WxbS/iUVDuyWud/gh642R0hYNcBXIjHK
	mKckdIJ/SyWQaj4U9tRv03oy8oPTL2/nIt45q+ibHedDEwwvIkzM1fZXGiPSVamaiwx0C29lfvD
	z6Bn/gqzBMrtZ/J6vI09pa/3zAG4qrpSnhQSabyLQhxzh9U/KLONi49qB44B9huA9YMTUifC1FS
	7PRltF8ymffo6Dxs3nyCoBB82Qen6LZ79BUYgeWEhC6cHDmbamaH0g==
X-Received: by 2002:a05:6808:c1b4:b0:4c4:3997:ef2f with SMTP id 5614622812f47-57fedc62831mr4708036b6e.17.1797165925101;
        Sun, 13 Dec 2026 04:45:25 -0800 (PST)
Received: from [127.0.0.1] ([40.124.79.129])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57ff66f3955sm2103238b6e.13.2026.12.13.04.45.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:24 -0800 (PST)
Message-Id: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
From: "Jeq via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 13 Dec 2026 12:45:19 +0000
Subject: [PATCH 0/3] xfile: add large-file exchange between authorized devices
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
Cc: Jeq <wenjieq2013@gmail.com>

XFile lets individually authorized devices exchange selected working-tree
files without putting file contents in Git objects. Git remotes can carry
encrypted announcements and grants. File data travels directly between peers
or through a configured relay.

This series supersedes #2520 and contains three signed-off patches:

 1. Add XFile commands, working-tree protections, documentation, and native
    tests.
 2. Isolate first-use test state and explicitly initialize XFile pthread
    mutexes and condition variables.
 3. Temporarily backport Alessio Attilio’s long tree-entry path fixes from
    https://github.com/git/git/pull/2514 so this base passes t1600.13–15.
    This independent patch can be dropped once the upstream fix is available
    in the base.

The series is based on effcdde351a5f37d13f21ce6d2af9c61f156cfe6. The latest
GitHub CI run passed on Linux, macOS, and Windows, including win test (5):

https://github.com/git/git/actions/runs/49090744507

WENJIEQIU (3):
  xfile: add working-file exchange between authorized devices
  xfile: isolate test state and initialize pthread objects
  tree-walk: backport large tree-entry path length fixes

 .gitignore                            |    2 +
 Documentation/git-xfile--service.adoc |  103 +
 Documentation/git-xfile.adoc          |  236 ++
 Documentation/gitdatamodel.adoc       |    7 +-
 Documentation/meson.build             |    2 +
 Makefile                              |   35 +-
 builtin.h                             |    2 +
 builtin/clean.c                       |    5 +-
 builtin/clone.c                       |  113 +
 builtin/grep.c                        |   18 +-
 builtin/update-index.c                |    4 +
 builtin/xfile.c                       | 1395 ++++++++
 command-list.txt                      |    2 +
 contrib/xfile/unicode/LICENSE.txt     |   42 +
 contrib/xfile/unicode/README.md       |   15 +
 contrib/xfile/unicode/generate.py     |   83 +
 entry.c                               |    5 +
 fsck.c                                |    4 +-
 git.c                                 |    2 +
 meson.build                           |   35 +-
 read-cache.c                          |    4 +
 t/meson.build                         |    1 +
 t/t7529-xfile.sh                      |  148 +
 tree-diff.c                           |    4 +-
 tree-walk.c                           |   42 +-
 tree-walk.h                           |    4 +-
 tree.c                                |    2 +-
 unpack-trees.c                        |    9 +
 xfile/posix-dir.h                     |   19 +
 xfile/protect.c                       |  205 ++
 xfile/protect.h                       |    9 +
 xfile/xfaudit.c                       |  359 ++
 xfile/xfaudit.h                       |   16 +
 xfile/xfbulletin.c                    |  832 +++++
 xfile/xfbulletin.h                    |   37 +
 xfile/xfcrypto.c                      |  627 ++++
 xfile/xfcrypto.h                      |   39 +
 xfile/xfgrant.c                       |  318 ++
 xfile/xfgrant.h                       |   28 +
 xfile/xfhub.c                         |  601 ++++
 xfile/xfhub.h                         |   44 +
 xfile/xfinvite.c                      |  486 +++
 xfile/xfinvite.h                      |   23 +
 xfile/xfkeychain.c                    |  116 +
 xfile/xfkeychain.h                    |   19 +
 xfile/xflan.c                         |  526 +++
 xfile/xflan.h                         |   15 +
 xfile/xflink-config.c                 |  359 ++
 xfile/xflink-config.h                 |    7 +
 xfile/xflink-service.c                |  574 ++++
 xfile/xflink-service.h                |    9 +
 xfile/xflink-transport.c              |  237 ++
 xfile/xflink-transport.h              |   13 +
 xfile/xfnoise.c                       |  206 ++
 xfile/xfpair-store.h                  |   19 +
 xfile/xfpeer.c                        | 2100 ++++++++++++
 xfile/xfpeer.h                        |   28 +
 xfile/xfpeer_int.h                    |   51 +
 xfile/xfprofile.c                     | 1295 +++++++
 xfile/xfrange.c                       |  495 +++
 xfile/xfrange.h                       |   26 +
 xfile/xfrate.c                        |  156 +
 xfile/xfrate.h                        |   13 +
 xfile/xfrelay.c                       |  419 +++
 xfile/xfrelay.h                       |    8 +
 xfile/xfrgit.c                        |  771 +++++
 xfile/xfrgit.h                        |   27 +
 xfile/xfrnet.c                        |  304 ++
 xfile/xfrnet.h                        |   32 +
 xfile/xfrpublish.c                    |  598 ++++
 xfile/xfrpublish.h                    |    8 +
 xfile/xfunicode-data.inc              | 4496 +++++++++++++++++++++++++
 xfile/xfunicode.c                     |  349 ++
 xfile/xfunicode.h                     |   11 +
 xfile/xfvault.c                       | 2596 ++++++++++++++
 xfile/xfvault.h                       |  102 +
 76 files changed, 21913 insertions(+), 39 deletions(-)
 create mode 100644 Documentation/git-xfile--service.adoc
 create mode 100644 Documentation/git-xfile.adoc
 create mode 100644 builtin/xfile.c
 create mode 100644 contrib/xfile/unicode/LICENSE.txt
 create mode 100644 contrib/xfile/unicode/README.md
 create mode 100644 contrib/xfile/unicode/generate.py
 create mode 100755 t/t7529-xfile.sh
 create mode 100644 xfile/posix-dir.h
 create mode 100644 xfile/protect.c
 create mode 100644 xfile/protect.h
 create mode 100644 xfile/xfaudit.c
 create mode 100644 xfile/xfaudit.h
 create mode 100644 xfile/xfbulletin.c
 create mode 100644 xfile/xfbulletin.h
 create mode 100644 xfile/xfcrypto.c
 create mode 100644 xfile/xfcrypto.h
 create mode 100644 xfile/xfgrant.c
 create mode 100644 xfile/xfgrant.h
 create mode 100644 xfile/xfhub.c
 create mode 100644 xfile/xfhub.h
 create mode 100644 xfile/xfinvite.c
 create mode 100644 xfile/xfinvite.h
 create mode 100644 xfile/xfkeychain.c
 create mode 100644 xfile/xfkeychain.h
 create mode 100644 xfile/xflan.c
 create mode 100644 xfile/xflan.h
 create mode 100644 xfile/xflink-config.c
 create mode 100644 xfile/xflink-config.h
 create mode 100644 xfile/xflink-service.c
 create mode 100644 xfile/xflink-service.h
 create mode 100644 xfile/xflink-transport.c
 create mode 100644 xfile/xflink-transport.h
 create mode 100644 xfile/xfnoise.c
 create mode 100644 xfile/xfpair-store.h
 create mode 100644 xfile/xfpeer.c
 create mode 100644 xfile/xfpeer.h
 create mode 100644 xfile/xfpeer_int.h
 create mode 100644 xfile/xfprofile.c
 create mode 100644 xfile/xfrange.c
 create mode 100644 xfile/xfrange.h
 create mode 100644 xfile/xfrate.c
 create mode 100644 xfile/xfrate.h
 create mode 100644 xfile/xfrelay.c
 create mode 100644 xfile/xfrelay.h
 create mode 100644 xfile/xfrgit.c
 create mode 100644 xfile/xfrgit.h
 create mode 100644 xfile/xfrnet.c
 create mode 100644 xfile/xfrnet.h
 create mode 100644 xfile/xfrpublish.c
 create mode 100644 xfile/xfrpublish.h
 create mode 100644 xfile/xfunicode-data.inc
 create mode 100644 xfile/xfunicode.c
 create mode 100644 xfile/xfunicode.h
 create mode 100644 xfile/xfvault.c
 create mode 100644 xfile/xfvault.h


base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2521%2Fjeq430%2Fxfile-std-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2521/jeq430/xfile-std-v1
Pull-Request: https://github.com/git/git/pull/2521
-- 
gitgitgadget
