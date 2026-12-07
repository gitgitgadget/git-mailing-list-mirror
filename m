Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672438;
	b=0y08s+HUltEZdUuyh2LNCGxIugb4ATIlj9I/d3asxBfDkY7eqmmEImjxy/U8Fitw8S3m
	 S6OTo0FzqvMkVrOfuQrpif0SBsaIkL2xaJ8vN7uxgGDpmBGAJfyr66oXCrQfR2VSskRCJ
	 HvIYbhmc6S/9mc5FWEKjLOudba4H/JYWQzd+Pj2O1GcNWkf4bGve7rz67OTzc7AbBYJwv
	 uG8/oo/LeAkB6pIGjcpUinmYGFO14WL3CyPPHz0vhb9PSc+G7t5Zzo3PPDitsWVymrUxA
	 H60F7fltUPydrK/yu2aEl5I6w53m2XxZqR3WEBETSTSNpShw/PdXCkNfDl/17SiWo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=M6JJY93qc8TayBTA4Qz4asI7gsHL+L2xSpUa9OHI2QU=;
	b=b+Xhrnj+GQbR0aOK3xmKyUvIyrJEQeRcWUoKIcU1X+3YJg3gTqnYbNjn1rIDi/K2+8+s
	 Ly5o9tVxys3GBSqVae4ZTx8TOoEPVUB+qWX8/O2erTC3NFWjWyX9wEN8U/9cOVevjAv1K
	 6k8cP+QQAoWdIKZ8ia3vuO+Wi10iZqpVBpky+8yQOgwbG4x7iNAvS2COBBdrC7qrb9h6t
	 XiH5V2fWos3uQqe91YiCmzE3W/LpyEw+X6VK+sgo2dotHM2AX3+3NMnz+yUqThtb3tNmb
	 mfojCxFnjVc2kujRid3p55cdIyBXovKgmYa5fiNe4zGM46D0KeebtAfmwaDQLEdnTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ztZ4rt;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28379606A33C
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28379606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ztZ4rt
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57148b8ec14so1538203b6e.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672437; x=1797277237; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M6JJY93qc8TayBTA4Qz4asI7gsHL+L2xSpUa9OHI2QU=;
        b=E5ztZ4rtnxhIdFIK6WiweqCrxvhlJrlqRZ8lnyXqNK/wX7LjjjX2mPrCKQUKDAYvUN
         s8vpGSlYa+kWWoSnxZbScu/dnd5t4lWdVBlh972FcJ942ZH64Le/fDw3JyqooqSfhEUw
         uXWgX1pu4phlzRMEYgmytaHs1FbHfhfItAhNNIXF50tV9LuH31RMOpAYGr2yfqkiUB/D
         92hWzkDF5Er4gR7O8R3pr2FB3jYBZXl1ITYoZB9+/K9zF2g5ED23T93t5zMhUSzUnMU6
         ewJUd6KxK9F/naUkHDh4PDRPNYEcvMuxZH9T4IKxwVbxRd4AVcP3Yu3rIKe+uoh4uJ17
         R7Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672437; x=1797277237;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6JJY93qc8TayBTA4Qz4asI7gsHL+L2xSpUa9OHI2QU=;
        b=Ijase90beI+aDifSKewcNnt6Tkk41Q72diKmwc34NAAMEsrWZsUjCHWwV2PLZBBpvT
         vhVg+g96jds9bDMSCdgWGiwlddRetDQdFZmnN29RHM9Hw7GHQ89g2xh0ro0GGrnOWAcu
         hH9RsyVjSRsuq3FJd5aAqLM278EllbRWYRyd/D6fVXojjB9ihnbByywBLqmEing9FnTQ
         VlerUz4A7P+H/FGM2v72QPSsWiyfUasW33YbQo00D7LebjIikbKDMPzR08HWjphiJYyc
         2tR3p4OWHM4B3r8GvBhh8LhiyoGu+tRosd1IqC/ukncSGUJWfG3x22UU8TsH6gSQckJ4
         5V2Q==
