Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075925;
	b=RhYVilBVzVrmZkWXn41gf3oUKwEAwIVjWVUM6tMsZsWTC/a8++Y1xCE95fmj3sCS0UfQ
	 BYqKYt8KRZJ/Tiqpirk0Jv2oyD2pbIKDDX076aqh4reRrfURoUj9dy95u6kl6FPqIzRFn
	 rX/zkczx3/eH+B+sgOyKMLuwQBpZLWLyooZgMlMbaM87bNx+9zXzSkYuPXyg5LQVZ4W9/
	 UJi4Ux/Irxu+zBk5ZvHmRu1sgrCLmO+yjCdmURiwS5lkdpYBH7m3miphTTPSC5vzTBJe5
	 EvZ46EFdwiTuGVYEBB6ze9J2O8Lge5SRzxTRnaNC+k8ZRNjONXZzkkm2xPHyyxXaIjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J4o3K8knKSn/j1mfc14UVf96j4/0icTgia0FriBf594=;
	b=OB7QMVKQ3dueR/SGIzedtF9cLIqspdvGCN6H59EqJjzaR3hsqVR69/Pfr0XWL/Fp0/o7
	 RrL9MmBRBwvtA28CkU0CaV4hoD3+ew3OHE82njO+Ebn2N4jkdLqFWBn2Fbn02FUla3N9S
	 q9mArhawa0w6PrATWZF0zBzfpOkSmMS83miSbbQ9sWHs5+g1Gui1ggI27f9Rcy04Nk1yP
	 eLn9/tiBe6Prd/hTEIrMx4yGqhyJUQ1+uLpbSJSh1fWeytyd0+mVyt3E6VBu7tvJ+ZUdF
	 kXgJ+JIg+MxjhHj5XAJpLAErIFVRpOhZqKhfTmJFvUPq+zKqhUtnj/3iBN4BA6i/DYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNyqTlfD;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3049A606A32F
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3049A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNyqTlfD
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-717080a2d50so10195087eaf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075924; x=1796680724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4o3K8knKSn/j1mfc14UVf96j4/0icTgia0FriBf594=;
        b=bNyqTlfDoyqaKAmy+6RLazRS/dMvYSERVwJrDnoLlIveDMJlpIVXyT9KNJThH76DbH
         fCI/mmbUZgUQmNvK+9bN4A/r2ZiCV9R3cmIHabM8/ZWAPKhKxxqLEwFXzt+sdoznu7kT
         iNg69MDrtxjTndG4ic761DyE5NeP1JCXgrmbUOeZau5lIbqooipsROpq2bgCy7/c2DWY
         qlxi4hcjy/oqprrIeThZ4Yv8ZKhr6GZPrUmi1RtmyhanMyilaHoAtZrr57YHX84qzx30
         TP0GGK4+jDFyh4/RjsIZ8xYXzAIJe/90DKK2Pp4kEIwVR18d+MUvKSRdKPutBUWstEIo
         PVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075924; x=1796680724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4o3K8knKSn/j1mfc14UVf96j4/0icTgia0FriBf594=;
        b=mvM9A8sqgNOdAaBBqZPF0RDUuAoyGsPJRGF+c0eNfcH0UvXBOqaSgzdq4kAit9ETBy
         rkJ5HwCZh8QvhWvHzjMPhW4MFPKFOjbCacX1lZEw+To3FVeGIJTVO3ZDKkOHn8cEPDpu
         YC18DYKGbv6HchYoYROXaJQMBB5qV7erEP1+KWzAwz0hZPqOb3xJtHCsD0CdcR6bvxJM
         83FLOJQZfEhq9f3M2RLnlWtcdrFcj414Vz4YeM3locpzcNMn4nwSno5CuChssttjpuw1
         VX5KB2p/u41C/9btTZWe+i7/ck4UQsgMw/Jr3Jaqhgq0vujd8OVQPTE/oz3ZmaI8hdKA
         /vrg==
