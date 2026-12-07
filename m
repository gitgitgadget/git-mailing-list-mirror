Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672430;
	b=fabkTDsAmVog7HCFPejZm7/ND5Ls3CJp+vykkvQvPwv9bZXFH9rFtibNKl0HJ+L4jLb7
	 5Dk2sqTHxBNy4cwMQHOFwZvv873FQT8112MOQxqmQ6NwGSGDzzy3LmCGHwasaNFlStz1s
	 uUOzeJMxw+GaepXMN2Rf43UCpuLwsj68DDZx/pZmMKyT69zLSjOaH0VygxFGreg7qMK56
	 gzCET1LF9OefadfIaI+RhNEdxx43/l6OW+0D5FFgeOm0x/iv29tfb8MmxWeH0hvXnDs8G
	 1eP7wbcuIgpCB+7riufoidmZA1ELZNdi/Q9RSUJMFaayITth9uRoAdrJIhxFEG8xVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=WEzEUhZy1C97ZhLkTUE7I24lEnz/ds7LKhprHjIH+oY=;
	b=C3GsUu+bKAlUDgPNiE2HBRxzwOIo4Fd9G4Xw/tvNpFOzsUw3TLcy4l3lIEL17oASdeWM
	 g3m3PG0+sutzLwuYvvUMz+5yBP26B4vIoH0CH+fi1yqpLF8Y/KFsniignU0kiCa/NUwWM
	 cYc63G7OUs7JN3Y8DDqKEjpVpHwk9nhN9Y6bd4pIsjAS1OdCQy13emgy2yopckVYt814p
	 URvYsIsyfpBU+E966GDSGmH64tc7Taxv4+ntf854ctU4gXTxzOGl+/TFpCe7chbv9WlfH
	 ctAsuq6oWeqicKW/5SpUPDg2a1wPZ9Wkps5obUPgOKKfsU69QpclRmo1OuZwFEoilyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcMwLMOD;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E18606A334
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E18606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcMwLMOD
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b47eede22so2341277eaf.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672429; x=1797277229; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WEzEUhZy1C97ZhLkTUE7I24lEnz/ds7LKhprHjIH+oY=;
        b=PcMwLMODsbVGW2EMkrt2B+2iCkFWZwhk8SkzB0+A4kWga+SjsErjdLHl4jqwDOhWih
         NI9JABknAUNzNAef4hpbdqu6IiRldF94xRDK8LTycnBBC0GXStqHtyErA2vABplpOCur
         1BaFCmbcKsAMOfMI61VCUuAkcBPOdzofptzzTlVvEn0CUEZuEGPNuU2E3qRDLAYAtF7P
         3k+p0uafoNU9hQx/B8VFuqlza5sEPYbVYebJoL+KjnCau5SFvHdcmviDWk6i6F/g3+ms
         yMIFCqOhRL/U7qerXyUQMhNqSty07p5BLWP+mc5JgCPfFOjeviMln/6n4g7i04Wj5B4F
         dchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672429; x=1797277229;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WEzEUhZy1C97ZhLkTUE7I24lEnz/ds7LKhprHjIH+oY=;
        b=U7xJMbMk4IGKagMOBnGHssW8t91soRC7KMn9XK0DlmG6LYEQ2z4qFca8gQUoJNuGex
         aJU2hNalNDXq0VmLfXXeGJwQ/fLX/dIh+6FREt5kNzvgWNubSuPc2rU+nhlpydGP+pEY
         LfVMiwhApTdlnFJehWg4q1SgZPTp1t3pMK+3lVPTtvrQQjXT1ElW9Td6xBfNexhJTDY7
         U45rHL2tSeIKFEjDh7JOqP4rAv2ilvrECDl+fsRIpIdr9AIKf2w8YLtIicF4nC2Evb6A
         dh9b5kgKKLCAiNBmdBHCJlj08Mz5ZCoMZKes12tvht7NcMMFd/suA51/Lc5eAXdHW2b7
         39rQ==
