Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381016;
	b=hEGKENRWZap6vjIIg577i8l+S1378kGWFhP3mDJ0Vs57F43kiC2ltTzluk+CiCYW/+KJ
	 xNIJY+tph238vFcmFlwDxVr7bgXA+aIno0qezGtHXlTxxQgut38/OdjQyRMcchefOHGYr
	 Uw8kgM2xahTioMsmek3nRbmqJ+ATvhqLkh+Wfx3/ZCRr6dExd0ynpIv5Ldp/D/nLT06h5
	 VK7bH+MxWK/RtwtP8qD6KyodHWnz1Az0/bkxkBBQWUKX1/81z3U0+5dzv9gZZPurI4gau
	 DpQubGTbznewN5AgZAJ9u+hV7PGYJn8uEcoD0iFzVtTSXXr2h5wrlzUMRPIdkUzZAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer;
	bh=2n+NG0Nlb8Ls/URIRJWDypLfnPSXBf2/YMvWChmjbfs=;
	b=X6lyUvSmlHV47VKE1XAbBSZXbkQE7nXoRHHzpzQCKNJH4s7udDmGnLOLOE8rIMdLp0tD
	 uPC3WNl3TJJT/oyNpVo6G9klwzf5P9UXYkUXaLIMZVORBIwXZMTDqgGj5ZMQfaKj821lN
	 AxIXQNr2A1kd2UxOQK9OALjLTyMPigC3zEVZTH7u1ffpzumPLr4cj+ffU3EXBh8hj3zYU
	 kojfVxdRMlcOzzKMeG4yLfZ9oexP3keaX5l0RvPpNgZdLdjb3FfUnrCd8ucertqBWAmDH
	 hDfImvoTjAnbkkrBRJ3PNwu7mzduI1MxfkpwbZ76h9RxKdXAgrKt40nWktuYuueingA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPBUYC85;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4D8606A336
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPBUYC85
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1832172eec.0
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381015; x=1796985815; darn=vger.kernel.org;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2n+NG0Nlb8Ls/URIRJWDypLfnPSXBf2/YMvWChmjbfs=;
        b=XPBUYC8534I6Tzcad3IFKm8B4PCbVZgnVSaYxP+ftltY0XVOO//nuHTDYfemka+te0
         ikVqn7YRmsbYoSoQgm6naueCmxUgS1UKEdCzjhWyYQmYhdVYW3w3HN5LRDEs/icn6o4o
         m5xQmOo4eUSMaYklstVKwSmKlWziBXjqO4Cnaq/juuqsCk/P4TOiHLqQvgMGi7XOiCEM
         Jdwp4N38RNR20m1Jr9++E7YAGiC1gI30s242BxpePb/6n/Hu2ii+k+VjFAM3k2R/fjyt
         Y95OTT/ljCnJDuLJlPF5KZLzGMRwsINMRdVMm8zq27BKBuT/Sv7gNff07jiwTPxKM4f+
         7OQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381015; x=1796985815;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2n+NG0Nlb8Ls/URIRJWDypLfnPSXBf2/YMvWChmjbfs=;
        b=vlxoYjT2POp0FsRgXGB6axTuukBF1s2I3Fnt6+M5zyMfZUYA37LM38OMp/R94PYEQV
         gTyvTRegU1ymRRXCRql+qS0Uw9ocZ+0qaoDHaE9aZO7SPvAUoS8IbYdalL2xrgm9icl+
         /JrTzPeR9OXQHaTP7bdxFvgZcrzGMtGese1nl1LZ+uwWVvt59hSKYu15GhFbPHRprK5N
         M8qstT12IH0RkHiyE8DJ6w1swNpwpXMbtlZ8K5yMdjDRSdeYZL4/VjvyX2o0KUJDpNnW
         2CzDGRf2V9GDOlFCqxunL4wC8z1VBxGdxnd/U1SyTiYkC/GEQmgCSLLeQEPYQk/8Wmj3
         g7iQ==
