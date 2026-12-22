Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973947;
	b=XtgqNQlMGdGvtzpUJ8uczZgR8qT8srL8//hBvJvY9HXr27Iin2vw3iyP0On73GmBTzxd
	 9eYRPgcZlSMyuknDeHC+R67qOqjd4llGgzQtdUeDT0E+s7uhPtZeWVTXjSvqNqW31m4TZ
	 FyhF+/E9qgaW2u7weQVUzEZcr2ZXBXxiKBt2YUsuAOXSNcPlT9YCoEBkwb7LgoSXK7W6b
	 tkwDCB5KfJXNS+9xpUC8X+C9A7uuuDo3bk7M7IFu+PydiK7ufuypVnkSIJiJuS/GRf/3e
	 Imi2rSLgm4MPJvTGjfixsdrVygWZ3cWZcls5x9/7ctm5IAECzwylyZEcLXMlHUH8YbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AEltvrMPDFr1WVdUMWAmnwAFQD4LJ1orJuKZMj6oRHQ=;
	b=1KDZ2/HUkFtpU70QkY1SyxLsZ/SGPsXK5l9hbvQc7F+uL0CQ/35dM5EGeOxkJQjzKxvr
	 vmR50zDdkLv/NRmN9Yhj0Nz71b055cxSzaQcNeYdZoh5uhOJg8MCecnKsKdTdrCW9wX0y
	 0ug8kgojzxjrgu1HrQuhNDJwahtTjUW1abyrbWIIkS9JnyNPbMZB4lehD6nqKeNQJ4x4o
	 3PCwWT/8gNfSiBOEfmTfeKibv4DW9sjLZ1XP/sifUXFDkhzG7WyAH4WjO8W6PLh4h7x3M
	 Ru2o8rZDoq5kDbuqs1QVo9b2+9QZ/FKzBE7jUT+rA7S+uhRf5QP8fzueNgQ2RYhpGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEp48bzl;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B59606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B59606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEp48bzl
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c96531so8230095ad.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973946; x=1798578746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEltvrMPDFr1WVdUMWAmnwAFQD4LJ1orJuKZMj6oRHQ=;
        b=pEp48bzlQFWz5R5RFe5JjYujVSF7B96KXzyG2KB6//ax2UAS77x+PZHoX4e80o5aKQ
         J4fhXdm4X7e/VVKImg2LEbf+bkKFybQQVladyiHip3TUwa4IzT05xiZrYhh54DRVQe2+
         8amuWmvWOCtHFbAHO7ubEfWWpYbGmMiOfMq5w/2AFrw3eNbr9DtID++UFE5P4d4ZyN7V
         aV3J17nVIoupq7xyIk/8/ukIJ4t8HGYO1C4XG0KvkTiN1Zp8N0GYZDPgns317w5YWqrz
         ItJC7ZOYdc9P0yVuZChlxeKZeP58M5aK4dSBicLESREBjuQAx0jKLEILDz7+JhhzMzPK
         joMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973946; x=1798578746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEltvrMPDFr1WVdUMWAmnwAFQD4LJ1orJuKZMj6oRHQ=;
        b=rv1AxdGFrojmejynT8P+BfxL/7sZE7i/zFZdlpD9k5Zd0LIyVZWW7ctD3sULmQ9u3j
         /zLFxffJ4KXRl9i8NCd300boLoemAJBgKExEQhFDX6sAjhZmuyHvHiActLRgL57Ds71U
         FZb+GAyNduRS8InOQ4l3hpROW00sytHQz5uDIikR4gCzMR28atGF6GJ5LljtG7EBuZtm
         Zn3mRUgK8ioAYRFOQLYnaZ9978mJBHKrKq8JJont6cWgXAwF4PA2cjs2gFsjJXY3zjwC
         kiTn/buxA3dSR+mHilZtalSmfw4f4f1FLqqR9t6Oj/XdQck9pAu/TrF8hJTf5ahR1fXE
         7zNg==
X-Gm-Message-State: AB4q+uEFU8Of87vi0QzEDwjF7EUBLDZCSUUcb7LG9rjVM1W9UERh8iSq
	rMqitzHb0Bw7ZCwV+gj6NBPNcUc6yuMVTnqDS0mYEICrvlat9zs2sXpxFkqyoDqz
