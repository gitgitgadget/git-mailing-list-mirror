Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672436;
	b=Y8ptdHb1KtktV3aU/kT5bteLYu53kcp11qFbC2kkP9OUbseZexOCbKuvkTXZGo5YZZC6
	 RVGhXj0dxtDHeqnOvbEqySy0ZuGqxTNB8w4FFGTHIsjYOFNBszqH1OFzZ9HWUQNmYKUsP
	 tJZvK81HRH1+YMarfPP+ko4xkpNgbTudT6nLliOUqOkxrFo7/ou/fVYwfof/v0leqb5Du
	 RpYR6za0Ujsp0IsPn0cF7Ni3WEVgY1YuIsoaeQLhXU/RLUQuxAs3koDaineoCifZerFeY
	 U7JVMu1ooWG3IyRLr3sFzdElEpQLkLEiJ5RRBLcXFRCufEGivxP8Lal9HvqDjVgbc8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
	b=4TZgSgWqYELSxgo9356WfA+UwC1pIc5zVuQtHynhubhhftNg0zH+ZYpbV7ca/uraLOGT
	 ueDP+OrdgTpjLvdVE2rm/yOqdyZZ5Zf5XmY+wILW2xINpkrosCq5PhPiJ3tfrYIZqFx92
	 PpieFS7dcJPgaWw3+7nOPOGAhGqrwPyFEPo+sCkGkQPsLKWb/FyY6s7d7cpcyFRQ3g1RE
	 vl7dbUoIIChFnaXbG31ile9E093xdPXEFo7m6GZ9zZZsCK59NTAfMHqVi7N1+ZEMGYW27
	 Zu2/BVpZJtZiHUKkAHVGIbLh6qgLLdAgVBU9O81R/YBwh9mcWKAQj2ThhUQBcyUxKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f6g5qXQn;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900A5606A334
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f6g5qXQn
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-863bc454a85so2252012a34.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672434; x=1797277234; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
        b=f6g5qXQnboiUGqSIaD13yrk57R0QsqH/SvM6+VCLSitmQ4Xlqem+0plID93DRuKVom
         VTBfr86Ce8VPDGbBv4Oj5PWRNO28o8mmCLhUv5OfQB9FwDYjiN+DksbpO9jPft+Tc+kr
         7iqvjBy1Gv4v/4qm438xVbGr6DUVoB7SXQblJ70yW3OQG8n16l5ITo8pf5gT4xD9M1wL
         guN0WHaw68ttlmYNvCS9fQlb5O19GSEUCxoU88wMOGyVpCnbIJJNtuY4OCToVQcm7DWH
         LI/WYry3/DGOf/Yw7YqwZznh9DIJbDvaCREIISQ8OH4SIdvzR8Sl/GPRIRim8S+hMh9a
         2A/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672434; x=1797277234;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
        b=baGTQe4fRjATM+83qsDtlybLkBRndn8nUEwrXygG1LaLBNkR9Z0i2hJuaWNTS6oVXm
         3KJM5gAKfkqNR+D30Gcq12B/W+yyN2wnyuOKtwRw/b98TWElLF8FDWWrZG+aYNpSdZk7
         2/WDHJ7kXMEdGkAAYv09SYYMiLIsUosrt5WhmC8byQVmEeXHYis6PddPj1R6MwhInL9V
         YgG8ifSS8+394F2567gZsTBLxVx0ToLWgApeiSQlp0HxJFzK08U9X/1Zi/p1b6U0gShV
         4Qfvl9WWvT/McX56NMXUJSyoagchTgVABrvoZLgJhjcq2Cepyaqdd15+fTmlmMX/o7yn
         Hr4g==
X-Gm-Message-State: APuU4Z8SanutQ638n8NOxBVCg479P2GaSxXSkrY/4UZSQ+O+RwzWr5FR
	89MVWdG9jiWAu50xbNbOZ6C2+qvuDCjZJpX3W295m5hF99V1tBD7qvvfryYDow==