X-Gm-Message-State: APuU4Z9ISOMjIis8DVIE70HsJ6XCjFB43f/pHrrAB2e+nI4TawjTe92D
	Gk+2qD0hqar8MllXYNOdvcyPfIOKvprZvCiHsa4wJn/1S8/D8q6cSWXQzUwajg==
X-Gm-Gg: AZFdTZfQxDxAyORSOT6k5TOul4taY/pyWR5DpdLZOY/dZU2aX8wvLNXveE31dAmcR66
	cYyTJdsIf/xGOExpGAKwMEARHHXcMXRG1Wy883F9ptKIqqHzjJvnm8/RhW3zavDSuXNwSdSvJJZ
	B/Vrk7XCRajerN4WqYRaRAOh02Y6RDHXy/t/8bfPot4WVERi+nguxI1nxeKjvmcWMKRyE/sp4gR
	aDvZ/lQmLPEKddwrls93xFNNmIQHbphDZa28AVhuya0XBzlBNLmKN6zVdGoOvn4c8ryFg/dV2bM
	9oKzrVnt4pqpdYGzturdsEpzyFUpiWSrnQ2wRq8fILO8+slaDb4JaYWks8ATvipmu1LZAf2fkyk
	if5sQtTV1N3xvkBeJToRhkiBN6ab7OoVTqf15WKqVWdqMCBLABr8znsu7mk9qye0jX/2arKgG5U
	i0omc0EFKfYhZ518sk7rC7PDMjPRpiip/6m7xH5o1E+8HOUwDTkzt2xb6tfAy9znl762QvGUG4e
	7cfhB5l1k+4TiVVnbOXgpEMGO0N74xkKBQHEar+M9NV79FAlNlulL3Q86BJciKs9U4JEDnSHRvu
	rzpXXEcXcvbpJvayumLysDoYHsrpL6/67CMEFzNa
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr1589033eec.19.1796381014368;
        Fri, 04 Dec 2026 02:43:34 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm6172557eec.17.2026.12.04.02.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:33 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Fri, 04 Dec 2026 16:11:31 +0530
Subject: [PATCH v6] test-lib: run EXPENSIVE tests one at a time
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ks-ci-long-test-hang-fix-v6-1-7f771dd6c9b0@gmail.com>
X-B4-Tracking: v=1; b=H4sIANuYEmsC/43Q20rEMBAG4FdZcu1IZpqevPI9ZC9ymHSju6003
 aIsfXeTFbEULN4EJvz5/iQ3EXkMHMXT4SZGnkMMQ5+G6uEg7En3HUNwaRYkqULEGt4i2ADnoe9
 g4jhBDoEPHyBlwzV5p6StRDr+PnLavtMvx+85Xs0r2yl7OXEKcRrGz3v3jDn3U9P+XTMjIKjSk
 ve+cq2Xz91Fh/OjHS4i18z0X4gSVNQS0cqmaKTbQsUKop2Hz0WCWjSktW1Io91Cag01O5ACCT5
 9stHOEWOxhcpfKC07UJlupNnIlpUzlso1tCzLF86wmxv2AQAA
X-Change-ID: 20261117-ks-ci-long-test-hang-fix-008e72fd40c6
In-Reply-To: <20261119-ks-ci-long-test-hang-fix-v1-1-45c2fff6d9f0@gmail.com>
References: <20261119-ks-ci-long-test-hang-fix-v1-1-45c2fff6d9f0@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Christian Couder <christian.couder@gmail.com>, 
 Junio C Hamano <gitster@pobox.com>, 
 Harald Nordgren <haraldnordgren@gmail.com>, Patrick Steinhardt <ps@pks.im>
X-Mailer: b4 0.16.0

Recently, we've acquired quite a few expensive tests in our test suite.
For instance, these commits add several tests that require
multiple gigabytes of memory:

  - 89048b48fb (t1600-index: add expensive tests for over-long
    tree paths, 2026-10-16) added tests to t1600

  - 288266c11d (xdiff: use size_t for merge buffer size computations,
    2026-10-16) added tests to t4300

  - 55c54fd375 (apply: reject binary patches greater than MAX_APPLY_SIZE,
    2026-03-25) added tests to t4141

