Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914514;
	b=zbNOlIUQyNtxdMN94UIPPqSdlZEnrP+9R9gTUUi2PB5PjrV+ILFnZ+K9g9MZ8WvETnAs
	 rdUzKyXZwxkmMYy+ZfDRZCtm42UU+PqiVQnm0qho390z/KiXZ4BZH/pN0t65SepYCUHfp
	 IHfJII9Gwnpgs2YZ3rBS78n2fMjJp4HoukjLZEPz02WvtNelKE9barNr0wMuuUiITasfd
	 gq5Ax9cqM+DBWYYYYX8ObEoszR4d6PgW6cwmo9gCyr3jmb/9oWxmaH9Ia1MEOgmSLOkwV
	 QCr+1zi8IMBDDMaYrJuLtaBSIMMRY377et0F9m1XC/VQiPAE0bet4eHIXqblq7Rp2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7vt+hso5ubioKqQ/2xwUrW3k6K4pZovcfDTCTRg0IyA=;
	b=Eqk2wk3SdN7UkGarFcFYAg+Mjvqk0njV+fCDwWCB26TZwDDpfAJnVzX4jCQe8kn3MkNX
	 HGZ/Y9naY8WRJfeb42Gs8HbNqXWx0y2UeJ9SI2Csjs9/jRKgnTbYhD4GDF6q2hTE66rZf
	 c4UcXRkvHJA+2k73PIAa0qUedaftaU+SI64UU5LhY9pUYkPlfvI8fIXFIj3if46ayZYRJ
	 II15Ds4Yk92Xdi7ZmTsdKkMTAUsHNxyCDkDV5gTUkeJ2aF6HmRNb8MqsUMsvj0hAMS5rS
	 Do7nD0lN4/fb7j+F+4VTuWf6KPQQPOk+Pw8wfU39S7i8gnFR1WV+OAvXD91Xzye9g0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePdgD3Mx;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B7B606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B7B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePdgD3Mx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so3537352eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914513; x=1797519313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vt+hso5ubioKqQ/2xwUrW3k6K4pZovcfDTCTRg0IyA=;
        b=ePdgD3MxWxza5izh5TdEk+q9dSnVt4Sb/G11eaGtJ6liO/3L5B3MOCIgONhtCNo++t
         uJpmjkzQ4LXA6ztQ8j9gyJAFNVOZh3UGmL2HfBT6feuO/mD1GVkfibDmZRRzUDrnK6oY
         +5yPiI5s7g1c1x0lscphgJFrqUCyEA2fiy+Fy/1XU8yq6DJ0DEpzC6wKdYWnGd7sL0/H
         dfDYrQhnaRcJF6Cny0fy1+euQcOs91lZsyzP9DrD46OPeVv8XJD5KNOY3JbrqqY9KC2p
         llCVsDH/ElhbctGobB+bF3130nqFNqV/0P9dse06QGSzJyhvcQ4ZIzffEUl9LywjeRVx
         DBOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914513; x=1797519313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vt+hso5ubioKqQ/2xwUrW3k6K4pZovcfDTCTRg0IyA=;
        b=Pv9zUh1C2ceLDYzM4czv2v/FW8yvgVS6Q/UfpEjwEiDMf8Gu2mhHcwnjXZgm9ZI7xj
         WRpfxPdvzz76dXEoL3Tzmixj87R0pSKes01VPuppsW/ADFARYFUGiBwgAaT+IoOyz/wo
         +43BZifyCTqJW6MtxypJJ7EVBhLbrsD9FxFf4mrYQrISJ2BxsbUB9aBV9YtGDC+/XU4S
         /T9YYM75uApPpueXe33Z2GK5iw95Qs3jZyf0Jbi5HbMZV3VQZrx2ZENbE46oknpaL+VC
         kdnFwZQ2ZGw+iWA7zZfbx3SLunFdyqqNu2aVLSiw/wLNnN+gkdiDo80ZFbx5jebtjxMn
         5Y5w==
X-Gm-Message-State: AB4q+uEkO81pbvpEALdNJHlJenPzyI0GpGYs8KZ3rxxDCMqzaitrkJdY
	9SxEhtHzFpUN0fUSQbO4Hw34XNjrv/i5LzGGuuU50E7UHNs8KLJVIbhouDVWy3BN
