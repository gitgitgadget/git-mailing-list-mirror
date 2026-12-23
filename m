Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012198;
	b=m70+pFJlzcyITxQU1BKk2aj39zCz6SA9xEvPTjOBgQ+Emr63/QcktxVnK0oyDFspAeqK
	 2DOASbqiHeE+1ol/QltYQiPYZpU4YhkffsnzXFfQvHN0iqoSn0Af8bH0Mc4pP5g1KvUPP
	 wsRJ4XLCPu3HoCiGbLCTC2vBk8h2KOUbmKFVKGE3wzHqKujy8sJOzI1NmaimwhzP7WKd+
	 UiNGYfK3vTcxYgSFkpyxP7kf8pqU08XHEtE/27Dnu8xRl9rSF9FLHxGNkFbZZJImtzh8f
	 Tjr9McWYE9IlcHONfIxqI4n1/o9qM6AiTKAF+Q8Czo63wGkMjZ/i5Cv+qnbNqeCElhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Ab8TyD+6VAPjU1oLGH7Ji74GffXKnVIsHlaLcPm1JjA=;
	b=nqcVYHGOyogpc/GbYdjwz2z8OcceTCG3TQEplcB7qDQOizpy+PjNImzrx1pBVNvTSHN7
	 pHgZmFJqy+rupKkezTRLsRNqFiB2AzpI0OJpL0TNIw8t9amACMI4QpyJRUF3y0dOHUeCU
	 VNXtbT+fFxaG5GSMAJ54qHWrIV5i8KtC86GiT1H2CJnkP35bvEj1ipj5bwK/+1ZmexBqm
	 2A6GHgHCLDpJrT0GSyiYFQQGEaRoA53eKqVnL1fiU1uLpZiByDCTzrhx+oHU3Wq57HHVX
	 y3Vkkl1n5Z6XOe8j2AghU16pt0N6sG/RHmEBxffm80eYmDfoj8PxmAqirUdmj68YK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppCz5+BD;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E44E606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E44E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppCz5+BD
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92483006d93so11537066d6.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012196; x=1798616996; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ab8TyD+6VAPjU1oLGH7Ji74GffXKnVIsHlaLcPm1JjA=;
        b=ppCz5+BDqdWdR7bbWeNt2RLA0iJOHuDEK5e3i1Z4/jnCj8XSEyIWEOUOOtRODPHYvY
         h/ZCwKLNUx2aoDe50hcrBsV24MPAAxkVm/nqABWuAxti0w4niqt7YjnVakG2jWTscqq/
         AzPD5mSY77mZPl29gSTS8UaC8snsTTBbMnH+Ek80c7csS8Y3kSG/PsT2LIP4Z5V5QtTn
         sMpC7lQ8AidvzAV3lg7n75mYCmTMqSCfQTfsiPOxEKywaZ4KHI1aFiSEbK84wSHQGosT
         sVJot0lbST5dF1xxlXc1K3cg2CH8QkT+hyRIwRRm+6mVzbwdsFCxVgamge4i7jctKXl5
         uVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012196; x=1798616996;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ab8TyD+6VAPjU1oLGH7Ji74GffXKnVIsHlaLcPm1JjA=;
        b=ogRgth2FlZDlrgSKViPMHK0RoA+PZ8JnNSBQZtyOjciF/+plnHH7mRgeQpR/ZMPmCL
         LcRRNoL31jEb80+PKQGQC6NRrHYT87XSgmdazkB3X8XDZ5i0Ap0TUADVQ9nODnVzs1n/
         zCaqCkMmzX8w0qh/rJsgFs7SsE6o9GB5223IZMKjTrj4Cf+YXlkRGLTIq5+Qy6NnPCgJ
         c46Ac1GwaJXaBTkr8VEMrUBYWURsD1EKysxrFCmJGfeF8+rlqBjA7h9gSaI+v4CPdR+m
         HSxVcY3psz0e9kM/ZqjVRQudIqNkI3f3VgwFQPSLz5a/bkGyKYg0q5OU5c4jljMQXvPq
         68gg==