X-Gm-Message-State: APuU4Z+sj6RPD4UHKL4Zx23vs7eBfxQPNON/ishwxl9QVja4+Y84JnBc
	wMrju94ui3jafXemnb2lDlfAF/91ouAgKcBgHRiRZg46d9TQ+1nZ0NhUVADoOjsj
X-Gm-Gg: AZFdTZf5PGYgxvOJGy/zuW5g2fDsHabOqT75L9IVRmEYLTpmTZaOmNKkAnqkDehMh2W
	wkypc6CCuzozOvKskhoX+zJ33R3M9jeuMtZAZud+ONQXldK/ryvmATZdpK836OLwqjqePOSA1Fl
	/s9WPgZRu0a+JLyKm+cj9q3csWSfRefgETOwwb7qq8NKU/uam4qoNi0nSOnJlXa/LiDWqYJHYD9
	Sx/3enceHCQhDOsSA55cs/0nCVHvnXXlQL+SSq0XP4xIuaMsV0/XrT1eRX3pKGE5SKcgo/6RjAz
	n9LULezP91oQrJIwdaHxL6carEzyN3urn259eJTHo+8mFla5837qz5flQ0gDuMJSduhaVWdV6P3
	vk5be8QBxWncCB/okPI1UoazDu1qg86WY4+VEF7OlI4l+EvwnDq9IZ+GjoTgsthhQan3aSMby7f
	FjZZDR2bN2jeVuCyiDJs1NGq3Ak9rNmuUu8tR3b1gsYTgqmJpb7H6FiC2UW/FdpNJ3lOmqMyA2e
	+WWAMHvpW/vu+NM2yl2zmvm9vU0oQpXogP+UNsHTys9bIxpJa5Q2TKAIS7NhQiG6oZVW5KEp705
	+PQXal32dKuoLxFj5DXgZgMRWi3qL0s=
X-Received: by 2002:a05:6820:1381:b0:71b:817f:63aa with SMTP id 006d021491bc7-71bf2071a4emr9288361eaf.30.1796672428852;
        Mon, 07 Dec 2026 11:40:28 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11442911a34.18.2026.12.07.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:28 -0800 (PST)
Message-Id: <5d556a9ef190c0c28edba364ff9d1343a6291607.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:17 +0000
Subject: [PATCH 2/7] repack: reject incompatible options with --drop-filtered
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

Several repack options defeat or conflict with --drop-filtered:

 - -A and --unpack-unreachable loosen objects omitted from the new pack,
   turning dropped promisor blobs into loose objects instead of removing
   them.

 - -k/--keep-unreachable and --cruft copy omitted objects into the
   non-promisor or cruft pack instead of dropping them.

 - --geometric conflicts with -a, which --drop-filtered requires, and
   should fail before --dry-run walks the object database.

 - --write-midx=incremental leaves existing MIDX-covered packs on disk,
   so dropped blobs are not reclaimed while surviving objects are
   duplicated.

 - --pack-kept-objects copies objects out of .keep packs while leaving
   the .keep packs on disk, preventing filtered blobs in them from being
   reclaimed.

Reject these options when combined with --drop-filtered. Following the
existing handling of -b and repack.writeBitmaps, reject an explicit
--pack-kept-objects on the command line while silently disabling
repack.packKeptObjects=true from configuration for the command. Also
document that, as with -a -d, unreachable packed objects and existing
cruft packs are pruned immediately.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/git-repack.adoc   | 14 ++++---
 builtin/repack.c                | 41 ++++++++++++++------
 t/t7706-repack-drop-filtered.sh | 66 +++++++++++++++++++++++++++++++++
 3 files changed, 105 insertions(+), 16 deletions(-)

