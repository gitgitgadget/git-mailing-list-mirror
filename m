Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149195;
	b=X2nqYp9GjnfKaS3O/seDIain6X58yzyypATfI1Zm9zbYiJussFki6QtDCydYhSS7mwNn
	 SNdQ9Wus0M61U/ggRlTrUtNVikVajeDzpB0zGzJaFQlQGZv7NsZ2YZobTJg23iEJkIzf1
	 9hHrC+PRWqofNWH2+woN/4iQuASW8kLa3X7UGUGwEZ2vRU0ePftv6r/lA0Z1DsgOLkPQe
	 R6Bzkt+lQQ3VMidXgIgi8Efr6wz0ud8GggvFBedXqRtzRWFpp2DX6t4VNczhiSsaOgACG
	 XFkZNjMIQJwGSztNntmyqcpHYkAzUHMYCqYTDwI2/z2BH887vlJYpRW6XLj6C+1FHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r6B4iyy4FGFwCC+YNwlcRBtCQdulerM6pCfqddK3llM=;
	b=L82iz0YD2nQ7pMKz+egaEwZdcOF2E485Hwppllh7s2QjRrYywKwJe/mUuafPRBhADMZn
	 feuPpVmaBPyHB9TyR24HIBU4A7+ceuKlsaoV4aax/qdR4hPJ4Cr453y7AmWS6MWk/t0Wb
	 o0sDE8KpNGtPtsHxIGXyWDEcBnAjZxZe8f3XCwea0LuSOXoHPo6OLiePtJKaYwo6awhF1
	 ADd786CW/227w9pFaT8lwZIHBuOsxZDxeL4YwHJX+noNx3Sgw3B1qWLbiXLGh4g6uvIq5
	 7AG6lCVYaRX/afZBrprEuPzFNhkd8tVi5KT6EL8R9v9n0GBX9et4vHp2TBJz6x1GgUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01FYu0pF;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E39C606A325
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E39C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01FYu0pF
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b9c2e78aso6499262a34.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 10:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149194; x=1796753994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6B4iyy4FGFwCC+YNwlcRBtCQdulerM6pCfqddK3llM=;
        b=01FYu0pFAn+6WUb6r9WSvl5XlBS+CkEJIIk+D9MColm/yKo0RdGlts5V6PHupRwVEc
         3uFNshcrj1KCcmoDLE/uT0MZaT+GSC3c9AM4tC4lq57ij/3h1GQwo8EAm7k2QhxKbr55
         3yeN9HCMJO9Y1o78f3Yfw2pYv7iMadtllPmrX77PQ0uMkS8F+gIMJHjzWZ3SR0hZS46S
         gTiKNa+vkO9A905cc+lgE21OYhlzWYVkIrVupjktdguNxO2a/IBhSGhR0LvMJVnr/vi8
         qIjbeju1VGiz0oIW47tyJ/XA8sZbc9Hoge4LYZWnQX6Vc5Ihv3Rz6o41LmlbXxnzeL9C
         mevw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149194; x=1796753994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6B4iyy4FGFwCC+YNwlcRBtCQdulerM6pCfqddK3llM=;
        b=onHeT0txPdYb68JNnLLTRiPaAYax73AY6rVrSvhhWokIYNaPbfx3jyaBwVC+C3L1bU
         rABIZcpoLR5PzakVN0dNxjpjF4DBWD4Suwv6tdYDqqSereFc+BMQZNqlVXzulDs3eM7K
         UL6NpMmQXksyB2XCtHJgqacVu0rvag655aLFtD6brNAvvTuDZYldwWOF5PcuWpsUzTqe
         8fWtrEDsZEtadoghqmqFtdr0x+WzQk30+q+uw7HYBQkC7sJLlE2CXcYAzIHsLCFl6Y0H
         N0Teil8wE/PI23IDukn2c/79pOYKc4UogO2WbZK6cFZmDfyTxZOKRyFsBG2eiM6Qba+j
         4J7g==
X-Gm-Message-State: APuU4Z+NqRn/x1mAWrjpEjqxOvGajkkgHIoBVx0zhJuqgmmNLe78pKZA
	1Fj0AQ9UqfzLZ731OTrmwIA1GvB2kSdz9/cg65wDdbcDWLyBvNuRi7lS7ov50Q==