X-Gm-Message-State: AB4q+uGAe0YG1v15NJlWy15PeuDzB6aJ+hnWd5YkftHghK2dg8KKyE7k
	US8DgO4A8Gay+aQs24zPDNkUc8iCj/zyxTFd2IGc1+SxF60cg1DVHeU5cZxUoQ==
X-Gm-Gg: AZFdTZev+/xFYmBKvXQvI/nBIc1NO8sXxGEaOt6v5jVcLmVJ/TSJFL7TtaJPhJd+qy/
	17gt6Zgvy/skqFjmbHSxIeOD9hO/nGxJPCWuvElTYEGabVb12S/KgR6sQGrQaCmMi1Dum0nOR/W
	9ckVnyajjli30sxwq+e8PqjQE8duw9+7/YKaqzuNw3Eq2/VEeekEQ0Vc3Xot5Os1KI/8VTjIJY5
	ZfE9cB5EnhagVFHC3ILLMq+v4r47wlZxSKdYphYi6iW2s2OxpoGlw2TK2CTx6/wWRxijRrJ7rh2
	g6tAoJ7NRHWIAmAbLNXyG58FnCDET+kYP9faDnhyAwj/v+io9l2TAmkgzDBLXggtNcHSjG+leaL
	j7XU10wONIciOyru/+jtmfcP6+ithJ3QlrXoPXu34GV6gwR+XQHlaKrt86ghxYX4H50aPPbGPWQ
	GBM0OZumVczvWwEZSxIKPomny8JWKgooyCvc4K90LNGvTdDVKHlVDSAwRmuX7mtqm+zfs8g5p+L
	7HmoXRgzq+MefDWOTV7uU8K3NY7kc0UWiARg0kujeGdbv8Sk5zpeCSvO8ieNtjDGuSgMatBTl+6
	7zeFp46Ewf3dquwhA6HtDEcA3cexovtedV9UK5wMV9evnbs0INy5Npg=
X-Received: by 2002:a05:6214:5d0e:b0:924:9392:572b with SMTP id 6a1803df08f44-9249fcb71d0mr93697336d6.31.1798012196426;
        Tue, 22 Dec 2026 23:49:56 -0800 (PST)
Received: from [127.0.0.1] ([57.154.235.244])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm103355656d6.10.2026.12.22.23.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:49:55 -0800 (PST)
Message-Id: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
In-Reply-To: <pull.2219.git.1789385483.gitgitgadget@gmail.com>
References: <pull.2219.git.1789385483.gitgitgadget@gmail.com>
From: "qeesung via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:49:52 +0000
Subject: [PATCH v6 0/3] repack: don't lose objects to a ".keep" that appears mid-run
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Junio C Hamano <gitster@pobox.com>,
    Justin Tobler <jltobler@gmail.com>,
    qeesung <qeesung@live.com>

"git repack -d" could lose objects when a ".keep" file appeared on a pack it
had already decided to delete. repack now tells pack-objects which packs it
may delete, and pack-objects ignores ".keep" files on those packs.

We hit this in production (a ref pointing at a missing commit, on git 2.43),
and it reproduces on master:

 * repack scans for ".keep" files and decides which packs to delete;
   pack-objects scans again when it opens the packs;
 * in between, a fetch or a push brings in a pack identical to one of those,
   and a ".keep" ends up next to it;
 * pack-objects then leaves that pack's objects out, or does not loosen or
   keep them for -A, -k and --cruft, and repack deletes the pack anyway.

v3 passed pack-objects the kept packs repack saw at startup instead of
--honor-pack-keep. That missed -A, -k and --cruft, which skip packs with a
".keep" file regardless of that option. v4 goes the other way:

 * 1/3 fixes a stale kept-pack cache in the cruft walk. It reproduces on
   master, but under --honor-pack-keep a ".keep" file can hide it, including
   the one the race leaves; 3/3 takes that one away, so this comes first.
 * 2/3 adds pack-objects --ignore-pack-keep-from=<file>, which treats the
   packs named in the file as having no ".keep".
 * 3/3 makes "repack -d" pass the packs it may delete that way.