We also have the memory hungry 5GB filtered hash-object test in t1007.

When GIT_TEST_LONG is set, "prove --jobs" happily runs several of these
at once. On the 16GB GitLab CI runners this exhausts memory: the
sanitizer jobs have been hanging in t1007 until they hit the job
timeout ever since the new EXPENSIVE tests in t1600 started running
alongside it. Running the two under a 16GB memory cap reproduces it,
with the t1007 git process getting OOM-killed.

GitHub CI runners are no exception and experience the same behaviour.

Take a lock shared by all test scripts around each EXPENSIVE test, so
only one of them runs at a time. Cheap tests in the same scripts keep
running in parallel. Only the expensive ones wait for each other.

The lock is a file in TEST_RESULTS_DIR holding its owner's PID. A
script writes its PID to a file of its own and hard links it into place
with ln(1). Like mkdir(1), that is atomic and fails if the lock exists,
but the lock never exists without its owner recorded in it.

The lock is released after the test and its cleanup finish, and from
the EXIT trap. A lock whose owner is gone was left by a killed script,
and a waiter removes it after re-reading it, so that a lock another
waiter has just taken is left alone. Two waiters clearing the same
stale lock at once may let two expensive tests run together, which is
rare and better than hanging. If the lock cannot be taken although
nobody holds it, e.g. without hard link support or on a read-only or
full disk, the test runs anyway.

We add a few subtests to t0000 to ensure that the lock is taken over
in scenarios where it is not cleared up normally.

Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
---
In recent times, we've been noticing the sanitizer jobs (linux-leaks,
linux-reftable-leaks, linux-asan-ubsan) hang and fail with timeout in
our GitLab CI runners. On some digging, it turns out that this is
because of multiple memory hungry tests running in parallel.

So, I thought of suggesting this patch to serialize the expensive tests
at least to avoid the putting the CI runners under memory pressure.

The GitHub CI runners also observed the same behaviour.

Both CI runners are happy with this change.

GitHub: https://github.com/sivaraam/git/actions/runs/47295514313
GitLab: https://gitlab.com/gitlab-org/git/-/pipelines/3152420127

(note: The GitLab and GitLab CI run are with the current patch and the
 following fix included to make CI green:
 https://lore.kernel.org/git/pull.2342.git.1796049772272.gitgitgadget@gmail.com/ )
---
Changes in v6:
- Remove a redudant comment above a function
- Avoid an overly optimistic wording about a race being "rare".
- Correct the tense of a warning message.
- Link to v5: https://patch.msgid.link/20261202-ks-ci-long-test-hang-fix-v5-1-aeb09e4dbc25@gmail.com

Changes in v5:
- Introduce remove_expensive_lock_owned_by_ function as suggested by
  Christian to reduce the unintentional removal of the lock-file.
- Redirect the messages to stderr and format them as comments so TAP
  ignores them in cases where we redirect stderr to stdout.
- Sprinkle acquire_expensive_lock_ with a few newlines to hopefully
  improve the readability of it.
- Acknowledge in the comment that the owner recheck isn't a complete
  fix for the race it tries to address.
- Squashed the two patches into one as the tests introduced in 2/2
  weren't as controversial as expected.
- Link to v4: https://patch.msgid.link/20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com

Changes in v4:
- Made a few more commit messages tweaks pointed out by Junio.
- Moved release_expensive_lock_ above die() to ensure it is always
  defined before die() is invoked.
- All ways of failing to take the lock now print the same message,
  clean up, and run the test anyway.
- 2/2 is new. It adds a few subtests to ensure the lock cleanup
  happens appropriately.
- Link to v3: https://patch.msgid.link/20261127-ks-ci-long-test-hang-fix-v3-1-91b2aac82a1c@gmail.com

Changes in v3:
- Fixed issues in the commit message as pointed out by Junio.
- Fixed a race, pointed out in review, where a waiter could remove a
  lock another script had just taken, letting two EXPENSIVE tests run
  at once. A waiter now re-reads the owner and only removes the lock
  if it still names the same dead process.
- Fixed a deadlock where a script killed between creating the lock and
  recording its PID left a lock that nobody would ever remove. The lock
  is now a hard link to a file that already holds the PID, so it never
  exists without an owner.
- A lock that names the waiter's own PID (left by a dead holder whose
  PID was reused) is now treated as stale instead of waited on forever.