X-Gm-Gg: AZFdTZexj9M1bx/VKm2A5CGF0FQWY4xfxDg+G+aEeQFybhPSpfaAHj0phpJjrM4x+sA
	DfORINj+oTCZ3pnPy6qiTpq7kYBvcSsR3KwJhnk23p32rFB2YTIJiv6DEygB/QgC0xCZrdrir/A
	/dFtXERmF9lhbHP16t7ZJPZKGlFXXHV7hSGE8nE0224dKcO3DNom6TypvsZjQkDRKSFe8JWLSyP
	z5OiPHgdf0NjTAqTw+P/FXv1NCZhUE9qlwGR/5ipRwJWFZdNwJK5oNUXxe/3+mIPDpY6Dw16b67
	phylOL0kYpJjy5WyWOHrxEU1esz94ADhaM/7dhwg7Sb2VM9uTSTbDL/KQULWYRl0c3pqyuT1X3m
	wmxXKBGUW7mcEW729Z5YEbL3+GCwT3d26doU1jHmvI75TEFOjPIdQ7K8gZUbmzKjS58lHnIUY6d
	BteAFTz+9ZBXfyQTFoQmCT/npkbYl/A8HluIyDaEgyo4wLtvI70MUpvTYLoV8Ep/NDMrWTLsGyu
	lnyjh5l68p3t21vnrG807bnlGr/Mu5RLhp5nN7TDhUSEoF04dvnpvE0yuwnnAAGOmN9YJyE0OUK
	WfxBM1C1FhJPVhhowE9Khdc+wtvN8lUFeLJvA3ebVbgjotX5NvBwqhQ1hpHi3nziTnmNj/YaG8j
	v64AV6UVlsT3D6g==
X-Received: by 2002:a05:6830:2303:b0:862:a48e:24df with SMTP id 46e09a7af769-86315946010mr37791568a34.15.1796149194174;
        Tue, 01 Dec 2026 10:19:54 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm16701271a34.7.2026.12.01.10.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:19:53 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	Justin Tobler <jltobler@gmail.com>
Subject: [PATCH v2 3/5] builtin/multi-pack-index: drop top-level options
Date: Tue,  1 Dec 2026 12:16:14 -0600
Message-ID: <5fe18c5564c35cb42785c955dcc0a6872a5ab910.1796147221.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796147221.git.jltobler@gmail.com>
References: <cover.1796147221.git.jltobler@gmail.com>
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
 Documentation/git-multi-pack-index.adoc | 23 +++++++++---------
 builtin/multi-pack-index.c              | 25 ++++++++++---------
 t/lib-midx.sh                           |  2 +-
 t/t5319-multi-pack-index.sh             | 32 ++++++++++++-------------
 4 files changed, 41 insertions(+), 41 deletions(-)

diff --git a/Documentation/git-multi-pack-index.adoc b/Documentation/git-multi-pack-index.adoc
index c6d23aeeb9a0..65e09a3012d1 100644
--- a/Documentation/git-multi-pack-index.adoc
+++ b/Documentation/git-multi-pack-index.adoc
@@ -9,16 +9,17 @@ git-multi-pack-index - Write and verify multi-pack-indexes
 SYNOPSIS
 --------
 [verse]
-'git multi-pack-index' [<options>] write [--preferred-pack=<pack>]
-		         [--[no-]bitmap] [--[no-]incremental] [--[no-]stdin-packs]
-		         [--refs-snapshot=<path>] [--[no-]write-chain-file]
-			 [--base=<checksum>]
-'git multi-pack-index' [<options>] compact [--[no-]incremental]
-		         [--[no-]bitmap] [--base=<checksum>] [--[no-]write-chain-file]
-			 <from> <to>
-'git multi-pack-index' [<options>] verify
-'git multi-pack-index' [<options>] expire
-'git multi-pack-index' [<options>] repack [--batch-size=<size>]
+'git multi-pack-index' write [--object-dir=<dir>] [--[no-]progress]
+		         [--preferred-pack=<pack>] [--[no-]bitmap] [--[no-]incremental]
+		         [--[no-]stdin-packs] [--refs-snapshot=<path>]
+		         [--[no-]write-chain-file] [--base=<checksum>]
+'git multi-pack-index' compact [--object-dir=<dir>] [--[no-]progress]
+		         [--[no-]incremental] [--[no-]bitmap] [--base=<checksum>]
+		         [--[no-]write-chain-file] <from> <to>
+'git multi-pack-index' verify [--object-dir=<dir>] [--[no-]progress]
+'git multi-pack-index' expire [--object-dir=<dir>] [--[no-]progress]
+'git multi-pack-index' repack [--object-dir=<dir>] [--[no-]progress]
+		         [--batch-size=<size>]
 
 DESCRIPTION
 -----------