Each fix has a test that fails without it; the race is reproduced in t7700
and t7703. The full suite passes.

Known limitations:

 * Unreachable objects of a deleted pack are still dropped by "-a -d" and by
   the expiration options, as before. A pack written again under the same
   name keeps its old mtime, so objects a push brings back that way can
   still expire. Freshening the pack on such a collision would help, but
   that is for a separate series.
 * The cruft walk now goes through the packs of an alternate, as it must
   (see 1/3). On a "clone --shared" fork of git.git this took the walk in
   "repack -d -l --cruft" from about 2ms to about 3.3s, which master can
   also take when a ".keep" file is around. Without -l, it also copies what
   it finds there into the cruft pack, as "repack -a" does for reachable
   objects.

This has the same base as v5 and merges cleanly with master and next.
jt/odb-keep-lockfile-fix, Justin's fix for the receive-pack side that v1 had
a patch for, leaves the race as it is.

Changes since v5:

 * 1/3: the cruft walk no longer fetches promised objects. In a treeless
   clone borrowing from another one, v5 fetched the missing trees one at a
   time. It also skips commits that are only in a stale commit-graph, which
   made "git gc" fail. Both have a test.
 * 3/3: the file listing the packs is now in the pack directory and no
   longer called "tmp_*", as a concurrent "git prune" removed it and made
   repack fail. Others can read it, so that it does not get in the way of a
   local clone. The commit message no longer claims that packs with a
   newline in their name are covered.
 * 3/3: the "--filter" test now covers the second pack-objects as well.

Changes since v4:

 * Rebased onto current master to resolve a conflict in t7700 with
   ds/path-walk-tagged-tree-revisit, which added a test at the same place.
   No other changes.

