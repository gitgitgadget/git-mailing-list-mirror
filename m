Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014261;
	b=zUgrmhoZCDBc4ZudOXSoxCSf5/DCasCZ0meSafkcHQXZqbXUUuYAjpvG7zhPxBG8+D1L
	 QzfHviitNRVmp7+NId53KuRuHnUUyrfKDL9DPinOKyVYybys+5AhEz8tbnc1Seqj3517b
	 THWxx4f40YhfUOj1yijBu9jINgd5SDp+MBZ86t98cZOHnbxJ4ZPnlLQFvUi/LHdAXx9p8
	 oyTngpNJfQePytufvYal1GGQ6oR2ju33f/X1YVmHK0TTJWcFl6LTeuWNHD7IYC0D6vhcS
	 ml1KILpVpWiW0pCxYjuLodC3AZ5lTpQaka3KPOZ/Wmv2oH7n+adnJlnRK9R6m7SPBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=cLltsmcvtJ20M4QovxNbgPe4v8mwMqGlFn4IvJzBt4Q=;
	b=RQyGvxamHFmkZg0CBXUbOKzyJ9Rlx6x56OSOSh9HIqckAwnxF7ZEmEHfKZzEcdF/RdsO
	 VoecU3n6kz1Q16M+tL+bjBKeZZrWRH7d7GBvf+rGGKQU01yK/ZSJjWFppYdiCV2Erc2PJ
	 G/xqGqOfMCjBpzTVxiOlWUqLIi/+lD0WliiYOo2U1KtHxLAr6qgOsI12A2MVtbsbRPxu2
	 bsjZR5DyVbaPPZ4gPzpFMpwnBe7MDZfgtR+BrUl+uOhNYDTnVvnkufapMb2N8+GvtsXYF
	 hZYhFwdXT06O/kIJj94nKCT7QIIhIirhmHcKaxhJEUvNmaRghBmoqONMgKm8DFAQUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLurcaPg;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8AD606A686
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8AD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLurcaPg
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so938757b3a.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014261; x=1797619061; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cLltsmcvtJ20M4QovxNbgPe4v8mwMqGlFn4IvJzBt4Q=;
        b=PLurcaPg7KIAvcZVxmYiNdhp5APTF8ho0AI3SG10UJKCo7o3xKhBx1b9KmmGJegAAO
         Y07HPHeV/bUBmFbgorRYvcaxp8kPSaaGWLzkmzp36QWpAjq9VBDW/8n9CyULLrFly6RG
         VewLxpBppnxYJSSa/fnBj/zedFt9m6MV9ki2tCzjKdAq4JsYSHP9Ob7jUpKxgAnUr3/0
         cw5aOSEjpNDYz928R/iqyc0J6ViNaMYt7KtsZf/zsw8mlmYYR+3CBoU0r//eet/Q+BH6
         nY4CoyxkyAlRCL3O7vnNFvdBTOkI24vkSxbMsxeb7e+evM+rG5HtvJXgI5ie8PkHNpvr
         eR5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014261; x=1797619061;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLltsmcvtJ20M4QovxNbgPe4v8mwMqGlFn4IvJzBt4Q=;
        b=RyjsqxNjU2fEY61Zc/xvOQkFnXm4kAPACembAufzUVghChToJSGyuRbhx42/o97Qps
         j/yuEgrgkrKClCYy8WdxwxvwznrC6RSmMybK5qtRLOEMB4t6EiC0PtQRPQMAhcnoDZMK
         zi2dODOUnWmvvnyvwCvjMNfc23R65ciPEDUmhxlBdJHoxe2c09i+BzB/IUoJj3OpriII
         i6Kq2KlcQZvTDNkzH1enjWmqKZEPZJwEnOl1QCyaXdPAMvmKcsM7qCp6nBbhuVGhHY/O
         9ambn0/9N4kMjuwufJ/cvXEokcuEkaCgIhsX/gKOc30DEVtkmJTYmn7soWbepcDFEj3v
         2tGg==
X-Gm-Message-State: APuU4Z/m8zg+9AL3zPMaTehgHiWlL6IDjX/4qJqP4w/YMoJs7+9hPgRM
	cL2JhxBlDVX7YQQlNBriqUOJtPmu3rL+Q3pYzPaDxQ81LXSqwh5cuvX0d7M3ZoM2
X-Gm-Gg: AZFdTZd/3/9bFuH4Yfh1syC3tYD2B+e0A3tmzJBL0Uk3/1H3ijIB6xLQ1FLiMEjYgsn
	LOlU2f3z4rQygIn8ie9T/VJuRqjXFnAfA194mLgRePNfNDx6f6Wi7EWP1zMaIxJ9pIL/C2k8pE6
	DgkcjTb+sXlLfQx02BsHLZKi0eqhLfSd818yZRPVtr2UBtT++PsZSYoqTY3Uk988rYunFKAwdjV
	pFfVsyHOdYUOf/XyWngpwPFhGlSp2nFle3yhVehTIACTl5lRwl+8RVAuh2IHCl55jqYPPd7xKdO
	lvaqfuUJxrWfwMjTh8ArnaNwMV60o7z81zAE1ik7IkyN9THkpkk7A8XQpyWUN8EkaNKBhqwWS4S
	+aNiro2l/ygZxqWE7/p8LUuZ9MU2V+Zh+FMBH+s/+orNwl9dKttCXyiouggWHanqARGcmni9ZYO
	j1JQWUIUkWro/wv5Hn9EkUGrns8NhNO0JIG//CdhA62o0vWUbH5V6jvDTv7TuofhKfCt/MhYu4c
	+3ERmBaPgjCbrBSt/y+KAnf0bAw4ukiyjdWE9CWo76YpnjPBMce2wjbeJYpc9TBIZwPlyRa3yt8
	fhH04TKypruPy/zJcx/nTW/E4IlEJnNWmavpAOipJ4FmgyEbcfzjfb11DHvhNGvDbxCqh4Busx2
	S694w7qZbR9jk20zMLpu+ybrYdTfu
X-Received: by 2002:a05:6a00:813:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8e7c43ac421mr3690221b3a.6.1797014260650;
        Fri, 11 Dec 2026 10:37:40 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f78748sm2330402b3a.22.2026.12.11.10.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:40 -0800 (PST)
Message-Id: <6feec1786f8eaeff947b4f94d4c2770a8efa9a16.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:31 +0000
Subject: [PATCH v2 7/7] repack: support --filter=blob:none with
 --drop-filtered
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
index c36ef09968..32a98706ee 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -321,11 +321,14 @@ int cmd_repack(int argc,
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