X-Gm-Message-State: APuU4Z9xBvLpwwYaLEfSW4NqVBFMjOf4DkOIdL0N6oNX2mU1yX+Hi3FM
	WJtIEwoGmUHSP3MSC1GLC+9YCK3hCadaFbbUldKdlAijMNBU3stz2lG8vKp3lA==
X-Gm-Gg: AZFdTZe75zn2YZjcgtwsZWJUXHKLc3coCBJppO9EQ+JhnWHqodiHUvHmLlf+2hbjQNE
	92OjRkM4Oth6UuCY2hC4XByvN18pbJh2ni259+nzR0ZetsSdYwt+7cBM0ltOyat2br4JUIF0zva
	E8dxwsZhfSt2B8wZXi72Tpg5w5ECmA/q6wy+wCAfrCbPg0I+8v5Ts6cG4yGDWhmYv3J2iDx4S2p
	D0sugIJNc1wyVEHPXkBvm6/8aoXDM3P5DPhGcodx7WAgWV9gIYpgF/Bhrqn+W55+pI6wS/X/gOa
	+u2w2igLMdp8GVfijl0BuEWFONf6y6czvdd/Mb7g8u9RTkGf6ejXKB5pzSUfklvAOdoHAAgZjm6
	6wx1rnq39mivmECYK7KGnm0Paf0S5FqwDJCgxuZVxDk6MPUKtYECp/WB6q1ZPtiTp+mnrKjJFYo
	nPEH1rPTHHWqreY6z1oYYPP4tPAnSBZ0Ipc1xn7F+fuId1eLvhVLGzlkljIG7r9eKq1KsIbIAdY
	0L+vUIE7i7t+HTGuvAcqx/JzRCY2LrMrcVav8KeGy2S3tPRB+rmKJKCdpHeaSnyGC5YWLvbW+BC
	66PYMgKv8VzLXr5HWqrormQvHPiZmRag4D33lkoW37VH1y659blnFLOPPcsxd4Fbd7pfl7MF8mT
	Zlfa5ydD6Mo0cL5jTgZFecnCzMe/uWdnHNw==
X-Received: by 2002:a05:6820:7090:10b0:71a:f498:303f with SMTP id 006d021491bc7-71b39528bd4mr19619147eaf.64.1796075923989;
        Mon, 30 Nov 2026 13:58:43 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37c52ae6sm23479986eaf.0.2026.11.30.13.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:43 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 3/5] builtin/multi-pack-index: drop top-level options
Date: Mon, 30 Nov 2026 15:54:59 -0600
Message-ID: <cc2876d6803f4ac5d504ce18a5380949b97e65cf.1796075503.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796075503.git.jltobler@gmail.com>
References: <cover.1796075503.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When invoking git-multi-pack-index(1), the "--object-dir=" and
"--[no-]progress" options can be given either before or after the
subcommand. This calling convention is atypical for Git commands, and it
requires the options parsed by `cmd_multi_pack_index()` to be stored in
global state so that they can be accessed by the subcommands. Neither
option needs to be accepted before the subcommand though.

The "--[no-]progress" option was already removed from the top-level
builtin in 0394f8d002 (builtin/multi-pack-index.c: disable top-level
--[no-]progress, 2021-09-20). When given before the subcommand, the
option is not always respected, as each subcommand overrides it
depending on whether stderr is connected to a terminal. Furthermore, a
subcommand without a notion of progress would have to ignore the option
altogether. The option was inadvertently reintroduced by 6b8fb17490
(builtin/multi-pack-index.c: make '--progress' a common option,
2026-02-24), which moved it into the common options that are also parsed
by `cmd_multi_pack_index()`. Consequently, "git multi-pack-index
--no-progress write" still shows progress when stderr is connected to a
terminal.

Unlike "--[no-]progress", the "--object-dir=" option was kept at the top
level when 60ca94769c (builtin/multi-pack-index.c: split sub-commands,
2021-03-30) taught each subcommand to parse its own options. Giving the
option after the subcommand is the preferred form, so also accepting it
at the top level is no longer necessary.

