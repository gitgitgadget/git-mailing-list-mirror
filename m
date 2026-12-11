Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014256;
	b=KJZxndxkW/8w6NnBwJXESR7G80dY8o6apDs/t5MPt2qEPl80MSasIMDn1yVBWMV4N+Mw
	 JvnniaY07enl4HIleKwKGgswIWNe9KzCn7VY8MGkq5Od1yPofcNEZbKJUPjTgydMDvhnS
	 BgZcnhlC95cLSqun1fxHwyc4ws7EqZ+SqPfgVyvXfQwKu21jDYNO2HlFu55bc4pzWTghA
	 Af3TsBfLgiZaQTlBP/YR58odNTvdrvSEIb3EYa3ho2uzdzZC2Qr7fnPMXgD+HsWVE6TCh
	 eRUB47cfQq9/RAtgLTKi5Fl4+bpT41laIpRXPmqSEhjcS8qmluUP/dcx+durGW4LIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dneqShS+43SfQLSqdrerAIJrt7tgls7snw+IYqRjoAY=;
	b=TV61tnk1FfzJYxGgXg3nrDi8hhjsmZGhTpm0D7ARTioTsybj4REvbCmAyixjVd8t0Nu+
	 pthn9gUaeizsdCd2DR8UjmgUp0rcmE6PKbkKk1pvexxwIxay+Lil/TbdDnAeJKLH1n+I3
	 bNh0L1a3F/D28HXylZ61mi1uBrMVuvGavqj1QEDK8QwW5rz96AdQgozK40Ns1fn/ndgtg
	 t2u/s46c5O2u4bJSBPFGJv5VEYSCz4FCfRt7LO4DCx8B7jdV8XGP2PbCX0t8kIiDT6OOD
	 wjLvHN7xuYfbgV8TM+E5MW9Ht0Na0pb4LEuMDhpKqTD5XWefuPCJ/TC4LZPUwda4fKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8twHkUq;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DC7606A33E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DC7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8twHkUq
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso745566a12.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014255; x=1797619055; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dneqShS+43SfQLSqdrerAIJrt7tgls7snw+IYqRjoAY=;
        b=k8twHkUqyOnisMU+wMQmDAeEIPJ6dOxMT6jpeD0qP8T06R0k6ocwYgSNJKv0tFz6Ou
         4mGQsdkXUoXR/2T0Ok2hgcNBJfjsIA7BvQb7KQsiKLNgjDc6FOk1Pn5O8Z7WaNuGFEXW
         ehaeU+skuiK+0GiTjxjNjMVnoT6Z0cICUUVd3YqGwmLQ0PyHR0W/8z0AKFGnVl3it3Y/
         lkag24m5UkdFmSd62IfQc4F/ZmEbd7yXn+GMvih/Ygj2W1FLV2uJTHlGLaCvjGVkMXsq
         LC2LFeSSzKtnuybeWJpfIOQ0Ir/Vo4V/PtjwdQH5I/KHx9zdlWZIxCeNE41k3qfNj5Uw
         53ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014255; x=1797619055;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dneqShS+43SfQLSqdrerAIJrt7tgls7snw+IYqRjoAY=;
        b=rP/3NbC+S7vOrzYFrpzA8AvHBBPHv5g+K7A8m0986EdMhrMpNIoBxc05j6jNznLd7l
         /DJ5Zf0Q+I2CreKaLeLqkFhPqRuttrbQ1Dp+jYS5g6YCcpOYeLuX7+J8TZNkLC5wYf7Z
         bx8kGCZ0RHhbmwJZ3LtzfGC68b5WcmXW6I1FU7HAFfuD+ZqdsTy15CcZe7T33NJpU3pH
         aanGyIVyYZd7p0jP8PzuC+OnfMUwjDzlOrY2OOFlZtdaI5s9vH9OqxThmO8Ywd56abmC
         6q7V1a31SA30yBsIYsDKOeHIozHHNnE4mReQqdFY7Q7/oNdoI6XlD2kuKqZv1Q1Uxy+m
         ws2A==
X-Gm-Message-State: AB4q+uGM+5LCYIP2GeD8BPxqPBn1LpK93sWkPMzoeMG/+KXMQAIyTq7b
	ZQPnOo9lBR1t6/HBtFEOKmnGvXvpX6sQYwYCizpechS2XeYX1CPsr9prePnjYSDQ
X-Gm-Gg: AZFdTZfPDE97zfNGXhUInuVHlEYXFfifDfH//WNAlZm+wSBGlZCWYF2e0xf4dMQQxgc
	WHSj6r157Zme8EhCYMznszaxDT/akObrxawOnmp7KssBnFesyYiIUaS+hHMf+C1WgAHAIXMlOwt
	je3zEdnbHypZ/ooKMJJ8yusJbVmxzFXOGDlbQQnBkJGeMVD1XMwSiQAGwZimXB7GBy87LygX82c
	+IuQYXmS5gQiR7x56T4AAXWYBFLdz7JOwjlGeNKGpZSFTInKqBANfOEyU/LmjQErRetEXA5HRs9
	UB/TdgZEMCW1Lui+6Ncyw6eYlOvD8TidM1DPdOhraPiTE+wfKx3J3P0C7gEJql4zvfXxoziFHCj
	LRfhmEsbYUXi0fr80dnwfM9jg2lVkTTwImdNFb1a2mkKj4SHzqbHSkrSg7MO1DIIzkqrm3eWT9N
	xHSz7AXfUK80vHiBi3+KbUvutjHwkk+Oln74+EFLeNLTfDOl35GKnHDu88F2biSqY0sqb+I0DqI
	SUTLV4fo5ocuEAVbzuT9DsAXHy2fRoEwrp+7WaOtR/oO/n9G+I7RnRUtCOHuiYAGIeL9HFAId7o
	W0U6pOtTpph4CGG8S4lkkfwIPv5/ExLVMxW1wcRXRTIIxo/i8sbwGiOLef8BPuGbV9T83mxkKxB
	0Zc7clSgD
X-Received: by 2002:a17:90b:2f03:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b8ba80f6d6mr2712794a91.23.1797014255074;
        Fri, 11 Dec 2026 10:37:35 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm4712693a91.12.2026.12.11.10.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:34 -0800 (PST)
Message-Id: <a768187725ba5e69bd75b8b173d4f10681adfbac.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:26 +0000
Subject: [PATCH v2 2/7] repack: reject incompatible options with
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
index fbdfade87a..0a3cf9e91a 100644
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
@@ -307,15 +329,6 @@ int cmd_repack(int argc,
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
@@ -351,7 +364,13 @@ int cmd_repack(int argc,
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