X-Gm-Gg: AZFdTZfDMLLsa4sJBgxIpDWpsvPbDr7OB12s/EulDjhZaIAFOPK4yplL/kD9VxYztb2
	tqZnFU9diGjTwbvGeW/GYuMvZC6hmsmohpadPpYIQuI5vdm6MjWRuY1EfIK9pw0waGJDP7jNqEL
	uTec3lZa9XYVLBaHpsHqitLdyQhAO6kcmI+8rU+qvoWBDBeZwDkOndnekcU4X2CU4FZL59gs4nt
	RRYAlPg45GvEg4ntvNwmMqArpgxQEMn0lEePxHichchld5kuAlZDpgelbBg14/61Iot0m//uJr1
	FaVFjbE5fJz6z0ZirsHfb8xMoU/lDVBv35qJ57l+wI0DDzQ3eU8kYV/f3TN8OW7tsrrf8XkFqQL
	0RyGSVgc1gqVHSiWGDJ6hFd23wj0Vr/DU4cBAS8gL71cYmZSPCwCkbmJpUbqlxM2BKbFmiX4zqW
	0iVTDWErHexGh/NCge6Do61pl44M95WDCfbl+ZonTKbOvMQfaja9w4koTewpaMSP+JL0BvG6LvR
	utSpglkbwbi8k5yf8PYM0yYW3upZLGs/cpAHiMu7guo2ivpgeXdl5rR2E0yGiD6D4h3Af25XI91
	14H0fPiIhFHo0bsIZbmZ2QkWf67zTA==
X-Received: by 2002:a05:7300:1c1a:b0:387:474a:c46c with SMTP id 5a478bee46e88-389bc32a70emr6012601eec.12.1796914512545;
        Thu, 10 Dec 2026 06:55:12 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:12 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux listener
Date: Thu, 10 Dec 2026 20:24:49 +0530
Message-ID: <20261210145455.1460923-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206070045.12607-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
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

The Linux fsmonitor listener loses track of directories in three ways,
fixed by the first three patches:

 1/5 Two watches can be known under the same path for a while, and
     remove_watch() can then remove the wrong reverse entry. The daemon
     later dies in BUG("double remove of watch"). Dirk reported this in
     November, after seeing t7527 fail because of it [1]. I only found
     his report after sending v1.

 2/5 Directories below a renamed directory keep their old paths, so
     changes in them are missed. Erik reported this in October [2].

 3/5 A directory moved into the worktree from outside is not watched
     itself, so changes to files directly in it are missed. John
     reported this in November [3].

The last two patches come from Nicolas's review of v1 [4]:

 4/5 When a renamed directory cannot be watched, for example because
     the inotify watch limit is reached, the listener only traced it
     and went on, and changes in that directory were missed. It now
     shuts down, as it already does for a new directory, so that
     clients fall back to a full scan. There is no test. I checked it
     by faking ENOSPC in add_watch() for the new path. Without the
     patch, the daemon keeps running and misses an edit in the renamed
     directory. With it, the daemon stops and the edit is seen.

 5/5 A pending rename now remembers the watch descriptor instead of the
     path, so that rename_dir() finds the same watch as
     add_dir_rename(), even if other events come between the two halves
     of a rename. This is only hardening and has no test, so I am fine
     with dropping it if it does not seem worth it.

Changes since v1:

 - 2/5 and 3/5: the new tests use check_fsmonitor_status, so they also
   notice a daemon that died (Nicolas).
 - 2/5: a comment in update_watch_path() says that inotify_add_watch()
   without IN_MASK_CREATE replaces the watch mask, which is harmless
   here, and the commit message says so too (Nicolas).
 - 4/5 and 5/5 are new (Nicolas).
 - Tested-by from Dirk (1/5) and Nicolas (1/5 to 3/5).

None of these are regressions in 2.98: the listener has behaved like
this since it was added in 2.55, so this can wait until after the
release. I could only run the tests on Linux.

[1] https://lore.kernel.org/git/gh1p8cmwxf.fsf@gouders.net/
[2] https://lore.kernel.org/git/as4z1SskiPyrSKIa@vader/
[3] https://lore.kernel.org/git/CAG_kaUYEjQhiPMatcPXr00q3oO77BM2Mu7KUZyP0aSGGwKTsJA@mail.gmail.com/
[4] https://lore.kernel.org/git/e9e4112e-9195-456c-8c39-ae23c2b8884f@adamatec.com/

Abhishek Agarwal (5):
  fsmonitor: remove the right reverse entry of a watch on Linux
  fsmonitor: keep watch paths below a renamed directory up to date
  fsmonitor: watch directories moved into the worktree on Linux
  fsmonitor: stop when a renamed directory cannot be watched on Linux
  fsmonitor: remember the watch of a pending rename on Linux

 compat/fsmonitor/fsm-listen-linux.c | 152 +++++++++++++++++++++-------
 t/t7527-builtin-fsmonitor.sh        |  90 ++++++++++++++++
 2 files changed, 208 insertions(+), 34 deletions(-)