X-Gm-Message-State: AB4q+uF2KfjQmkJEuJLdVLEAh+LqNDxblQGZKMdKBkbTIkpw7yYGJjJ4
	1Judr8ZSr+alfVmmToU/mSUxlVhKSrRi+4Ql4NsrTQLpSiTML7bg0wzGYZsyZw==
X-Gm-Gg: AZFdTZc2fbdASRzY4mybGLAEkz3JZXsq6OWHXuMMxWugyRQKlrJXuJ6M4MJFm0qrSjf
	JU1xaYUoBkp5AYj+VGCVKziR3gY7/0Jz2XsKqRIhk4SDNIC8qwD6gaJ0w9Pb+Co4p2bHjd7Kuyx
	2KWqsCqIAdiFgMFoZQPo81wBimkkOAtbHQnvGejxDD48l0vJemI91hVyKgL1rH/JTmqItI3v22L
	bGqlLCQw2rWzTKm+i8n9JDpL62QWk2d3EC3Z15Rk6BSuqZuF0B7E3VfNDujChuMeZhpNnL73ZzC
	6vBM7BMYJ7Zjm1tOWTb1jtVjz4AL8S3pWTrjxGy8jx/eRw8UV2tuqBen4/v5qQ/361LbU1wimYy
	41UnjWuA+CNgckwig2bB/mCwbNEjK+g2bmL6NAFLu/GKz9jUROX8Q0fN/k5uZEd3BFfIMVOs7QW
	S7NnnObppD/hJNZxf4soOcYHc3aUOsAzNM87U0I7DZLGTiG8RdAm7aaaeo9XWg9kAqAFCzI5I9e
	xhnEIjO0S9+gUQe0XxlJ1qDUVTBlX+E7T04PjG9o4yovsrOpM+O+AMzDbuxqAEDrEK1uB6HIdG5
	D6ELiXq8bPk5iBJd9+IKB61GsWLoEuE=
X-Received: by 2002:a05:6808:190b:b0:572:c276:47c1 with SMTP id 5614622812f47-57f208d893dmr9452253b6e.62.1796672437006;
        Mon, 07 Dec 2026 11:40:37 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm7894076b6e.6.2026.12.07.11.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:35 -0800 (PST)
Message-Id: <2e603c9441768699b3664a2d2ffb58086ab504f7.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:22 +0000
Subject: [PATCH 7/7] repack: support --filter=blob:none with --drop-filtered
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
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

Since 1e746b00aa (builtin/repack: add --drop-filtered and --dry-run
options, 2026-08-14), "git repack --drop-filtered" only accepts
--filter=blob:limit=<n>, even though --filter=blob:none is the most
common partial-clone filter. Combined with preserving HEAD and worktree
blobs, --filter=blob:none lets partial clones evict all historical
promisor blobs regardless of size while keeping checked-out and locally
created blobs intact.

Allow --filter=blob:none alongside --filter=blob:limit=<n>. When using
--filter=blob:none, every promisor blob is a drop candidate, so insert
matching blobs directly into the drop set during the pack-order scan
instead of building an intermediate set and filtering it again. Keep
--filter=blob:limit=<n> on list_objects_filter__filter_oidset() rather
than requesting sizes during pack iteration, which would resolve delta
sizes for non-blob objects too and duplicate filter logic outside
list-objects-filter.c.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/git-repack.adoc   |  8 ++--
 builtin/repack.c                | 11 +++--
 repack-filtered.c               | 25 ++++++-----
 t/t7706-repack-drop-filtered.sh | 73 +++++++++++++++++++++++++++++++++
 4 files changed, 99 insertions(+), 18 deletions(-)

diff --git a/Documentation/git-repack.adoc b/Documentation/git-repack.adoc
index 6f3b0d1a0a..84b82d61be 100644
--- a/Documentation/git-repack.adoc
+++ b/Documentation/git-repack.adoc
@@ -192,10 +192,10 @@ depth is 4095.
 	on demand when they are next needed. Reachable locally created
 	non-promisor objects are preserved.
 +
