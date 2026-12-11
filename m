Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014260;
	b=vHaDbe2362XbRPBUeVqv78oDj7xQmQPS2UBGJOKCAQTwfYoTW7hzfqtaQYTCdZd9loBe
	 RDTmud4i2i6WfNYSjhE7h3f46DfMRe6ovC464C7NJNPrgC0IDfi6TZqi5A19PrDMyWNkS
	 tekRbIz4WI0BwsFnUwZS0xgzqLaRgjOljEm1MSVv7r13ltipWjTaaXWEH2+9+CVMFXHnR
	 sm8MI6J41S7NNsYfakVjSpnI4RSZlFCXK6IQD/jTkjOfge+v9H/vcEmi25sDglVlLAsqY
	 1XiBbsGosyM5mNDwHCyXsC2vCZy9Mr049qxCL07+5Tj5jclazdsEOwqTVD5l+BEdqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
	b=EldI9C9MKAa4wsIrIfc+I28Fk6TeqvI4k49Y2iXWF0Am1LqZmYDKz8MppZcBk4noi1yz
	 xNTpRl2h2D5Moh+dCJoQRmrPg6TvMb7HzG7KLI7zRNK8GQkZym5KZ5hgQZJlfVgbp0MYv
	 s0Ed7/ObgL9tHB7INrSHeq9XXuftmXh+thy2LYEzwuk50Rfhaj6jKYv8lioC2No+4UQfB
	 /EHxl65PQl/f8gkTUgfm6jX4qoKrqPUrWlgc3SbssUPpevsEPl1JQ2I9/rz9PtC533mYg
	 StssknUXLSDAvTV9OOLpf9wpcrBdA/H0PlATjlaS2jt5v37P7AjLvG86uXExvYj7OiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1kddnr5;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718A2606A33E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718A2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1kddnr5
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1991bec28so462564a12.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014260; x=1797619060; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
        b=P1kddnr5hkw77Va2gDWUp1/ychGaSU5DH4VSfYIdYe5u7EYkB2+dy0eqP2/5zXwjm5
         rQw6e2qnygPkAAdikX+tFxzI2JNqd1q09YaR96U5LAytjQ2q5gob/2mMzfnfI9QLTBrW
         RfXB9u6iPgQWOinj9LEZlNDqJpzkoYw3sTUU3tDCgIE3B8wHLJvLbn63gQS0PVsJXwsy
         Buf853/dVrZrDF1h03RpkL5rpCV6ac0OcqwLteSufEer6gMW7gf5aLvjMkFM0FxuF2yl
         72yg40NxOGgR0ZO49B914mAIwaC+KAd6i3+hVF5Mb7eMirfKp+XhYSmBViRykv2fwdDa
         w25w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014260; x=1797619060;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RKd5Z4dtOPeD/qxImIBPnyxsDRpHhDZP4kbOtbJJwYA=;
        b=MCsk7FuwsE+9DBjfl746xQGpbIy+kT0XvKHs20YUj4KvXjaQOGOb+L2U+aW0T6kUmQ
         DhOoW5aKOFTatnTOP8zYMDqB2KHah2HyjZ/kH9rhDNEnBtgB/QI1h4DsXtTMnTZdGMjt
         ATt4GRf0+3wOCrv85YLhPSeYPN1G3HCNAq+gwOe+4a72yB+lmtJPpeJ7WOc2IPOpSQiN
         /2Hk17h1BPFTWIOa1vPdVXGH+g++SA2dI7y1/yvZhAJkuV6+gpYzvOqKuvU5nujIWHB4
         TppveFA9JIGq0//4XwVi2TnboPIDQuZaL2lrIzUNFIMhvKu5LyufmYG3ie6K35Jzox5B
         qCFw==
X-Gm-Message-State: APuU4Z9MIVPxmfb2wjYEEMKpExBfomfA/u6XH2ZAdv2XibxUKn9Faj65
	uIknBybp7qmBQ1kH+ld/k+tgecEQekz3KNUzSmvbI2YbcrlEWEk1CmRHAwCGi5yg
X-Gm-Gg: AZFdTZcqQw5h59oIfBg3DHku86uzveAEH9Q5dnlyYquUuJSmZVT4tdsY4WtqJ/X4K4u
	xErrk7ZPWoJTogb642OXVPEpnaQezDFlMcY6UVNa6e7gObcoQkj0pdJ1Eex/GE1xs9rLvwjvzrd
	rdvT75sohakMbQqgwbEtyXPgu3XYFY1CdRR+jf17UusoMqOXFY6dz1pY3idefFeR5w6AK3VHIQ5
	O8uQiX8dLa+mXGCgrlzNtAZDmZuLy3JRRVMqI3Hvn2D6NZ7rIBF7rXv6G/9vd+iF6iTZQQTpbLl
	PtnQYPq1d+kYV1QkVaY8LYiDvStbhniwDnCX1xi8iR6R/pOoW1ezQ3jxD2rbdMBhyO5EthFvUEZ
	K1Z2M0eqG2rrqXhic55ZyEeEdPsQkvTc75224X5U71hHWRqWAqBmuIZP3kZbrM1ObfEOpfdkW9/
	OuoSFQzrei1e5ZH1Hur1EMJ9ifNO5PTCv7S14K+zmA7wzqZytKSabAOTUsYiColM1M1RF6fj049
	MzqDYEa7ccLZxCKWe+1s4+3T2WkAoKHqeAxHLYAQNHxU1IW29/QTHKjzq//HnOQY1DPnkErmt3d
	Mkm3I2gIv6pTBxcJ4jLTu48pBCvnqdSa4Pbr0T0dUgna/lp/JJ515Q2T3ED+qBKUu/QdfCzhB3K
	wOye9OA==
X-Received: by 2002:a05:6a21:e113:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41f328956cbmr3536051637.53.1797014259655;
        Fri, 11 Dec 2026 10:37:39 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cc1989sm2181498a12.29.2026.12.11.10.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:39 -0800 (PST)
Message-Id: <a3e66fc2d38d0405db62fdfcedcbbea01a44a38b.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:30 +0000
Subject: [PATCH v2 6/7] repack-filtered: iterate promisor packs in pack order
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