Range-diff against v1:
1:  1fd30a898d ! 1:  ff35131ec8 fsmonitor: remove the right reverse entry of a watch on Linux
    @@ Commit message
         was started: a daemon that died is started again by the next query,
         and the new one uses a different token.
     
    +    Tested-by: Dirk Gouders <dirk@gouders.net>
    +    Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
    +
      ## compat/fsmonitor/fsm-listen-linux.c ##
     @@ compat/fsmonitor/fsm-listen-linux.c: static int watch_entry_cmp(const void *cmp_data UNUSED,
      	return e1->wd != e2->wd;
2:  d3eded0fdb ! 2:  b97d55effe fsmonitor: keep watch paths below a renamed directory up to date
    @@ Commit message
         them until something resets the daemon's state.
     
         When the directory is already watched, ask for its watch again without
    -    IN_MASK_CREATE, which returns the existing watch descriptor and leaves
    -    the watch as it is, and record the new path in both maps.
    +    IN_MASK_CREATE, which returns the existing watch descriptor and only
    +    sets the same mask on it again, and record the new path in both maps.
     
         Erik's report [1] points out that this case was already asked about
         when the listener was reviewed.
    @@ Commit message
         [1] https://lore.kernel.org/git/as4z1SskiPyrSKIa@vader/
     
         Reported-by: Erik Cervin-Edin <erik@cervined.in>
    +    Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
     
      ## compat/fsmonitor/fsm-listen-linux.c ##
     @@ compat/fsmonitor/fsm-listen-linux.c: static int rename_entry_cmp(const void *cmp_data UNUSED,
    @@ compat/fsmonitor/fsm-listen-linux.c: static int add_watch(const char *path, stru
     +{
     +	struct watch_entry k, *w1, *w2;
     +
    -+	/* without IN_MASK_CREATE, this returns the existing watch */
    ++	/*
    ++	 * Without IN_MASK_CREATE, this returns the existing watch. It also
    ++	 * replaces the event mask of that watch, which is harmless, as it
    ++	 * is the same WATCH_MASK.
    ++	 */
     +	int wd = inotify_add_watch(data->fd_inotify, interned, WATCH_MASK);
     +	if (wd < 0) {
     +		if (errno == ENOENT || errno == ENOTDIR)
    @@ t/t7527-builtin-fsmonitor.sh: test_expect_success 'rename a directory again afte
     +	git -C below mv old new &&
     +	git -C below commit -q -m rename &&
     +	echo b >>below/new/sub/file &&
    -+	echo " M new/sub/file" >expect &&
    -+	git -C below status --porcelain >actual &&
    -+	test_cmp expect actual
    ++	check_fsmonitor_status below
     +'
     +
      test_done
3:  13ae374868 ! 3:  0eb4c1eed1 fsmonitor: watch directories moved into the worktree on Linux
    @@ Commit message
         [1] https://lore.kernel.org/git/CAG_kaUYEjQhiPMatcPXr00q3oO77BM2Mu7KUZyP0aSGGwKTsJA@mail.gmail.com/
     
         Reported-by: John Mellor <johnme@google.com>
    +    Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
     
      ## compat/fsmonitor/fsm-listen-linux.c ##
     @@ compat/fsmonitor/fsm-listen-linux.c: static void rename_dir(uint32_t cookie, const char *path,
    @@ compat/fsmonitor/fsm-listen-linux.c: static void rename_dir(uint32_t cookie, con
     
      ## t/t7527-builtin-fsmonitor.sh ##
     @@ t/t7527-builtin-fsmonitor.sh: test_expect_success 'edits below a renamed directory are reported' '
    - 	test_cmp expect actual
    + 	check_fsmonitor_status below
      '
      
     +test_expect_success 'edits in a directory moved in from outside are seen' '
    @@ t/t7527-builtin-fsmonitor.sh: test_expect_success 'edits below a renamed directo
     +	git -C into add pkg &&
     +	git -C into commit -q -m add &&
     +	echo b >>into/pkg/top &&
    -+	echo " M pkg/top" >expect &&
    -+	git -C into status --porcelain >actual &&
    -+	test_cmp expect actual
    ++	check_fsmonitor_status into
     +'
     +
      test_done
-:  ---------- > 4:  b11ec75988 fsmonitor: stop when a renamed directory cannot be watched on Linux
-:  ---------- > 5:  5654d53d79 fsmonitor: remember the watch of a pending rename on Linux

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.56.0