diff --git a/Documentation/git-repack.adoc b/Documentation/git-repack.adoc
index 64295421bc..46e0289032 100644
--- a/Documentation/git-repack.adoc
+++ b/Documentation/git-repack.adoc
@@ -200,11 +200,15 @@ and refuses to run otherwise.
 This option requires `-a`, and implies `-d`: the objects are dropped by
 rebuilding the promisor pack without them and then removing the now
 redundant old packs, so the redundant packs must be deleted for the
-space to actually be reclaimed. It is incompatible with `--filter-to`
-and with bitmap writing (`-b`/`--write-bitmap-index`), since filtering
-breaks the single-pack closure that bitmaps require. A bitmap setting
-coming from configuration is silently disabled for the duration of the
-command.
+space to actually be reclaimed. It is incompatible with `--filter-to`,
+`-A`, `--unpack-unreachable`, `-k`/`--keep-unreachable`, `--cruft`,
+`--geometric`, and `--write-midx=incremental`. It is also incompatible
+with explicit `-b`/`--write-bitmap-index` (since filtering breaks the
+single-pack closure that bitmaps require) and `--pack-kept-objects`
+(since `.keep` packs are never deleted); bitmap and kept-object packing
+settings coming from configuration are silently disabled for the
+duration of the command. As with `-a -d`, unreachable packed objects
+and existing cruft packs are pruned immediately.
 +
 As a convenience, since dropped objects remain recoverable by lazy fetch,
 `--drop-filtered` refuses to run while another operation
diff --git a/builtin/repack.c b/builtin/repack.c
index 6c089c6faf..d28d1bfb19 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -187,6 +187,7 @@ int cmd_repack(int argc,
 	const char *opt_window_memory = NULL;
 	const char *opt_depth = NULL;
 	const char *opt_threads = NULL;
+	int opt_pack_kept_objects = -1;
 	unsigned long combine_cruft_below_size = 0ul;
 
 	struct option builtin_repack_options[] = {
@@ -240,7 +241,7 @@ int cmd_repack(int argc,
 		OPT_UNSIGNED(0, "max-pack-size", &po_args.max_pack_size,
 			     N_("maximum size of each packfile")),
 		OPT_PARSE_LIST_OBJECTS_FILTER(&po_args.filter_options),
-		OPT_BOOL(0, "pack-kept-objects", &po_args.pack_kept_objects,
+		OPT_BOOL(0, "pack-kept-objects", &opt_pack_kept_objects,
 				N_("repack objects in packs marked with .keep")),
 		OPT_STRING_LIST(0, "keep-pack", &keep_pack_list, N_("name"),
 				N_("do not repack this pack")),
@@ -282,9 +283,30 @@ int cmd_repack(int argc,
 	po_args.window_memory = xstrdup_or_null(opt_window_memory);
 	po_args.depth = xstrdup_or_null(opt_depth);
 	po_args.threads = xstrdup_or_null(opt_threads);
+	if (opt_pack_kept_objects >= 0)
+		po_args.pack_kept_objects = opt_pack_kept_objects;
 
 	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
-		!!filter_to, "--filter-to");
+				  !!filter_to, "--filter-to");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  pack_everything & LOOSEN_UNREACHABLE, "-A");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  !!unpack_unreachable, "--unpack-unreachable");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  keep_unreachable, "-k/--keep-unreachable");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  pack_everything & PACK_CRUFT, "--cruft");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  !!geometry.split_factor, "--geometric");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  write_midx == REPACK_WRITE_MIDX_INCREMENTAL,
+				  "--write-midx=incremental");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  opt_pack_kept_objects > 0,
+				  "--pack-kept-objects");
+	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
+				  write_bitmaps_given && write_bitmaps > 0,
+				  "--write-bitmap-index");
 
 	if (dry_run && !drop_filtered)
 		die(_("--dry-run only takes effect with --drop-filtered"));