X-Gm-Gg: AZFdTZf8cpvPYse1iMqyBYEfHYwYWKo3PyJaUja1wmZStY47+Lnef03l3RlzPwD08km
	KZAuUw76MuUj3TdvuYCe+u35a3Jqi8bSCjT7raUGIc14WByPfpVnPtbvUgsYk+UqgyxGSvHh8a5
	foW/X6zhe9pDMfLwhTElVcSc5rfGwWJkFjq7qnDKIASmmr2F94K6E2FhWIydgDifCaDvbzOzNNM
	xxaniUFHkWtk6LhjqwHQM2R81yr1oh8qyLbRFZoW8beifai63y4D7VQENd0YSua5nTEyJX9umye
	XP90D0523enCP35ZTRbz6xImR7fZ2s4KI3psgZLELXwOG7dzIa700dT+3nQXQcsybqjSednMyol
	3E+bO2wquH3I+2V52oWMm98Q9DOyQcvdZOAIKNhfWmhlQ88Up3MBQ083KsUgiFj9lA65hQZ9W9z
	1b23VRXj4EdA0AS4zZUMcpuPXtNdhcQ6hedsP7ay8TPsMLc/mYa3Y65+AugfHcsm7XiYc0ic4US
	EzLb6J3Jq9KjdYNSCtNABg9rtnxQoEqT9mmz53so1TYyHYEveK09221tA6V2wAL2sJlrtGiGkeR
	CuxWYaESQwAfXeJSOEx6qmYDAbiGr7dZLZaosh2tn5mTH9e9kC3X
X-Received: by 2002:a05:6808:1521:b0:50a:6fcf:d287 with SMTP id 5614622812f47-57f2080aeebmr9895339b6e.37.1796672434422;
        Mon, 07 Dec 2026 11:40:34 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750ed2sm8602338b6e.15.2026.12.07.11.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:33 -0800 (PST)
Message-Id: <6879a11cf978bd8a01d2e99934a36d5cb3e2b675.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:21 +0000
Subject: [PATCH 6/7] repack-filtered: iterate promisor packs in pack order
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

While scanning promisor packs for candidate blobs,
enumerate_promisor_blobs() iterates objects in index order and performs
a separate object-info lookup across all packs for every entry, silently
skipping objects whose type cannot be read.

Walk promisor packs in pack order instead and request the object type
directly from each pack entry. Also fail fast with an error if
iteration fails (for example on a corrupt or unreadable pack) instead of
silently continuing.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 repack-filtered.c               | 56 ++++++++++++++-------------------
 t/t7706-repack-drop-filtered.sh | 27 ++++++++++++++++
 2 files changed, 50 insertions(+), 33 deletions(-)

diff --git a/repack-filtered.c b/repack-filtered.c
index 204e076807..d798cf9563 100644
--- a/repack-filtered.c
+++ b/repack-filtered.c
@@ -70,31 +70,14 @@ int write_filtered_pack(const struct write_pack_opts *opts,
 				       names);
 }
 
-struct collect_cb_data {
-	struct repository *repo;
-	struct oidset *set;
-};
-
 static int collect_promisor_blob(const struct object_id *oid,
-				 struct object_info *oi UNUSED,
+				 struct object_info *oi,
 				 void *cb_data)
 {
-	struct collect_cb_data *data = cb_data;
-	struct object_info info = OBJECT_INFO_INIT;
-	enum object_type type;
-
-	info.typep = &type;
-
-	/*
-	 * Use OBJECT_INFO_SKIP_FETCH_OBJECT to avoid triggering a
-	 * lazy fetch while collecting promisor blobs.
-	 */
-	if (odb_read_object_info_extended(data->repo->objects, oid, &info,
-			OBJECT_INFO_SKIP_FETCH_OBJECT) < 0)
-		return 0;
+	struct oidset *set = cb_data;
 
-	if (type == OBJ_BLOB)
-		oidset_insert(data->set, oid);
+	if (*oi->typep == OBJ_BLOB)
+		oidset_insert(set, oid);
 
 	return 0;
 }