X-Gm-Gg: AZFdTZdcG0izy81AfrHf1qv12suGdEZrrcygwqcoiA3AyfEpjHi4bIkik8CvhwenGKh
	++5fWSF296xEX70nsJ4ANujFITCGH04TCKDvVcznVIJ4KbFpbXonDKquzIMZ5Nlwt2MlQsy+Pl2
	7wa6GSocdpMF3z4lL657K/rMGnz6zS+QEo0Ij0PW9wrU81Z5G3aoOHsFEnXvrsZKipVMHKkgr3S
	OYl2OkMkmi4abjQptQKLQesnaiwD5GBObv6Kn/V9rrEJUFLAGs9/FiWXGznAbDlscN+cyEcsmzI
	3gx3J6+6LxNFRGFTlbia9m6VIEXBZj3sOM/dadyClc1YC0svesrig4hQXNIWmbdHvMROrZ7rcQB
	eTkt1VLBaOm1mtt2wczQM7Dz4b+LKHLrzck5e6BX6OQum3VJq8lVQsWQggZHxHRGTBEAjC0Uk1+
	07ZmrdaqnBiyoW7VaHkhvIzIpzs80mSH+VJHC23oGvpynmwpRjnw90iI1YO2Cq2oWcaID1ClC9O
	uZ/GbXdwxZN1mnqvG7BTIAqYdq8u+EgUbMxqXI9VMXW5jwMbcPaMX+LwvSwa6XglNf9j0SHB0sj
	0roTQnebiftEhMQN/Clr6arw5lUexEAS5f+gmHcvyWXUObDusw==
X-Received: by 2002:a17:902:cecb:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f772126fe2mr29721195ad.26.1797973945988;
        Tue, 22 Dec 2026 13:12:25 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:25 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 0/5] fsmonitor: fix rename handling in the Linux listener
Date: Wed, 23 Dec 2026 02:40:35 +0530
Message-ID: <20261222211040.159899-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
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
     clients fall back to a full scan.

 5/5 A pending rename now remembers the watch descriptor instead of the
     path, so that rename_dir() finds the same watch as
     add_dir_rename(), even if other events come between the two halves
     of a rename. This is only hardening and has no test.

Changes since v2:

 - 4/5: two new tests, one for each way rename_dir() can fail. They
   start the daemon in a user namespace of its own and lower the
   inotify watch limit there, which was Nicolas's idea [5]. They are
   skipped where unprivileged user namespaces are not available.
 - 4/5: reworded the commit message, which said that there is no test.
 - 4/5 and 5/5: Tested-by from Nicolas, who tested v2.
 - No code changes outside t7527.

I could only run the tests on Linux.

[1] https://lore.kernel.org/git/gh1p8cmwxf.fsf@gouders.net/
[2] https://lore.kernel.org/git/as4z1SskiPyrSKIa@vader/
[3] https://lore.kernel.org/git/CAG_kaUYEjQhiPMatcPXr00q3oO77BM2Mu7KUZyP0aSGGwKTsJA@mail.gmail.com/
[4] https://lore.kernel.org/git/e9e4112e-9195-456c-8c39-ae23c2b8884f@adamatec.com/
[5] https://lore.kernel.org/git/295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com/

Abhishek Agarwal (5):
  fsmonitor: remove the right reverse entry of a watch on Linux
  fsmonitor: keep watch paths below a renamed directory up to date
  fsmonitor: watch directories moved into the worktree on Linux
  fsmonitor: stop when a renamed directory cannot be watched on Linux
  fsmonitor: remember the watch of a pending rename on Linux

 compat/fsmonitor/fsm-listen-linux.c | 152 +++++++++++++++++++++-------
 t/t7527-builtin-fsmonitor.sh        | 133 ++++++++++++++++++++++++
 2 files changed, 251 insertions(+), 34 deletions(-)