Drop both options from the top-level builtin so that they are only
accepted by the subcommands. This brings the command in line with how
Git typically handles options and avoids the need for global state to
pass the options down to the subcommands. Update the synopsis, the usage
strings and the example in the documentation accordingly.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 Documentation/git-multi-pack-index.adoc | 12 +++++-----
 builtin/multi-pack-index.c              | 14 +++++------
 t/lib-midx.sh                           |  2 +-
 t/t5319-multi-pack-index.sh             | 32 ++++++++++++-------------
 4 files changed, 29 insertions(+), 31 deletions(-)

diff --git a/Documentation/git-multi-pack-index.adoc b/Documentation/git-multi-pack-index.adoc
index c6d23aeeb9a0..0dd675f3fd46 100644
--- a/Documentation/git-multi-pack-index.adoc
+++ b/Documentation/git-multi-pack-index.adoc
@@ -9,16 +9,16 @@ git-multi-pack-index - Write and verify multi-pack-indexes
 SYNOPSIS
 --------
 [verse]
-'git multi-pack-index' [<options>] write [--preferred-pack=<pack>]
+'git multi-pack-index' write [<options>] [--preferred-pack=<pack>]
 		         [--[no-]bitmap] [--[no-]incremental] [--[no-]stdin-packs]
 		         [--refs-snapshot=<path>] [--[no-]write-chain-file]
 			 [--base=<checksum>]
-'git multi-pack-index' [<options>] compact [--[no-]incremental]
+'git multi-pack-index' compact [<options>] [--[no-]incremental]
 		         [--[no-]bitmap] [--base=<checksum>] [--[no-]write-chain-file]
 			 <from> <to>
-'git multi-pack-index' [<options>] verify
-'git multi-pack-index' [<options>] expire
-'git multi-pack-index' [<options>] repack [--batch-size=<size>]
+'git multi-pack-index' verify [<options>]
+'git multi-pack-index' expire [<options>]
+'git multi-pack-index' repack [<options>] [--batch-size=<size>]
 
 DESCRIPTION
 -----------
@@ -183,7 +183,7 @@ $ git multi-pack-index write --preferred-pack=<pack> --bitmap
 * Write a MIDX file for the packfiles in an alternate object store.
 +
 -----------------------------------------------
-$ git multi-pack-index --object-dir <alt> write
+$ git multi-pack-index write --object-dir <alt>
 -----------------------------------------------
 
 * Verify the MIDX file for the packfiles in the current `.git` directory.
diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index 8528f4f513ef..2b4e2f0cce9e 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -14,24 +14,24 @@
 #include "repository.h"
 
 #define BUILTIN_MIDX_WRITE_USAGE \