- If the lock cannot be created although nobody holds it (no hard
  links, read-only or full disk), the test runs without it instead of
  waiting forever.
- Rewrote the lock part of the commit message for the new scheme.
- Link to v2: https://patch.msgid.link/20261119-ks-ci-long-test-hang-fix-v2-1-37011c08380d@gmail.com

Changes in v2:
- Corrected commit messages as per Patrick's suggestions
- Tweaked the shell function comment to avoid mentioning 'prove --jobs'
- Made the owner and waiting variables local within acquire_expensive_lock_
- Link to v1: https://patch.msgid.link/20261119-ks-ci-long-test-hang-fix-v1-1-45c2fff6d9f0@gmail.com

Range-diff vs. v5:
1:  f637499efd ! 1:  14094a792c test-lib: run EXPENSIVE tests one at a time
    @@ t/t0000-basic.sh: test_expect_success 'subtest: lazy prereqs do not turn off tra
     +  > # passed all 1 test(s)
     +  > 1..1
     +  EOF_OUT
    -+  > # removing stale EXPENSIVE lock left by PID $pid
    ++  > # removed stale EXPENSIVE lock left by PID $pid
     +  EOF_ERR
     +  test_path_is_missing expensive-lock-dead/test-results/expensive.lock
     +'
    @@ t/t0000-basic.sh: test_expect_success 'subtest: lazy prereqs do not turn off tra
     +  > # passed all 1 test(s)
     +  > 1..1
     +  EOF_OUT
    -+  > # removing stale EXPENSIVE lock left by PID $pid
    ++  > # removed stale EXPENSIVE lock left by PID $pid
     +  EOF_ERR
     +  test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
     +'
    @@ t/test-lib.sh: test_missing_prereq=
      
      test_external_has_tap=0
      
    -+# Remove the lock only if it still names $1 as its owner, so that
    -+# a lock someone else has just taken is left alone.
     +remove_expensive_lock_owned_by_ () {
     +  test "$(cat "$expensive_lock_" 2>/dev/null)" = "$1" &&
     +  rm -f "$expensive_lock_"
    @@ t/test-lib.sh: fail_117 () {
     +                  # Another waiter may have taken it over since we
     +                  # looked, so only remove it if it is still the same.
     +                  #
    -+                  # Rarely, after a holder is killed, two waiters can
    -+                  # both get past this check and run together.
    ++                  # In some scenarios, after a holder is killed, two waiters
    ++                  # can both get past this check and run together.
     +                  if remove_expensive_lock_owned_by_ "$owner"
     +                  then
    -+                          echo >&2 "# removing stale EXPENSIVE lock left by PID $owner"
    ++                          echo >&2 "# removed stale EXPENSIVE lock left by PID $owner"
     +                  fi
     +                  continue
     +          fi
---
 t/README         |  8 ++++-
 t/t0000-basic.sh | 57 ++++++++++++++++++++++++++++++++
 t/test-lib.sh    | 99 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/t/README b/t/README
index fd7e8504b5..824783acfa 100644
--- a/t/README
+++ b/t/README
@@ -117,7 +117,13 @@ appropriately before running "make". Short options can be bundled, i.e.
 -l::
 --long-tests::
 	This causes additional long-running tests to be run (where
-	available), for more exhaustive testing.
+	available), for more exhaustive testing. These tests can use a
+	lot of memory, so only one of them runs at a time, even
+	when several test scripts run in parallel (e.g. "prove --jobs").
+	They take turns through a lock file, "expensive.lock" in the
+	test-results directory. A lock left behind by a killed test
+	script is cleared by the next one that needs it. If the lock
+	cannot be created at all, the test runs anyway.
 
 -r::
 --run=<test-selector>::
diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
index 7bd1f4e7b7..adc22efe17 100755
--- a/t/t0000-basic.sh
+++ b/t/t0000-basic.sh
@@ -746,6 +746,63 @@ test_expect_success 'subtest: lazy prereqs do not turn off tracing' '
 	test_grep "echo trace" lazy-prereq-and-tracing/err
 '
 
+test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
+	write_sub_test_lib_test expensive-lock-dead <<-\EOF &&
+	test_expect_success EXPENSIVE "holds the lock" "
+		echo $$ >expect &&
+		test_cmp expect \"$TEST_RESULTS_DIR/expensive.lock\"
+	"
+	test_done
+	EOF
+	mkdir expensive-lock-dead/test-results &&
+	pid=$(sh -c "echo \$\$") &&
+	echo $pid >expensive-lock-dead/test-results/expensive.lock &&
+	run_sub_test_lib_test expensive-lock-dead --long &&
+	check_sub_test_lib_test_err expensive-lock-dead \
+		<<-\EOF_OUT 3<<-EOF_ERR &&
+	> ok 1 - holds the lock
+	> # passed all 1 test(s)
+	> 1..1
+	EOF_OUT
+	> # removed stale EXPENSIVE lock left by PID $pid
+	EOF_ERR
+	test_path_is_missing expensive-lock-dead/test-results/expensive.lock
+'
+
+test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
+	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
+	mkdir -p "$TEST_RESULTS_DIR" &&
+	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
+	echo $$ >"$TEST_RESULTS_DIR/pid"
+	test_expect_success EXPENSIVE "takes the lock" "true"
+	test_done
+	EOF
+	run_sub_test_lib_test expensive-lock-own-pid --long &&
+	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
+	check_sub_test_lib_test_err expensive-lock-own-pid \
+		<<-\EOF_OUT 3<<-EOF_ERR &&
+	> ok 1 - takes the lock
+	> # passed all 1 test(s)
+	> 1..1
+	EOF_OUT
+	> # removed stale EXPENSIVE lock left by PID $pid
+	EOF_ERR
+	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
+'
+
+test_expect_success 'subtest: EXPENSIVE lock is released when exiting mid-test' '
+	write_sub_test_lib_test expensive-lock-exit <<-\EOF &&
+	test_expect_success EXPENSIVE "exits holding the lock" "
+		test_path_is_file \"$TEST_RESULTS_DIR/expensive.lock\" &&
+		exit 1
+	"
+	test_done
+	EOF
+	run_sub_test_lib_test_err expensive-lock-exit --long &&
+	test_grep "FATAL: Unexpected exit" expensive-lock-exit/out &&
+	test_path_is_missing expensive-lock-exit/test-results/expensive.lock
+'
+
 test_expect_success 'subtest: tests clean up after themselves' '
 	write_and_run_sub_test_lib_test cleanup <<-\EOF &&
 	clean=no
diff --git a/t/test-lib.sh b/t/test-lib.sh
index c56654b7c5..96b0498272 100644
--- a/t/test-lib.sh
+++ b/t/test-lib.sh
@@ -778,12 +778,28 @@ test_missing_prereq=
 
 test_external_has_tap=0
 
+remove_expensive_lock_owned_by_ () {
+	test "$(cat "$expensive_lock_" 2>/dev/null)" = "$1" &&
+	rm -f "$expensive_lock_"
+}
+
+# This function takes care of cleaning up the lock we
+# acquire in acquire_expensive_lock_. It is defined
+# up here as we refer to it in die().
+release_expensive_lock_ () {
+	test -n "$have_expensive_lock_" || return 0
+	remove_expensive_lock_owned_by_ $$
+	have_expensive_lock_=
+}
+
 die () {
 	code=$?
 	# This is responsible for running the atexit commands even when a
 	# test script run with '--immediate' fails, or when the user hits
 	# ctrl-C, i.e. when 'test_done' is not invoked at all.
 	test_atexit_handler || code=$?
+	release_expensive_lock_
+	test -z "$expensive_lock_" || rm -f "$expensive_lock_.$$"
 	if test -n "$GIT_EXIT_OK"
 	then
 		exit $code
@@ -1089,6 +1105,82 @@ fail_117 () {
 	return 117
 }
 
+# EXPENSIVE tests may need many gigabytes of memory, so two of them
+# running at the same time can exhaust the machine.
+#
+# Allow only one at a time across all test scripts that share
+# this TEST_OUTPUT_DIRECTORY.
+expensive_lock_="$TEST_RESULTS_DIR/expensive.lock"
+have_expensive_lock_=
+
+expensive_lock_unavailable_ () {
+	echo >&2 "# cannot take the EXPENSIVE lock, running anyway"
+	rm -f "$expensive_lock_.$$"
+}
+
+acquire_expensive_lock_ () {
+	local owner waited= tmp="$expensive_lock_.$$" misses=0
+
+	mkdir -p "$TEST_RESULTS_DIR" ||
+	{ expensive_lock_unavailable_; return 0; }
+
+	# The lock is a hard link to a file that already holds our PID, so
+	# it never exists without its owner recorded in it. Remove any
+	# $tmp left by a dead process with our PID first: it may still be
+	# linked to that process's lock, which writing to it would empty.
+	rm -f "$tmp"
+	echo $$ >"$tmp" ||
+	{ expensive_lock_unavailable_; return 0; }
+
+	while ! ln "$tmp" "$expensive_lock_" 2>/dev/null
+	do
+		if ! test -f "$expensive_lock_"
+		then
+			# Nobody holds the lock, yet we cannot create it (no
+			# hard links, disk full, ...). Retry in case it was
+			# just released, then run anyway rather than wait
+			# forever.
+			misses=$((misses + 1))
+			test $misses -lt 3 && continue
+			expensive_lock_unavailable_
+			return 0
+		fi
+
+		misses=0
+
+		owner=$(cat "$expensive_lock_" 2>/dev/null)
+		# A lock carrying our own PID was left by a dead holder whose
+		# PID we were given again; we know we do not hold it.
+		if test -n "$owner" &&
+		   { test "$owner" = $$ || ! kill -0 "$owner" 2>/dev/null; }
+		then
+			# The holder was killed without releasing the lock.
+			#
+			# Another waiter may have taken it over since we
+			# looked, so only remove it if it is still the same.
+			#
+			# In some scenarios, after a holder is killed, two waiters
+			# can both get past this check and run together.
+			if remove_expensive_lock_owned_by_ "$owner"
+			then
+				echo >&2 "# removed stale EXPENSIVE lock left by PID $owner"
+			fi
+			continue
+		fi
+
+		if test -z "$waited"
+		then
+			echo >&2 "# waiting for EXPENSIVE lock held by PID $owner"
+			waited=t
+		fi
+
+		sleep 1
+	done
+
+	have_expensive_lock_=t
+	rm -f "$tmp"
+}
+
 test_run_ () {
 	test_cleanup=:
 	expecting_failure=$2
@@ -1103,6 +1195,12 @@ test_run_ () {
 		fi
 	fi
 
+	case ",$test_prereq," in
+	*,EXPENSIVE,*)
+		acquire_expensive_lock_
+		;;
+	esac
+
 	setup_malloc_check
 	test_eval_ "$1"
 	eval_ret=$?
@@ -1115,6 +1213,7 @@ test_run_ () {
 		test_eval_ "$test_cleanup"
 		teardown_malloc_check
 	fi
+	release_expensive_lock_
 	if test "$verbose" = "t" && test -n "$HARNESS_ACTIVE"
 	then
 		echo ""

---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261117-ks-ci-long-test-hang-fix-008e72fd40c6

