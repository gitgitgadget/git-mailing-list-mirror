Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616022;
	b=QQfQhGvzkARHJmdkkdn8l/esKC7Gum9B9pH1R8jXMaKYDp1teA3PCzyv1nNE9p+KWTCX
	 AUC9JyiY3VbB7S3rgqfcw0yVB2FSzxrvb4OW64ySdaynts57drsG0yMhUxQ2X3ws97Un+
	 t3IZQqh95J2e1gcQIZGmz8Xpf+osVBWKESZ6W3My/xByCfAD4WhTnBuZBN/hOyRumuIq5
	 HutfdOcpek3cQTGG0VKTy4aOL/crlY4GEAaV1D3fskc8NUQS/46sGjwHPlQlA5iLbnzUh
	 o5n/ZGeeVihkunfRgccC0y9dzWWxnZtGPY6K4TNlEDXbt95Vg9jJwfM4qkQlW08sVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=7QS2ct/0SpHDjwbdlbhjV65XsJf6ZNC8yL3xx/ejusk=;
	b=MGi5xfiTjBLRE7/1s89iLJbERLuanQJhZgMI3Mm2qoWO4mPJSYfMvf/bCuoQh3kIDROt
	 X77pXsF7A2uQsmoA6XT/4LOHv1sYTpcTUBqUV9rZFaMAimsu7sYnOVQejwbY22fe+uT+Y
	 piUkGSHbKmyhPzr4IZqjRbGjeUUeaGtl8i5WYSWtidSzBztCHtsaa3uP8HyVgaTMuTIsW
	 A/tjWyt7PXnTM0liiOJGDSE7xJPuvYZUC7Dniu3Ji0vqQIaZnz5i5uhAi5YrnEsUEtnjJ
	 9x7DXf1s6UghqkK0+IJ9g9T7ZZ8WnkxnD+6mpUD4ZCAiMBQPJby0/KReXVBy5o88IeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mvyf5Zdz;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41AE606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 04:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mvyf5Zdz
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71b30ed75a1so1581591eaf.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 20:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796616021; x=1797220821; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7QS2ct/0SpHDjwbdlbhjV65XsJf6ZNC8yL3xx/ejusk=;
        b=Mvyf5ZdzWq2/s0YefBK9k4BhLAMfFGzYQbfayBykYdO8Ze2Wwx5xW1xBBmiVPr0t5K
         DqstC4O72+uwOTypp/RRhgcpTukf4UI3VEfxPQ+ErJO47w6X5HoKOSdT7nBUIM3n+Sua
         egmbmAIQ0v5NtWv+X5q16r3jRORjZ7Ehlcsm2+lMaqpT+nOaQD5fVQjrJSOkYIS7PUNk
         HDv1cqhwK6tR+EJz+DDARgCU8tF/X0kBlXluy8hVX6TfFlSZGWGRdzGdlHR1QSw/ln0k
         MAL5i7DAvn4mkoLpuBiph66gQ1k80VMF6zS2Krj8XoI23VwSZSdl0qDZp40vHA3T54D5
         H+4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796616021; x=1797220821;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QS2ct/0SpHDjwbdlbhjV65XsJf6ZNC8yL3xx/ejusk=;
        b=qjST9Om+Ll85cPEDYWY1Jddu0kjkDRBOD4lQiq4NPi9gTUfOv6wYpuEqKS8mAGZHun
         +LGIcVho53x0r0rliIiwYAAOsxlmsWXx7qAJELUWUUbiAgHlVMyqaQSYLP1Ulb/HqV6S
         iK9pCaAOOH9ZX0vtEmBlQTeWkRhY4v0RbiC6VkJqM/8jYmQpw112n6o+BMcKw3s1xczY
         XKE2gYayRy09DY34gBG/MsV8sNgZeFU5qkNbkZcoW4nEtqKRBVSsp7XqqZYWM9o55FTL
         D1t/TcaIilImX+LDhFaC0bFO6SZcyJAHfS9EWIy3AZz4l/Gt/Qff3xAJyuyeXeG6hmmR
         TIiQ==