-	N_("git multi-pack-index [<options>] write [--preferred-pack=<pack>]\n" \
+	N_("git multi-pack-index write [<options>] [--preferred-pack=<pack>]\n" \
 	   "  [--[no-]bitmap] [--[no-]incremental] [--[no-]stdin-packs]\n" \
 	   "  [--refs-snapshot=<path>] [--[no-]write-chain-file]\n" \
 	   "  [--base=<checksum>]")
 
 #define BUILTIN_MIDX_COMPACT_USAGE \
-	N_("git multi-pack-index [<options>] compact [--[no-]incremental]\n" \
+	N_("git multi-pack-index compact [<options>] [--[no-]incremental]\n" \
 	   "  [--[no-]bitmap] [--base=<checksum>] [--[no-]write-chain-file]\n" \
 	   "  <from> <to>")
 
 #define BUILTIN_MIDX_VERIFY_USAGE \
-	N_("git multi-pack-index [<options>] verify")
+	N_("git multi-pack-index verify [<options>]")
 
 #define BUILTIN_MIDX_EXPIRE_USAGE \
-	N_("git multi-pack-index [<options>] expire")
+	N_("git multi-pack-index expire [<options>]")
 
 #define BUILTIN_MIDX_REPACK_USAGE \
-	N_("git multi-pack-index [<options>] repack [--batch-size=<size>]")
+	N_("git multi-pack-index repack [<options>] [--batch-size=<size>]")
 
 static char const * const builtin_multi_pack_index_write_usage[] = {
 	BUILTIN_MIDX_WRITE_USAGE,
@@ -415,7 +415,7 @@ int cmd_multi_pack_index(int argc,
 {
 	int res;
 	parse_opt_subcommand_fn *fn = NULL;
-	struct option builtin_multi_pack_index_options[] = {
+	struct option options[] = {
 		OPT_SUBCOMMAND("repack", &fn, cmd_multi_pack_index_repack),
 		OPT_SUBCOMMAND("write", &fn, cmd_multi_pack_index_write),
 		OPT_SUBCOMMAND("compact", &fn, cmd_multi_pack_index_compact),
@@ -423,7 +423,6 @@ int cmd_multi_pack_index(int argc,
 		OPT_SUBCOMMAND("expire", &fn, cmd_multi_pack_index_expire),
 		OPT_END(),
 	};
-	struct option *options = parse_options_concat(builtin_multi_pack_index_options, common_opts);
 
 	disable_replace_refs();
 
@@ -431,7 +430,6 @@ int cmd_multi_pack_index(int argc,
 
 	argc = parse_options(argc, argv, prefix, options,
 			     builtin_multi_pack_index_usage, 0);
-	FREE_AND_NULL(options);
 
 	res = fn(argc, argv, prefix, repo);
 
diff --git a/t/lib-midx.sh b/t/lib-midx.sh
index e38c609604c3..d7dc09b382ec 100644
--- a/t/lib-midx.sh
+++ b/t/lib-midx.sh
@@ -4,7 +4,7 @@ test_midx_consistent () {
 	test-tool read-midx $1 | grep ^pack-.*\.idx$ | sort >actual &&
 
 	test_cmp expect actual &&
-	git multi-pack-index --object-dir=$1 verify
+	git multi-pack-index verify --object-dir=$1
 }
 
 midx_checksum () {
diff --git a/t/t5319-multi-pack-index.sh b/t/t5319-multi-pack-index.sh
index e1684e3e69d7..b366add863d1 100755
--- a/t/t5319-multi-pack-index.sh
+++ b/t/t5319-multi-pack-index.sh
@@ -50,7 +50,7 @@ test_expect_success 'setup' '
 '
 
 test_expect_success "don't write midx with no packs" '
-	test_must_fail git multi-pack-index --object-dir=. write &&
+	test_must_fail git multi-pack-index write --object-dir=. &&
 	test_path_is_missing pack/multi-pack-index
 '
 
@@ -122,13 +122,13 @@ test_expect_success 'write midx with one v1 pack' '
 	pack=$(git pack-objects --index-version=1 $objdir/pack/test <obj-list) &&
 	test_when_finished rm $objdir/pack/test-$pack.pack \
 		$objdir/pack/test-$pack.idx $objdir/pack/multi-pack-index &&
-	git multi-pack-index --object-dir=$objdir write &&
+	git multi-pack-index write --object-dir=$objdir &&
 	midx_read_expect 1 18 4 $objdir
 '
 
 test_expect_success 'write midx with one v2 pack' '
 	git pack-objects --index-version=2,0x40 $objdir/pack/test <obj-list &&
-	git multi-pack-index --object-dir=$objdir write &&
+	git multi-pack-index write --object-dir=$objdir &&
 	midx_read_expect 1 18 4 $objdir
 '
 
@@ -158,7 +158,7 @@ test_expect_success 'add more objects' '
 
 test_expect_success 'write midx with two packs' '
 	git pack-objects --index-version=1 $objdir/pack/test-2 <obj-list &&
-	git multi-pack-index --object-dir=$objdir write &&
+	git multi-pack-index write --object-dir=$objdir &&
 	midx_read_expect 2 34 4 $objdir
 '
 
@@ -192,17 +192,17 @@ test_expect_success 'write with no objects and preferred pack' '
 '
 
 test_expect_success 'write progress off for redirected stderr' '
-	git multi-pack-index --object-dir=$objdir write 2>err &&
+	git multi-pack-index write --object-dir=$objdir 2>err &&
 	test_line_count = 0 err
 '
 
 test_expect_success 'write force progress on for stderr' '
-	GIT_PROGRESS_DELAY=0 git multi-pack-index --object-dir=$objdir write --progress 2>err &&
+	GIT_PROGRESS_DELAY=0 git multi-pack-index write --object-dir=$objdir --progress 2>err &&
 	test_file_not_empty err
 '
 
 test_expect_success 'write with the --no-progress option' '
-	GIT_PROGRESS_DELAY=0 git multi-pack-index --object-dir=$objdir write --no-progress 2>err &&
+	GIT_PROGRESS_DELAY=0 git multi-pack-index write --object-dir=$objdir --no-progress 2>err &&
 	test_line_count = 0 err
 '
 
@@ -218,7 +218,7 @@ test_expect_success 'add more packs' '
 compare_results_with_midx "mixed mode (two packs + extra)"
 
 test_expect_success 'write midx with twelve packs' '
-	git multi-pack-index --object-dir=$objdir write &&
+	git multi-pack-index write --object-dir=$objdir &&
 	midx_read_expect 12 74 4 $objdir
 '
 
@@ -242,7 +242,7 @@ test_expect_success 'multi-pack-index *.rev cleanup with --object-dir' '
 
 	(
 		cd alternate &&
-		git multi-pack-index --object-dir ../repo/.git/objects write
+		git multi-pack-index write --object-dir ../repo/.git/objects
 	) &&
 
 	# writing a midx in "repo" should not remove the .rev file in the
@@ -312,8 +312,8 @@ test_expect_success 'midx picks objects from preferred pack' '
 		EOF
 		) &&
 
-		git multi-pack-index --object-dir=objects \
-			write --preferred-pack=test-BC-$bc.idx 2>err &&
+		git multi-pack-index write --object-dir=objects \
+			--preferred-pack=test-BC-$bc.idx 2>err &&
 		test_must_be_empty err &&
 
 		test-tool read-midx --show-objects objects >out &&
@@ -611,17 +611,17 @@ test_expect_success 'verify packnames out of order (v1)' '
 '
 
 test_expect_success 'repack progress off for redirected stderr' '
-	GIT_PROGRESS_DELAY=0 git multi-pack-index --object-dir=$objdir repack 2>err &&
+	GIT_PROGRESS_DELAY=0 git multi-pack-index repack --object-dir=$objdir 2>err &&
 	test_line_count = 0 err
 '
 
 test_expect_success 'repack force progress on for stderr' '
-	GIT_PROGRESS_DELAY=0 git multi-pack-index --object-dir=$objdir repack --progress 2>err &&
+	GIT_PROGRESS_DELAY=0 git multi-pack-index repack --object-dir=$objdir --progress 2>err &&
 	test_file_not_empty err
 '
 
 test_expect_success 'repack with the --no-progress option' '
-	GIT_PROGRESS_DELAY=0 git multi-pack-index --object-dir=$objdir repack --no-progress 2>err &&
+	GIT_PROGRESS_DELAY=0 git multi-pack-index repack --object-dir=$objdir --no-progress 2>err &&
 	test_line_count = 0 err
 '
 
@@ -730,7 +730,7 @@ test_expect_success 'force some 64-bit offsets with pack-objects' '
 	(
 		cd repo64 &&
 		( cd ../objects64 && pwd ) >.git/objects/info/alternates &&
-		midx64=$(git multi-pack-index --object-dir=../objects64 write)
+		midx64=$(git multi-pack-index write --object-dir=../objects64)
 	) &&
 	midx_read_expect 1 63 5 "$(pwd)/objects64" " large-offsets"
 '
@@ -1296,7 +1296,7 @@ test_expect_success PERL_TEST_HELPERS 'reader bounds-checks large offset table'
 	(
 		cd repo &&
 		(cd ../objects64 && pwd) >.git/objects/info/alternates &&
-		git multi-pack-index --object-dir=../objects64 write &&
+		git multi-pack-index write --object-dir=../objects64 &&
 		midx=../objects64/pack/multi-pack-index &&
 		corrupt_chunk_file $midx LOFF clear &&
 		# using only %(objectsize) is important here; see the commit
-- 
2.56.0