Range-diff against v2:
1:  ff35131ec8 = 1:  ff35131ec8 fsmonitor: remove the right reverse entry of a watch on Linux
2:  b97d55effe = 2:  b97d55effe fsmonitor: keep watch paths below a renamed directory up to date
3:  0eb4c1eed1 = 3:  0eb4c1eed1 fsmonitor: watch directories moved into the worktree on Linux
4:  b11ec75988 ! 4:  2aa157d55b fsmonitor: stop when a renamed directory cannot be watched on Linux
    @@ Metadata
      ## Commit message ##
         fsmonitor: stop when a renamed directory cannot be watched on Linux
     
    -    When the Linux listener sees a directory being renamed within the
    -    worktree, or moved into it from outside (since the previous commit),
    -    rename_dir() adds a watch for its new path. If that fails, it only
    -    writes a trace message, and the listener goes on. The directory is then
    -    not watched, and changes in it are silently missed.
    +    When a directory is renamed within the worktree, or moved into it from
    +    outside, rename_dir() adds a watch for its new path. If that fails, for
    +    example because the inotify watch limit is reached, it only writes a
    +    trace message and the listener carries on. The directory is then not
    +    watched, and changes in it are silently missed.
     
    -    A newly created directory that cannot be watched makes the listener
    -    shut down with SHUTDOWN_ERROR instead, so that clients fall back to a
    -    full scan. So does a failure for any subdirectory of a renamed
    -    directory, as register_inotify() runs right after rename_dir(). Do the
    -    same when the renamed directory itself cannot be watched: let
    -    rename_dir() return the error, and set SHUTDOWN_ERROR in its caller.
    +    A new directory that cannot be watched makes the listener shut down
    +    instead, so that clients fall back to a full scan. The same happens for
    +    a subdirectory of a renamed directory, as register_inotify() runs right
    +    after rename_dir(). Only the renamed directory itself is left out. Treat
    +    it the same way: return the error from rename_dir(), and set
    +    SHUTDOWN_ERROR in its caller.
     
    -    This matters for errors like ENOSPC, when the inotify watch limit is
    -    reached. There is no test: a directory that cannot be read already
    -    fails in the opendir() of register_inotify(), and a test should not use
    -    up the inotify watch limit, which all processes of the user share.
    +    A test for this has to hit the watch limit, but all processes of a user
    +    share it. So run just the daemon in a user namespace, which has a limit
    +    of its own since Linux 4.11, and set that to 0 once the daemon is up.
    +    The watches it already has keep working, and new ones fail. The tests
    +    are skipped where this is not possible.
     
         Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
    +    Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
     
      ## compat/fsmonitor/fsm-listen-linux.c ##
     @@ compat/fsmonitor/fsm-listen-linux.c: static void add_dir_rename(uint32_t cookie, const char *path,
    @@ compat/fsmonitor/fsm-listen-linux.c: static int process_event(const char *path,
      			if (register_inotify(path, state, *batch)) {
      				state->listen_data->shutdown = SHUTDOWN_ERROR;
      				goto done;
    +
    + ## t/t7527-builtin-fsmonitor.sh ##
    +@@ t/t7527-builtin-fsmonitor.sh: test_expect_success 'edits in a directory moved in from outside are seen' '
    + 	check_fsmonitor_status into
    + '
    + 
    ++# Since Linux 4.11, each user namespace has its own inotify limits.
    ++test_lazy_prereq USERNS_INOTIFY_LIMIT '
    ++	unshare -Ur sh -c "echo 0 >/proc/sys/user/max_inotify_watches"
    ++'
    ++
    ++# Restart the daemon in its own user namespace, where any new watch fails.
    ++forbid_new_watches () {
    ++	git -C "$1" fsmonitor--daemon stop &&
    ++	unshare -Ur sh -c '
    ++		git -C "$1" fsmonitor--daemon start &&
    ++		echo 0 >/proc/sys/user/max_inotify_watches
    ++	' sh "$1"
    ++}
    ++
    ++# No subdirectories here: failing to watch one of those stops the daemon, too.
    ++test_expect_success USERNS_INOTIFY_LIMIT 'renamed directory that cannot be watched' '
    ++	test_when_finished "stop_daemon_delete_repo nowatch" &&
    ++	start_watching nowatch old &&
    ++	forbid_new_watches nowatch &&
    ++	mv nowatch/old nowatch/new &&
    ++	git -C nowatch add . &&
    ++	git -C nowatch commit -q -m rename &&
    ++	echo b >>nowatch/new/file &&
    ++	git -C nowatch status --porcelain >actual &&
    ++	echo " M new/file" >expect &&
    ++	test_cmp expect actual
    ++'
    ++
    ++test_expect_success USERNS_INOTIFY_LIMIT 'moved-in directory that cannot be watched' '
    ++	test_when_finished "stop_daemon_delete_repo nowatch && rm -rf outside" &&
    ++	start_watching nowatch &&
    ++	mkdir -p outside/pkg &&
    ++	echo a >outside/pkg/file &&
    ++	forbid_new_watches nowatch &&
    ++	mv outside/pkg nowatch/pkg &&
    ++	git -C nowatch add pkg &&
    ++	git -C nowatch commit -q -m add &&
    ++	echo b >>nowatch/pkg/file &&
    ++	git -C nowatch status --porcelain >actual &&
    ++	echo " M pkg/file" >expect &&
    ++	test_cmp expect actual
    ++'
    ++
    + test_done
5:  5654d53d79 ! 5:  0912e33419 fsmonitor: remember the watch of a pending rename on Linux
    @@ Commit message
         between the two halves of a rename.
     
         Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
    +    Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
     
      ## compat/fsmonitor/fsm-listen-linux.c ##
     @@ compat/fsmonitor/fsm-listen-linux.c: struct rename_entry {

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.56.1