X-Gm-Message-State: APuU4Z8Vuj607XYdaMISmOo2tdhr2nh+JhsACa8hfxwqfGrnZaFDH2Pp
	+xTRmSCaU+LeTKpX9Yb5paZZw5KaTDTtDnW/ETSPTzY0pB7VqRLrIduGfX5Rtg==
X-Gm-Gg: AZFdTZd6KdP8JiuDbaEmfvR6lpWWynsHuH7gEwQnl1/iF/8Dml01F5k4rAwNBNZhpJL
	jdx7KKmjeeClT0r8icPViQnfsQa4Y4qiO/i3r9LS5A8MOG0whxITH8LYguexmZePteKfkP3Lr1c
	4d6D+LL6rNi09XEtlEZmjArtZ0cbZ050GB9LFE7ahlatlFH2VqFXQBHfFHDnhCZ5P89pgmbqUrq
	VWazIH3PdeTGyC3o1GVZY3dILzh7NR923oPNUZWyQzka4H7WhFdsWZQCAnbAGys5pDQrxxACxsv
	P6Mczn0MjaEYujD5VECG2mS1eLm6yZaVEvg7D6dZNZHcMAkuTjdWzuMuwEAAQgcO0O9HxSRn0zk
	LUCirV35iIqYFzPnfA8x2W4NBjkxiSyz0q15pCixEaBGP5vKiddSMjZMAHmn3FcvC0+p6nFGhBY
	T0OKOR+/My57neRYIn7SWoTMwa3zk+QoVndY/hFzgCd8gzbAgW/ZEf47yLjRc+qFJWN8pHXwwoT
	rhS72Hl3JJ4zdihCg1jqwNEbbHoAdmEuwhGINsrRVPKOqUDnJGVSG/NO+WY5d6Ry+AE9S8BwZfj
	H1S4Pl/vWya7MI4HWQ15JHmyFlUN5X0x
X-Received: by 2002:a05:6820:c5c8:20b0:71b:cfa4:c1ca with SMTP id 006d021491bc7-71bf20a6559mr5473216eaf.56.1796616020541;
        Sun, 06 Dec 2026 20:00:20 -0800 (PST)
Received: from [127.0.0.1] ([132.196.32.74])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef100275sm8245052eaf.6.2026.12.06.20.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:00:18 -0800 (PST)
Message-Id: <pull.2337.v3.git.1796616017202.gitgitgadget@gmail.com>
In-Reply-To: <pull.2337.git.1795701443098.gitgitgadget@gmail.com>
References: <pull.2337.git.1795701443098.gitgitgadget@gmail.com>
From: "blanet via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 04:00:17 +0000
Subject: [PATCH v3] read-cache: hash the shared index even with index.skipHash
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
Cc: Junio C Hamano <gitster@pobox.com>,
    blanet <bupt_xingxin@163.com>,
    Xing Xin <xingxin.xx@bytedance.com>

From: Xing Xin <xingxin.xx@bytedance.com>

The shared index of a split index is named after its trailing hash,
which the split index records in its "link" extension to find it.
Since ee1f0c242e (read-cache: add index.skipHash config option,
2023-01-06), do_write_index() skips that hash for the shared index
too, so with index.skipHash and core.splitIndex both set, the shared
index is written as "sharedindex.<null OID>" and the split index
records a null OID as its base. Reading the index back, a null base
means there is no shared index: the entries that were moved there are
lost, "git ls-files" no longer shows them and "git status" reports
them as deleted and untracked. With fsmonitor, it can hit a BUG() in
fsmonitor.c instead, when the fsmonitor bitmap refers to more entries
than the index has.

Scalar has enabled index.skipHash since 05f28e4b3c (scalar: use
index.skipHash=true for performance, 2025-12-12), and
feature.manyFiles implies it. The tests that ran into this under
GIT_TEST_SPLIT_INDEX unset that variable instead, in 05f28e4b3c, in
7cce609e08 (t9210, t9211: disable GIT_TEST_SPLIT_INDEX for scalar
clone tests, 2026-04-15), and in 6b6d1d56eb (read-cache: verify
skipHash index by stat data, 2026-10-22) and a644ad5f34 (status: lock
the index only to write it, 2026-10-22).

Let the callers of do_write_index() decide whether to skip the hash,
and always compute it for the shared index, so that the two settings
no longer conflict.