@@ -104,13 +87,14 @@ int enumerate_promisor_blobs(struct repository *repo,
 			     bool local_only,
 			     struct oidset *to_drop)
 {
-	struct oidset all_promisor_blobs = OIDSET_INIT;
-	struct collect_cb_data cb = {
-		.repo = repo,
-		.set = &all_promisor_blobs
+	enum object_type type;
+	struct object_info req = {
+		.typep = &type,
 	};
+	struct oidset all_promisor_blobs = OIDSET_INIT;
 	enum odb_for_each_object_flags flags =
 		ODB_FOR_EACH_OBJECT_PROMISOR_ONLY |
+		ODB_FOR_EACH_OBJECT_PACK_ORDER |
 		ODB_FOR_EACH_OBJECT_SKIP_IN_CORE_KEPT_PACKS;
 	int ret = 0;
 
@@ -124,10 +108,12 @@ int enumerate_promisor_blobs(struct repository *repo,
 	 * blob:limit filter and a promisor remote are present before
 	 * calling this function.
 	 *
-	 * Walk only promisor objects. Every object visited here is a
-	 * promisor object, so it is recoverable from the promisor remote
-	 * as long as the remote still has it, the same assumption the rest
-	 * of partial clone relies on.
+	 * Walk only promisor objects in pack order, requesting object type
+	 * directly from each pack entry to avoid per-object type lookups
+	 * across all packs. Every object visited here is a promisor object,
+	 * so it is recoverable from the promisor remote as long as the remote
+	 * still has it, the same assumption the rest of partial clone relies
+	 * on.
 	 *
 	 * We do not use write_filtered_pack() here because git repack
 	 * routes promisor objects through repack_promisor_objects()
@@ -135,14 +121,18 @@ int enumerate_promisor_blobs(struct repository *repo,
 	 * contains promisor blobs. Direct enumeration via
 	 * ODB_FOR_EACH_OBJECT_PROMISOR_ONLY is the correct approach.
 	 */
-	ret = odb_for_each_object(repo->objects, NULL,
-				  collect_promisor_blob, &cb, flags);
-	if (ret)
+	ret = odb_for_each_object(repo->objects, &req,
+				  collect_promisor_blob, &all_promisor_blobs,
+				  flags);
+	if (ret) {
+		if (ret < 0)
+			ret = error(_("failed to enumerate promisor objects"));
 		goto cleanup;
+	}
 
 	/*
 	 * Apply the filter to find which blobs exceed the threshold.
-	 * The caller has to_drop and is responsible for clearing it.
+	 * The caller owns to_drop and is responsible for clearing it.
 	 */
 	ret = list_objects_filter__filter_oidset(repo,
 		filter,
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index 9e6bce07cc..3f1136f06e 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -821,4 +821,31 @@ test_expect_success 'repack without -l repacks alternate .keep promisor packs' '
 	test_grep ! "$ALT_BIG" drop-present
 '
 
+test_expect_success '--drop-filtered fails with exit code 1 on corrupt promisor pack' '
+	test_when_finished "rm -rf corrupt-repo" &&
+	test_create_repo corrupt-repo &&
+	test_commit -C corrupt-repo base &&
+	git -C corrupt-repo config core.repositoryformatversion 1 &&
+	git -C corrupt-repo config extensions.partialclone origin &&
+	git -C corrupt-repo config remote.origin.promisor true &&
+	git -C corrupt-repo config remote.origin.url "." &&
+
+	test-tool genrandom corrupt-blob 4096 >corrupt-blob &&
+	OID=$(git -C corrupt-repo hash-object -w --stdin <corrupt-blob) &&
+	HASH=$(printf "%s\n" "$OID" |
+		git -C corrupt-repo pack-objects .git/objects/pack/pack) &&
+	>"corrupt-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object corrupt-repo "$OID" &&
+
+	# Corrupt the first packed object type/size header byte while leaving
+	# the pack header and .idx valid so reading the object type during
+	# pack-order enumeration fails.
+	chmod +w "corrupt-repo/.git/objects/pack/pack-$HASH.pack" &&
+	echo | dd of="corrupt-repo/.git/objects/pack/pack-$HASH.pack" \
+		count=1 bs=1 conv=notrunc seek=12 &&
+	test_expect_code 1 git -C corrupt-repo repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a 2>err &&
+	test_grep "failed to enumerate promisor objects" err
+'
+
 test_done
-- 
gitgitgadget

