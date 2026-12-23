Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036662;
	b=scNSoZ59PaDVKL6jIJ7t1cAz06JllwyKqTBGKgVaxnNznjQ1zbNXMmR8Y1n85+chgPNH
	 ksDU3YMUJ32K+CMsUhDGVp4AzqDZU5Qk4RKLfnXBoz3b3l7TVBN4EG2RiM98Ku/O/xULN
	 f07//cXyTHsGr19VIXxVQdJZKq7iXLPlxJXu4VAmDOIoFsBraLgom3SoDgNqyvPqsvwty
	 3z0InhJXiaYgVviAEienBHTXW8DHamjVKVyWTbhY/zny9niaxFUnUneM1JrKOpzUV4+Hd
	 Ly6bUG+Vsi9N7+zs4CHSK74lNO+Mi2tS/X7H85PJb9fL9JY8qB6wX3ouwIs1YvaNXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036662;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Spampanel-Class;
	bh=BAKFKisbVLC5Sf1v9flo7/YeFZCojlXxcU+R16cKuaI=;
	b=hUDJOU4jtnjLDbR6+WVkDQl3l1qLx6uCfEnrs9Q35pvDjUaKokyPb3HCuLqJTyjoGskx
	 IRl6QaBhIWh0YOZKImw0+5ngnSSlpxe+jN88Aqww2taW2ryESxA5hxqTVI2j5S3s48YbH
	 cyeinVblYkhCDvaWUPRK7XAZXtx3fphx70KgjOYwzHT2LtumBINaKQxa3vd1rLZhdOi+0
	 BQnijzHZq4m9nuol/sELV8B/ucfmPCfEdWGkfRr1mSgL3/X6GqlYrk/062dtyVaaZpshd
	 P+z55V2aXU+Fj6070rJBqd5JV/ffUYkQbByGOjHrqVPQvs4d7yDGhuzJB4axquRE7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=JRl3VhPt;
	arc=none smtp.remote-ip=185.233.34.146
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AF1606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AF1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=JRl3VhPt
Received: from smtp.soverin.net (c03cst-smtp-sov01.int.sover.in [10.103.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy0TDVzDd0
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 4jvZMx5T6dzVQd;
	Wed, 23 Dec 2026 14:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036653;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BAKFKisbVLC5Sf1v9flo7/YeFZCojlXxcU+R16cKuaI=;
	b=JRl3VhPtPXWBBIWmwzIchGX11Zngrt1aRg5nncCQ+2ewo55nPFUlhxYzzw3D+j0NT9CJCo
	8WHXPhAIdhLvhlw63x3wgb8mH2DI1ss5htRG1wbKte6z90rv0GRZseHTCodjNd13SCTBv3
	H+zdTmdqWm3mDM2b2Q8folBwECakuZuIUQuXt9f76r7XMwh4MxXzc6zyAugQ6XYxC57uu7
	5NMXlW+ftVwZAONDMNmvoDQ+47YwWB9a+odd9q3zEDZxKMxo7rdSsh4QP418YgAG0VI4Zf
	ci58icPH+lc7gdBEdX8XsvgLFZKuXEBz46IMe7kpIW9aWDGlR8DjdabrEF/rjg==
X-CM-Envelope: MS4xfOvT7lSvu42HaJZNmc4+BtH0Rxw2S8KrxQO4rudbjpoJFwy+1no9CmXWPcWe24TQlM1z/kfDqwVaNBXbe8QM1VCzJeBRoAA0oKNn0ODTBbIuUfulsmJ7 K/mrtXwcaCUXJa0WehyKP7T8679OZBoOh8JodzpAthsdnSNPiOX1c1nha12dA82QTvxEYRTWRSYgwwUhreY0OJUm4QqSxcjx8Wqt3nH43w2puYMpYIUdxglE Y4p2/0+BxengbGug3+CABxhAq6m4u2EtpCdvkDXP9HfjKk9W1+6rlJYwkcZFlaborv0Dze1j2Ha9wXWbmWydIQ==
X-Soverin-Id: 01a2a356-03c8-7676-8111-3a5e1496f7f4
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 2CB521800053;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Subject: [PATCH v3 00/20] t9300: group and move tests to other files
Date: Wed, 23 Dec 2026 15:37:26 +0100
Message-Id: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOyw6CMBBFf4V0bU0fQdGV/2Fc9DFAVSjp1EZD+
 HcLumDD8iR3zpmRIAQHSM7FSAIkh873GeSuIKZVfQPU2cxEMHHgnAn66GmtMFLXDT5EGgEjUk6
 ZtFAeOeNGapKPhwC1ey/i6+3H+NJ3MHG2zYvWYfThs5QTn3f/CGdbkZQ71Gp7AiiZUAouTafcc
 298R+ZIEmvN5q9JZI2ujFRMaXGEaq2ZpukLOokCchUBAAA=
X-Change-ID: 20261102-kn-fast-import-tests-1-03de57101c3b
In-Reply-To: <20261110-kn-fast-import-tests-1-v1-0-dbd9ee502aae@gmail.com>
References: <20261110-kn-fast-import-tests-1-v1-0-dbd9ee502aae@gmail.com>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

While reading the git-fast-import(1) code, I stumbled upon t9300. The
test file is around 4000 LoC and each test has some dependency on the
state setup by previous tests.

This long series unwinds some of these tests and moves them into
new/existing tests based on what they exercise. This leaves t9300 in a
better state. I think we can do more here, but I decided to stop before
this series got even longer. Based on the reception of this series, I
will follow up with more cleanups.

Also, we could squash some of the commits together. But I found them
easier to read through this way.

---
Changes in v3:
- Rebase on top of the latest master, since I was on vacation and had
  asked the topic to be dropped.
- Reset the author to my new email ID.
- Small fixes to the commit message.
- Link to v2: https://patch.msgid.link/20261112-kn-fast-import-tests-1-v2-0-b8c3a0ab27e8@gmail.com

Changes in v2:
- Rebased on top master: 1891de46f7 (Sync with Git 2.56.1, 2026-11-09)
- Merged in and resolved conflicts from the topics in next:
  - cc/early-scan-options
  - tj/drop-no-parseopt
- Did some small cleanups
- Link to v1: https://patch.msgid.link/20261110-kn-fast-import-tests-1-v1-0-dbd9ee502aae@gmail.com

---
Karthik Nayak (20):
      t9300: move 'fastimport.unpackLimit' to the required test
      t9300: make the series B tests self-contained
      t9300: make the series T tests self-contained
      t9300: make the series S tests self-contained
      t9300: make the series V tests self-contained
      t9300: make the series Q tests self-contained
      t9300: make the series P tests self-contained
      t9300: make the series O tests self-contained
      t9300: make the big blob tests self-contained
      t9300: make the ref update tests self-contained
      t9300: make the date format tests self-contained
      t9300: make the pack edges test self-contained
      t9300: make the marks tests self-contained
      t9300: make the series Y tests self-contained
      t9300: make the cat-blob tests self-contained
      t9300: make the feature and option tests self-contained
      t9300: make the stream tests self-contained
      t9300: make the get-mark and encoding tests self-contained
      t9300: move self-contained tests into dedicated files
      t93xx: drop the series letter from the moved test names

 t/meson.build                     |    5 +
 t/t9300-fast-import.sh            | 2884 +------------------------------------
 t/t9301-fast-import-notes.sh      |  400 +++++
 t/t9304-fast-import-marks.sh      |  393 +++++
 t/t9307-fast-import-validation.sh | 1262 ++++++++++++++++
 t/t9308-fast-import-stream.sh     |  890 ++++++++++++
 t/t9309-fast-import-checkpoint.sh |  188 +++
 t/t9310-fast-import-submodule.sh  |  385 +++++
 t/t9311-fast-import-refs.sh       |  194 +++
 9 files changed, 3718 insertions(+), 2883 deletions(-)

Range-diff versus v2:

 1:  f90f4c437c !  1:  7a7969b9d2 t9300: move 'fastimport.unpackLimit' to the required test
    @@ Commit message
         tests of the following series, so set it with 'git config' and not with
         'test_config'.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: echo "$@"'
 2:  6163052406 !  2:  9dc734b11d t9300: make the series B tests self-contained
    @@ Commit message
         objects. They only passed because of the garbage collection in the
         cleanup of other tests. A new repository makes that unnecessary.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'A: export marks with large values' '
 3:  f20f5dc491 !  3:  7dc6561c2a t9300: make the series T tests self-contained
    @@ Commit message
         in a new repository instead. Run the branch tests in a new repository
         too.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_path_eol_quoted_fail 'ls (without dataref in commit)' 'ls ' path
 4:  01fce2c09f !  4:  53e20bb946 t9300: make the series S tests self-contained
    @@ Commit message
         commit which 'S: merge with garbage after mark must fail' needs. Create
         that commit in the merge test instead.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'R: --git-completion-helper-all does not read from stdin' '
 5:  3b23a50f4a !  5:  5096e92346 t9300: make the series V tests self-contained
    @@ Commit message
     
         'background_import_then_checkpoint()' registers a cleanup with
         'test_when_finished', which is not allowed in a subshell, so call it
    -    from the main shell.
    +    from the main shell. It also sets 'fi_pid' which
    +    'background_import_still_running' relies on, so keep
    +    'background_import_still_running' also out of the subshell.
     
         The 'no new objects' test needs the 'V' commit in a pack, because
         fast-import only detects duplicates against packs and not against loose
    @@ Commit message
         earlier test, so create the commit in the test with
         'fastimport.unpackLimit' set to 0.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: background_import_then_checkpoint () {
 6:  6e49b807b4 !  6:  3e781bc5e0 t9300: make the series Q tests self-contained
    @@ Commit message
         Similar to the previous commits, modify the tests in 'series Q' to make
         them independent of state from previous tests.
     
    -    The 'Q: verify' tests inspect the commits and notes written by 'Q:
    +    The 'Q: verify ...' tests inspect the commits and notes written by 'Q:
         commit notes', and use shell variables set by the preceding tests.
         Replace 'Q: commit notes' with a 'setup_notes_repo()' function, which
         creates a new repository, runs the import and sets those variables, so
    @@ Commit message
         Drop 'Q: verify pack', as other tests already verify the packs written
         by fast-import.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'P: fail on blob mark in gitlink' '
 7:  b8cefe3560 !  7:  fa1cef1021 t9300: make the series P tests self-contained
    @@ Commit message
         'verbatim SHA gitlinks' test. Use 'subuse1' from the setup instead, as
         these tests only check that the invalid gitlink is rejected.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'O: progress outputs as requested by input' '
 8:  c58fa74086 !  8:  349d8a1035 t9300: make the series O tests self-contained
    @@ Commit message
         Similar to the previous commits, modify the tests in 'series O' to make
         them independent of state from previous tests.
     
    -    The tests import on top of 'branch' and compare the result against the
    -    'N3' commit from series N. Import on top of a commit created by the new
    -    'setup_import_repo()' function instead, and compare the result against
    -    the same commit imported from a stream without comments and with blank
    -    lines, so that the whole commit is still checked and not just its tree.
    -    The function sets 'fastimport.unpackLimit' to 0, which 'O: blank lines
    -    not necessary after other commands' relies on.
    +    The tests build on top of series N and uses a branch and commit from it.
    +    Import on top of a commit created by the new 'setup_import_repo()'
    +    function instead, and compare the result against the same commit
    +    imported from a stream without comments and with blank lines, so that
    +    the whole commit is still checked and not just its tree. The function
    +    sets 'fastimport.unpackLimit' to 0, which 'O: blank lines not necessary
    +    after other commands' relies on.
     
         Drop the 'O: repack before next test' test, and repack in the test
         which relies on it.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: done
 9:  b3c17cee9e !  9:  85f9ecb0e5 t9300: make the big blob tests self-contained
    @@ Commit message
         written, and verify it with an inline loop in place of 'verify_packs()',
         which won't be available once the test is moved to another file.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'R: corrupt lines do not mess marks file' '
10:  43832ebe40 ! 10:  a51a281424 t9300: make the ref update tests self-contained
    @@ Commit message
         the 'F' and 'G' imports so that a pack is written, and verify it with an
         inline loop in place of 'verify_packs()'.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'E: verify commit' '
11:  21e621a44d ! 11:  e9b84f1116 t9300: make the date format tests self-contained
    @@ Commit message
         an earlier test, set it for the import so that a pack is written, and
         verify the pack with an inline loop in place of 'verify_packs()'.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'D: verify file6' '
12:  a93632f742 ! 12:  e19580381c t9300: make the pack edges test self-contained
    @@ Commit message
         'main' and t9302, where this test ends up, doesn't set
         'GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME'.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'H: verify file' '
13:  852afdad50 ! 13:  455f0ffc18 t9300: make the marks tests self-contained
    @@ Commit message
         Write the blob in the test itself. Also run 'A: export marks with large
         values' in its own repository.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'A: verify diff' '
14:  d23a42817b ! 14:  ed2e9e5640 t9300: make the series Y tests self-contained
    @@ Commit message
         submodules', so merge it into that test. Also clean up the
         repositories created by the tests.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: cat >Y-marks <<\Y_INPUT_END
15:  b334e4d1e3 ! 15:  1ed785f399 t9300: make the cat-blob tests self-contained
    @@ Commit message
         Similar to the previous commits, modify the cat-blog tests to make
         them independent of state from previous tests.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'R: cat-blob-fd must be a nonnegative integer' '
16:  aaf08def9a ! 16:  29475139a5 t9300: make the feature and option tests self-contained
    @@ Commit message
         check the 'feature' command and the command line options to make them
         independent of state from previous tests.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success 'Q: deny note on empty branch' '
17:  3ee03ef2b6 ! 17:  a3716501e0 t9300: make the stream tests self-contained
    @@ Commit message
         'fastimport.unpackLimit', as that was moved to the first test needing it
         by an earlier commit.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: echo "$@"'
18:  640f163c6e ! 18:  2f71959c7a t9300: make the get-mark and encoding tests self-contained
    @@ Commit message
         tests.
     
         The 'W' tests read the 'W-input' file written at the top level of the
    -    script, which is not in the new repository. Turn it into a 'w_input()'
    -    function which prints the stream.
    +    script, Turn it into a 'w_input()' function which prints the stream and
    +    use that throughout.
     
         'X: replace ref that becomes useless is removed' changes its working
         directory and doesn't change back, so the tests after it, run in that
         repository. Move the 'cd' into the subshell, and cleanup when the test
         completes.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9300-fast-import.sh ##
     @@ t/t9300-fast-import.sh: test_expect_success PIPE 'V: checkpoint updates tags after tag' '
19:  8e38fcc2b3 ! 19:  76ca1d37a1 t9300: move self-contained tests into dedicated files
    @@ Commit message
         they still depend on each other. The tests are moved without changes,
         which can be checked with 'git show --color-moved'.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/meson.build ##
     @@ t/meson.build: integration_tests = [
20:  5c5eaff596 ! 20:  891cfb5aa3 t93xx: drop the series letter from the moved test names
    @@ Commit message
         their series names. Since they don't hold any value outside of t9300,
         drop them.
     
    -    Signed-off-by: Karthik Nayak <karthik.188@gmail.com>
    +    Signed-off-by: Karthik Nayak <karthik@nayak.im>
     
      ## t/t9301-fast-import-notes.sh ##
     @@ t/t9301-fast-import-notes.sh: echo \"\$@\"" &&

---
base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
change-id: 20261102-kn-fast-import-tests-1-03de57101c3b


Thanks
- Karthik