This gives up index.skipHash on the file where skipping the hash would
save the most per write, as the shared index holds nearly all the
entries. But what index.skipHash saves is the hashing done on each
write, and the split index is designed to make writing a shared index
rare: once there is one, a new one is written only when more than
splitIndex.maxPercentChange of the entries (20% by default) are not
in it. The frequent writes are of the split index, which holds the
entries added or changed since the shared index was written, as well
as all the extensions, and still skips the hash.

With both settings, .git/index thus ends in a null trailer and the
shared index in a real one. Each file is checked on its own, so the
mix confuses neither of the two users of the trailer:

 - To detect a concurrent update before writing the index back,
   verify_index_from() looks only at .git/index. do_read_index()
   records its null trailer in istate->oid and its stat data in
   istate->file_stat, while the shared index is read into the separate
   istate->split_index->base, from which merge_base_index() only
   copies the cache entries. So the stat data is compared, as for any
   index written with index.skipHash, and that notices every update,
   with or without a new shared index, as each one ends by renaming a
   new .git/index into place.

 - "git fsck" has do_read_index() verify the checksum of both files:
   verify_hdr() accepts the null trailer of .git/index and verifies
   the hash of the shared index, so a corrupt shared index is still
   reported.

Document this under index.skipHash, add a test, and drop the
workarounds, as those tests now pass with GIT_TEST_SPLIT_INDEX. Among
them, the two index.skipHash=true tests in t7508 now cover the
detection of concurrent updates with a split index as well.

Signed-off-by: Xing Xin <xingxin.xx@bytedance.com>
---
    read-cache: hash the shared index even with index.skipHash
    
    Changes since v2:
    
     * Record in the log message how the detection of concurrent updates and
       "git fsck" behave when .git/index has a null trailer and the shared
       index a real one, as discussed in the review.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2337%2Fblanet%2Fxx%2Fsplit-index-skip-hash-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2337/blanet/xx/split-index-skip-hash-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2337

Range-diff vs v2:

 1:  16091375ca ! 1:  a67f1ec39e read-cache: hash the shared index even with index.skipHash
     @@ Commit message
          entries added or changed since the shared index was written, as well
          as all the extensions, and still skips the hash.
      
     +    With both settings, .git/index thus ends in a null trailer and the
     +    shared index in a real one. Each file is checked on its own, so the
     +    mix confuses neither of the two users of the trailer:
     +
     +     - To detect a concurrent update before writing the index back,
     +       verify_index_from() looks only at .git/index. do_read_index()
     +       records its null trailer in istate->oid and its stat data in
     +       istate->file_stat, while the shared index is read into the separate
     +       istate->split_index->base, from which merge_base_index() only
     +       copies the cache entries. So the stat data is compared, as for any
     +       index written with index.skipHash, and that notices every update,
     +       with or without a new shared index, as each one ends by renaming a
     +       new .git/index into place.
     +
     +     - "git fsck" has do_read_index() verify the checksum of both files:
     +       verify_hdr() accepts the null trailer of .git/index and verifies
     +       the hash of the shared index, so a corrupt shared index is still
     +       reported.
     +
          Document this under index.skipHash, add a test, and drop the
     -    workarounds, as those tests now pass with GIT_TEST_SPLIT_INDEX.
     +    workarounds, as those tests now pass with GIT_TEST_SPLIT_INDEX. Among
     +    them, the two index.skipHash=true tests in t7508 now cover the
     +    detection of concurrent updates with a split index as well.
      
          Signed-off-by: Xing Xin <xingxin.xx@bytedance.com>
      


 Documentation/config/index.adoc |  5 +++++
 read-cache.c                    | 18 ++++++++++++------
 t/t1700-split-index.sh          | 23 +++++++++++++++++++++++
 t/t7508-status.sh               | 10 ----------
 t/t9210-scalar.sh               | 10 ----------
 t/t9211-scalar-clone.sh         |  5 -----
 6 files changed, 40 insertions(+), 31 deletions(-)

diff --git a/Documentation/config/index.adoc b/Documentation/config/index.adoc
index a23be914e3..08620846b5 100644
--- a/Documentation/config/index.adoc
+++ b/Documentation/config/index.adoc
@@ -43,6 +43,11 @@ index.skipHash::
 	checksum, write a trailing set of bytes with value zero, indicating
 	that the computation was skipped.
 +