Changes since v3:

 * Redesigned as above. v3's 1/5, 3/5 and 4/5 are dropped, since nothing
   passes --keep-pack any more; 2/3 and 3/3 are new.
 * 1/3 (v3's 2/5) also lets the walk go through --keep-pack packs while
   still leaving their objects out, and its message explains why the walk
   goes through alternates. There are tests for both.

Qin ShiCheng (3):
  pack-objects: reset kept-pack cache for cruft walk
  pack-objects: add --ignore-pack-keep-from
  repack: tell pack-objects which packs it may delete

 Documentation/git-pack-objects.adoc |  12 +++
 builtin/pack-objects.c              |  69 +++++++++++++-
 builtin/repack.c                    |  23 +++++
 odb/source-packed.h                 |   3 +-
 packfile.c                          |  18 +++-
 packfile.h                          |   7 ++
 repack.c                            |  26 ++++++
 repack.h                            |  14 ++-
 t/t5329-pack-objects-cruft.sh       | 137 ++++++++++++++++++++++++++++
 t/t7700-repack.sh                   |  89 ++++++++++++++++++
 t/t7703-repack-geometric.sh         |  39 ++++++++
 11 files changed, 429 insertions(+), 8 deletions(-)


base-commit: 77904e546de3bd940621092ecec47a88d0cede5d
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2219%2Fqeesung%2Frepack-kept-packs-snapshot-v6
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2219/qeesung/repack-kept-packs-snapshot-v6
Pull-Request: https://github.com/gitgitgadget/git/pull/2219

Range-diff vs v5:

 1:  228b7a690f ! 1:  2229a9d3bf pack-objects: reset kept-pack cache for cruft walk
     @@ Commit message
          stops there, and whatever lies beyond it in an expired pack is left
          out of the cruft pack, to go when that pack is deleted. Whether that
          happens depends on whether the question changes along the way, which
     -    "--honor-pack-keep" does whenever there is a ".keep" file around.
     +    "--honor-pack-keep" can cause when there is a ".keep" file around.
      
          Drop the cache after unmarking. Only packfile.c is to touch it, so
          add repo_invalidate_kept_pack_caches() there, which drops it for every
     @@ Commit message
          example when two repositories borrow from each other, or when "git
          repack --filter-to" has moved some objects to an alternate and left
          the ones they refer to behind. Without "--local", whatever the walk
     -    finds there is copied into the cruft pack, as it already is for loose
     -    objects of an alternate; with "--local", nothing is. Either way, the
     -    walk may now go through a history far bigger than the repository's
     -    own, as it already did whenever there was a ".keep" file around.
     +    finds there is copied into the cruft pack, which can make it a lot
     +    bigger. This is what already happens to loose objects of an alternate,
     +    and to reachable objects with "git repack -a". With "--local", which
     +    "git gc" uses, nothing is copied. Either way, the walk may now go
     +    through a history far bigger than the repository's own, as it already
     +    could when there was a ".keep" file around.
      
     -    It also includes packs given with "--keep-pack", whose objects are to
     -    be left out. Turn those into "open" kept packs, as
     +    In a partial clone, that history may lack objects that are merely
     +    promised. The walk skips missing objects anyway, so do not let it fetch
     +    them, one at a time, as "--stdin-packs" already avoids doing. It may
     +    also run into a commit that is gone from the alternate but still in our
     +    commit-graph. Leave it out, like a missing blob, instead of failing to
     +    read it later.
     +
     +    The walk also goes through packs given with "--keep-pack" now, whose
     +    objects are to be left out. Turn those into "open" kept packs, as
          "--stdin-packs=follow" does for its "!" packs: the walk goes through
          them, and their objects are still left out. This is how an unlisted
     -    pack with a ".keep" file is treated under "--honor-pack-keep".
     +    pack with a ".keep" file is treated under "--honor-pack-keep". As with
     +    any kept cruft pack, an object in one of them is still copied when a
     +    fresh cruft pack is listed and the object is to get a newer mtime.
      
          With "--keep-pack", the walk and the check that leaves the objects of
          such a pack out ask about different kinds of kept packs, so the cache
     @@ Commit message
          The tests walk from a recent commit to an expired one through a pack
          pack-objects is not told about, through one given with "--keep-pack",
          and through one of an alternate holding trees whose blobs "git repack
     -    --filter-to" left behind, with and without "--local".
     +    --filter-to" left behind, with and without "--local". Two more check
     +    that the walk skips a commit only the commit-graph knows, and that it
     +    fetches nothing in a partial clone.
      
          Signed-off-by: Qin ShiCheng <qeesung@live.com>
      
       ## builtin/pack-objects.c ##
     +@@ builtin/pack-objects.c: static void add_cruft_object_entry(const struct object_id *oid, enum object_type
     + 	} else {
     + 		if (!want_object_in_pack_mtime(oid, 0, &pack, &offset, mtime))
     + 			return;
     +-		if (!pack && type == OBJ_BLOB) {
     ++		if (!pack && (type == OBJ_BLOB || type == OBJ_COMMIT)) {
     + 			struct odb_source_files *files =
     + 				odb_source_files_downcast(the_repository->objects->source);
     + 			int found = 0;
     +@@ builtin/pack-objects.c: static void add_cruft_object_entry(const struct object_id *oid, enum object_type
     + 			 *
     + 			 * This only applies to missing blobs, not trees,
     + 			 * because the traversal needs to parse sub-trees but
     +-			 * not blobs.
     ++			 * not blobs. It also applies to commits, as they may
     ++			 * have been parsed from a stale commit-graph.
     + 			 *
     + 			 * Note we only perform this check when we couldn't
     + 			 * already find the object in a pack, so we're really
     +@@ builtin/pack-objects.c: static void enumerate_cruft_objects(void)
     + 
     + static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs)
     + {
     ++	int prev_fetch_if_missing = the_repository->fetch_if_missing;
     + 	struct packed_git *p;
     + 	struct rev_info revs;
     + 	int ret;
      @@ builtin/pack-objects.c: static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs
       	/*
       	 * Re-mark only the fresh packs as kept so that objects in
     @@ builtin/pack-objects.c: static void enumerate_and_traverse_cruft_objects(struct
      +	}
       	mark_pack_kept_in_core(fresh_packs, 1);
      +	repo_invalidate_kept_pack_caches(the_repository);
     ++
     ++	/*
     ++	 * The walk skips missing objects, so do not fetch the ones that
     ++	 * are merely promised.
     ++	 */
     ++	the_repository->fetch_if_missing = 0;
       
       	if (prepare_revision_walk(&revs))
       		die(_("revision walk setup failed"));
     +@@ builtin/pack-objects.c: static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs
     + 	nr_seen = 0;
     + 	traverse_commit_list(&revs, show_cruft_commit, show_cruft_object, NULL);
     + 
     ++	the_repository->fetch_if_missing = prev_fetch_if_missing;
     ++
     + 	stop_progress(&progress_state);
     + 	release_revisions(&revs);
     + }
      @@ builtin/pack-objects.c: static void read_cruft_objects(void)
       
       		if (item) {
     @@ t/t5329-pack-objects-cruft.sh: test_expect_success 'cruft trees rescue sub-trees
      +	)
      +'
      +
     ++test_expect_success 'cruft traversal skips a commit only in the commit-graph' '
     ++	git init repo &&
     ++	test_when_finished "rm -fr repo" &&
     ++	(
     ++		cd repo &&
     ++		cruft_chain &&
     ++		git commit-graph write --reachable &&
     ++		gone=$(git rev-parse refs/tags/old) &&
     ++		rm -f "$objdir/$(test_oid_to_path $gone)" &&
     ++
     ++		cruft=$(git pack-objects --cruft \
     ++			--cruft-expiration=750.seconds.ago $packdir/pack <in) &&
     ++		test-tool pack-mtimes "pack-$cruft.mtimes" >actual.raw &&
     ++		cut -d" " -f1 <actual.raw | sort >actual &&
     ++		grep -v $gone all.objects | sort >expect &&
     ++		test_cmp expect actual
     ++	)
     ++'
     ++
      +for opt in "" --local
      +do
      +	test_expect_success "cruft traversal goes through an alternate${opt:+ ($opt)}" '
     @@ t/t5329-pack-objects-cruft.sh: test_expect_success 'cruft trees rescue sub-trees
      +		git -C repo cat-file -e $blob
      +	'
      +done
     ++
     ++test_expect_success 'cruft traversal does not fetch promised objects' '
     ++	test_when_finished "rm -fr server cache.git repo.git trace" &&
     ++	git init server &&
     ++	test_commit_bulk -C server 3 &&
     ++	test_config -C server uploadpack.allowFilter true &&
     ++	test_config -C server uploadpack.allowAnySHA1InWant true &&
     ++
     ++	# The commits of "server" are in the alternate, without their trees.
     ++	git clone --bare --filter=tree:0 "file://$(pwd)/server" cache.git &&
     ++	git clone --bare --filter=tree:0 --reference cache.git \
     ++		"file://$(pwd)/server" repo.git &&
     ++	tree=$(git -C repo.git mktree </dev/null) &&
     ++	commit=$(git -C repo.git commit-tree -m recent -p HEAD $tree) &&
     ++
     ++	GIT_TRACE2_EVENT="$(pwd)/trace" git -C repo.git repack --cruft \
     ++		--cruft-expiration=1.hour.ago -d -l &&
     ++	test_grep ! "\"fetch\"" trace &&
     ++	git -C repo.git cat-file -e $commit
     ++'
      +
       test_expect_success 'expired objects are pruned' '
       	git init repo &&
 2:  6641abfa49 = 2:  1a809e65c5 pack-objects: add --ignore-pack-keep-from
 3:  95c7bcab92 ! 3:  b87319ebba repack: tell pack-objects which packs it may delete
     @@ Commit message
      
          When we may delete packs, that is with "-d" and either "-a", "-A",
          "--cruft" or "--geometric", write the names of the packs we may
     -    delete, the non-kept and cruft packs, to a file next to the refs
     -    snapshot we already write for "git multi-pack-index write", and pass it
     +    delete, the non-kept and cruft packs, to a temporary file, and pass it
          to every pack-objects we spawn with "--ignore-pack-keep-from".
          pack-objects then never treats those packs as kept, whatever appears
          on the disk. Every other pack, whether kept when we started or showing
          up later, still goes by its ".keep" file, so "--honor-pack-keep"
          stays. Otherwise nothing gets deleted and nothing is passed.
      
     -    The file has one name per line. A name with a newline in it gets split
     -    there, which at worst makes some other pack not count as kept: its
     -    objects may be copied, but none are lost.
     +    The file has one name per line, like the lists of packs we already feed
     +    to pack-objects. A pack with a newline in its name, which only somebody
     +    running pack-objects by hand can create, is not covered and stays as
     +    exposed as before; "--cruft" already dies on one.
      
     -    Unreachable objects of such a pack are still dropped by "-a -d", or by
     -    "--cruft-expiration" and "--unpack-unreachable" once they are old
     +    The file stays around until repack is done. Put it in the pack
     +    directory, which we have to be able to write to anyway. Do not call it
     +    "tmp_*", as a "git prune" run in the meantime would remove it, and give
     +    it the mode of a temporary pack, as a local "git clone" by another user
     +    may have to copy it.
     +
     +    Unreachable objects of a deleted pack are still dropped by "-a -d", or
     +    by "--cruft-expiration" and "--unpack-unreachable" once they are old
          enough, as these drop unreachable objects by design, and a pack written
          again under the same name does not make them any younger; what changes
          is that the objects that are to be kept no longer go with them.
     @@ builtin/repack.c: int cmd_repack(int argc,
      +		struct strbuf path = STRBUF_INIT;
      +		struct tempfile *non_kept_packs;
      +
     -+		strbuf_addf(&path, "%s/tmp_non_kept_packs_XXXXXX",
     -+			    repo_get_object_directory(repo));
     ++		/* Not "tmp_*", which a concurrent "git prune" would remove. */
     ++		strbuf_addf(&path, "%s/non-kept-packs_XXXXXX", packdir);
      +
     -+		non_kept_packs = xmks_tempfile(path.buf);
     ++		non_kept_packs = xmks_tempfile_m(path.buf, 0444);
      +		existing_packs_write_non_kept(&existing, non_kept_packs);
      +		po_args.ignore_pack_keep_from = get_tempfile_path(non_kept_packs);
      +
     @@ t/t7700-repack.sh: test_expect_success '--path-walk keeps blobs from tagged tree
       	)
       '
       
     -+# Put a reachable commit and an unreachable one into a single pack X in a
     ++# Put two reachable commits and an unreachable one into a single pack X in a
      +# new repository "keep-race", run "git repack" with the given options and
      +# have a ".keep" appear on X as pack-objects starts, i.e. after the repack
      +# has decided to delete X. The unreachable commit is saved in the file
     @@ t/t7700-repack.sh: test_expect_success '--path-walk keeps blobs from tagged tree
      +	git init keep-race &&
      +	(
      +		cd keep-race &&
     -+		test_commit base &&
     ++		# The blob of "base" is not in the index, so --filter=blob:none
     ++		# leaves it to its second pack-objects.
     ++		test_commit base file &&
     ++		test_commit next file &&
      +		git commit-tree -m unreachable HEAD^{tree} >unreachable &&
      +
      +		git rev-list --objects --all $(cat unreachable) >objects &&

-- 
gitgitgadget