-Only large blobs are supported for now, so `--filter=blob:limit=<n>`
-is currently the only accepted filter. Because dropped objects must be
-recoverable, this option requires a promisor remote to be configured
-and refuses to run otherwise.
+Only `--filter=blob:none` and `--filter=blob:limit=<n>` are supported
+for now. Because dropped objects must be recoverable, this option
+requires a promisor remote to be configured and refuses to run
+otherwise.
 +
 This option requires `-a`, and implies `-d`: the objects are dropped by
 rebuilding the promisor pack without them and then removing the now
diff --git a/builtin/repack.c b/builtin/repack.c
index e24cf2e770..2db60e47e7 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -317,11 +317,14 @@ int cmd_repack(int argc,
 			die(_("--drop-filtered requires -a"));
 
 		/*
-		 * Only blob:limit=<n> is supported for now. Reject other
-		 * filter choices early, before walking the object database.
+		 * Only blob:none and blob:limit=<n> are supported for now.
+		 * Reject other filter choices early, before walking the object
+		 * database.
 		 */
-		if (po_args.filter_options.choice != LOFC_BLOB_LIMIT)
-			die(_("--drop-filtered only supports --filter=blob:limit=<n> for now"));
+		if (po_args.filter_options.choice != LOFC_BLOB_LIMIT &&
+		    po_args.filter_options.choice != LOFC_BLOB_NONE)
+			die(_("--drop-filtered only supports --filter=blob:none "
+			      "and --filter=blob:limit=<n> for now"));
 
 		/*
 		 * Without a promisor remote there is nowhere to re-fetch the
diff --git a/repack-filtered.c b/repack-filtered.c
index d798cf9563..f17b33584c 100644
--- a/repack-filtered.c
+++ b/repack-filtered.c
@@ -92,6 +92,7 @@ int enumerate_promisor_blobs(struct repository *repo,
 		.typep = &type,
 	};
 	struct oidset all_promisor_blobs = OIDSET_INIT;
+	struct oidset *target;
 	enum odb_for_each_object_flags flags =
 		ODB_FOR_EACH_OBJECT_PROMISOR_ONLY |
 		ODB_FOR_EACH_OBJECT_PACK_ORDER |
@@ -105,8 +106,8 @@ int enumerate_promisor_blobs(struct repository *repo,
 
 	/*
 	 * The caller (cmd_repack) is responsible for validating that a
-	 * blob:limit filter and a promisor remote are present before
-	 * calling this function.
+	 * supported filter (blob:none or blob:limit=<n>) and a promisor
+	 * remote are present before calling this function.
 	 *
 	 * Walk only promisor objects in pack order, requesting object type
 	 * directly from each pack entry to avoid per-object type lookups
@@ -121,9 +122,11 @@ int enumerate_promisor_blobs(struct repository *repo,
 	 * contains promisor blobs. Direct enumeration via
 	 * ODB_FOR_EACH_OBJECT_PROMISOR_ONLY is the correct approach.
 	 */
+	target = (filter->choice == LOFC_BLOB_NONE)
+		? to_drop : &all_promisor_blobs;
+
 	ret = odb_for_each_object(repo->objects, &req,
-				  collect_promisor_blob, &all_promisor_blobs,
-				  flags);
+				  collect_promisor_blob, target, flags);
 	if (ret) {
 		if (ret < 0)
 			ret = error(_("failed to enumerate promisor objects"));
@@ -131,13 +134,15 @@ int enumerate_promisor_blobs(struct repository *repo,
 	}
 
 	/*
-	 * Apply the filter to find which blobs exceed the threshold.
-	 * The caller owns to_drop and is responsible for clearing it.
+	 * For blob:none, every promisor blob is a drop candidate and was
+	 * inserted directly into to_drop above. For blob:limit=<n>, apply the
+	 * size filter to find which blobs exceed the threshold. The caller
+	 * owns to_drop and is responsible for clearing it.
 	 */
-	ret = list_objects_filter__filter_oidset(repo,
-		filter,
-		&all_promisor_blobs,
-		to_drop);
+	if (filter->choice != LOFC_BLOB_NONE)
+		ret = list_objects_filter__filter_oidset(repo, filter,
+							 &all_promisor_blobs,
+							 to_drop);
 
 cleanup:
 	oidset_clear(&all_promisor_blobs);
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index 3f1136f06e..aa10a4768d 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -848,4 +848,77 @@ test_expect_success '--drop-filtered fails with exit code 1 on corrupt promisor
 	test_grep "failed to enumerate promisor objects" err
 '
 
+test_expect_success '--drop-filtered rejects unsupported filter specs' '
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=tree:0 --dry-run -a 2>err &&
+	test_grep "only supports --filter=blob:none and --filter=blob:limit=<n>" err
+'
+
+test_expect_success '--drop-filtered --filter=blob:none drops historical blobs and allows lazy re-fetch' '
+	test_when_finished "rm -rf srv partial" &&
+	test_create_repo srv &&
+	git -C srv config uploadpack.allowfilter true &&
+	git -C srv config uploadpack.allowanysha1inwant true &&
+
+	echo "old small content" >srv/file-small.txt &&
+	test-tool genrandom old-big 4096 >srv/file-big.bin &&
+	git -C srv add file-small.txt file-big.bin &&
+	git -C srv commit -m "first" &&
+	OLD_SMALL=$(git -C srv rev-parse HEAD:file-small.txt) &&
+	OLD_BIG=$(git -C srv rev-parse HEAD:file-big.bin) &&
+	OLD_COMMIT=$(git -C srv rev-parse HEAD) &&
+
+	echo "new small content" >srv/file-small.txt &&
+	test-tool genrandom new-big 4096 >srv/file-big.bin &&
+	git -C srv add file-small.txt file-big.bin &&
+	git -C srv commit -m "second" &&
+	NEW_SMALL=$(git -C srv rev-parse HEAD:file-small.txt) &&
+	NEW_BIG=$(git -C srv rev-parse HEAD:file-big.bin) &&
+
+	git clone --filter=blob:none "file://$(pwd)/srv" partial &&
+
+	# Hydrate historical blobs into local promisor packs.
+	git -C partial checkout HEAD~1 &&
+	git -C partial checkout - &&
+
+	# Add a locally committed packed blob, then remove it from HEAD/index
+	# so it is reachable only via HEAD~1 (not --indexed-objects).
+	test-tool genrandom local-only 2048 >partial/local.bin &&
+	git -C partial add local.bin &&
+	git -C partial commit -m "local commit" &&
+	LOCAL_BLOB=$(git -C partial rev-parse HEAD:local.bin) &&
+	git -C partial rm local.bin &&
+	git -C partial commit -m "remove local blob" &&
+	git -C partial repack -a -d &&
+
+	git -C partial repack --drop-filtered --filter=blob:none \
+		--dry-run -a >out &&
+	test_grep "$OLD_SMALL" out &&
+	test_grep "$OLD_BIG" out &&
+	test_grep ! "$NEW_SMALL" out &&
+	test_grep ! "$NEW_BIG" out &&
+	test_grep ! "$LOCAL_BLOB" out &&
+	test_grep ! "$OLD_COMMIT" out &&
+
+	git -C partial repack --drop-filtered --filter=blob:none -a &&
+
+	git -C partial cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep ! "$OLD_SMALL" present &&
+	test_grep ! "$OLD_BIG" present &&
+	test_grep "$NEW_SMALL" present &&
+	test_grep "$NEW_BIG" present &&
+	test_grep "$LOCAL_BLOB" present &&
+	test_grep "$OLD_COMMIT" present &&
+	git -C partial fsck &&
+
+	# Dropped promisor blobs are lazily re-fetched cleanly on demand.
+	git -C partial cat-file -p "$OLD_COMMIT:file-small.txt" >refetched &&
+	echo "old small content" >expect &&
+	test_cmp expect refetched &&
+	git -C partial cat-file -p "$OLD_COMMIT:file-big.bin" >refetched-big &&
+	test-tool genrandom old-big 4096 >expect-big &&
+	test_cmp expect-big refetched-big &&
+	git -C partial fsck
+'
+
 test_done
-- 
gitgitgadget