+With a split index (see `core.splitIndex`), only the split index, which
+is written on every index update, skips the hash. The shared index is
+still hashed, as it is named after its hash, but it is rewritten only
+when too many entries are not in it (see `splitIndex.maxPercentChange`).
++
 If you enable `index.skipHash`, then Git clients older than 2.13.0 will
 refuse to parse the index and Git clients older than 2.40.0 will report an
 error during `git fsck`.
diff --git a/read-cache.c b/read-cache.c
index 595497d14c..a734943c97 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -2878,7 +2878,8 @@ enum write_extensions {
  * rely on it.
  */
 static int do_write_index(struct index_state *istate, struct tempfile *tempfile,
-			  enum write_extensions write_extensions, unsigned flags)
+			  enum write_extensions write_extensions, unsigned flags,
+			  int skip_hash)
 {
 	uint64_t start = getnanotime();
 	struct hashfile *f;
@@ -2900,9 +2901,7 @@ static int do_write_index(struct index_state *istate, struct tempfile *tempfile,
 	int nr, nr_threads, ret;
 
 	f = hashfd(the_repository->hash_algo, tempfile->fd, tempfile->filename.buf);
-
-	prepare_repo_settings(r);
-	f->skip_hash = r->settings.index_skip_hash;
+	f->skip_hash = skip_hash;
 
 	for (i = removed = extended = 0; i < entries; i++) {
 		if (cache[i]->ce_flags & CE_REMOVE)
@@ -3224,9 +3223,11 @@ static int do_write_locked_index(struct index_state *istate,
 		return ret;
 	}
 
+	prepare_repo_settings(istate->repo);
 	trace2_region_enter_printf("index", "do_write_index", istate->repo,
 				   "%s", get_lock_file_path(lock));
-	ret = do_write_index(istate, lock->tempfile, write_extensions, flags);
+	ret = do_write_index(istate, lock->tempfile, write_extensions, flags,
+			     istate->repo->settings.index_skip_hash);
 	trace2_region_leave_printf("index", "do_write_index", istate->repo,
 				   "%s", get_lock_file_path(lock));
 
@@ -3339,9 +3340,14 @@ static int write_shared_index(struct index_state *istate,
 	move_cache_to_base_index(istate);
 	convert_to_sparse(istate, 0);
 
+	/*
+	 * The shared index is named after its trailing hash, which the
+	 * split index records to find it: compute it even with
+	 * index.skipHash.
+	 */
 	trace2_region_enter_printf("index", "shared/do_write_index",
 				   the_repository, "%s", get_tempfile_path(*temp));
-	ret = do_write_index(si->base, *temp, WRITE_NO_EXTENSION, flags);
+	ret = do_write_index(si->base, *temp, WRITE_NO_EXTENSION, flags, 0);
 	trace2_region_leave_printf("index", "shared/do_write_index",
 				   the_repository, "%s", get_tempfile_path(*temp));
 
diff --git a/t/t1700-split-index.sh b/t/t1700-split-index.sh
index 887e72a5fa..86eae9eb1d 100755
--- a/t/t1700-split-index.sh
+++ b/t/t1700-split-index.sh
@@ -544,4 +544,27 @@ test_expect_success 'GIT_TEST_SPLIT_INDEX works' '
 	)
 '
 
+test_expect_success 'shared index is hashed even with index.skipHash' '
+	git init skip-hash &&
+	(
+		cd skip-hash &&
+		git config core.splitIndex true &&
+		git config index.skipHash true &&
+		test_commit one &&
+		test_commit two &&
+
+		test-tool dump-split-index .git/index >dump &&
+		echo "own $ZERO_OID" >expect &&
+		grep "^own " dump >actual &&
+		test_cmp expect actual &&
+		base=$(sed -n "s/^base //p" dump) &&
+		test "$base" != "$ZERO_OID" &&
+		test_path_is_file .git/sharedindex.$base &&
+
+		git ls-files >actual &&
+		test_write_lines one.t two.t >expect &&
+		test_cmp expect actual
+	)
+'
+
 test_done
diff --git a/t/t7508-status.sh b/t/t7508-status.sh
index e10c961268..dde5dd1020 100755
--- a/t/t7508-status.sh
+++ b/t/t7508-status.sh
@@ -1691,11 +1691,6 @@ do
 		git init update-after-read &&
 		(
 			cd update-after-read &&
-			if test $skip_hash = true
-			then
-				# index.skipHash does not work with a split index.
-				sane_unset GIT_TEST_SPLIT_INDEX
-			fi &&
 			git config index.skipHash $skip_hash &&
 			test_commit base &&
 			write_script .git/fsmonitor-hook <<-\EOF &&
@@ -1769,11 +1764,6 @@ do
 	test_expect_success "status refresh does not overwrite an index update made while collecting (index.skipHash=$skip_hash)" '
 		test_when_finished "rm -rf refresh-while-collecting" &&
 		(
-			if test $skip_hash = true
-			then
-				# index.skipHash does not work with a split index.
-				sane_unset GIT_TEST_SPLIT_INDEX
-			fi &&
 			setup_index_update_during_collection refresh-while-collecting &&
 			cd refresh-while-collecting &&
 			git config index.skipHash $skip_hash &&
diff --git a/t/t9210-scalar.sh b/t/t9210-scalar.sh
index 137765d3b8..32ad85c577 100755
--- a/t/t9210-scalar.sh
+++ b/t/t9210-scalar.sh
@@ -152,10 +152,6 @@ test_expect_success 'set up repository to clone' '
 '
 
 test_expect_success 'scalar clone' '
-	# index.skipHash (Scalar default) and GIT_TEST_SPLIT_INDEX are
-	# incompatible: the shared index gets a null OID and fails to
-	# load on re-read.
-	sane_unset GIT_TEST_SPLIT_INDEX &&
 	second=$(git rev-parse --verify second:second.t) &&
 	scalar clone "file://$(pwd)" cloned --single-branch &&
 	(
@@ -186,7 +182,6 @@ test_expect_success 'scalar clone' '
 '
 
 test_expect_success 'scalar clone --no-... opts' '
-	sane_unset GIT_TEST_SPLIT_INDEX &&
 	# Note: redirect stderr always to avoid having a verbose test
 	# run result in a difference in the --[no-]progress option.
 	GIT_TRACE2_EVENT="$(pwd)/no-opt-trace" scalar clone \
@@ -251,10 +246,6 @@ test_expect_success 'scalar reconfigure --all with includeIf.onbranch' '
 '
 
 test_expect_success 'scalar reconfigure --all with detached HEADs' '
-	# This test demonstrates an issue with index.skipHash=true and
-	# this test variable for the split index. Disable the test variable.
-	sane_unset GIT_TEST_SPLIT_INDEX &&
-
 	repos="two three four" &&
 	for num in $repos
 	do
@@ -317,7 +308,6 @@ test_expect_success '`scalar [...] <dir>` errors out when dir is missing' '
 
 SQ="'"
 test_expect_success UNZIP 'scalar diagnose' '
-	sane_unset GIT_TEST_SPLIT_INDEX &&
 	scalar clone "file://$(pwd)" cloned --single-branch &&
 	git repack &&
 	echo "$(pwd)/.git/objects/" >>cloned/src/.git/objects/info/alternates &&
diff --git a/t/t9211-scalar-clone.sh b/t/t9211-scalar-clone.sh
index 002d6ecdc1..110985f58d 100755
--- a/t/t9211-scalar-clone.sh
+++ b/t/t9211-scalar-clone.sh
@@ -8,11 +8,6 @@ test_description='test the `scalar clone` subcommand'
 GIT_TEST_MAINT_SCHEDULER="crontab:test-tool crontab cron.txt,launchctl:true,schtasks:true"
 export GIT_TEST_MAINT_SCHEDULER
 
-# index.skipHash (Scalar default) and GIT_TEST_SPLIT_INDEX are
-# incompatible: the shared index gets a null OID and fails to
-# load on re-read.  Every test here uses scalar clone.
-sane_unset GIT_TEST_SPLIT_INDEX
-
 test_expect_success 'set up repository to clone' '
 	rm -rf .git &&
 	git init to-clone &&

base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
-- 
gitgitgadget