@@ -303,15 +325,6 @@ int cmd_repack(int argc,
 		if (po_args.filter_options.choice != LOFC_BLOB_LIMIT)
 			die(_("--drop-filtered only supports --filter=blob:limit=<n> for now"));
 
-		/*
-		 * An explicit -b on the command line is a conflict we have to
-		 * report; a bitmap setting from config is silently overridden
-		 * for the duration of the command.
-		 */
-		if (write_bitmaps_given && write_bitmaps > 0)
-			die(_("options '%s' and '%s' cannot be used together"),
-				"--drop-filtered", "--write-bitmap-index");
-
 		/*
 		 * Without a promisor remote there is nowhere to re-fetch the
 		 * dropped objects from, so dropping them would be permanent
@@ -347,7 +360,13 @@ int cmd_repack(int argc,
 			wt_status_state_free_buffers(&state);
 		}
 
+		/*
+		 * Explicit -b or --pack-kept-objects on the command line were
+		 * rejected above; silently override config-derived settings
+		 * for the duration of the command.
+		 */
 		write_bitmaps = 0;
+		po_args.pack_kept_objects = 0;
 
 		/*
 		 * Dropping objects means rebuilding the promisor packs
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index d487738db1..3faeb5f082 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -80,6 +80,45 @@ test_expect_success '--drop-filtered fails without a promisor remote' '
 	test_grep "drop-filtered requires a promisor remote" err
 '
 
+test_expect_success '--drop-filtered rejects incompatible repack options' '
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -A 2>err &&
+	test_grep "options .--drop-filtered. and .-A. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a --unpack-unreachable=now 2>err &&
+	test_grep "options .--drop-filtered. and .--unpack-unreachable. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a -k 2>err &&
+	test_grep "options .--drop-filtered. and .-k/--keep-unreachable. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run --cruft 2>err &&
+	test_grep "options .--drop-filtered. and .--cruft. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a --cruft 2>err &&
+	test_grep "options .--drop-filtered. and .--cruft. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a --geometric=2 2>err &&
+	test_grep "options .--drop-filtered. and .--geometric. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a --write-midx=incremental 2>err &&
+	test_grep "options .--drop-filtered. and .--write-midx=incremental. cannot be used together" err &&
+
+	test_must_fail git -C plain.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a --pack-kept-objects 2>err &&
+	test_grep "options .--drop-filtered. and .--pack-kept-objects. cannot be used together" err &&
+
+	test_must_fail git -C plain.git -c repack.packKeptObjects=true \
+		repack --drop-filtered --filter=blob:limit=1k --dry-run -a \
+		--pack-kept-objects 2>err &&
+	test_grep "options .--drop-filtered. and .--pack-kept-objects. cannot be used together" err
+'
+
 # Enumeration tests using promisor pack
 test_expect_success 'setup repo with a promisor remote' '
 	rm -rf repo &&
@@ -242,4 +281,31 @@ test_expect_success '--drop-filtered preserves packed local blobs' '
 	git -C local-repo cat-file -e "$LOCAL_BLOB"
 '
 
+test_expect_success '--pack-kept-objects still packs kept objects without --drop-filtered' '
+	test_when_finished "rm -rf normal-keep" &&
+	test_create_repo normal-keep &&
+	test_commit -C normal-keep kept-commit &&
+	KEPT_OID=$(git -C normal-keep rev-parse HEAD:kept-commit.t) &&
+	git -C normal-keep repack -a -d &&
+	for p in normal-keep/.git/objects/pack/pack-*.pack
+	do
+		KEPT_PACK="$p" || return 1
+	done &&
+	>"${KEPT_PACK%.pack}.keep" &&
+
+	test_commit -C normal-keep second-commit &&
+	git -C normal-keep repack -a -d --pack-kept-objects &&
+
+	>new-objects &&
+	for p in normal-keep/.git/objects/pack/pack-*.pack
+	do
+		if test "$p" != "$KEPT_PACK"
+		then
+			git -C normal-keep verify-pack -v "${p#normal-keep/}" >>new-objects ||
+				return 1
+		fi
+	done &&
+	test_grep "$KEPT_OID" new-objects
+'
+
 test_done
-- 
gitgitgadget

