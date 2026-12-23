Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012199;
	b=uJyQZcJRO3PTxmjTpNY55rL+D1uXdlUW3bMIkljozmVgnOSph+bquhAjp3mhBZWO6x9e
	 9HpHCpoxLGRXfwu+zVuewLs/Wcbicod+pqeaw4GB5/nSmPp/D3MNJd1wXxsZXN8RrpGVy
	 zFc+Fpc+fSwZDGF8r1QhUfGoqGFhuWliA4qZf5OlS55AdWH6oEtDxQwas4GjE1/M2ePkK
	 6Z5rtsSyqpvbL6yApJX2tJRjNYDSuMsoEb7WCZO7t/bdMfZ2Tbw1u0rPQWACYxz66+BAW
	 nXhChOKcR5ksgki8Xes/khbM/pK27PVoPo8G/vjpM6ZlRsa8FnulrNY93njnyCUImDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=oTE7f/xRIEi8cP9xe9zlhOY8GGnVZMShYzvKb25BSPQ=;
	b=4elgCW7iCEHzK2Mueo/T7EueY8yjDN1IBNd2RK+R4QxHod4pCFUHRbDTCMbN38D1lUe1
	 i1NR9rdu7eQ4B0SDpkkHFFwbxYwv31XlNkwPhMS2MqCD4mCBz5bYB5N39N6GJEMkRuuKe
	 h4C5LlzQhxcB8raFekki4aOGj6nvlHYeDCiictdEr/ZWY1QQa3xRCycQIkDT5TacxS5Ol
	 APFsRtYBVZFPVwkhQ6nWhdRYQjCdvq1KalSJTzerLksLg2N90gAV4d3QbUMUPBxQIal2v
	 DxKXNU8afMeUyOnVGgYgs67l8/jDoddacM48Q5jmqBtNeumNmr9bZHJ0d35OimWseZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d6/Mb/3o";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B6D606A338
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B6D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6/Mb/3o
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso15421656d6.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012197; x=1798616997; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oTE7f/xRIEi8cP9xe9zlhOY8GGnVZMShYzvKb25BSPQ=;
        b=d6/Mb/3ojrVfpK1ZMPPZEQaYOlt46ScRprZILWBAEpEh2kw7KCrEvdOxAQtCXTvPCt
         z3SYnVs5SUjKs/b4TKlhQnQ0gK9Xf2EsEj/XSxxUFGMEcA+po5zg479RcPCG8fngMpdX
         Y06Hb5oP7yEAZGnCo5fpgkfVdABysP9891tQjLHJStDGmIuZnsSzn67gkLOVAGISCs6z
         lyRRMCOgx+8sj88PcCFxgPtMOhXZ96Hwjgc08+6vDcSFDyyg5qd+IgMfO39t/dcxO8iy
         qqRhCp3zcSkizLS0O+vi516Xqsd2fTyP/DmXlp2aQzOcy2TqtntoVs0sBxuFdmSoXlEZ
         qhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012197; x=1798616997;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTE7f/xRIEi8cP9xe9zlhOY8GGnVZMShYzvKb25BSPQ=;
        b=vaXNkRzauIe3tns92+HJPigMxauoddY8tx6mHPuFk/PCnlS0TTobAWuccztRzBwo08
         5Z3LjWNjTatR9Ts+HIAGjPbhsNpXFTEXfcpb9j6pY5pu/MrRhmyYXxUp5mCZLny+LE4s
         F85hdMwDkSoNZ3wdCN5sucJPXQzvM6DWBOr1GL/XsnMuZhaPzenrkcjwxEY5oA2R0R1y
         gAfFCSQbbhhkiaZZTMNyxOEusQZaJcRJpwXAzG1DpdDPYGUKQgmkAQw1e6W0uPDCb5St
         SsDMkqxosH1Cj0DT0Np0Np5jeGrIaTn9cybCk0mkTAh/584H//LsOundMiitXmpSLXzF
         aw1w==
X-Gm-Message-State: AB4q+uFGNrIAzRoSfVVytXeEHjE+5gvujJX9WzoGHtHjc4Xfkq0c4Zo5
	/D59qQs+dOkQ3Q0NqYd0uzgX50opXnTrHE0hAHThfw1B9i67EA4gUDksaunrTA==