@@ -183,7 +184,7 @@ $ git multi-pack-index write --preferred-pack=<pack> --bitmap
 * Write a MIDX file for the packfiles in an alternate object store.
 +
 -----------------------------------------------
-$ git multi-pack-index --object-dir <alt> write
+$ git multi-pack-index write --object-dir <alt>
 -----------------------------------------------
 
 * Verify the MIDX file for the packfiles in the current `.git` directory.
diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index c1ad8ebbcc15..e84df0c947ce 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -13,24 +13,25 @@
 #include "repository.h"
 
 #define BUILTIN_MIDX_WRITE_USAGE \
-	N_("git multi-pack-index [<options>] write [--preferred-pack=<pack>]\n" \
-	   "  [--[no-]bitmap] [--[no-]incremental] [--[no-]stdin-packs]\n" \
-	   "  [--refs-snapshot=<path>] [--[no-]write-chain-file]\n" \
-	   "  [--base=<checksum>]")
+	N_("git multi-pack-index write [--object-dir=<dir>] [--[no-]progress]\n" \
+	   "  [--preferred-pack=<pack>] [--[no-]bitmap] [--[no-]incremental]\n" \
+	   "  [--[no-]stdin-packs] [--refs-snapshot=<path>]\n" \
+	   "  [--[no-]write-chain-file] [--base=<checksum>]")
 
 #define BUILTIN_MIDX_COMPACT_USAGE \
-	N_("git multi-pack-index [<options>] compact [--[no-]incremental]\n" \
-	   "  [--[no-]bitmap] [--base=<checksum>] [--[no-]write-chain-file]\n" \
-	   "  <from> <to>")
+	N_("git multi-pack-index compact [--object-dir=<dir>] [--[no-]progress]\n" \
+	   "  [--[no-]incremental] [--[no-]bitmap] [--base=<checksum>]\n" \
+	   "  [--[no-]write-chain-file] <from> <to>")
 
 #define BUILTIN_MIDX_VERIFY_USAGE \
-	N_("git multi-pack-index [<options>] verify")
+	N_("git multi-pack-index verify [--object-dir=<dir>] [--[no-]progress]")
 
 #define BUILTIN_MIDX_EXPIRE_USAGE \
-	N_("git multi-pack-index [<options>] expire")
+	N_("git multi-pack-index expire [--object-dir=<dir>] [--[no-]progress]")
 
 #define BUILTIN_MIDX_REPACK_USAGE \
-	N_("git multi-pack-index [<options>] repack [--batch-size=<size>]")
+	N_("git multi-pack-index repack [--object-dir=<dir>] [--[no-]progress]\n" \
+	   "  [--batch-size=<size>]")
 
 static char const * const builtin_multi_pack_index_write_usage[] = {
 	BUILTIN_MIDX_WRITE_USAGE,
@@ -399,7 +400,7 @@ int cmd_multi_pack_index(int argc,
 {
 	int res;
 	parse_opt_subcommand_fn *fn = NULL;
-	struct option builtin_multi_pack_index_options[] = {
+	struct option options[] = {
 		OPT_SUBCOMMAND("repack", &fn, cmd_multi_pack_index_repack),
 		OPT_SUBCOMMAND("write", &fn, cmd_multi_pack_index_write),
 		OPT_SUBCOMMAND("compact", &fn, cmd_multi_pack_index_compact),
@@ -407,7 +408,6 @@ int cmd_multi_pack_index(int argc,
 		OPT_SUBCOMMAND("expire", &fn, cmd_multi_pack_index_expire),
 		OPT_END(),
 	};
-	struct option *options = parse_options_concat(builtin_multi_pack_index_options, common_opts);
 
 	disable_replace_refs();
 
@@ -415,7 +415,6 @@ int cmd_multi_pack_index(int argc,
 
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