X-Gm-Gg: AZFdTZdj1jz8qpIC/FQF6Agn30718d4oP+iUMxl50Qi2Z6PM7zeFGeAm03urVGmlX6w
	5Wd4QJzh7ffdg2wOoF3Z1xOW5+C7wUPA+pTWAJgOaOrxsFCNoiGEQieW4x4bpFJqB/9pZjknWWf
	ejzujI52wuk/Cn41YMzrXmOgJYq1aPqC3Z1RYzUSpH+pkC6L9+E74EJTNPRIMEJni2mAvIVvV9A
	T90G6Gqq0xeB5m1bz1Od1T/yfbDb56X9P9X0siqrt0rDWcTVJvsoQmtwnardMUzhiVB1TAECoOy
	q/cX3OSbvNNXoGZuG1uI753aUMYcfU6FBMMsELcqFmo5hS8agIVCOAA2T0+jlFDA334iH61uC/N
	COKCwQnbzOIQrPbe1h4SVWHvj5tj5A6rvEcIK8zSQ0fXSXQZUp6O8Jry7oAHaogYU3fnmJYaDUL
	TJGw6zlY3S/vtxu48QPm5uiJjmLorL6qBtRwPRVlfOvAtHQLVvkC1ZUOZNpU+jRFrkEYZhKIsUk
	TYMm1n8wghYf8laFFfsJJiKrTcswbDpe4WWH6PBzpylRuaXCeqiOmMa/vwAG9CTXajvfb6AXUPN
	nTcyTcAYIcssHKNtl313yzz5NXLoFpe5OUsIwfVSq/KuHll2Y8a1s6Zrazh3J3gCfnjqBHFyT3T
	t
X-Received: by 2002:a05:6214:1c44:b0:926:5308:88be with SMTP id 6a1803df08f44-92653089a3cmr13906776d6.39.1798012197351;
        Tue, 22 Dec 2026 23:49:57 -0800 (PST)
Received: from [127.0.0.1] ([57.154.235.244])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef160c6sm104725856d6.15.2026.12.22.23.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:49:56 -0800 (PST)
Message-Id: <2229a9d3bfb7a4e4569258f3e4ca5f7d342f2dad.1798012195.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
References: <pull.2219.git.1789385483.gitgitgadget@gmail.com>
	<pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
From: "Qin ShiCheng via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:49:53 +0000
Subject: [PATCH v6 1/3] pack-objects: reset kept-pack cache for cruft walk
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
    qeesung <qeesung@live.com>,
    Qin ShiCheng <qeesung@live.com>

From: Qin ShiCheng <qeesung@live.com>

When writing a cruft pack with an expiration, pack-objects first
collects the recent objects and then walks from them to rescue
whatever they reach, expired or not. A pack the caller did not list is
marked kept while collecting, so that its objects are not copied into
the cruft pack, and unmarked before the walk, so that the walk can go
through it.

The walk does not see the unmarking. Whether an object sits in a kept
pack is answered from a cache that is built on first use and only
dropped when asked about a different kind of kept pack. Collecting
builds it while the unlisted pack is still marked, the walk asks the
same kind of question, and so the unlisted pack stays in it: the walk
stops there, and whatever lies beyond it in an expired pack is left
out of the cruft pack, to go when that pack is deleted. Whether that
happens depends on whether the question changes along the way, which
"--honor-pack-keep" can cause when there is a ".keep" file around.

Drop the cache after unmarking. Only packfile.c is to touch it, so
add repo_invalidate_kept_pack_caches() there, which drops it for every
object directory.

With the cache gone, the walk goes through every pack but the listed
fresh ones, as was intended, including packs borrowed from an
alternate. It has to: an object there may refer to a local one, for
example when two repositories borrow from each other, or when "git
repack --filter-to" has moved some objects to an alternate and left
the ones they refer to behind. Without "--local", whatever the walk
finds there is copied into the cruft pack, which can make it a lot
bigger. This is what already happens to loose objects of an alternate,
and to reachable objects with "git repack -a". With "--local", which
"git gc" uses, nothing is copied. Either way, the walk may now go
through a history far bigger than the repository's own, as it already
could when there was a ".keep" file around.

In a partial clone, that history may lack objects that are merely
promised. The walk skips missing objects anyway, so do not let it fetch
them, one at a time, as "--stdin-packs" already avoids doing. It may
also run into a commit that is gone from the alternate but still in our
commit-graph. Leave it out, like a missing blob, instead of failing to
read it later.

The walk also goes through packs given with "--keep-pack" now, whose
objects are to be left out. Turn those into "open" kept packs, as
"--stdin-packs=follow" does for its "!" packs: the walk goes through
them, and their objects are still left out. This is how an unlisted
pack with a ".keep" file is treated under "--honor-pack-keep". As with
any kept cruft pack, an object in one of them is still copied when a
fresh cruft pack is listed and the object is to get a newer mtime.

With "--keep-pack", the walk and the check that leaves the objects of
such a pack out ask about different kinds of kept packs, so the cache
is rebuilt each time they take turns, as already happens under
"--honor-pack-keep" whenever there is a ".keep" file around. repack
never gets here with "--keep-pack": it lists the packs it keeps as
fresh ones instead.

The tests walk from a recent commit to an expired one through a pack
pack-objects is not told about, through one given with "--keep-pack",
and through one of an alternate holding trees whose blobs "git repack
--filter-to" left behind, with and without "--local". Two more check
that the walk skips a commit only the commit-graph knows, and that it
fetches nothing in a partial clone.

Signed-off-by: Qin ShiCheng <qeesung@live.com>
---
 builtin/pack-objects.c        |  32 +++++++-
 odb/source-packed.h           |   3 +-
 packfile.c                    |  18 ++++-
 packfile.h                    |   7 ++
 t/t5329-pack-objects-cruft.sh | 137 ++++++++++++++++++++++++++++++++++
 5 files changed, 191 insertions(+), 6 deletions(-)

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index 87c3102e62..9244d2330c 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -4208,7 +4208,7 @@ static void add_cruft_object_entry(const struct object_id *oid, enum object_type
 	} else {
 		if (!want_object_in_pack_mtime(oid, 0, &pack, &offset, mtime))
 			return;
-		if (!pack && type == OBJ_BLOB) {
+		if (!pack && (type == OBJ_BLOB || type == OBJ_COMMIT)) {
 			struct odb_source_files *files =
 				odb_source_files_downcast(the_repository->objects->source);
 			int found = 0;
@@ -4223,7 +4223,8 @@ static void add_cruft_object_entry(const struct object_id *oid, enum object_type
 			 *
 			 * This only applies to missing blobs, not trees,
 			 * because the traversal needs to parse sub-trees but
-			 * not blobs.
+			 * not blobs. It also applies to commits, as they may
+			 * have been parsed from a stale commit-graph.
 			 *
 			 * Note we only perform this check when we couldn't
 			 * already find the object in a pack, so we're really
@@ -4311,6 +4312,7 @@ static void enumerate_cruft_objects(void)
 
 static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs)
 {
+	int prev_fetch_if_missing = the_repository->fetch_if_missing;
 	struct packed_git *p;
 	struct rev_info revs;
 	int ret;
@@ -4339,10 +4341,24 @@ static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs
 	/*
 	 * Re-mark only the fresh packs as kept so that objects in
 	 * unknown packs do not halt the reachability traversal early.
+	 * A pack given with --keep-pack must not halt it either, but as an
+	 * "open" kept pack its objects are still left out. The kept-pack
+	 * cache was built while the packs were still marked, so drop it
+	 * too.
 	 */
-	repo_for_each_pack(the_repository, p)
+	repo_for_each_pack(the_repository, p) {
 		p->pack_keep_in_core = 0;
+		if (p->pack_keep_in_core_open)
+			ignore_packed_keep_in_core_open = 1;
+	}
 	mark_pack_kept_in_core(fresh_packs, 1);
+	repo_invalidate_kept_pack_caches(the_repository);
+
+	/*
+	 * The walk skips missing objects, so do not fetch the ones that
+	 * are merely promised.
+	 */
+	the_repository->fetch_if_missing = 0;
 
 	if (prepare_revision_walk(&revs))
 		die(_("revision walk setup failed"));
@@ -4352,6 +4368,8 @@ static void enumerate_and_traverse_cruft_objects(struct string_list *fresh_packs
 	nr_seen = 0;
 	traverse_commit_list(&revs, show_cruft_commit, show_cruft_object, NULL);
 
+	the_repository->fetch_if_missing = prev_fetch_if_missing;
+
 	stop_progress(&progress_state);
 	release_revisions(&revs);
 }
@@ -4388,6 +4406,14 @@ static void read_cruft_objects(void)
 
 		if (item) {
 			item->util = p;
+		} else if (p->pack_keep_in_core) {
+			/*
+			 * Only --keep-pack marks a pack as kept this early.
+			 * Make it an "open" kept pack as well, so that its
+			 * objects are still left out once it is unmarked
+			 * before the traversal; until then this has no effect.
+			 */
+			p->pack_keep_in_core_open = 1;
 		} else {
 			/*
 			 * This pack wasn't mentioned in either the "fresh" or
diff --git a/odb/source-packed.h b/odb/source-packed.h
index e8a7b08fbb..1f216712ce 100644
--- a/odb/source-packed.h
+++ b/odb/source-packed.h
@@ -25,7 +25,8 @@ struct odb_source_packed {
 	 * Should not be accessed directly, but via
 	 * `packfile_store_get_kept_pack_cache()`. The list of packs gets
 	 * invalidated when the stored flags and the flags passed to
-	 * `packfile_store_get_kept_pack_cache()` mismatch.
+	 * `packfile_store_get_kept_pack_cache()` mismatch, or explicitly via
+	 * `repo_invalidate_kept_pack_caches()`.
 	 */
 	struct {
 		struct packed_git **packs;
diff --git a/packfile.c b/packfile.c
index b32b4cd75d..213f930edb 100644
--- a/packfile.c
+++ b/packfile.c
@@ -1881,6 +1881,21 @@ int packfile_fill_entry(struct packed_git *p,
 	return 1;
 }
 
+static void invalidate_kept_pack_cache(struct odb_source_packed *store)
+{
+	FREE_AND_NULL(store->kept_cache.packs);
+	store->kept_cache.flags = 0;
+}
+
+void repo_invalidate_kept_pack_caches(struct repository *r)
+{
+	struct odb_source_files *files =
+		odb_source_files_downcast(r->objects->source);
+
+	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next)
+		invalidate_kept_pack_cache(dir->packed);
+}
+
 static void maybe_invalidate_kept_pack_cache(struct odb_source_packed *store,
 					     unsigned flags)
 {
@@ -1888,8 +1903,7 @@ static void maybe_invalidate_kept_pack_cache(struct odb_source_packed *store,
 		return;
 	if (store->kept_cache.flags == flags)
 		return;
-	FREE_AND_NULL(store->kept_cache.packs);
-	store->kept_cache.flags = 0;
+	invalidate_kept_pack_cache(store);
 }
 
 struct packed_git **packfile_store_get_kept_pack_cache(struct odb_source_packed *store,
diff --git a/packfile.h b/packfile.h
index ed3378c457..0ead9e2821 100644
--- a/packfile.h
+++ b/packfile.h
@@ -143,6 +143,13 @@ enum kept_pack_type {
 struct packed_git **packfile_store_get_kept_pack_cache(struct odb_source_packed *store,
 						       unsigned flags);
 
+/*
+ * Drop every packfile store's cache of kept packs, so that the next call
+ * to `packfile_store_get_kept_pack_cache()` rebuilds it, e.g. after
+ * changing which packs are kept in core.
+ */
+void repo_invalidate_kept_pack_caches(struct repository *r);
+
 struct pack_window {
 	struct pack_window *next;
 	unsigned char *base;
diff --git a/t/t5329-pack-objects-cruft.sh b/t/t5329-pack-objects-cruft.sh
index 12cda06373..de8be1cf96 100755
--- a/t/t5329-pack-objects-cruft.sh
+++ b/t/t5329-pack-objects-cruft.sh
@@ -332,6 +332,143 @@ test_expect_success 'cruft trees rescue sub-trees, blobs' '
 	)
 '
 
+# Build the history "packed", "old", "mid", "new" in the current repository:
+# "packed" is in the pack named in "in", "old" has expired, "mid" is in the
+# pack whose hash is in $mid and "new" is recent. The objects of packed..new
+# end up in "all.objects".
+cruft_chain () {
+	test_commit packed &&
+	git repack -Ad &&
+	basename "$(ls $packdir/pack-*.pack)" >in &&
+
+	test_commit old &&
+	test_commit mid &&
+	test_commit new &&
+
+	git rev-list --objects --no-object-names packed..old >old &&
+	while read object
+	do
+		test-tool chmtime -1000 \
+			"$objdir/$(test_oid_to_path $object)" || return 1
+	done <old &&
+	git rev-list --objects --no-object-names old..mid >mid.objects &&
+	mid=$(git pack-objects $packdir/pack <mid.objects) &&
+	git prune-packed &&
+	git rev-list --objects --no-object-names packed..new >all.objects
+}
+
+test_expect_success 'cruft traversal goes through a pack it was not told about' '
+	git init repo &&
+	test_when_finished "rm -fr repo" &&
+	(
+		cd repo &&
+		cruft_chain &&
+
+		# "old" can only be rescued from "new" by walking through
+		# the "mid" pack.
+		cruft=$(git pack-objects --cruft \
+			--cruft-expiration=750.seconds.ago $packdir/pack <in) &&
+		test-tool pack-mtimes "pack-$cruft.mtimes" >actual.raw &&
+		cut -d" " -f1 <actual.raw | sort >actual &&
+		sort <all.objects >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'cruft traversal goes through a --keep-pack pack' '
+	git init repo &&
+	test_when_finished "rm -fr repo" &&
+	(
+		cd repo &&
+		cruft_chain &&
+
+		# The same, but with "mid" in a pack given with --keep-pack:
+		# "old" is still rescued, and none of the objects of that
+		# pack are copied.
+		cruft=$(git pack-objects --cruft \
+			--cruft-expiration=750.seconds.ago \
+			--keep-pack=pack-$mid.pack $packdir/pack <in) &&
+		test-tool pack-mtimes "pack-$cruft.mtimes" >actual.raw &&
+		cut -d" " -f1 <actual.raw | sort >actual &&
+		sort <all.objects >all.sorted &&
+		sort <mid.objects >mid.sorted &&
+		comm -23 all.sorted mid.sorted >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'cruft traversal skips a commit only in the commit-graph' '
+	git init repo &&
+	test_when_finished "rm -fr repo" &&
+	(
+		cd repo &&
+		cruft_chain &&
+		git commit-graph write --reachable &&
+		gone=$(git rev-parse refs/tags/old) &&
+		rm -f "$objdir/$(test_oid_to_path $gone)" &&
+
+		cruft=$(git pack-objects --cruft \
+			--cruft-expiration=750.seconds.ago $packdir/pack <in) &&
+		test-tool pack-mtimes "pack-$cruft.mtimes" >actual.raw &&
+		cut -d" " -f1 <actual.raw | sort >actual &&
+		grep -v $gone all.objects | sort >expect &&
+		test_cmp expect actual
+	)
+'
+
+for opt in "" --local
+do
+	test_expect_success "cruft traversal goes through an alternate${opt:+ ($opt)}" '
+		test_when_finished "rm -fr repo alt.git" &&
+		git init repo &&
+		git init --bare alt.git &&
+		echo "$(pwd)/alt.git/objects" >repo/.git/objects/info/alternates &&
+		test_commit -C repo base &&
+		test_commit -C repo old &&
+		tree=$(git -C repo rev-parse old^{tree}) &&
+		blob=$(git -C repo rev-parse old:old.t) &&
+
+		# Move everything but the blobs to the alternate, then let
+		# "old" expire: its tree is in the alternate, but its blob
+		# is in an old local pack.
+		git -C repo repack -a -d &&
+		git -C repo repack -a -d --filter=object:type=blob \
+			--filter-to="$(pwd)/alt.git/objects/pack/pack" &&
+		git -C repo tag -d old &&
+		git -C repo reset --hard base &&
+		git -C repo reflog expire --all --expire=all &&
+		test-tool chmtime -10000 repo/$packdir/pack-*.pack &&
+
+		# A recent unreachable commit in "repo" keeps the blob, but only
+		# if the traversal goes through the tree in the alternate, which
+		# it has to do even with --local.
+		outer=$(printf "040000 tree %s\tdir\n" $tree | git -C repo mktree) &&
+		git -C repo commit-tree -m recent $outer >/dev/null &&
+		git -C repo repack --cruft --cruft-expiration=1.hour.ago -d $opt &&
+		git -C repo cat-file -e $blob
+	'
+done
+
+test_expect_success 'cruft traversal does not fetch promised objects' '
+	test_when_finished "rm -fr server cache.git repo.git trace" &&
+	git init server &&
+	test_commit_bulk -C server 3 &&
+	test_config -C server uploadpack.allowFilter true &&
+	test_config -C server uploadpack.allowAnySHA1InWant true &&
+
+	# The commits of "server" are in the alternate, without their trees.
+	git clone --bare --filter=tree:0 "file://$(pwd)/server" cache.git &&
+	git clone --bare --filter=tree:0 --reference cache.git \
+		"file://$(pwd)/server" repo.git &&
+	tree=$(git -C repo.git mktree </dev/null) &&
+	commit=$(git -C repo.git commit-tree -m recent -p HEAD $tree) &&
+
+	GIT_TRACE2_EVENT="$(pwd)/trace" git -C repo.git repack --cruft \
+		--cruft-expiration=1.hour.ago -d -l &&
+	test_grep ! "\"fetch\"" trace &&
+	git -C repo.git cat-file -e $commit
+'
+
 test_expect_success 'expired objects are pruned' '
 	git init repo &&
 	test_when_finished "rm -fr repo" &&
-- 
gitgitgadget

